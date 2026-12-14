const serviceRoot = '/mock-assessment'
let selectedFinding = null
let currentSource = ''
let proposedSource = ''
let currentVersion = 1
let diffMode = 'side'
let relatedFindingRanges = []
let showAllCodeGaps = false
const fixPollIntervalMs = 3000
const fixPollTimeoutMs = FixResultUtils.FIX_TIMEOUT_MS
const fixRequestTimeoutMs = 30000
let fixPoll = null
let fixRequestInFlight = false
let fixAwaitingResult = null
const blankGapFoldThreshold = 5
const $ = id => document.getElementById(id)

async function readJson(url, options) {
  const method = options?.method || 'GET'
  const safeUrl = new URL(url, window.location.href)
  safeUrl.username = ''
  safeUrl.password = ''
  safeUrl.search = ''
  safeUrl.hash = ''
  let response
  try {
    response = await fetch(url, options)
  } catch (error) {
    if (error.name === 'AbortError') throw error
    const message = `${method} ${safeUrl.href} failed (no HTTP response): ${error.message}`
    console.error(message)
    throw new Error(message, { cause: error })
  }
  if (!response.ok) {
    const body = await response.text()
    let message = body
    try {
      const error = JSON.parse(body).error?.message
      message = typeof error === 'string' ? error : error?.value || body
    } catch {}
    console.error(`${method} ${safeUrl.href} failed: HTTP ${response.status}: ${message}`)
    const requestError = new Error(`${method} ${safeUrl.href}: HTTP ${response.status}: ${message}`)
    requestError.status = response.status
    throw requestError
  }
  return response.status === 204 ? null : response.json()
}

async function loadFindings(signal) {
  const data = await readJson(`${serviceRoot}/Finding?$select=ID,object_name,line,endLine,rule,status,cleanCoreLevel&$filter=status%20eq%20'FIX%20REQUESTED'%20or%20status%20eq%20'FIX%20PROPOSED'%20or%20status%20eq%20'OPEN'&$orderby=object_name`, { signal })
  const list = data.value || []
  $('findings').replaceChildren(...list.map(finding => {
    const button = document.createElement('button')
    button.className = 'finding-item'
    const line = Number(finding.line)
    const location = `${finding.object_name || finding.object?.name || 'Unknown object'}:${Number.isInteger(line) && line > 0 ? line : '?'}`
    button.innerHTML = `<span class="grade-badge grade-${escapeHtml(finding.cleanCoreLevel)}">${escapeHtml(finding.cleanCoreLevel)}</span><strong>${escapeHtml(finding.object_name)}</strong><br><small>${escapeHtml(location)}</small><br>${escapeHtml(finding.rule)}<br><small>${escapeHtml(finding.status)}</small>`
    button.onclick = () => selectFinding(finding.ID)
    return button
  }))
  return list
}

async function selectFinding(id, options = {}) {
  if (fixPoll && fixPoll.id !== id) stopFixPolling()
  if (selectedFinding?.ID !== id) showAllCodeGaps = false
  selectedFinding = await readJson(`${serviceRoot}/Finding(${id})`, { signal: options.signal })
  if (selectedFinding.status === 'FIX REQUESTED' && !fixAwaitingResult) {
    fixAwaitingResult = id
  }
  if (fixAwaitingResult === id && !['OPEN', 'FIX REQUESTED'].includes(selectedFinding.status)) {
    fixAwaitingResult = null
  }
  const objectName = selectedFinding.object_name
  const versions = await readJson(`${serviceRoot}/ObjectVersion?$filter=objectName%20eq%20'${encodeURIComponent(objectName)}'&$orderby=versionNo%20desc&$top=1`, { signal: options.signal })
  currentVersion = versions.value?.[0]?.versionNo || 1
  currentSource = selectedFinding.currentCode || selectedFinding.sourceCode || versions.value?.[0]?.source || ''
  proposedSource = selectedFinding.proposedCode || ''
  const filter = encodeURIComponent(`object_name eq '${objectName.replace(/'/g, "''")}'`)
  const related = await readJson(`${serviceRoot}/Finding?$filter=${filter}&$select=ID,line,endLine`, { signal: options.signal })
  relatedFindingRanges = related.value || []

  $('detail-placeholder').hidden = true
  $('detail-content').hidden = false
  $('finding-title').textContent = `${locationText(selectedFinding)} · ${selectedFinding.rule}`
  $('finding-message').textContent = selectedFinding.message
  renderGradeBadge()
  renderStatusProgress()
  renderComparison()
  renderAIAssessment()
  const proposed = selectedFinding.status === 'FIX PROPOSED'
  $('fix-button').hidden = proposed || selectedFinding.status === 'APPROVED' || selectedFinding.status === 'REJECTED'
  $('fix-button').disabled = fixRequestInFlight || Boolean(fixAwaitingResult) || selectedFinding.status === 'FIX REQUESTED'
  $('approve-button').hidden = !proposed || !(selectedFinding.proposedCode ||
    selectedFinding.proposedCodeSection || selectedFinding.proposedCodeDiff)
  $('reject-button').hidden = !proposed
  const verified = /\bsyntax\s+(?:check\s+)?(?:passed|ok)\b/i.test(selectedFinding.aiVerified || '') &&
    /(?:ATC\s+re-run\b.*\bfinding\s+resolved\b|ATC\s+resolved|finding\s+resolved\b)/i.test(selectedFinding.aiVerified || '')
  $('approve-button').disabled = !proposed || !verified || selectedFinding.aiConfidence === 'LOW'
  $('reject-button').disabled = !proposed
  document.querySelectorAll('.finding-item').forEach((button, index) => button.classList.remove('selected'))
  sessionStorage.setItem('selectedFindingId', id)
  if (selectedFinding.status === 'FIX REQUESTED') startFixPolling(id, options.startedAt)
  else if (fixPoll?.id === id) stopFixPolling()
}

function stopFixPolling() {
  if (fixPoll?.timer) window.clearTimeout(fixPoll.timer)
  if (fixPoll?.controller) fixPoll.controller.abort()
  if (fixPoll?.waitingTimer) window.clearInterval(fixPoll.waitingTimer)
  fixPoll = null
  $('fix-waiting').hidden = true
}

function showFixWaiting(startedAt) {
  const elapsed = Math.floor((Date.now() - startedAt) / 1000)
  $('fix-waiting').textContent = `Waiting for the fix agent (${elapsed}s)`
  $('fix-waiting').hidden = false
}

function scheduleFixPoll(poll) {
  if (fixPoll !== poll || poll.timer) return
  poll.timer = window.setTimeout(() => {
    poll.timer = null
    pollFixStatus(poll)
  }, Math.max(0, Math.min(fixPollIntervalMs, fixPollTimeoutMs - (Date.now() - poll.startedAt))))
}

function startFixPolling(id, startedAt = Date.now()) {
  if (fixPoll?.id === id) return
  stopFixPolling()
  fixPoll = { id, startedAt, timer: null, controller: null, waitingTimer: null }
  showFixWaiting(startedAt)
  fixPoll.waitingTimer = window.setInterval(() => showFixWaiting(startedAt), 1000)
  scheduleFixPoll(fixPoll)
}

async function pollFixStatus(poll) {
  if (fixPoll !== poll) return
  if (selectedFinding?.ID !== poll.id || selectedFinding.status !== 'FIX REQUESTED') {
    stopFixPolling()
    return
  }
  if (Date.now() - poll.startedAt >= fixPollTimeoutMs) {
    showFixTimeout(poll)
    return
  }

  poll.controller = new AbortController()
  poll.timer = window.setTimeout(
    () => showFixTimeout(poll),
    fixPollTimeoutMs - (Date.now() - poll.startedAt)
  )
  let result
  try {
    const delivery = await readJson(`${serviceRoot}/getFixError`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ ID: poll.id }),
      signal: poll.controller.signal
    })
    if (fixPoll !== poll) return
    const deliveryError = typeof delivery === 'string' ? delivery : delivery?.value
    if (deliveryError) {
      stopFixPolling()
      showToast(`Fix result delivery failed: ${deliveryError}`)
      return
    }
    result = await readJson(`${serviceRoot}/Finding(${poll.id})?$select=ID,status,proposedCode,proposedCodeSection,proposedCodeDiff`, { signal: poll.controller.signal })
  } catch (error) {
    if (fixPoll !== poll) return
    window.clearTimeout(poll.timer)
    poll.timer = null
    poll.controller = null
    if (Date.now() - poll.startedAt >= fixPollTimeoutMs) {
      showFixTimeout(poll)
      return
    }
    showToast(`Unable to check fix status: ${error.message}`)
    scheduleFixPoll(poll)
    return
  }

  if (fixPoll !== poll) return
  window.clearTimeout(poll.timer)
  poll.timer = null
  poll.controller = null
  if (Date.now() - poll.startedAt >= fixPollTimeoutMs) {
    showFixTimeout(poll)
    return
  }
  const hasProposedCode = Boolean(result.proposedCode || result.proposedCodeSection || result.proposedCodeDiff)
  console.log('[fix-poll]', JSON.stringify({
    id: poll.id,
    status: result.status,
    hasProposedCode,
    elapsedSeconds: Math.floor((Date.now() - poll.startedAt) / 1000)
  }))
  if (result.status !== 'FIX REQUESTED' || hasProposedCode) {
    try {
      await selectFinding(poll.id)
      await loadFindings()
    } finally {
      stopFixPolling()
    }
    return
  }
  scheduleFixPoll(poll)
}

function showFixTimeout(poll) {
  stopFixPolling()
  showToast(`Fix agent timed out after ${fixPollTimeoutMs / 1000} seconds`, {
    label: 'Retry',
    onClick: () => retryFixStatus(poll.id)
  })
}

async function retryFixStatus(id) {
  $('toast').hidden = true
  if (selectedFinding?.ID !== id) return
  try {
    await selectFinding(id)
    if (fixAwaitingResult === id && selectedFinding.status === 'OPEN') {
      showToast('Fix request status is still unknown.', {
        label: 'Retry',
        onClick: () => retryFixStatus(id)
      })
    }
  } catch (error) {
    showToast(`Unable to check fix status: ${error.message}`, {
      label: 'Retry',
      onClick: () => retryFixStatus(id)
    })
  }
}

function renderComparison() {
  $('comparison').hidden = false
  $('reason').textContent = `Why it changes: ${plainReason(selectedFinding.message)}`
  if (!proposedSource) {
    $('change-count').textContent = '0 lines removed, 0 added'
    $('before-after').textContent = ''
    renderNoFix()
    return
  }
  const diff = LineDiff.diffLines(currentSource, proposedSource)
  $('change-count').textContent = `${diff.removed} lines removed, ${diff.added} added`
  if (selectedFinding.status === 'FIX PROPOSED') {
    $('before-after').textContent = `Before: ${selectedFinding.cleanCoreLevel || '-'}, After: ${selectedFinding.cleanCoreLevelAfterFix || '-'}`
  } else {
    $('before-after').textContent = ''
  }
  diffMode === 'side' ? renderSide(diff) : renderInline(diff)
}

function lineInRange(line, start, end = start) {
  const value = Number(line)
  return Number.isInteger(value) && value >= Number(start) && value <= Number(end)
}

function isProblemRow(row, side) {
  if (side !== 'left' || row.currentLine == null) return false
  return lineInRange(row.currentLine, selectedFinding.line, selectedFinding.endLine || selectedFinding.line)
}

function isRelatedRow(row) {
  return row.currentLine != null && relatedFindingRanges.some(finding =>
    finding.ID !== selectedFinding.ID &&
    lineInRange(row.currentLine, finding.line, finding.endLine || finding.line)
  )
}

function rowText(row, side) {
  return side === 'current'
    ? row.currentText ?? row.text ?? ''
    : row.proposedText ?? row.text ?? ''
}

function isBlankDiffRow(row) {
  const texts = []
  if (row.currentLine != null) texts.push(rowText(row, 'current'))
  if (row.proposedLine != null) texts.push(rowText(row, 'proposed'))
  return texts.length > 0 && texts.every(text => /^\s*$/.test(text))
}

function lineRangeForRows(rows, side) {
  const lines = rows
    .map(row => side === 'current' ? row.currentLine : row.proposedLine)
    .filter(line => Number.isInteger(line))
  return lines.length ? { start: lines[0], end: lines[lines.length - 1] } : null
}

function foldDiffRows(rows) {
  const output = []
  for (let index = 0; index < rows.length;) {
    const row = rows[index]
    if (!isBlankDiffRow(row) || isProblemRow(row, 'left') || isRelatedRow(row)) {
      output.push({ row })
      index++
      continue
    }

    let end = index + 1
    while (
      end < rows.length &&
      isBlankDiffRow(rows[end]) &&
      !isProblemRow(rows[end], 'left') &&
      !isRelatedRow(rows[end])
    ) end++

    const gap = rows.slice(index, end)
    if (gap.length >= blankGapFoldThreshold && !showAllCodeGaps) {
      output.push({
        fold: true,
        current: lineRangeForRows(gap, 'current'),
        proposed: lineRangeForRows(gap, 'proposed')
      })
    } else {
      gap.forEach(blankRow => output.push({ row: blankRow }))
    }
    index = end
  }
  return output
}

function hasFoldableGap(rows) {
  let length = 0
  for (const row of rows) {
    if (isBlankDiffRow(row) && !isProblemRow(row, 'left') && !isRelatedRow(row)) {
      length++
      if (length >= blankGapFoldThreshold) return true
    } else {
      length = 0
    }
  }
  return false
}

function foldMarker(fold, proposedOffset = 0) {
  const ranges = []
  if (fold.current) ranges.push(`lines ${fold.current.start}-${fold.current.end}`)
  if (fold.proposed) {
    const start = fold.proposed.start + proposedOffset
    const end = fold.proposed.end + proposedOffset
    const currentMatches = fold.current &&
      fold.current.start === start && fold.current.end === end
    if (!currentMatches) ranges.push(`proposed lines ${start}-${end}`)
  }
  return `... ${ranges.join('; ')} hidden ...`
}

function proposedLineNumber(row, offset) {
  return row.proposedLine == null ? '' : String(row.proposedLine + offset)
}

function proposedLineOffset(diff) {
  const firstProposed = diff.rows.find(row => row.proposedLine != null)
  if (!firstProposed) return 0
  const findingLine = Number(selectedFinding.line)
  const unchangedPrefix = diff.rows.some(row =>
    row.type === 'unchanged' && row.currentLine < findingLine
  )
  return unchangedPrefix ? 0 : Math.max(0, findingLine - firstProposed.proposedLine)
}

function locationText(finding) {
  const objectName = finding.object_name || finding.object?.name || 'Unknown object'
  const context = [finding.includeName, finding.methodName].filter(Boolean)
  const object = [objectName, ...context].join(' / ')
  const start = Number(finding.line)
  const end = Number(finding.endLine)
  const location = Number.isInteger(start) && start > 0
    ? end > start ? `${start}-${end}` : String(start)
    : '?'
  return `${object}:${location}`
}

function renderCodeView(grid, rows, proposalOffset = 0) {
  const view = document.createElement('div')
  view.className = 'code-view'
  const location = document.createElement('div')
  location.className = 'code-location'
  location.textContent = locationText(selectedFinding)
  view.append(location)

  if (hasFoldableGap(rows)) {
    const tools = document.createElement('div')
    tools.className = 'code-view-tools'
    const toggle = document.createElement('button')
    toggle.type = 'button'
    toggle.textContent = showAllCodeGaps ? 'Show Less' : 'Show More'
    toggle.setAttribute('aria-expanded', String(showAllCodeGaps))
    toggle.onclick = () => {
      showAllCodeGaps = !showAllCodeGaps
      renderComparison()
    }
    tools.append(toggle)
    view.append(tools)
  }

  view.append(grid)
  $('diff').replaceChildren(view)
}

function setCodeText(element, text, hasSourceLine) {
  element.textContent = hasSourceLine
    ? text === '' ? '\u00a0' : text
    : ''
}

function renderNoFix() {
  const grid = document.createElement('div')
  grid.className = 'diff-grid no-fix-grid'
  const headers = ['Current code (ECC)', 'S/4HANA compatible code']
  grid.append(...headers.flatMap(title => {
    const number = document.createElement('div')
    number.className = 'diff-header'
    const code = document.createElement('div')
    code.className = 'diff-header'
    code.textContent = title
    return [number, code]
  }))

  const rows = LineDiff.numberLines(currentSource).map(({ text, lineNumber }) => ({
    type: 'unchanged',
    currentLine: lineNumber,
    currentText: text,
    proposedLine: null,
    proposedText: ''
  }))
  for (const item of foldDiffRows(rows)) {
    if (item.fold) {
      const currentNumber = document.createElement('div')
      currentNumber.className = 'line-no'
      const currentCode = document.createElement('div')
      currentCode.className = 'code fold-marker'
      currentCode.textContent = foldMarker(item.fold)
      const proposedNumber = document.createElement('div')
      proposedNumber.className = 'line-no'
      const proposedCode = document.createElement('div')
      proposedCode.className = 'code'
      grid.append(currentNumber, currentCode, proposedNumber, proposedCode)
      continue
    }

    const row = item.row
    const currentNumber = document.createElement('div')
    currentNumber.className = `line-no${isProblemRow(row, 'left') ? ' problem-number' : isRelatedRow(row) ? ' related-number' : ''}`
    currentNumber.textContent = String(row.currentLine)
    const currentCode = document.createElement('div')
    currentCode.className = `code${isProblemRow(row, 'left') ? ' problem-code' : isRelatedRow(row) ? ' related-code' : ''}`
    setCodeText(currentCode, row.currentText, true)
    const proposedNumber = document.createElement('div')
    proposedNumber.className = 'line-no'
    const proposedCode = document.createElement('div')
    proposedCode.className = 'code no-fix-placeholder'
    proposedCode.textContent = row.currentLine === 1 ? 'No fix yet. Click Fix with agent.' : ''
    grid.append(currentNumber, currentCode, proposedNumber, proposedCode)
  }
  renderCodeView(grid, rows)
}

function plainReason(message) {
  const text = String(message || '').trim()
  if (!text) return 'The reported ABAP issue is corrected.'
  return text.endsWith('.') ? text : `${text}.`
}

function renderAIAssessment() {
  const assessment = selectedFinding || {}
  const present = value => {
    const text = String(value ?? '').trim()
    return text && text !== '-' && !/^not assessed$/i.test(text) ? text : ''
  }
  const renderFields = fields => fields.map(([label, value]) => {
    const text = present(value)
    return text ? `<article class="assessment-field"><strong>${escapeHtml(label)}</strong><span>${escapeHtml(text)}</span></article>` : ''
  }).join('')
  $('ai-assessment-grid').innerHTML = renderFields([
    ['Status', present(assessment.fixResultStatus) || assessment.status],
    ['What we found', present(assessment.aiChange) || assessment.message]
  ])
  $('ai-next-step').innerHTML = renderFields([
    ['Next step', present(assessment.aiRecommendation) || assessment.fixNextAction]
  ])
  const details = renderFields([
    ['Risk', assessment.aiRisk],
    ['Verification', assessment.aiVerified],
    ['Assumptions', assessment.aiAssumed],
    ['Confidence', assessment.aiConfidence],
    ['Confidence reason', assessment.aiConfidenceReason],
    ['Recommended action', assessment.aiRecommendedAction || assessment.aiAction],
    ['Program purpose', assessment.programPurpose],
    ['Retirement evidence', assessment.retirementEvidence],
    ['Owner questions', assessment.ownerQuestions]
  ])
  $('ai-details-grid').innerHTML = details
  $('ai-details').hidden = !details
  $('ai-details').open = false

  const proposed = String(assessment.proposedCode || '').trim()
  const block = $('proposed-code-block')
  $('proposed-code-heading').hidden = !proposed
  const unverified = $('unverified-proposal')
  if (!proposed) {
    block.hidden = true
    unverified.hidden = true
  } else {
    const verification = String(assessment.aiVerified || '')
    const isVerified = /\bsyntax\s+(?:check\s+)?(?:passed|ok)\b/i.test(verification) &&
      /(?:ATC\s+re-run\b.*\bfinding\s+resolved\b|ATC\s+resolved|finding\s+resolved\b)/i.test(verification)
    unverified.hidden = isVerified
    unverified.textContent = isVerified ? '' : 'Unverified suggestion'

    const diff = LineDiff.diffLines(currentSource, proposed)
    const addedLines = new Set(diff.rows
      .filter(row => row.type === 'added' || row.type === 'modified')
      .map(row => row.proposedLine)
      .filter(Boolean))
    block.hidden = false
    block.innerHTML = proposed.split('\n').map((line, index) =>
      `<span class="${addedLines.has(index + 1) ? 'added-code-line' : ''}">${escapeHtml(line)}\n</span>`
    ).join('')
  }
}

function renderGradeBadge() {
  const badge = $('grade-badge')
  const level = selectedFinding.cleanCoreLevel || '-'
  badge.hidden = false
  badge.className = `grade-badge grade-${level}`
  badge.textContent = `Clean core ${level}`
  badge.onclick = event => {
    event.stopPropagation()
    openGradePopover(badge)
  }
}

function openGradePopover(anchor) {
  const levels = {
    A: 'uses released APIs and extension points only',
    B: 'uses classic APIs',
    C: 'uses internal or unreleased objects',
    D: 'changes standard objects or tables directly'
  }
  const current = selectedFinding.cleanCoreLevel || '-'
  const after = selectedFinding.cleanCoreLevelAfterFix || '-'
  const popover = $('grade-popover')
  popover.innerHTML = `<strong>Clean Core levels</strong>${Object.entries(levels).map(([level, description]) =>
    `<div class="grade-level ${level === current ? 'highlighted' : ''}">
      <span class="grade-badge grade-${level}">${level}</span>
      <span>${escapeHtml(description)}</span>
    </div>`).join('')}
    <p>${escapeHtml(selectedFinding.cleanCoreReason || 'No clean-core reason provided.')}</p>
    <p><strong>After the fix: level ${escapeHtml(after)}</strong></p>`
  const rect = anchor.getBoundingClientRect()
  popover.style.left = `${rect.left}px`
  popover.style.top = `${rect.bottom + 8}px`
  popover.hidden = false
}

document.addEventListener('click', event => {
  if (!event.target.closest('#grade-popover') && !event.target.closest('#grade-badge')) {
    const popover = $('grade-popover')
    if (popover) popover.hidden = true
  }
})

function renderSide(diff) {
  const grid = document.createElement('div')
  grid.className = 'diff-grid'
  const leftHeaderNo = document.createElement('div')
  leftHeaderNo.className = 'diff-header'
  const leftHeader = document.createElement('div')
  leftHeader.className = 'diff-header'
  leftHeader.textContent = 'Current code (ECC)'
  const rightHeaderNo = document.createElement('div')
  rightHeaderNo.className = 'diff-header'
  const rightHeader = document.createElement('div')
  rightHeader.className = 'diff-header'
  rightHeader.textContent = 'S/4HANA compatible code'
  grid.append(leftHeaderNo, leftHeader, rightHeaderNo, rightHeader)

  const proposalOffset = proposedLineOffset(diff)
  for (const item of foldDiffRows(diff.rows)) {
    if (item.fold) {
      const leftNo = document.createElement('div')
      leftNo.className = 'line-no'
      const left = document.createElement('div')
      left.className = 'code fold-marker'
      left.textContent = foldMarker(item.fold)
      const rightNo = document.createElement('div')
      rightNo.className = 'line-no'
      const right = document.createElement('div')
      right.className = 'code fold-marker'
      right.textContent = foldMarker(item.fold, proposalOffset)
      grid.append(leftNo, left, rightNo, right)
      continue
    }

    const row = item.row
    const leftNo = document.createElement('div')
    leftNo.className = `line-no${isProblemRow(row, 'left') ? ' problem-number' : isRelatedRow(row) ? ' related-number' : ''}`
    leftNo.textContent = row.currentLine ?? ''
    const left = document.createElement('div')
    left.className = `code${isProblemRow(row, 'left') ? ' problem-code' : isRelatedRow(row) ? ' related-code' : row.type === 'removed' || row.type === 'modified' ? ' removed' : ''}`
    setCodeText(left, rowText(row, 'current'), row.currentLine != null)
    const rightNo = document.createElement('div')
    rightNo.className = `line-no${row.type === 'added' || row.type === 'modified' ? ' replacement-number' : ''}`
    rightNo.textContent = proposedLineNumber(row, proposalOffset)
    const right = document.createElement('div')
    right.className = `code${row.type === 'added' || row.type === 'modified' ? ' added' : ''}`
    setCodeText(right, rowText(row, 'proposed'), row.proposedLine != null)
    grid.append(leftNo, left, rightNo, right)
  }
  renderCodeView(grid, diff.rows, proposalOffset)
}

function renderInline(diff) {
  const grid = document.createElement('div')
  grid.className = 'inline-grid'
  const currentHeader = document.createElement('div')
  currentHeader.className = 'diff-header inline-current-header'
  currentHeader.textContent = 'Current code (ECC)'
  const proposedHeader = document.createElement('div')
  proposedHeader.className = 'diff-header inline-proposed-header'
  proposedHeader.textContent = 'S/4HANA compatible code'
  grid.append(currentHeader, proposedHeader)

  const proposalOffset = proposedLineOffset(diff)
  for (const item of foldDiffRows(diff.rows)) {
    if (item.fold) {
      const currentNo = document.createElement('div')
      currentNo.className = 'line-no'
      const currentCode = document.createElement('div')
      currentCode.className = 'code fold-marker'
      currentCode.textContent = foldMarker(item.fold)
      const proposedNo = document.createElement('div')
      proposedNo.className = 'line-no'
      const proposedCode = document.createElement('div')
      proposedCode.className = 'code fold-marker'
      proposedCode.textContent = foldMarker(item.fold, proposalOffset)
      grid.append(currentNo, currentCode, proposedNo, proposedCode)
      continue
    }

    const row = item.row
    const currentNo = document.createElement('div')
    currentNo.className = `line-no${isProblemRow(row, 'left') ? ' problem-number' : isRelatedRow(row) ? ' related-number' : ''}`
    currentNo.textContent = row.currentLine ?? ''
    const currentCode = document.createElement('div')
    currentCode.className = `code${row.type === 'removed' || row.type === 'modified' ? ' inline-removed' : ''}${isProblemRow(row, 'left') ? ' problem-code' : isRelatedRow(row) ? ' related-code' : ''}`
    setCodeText(currentCode, rowText(row, 'current'), row.currentLine != null)

    const proposedNo = document.createElement('div')
    proposedNo.className = `line-no${row.type === 'added' || row.type === 'modified' ? ' replacement-number' : ''}`
    proposedNo.textContent = proposedLineNumber(row, proposalOffset)
    const proposedCode = document.createElement('div')
    proposedCode.className = `code${row.type === 'added' || row.type === 'modified' ? ' inline-added' : ''}`
    setCodeText(proposedCode, rowText(row, 'proposed'), row.proposedLine != null)
    grid.append(currentNo, currentCode, proposedNo, proposedCode)
  }
  renderCodeView(grid, diff.rows, proposalOffset)
}

async function runAction(action) {
  if (!selectedFinding) return
  const comment = $('comment').value.trim()
  const id = selectedFinding.ID
  let result
  try {
    result = await readJson(`${serviceRoot}/Finding(${id})/${action}`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ comment })
    })
  } catch (error) {
    if (action === 'approveFix' && error.status === 403) {
      window.alert(error.message)
      return
    }
    throw error
  }
  await selectFinding(id)
  await loadFindings()
  if (action === 'approveFix') {
    const version = await getLatestVersion(selectedFinding.object_name)
    showToast(`Approved, version ${version} created`)
  } else {
    showToast('Rejected')
  }
}

$('fix-button').onclick = async () => {
  if (!selectedFinding || fixRequestInFlight || fixAwaitingResult || fixPoll || selectedFinding.status === 'FIX REQUESTED') return
  const id = selectedFinding.ID
  const startedAt = Date.now()
  const controller = new AbortController()
  const timeout = window.setTimeout(() => controller.abort(), fixRequestTimeoutMs)
  fixRequestInFlight = true
  fixAwaitingResult = id
  let requestAccepted = false
  $('fix-button').disabled = true
  try {
    await readJson(`${serviceRoot}/Finding(${id})/fix`, { method: 'POST', signal: controller.signal })
    requestAccepted = true
    window.clearTimeout(timeout)
    await selectFinding(id, { startedAt })
    await loadFindings()
    if (selectedFinding.status === 'OPEN') {
      showToast('Fix request status is still unknown.', {
        label: 'Retry',
        onClick: () => retryFixStatus(id)
      })
    } else {
      showToast(selectedFinding.status === 'FIX REQUESTED' ? 'Fix requested; waiting for the agent' : 'Fix proposed')
    }
  } catch (error) {
    if (fixPoll?.id === id) stopFixPolling()
    if (!requestAccepted && error.status) fixAwaitingResult = null
    showToast(controller.signal.aborted
      ? `Fix request timed out after ${fixRequestTimeoutMs / 1000} seconds`
      : `Unable to request fix: ${error.message}`, fixAwaitingResult === id ? {
      label: 'Retry',
      onClick: () => retryFixStatus(id)
    } : undefined)
  } finally {
    window.clearTimeout(timeout)
    if (!fixPoll) $('fix-waiting').hidden = true
    fixRequestInFlight = false
    $('fix-button').disabled = Boolean(fixAwaitingResult || fixPoll) || selectedFinding?.status === 'FIX REQUESTED'
  }
}
$('approve-button').onclick = () => runAction('approveFix')
$('reject-button').onclick = () => runAction('rejectFix')
$('side-button').onclick = () => setMode('side')
$('inline-button').onclick = () => setMode('inline')
$('overflow-button').onclick = event => {
  event.stopPropagation()
  const menu = $('overflow-menu')
  menu.hidden = !menu.hidden
  $('overflow-button').setAttribute('aria-expanded', String(!menu.hidden))
}
$('delete-button').onclick = async () => {
  if (!selectedFinding) return
  if (!window.confirm(`Delete finding ${selectedFinding.rule} for ${selectedFinding.object_name}?`)) return
  await fetch(`${serviceRoot}/Finding(${selectedFinding.ID})`, { method: 'DELETE' })
  stopFixPolling()
  sessionStorage.removeItem('selectedFindingId')
  selectedFinding = null
  $('detail-content').hidden = true
  $('detail-placeholder').hidden = false
  $('overflow-menu').hidden = true
  await loadFindings()
  showToast('Finding deleted')
}

document.addEventListener('click', event => {
  if (!event.target.closest('.overflow')) {
    $('overflow-menu').hidden = true
    $('overflow-button').setAttribute('aria-expanded', 'false')
  }
})

function renderStatusProgress() {
  const status = selectedFinding.status
  const approved = status === 'APPROVED'
  const proposed = status === 'FIX PROPOSED' || approved
  const steps = [
    ['Open', true],
    ['Fix proposed', proposed],
    ['Approved', approved]
  ]
  $('status-progress').innerHTML = steps.map(([label, active]) =>
    `<div class="status-step${active ? ' active' : ''}">${escapeHtml(label)}</div>`
  ).join('')
}

function showToast(message, action) {
  const toast = $('toast')
  toast.replaceChildren(document.createTextNode(message))
  toast.hidden = false
  window.clearTimeout(showToast.timer)
  if (action) {
    const button = document.createElement('button')
    button.className = 'primary'
    button.textContent = action.label
    button.onclick = action.onClick
    toast.append(document.createTextNode(' '), button)
  } else {
    showToast.timer = window.setTimeout(() => { toast.hidden = true }, 3500)
  }
}

async function getLatestVersion(objectName) {
  const data = await readJson(`${serviceRoot}/ObjectVersion?$filter=objectName%20eq%20'${encodeURIComponent(objectName)}'&$orderby=versionNo%20desc&$top=1`)
  return data.value?.[0]?.versionNo || 1
}

function setMode(mode) {
  diffMode = mode
  $('side-button').classList.toggle('active', mode === 'side')
  $('inline-button').classList.toggle('active', mode === 'inline')
  if (proposedSource) renderComparison()
}

function escapeHtml(value) {
  return String(value ?? '').replace(/[&<>"']/g, char => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[char])
}

window.addEventListener('pagehide', stopFixPolling)
window.addEventListener('pageshow', event => {
  if (event.persisted && selectedFinding) selectFinding(selectedFinding.ID)
})
async function openDashboard() {
  const findings = await loadFindings()
  const id = sessionStorage.getItem('selectedFindingId')
  if (id && findings.some(finding => String(finding.ID) === id)) await selectFinding(id)
  else if (id) sessionStorage.removeItem('selectedFindingId')
}

$('dashboard').hidden = false
document.addEventListener('DOMContentLoaded', () => {
  openDashboard().catch(error => showToast(`Unable to load findings: ${error.message}`))
})
