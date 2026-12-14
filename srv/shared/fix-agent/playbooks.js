'use strict';
/**
 * One playbook per rule. Used by the scanner (message, severity, category)
 * and by the fix pipeline (strategy, replacement, example).
 *
 * strategy:
 *   auto     - small, mechanical change; verifier can prove it (re-scan)
 *   assisted - generate a patch, but mark "needs functional review"
 *   manual   - redesign; do NOT generate code, return NEEDS_REVIEW
 */
const S = { AUTO: 'auto', ASSISTED: 'assisted', MANUAL: 'manual' };

const P = {
  // ---------------- Performance (safe to automate) ----------------
  SELECT_IN_LOOP: {
    category: 'PERFORMANCE', severity: 'HIGH', strategy: S.AUTO, effort: 'Low',
    change: 'A database call inside a loop causes one round trip per iteration; on SAP HANA one set-based SELECT is much faster.',
    replacement: 'Read all keys once before the loop (SELECT ... FOR ALL ENTRIES with an initial check, or a join), then READ TABLE ... WITH KEY inside the loop.',
    before: "LOOP AT lt_vbap INTO ls_vbap.\n  SELECT SINGLE matnr FROM mara INTO lv_matnr WHERE matnr = ls_vbap-matnr.\nENDLOOP.",
    after: "IF lt_vbap IS NOT INITIAL.\n  SELECT matnr FROM mara INTO TABLE lt_mara\n    FOR ALL ENTRIES IN lt_vbap WHERE matnr = lt_vbap-matnr.\n  SORT lt_mara BY matnr.\nENDIF.\nLOOP AT lt_vbap INTO ls_vbap.\n  READ TABLE lt_mara INTO ls_mara WITH KEY matnr = ls_vbap-matnr BINARY SEARCH.\nENDLOOP."
  },
  FAE_NO_EMPTY_CHECK: {
    category: 'PERFORMANCE', severity: 'MEDIUM', strategy: S.AUTO, effort: 'Low',
    change: 'FOR ALL ENTRIES with an empty driver table reads the whole table, and it silently removes duplicate rows.',
    replacement: 'Add IF driver_table IS NOT INITIAL before the SELECT, or replace it with a join / CDS view.',
    before: "SELECT * FROM mast INTO TABLE lt_mast FOR ALL ENTRIES IN lt_key WHERE matnr = lt_key-matnr.",
    after: "IF lt_key IS NOT INITIAL.\n  SELECT * FROM mast INTO TABLE lt_mast FOR ALL ENTRIES IN lt_key WHERE matnr = lt_key-matnr.\nENDIF."
  },
  SELECT_STAR: {
    category: 'PERFORMANCE', severity: 'LOW', strategy: S.AUTO, effort: 'Low',
    change: 'SELECT * transfers all columns; on SAP HANA only the needed columns should be read.',
    replacement: 'List only the fields the program uses and read into a matching structure.',
    before: "SELECT * FROM mara INTO TABLE lt_mara WHERE matnr IN s_matnr.",
    after: "SELECT matnr mtart matkl FROM mara INTO CORRESPONDING FIELDS OF TABLE lt_mara WHERE matnr IN s_matnr."
  },
  // ---------------- Clean Core: type length ----------------
  MATNR_LENGTH_18: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.AUTO, effort: 'Low',
    change: 'The material number is 40 characters in S/4HANA (18 in ECC); a fixed length of 18 truncates it.',
    replacement: 'Declare the field with TYPE matnr instead of a fixed length.',
    before: 'DATA lv_matnr(18) TYPE c.',
    after: 'DATA lv_matnr TYPE matnr.'
  },
  // ---------------- Clean Core: S/4 table changes (assisted) ----------------
  S4_FI_LINEITEM_TABLE: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Medium',
    tables: 'BSEG BSIS BSAS BSID BSAD BSIK BSAK',
    change: 'FI line items live in the universal journal (ACDOCA). BSEG and the secondary index tables are compatibility views: reads work but are slow and incomplete (no ledger detail); writes are not possible.',
    replacement: "SELECT from CDS view I_JournalEntryItem (or ACDOCA) with a ledger filter (RLDNR = '0L'); use signed amounts (the debit/credit indicator is replaced by the sign).",
    before: 'SELECT belnr dmbtr shkzg FROM bseg INTO TABLE lt_bseg WHERE bukrs = p_bukrs AND gjahr = p_gjahr.',
    after: "SELECT AccountingDocument, AmountInCompanyCodeCurrency FROM i_journalentryitem\n  WHERE CompanyCode = @p_bukrs AND FiscalYear = @p_gjahr AND Ledger = '0L'\n  INTO TABLE @DATA(lt_items)."
  },
  S4_FI_CO_TOTALS_TABLE: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Medium',
    tables: 'GLT0 FAGLFLEXT FAGLFLEXA GLPCA GLPCT COSP COSS COEP COBK FMGLFLEXA',
    change: 'Totals and line-item tables of classic GL, New GL, profit-centre accounting and CO are replaced by the universal journal ACDOCA.',
    replacement: 'Read ACDOCA or CDS view I_JournalEntryItem (aggregated: I_GLAccountBalance).',
    before: 'SELECT * FROM glt0 INTO TABLE lt_glt0 WHERE rldnr = 00.',
    after: 'SELECT ... FROM i_glaccountbalance ... (aggregate by account, period, ledger).'
  },
  S4_MATERIAL_DOCUMENT: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Medium',
    tables: 'MKPF MSEG',
    change: 'Material documents are stored in MATDOC. MKPF and MSEG are compatibility views (read-only).',
    replacement: 'SELECT from I_MaterialDocumentHeader / I_MaterialDocumentItem (or MATDOC); post with BAPI_GOODSMVT_CREATE.',
    before: 'SELECT mblnr mjahr FROM mkpf INTO TABLE lt_mkpf WHERE budat IN s_budat.',
    after: 'SELECT MaterialDocument, MaterialDocumentYear FROM i_materialdocumentheader WHERE PostingDate IN @s_budat INTO TABLE @DATA(lt_mkpf).'
  },
  S4_STOCK_TABLE_READ: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Medium',
    tables: 'MARC MARD MCHB MKOL MSLB MSKA MSKU MSSA MSSL MSSQ MCSD MARCH MARDH',
    change: 'Stock quantities are calculated from MATDOC; old stock and history tables are no longer maintained as before.',
    replacement: 'Read stock through CDS view I_MaterialStock (or I_MaterialStockCurrent).',
    before: 'SELECT matnr werks lgort labst FROM mard INTO TABLE lt_stock WHERE werks = p_werks.',
    after: 'SELECT Material, Plant, StorageLocation, MatlWrhsStkQtyInMatBaseUnit FROM i_materialstock WHERE Plant = @p_werks INTO TABLE @DATA(lt_stock).'
  },
  S4_PRICING_CONDITIONS: {
    category: 'CLEAN_CORE', severity: 'LOW', strategy: S.AUTO, effort: 'Low',
    tables: 'KONV',
    change: 'Pricing conditions moved from cluster table KONV to transparent table PRCD_ELEMENTS.',
    replacement: 'SELECT from PRCD_ELEMENTS (same keys KNUMV, KPOSN, STUNR, ZAEHK) or CDS view I_PricingElement.',
    before: 'SELECT kschl kbetr FROM konv INTO TABLE lt_konv WHERE knumv = lv_knumv.',
    after: 'SELECT kschl kbetr FROM prcd_elements INTO TABLE lt_konv WHERE knumv = lv_knumv.'
  },
  S4_SD_STATUS_TABLES: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Medium',
    tables: 'VBUK VBUP',
    change: 'SD status tables VBUK and VBUP are removed; status fields are in the header/item tables (VBAK/VBAP, LIKP/LIPS, VBRK).',
    replacement: 'Read the status fields from I_SalesDocument / I_SalesDocumentItem or the delivery equivalents.',
    before: 'SELECT gbstk FROM vbuk INTO lv_status WHERE vbeln = lv_vbeln.',
    after: 'SELECT SINGLE OverallSDProcessStatus FROM i_salesdocument WHERE SalesDocument = @lv_vbeln INTO @DATA(lv_status).'
  },
  S4_BUSINESS_PARTNER: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Low (read) / High (write)',
    tables: 'LFA1 LFB1 LFBK LFM1 KNA1 KNB1 KNVV KNBK KNVK',
    change: 'Customer and vendor master data are maintained through the Business Partner with mandatory CVI sync. Reads still work; direct writes and old transactions do not.',
    replacement: 'Read via I_Supplier / I_Customer / I_BusinessPartner; create and change via BP and API_BUSINESS_PARTNER.',
    before: 'SELECT SINGLE name1 FROM kna1 INTO lv_name1 WHERE kunnr = lv_kunnr.',
    after: 'SELECT SINGLE CustomerName FROM i_customer WHERE Customer = @lv_kunnr INTO @DATA(lv_name1).'
  },
  S4_CREDIT_MANAGEMENT: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.MANUAL, effort: 'High',
    tables: 'KNKK KNKA',
    change: 'Classic credit management is replaced by SAP Credit Management (FIN-FSCM-CR, tables UKM_*).',
    replacement: 'Use SAP Credit Management APIs / CDS views for credit exposure and limits.'
  },
  S4_MATERIAL_LEDGER: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.MANUAL, effort: 'High',
    tables: 'MLHD MLIT MLPP MLKEPH',
    change: 'Material ledger is mandatory and its tables changed; actual costing data is in ACDOCA and new ML tables.',
    replacement: 'Read material ledger results with I_MaterialLedger CDS views.'
  },
  S4_LIS_INFO_STRUCTURE: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Medium',
    tables: 'S001 S002 S003 S004 S005 S006 S007 S008 S009 S010 S011 S012',
    change: 'Logistics Information System statistics tables (S001-S999) are no longer updated by default.',
    replacement: 'Replace with CDS-based analytics on the transaction data (I_SalesDocumentItem, I_PurchasingDocumentItem, ...).'
  },
  // ---------------- Redesign: do not auto-fix ----------------
  S4_DIRECT_STANDARD_TABLE_WRITE: {
    category: 'CLEAN_CORE', severity: 'HIGH', strategy: S.MANUAL, effort: 'High',
    change: 'Direct write to a standard table bypasses business logic, locks, change documents and authority checks. Not allowed in Clean Core.',
    replacement: 'Use the released BAPI/API or business-object RAP service for this object (e.g. BAPI_*_CHANGE, API_BUSINESS_PARTNER).'
  },
  CALL_TRANSACTION_BDC: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.MANUAL, effort: 'High',
    change: 'CALL TRANSACTION / BDC depends on dynpro screens that change in S/4HANA and are not upgrade-stable.',
    replacement: 'Use the released BAPI or API for the business object (BAPI_ACC_DOCUMENT_POST, BAPI_PO_CREATE1, or an OData/RAP API).'
  },
  EXEC_SQL_KERNEL: {
    category: 'CLEAN_CORE', severity: 'HIGH', strategy: S.MANUAL, effort: 'High',
    change: 'Native SQL, kernel calls and SYSTEM-CALL bypass the ABAP layer and fail on SAP HANA or in ABAP Cloud.',
    replacement: 'Use Open SQL or a CDS view, and a released class for the OS function.'
  },
  DYNAMIC_CODE: {
    category: 'SECURITY', severity: 'HIGH', strategy: S.MANUAL, effort: 'High',
    change: 'Generating or changing code at runtime is a security and stability risk and is not allowed in ABAP Cloud.',
    replacement: 'Replace with configuration or a strategy class; if unavoidable, restrict to the authorised administrator.'
  },
  GUI_FUNCTION: {
    category: 'CLEAN_CORE', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Medium',
    change: 'GUI_UPLOAD/GUI_DOWNLOAD and WS_* depend on the SAP GUI frontend and fail in background and in the cloud.',
    replacement: 'Use CL_GUI_FRONTEND_SERVICES for dialog use; for background jobs use application-server files or an attachment service.'
  },
  OBSOLETE_ALV_FM: {
    category: 'CLEAN_CORE', severity: 'LOW', strategy: S.ASSISTED, effort: 'Medium',
    change: 'REUSE_ALV_* function modules are classic ALV: they still run on-premise, not in ABAP Cloud.',
    replacement: 'Use CL_SALV_TABLE, or a Fiori Elements list report on a CDS view.'
  },
  CLASSIC_LIST_OUTPUT: {
    category: 'CLEAN_CORE', severity: 'LOW', strategy: S.ASSISTED, effort: 'Medium',
    change: 'WRITE / classic list output is not available in ABAP Cloud and is not RAP/Fiori conformant.',
    replacement: 'Output with ALV (CL_SALV_TABLE) for reports, or expose the data as a CDS view / RAP service for Fiori.'
  },
  OBSOLETE_STATEMENT: {
    category: 'ATC', severity: 'LOW', strategy: S.ASSISTED, effort: 'Low',
    change: 'Obsolete statement (header lines, OCCURS, TABLES, MOVE, COMPUTE): flagged by ATC and not allowed in classes or ABAP Cloud.',
    replacement: 'Use work areas and standard tables with explicit work areas, and the = operator.'
  },
  // ---------------- Security ----------------
  HARDCODED_CREDENTIAL: {
    category: 'SECURITY', severity: 'HIGH', strategy: S.MANUAL, effort: 'Medium',
    change: 'A password or secret is assigned as a literal in the source code.',
    replacement: 'Move the secret to the secure store (SSF / SM59 destination with credentials) and read it at runtime.'
  },
  MISSING_AUTHORITY_CHECK: {
    category: 'SECURITY', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Medium',
    change: 'The program reads business data but contains no AUTHORITY-CHECK.',
    replacement: 'Add AUTHORITY-CHECK OBJECT with the relevant authorisation object before the read, and stop on sy-subrc <> 0.'
  },
  DYNAMIC_FILE_PATH: {
    category: 'SECURITY', severity: 'MEDIUM', strategy: S.ASSISTED, effort: 'Low',
    change: 'OPEN DATASET with a variable path can allow directory traversal.',
    replacement: 'Resolve the path through a logical file name (FILE_GET_NAME / transaction FILE) and validate it.'
  }
};

// table name -> ruleCode, built from the playbooks
const TABLE_RULES = {};
for (const [rule, p] of Object.entries(P)) {
  if (p.tables) for (const t of p.tables.split(/\s+/)) TABLE_RULES[t] = rule;
}

module.exports = { PLAYBOOKS: P, TABLE_RULES, STRATEGY: S };
