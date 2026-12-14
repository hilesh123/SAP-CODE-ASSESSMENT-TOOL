const path = require('node:path')
const fs = require('node:fs')
const { PLAYBOOKS, STRATEGY } = require('./srv/shared/fix-agent/playbooks')

function buildTask(findingId, requestFilePath) {
  if (!/^[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}$/i.test(findingId || '')) {
    throw new Error('A selected finding ID is required')
  }
  if (typeof requestFilePath !== 'string' || !path.isAbsolute(requestFilePath)) {
    throw new Error('An absolute request file path is required')
  }
  const request = path.resolve(requestFilePath)
  if (path.basename(request).toLowerCase() !== `${findingId.toLowerCase()}.md` ||
      path.basename(path.dirname(request)).toLowerCase() !== 'requests' ||
      path.basename(path.dirname(path.dirname(request))).toLowerCase() !== '.s4-fix') {
    throw new Error('The request path must match the selected finding ID')
  }
  const contents = fs.readFileSync(request, 'utf8')
  const rule = contents.match(/^- Rule:\s*([A-Z0-9_]+)\s*$/im)?.[1]?.toUpperCase()
  if (!rule) throw new Error('The request must include a Rule')
  const playbook = PLAYBOOKS[rule]
  const guidance = playbook && playbook.strategy !== STRATEGY.MANUAL
    ? `\nPlaybook change: ${playbook.change}\nPlaybook replacement: ${playbook.replacement}` +
      (playbook.before ? `\nBefore example:\n${playbook.before}` : '') +
      (playbook.after ? `\nAfter example:\n${playbook.after}` : '') +
      (playbook.strategy === STRATEGY.ASSISTED ? '\nMark the result "needs functional review".' : '')
    : ''
  return `Process ONLY finding ${findingId}. Read ONLY this request file: ${request}
1. Read the finding and complete original source from that exact file. Replace every <ID> below with ${findingId}.
2. Do not search for or process any other request.
3. Do not put the full program in the delivery payload. If proposing edits, save the complete fixed program to .s4-fix\\results\\<ID>.abap and include its relative path as fullProgramFile. If you cannot fix safely, write an explicit REVIEW_REQUIRED outcome and recommendedAction with an empty edits array and a concrete recommendation; do not copy the program. Create a compact JSON patch with fields confidence (HIGH|MEDIUM|LOW), confidenceReason, recommendedAction (AUTO_FIX|REVIEW_REQUIRED|MANUAL_FIX_ONLY|RETIRE_CANDIDATE), risk, whatChanged, verification, assumptions, recommendation, action, change, verified, assumed, programPurpose, outcome, retirementEvidence, ownerQuestions, and edits. Keep the legacy fields action, risk, verified, change, assumed, and recommendation. For a RETIRE_CANDIDATE, include the purpose class and code-visible purpose, evidence supporting retirement, owner questions, and no edits; do not propose or delete code. Each edit must include exact unique find and replace strings, original 1-based originalLineStart/originalLineEnd, up to three unchanged contextBefore/contextAfter lines, and a unifiedDiff. Use an empty edits array when no source change is proposed. Do not use overlapping edits. Never present a direct standard-table write as resolved or HIGH: use MANUAL_FIX_ONLY. In assumptions and recommendation, state code-visible facts only; prefix owner-dependent checks with "unconfirmed:". For writes, use one authority check before the first write to each table, understand DML sy-subrc values before checking them, and add a REVIEW comment if rollback or stopping changes behavior.
4. Save the JSON patch to .s4-fix\\results\\<ID>.json. Include the exact program and original line from the request in JSON fields "program" and "line". The result watcher must submit only this JSON patch as fixedSource, never the full .abap program. Do not submit a second copy directly when the watcher is active.
5. If .s4-fix\\results\\<ID>.error.txt appears, read it, correct the JSON result and save the file again.
Lead with what can be done and give a concrete next action in recommendation. Lack of verification alone is not a reason to omit an otherwise safe edit; record verification as not run. For a direct standard-table write, keep MANUAL_FIX_ONLY. If a behavior-preserving isolating edit is safe, propose one method with an empty-input guard, a condition, an understood sy-subrc check, and a comment that the replacement is to be confirmed; otherwise leave edits empty and explain the safest interim action. Isolation is not a Clean Core fix.
Do not approve anything. The reviewer approves or rejects in the Fiori app.${guidance}`
}

async function trigger(findingId, requestFilePath) {
  const vscode = require('vscode')
  try {
    await vscode.commands.executeCommand('workbench.action.chat.open', {
      query: buildTask(findingId, requestFilePath),
      mode: 'abap-fix'
    })
  } catch (e) {
    vscode.window.showWarningMessage(`Fix requested. Open the abap-fix agent in Copilot Chat. (${e.message})`)
  }
}

module.exports = { buildTask, trigger }