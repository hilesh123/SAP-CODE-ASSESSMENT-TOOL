# Code Assessment PoC

## Requirements

- Node.js 18 or newer
- npm

## Install, build, test, and run

From the project directory, run:

```powershell
npm install
npm run build
npm test
npm start
```

`npm run build` type-checks and emits the TypeScript files to `dist`. CAP loads
the mock client from `src` at runtime through `tsx`; `npm start` and `npm run
watch` do not require a separate build first.

To run CAP with automatic reload:

```powershell
npm run watch
```

The health endpoint test uses Node's built-in test runner and starts a local
HTTP server for the registered `/health` route.

## Check the running service

With CAP running at its default address (`http://localhost:4004`), check health:

```powershell
curl.exe -i http://localhost:4004/health
```

Get the current source for a mock object (the response contains its source):

```powershell
curl.exe -i -X POST http://localhost:4004/odata/v4/mock-assessment/getSource `
  -H "Content-Type: application/json" `
  --data-raw '{"objectName":"ZSD_ORDER_RPT"}'
```

## Fix result delivery

The `submitFix` action accepts JSON patches that include `program` and `line`
matching the selected finding. Results without those fields, including legacy
plain ABAP submissions, are rejected rather than attached to an unknown finding.
The Copilot task builder requires both the selected ID and its absolute
`.s4-fix\requests\<ID>.md` path; the request creator and result watcher must pass
that context and submit the JSON patch. The standalone dashboard loads directly.
Request files contain the finding details and source.
If an agent cannot safely propose an edit, it can deliver a review-required
JSON result with an empty edits array and no copied program.

The Fiori finding page shows Details, AI assessment, Current code, and Proposed
code as cards on one responsive page. The Test mode banner appears when `FIX_MODE=mock`
and no `FIX_AGENT_URL` is configured.

Manual playbooks immediately return a review-required assessment without an agent task.
Other playbooks wait up to five minutes for the agent and show elapsed time.
The initial fix HTTP request has a 30-second timeout. Retry checks the existing
request rather than starting another while its outcome is pending. HTTP error
logs omit URL credentials and query strings.

## Mock data and ECC imports

On startup, CAP seeds the sample programs and their version-1 source only when
`MockObject` is empty. It does not clear existing database rows. It also scans
`db/real` recursively for `.abap`, `.txt`, and `.xlsx` files and prints a
scan and grade summary. CSV files such as `index.csv` are
treated as catalogs, not source. The program column in `index.csv` supplies
names for indexed files without a `REPORT` or `PROGRAM` declaration; files with
declarations use those names. XLSX worksheets are read in workbook order, with
each row treated as source text; a leading numeric cell is treated as an
exported line number and omitted.

Files are split at static `REPORT` or `PROGRAM` statements; the statement's
name is uppercased for the object name. `INCLUDE` statements within a program
remain in that program's source. Include-only files and files without a
splittable program declaration are skipped and reported. Existing imported real
objects are rescanned; the mock objects are excluded. Include sources are read
from `db/real/includes` when present.

Set `REAL_IMPORT_LIMIT` to a non-negative integer to limit the number of real
programs processed at startup; by default all are processed. For example:

```powershell
$env:REAL_IMPORT_LIMIT = "100"
npm start
```
