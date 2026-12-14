************************************************************************
* This is an example of how to use the ADK function modules.           *
* This demo WRITE program is part of the archiving object called       *
* BC_SBOOK. It creates a new archiving session based on the data model *
* BC_TRAVEL. Actually, only the database table SBOOK is archived.      *
* For production use, you have to include proper exception handling.   *
************************************************************************
REPORT sbooka.

TABLES: sbook.

* data declaration
CONSTANTS: lc_object   TYPE arch_obj-object VALUE 'ZC_SBOOK07'.

DATA:   lv_files_create(1)        TYPE c,
        lv_delete_testmode(1)     TYPE c,
        lv_handle                 LIKE sy-tabix,
        lv_session_interrupted(1) TYPE c VALUE ' ',
        lv_object_identifier      TYPE string,
        lv_total_object_number    TYPE i,
        lv_objects_processed      TYPE i,
        lv_progress_send(1)       TYPE c.
DATA:   ls_sbook                  LIKE sbook,
        lw_callback_param         TYPE bal_s_parm,
*        lt_callback_param         TYPE bal_t_par,
        lt_sbook                  LIKE TABLE OF sbook.

* optional e.g. for the old index solution (ADK index, not SAP AS)
* DATA:   lv_data_object_id      LIKE arch_idx_s-obj_id.

* selection criteria and parameters
SELECTION-SCREEN BEGIN OF BLOCK arch_booking WITH FRAME TITLE text-104.
SELECT-OPTIONS:  o_carrid FOR sbook-carrid      DEFAULT 'LH ',
                 o_order  FOR sbook-order_date  DEFAULT '19000101' TO '20020101'.
SELECTION-SCREEN END OF BLOCK arch_booking.

INCLUDE arch_write_prg_standard2.      " flow control

INITIALIZATION.
  PERFORM standard_opt_writeprg_init.  " flow contol: frame titel

AT SELECTION-SCREEN OUTPUT.
  PERFORM standard_opt_writeprg_atoutput USING lc_object.
  " options for start of delete program

START-OF-SELECTION.

* set parameters for 'ARCHIVE_OPEN_FOR_WRITE' from selection screen
  lv_delete_testmode = 'X'.
  IF p_writst = 'X'.
    lv_files_create = space.
  ELSE.
    lv_files_create = 'X'.
    IF p_deltst IS INITIAL.
      lv_delete_testmode = space.
    ENDIF.
  ENDIF.

* select data from the database
  SELECT * FROM sbook INTO TABLE lt_sbook
           WHERE carrid IN o_carrid AND
                 order_date IN o_order.
  lv_total_object_number = sy-dbcnt.

* open a new archiving session to archive data
  CALL FUNCTION 'ARCHIVE_OPEN_FOR_WRITE'
    EXPORTING
      call_delete_job_in_test_mode  = lv_delete_testmode
      comments                      = p_coment
      create_archive_file           = lv_files_create
      object                        = lc_object
      output_sel_screen_when_dialog = ''
    IMPORTING
      archive_handle                = lv_handle.

* optional: set call back parameter for object and message details
*  lw_callback_param-callback-userexitp = sy-repid.
*  lw_callback_param-callback-userexitf = 'CALLBACK_AT_LINE_SELECTION'.
*  lw_callback_param-callback-userexitt = space.
*  "or:
*  lw_callback_param-callback-userexitf = '<name of the function module>'.
*  lw_callback_param-callback-userexitt = 'F'.
* init protocoll
  CALL FUNCTION 'ARCHIVE_PROTOCOL_INIT'
   EXPORTING
     I_DETAILPROTOCOL           = p_prot
     I_PROTOCOL_OUTPUT          = p_prot_o.
* optional: set call back parameter for object and message details
*     I_CALLBACK_PARAMETER       = lw_callback_param.

  LOOP AT lt_sbook INTO ls_sbook.
* if necessary, process checks whether records can be archived or not
* (residence time etc.)
* ...

* get/check records from all dependig/further tables
* SELECT * FROM <depending_table1> INTO TABLE lt_depending_table1
*            WHERE ...
*              AND ...
* ...

* optional e.g. for the old index solution (ADK index, not SAP AS)
* if possible use SAP AS instead
* CONCATENATE sy-mandt ls_sbook-carrid ls_sbook-bookid
*               INTO lv_data_object_id.

* initialize a new data object
    CALL FUNCTION 'ARCHIVE_NEW_OBJECT'
      EXPORTING
        archive_handle = lv_handle.
*        object_id      = lv_data_object_id. " optional: ADK index

* put data records into ADK's data container
    CALL FUNCTION 'ARCHIVE_PUT_RECORD'
      EXPORTING
        archive_handle   = lv_handle
        record_structure = 'SBOOK'
        record           = ls_sbook.

* further (depending) records from other tables usually follow
*    CALL FUNCTION 'ARCHIVE_PUT_TABLE'
*      EXPORTING
*        archive_handle                 = lv_handle
*        record_structure               = 'DEPENDING_TABLE1'
*      TABLES
*        table                          = lt_depending_table1.
* .......
* (or alternatively
*     loop at <lt_depending_table1> where ...
*     call function 'ARCHIVE_PUT_RECORD' ...
*     endloop...)

* write data object into the archive file
    CALL FUNCTION 'ARCHIVE_SAVE_OBJECT'
      EXPORTING
        archive_handle        = lv_handle
      EXCEPTIONS
        termination_requested = 1.
    IF sy-subrc = 1.
      lv_session_interrupted = 'X'.
      EXIT.
    ENDIF.

* collect protocol messages
    CONCATENATE ls_sbook-carrid ls_sbook-connid ls_sbook-fldate
      ls_sbook-bookid INTO lv_object_identifier SEPARATED BY space.

* optional: parameter needed in order to display object details
*    REFRESH lt_callback_param.
*    APPEND INITIAL LINE TO lt_callback_param ASSIGNING <lw_param>.
*    <lw_param>-parname  = '...'.
*    <lw_param>-parvalue = '...'.

    CALL FUNCTION 'ARCHIVE_PROTOCOL_COLLECT'
      EXPORTING
        i_object  = lv_object_identifier
        i_text    = 'Einzelflugbuchung archiviert'(001)
        i_msgtype = 1.
*        I_CALLBACK_PARAMETER = lt_callback_param[].

    lv_objects_processed = lv_objects_processed + 1.

* send progress indicator
    CALL FUNCTION 'PROGRESS_INDICATOR'
      EXPORTING
        i_text          = '&1% (&2 von &3) der Einzelflugbuchungen archiviert'(002)
        i_processed     = lv_objects_processed
        i_total         = lv_total_object_number
      IMPORTING
        e_progress_sent = lv_progress_send.
    IF NOT lv_progress_send IS INITIAL.
      CALL FUNCTION 'DB_COMMIT'.
    ENDIF.

* send progress indicator if all objects are processed
    IF lv_objects_processed = lv_total_object_number.
      CALL FUNCTION 'PROGRESS_INDICATOR'
        EXPORTING
          i_text               = '&1% (&2 von &3) der Einzelflugbuchungen archiviert'(002)
          i_processed          = lv_objects_processed
          i_total              = lv_total_object_number
          i_output_immediately = 'X'.
    ENDIF.

  ENDLOOP.

  IF lv_session_interrupted = 'X'.
* This means the last data object has not been saved.
* -> Clean-up and/or update status specific to interrupted sessions,
* but also write a detailed or standard log + close session as usual:
  ENDIF.

* create the default spool list
  CALL FUNCTION 'ARCHIVE_WRITE_STATISTICS'
    EXPORTING
      archive_handle = lv_handle.

* close the archiving session
  CALL FUNCTION 'ARCHIVE_CLOSE_FILE'
    EXPORTING
      archive_handle = lv_handle.

* write protocol
  CALL FUNCTION 'ARCHIVE_PROTOCOL_WRITE'.

*************
* optional - only for online programs with protocol output into the spool:
* show details on chosen object or message
*  AT LINE-SELECTION.
*    CALL FUNCTION 'ARCHIVE_PROTOCOL_LINE_DETAIL'.

*************
* optional - only for online programs with protocol output into the spool:
* call back for showing details on chosen object
*  FORM callback_at_line_selection USING lv_object TYPE string
*                                        lt_param  TYPE bal_t_par.
*    ...
**  !!! if CALL SCREEN is needed, it has to be called in a function module.!!!
*
*  ENDFORM.
