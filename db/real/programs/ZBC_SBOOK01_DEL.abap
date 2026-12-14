*----------------------------------------------------------------------*
* This is an example of how to use the ADK function modules.           *
* This demo DELETE program removes data from the database table SBOOK. *
* The related write program in archiving object BC_SBOOK is SBOOKA.    *
* For production use, you have to include proper exception handling.   *
* The ADK Index creation has been removed. Please use the Archive      *
* Information System SAP AS instead for index build and direct acess.  *
* The old version of SBOOKD is still available as SBOOKD_OLD           *
*                                                                      *
*                          UNICODE-ENABLED                             *
*----------------------------------------------------------------------*
REPORT  sbookd.

* data declaration
CONSTANTS: lc_object        LIKE arch_obj-object VALUE 'ZC_SBOOK01'.

DATA: lv_handle        LIKE sy-tabix,
      lv_commit_cnt    LIKE arch_usr-arch_comit,
      lv_object_cnt    TYPE i,
      lv_delcnt        TYPE i,
      lv_cnt           TYPE i.

DATA: lt_sbook         TYPE TABLE OF sbook,
      lt_sbook_delete  TYPE TABLE OF sbook.

DATA: lv_document TYPE admi_run-document,
      lv_archive_key TYPE admi_files-archiv_key,
      lv_objects_to_delete TYPE i.

INCLUDE arch_delete_prg_standard1.      "<<< flow control

INITIALIZATION.
  PERFORM standard_opt_deleteprg_init.  "<<< flow control: frame titel

START-OF-SELECTION.

* open a new archiving session to delete data
  CALL FUNCTION 'ARCHIVE_OPEN_FOR_DELETE'
    EXPORTING
      object         = lc_object
      test_mode      = p_deltst
    IMPORTING
      archive_handle = lv_handle.

* get Customizing data from the archiving object
  CALL FUNCTION 'ARCHIVE_GET_CUSTOMIZING_DATA'
    EXPORTING
      object                      = lc_object
    IMPORTING
      commit_count_for_delete_prg = lv_commit_cnt.

* get total number of objects to be deleted

  CALL FUNCTION 'ARCHIVE_GET_INFORMATION'
    EXPORTING
      archive_handle   = lv_handle
    IMPORTING
      archive_document = lv_document
      archive_name     = lv_archive_key.

  SELECT SINGLE obj_count FROM admi_files INTO lv_objects_to_delete
                   WHERE document   = lv_document
                     AND archiv_key = lv_archive_key.

* loop to get the next data object from the archive file(s)
  CLEAR lv_object_cnt.
  DO.
    CALL FUNCTION 'ARCHIVE_GET_NEXT_OBJECT'
      EXPORTING
        archive_handle = lv_handle
      EXCEPTIONS
        end_of_file    = 01.
    IF sy-subrc = 1.
      EXIT.
    ENDIF.

    ADD 1 TO lv_object_cnt.

    REFRESH lt_sbook.
    CALL FUNCTION 'ARCHIVE_GET_TABLE'
      EXPORTING
        archive_handle        = lv_handle
        record_structure      = 'SBOOK'
        all_records_of_object = 'X'
      TABLES
        table                 = lt_sbook.

    APPEND LINES OF lt_sbook TO lt_sbook_delete.

*   for dependig/further tables
*   call function 'ARCHIVE_GET_TABLE'
*     exporting
*       archive_handle        = lv_handle
*       record_structure      = 'DEPENDING_TABLE1'
*       all_records_of_object = 'X'
*     tables
*       table                 = lt_depending_table1.
*   APPEND LINES OF lt_depending_table1 TO lt_depending_table1_to_del.


*  in case of archiving classes
*  call function 'ARCHIVE_DELETE_OBJECT_DATA'
*    exporting
*      archive_handle         = lv_handle

    IF lv_object_cnt = lv_commit_cnt.
* delete data (if running in production mode) or simulate deletion (if
* running in test mode) and collect statistics
      PERFORM delete_from_table USING lv_handle
                                      p_deltst
                                      lv_object_cnt
                                      lt_sbook_delete.
      DESCRIBE TABLE lt_sbook_delete LINES lv_cnt.
      ADD lv_object_cnt TO lv_delcnt.
      CLEAR lv_object_cnt.
      REFRESH lt_sbook_delete.

      ".. dependig/further tables
    ENDIF.                               " value of commit counter

* send progress indicator
    CALL FUNCTION 'PROGRESS_INDICATOR'
      EXPORTING
        i_text      = '&1 (&2 von &3) der Einzelflugbuchungen bearbeitet'(003)
        i_processed = lv_delcnt
        i_total     = lv_objects_to_delete.

  ENDDO.

  IF lv_object_cnt >= 1.
    PERFORM delete_from_table USING lv_handle " deleting last package
                                    p_deltst
                                    lv_object_cnt
                                    lt_sbook_delete.
    ADD lv_object_cnt TO lv_delcnt.
    CLEAR lv_object_cnt.

    ".. dependig/further tables
  ENDIF.

  IF lv_delcnt = lv_objects_to_delete.
* send progress indicator at the end
    CALL FUNCTION 'PROGRESS_INDICATOR'
      EXPORTING
        i_text               = '&1 (&2 von &3) der Einzelflugbuchungen bearbeitet'(003)
        i_processed          = lv_delcnt
        i_total              = lv_objects_to_delete
        i_output_immediately = 'X'.
  ENDIF.

* create statistics list
  CALL FUNCTION 'ARCHIVE_WRITE_STATISTICS'
    EXPORTING
      archive_handle           = lv_handle
      statistics_only_per_file = 'X'.

* close the archiving session
  CALL FUNCTION 'ARCHIVE_CLOSE_FILE'
    EXPORTING
      archive_handle = lv_handle.

*---------------------------------------------------------------------*
*       FORM DELETE_FROM_TABLE                                        *
*---------------------------------------------------------------------*
*  --> P_HANDLE          ADK handle
*  --> P_TESTMODE        X = deleting in test mode
*  --> P_OBJECT_CNT      number of deleted data objects
*  --> PT_SBOOK_DELETE   records to delete from SBOOK
*  --> PT_...            records to delete from further tables
*---------------------------------------------------------------------*
FORM delete_from_table USING value(p_handle) LIKE sy-tabix
                           value(p_testmode) LIKE p_deltst
                           value(p_object_cnt) LIKE sy-dbcnt
                           value(pt_sbook_delete) LIKE lt_sbook_delete.

  DATA:  ls_stat_itab TYPE arch_stat,
         lt_stat_itab TYPE TABLE OF arch_stat,
         lt_sbook_aux TYPE TABLE OF sbook,                  "#EC NEEDED
         lv_dbcnt TYPE sy-dbcnt.

  REFRESH lt_stat_itab.

  IF p_testmode IS INITIAL.
* delete data on DB if running in production mode
    DELETE sbook FROM TABLE pt_sbook_delete.  " delete job restartable
    lv_dbcnt = sy-dbcnt.
    ".. dependig/further tables
  ELSE.
* select data from DB if running in test mode
    SELECT  * FROM sbook INTO TABLE lt_sbook_aux
            FOR ALL ENTRIES IN pt_sbook_delete
    WHERE carrid   =   pt_sbook_delete-carrid
    AND connid   =   pt_sbook_delete-connid
    AND fldate   =   pt_sbook_delete-fldate
    AND bookid   =  pt_sbook_delete-bookid.
    lv_dbcnt = sy-dbcnt.
    ".. dependig/further tables
  ENDIF.

  ls_stat_itab-tabname = ' '.
  ls_stat_itab-count   = p_object_cnt.
  APPEND ls_stat_itab TO lt_stat_itab.
  ls_stat_itab-tabname = 'SBOOK'.
  ls_stat_itab-count   = lv_dbcnt.
  APPEND ls_stat_itab TO lt_stat_itab.

* provide ADK with statistics data (before every COMMIT WORK!)
  CALL FUNCTION 'ARCHIVE_GIVE_STATISTICS'
    EXPORTING
      archive_handle = p_handle
    TABLES
      table          = lt_stat_itab.
  COMMIT WORK.

ENDFORM.                               " DELETE_FROM_TABLE
