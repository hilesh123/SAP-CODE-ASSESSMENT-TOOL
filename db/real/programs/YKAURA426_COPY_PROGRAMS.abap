REPORT bc426_copy_programs .

PARAMETERS: p_from(2) TYPE n DEFAULT '00',
            p_to(2)   TYPE n DEFAULT '50',
            programs  TYPE c AS CHECKBOX DEFAULT 'X',
            del_vers  TYPE c AS CHECKBOX DEFAULT 'X',
            with_trn  TYPE c AS CHECKBOX DEFAULT ' ',
            copy_xx   TYPE c AS CHECKBOX DEFAULT ' ',
            pa_korr   type trkorr.

at selection-screen on value-request for pa_korr.

  CALL FUNCTION 'TR_POPUP_INPUT_REQUEST'
* EXPORTING
*   IV_TITLE                     = 'Abfrage Workbench-Auftrag'
*   IV_DESCRIPTION               = 'Auftrag/Aufgabe'
*   IV_TRFUNCTIONS               =
*   IV_TRSTATUS                  =
   IMPORTING
     ev_trkorr                    = pa_korr
   EXCEPTIONS
     action_aborted_by_user       = 1
     OTHERS                       = 2
            .
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

start-of-selection.

IF sy-langu <> 'E'.
  WRITE: / 'Please, logon in english.'.
  EXIT.
ENDIF.

PERFORM main USING p_from
                   p_to
                   programs
                   del_vers
                   with_trn.
*---------------------------------------------------------------------*
*       FORM main                                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM main USING iv_number_from
                iv_number_to
                iv_with_programs
                iv_delete_versions
                iv_with_trn.

  FIELD-SYMBOLS: <lv_line> TYPE abaptext.

  DATA: lv_number(2)     TYPE n VALUE '00',
        lv_target_prog_1 LIKE sy-repid,
        lv_target_prog_2 LIKE sy-repid,
        lv_corrnumber    TYPE trkorr,
        lv_corrnumber_1  TYPE trkorr,
        lv_devclass      LIKE tdevc-devclass VALUE 'BC426',
        lv_devclass_1    LIKE tdevc-devclass VALUE 'BC426',
        lv_include       LIKE sy-repid,
        lt_abaptext      TYPE abaptext OCCURS 0,
        lv_transaction   LIKE tstc-tcode,
        ls_data          TYPE rstc_data,
        lv_state(1)      TYPE c,
        lv_n_loops       TYPE i,
        lv_source_program LIKE sy-repid.


  IF iv_number_to < iv_number_from.
    EXIT.
  ENDIF.

  IF copy_xx = ' ' AND p_from = '00'.
    EXIT.
  ENDIF.

  lv_corrnumber = pa_korr.

  lv_n_loops = iv_number_to - iv_number_from + 1.
  lv_number = iv_number_from.
  DO lv_n_loops TIMES.
*   delete program SAPBC426_XX and versions
    CONCATENATE 'SAPBC426_' lv_number INTO lv_target_prog_1.
    DELETE REPORT lv_target_prog_1 STATE 'I'.
    DELETE REPORT lv_target_prog_1 STATE 'A'.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

    CONCATENATE 'BC426_' lv_number 'E01' INTO lv_target_prog_1.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

    CONCATENATE 'BC426_' lv_number 'F01' INTO lv_target_prog_1.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

    CONCATENATE 'BC426_' lv_number 'TOP' INTO lv_target_prog_1.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

*    delete program SAPMBC426_XX and versions
    CONCATENATE 'SAPMBC426_' lv_number INTO lv_target_prog_1.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

    CONCATENATE 'MBC426_' lv_number 'E01' INTO lv_target_prog_1.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

    CONCATENATE 'MBC426_' lv_number 'F01' INTO lv_target_prog_1.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

    CONCATENATE 'MBC426_' lv_number 'I01' INTO lv_target_prog_1.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

    CONCATENATE 'MBC426_' lv_number 'O01' INTO lv_target_prog_1.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

    CONCATENATE 'MBC426_' lv_number 'TOP' INTO lv_target_prog_1.
    PERFORM delete_report USING iv_with_programs lv_target_prog_1.
    PERFORM delete_versions USING iv_delete_versions lv_target_prog_1.

    IF iv_with_programs = 'X'.
*     copy SAPBC426_XX
      CONCATENATE 'SAPBC426_' lv_number INTO lv_target_prog_1.
      IF copy_xx = 'X'.
        lv_source_program = 'SAPBC426_XX'.
      ELSE.
        lv_source_program = 'SAPBC426_00'.
      ENDIF.
      CALL FUNCTION 'RS_COPY_PROGRAM'
           EXPORTING
                corrnumber          = lv_corrnumber
                devclass            = lv_devclass
                program             = lv_target_prog_1
                source_program      = lv_source_program
                suppress_checks     = 'X'
                suppress_norm_check = ' '
                suppress_popup      = 'X'
                suppress_screen     = ' '
                with_cua            = 'X'
                with_documentation  = 'X'
                with_dynpro         = 'X'
                with_includes       = 'X'
                with_textpool       = 'X'
                with_variants       = 'X'
           IMPORTING
                corrnumber          = lv_corrnumber_1
                devclass            = lv_devclass_1
           EXCEPTIONS
                enqueue_lock        = 1
                object_not_found    = 2
                permission_failure  = 3
                reject_copy         = 4
                OTHERS              = 5.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        EXIT.
      ENDIF.
      lv_corrnumber = lv_corrnumber_1.
      lv_devclass   = lv_devclass_1.

*   copy program SAPMBC426_XX
      CONCATENATE 'SAPMBC426_' lv_number INTO lv_target_prog_2.
      IF copy_xx = 'X'.
        lv_source_program = 'SAPMBC426_XX'.
      ELSE.
        lv_source_program = 'SAPMBC426_00'.
      ENDIF.

      CALL FUNCTION 'RS_COPY_PROGRAM'
           EXPORTING
                corrnumber          = lv_corrnumber
                devclass            = lv_devclass
                program             = lv_target_prog_2
                source_program      = lv_source_program
                suppress_checks     = 'X'
                suppress_norm_check = ' '
                suppress_popup      = 'X'
                suppress_screen     = ' '
                with_cua            = 'X'
                with_documentation  = 'X'
                with_dynpro         = 'X'
                with_includes       = 'X'
                with_textpool       = 'X'
                with_variants       = 'X'
           IMPORTING
                corrnumber          = lv_corrnumber_1
                devclass            = lv_devclass_1
           EXCEPTIONS
                enqueue_lock        = 1
                object_not_found    = 2
                permission_failure  = 3
                reject_copy         = 4
                OTHERS              = 5.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        EXIT.
      ENDIF.
      lv_corrnumber = lv_corrnumber_1.
      lv_devclass   = lv_devclass_1.


      CONCATENATE 'BC426_' lv_number 'E01' INTO lv_include.
      lv_state = 'I'.
      READ REPORT lv_include INTO lt_abaptext STATE 'I'.
      IF sy-subrc <> 0.
        READ REPORT lv_include INTO lt_abaptext STATE 'A'.
        lv_state = 'A'.
      ENDIF.

      CONCATENATE 'SAPBC426_' lv_number INTO lv_transaction.
      LOOP AT lt_abaptext ASSIGNING <lv_line>.
        IF copy_xx = 'X'.
          REPLACE 'SAPBC426_XX' WITH lv_transaction INTO <lv_line>.
        ELSE.
          REPLACE 'SAPBC426_00' WITH lv_transaction INTO <lv_line>.
        ENDIF.
      ENDLOOP.

      INSERT REPORT lv_include FROM lt_abaptext STATE lv_state.
    ENDIF.

    IF iv_with_trn = 'X'.
      CONCATENATE 'SAPBC426_' lv_number INTO lv_transaction.
      CONCATENATE 'SAPMBC426_' lv_number INTO lv_target_prog_2.
      CALL FUNCTION 'RS_TRANSACTION_DELETE'
        EXPORTING
          objectname             = lv_transaction
*       CLIENT_WARNING         = ' '
       EXCEPTIONS
         not_excecuted          = 1
         object_not_found       = 2
         OTHERS                 = 3.

      ls_data-program = lv_target_prog_2.
      ls_data-screen  = '0100'.
      CALL FUNCTION 'RS_TRANSACTION_ADD'
        EXPORTING
          objectname               = lv_transaction
*       CLIENT_WARNING           = ' '
          data_part                = ls_data
*       MONITOR_ACTIVATE         = 'X'
        EXCEPTIONS
          already_exists           = 1
          permission_failure       = 2
          OTHERS                   = 3.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        EXIT.
      ENDIF.
    ENDIF.

    IF lv_number = '99'.
      EXIT.
    ELSE.
      ADD 1 TO lv_number.
    ENDIF.
  ENDDO.

* chage srcsystem for modification assistant
  UPDATE tadir SET srcsystem = 'SAP' WHERE devclass = lv_devclass.

ENDFORM.
*---------------------------------------------------------------------*
*       FORM delete_versions                                          *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  IV_DELETE_VERSIONS                                            *
*  -->  IV_REPS_NAME                                                  *
*---------------------------------------------------------------------*
FORM delete_versions USING iv_delete_versions
                           iv_reps_name LIKE sy-repid.

  DATA: lv_dynp_id(44) TYPE c.

  IF iv_delete_versions = 'X'.
    DELETE FROM vrsd
           WHERE  objtype  = 'REPS'
           AND    objname  = iv_reps_name.

    DELETE FROM  vrsx2
           WHERE  relid    = 'RE'
           AND    objname  = iv_reps_name.

    IF iv_reps_name(10) = 'SAPMBC426_'.
      lv_dynp_id = iv_reps_name.
      lv_dynp_id+40(4) = '0100'.
      DELETE FROM vrsd WHERE objtype = 'DYNP'
                       AND   objname = lv_dynp_id.
      DELETE FROM vrsx WHERE relid = 'DY'
                       AND   objname = lv_dynp_id.
    ENDIF.
  ENDIF.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM delete_report                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  IV_WITH_PROGRAMS                                              *
*  -->  IV_REPS_NAME                                                  *
*---------------------------------------------------------------------*
FORM delete_report USING iv_with_programs
                         iv_reps_name LIKE sy-repid.

  DATA: lv_dynp_id(44) TYPE c.

  IF iv_with_programs = 'X'.
    DELETE REPORT iv_reps_name STATE 'I'.
    DELETE REPORT iv_reps_name STATE 'A'.

    DELETE FROM  smodilog
           WHERE  sub_type  = 'REPS'
           AND    sub_name  = iv_reps_name.
    DELETE FROM smodisrc
           WHERE  sub_type  = 'REPS'
           AND    sub_name  = iv_reps_name.


    IF iv_reps_name(10) = 'SAPMBC426_'.
      lv_dynp_id = iv_reps_name.
      lv_dynp_id+40(4) = '0100'.

      DELETE FROM  smodilog
             WHERE  sub_type  = 'DYNP'
             AND    sub_name  = lv_dynp_id.

      DELETE FROM  smodisrc
             WHERE  sub_type  = 'DYNP'
             AND    sub_name  = lv_dynp_id.
    ENDIF.
  ENDIF.
ENDFORM.
