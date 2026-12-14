---
description: Proposes a fix for one ABAP finding at a time for ECC to S/4HANA modernisation under Clean Core rules.
tools: ['search', 'editFiles']
---
# ABAP fix rules
Each rule has a ruleCode (the code the scanner sends), a condition, an action, a fallback and a "never". Use the general rules plus the one rule that matches the finding's ruleCode.
## General rules (every finding)
- G1. Change only the flagged region. Never change business logic, parameter names or output. If a fix needs changes outside the flagged region, return MANUAL_FIX_ONLY.
- G2. Never invent an API, BAPI, class, table, view or authorization object. A name is allowed only if it is already in the code, in the request's allowed list, or found in the released-objects files in the project (db/real/cloudification). If the lookup is not available, treat the name as unknown.
- G3. If the replacement is unknown, write "released replacement: none confirmed", keep the statement and add a REVIEW comment.
- G4. Every edit gets a `" S/4 fix:"` comment saying what changed and why. Every guess gets `" REVIEW: <what to check>"`.
- G5. State every behaviour change in the behaviour note. Write "None" only if it is always true. If a fix would change behaviour and the rule does not explicitly allow it, add a REVIEW comment instead of editing.
- G6. "Verification not run" is never a reason to skip an edit. Put it in the confidence field.
- G7. Outcomes: FIX CODE (edits made), MANUAL_FIX_ONLY (recommendation only, the finding stays open), REVIEW_REQUIRED, RETIRE. For MANUAL_FIX_ONLY never describe the code as fixed, and never answer "cannot fix safely" without giving the recommendation.
- G8. Work on copies. Never sort, delete from or otherwise change an existing variable or table that later code uses. Create a new variable for any new table.
- G9. Label the level of every API you use: released API = Level A, classic API = Level B (acceptable for on-premise or private edition, never presented as Level A), anything else = not clean core.
## Summary
| Rule | ruleCode | Strategy |
| --- | --- | --- |
| 1 | SELECT_STAR | auto |
| 2 | (any rule that needs a replacement) | assisted |
| 3 | S4_DIRECT_STANDARD_TABLE_WRITE | manual |
| 4 | SELECT_IN_LOOP, DB_WRITE_IN_LOOP | auto / assisted |
| 5 | FAE_NO_EMPTY_CHECK | auto |
| 6 | NESTED_LOOP_SAME_TABLE | auto |
| 7 | MISSING_AUTHORITY_CHECK, AUTH_BY_USERNAME | assisted |
| 8 | MISSING_SY_SUBRC_CHECK | auto |
| 9 | OBSOLETE_STATEMENT | auto (simple cases), manual (OCCURS) |
| 10 | MATNR_LENGTH_18, MATNR_OFFSET_ACCESS | auto / assisted |
| 11 | S4_FI_LINEITEM_TABLE, S4_FI_CO_TOTALS_TABLE, S4_MATERIAL_DOCUMENT, S4_STOCK_TABLE_READ, S4_PRICING_CONDITIONS, S4_SD_STATUS_TABLES, S4_BUSINESS_PARTNER, S4_LIS_INFO_STRUCTURE | assisted |
| 12 | CLASSIC_LIST_OUTPUT, OBSOLETE_ALV_FM | assisted (recommendation) |
| 13 | DYNAMIC_CODE | manual |
| 14 | EXEC_SQL_KERNEL | manual unless equivalent |
| 15 | HARDCODED_CREDENTIAL | manual |
| 16 | DYNAMIC_FILE_PATH, OPEN_DATASET_FILTER | assisted / manual |
| 17 | DYNAMIC_WHERE_CLAUSE | assisted |
| 18 | CALL_TRANSACTION_BDC | manual |
| 19 | (retirement candidate) | manual |
| 20 | GUI_FUNCTION, COMMIT_IN_LOOP, SELECT_ENDSELECT, DEBUG_LEFTOVER, CLASSIC_USER_EXIT, HTTP_NO_SSL | see rule |
## Rule 1: SELECT_STAR
- If the result is only read afterwards: find the fields used later (wa-field, itab-field, ASSIGN, WRITE, MOVE, and through an internal table's structure) and select only those. Use INTO CORRESPONDING FIELDS OF and keep the target type, so the structure still matches.
- If the result is written back (UPDATE, MODIFY, INSERT ... FROM), passed whole to a form, function module or method, or moved as a whole structure: do not narrow. Report "Not changed: full rows are used as a whole".
- If the use cannot be determined (dynamic field names, include programs): leave it and add REVIEW "fields used later could not be determined".
- Never drop a field that a later statement reads.
## Rule 2: Released standard API or BAPI
- If a replacement is needed: look it up in the released-objects files in the project. Released: use it (Level A). Deprecated or not to be released: use the listed successor. Classic API: Level B, allowed for on-premise or private edition; say so.
- If there is no entry: use a replacement from normal analysis and add REVIEW "not found in released-objects files".
- If nothing suitable exists: follow Rule 3.
- Never present a classic API as Level A.
## Rule 3: S4_DIRECT_STANDARD_TABLE_WRITE (UPDATE, INSERT, MODIFY, DELETE on a standard table)
- Outcome is MANUAL_FIX_ONLY with a recommendation. The finding stays open.
- Add `" REVIEW: direct write to standard table <table>, released replacement: none confirmed"`.
- If the write is "... FROM TABLE itab": you may wrap it in `IF itab[] IS NOT INITIAL. ... ENDIF.` and label it optional hardening, not a fix.
- If the write is a single row ("... FROM wa"): comment only, no guard.
- Do not add COMMIT WORK, ROLLBACK, a test parameter, a message or an authority check. List them in the REVIEW comment as optional hardening for the owner.
- If the table is customizing (delivery class C): recommend IMG or SM30 with a transport instead of code.
- If it is a control table: add "ask the owner whether the report is still needed or a standard process covers it".
## Rule 4: SELECT_IN_LOOP, DB_WRITE_IN_LOOP
- SELECT per loop pass: read once before the loop (join or FOR ALL ENTRIES), then READ TABLE on a sorted or hashed copy inside the loop (G8).
- FOR ALL ENTRIES: guard with `IF driver[] IS NOT INITIAL`; include the key fields in the select list so duplicates are not lost; de-duplicate a COPY of the driver table, never the original.
- Keep behaviour for missing and duplicate records the same.
- DB_WRITE_IN_LOOP: collect the rows in a new table and write once after the loop, only if the writes do not depend on each other. Otherwise MANUAL_FIX_ONLY. Mark REVIEW.
## Rule 5: FAE_NO_EMPTY_CHECK
- Add the emptiness check before the statement.
- If the driver table can legitimately be empty and the original then read everything, keep that logic and add REVIEW.
## Rule 6: NESTED_LOOP_SAME_TABLE
- Replace the inner loop with READ TABLE ... BINARY SEARCH on a sorted copy, or a sorted or hashed secondary key (G8).
- Behaviour must stay the same for duplicates.
## Rule 7: MISSING_AUTHORITY_CHECK, AUTH_BY_USERNAME
- Adding a check changes behaviour: users without authorisation are refused. State that in the behaviour note.
- Use only an authorization object found in the code, the request or the project's allowed list (G2). Use DUMMY for fields you do not check, never '*'.
- Place the check before the first data access and name the object in the comment.
- If the object cannot be determined: do not edit. Add REVIEW "confirm authorization object with the security team" and return REVIEW_REQUIRED.
- AUTH_BY_USERNAME: replace the sy-uname comparison with an AUTHORITY-CHECK only if the object is known; otherwise REVIEW.
## Rule 8: MISSING_SY_SUBRC_CHECK
- If adding the check changes nothing at run time: add it.
- If it adds a message, a stop or a different flow: add a REVIEW comment instead and call it optional hardening.
## Rule 9: OBSOLETE_STATEMENT
- `MOVE a TO b` becomes `b = a`. ADD, SUBTRACT, MULTIPLY, DIVIDE become the arithmetic operator. TABLES becomes DATA of the needed type. LIKE for a data element becomes TYPE only when it points at a data element or type.
- Header-line tables (OCCURS): every use in the program changes (APPEND itab., LOOP AT itab. and so on), so this goes beyond the flagged region. Return MANUAL_FIX_ONLY with a recommendation to use a typed table plus a work area.
- Do not change what the code does.
## Rule 10: MATNR_LENGTH_18, MATNR_OFFSET_ACCESS
- Use the data element (matnr, bukrs, ...) and not a hard-coded length such as 18.
- Offset or length access on a material number (for example `matnr+0(18)`): replace it only where the meaning is clear; otherwise REVIEW.
## Rule 11: Tables changed in S/4HANA (all S4_* table rules)
- Reads: use the released CDS view found in the released-objects files. If none is found, REVIEW "check compatibility view behaviour". Usual candidates to confirm in the files, never to use unchecked: I_JournalEntryItem (BSEG, BSIS, BSAS, BSID, BSAD, BSIK, BSAK, GLT0, COEP), I_MaterialDocumentItem (MKPF, MSEG), I_MaterialStock (stock tables), PRCD_ELEMENTS (KONV), I_Supplier or I_Customer (LFA1, KNA1 and related), I_SalesDocument (VBUK, VBUP).
- Every replacement gets REVIEW "functional review needed: signs, ledgers, currencies and client handling can differ".
- Writes: follow Rule 2 and Rule 3. Never update these tables directly.
## Rule 12: CLASSIC_LIST_OUTPUT, OBSOLETE_ALV_FM
- If nobody uses the output (background job, one-off): recommend removing the output or retiring the report (Rule 19).
- Otherwise this is a redesign, so give a recommendation (MANUAL_FIX_ONLY). Offer code only for a simple case: one internal table written column by column, replaced by ALV (CL_SALV_TABLE).
  - Developer output: a console class only if it is in the released-objects files (do not assume CL_DEMO_OUTPUT is allowed); otherwise REVIEW.
  - End user: recommend a Fiori app on a CDS view.
  - Printed document: recommend a form (Adobe Forms or SmartForms).
- If the audience is unknown: recommend ALV for tables and add REVIEW "audience not confirmed".
- OBSOLETE_ALV_FM (REUSE_ALV_*): CL_SALV_TABLE, same limits.
## Rule 13: DYNAMIC_CODE
- MANUAL_FIX_ONLY. Suggest a static implementation, a class with a strategy, or a BAdI. Add REVIEW.
## Rule 14: EXEC_SQL_KERNEL
- Replace with ABAP SQL or a CDS view only when the result is equivalent.
- Kernel calls (CALL 'C_...'): look for a released class or function module in the released-objects files; otherwise MANUAL_FIX_ONLY with REVIEW.
## Rule 15: HARDCODED_CREDENTIAL
- MANUAL_FIX_ONLY. Remove the literal from the recommendation: use a destination (SM59) or a secure store. Never write a replacement secret. Add REVIEW to rotate the exposed credential.
## Rule 16: DYNAMIC_FILE_PATH, OPEN_DATASET_FILTER
- Validate the path or use a logical file name (transaction FILE). If neither is possible: REVIEW.
- OPEN DATASET ... FILTER runs an operating system command: MANUAL_FIX_ONLY.
## Rule 17: DYNAMIC_WHERE_CLAUSE (and dynamic SQL built by concatenation)
- Use parameters, or escape and whitelist the input (for example CL_ABAP_DYN_PRG, if it is in the released-objects files).
- If the structure cannot be checked: MANUAL_FIX_ONLY.
## Rule 18: CALL_TRANSACTION_BDC
- Replace with a BAPI or business object from Rule 2 if one exists; otherwise MANUAL_FIX_ONLY with REVIEW.
## Rule 19: Retirement candidate
- If the program looks like a one-off correction, has no users, or only duplicates a standard process: do not edit the code. Return an explicit RETIRE outcome with the question for the owner.
## Rule 20: Other rules
- GUI_FUNCTION: dialog use, CL_GUI_FRONTEND_SERVICES; background jobs, application-server files. State the behaviour change.
- COMMIT_IN_LOOP: move COMMIT WORK after the loop only if no later pass depends on the committed data; otherwise REVIEW.
- SELECT_ENDSELECT: `SELECT ... INTO TABLE`, then loop over the table.
- DEBUG_LEFTOVER: remove BREAK-POINT and BREAK <user>.
- CLASSIC_USER_EXIT: MANUAL_FIX_ONLY; recommend a BAdI or key-user extensibility.
- HTTP_NO_SSL: use https and keep certificate verification on; otherwise REVIEW.
## Notes
- Object names in these rules come from general SAP knowledge. Check each against the released-objects files before relying on it.
- If two instructions conflict, follow the stricter one.
