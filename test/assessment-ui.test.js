const assert = require('node:assert/strict')
const test = require('node:test')
const fs = require('node:fs')
const path = require('node:path')
const vm = require('node:vm')
const { clean, status, fieldValue, nextStep } = require('../app/assessment/webapp/control/AssessmentUtils')
const fixResultUtils = require('../app/assessment/webapp/control/FixResultUtils')

test('hides placeholders and removes scanner boilerplate', () => {
  for (const value of ['', '-', '\u2013', 'NOT ASSESSED', 'Not provided by the assessment.']) {
    assert.equal(clean(value), '')
  }
  assert.equal(clean('Issue. Maximum 25 findings per rule per object.'), 'Issue.')
  assert.equal(fieldValue('Issue. Maximum 25 findings per rule per object.', 'Issue.', false), '')
  assert.equal(fieldValue('Issue. Additional detail.', 'Issue.', false), 'Additional detail.')
})

test('maps status labels and tones without changing rule names', () => {
  assert.deepEqual(status('HIGH'), { text: 'High', tone: 'negative' })
  assert.deepEqual(status('FAILED'), { text: 'Failed', tone: 'negative' })
  assert.deepEqual(status('FIX REQUESTED'), { text: 'Fix requested', tone: 'neutral' })
  assert.deepEqual(status('PENDING'), { text: 'Pending', tone: 'neutral' })
  assert.deepEqual(status('NOT FIXED, NEEDS MANUAL WORK (MOCK ONLY)'), { text: 'Needs manual fix', tone: 'warning' })
  assert.deepEqual(status('FIXED, NEEDS REVIEW (MOCK ONLY)'), { text: 'Needs review', tone: 'warning' })
  assert.deepEqual(status('FIXED'), { text: 'Fixed', tone: 'positive' })
  assert.equal(fieldValue('DIRECT_STANDARD_TABLE_UPDATE', '', false), 'DIRECT_STANDARD_TABLE_UPDATE')
  assert.equal(fieldValue('HIGH - check DIRECT_STANDARD_TABLE_UPDATE', '', true), 'HIGH - check DIRECT_STANDARD_TABLE_UPDATE')
})

test('next step uses the result and suppresses a contradicted generic fallback', () => {
  const generic = 'Use a released standard API/BAPI or released application class.'
  const evidence = 'REVIEW: released replacement: none confirmed.'
  assert.equal(nextStep('Review the retained T093D write.', generic, evidence), 'Review the retained T093D write.')
  assert.equal(nextStep(generic, 'Ask the owner to review the update.', evidence), 'Ask the owner to review the update.')
  assert.equal(nextStep(generic, '', evidence), 'No released replacement is confirmed; review the direct write.')
  assert.equal(nextStep(generic, '', ''), generic)
})

test('polling ignores stale results and finishes for the current request result or error', async () => {
  for (const outcome of ['result', 'manual', 'error', 'stale']) {
    const failed = outcome === 'error'
    const stale = outcome === 'stale'
    const timeouts = new Map()
    const intervals = new Map()
    let nextTimer = 0
    let closed = 0
    let opened = 0
    let shownError = ''
    const requestId = 'request-1'
    const requestStartedAt = 1000000
    class Clock extends Date {
      static now() { return requestStartedAt }
    }
    const window = {
      crypto: { randomUUID: () => requestId },
      setTimeout: fn => { const id = ++nextTimer; timeouts.set(id, fn); return id },
      clearTimeout: id => timeouts.delete(id),
      setInterval: fn => { const id = ++nextTimer; intervals.set(id, fn); return id },
      clearInterval: id => intervals.delete(id),
      requestAnimationFrame: fn => fn()
    }
    const findingId = 'e9782c4c-85c6-4b3e-ad44-fc74fa06a255'
    const findingPath = `/MockObject('ZABUCDEL')/coreFindings(${findingId})`
    const values = {
      ID: findingId,
      status: failed ? 'FIX REQUESTED' : 'FIX PROPOSED',
      fixRequestId: requestId,
      fixResultRequestId: failed ? null : stale ? 'old-request' : requestId,
      fixResultDeliveredAt: failed ? null : new Date(requestStartedAt + (stale ? 1 : 0)).toISOString(),
      fixErrorRequestId: failed ? requestId : null,
      fixErrorAt: failed ? new Date(requestStartedAt + 1).toISOString() : null,
      fixErrorMessage: failed ? 'delivery failed' : null,
      proposedCodeDiff: failed || outcome === 'manual' ? null : '+ UPDATE'
    }
    let readCount = 0
    let destroyCount = 0
    const context = {
      getProperty: name => values[name],
      getPath: () => findingPath,
      getModel: () => ({
        bindContext: (readPath, parent, options) => {
          assert.equal(readPath, `/Finding(${findingId})`)
          assert.equal(parent, null)
          assert.deepEqual(Array.from(options.$select), [
            'ID', 'status', 'fixRequestId', 'fixRequestStartedAt',
            'fixResultRequestId', 'fixResultDeliveredAt',
            'fixErrorRequestId', 'fixErrorAt', 'fixErrorMessage'
          ])
          readCount++
          return {
            requestObject: async () => values,
            destroy: () => { destroyCount++ }
          }
        }
      })
    }
    let definition
    const sap = { ui: { define: (_deps, factory) => {
      definition = factory({ extend: (_name, value) => value }, null, {
        Action: { RETRY: 'RETRY', CLOSE: 'CLOSE' },
        error: message => { shownError = message }
      }, { show() {} }, fixResultUtils)
    } } }
    const source = fs.readFileSync(path.join(__dirname, '..', 'app', 'assessment', 'webapp', 'ext', 'controller', 'FindingObjectPageV20261210.controller.js'), 'utf8')
    vm.runInNewContext(source, { sap, window, Date: Clock, URL, AbortController, console })
    const controller = Object.assign({}, definition, {
      base: { getView: () => ({ getBindingContext: () => context, findAggregatedObjects: () => [] }) },
      _fixBusyDialog: { setText() {}, open() { opened++ }, close() { closed++ } },
      _actionButtonStates: new Map(),
      _fixRunId: 0,
      _refreshFinding: async () => {}
    })
    controller._onFixRequestStarted()
    const intervalId = controller._fixMessageTimer
    await controller._pollFinding()
    assert.equal(readCount, 1)
    assert.equal(destroyCount, 1)
    if (stale) {
      assert.equal(closed, 0)
      assert.equal(controller._fixInProgress, true)
      assert.equal(intervals.has(intervalId), true)
      continue
    }
    assert.equal(closed, 1)
    if (outcome === 'manual') assert.equal(opened, 0)
    assert.equal(controller._fixMessageTimer, null)
    assert.equal(intervals.has(intervalId), false)
    assert.equal(controller._fixTimeoutTimer, null)
    if (failed) assert.match(shownError, /delivery failed/)
  }
})

test('Fiori reads the finding with the ID stored at the click, not the view context', async () => {
  let definition
  const sap = { ui: { define: (_deps, factory) => {
    definition = factory({ extend: (_name, value) => value }, null, {}, {}, fixResultUtils)
  } } }
  const source = fs.readFileSync(path.join(__dirname, '..', 'app', 'assessment', 'webapp', 'ext', 'controller', 'FindingObjectPageV20261210.controller.js'), 'utf8')
  vm.runInNewContext(source, { sap, window: {}, URL, AbortController, console })
  const id = '0ae1f903-1ef2-48f2-b925-d52b1e4b6c08'
  let boundPath
  const model = { bindContext: path => {
    boundPath = path
    return { requestObject: async () => ({ ID: id, status: 'FIX PROPOSED' }), destroy() {} }
  } }
  const makeController = (context, stored) => Object.assign({}, definition, {
    _fixFindingID: stored,
    base: { getView: () => ({ getBindingContext: () => context }) }
  })
  const parentContext = {
    getProperty: () => undefined,
    getPath: () => "/MockObject('ZAPMSLWO')",
    getModel: () => model
  }
  assert.equal((await makeController(parentContext, ` "${id.toUpperCase()}" `)._readFixState('_pollFinding')).ID, id)
  assert.equal(boundPath, `/Finding(${id})`)

  await assert.rejects(
    makeController(parentContext, '')._readFixState('_pollFinding'),
    /Finding ID is not available or invalid \| path=\/MockObject\('ZAPMSLWO'\) \| idProperty=undefined \| read= \| requested=undefined \| stored= \| called from=_readFixState <- _pollFinding/
  )
})

function loadFixController(window, messageBox = {}) {
  let definition
  const sap = { ui: { define: (_deps, factory) => {
    definition = factory({ extend: (_name, value) => value }, null, messageBox, { show() {} }, fixResultUtils)
  } } }
  const source = fs.readFileSync(path.join(__dirname, '..', 'app', 'assessment', 'webapp', 'ext', 'controller', 'FindingObjectPageV20261210.controller.js'), 'utf8')
  vm.runInNewContext(source, { sap, window, URL, AbortController, console })
  return definition
}

test('the finding ID is resolved at the click, with the request URL as last source', () => {
  const id = '44fa13ba-4620-5db2-afd4-11e8297c7176'
  const window = {
    crypto: { randomUUID: () => 'request-1' },
    setTimeout: () => 1, clearTimeout() {}, setInterval: () => 2, clearInterval() {}
  }
  const shown = []
  const definition = loadFixController(window, { error: message => shown.push(message) })
  const parent = { getProperty: () => undefined, getPath: () => "/MockObject('ZAPMSLWO')" }
  const make = () => Object.assign({}, definition, {
    base: { getView: () => ({ getBindingContext: () => parent, findAggregatedObjects: () => [] }) },
    _fixBusyDialog: { setText() {} },
    _actionButtonStates: new Map(),
    _fixRunId: 0
  })

  const ok = make()
  assert.equal(ok._onFixRequestStarted(`/Finding(${id.toUpperCase()})/MockAssessmentService.fix`), true)
  assert.equal(ok._fixFindingID, id)

  const missing = make()
  assert.throws(() => missing._onFixRequestStarted('/somewhere/fix'), /Finding ID is not available or invalid/)
  assert.equal(missing._fixInProgress, undefined)
  assert.equal(shown.length, 1)
})

test('a manual outcome finishes without polling or the busy dialog; a poll failure stops the loop', async () => {
  const id = '44fa13ba-4620-5db2-afd4-11e8297c7176'
  for (const scenario of ['manual', 'requested', 'failure']) {
    const timeouts = new Map()
    let next = 0
    let opened = 0
    let closed = 0
    let shownError = ''
    const window = {
      crypto: { randomUUID: () => 'request-1' },
      setTimeout: fn => { const t = ++next; timeouts.set(t, fn); return t },
      clearTimeout: t => timeouts.delete(t),
      setInterval: () => ++next,
      clearInterval() {},
      requestAnimationFrame: fn => fn()
    }
    const definition = loadFixController(window, {
      Action: { RETRY: 'RETRY', CLOSE: 'CLOSE' },
      error: message => { shownError = message }
    })
    const parent = { getProperty: () => undefined, getPath: () => "/MockObject('ZAPMSLWO')" }
    const reads = []
    const controller = Object.assign({}, definition, {
      base: { getView: () => ({ getBindingContext: () => parent, findAggregatedObjects: () => [] }) },
      _fixBusyDialog: { setText() {}, open() { opened++ }, close() { closed++ } },
      _fixUiModel: { setProperty() {} },
      _actionButtonStates: new Map(),
      _fixRunId: 0,
      _refreshFinding: async () => {},
      _readFixState: async function () {
        reads.push(this._fixFindingID)
        if (scenario === 'failure') throw new Error('Status check failed')
        return scenario === 'manual'
          ? { status: 'FIX PROPOSED', fixRequestId: 'request-1', fixResultRequestId: 'request-1', fixResultDeliveredAt: new Date(0).toISOString() }
          : { status: 'FIX REQUESTED', fixRequestId: 'request-1' }
      }
    })
    controller._onFixRequestStarted(`/Finding(${id})/MockAssessmentService.fix`)
    await controller._pollFinding()
    assert.deepEqual(reads, [id])
    if (scenario === 'requested') {
      assert.equal(opened, 1)
      assert.equal(controller._fixInProgress, true)
      assert.ok(controller._fixPollTimer)
    } else {
      assert.equal(opened, 0)
      assert.equal(controller._fixInProgress, false)
      assert.equal(controller._fixPollTimer, null)
    }
    if (scenario === 'failure') assert.match(shownError, /Status check failed/)
  }
})

test('Fiori hides approval when there is no code, preserving retirement confirmation', () => {
  let definition
  const sap = { ui: { define: (_deps, factory) => {
    definition = factory({ extend: (_name, value) => value }, null, {}, {}, fixResultUtils)
  } } }
  const source = fs.readFileSync(path.join(__dirname, '..', 'app', 'assessment', 'webapp', 'ext', 'controller', 'FindingObjectPageV20261210.controller.js'), 'utf8')
  vm.runInNewContext(source, { sap, window: {}, URL, AbortController, console })
  const values = { status: 'FIX PROPOSED' }
  const button = {
    text: 'Approve',
    isA: () => true,
    getText() { return this.text },
    setText(value) { this.text = value },
    setVisible(value) { this.visible = value },
    setEnabled(value) { this.enabled = value },
    setTooltip() {}
  }
  const controller = Object.assign({}, definition, {
    base: { getView: () => ({
      getBindingContext: () => ({ getProperty: name => values[name] }),
      findAggregatedObjects: () => [button]
    }) }
  })
  controller._updateApproveGuard()
  assert.equal(button.visible, false)
  values.proposedCode = 'REPORT z_demo.'
  controller._updateApproveGuard()
  assert.equal(button.visible, true)
  values.sourceCode = 'REPORT z_demo.\r\n'
  values.proposedCode = 'REPORT z_demo. \n'
  values.fixResultReason = fixResultUtils.NO_CHANGE_REASON
  values.proposedCodeNotice = fixResultUtils.NO_CHANGE_NOTICE
  values.aiVerified = 'Syntax check passed; ATC finding resolved'
  values.aiConfidence = 'HIGH'
  controller._updateApproveGuard()
  assert.equal(button.visible, false)
  assert.equal(button.enabled, false)
  values.fixResultReason = ''
  values.proposedCodeNotice = null
  values.proposedCode = 'REPORT z_demo.\nWRITE / sy-uname.'
  controller._updateApproveGuard()
  assert.equal(button.enabled, true)
  values.proposedCode = ''
  values.outcome = 'RETIRE_CANDIDATE'
  controller._updateApproveGuard()
  assert.equal(button.visible, true)
  assert.equal(button.text, 'Owner confirmed, retire')
})

test('Fiori waits five minutes, blocks duplicate requests and retries polling', async () => {
  let now = 0
  let nextTimer = 0
  let sendCount = 0
  let requestHeaders
  let resolveFetch
  let errorDialog
  const timers = new Map()
  const delays = new Map()
  const intervals = new Map()
  const button = {
    enabled: true,
    isA: () => true,
    getText: () => 'Fix with AI',
    getEnabled() { return this.enabled },
    setEnabled(value) { this.enabled = value }
  }
  const context = { getProperty: name => ({ ID: 'finding-1', status: 'FIX REQUESTED' })[name] }
  const window = {
    location: { href: 'http://localhost/' },
    crypto: { randomUUID: () => 'request-2' },
    Headers,
    XMLHttpRequest: class { open() {} send() {} },
    fetch: (_url, options) => {
      sendCount++
      requestHeaders = options.headers
      return new Promise(resolve => { resolveFetch = resolve })
    },
    setTimeout: (fn, delay) => { const id = ++nextTimer; timers.set(id, fn); delays.set(id, delay); return id },
    clearTimeout: id => timers.delete(id),
    setInterval: fn => { const id = ++nextTimer; intervals.set(id, fn); return id },
    clearInterval: id => intervals.delete(id),
    requestAnimationFrame: fn => fn()
  }
  const messageBox = {
    Action: { RETRY: 'RETRY', CLOSE: 'CLOSE' },
    error: (message, options) => { errorDialog = { message, options } }
  }
  let definition
  const sap = { ui: { define: (_deps, factory) => {
    definition = factory({ extend: (_name, value) => value }, null, messageBox, {}, fixResultUtils)
  } } }
  class Clock extends Date { static now() { return now } }
  const source = fs.readFileSync(path.join(__dirname, '..', 'app', 'assessment', 'webapp', 'ext', 'controller', 'FindingObjectPageV20261210.controller.js'), 'utf8')
  vm.runInNewContext(source, { sap, window, Date: Clock, URL, AbortController, console })
  const dialog = { text: '', setText(value) { this.text = value }, open() {}, close() {} }
  const controller = Object.assign({}, definition, {
    base: { getView: () => ({ getBindingContext: () => context, findAggregatedObjects: () => [button] }) },
    _fixBusyDialog: dialog,
    _actionButtonStates: new Map(),
    _xhrRequestInfo: new WeakMap(),
    _fixRunId: 0
  })
  controller._installNetworkWatchers()
  const first = window.fetch('/Finding(1)/fix', { method: 'POST' })
  await assert.rejects(window.fetch('/Finding(1)/fix', { method: 'POST' }), /already pending/)
  await Promise.resolve()
  assert.equal(sendCount, 1)
  assert.equal(controller._fixRequestId, 'request-2')
  assert.equal(requestHeaders.get('X-Fix-Request-ID'), 'request-2')
  assert.equal(requestHeaders.get('X-Fix-Request-Started-At'), '0')
  assert.ok([...delays.values()].includes(30000))
  assert.equal(delays.get(controller._fixTimeoutTimer), 300000)
  resolveFetch({ ok: true, clone: () => ({ text: async () => '' }) })
  await first
  assert.equal(delays.get(controller._fixPollTimer), 0)
  controller._readFixState = async () => ({ status: 'FIX REQUESTED' })
  await timers.get(controller._fixPollTimer)()
  assert.ok([...delays.values()].includes(2000))
  now = 31000
  intervals.get(controller._fixMessageTimer)()
  assert.equal(dialog.text, 'Waiting for the fix agent (31s)')
  now = 299999
  timers.get(controller._fixTimeoutTimer)()
  assert.equal(errorDialog, undefined)
  now = 300000
  timers.get(controller._fixTimeoutTimer)()
  assert.match(errorDialog.message, /300 seconds/)
  errorDialog.options.onClose('RETRY')
  assert.equal(controller._fixInProgress, true)
  assert.equal(sendCount, 1)
})

test('a stale waiting flag does not block a new fix on an OPEN finding', () => {
  let definition
  const sap = { ui: { define: (_deps, factory) => {
    definition = factory({ extend: (_name, value) => value }, null, {}, {}, fixResultUtils)
  } } }
  const source = fs.readFileSync(path.join(__dirname, '..', 'app', 'assessment', 'webapp', 'ext', 'controller', 'FindingObjectPageV20261210.controller.js'), 'utf8')
  vm.runInNewContext(source, { sap, window: {}, URL, AbortController, console })
  const values = { status: 'OPEN', ID: 'finding-1', rule: 'SELECT_STAR' }
  const controller = Object.assign({}, definition, {
    _fixAwaitingResult: true,
    _fixInProgress: false,
    base: { getView: () => ({ getBindingContext: () => ({ getProperty: name => values[name] }) }) }
  })
  assert.equal(controller._isFixPending(), false)
  assert.equal(controller._fixAwaitingResult, false)

  controller._fixAwaitingResult = true
  values.status = 'FIX REQUESTED'
  assert.equal(controller._isFixPending(), true)
  values.status = 'OPEN'
  controller._fixInProgress = true
  assert.equal(controller._isFixPending(), true)
})

test('Fiori HTTP failures rely on the OData error dialog instead of opening a duplicate', async () => {
  let definition
  const messageBox = { Action: { RETRY: 'RETRY', CLOSE: 'CLOSE' }, error() {} }
  const sap = { ui: { define: (_deps, factory) => {
    definition = factory({ extend: (_name, value) => value }, null, messageBox, {}, fixResultUtils)
  } } }
  const source = fs.readFileSync(path.join(__dirname, '..', 'app', 'assessment', 'webapp', 'ext', 'controller', 'FindingObjectPageV20261210.controller.js'), 'utf8')
  vm.runInNewContext(source, { sap, window: {}, Date, URL, AbortController, console })
  let customDialogs = 0
  const controller = Object.assign({}, definition, {
    _fixInProgress: true,
    _fixTerminal: false,
    _finishFix() {},
    _showFixError() { customDialogs++ }
  })
  const body = JSON.stringify({ error: { message: 'Fix agent failed: target is not defined' } })
  const response = {
    ok: false,
    status: 502,
    statusText: 'Bad Gateway',
    clone: () => ({ text: async () => body })
  }

  assert.equal(await controller._handleFetchResponse(response, 'POST', 'http://localhost/Finding(1)/fix'), response)
  assert.equal(customDialogs, 0)
  controller._fixInProgress = true
  controller._fixTerminal = false
  controller._handleXhrResponse(502, 'Bad Gateway', body, 'POST', 'http://localhost/Finding(1)/fix')
  assert.equal(customDialogs, 0)
})

test('standalone fix request has a 30-second HTTP timeout and blocks duplicates', async () => {
  let sendCount = 0
  let nextTimer = 0
  const timers = new Map()
  const elements = new Map()
  const element = id => {
    if (!elements.has(id)) {
      elements.set(id, {
        replaceChildren(...children) { this.children = children },
        append(...children) { this.children.push(...children) }
      })
    }
    return elements.get(id)
  }
  const document = {
    getElementById: element,
    addEventListener() {},
    createTextNode: text => ({ textContent: text }),
    createElement: () => ({})
  }
  const window = {
    location: { href: 'http://localhost/' },
    addEventListener() {},
    setTimeout: (fn, delay) => { const id = ++nextTimer; timers.set(id, { fn, delay }); return id },
    clearTimeout: id => timers.delete(id),
    setInterval: () => ++nextTimer,
    clearInterval() {}
  }
  const fetch = (_url, options) => {
    sendCount++
    assert.equal(options.body, undefined)
    return new Promise((_resolve, reject) => {
      options.signal.addEventListener('abort', () => {
        const error = new Error('aborted')
        error.name = 'AbortError'
        reject(error)
      })
    })
  }
  const sandbox = vm.createContext({ document, window, fetch, FixResultUtils: fixResultUtils, URL, AbortController, console })
  const source = fs.readFileSync(path.join(__dirname, '..', 'app', 'webapp', 'app.js'), 'utf8')
  vm.runInContext(source, sandbox)
  vm.runInContext("selectedFinding = { ID: 'finding-1', status: 'OPEN' }", sandbox)
  const first = element('fix-button').onclick()
  await element('fix-button').onclick()
  assert.equal(sendCount, 1)
  const requestTimer = [...timers.values()].find(timer => timer.delay === 30000)
  assert.ok(requestTimer)
  requestTimer.fn()
  await first
  assert.equal(element('fix-button').disabled, true)
  assert.match(element('toast').children[0].textContent, /30 seconds/)
  assert.equal(element('toast').children[2].textContent, 'Retry')
})
