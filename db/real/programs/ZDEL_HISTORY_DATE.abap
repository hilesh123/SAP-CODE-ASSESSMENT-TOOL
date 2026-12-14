*&---------------------------------------------------------------------*
*& Report  ZDEL_HISTORY_DATE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zdel_history_date.
* Type pools
TYPE-POOLS: slis.

* Constants declaration
CONSTANTS: true                 TYPE boole_d   VALUE 'X',
           false                TYPE boole_d   VALUE ' '.

* Data declaritons
DATA : objid LIKE plog-objid,
       begda TYPE sydatum,
       endda TYPE sydatum,
       indx1 TYPE sytabix,
       indx2 TYPE sytabix,
       indx3 TYPE sytabix.
DATA: collect_message_handler TYPE REF TO cl_hrpa_message_list,
      pernr_message_handler   TYPE REF TO cl_hrpa_message_list.
DATA  is_ok                   TYPE boole_d.
DATA  is_changed              TYPE boole_d.
DATA  overflow                TYPE boole_d.

* Internal tables and work area declaration
DATA : it_pernr   LIKE STANDARD TABLE OF hrpernr,
       wa_pernr   TYPE hrpernr,
       it_pernr2  LIKE STANDARD TABLE OF hrpernr,
       wa_pernr2  TYPE hrpernr,
       wa_ret_enq TYPE bapireturn1,
       wa_ret_deq TYPE bapireturn1.
DATA:   bdcdata LIKE bdcdata    OCCURS 0 WITH HEADER LINE.
*       messages of call transaction
DATA:   messtab LIKE bdcmsgcoll OCCURS 0 WITH HEADER LINE.
DATA: nodata VALUE '/'.

DATA: i0759                   TYPE STANDARD TABLE OF p0759,
      wa_p0759                TYPE p0759,
      wa_p0008                TYPE p0008,
      wa_p0015                TYPE p0015,
      wa_p0761                TYPE p0761.
* declaration for fieldcatalog for ALV
DATA: i_fieldcat TYPE slis_t_fieldcat_alv,
      wa_fieldcat TYPE slis_fieldcat_alv.

* declartion for layout for ALV
DATA: alv_layout TYPE slis_layout_alv.

DATA : BEGIN OF wa_final,
        pernr TYPE pa0759-pernr,
        subty TYPE pa0759-subty,
        endda TYPE pa0759-endda,
        begda TYPE pa0759-begda,
        cstat TYPE pa0759-cstat,
        cplan TYPE t71adm09-cplan,
        crevi TYPE t71adm09-crevi,
       END OF wa_final,
       it_final  LIKE STANDARD TABLE OF wa_final,
       it_final2 LIKE STANDARD TABLE OF wa_final,
       wa_final2 LIKE wa_final.

DATA : BEGIN OF wa_final3,
        pernr  TYPE pa0759-pernr,
        subty  TYPE pa0759-subty,
        endda  TYPE pa0759-endda,
        begda  TYPE pa0759-begda,
        cstat  TYPE pa0759-cstat,
        cplan  TYPE t71adm09-cplan,
        crevi  TYPE t71adm09-crevi,
        cstus  TYPE char30,
        cstus2 TYPE char100,
       END OF wa_final3,
       it_final3  LIKE STANDARD TABLE OF wa_final3,
       it_final4  LIKE STANDARD TABLE OF wa_final3,
       wa_final4  LIKE wa_final3.



* Selection Screen
SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE text-001.
PARAMETERS : p_year TYPE t71adm09-crevi.
SELECT-OPTIONS : s_org FOR objid NO INTERVALS.
SELECTION-SCREEN END OF BLOCK blk1.

SELECTION-SCREEN BEGIN OF BLOCK blk2 WITH FRAME TITLE text-002.
PARAMETERS : p_upd AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK blk2.
* Start of selection
START-OF-SELECTION.
  begda = sy-datum.
  endda = sy-datum.

  REFRESH it_pernr.
  LOOP AT s_org.
    REFRESH it_pernr2.
    CALL FUNCTION 'HRCM_ORGUNIT_EMPLOYEE_LIST_GET'
      EXPORTING
        plvar              = '01'
        otype              = 'O '
        objid              = s_org-low
        begda              = begda
        endda              = endda
*       PATH_ID            = ' '
      TABLES
        pernr_table        = it_pernr2
      EXCEPTIONS
        path_error         = 1
        root_error         = 2
        no_employees_found = 3
        OTHERS             = 4.
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.
    APPEND LINES OF it_pernr2 TO it_pernr.
  ENDLOOP.

  REFRESH it_final.
  SELECT pa0759~pernr
         pa0759~subty
         pa0759~endda
         pa0759~begda
         pa0759~cstat
         t71adm09~cplan
         t71adm09~crevi
    INTO CORRESPONDING FIELDS OF TABLE it_final
    FROM pa0759 INNER JOIN t71adm09 ON pa0759~subty EQ t71adm09~citem
     FOR ALL ENTRIES IN it_pernr
   WHERE pa0759~pernr   EQ it_pernr-pernr AND
         t71adm09~crevi EQ p_year.

  IF it_final[] IS INITIAL.
    MESSAGE 'No records in the Compensation Process infotype (0759) were processed' TYPE 'I'.
    STOP.
  ENDIF.
  CLEAR wa_final.
  LOOP AT it_final INTO wa_final.
    CLEAR wa_final3.
    MOVE-CORRESPONDING wa_final TO wa_final3.
    CASE wa_final-cstat.
      WHEN 1.
        wa_final3-cstus = 'In Planning'.
      WHEN 2.
        wa_final3-cstus = 'Submitted'.
      WHEN 3.
        wa_final3-cstus = 'Approved'.
      WHEN 4.
        wa_final3-cstus = 'Rejected'.
      WHEN 5.
        wa_final3-cstus = 'Active'.
      WHEN OTHERS.
    ENDCASE.
    APPEND wa_final3 TO it_final3.
  ENDLOOP.
  LOOP AT it_pernr INTO wa_pernr.
    CALL FUNCTION 'BAPI_EMPLOYEE_ENQUEUE'
      EXPORTING
        number = wa_pernr-pernr
      IMPORTING
        return = wa_ret_enq.
    IF wa_ret_enq IS NOT INITIAL.
      LOOP AT it_final3 INTO wa_final3 WHERE pernr EQ wa_pernr-pernr.
        indx1 = sy-tabix.
        wa_final3-cstus2 = wa_ret_enq-message.
        MODIFY it_final3 FROM wa_final3 INDEX indx1.
      ENDLOOP.
    ELSE.
      CREATE OBJECT pernr_message_handler.
      CALL FUNCTION 'HR_ECM_INITIALIZE_BUFFER'
        EXPORTING
          message_handler = pernr_message_handler.
      LOOP AT it_final3 INTO wa_final3 WHERE pernr EQ wa_pernr-pernr.
        indx2 = sy-tabix.
        IF wa_final3-cstat NE 5.
          PERFORM f_not_active.

        ELSE.
          CALL FUNCTION 'BAPI_EMPLOYEE_DEQUEUE'
            EXPORTING
              number = wa_final3-pernr
            IMPORTING
              return = wa_ret_deq.
          PERFORM f_active_0759.
          IF wa_final3-cplan EQ 'SALR'.
            PERFORM f_active_salr.
          ELSEIF wa_final3-cplan EQ 'REGB'.
            PERFORM f_active_regb.
          ELSEIF wa_final3-cplan EQ 'STOP'.
            PERFORM f_active_stop.
          ENDIF.
        ENDIF.
        MODIFY it_final3 FROM wa_final3 INDEX indx2.
      ENDLOOP.
    ENDIF.


  ENDLOOP.
  PERFORM f_alv_output.
* End of selection
END-OF-SELECTION.

*&---------------------------------------------------------------------*
*&      Form  F_ALV_OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_alv_output .
  PERFORM f_alv_fieldcat_build.
  PERFORM f_alv_output_display.
ENDFORM.                    " F_ALV_OUTPUT
*&---------------------------------------------------------------------*
*&      Form  F_ALV_FIELDCAT_BUILD
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_alv_fieldcat_build .
  wa_fieldcat-tabname   = 'IT_FINAL3'.
  wa_fieldcat-fieldname = 'PERNR'.
  wa_fieldcat-seltext_m = 'Pers. No.'.
  wa_fieldcat-outputlen = '15'.
  APPEND wa_fieldcat TO i_fieldcat.
  CLEAR wa_fieldcat.

  wa_fieldcat-tabname   = 'IT_FINAL3'.
  wa_fieldcat-fieldname = 'SUBTY'.
  wa_fieldcat-seltext_m = 'Sub Type'.
  wa_fieldcat-outputlen = '8'.
  APPEND wa_fieldcat TO i_fieldcat.
  CLEAR wa_fieldcat.

  wa_fieldcat-tabname   = 'IT_FINAL3'.
  wa_fieldcat-fieldname = 'CSTUS'.
  wa_fieldcat-seltext_m = 'Current Status'.
  wa_fieldcat-outputlen = '15'.
  APPEND wa_fieldcat TO i_fieldcat.
  CLEAR wa_fieldcat.

  wa_fieldcat-tabname   = 'IT_FINAL3'.
  wa_fieldcat-fieldname = 'CSTUS2'.
  wa_fieldcat-seltext_m = 'Message'.
  wa_fieldcat-outputlen = '50'.
  APPEND wa_fieldcat TO i_fieldcat.
  CLEAR wa_fieldcat.
ENDFORM.                    " F_ALV_FIELDCAT_BUILD
*&---------------------------------------------------------------------*
*&      Form  F_ALV_OUTPUT_DISPLAY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_alv_output_display .
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      it_fieldcat   = i_fieldcat
    TABLES
      t_outtab      = it_final3
    EXCEPTIONS
      program_error = 1
      OTHERS        = 2.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

ENDFORM.                    " F_ALV_OUTPUT_DISPLAY
*&---------------------------------------------------------------------*
*&      Form  F_NOT_ACTIVE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_not_active .
  wa_p0759-pskey-pernr = wa_final3-pernr.
  wa_p0759-pskey-infty = '0759'.
  wa_p0759-pskey-subty = wa_final3-subty.
  wa_p0759-pskey-endda = wa_final3-endda.
  wa_p0759-pskey-begda = wa_final3-begda.
  CLEAR is_ok.
  CALL FUNCTION 'HR_ECM_ENQUEUE_PERNR'
    EXPORTING
      pernr           = wa_final3-pernr
      message_handler = pernr_message_handler
    IMPORTING
      is_ok           = is_ok.
  IF is_ok EQ 'X'.
    CLEAR is_ok.
    CALL FUNCTION 'HR_ECM_DELETE_INFOTYPE'
      EXPORTING
        pskey           = wa_p0759-pskey
*       NO_AUTH_CHECK   = ' '
        message_handler = pernr_message_handler
      IMPORTING
        is_ok           = is_ok.
    IF is_ok EQ 'X'.
      CALL FUNCTION 'HR_ECM_FLUSH_INFOTYPE'
        EXPORTING
          nocommit        = false
          message_handler = pernr_message_handler.

      wa_final3-cstus2    = 'Info type 0759 successfully deleted'.
    ELSE.
      wa_final3-cstus2    = 'Info type 0759 could not be deleted (or already deleted)'.
    ENDIF.
  ELSE.
    wa_final3-cstus2    = 'Employee/Info type 0759 could not be locked for deletion'.
  ENDIF.
  CALL FUNCTION 'HR_ECM_DEQUEUE_PERNR'
    EXPORTING
      pernr           = wa_final3-pernr
      message_handler = pernr_message_handler
    IMPORTING
      is_ok           = is_ok.
ENDFORM.                    " F_NOT_ACTIVE
*&---------------------------------------------------------------------*
*&      Form  F_ACTIVE_SALR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_active_salr .
  DATA : wa1_pa0008 TYPE pa0008.

  wa_p0008-pskey-pernr = wa_final3-pernr.
  wa_p0008-pskey-infty = '0008'.
*          wa_p0759-pskey-subty = wa_final3-subty.
  wa_p0008-pskey-begda = wa_final3-begda.
  SELECT SINGLE * FROM pa0008 INTO wa1_pa0008 WHERE pernr EQ wa_final3-pernr AND
                                                    begda EQ wa_final3-begda.
  wa_p0008-pskey-endda = wa1_pa0008-endda.

  CLEAR is_ok.
  CALL FUNCTION 'HR_ECM_ENQUEUE_PERNR'
    EXPORTING
      pernr           = wa_final3-pernr
      message_handler = pernr_message_handler
    IMPORTING
      is_ok           = is_ok.
  IF is_ok EQ 'X'.
    CLEAR is_ok.
    CALL FUNCTION 'HR_ECM_DELETE_INFOTYPE'
      EXPORTING
        pskey           = wa_p0008-pskey
*       NO_AUTH_CHECK   = ' '
        message_handler = pernr_message_handler
      IMPORTING
        is_ok           = is_ok.
    IF is_ok EQ 'X'.
      CALL FUNCTION 'HR_ECM_FLUSH_INFOTYPE'
        EXPORTING
          nocommit        = false
          message_handler = pernr_message_handler.
      wa_final3-cstus2    = 'Info type 0008 successfully deleted'.
    ELSE.
      wa_final3-cstus2    = 'Info type 0008 could not be deleted (or already deleted)'.
    ENDIF.
  ELSE.
    wa_final3-cstus2    = 'Employee/Info type 0008 could not be locked for deletion'.
  ENDIF.
  CALL FUNCTION 'HR_ECM_DEQUEUE_PERNR'
    EXPORTING
      pernr           = wa_final3-pernr
      message_handler = pernr_message_handler
    IMPORTING
      is_ok           = is_ok.
ENDFORM.                    " F_ACTIVE_SALR
*&---------------------------------------------------------------------*
*&      Form  F_ACTIVE_REGB
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_active_regb .
  DATA : wa1_pa0015 TYPE pa0015.
  wa_p0015-pskey-pernr = wa_final3-pernr.
  wa_p0015-pskey-infty = '0015'.
  wa_p0759-pskey-subty = '1110'.
  wa_p0015-pskey-begda = wa_final3-begda.
  SELECT SINGLE * FROM pa0015 INTO wa1_pa0015 WHERE pernr EQ wa_final3-pernr AND
                                                    subty EQ '1110' AND
                                                    begda EQ wa_final3-begda.
  wa_p0015-pskey-endda = wa1_pa0015-endda.

  CLEAR is_ok.
  CALL FUNCTION 'HR_ECM_ENQUEUE_PERNR'
    EXPORTING
      pernr           = wa_final3-pernr
      message_handler = pernr_message_handler
    IMPORTING
      is_ok           = is_ok.
  IF is_ok EQ 'X'.
    CLEAR is_ok.
    CALL FUNCTION 'HR_ECM_DELETE_INFOTYPE'
      EXPORTING
        pskey           = wa_p0015-pskey
*       NO_AUTH_CHECK   = ' '
        message_handler = pernr_message_handler
      IMPORTING
        is_ok           = is_ok.
    IF is_ok EQ 'X'.
      CALL FUNCTION 'HR_ECM_FLUSH_INFOTYPE'
        EXPORTING
          nocommit        = false
          message_handler = pernr_message_handler.
      wa_final3-cstus2    = 'Info type 0015 successfully deleted'.
    ELSE.
      wa_final3-cstus2    = 'Info type 0015 could not be deleted (or already deleted)'.
    ENDIF.
  ELSE.
    wa_final3-cstus2    = 'Employee/Info type 0015 could not be locked for deletion'.
  ENDIF.
  CALL FUNCTION 'HR_ECM_DEQUEUE_PERNR'
    EXPORTING
      pernr           = wa_final3-pernr
      message_handler = pernr_message_handler
    IMPORTING
      is_ok           = is_ok.
ENDFORM.                    " F_ACTIVE_REGB
*&---------------------------------------------------------------------*
*&      Form  F_ACTIVE_STOP
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_active_stop .
  DATA : wa1_pa0761 TYPE pa0761.
  wa_p0761-pskey-pernr = wa_final3-pernr.
  wa_p0761-pskey-infty = '0761'.
  wa_p0759-pskey-subty = 'STOP'.
  wa_p0761-pskey-begda = wa_final3-begda.
  SELECT SINGLE * FROM pa0761 INTO wa1_pa0761 WHERE pernr EQ wa_final3-pernr AND
                                                    subty EQ 'STOP' AND
                                                    begda EQ wa_final3-begda.
  wa_p0761-pskey-endda = wa1_pa0761-endda.

  CLEAR is_ok.
  CALL FUNCTION 'HR_ECM_ENQUEUE_PERNR'
    EXPORTING
      pernr           = wa_final3-pernr
      message_handler = pernr_message_handler
    IMPORTING
      is_ok           = is_ok.
  IF is_ok EQ 'X'.
    CLEAR is_ok.
    CALL FUNCTION 'HR_ECM_DELETE_INFOTYPE'
      EXPORTING
        pskey           = wa_p0761-pskey
*       NO_AUTH_CHECK   = ' '
        message_handler = pernr_message_handler
      IMPORTING
        is_ok           = is_ok.
    IF is_ok EQ 'X'.
      CALL FUNCTION 'HR_ECM_FLUSH_INFOTYPE'
        EXPORTING
          nocommit        = false
          message_handler = pernr_message_handler.

      CALL FUNCTION 'HR_ECM_DEQUEUE_PERNR'
        EXPORTING
          pernr           = wa_final3-pernr
          message_handler = pernr_message_handler
        IMPORTING
          is_ok           = is_ok.
      wa_final3-cstus2    = 'Info type 0761 successfully deleted'.
    ELSE.
      wa_final3-cstus2    = 'Info type 0761 could not be deleted (or already deleted)'.
    ENDIF.
  ELSE.
    wa_final3-cstus2    = 'Employee/Info type 0761 could not be locked for deletion'.
  ENDIF.
ENDFORM.                    " F_ACTIVE_STOP
*&---------------------------------------------------------------------*
*&      Form  F_ACTIVE_0759
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_active_0759 .
  PERFORM bdc_dynpro      USING 'SAPMP50A' '1000'.
  PERFORM bdc_field       USING 'BDC_OKCODE'
                                '=MOD'.
  PERFORM bdc_field       USING 'RP50G-PERNR'
                                wa_final3-pernr.
  PERFORM bdc_field       USING 'RP50G-TIMR6'
                                'X'.
  PERFORM bdc_field       USING 'BDC_CURSOR'
                                'RP50G-SUBTY'.
  PERFORM bdc_field       USING 'RP50G-CHOIC'
                                '0759'.
  PERFORM bdc_field       USING 'RP50G-SUBTY'
                                 wa_final3-subty.
  PERFORM bdc_dynpro      USING 'MP075900' '2000'.
  PERFORM bdc_field       USING 'BDC_CURSOR'
                                'P0759-CSTAT'.
  PERFORM bdc_field       USING 'BDC_OKCODE'
                                '=UPD'.
  PERFORM bdc_field       USING 'P0759-CSTAT'
                                '4'.
  CALL TRANSACTION 'PA30' USING bdcdata MODE 'A' UPDATE 'S' MESSAGES INTO messtab.
  REFRESH: bdcdata, messtab.


  PERFORM bdc_dynpro      USING 'SAPMP50A' '1000'.
  PERFORM bdc_field       USING 'BDC_OKCODE'
                                '=MOD'.
  PERFORM bdc_field       USING 'RP50G-PERNR'
                                wa_final3-pernr.
  PERFORM bdc_field       USING 'RP50G-TIMR6'
                                'X'.
  PERFORM bdc_field       USING 'BDC_CURSOR'
                                'RP50G-SUBTY'.
  PERFORM bdc_field       USING 'RP50G-CHOIC'
                                '0759'.
  PERFORM bdc_field       USING 'RP50G-SUBTY'
                                wa_final3-subty.
  PERFORM bdc_dynpro      USING 'MP075900' '2000'.
  PERFORM bdc_field       USING 'BDC_CURSOR'
                                'P0759-CPPCT'.
  PERFORM bdc_field       USING 'BDC_OKCODE'
                                '=PERCENT'.
  PERFORM bdc_field       USING 'Q0759-EFFDT'
                                '31.12.2010'.
  PERFORM bdc_field       USING 'P0759-CSTAT'
                                '1'.
  PERFORM bdc_field       USING 'P0759-CAREA'
                                '10'.
  PERFORM bdc_field       USING 'P0759-CPAMT'
                                '             1,22'.
  PERFORM bdc_field       USING 'P0759-CPPCT'
                                '         0'.
  PERFORM bdc_field       USING 'P0759-BSSAL'
                                '               24,48'.
  PERFORM bdc_field       USING 'P0759-CURRE'
                                'USD'.
  PERFORM bdc_field       USING 'Q0759-PRFRE'
                                'H'.
  PERFORM bdc_dynpro      USING 'MP075900' '2000'.
  PERFORM bdc_field       USING 'BDC_CURSOR'
                                'Q0759-EFFDT'.
  PERFORM bdc_field       USING 'BDC_OKCODE'
                                '=UPD'.
  PERFORM bdc_field       USING 'Q0759-EFFDT'
                                '31.12.2010'.
  PERFORM bdc_field       USING 'P0759-CSTAT'
                                '1'.
  PERFORM bdc_field       USING 'P0759-CAREA'
                                '10'.
  PERFORM bdc_field       USING 'P0759-BSSAL'
                                '               24,48'.
  PERFORM bdc_field       USING 'P0759-CURRE'
                                'USD'.
  PERFORM bdc_field       USING 'Q0759-PRFRE'
                                'H'.

  CALL TRANSACTION 'PA30' USING bdcdata MODE 'A' UPDATE 'S' MESSAGES INTO messtab.
  REFRESH: bdcdata, messtab.


  PERFORM bdc_dynpro      USING 'SAPMP50A' '1000'.
  PERFORM bdc_field       USING 'BDC_OKCODE'
                                '=DEL'.
  PERFORM bdc_field       USING 'RP50G-PERNR'
                                wa_final3-pernr.
  PERFORM bdc_field       USING 'RP50G-TIMR6'
                                'X'.
  PERFORM bdc_field       USING 'BDC_CURSOR'
                                'RP50G-SUBTY'.
  PERFORM bdc_field       USING 'RP50G-CHOIC'
                                '0759'.
  PERFORM bdc_field       USING 'RP50G-SUBTY'
                                wa_final3-pernr.
  PERFORM bdc_dynpro      USING 'MP075900' '2000'.
  PERFORM bdc_field       USING 'BDC_OKCODE'
                                '=UPDL'.

  CALL TRANSACTION 'PA30' USING bdcdata MODE 'A' UPDATE 'S' MESSAGES INTO messtab.
  REFRESH: bdcdata, messtab.


ENDFORM.                    " F_ACTIVE_0759

*&---------------------------------------------------------------------*
*&      Form  BDC_DYNPRO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->PROGRAM    text
*      -->DYNPRO     text
*----------------------------------------------------------------------*
FORM bdc_dynpro USING program dynpro.
  CLEAR bdcdata.
  bdcdata-program  = program.
  bdcdata-dynpro   = dynpro.
  bdcdata-dynbegin = 'X'.
  APPEND bdcdata.
ENDFORM.                    "BDC_DYNPRO

*----------------------------------------------------------------------*
*        Insert field                                                  *
*----------------------------------------------------------------------*
FORM bdc_field USING fnam fval.
  CLEAR bdcdata.
  bdcdata-fnam = fnam.
  bdcdata-fval = fval.
  APPEND bdcdata.
ENDFORM.                    "BDC_FIELD
