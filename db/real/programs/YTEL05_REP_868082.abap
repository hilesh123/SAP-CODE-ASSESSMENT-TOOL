*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_REP_868082
*&---------------------------------------------------------------------*

REPORT YTEL05_rep_868082.

*Local types
TYPES: BEGIN OF s_doc_select,
         post_year     TYPE cacspstyear,
         doc_id        TYPE cacsdocid,
         settle_doc_id TYPE cacsdocidsettle,
       END OF s_doc_select.

TYPES: tt_doc_select TYPE STANDARD TABLE OF s_doc_select.

*Local constants
CONSTANTS: gc_tabname      TYPE tabname     VALUE 'YTEL05_DOCSE',
           gc_block_size   TYPE sytabix     VALUE '1000',
           gc_prenumber(1) TYPE c           VALUE '$',
           true            TYPE boolean_flg VALUE 'X'.

*Local data
DATA: lt_doc_ctrl  TYPE TABLE OF s_doc_select,
      lt_doc_block TYPE TABLE OF s_doc_select.

DATA: ld_docs_count     TYPE sytabix,
      ld_docs_corrected TYPE sytabix.

*Parameters
PARAMETERS: p_simu AS CHECKBOX DEFAULT true.

*Get control table
PERFORM get_control_table CHANGING lt_doc_ctrl[].

*Number of affected documents
DESCRIBE TABLE lt_doc_ctrl LINES ld_docs_count.

*Write statistic about incorrect documents
WRITE: / text-001, gc_tabname, ld_docs_count.

*Only simulation run or no documents with temporary settle_doc_id exist
IF p_simu        EQ true
OR ld_docs_count EQ 0.
  RETURN.
ENDIF.

*Processing
WHILE NOT lt_doc_ctrl[] IS INITIAL.

*...initialise for next loop
  CLEAR: ld_docs_count.
  REFRESH: lt_doc_block.

*...create new block
  PERFORM create_new_block CHANGING lt_doc_ctrl[]
                                    lt_doc_block[].

*...correct all documents of one block
  PERFORM process_block USING lt_doc_block[].

  COMMIT WORK.

*...calculate number of documents that have been corrected
  DESCRIBE TABLE lt_doc_block LINES ld_docs_count.
  ld_docs_corrected = ld_docs_corrected + ld_docs_count.

ENDWHILE.

*Write statistic about corrected documents
WRITE: / text-002, gc_tabname, ld_docs_corrected.

*&---------------------------------------------------------------------*
*&      Form  get_control_table
*&---------------------------------------------------------------------*
FORM get_control_table CHANGING p_lt_doc_ctrl TYPE tt_doc_select.

*Local types
  TYPES: BEGIN OF s_select,
           sign(1)   TYPE c,
           option(2) TYPE c,
           low       TYPE cacsdocidsettle,
           high      TYPE cacsdocidsettle,
         END OF s_select.

*Local data
  DATA: lt_doc_ctrl TYPE TABLE OF s_doc_select,
        lt_select   TYPE TABLE OF s_select.

  DATA: ls_select TYPE s_select.

  ls_select-sign   = 'I'.
  ls_select-option = 'CP'.
  ls_select-low    = '$*'.
  APPEND ls_select TO lt_select.

*Select all necessary fields for control table
  SELECT post_year doc_id settle_doc_id
    FROM YTEL05_docse
    INTO TABLE lt_doc_ctrl
    WHERE settle_doc_id IN lt_select.                   "#EC CI_NOFIELD

*Create control table
  SORT lt_doc_ctrl ASCENDING BY post_year
                                  doc_id.

*...delete duplicates
  DELETE ADJACENT DUPLICATES FROM lt_doc_ctrl
    COMPARING post_year doc_id.

*Feedback to caller
  p_lt_doc_ctrl[] = lt_doc_ctrl[].

ENDFORM.                    " get_control_table

*&---------------------------------------------------------------------*
*&      Form  create_new_block
*&---------------------------------------------------------------------*
FORM create_new_block CHANGING p_lt_doc_ctrl  TYPE tt_doc_select
                               p_lt_doc_block TYPE tt_doc_select.

*Local data
  DATA: lt_doc TYPE TABLE OF s_doc_select.

  DATA: ld_count TYPE sytabix.

*Local field symbols
  FIELD-SYMBOLS: <fs_doc> TYPE s_doc_select.

*Create new block
  LOOP AT p_lt_doc_ctrl ASSIGNING <fs_doc>.

*...increment counter
    ld_count = ld_count + 1.

*...block size reached, exit
    IF ld_count GT gc_block_size.
      EXIT.
    ENDIF.

*...add document to block
    APPEND <fs_doc> TO lt_doc.

*...delete document from control table
    DELETE p_lt_doc_ctrl.

  ENDLOOP.

*Feedback to caller
  p_lt_doc_block[] = lt_doc.

ENDFORM.                    " create_new_block

*&---------------------------------------------------------------------*
*&      Form  process_block
*&---------------------------------------------------------------------*
FORM process_block USING p_lt_doc_block TYPE tt_doc_select.

*Local data
  DATA: lc_appl TYPE cacsappl VALUE 'YTEL05'.

  DATA: lt_docse TYPE TABLE OF YTEL05_docse.

*Local field symbols
  FIELD-SYMBOLS: <fs_docse> TYPE YTEL05_docse.

*Select all affected settlement lines of current block
  SELECT *
    FROM YTEL05_docse
    INTO TABLE lt_docse
    FOR ALL ENTRIES IN p_lt_doc_block
    WHERE post_year EQ p_lt_doc_block-post_year
      AND doc_id    EQ p_lt_doc_block-doc_id.

*...error handling
  IF sy-subrc NE 0.
    MESSAGE e105(cacs_dbif2d) WITH gc_tabname lc_appl.
  ENDIF.

*Correct settle_doc_id with doc_id of commission case document
  LOOP AT lt_docse ASSIGNING <fs_docse>
    WHERE settle_doc_id+0(1) CO gc_prenumber.
    <fs_docse>-settle_doc_id = <fs_docse>-doc_id.
  ENDLOOP.

*Update database
  UPDATE YTEL05_docse FROM TABLE lt_docse.

*...error handling
  IF sy-subrc NE 0.
    MESSAGE e102(cacs_dbif2d) WITH gc_tabname.
  ENDIF.

ENDFORM.                    " process_block
