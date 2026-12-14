*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_PMNT_BLOCK_RESET                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YTEL05_pmnt_block_reset         .
DATA: lv_pmnt_block TYPE dzlspr
     ,lv_ctrtbu_id  TYPE cacs_s_ctrtbu_id_s-ctrtbu_id.

DATA: markfield1    TYPE c.
DATA: lv_docse      LIKE YTEL05_docse .
DATA: so_vert       LIKE RANGE OF cacs_ctrtbu-ctrtbu_id.
DATA: so_pmnt       TYPE RANGE OF dzlspr.
DATA: pa_date       LIKE sy-datum.
DATA: pa_appl       TYPE cacsappl.
DATA: cacs_pmnt     LIKE indx-srtfd.
DATA: lv_stm_ty     LIKE tcacs_stmty-stm_typ
     ,lv_trisys     LIKE tcacs_trisys
     ,lv_docse_stm  LIKE YTEL05_docse.



IMPORT so_vert so_pmnt pa_date pa_appl FROM
                                            MEMORY ID cacs_pmnt.



*----------------------------------------------------------------------*
*Now the application is right and its allowed for the user to acces the
* information
***********************************************************
* Check what if the user already want to leave the program.
***********************************************************
CHECK sy-subrc = 0.

SET PF-STATUS '0001'.
*Get Documents with reserve marked with the choosen select-options
PERFORM select_documents TABLES so_vert so_pmnt
                         USING pa_date .

AT USER-COMMAND.
  CASE sy-ucomm.
*Button with Payment_block reset choosen
    WHEN  'LIST'.
      SET PF-STATUS '0002'.
      DO.
        CLEAR markfield1.
        READ LINE sy-index
             FIELD VALUE markfield1.
        IF sy-subrc NE 0. EXIT. ENDIF.
        CHECK markfield1 NE space.

        PERFORM check_posting_possible.

        CALL FUNCTION 'YTEL05_PMNT_GET_PAYINFO'
          EXPORTING
            i_docse     = lv_docse
            i_appl      = pa_appl
          IMPORTING
            e_stm_ty    = lv_stm_ty
            e_docse_stm = lv_docse_stm
            e_trisys    = lv_trisys.

        CASE lv_trisys-payee_id.
          WHEN 'FI  '.
*Check the document in FI
            PERFORM check_ac_document USING pa_appl.
*Check the document in HR
          WHEN 'HR  '.
*Removed for transporting reasons
            DATA: lv_dochd     LIKE YTEL05_dochd .

            CALL FUNCTION 'YTEL05_PMNT_POST_RES_HR'
              EXPORTING
                i_docse     = lv_docse
                i_appl      = pa_appl
                i_stm_ty    = lv_stm_ty
                i_trisys    = lv_trisys
                i_docse_stm = lv_docse_stm
              IMPORTING
                e_dochd     = lv_dochd
              EXCEPTIONS
                hr_error    = 1.
            PERFORM update_docse
                            USING
                             lv_dochd-doc_id
                             lv_dochd-post_year
                             lv_docse-settl_pos.

*Check the document in IS-CS
          WHEN 'ISCD'.
            CALL FUNCTION 'YTEL05_PMNT_POST_RES_ISCD'
              EXPORTING
                i_docse     = lv_docse
                i_appl      = pa_appl
                i_stm_ty    = lv_stm_ty
                i_trisys    = lv_trisys
                i_docse_stm = lv_docse_stm
              IMPORTING
                e_dochd     = lv_dochd
              EXCEPTIONS
                iscd_error  = 1.
            IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
            ENDIF.
            PERFORM update_docse
                            USING
                             lv_dochd-doc_id
                             lv_dochd-post_year
                             lv_docse-settl_pos.

          WHEN OTHERS.
        ENDCASE.
      ENDDO.

*Button for select all rows choosen
    WHEN 'ALL'.

      DO.
        READ LINE sy-index
             FIELD VALUE markfield1.

        IF sy-subrc NE 0. EXIT. ENDIF.

        MODIFY CURRENT LINE
        FIELD VALUE markfield1 FROM 'X'.

      ENDDO.
*Button for unselect all rows choosen
    WHEN 'UNDOALL'.
      DO.
        READ LINE sy-index
             FIELD VALUE markfield1.

        IF sy-subrc NE 0. EXIT. ENDIF.

        MODIFY CURRENT LINE
        FIELD VALUE markfield1 FROM ' '.
      ENDDO.
    WHEN 'REFRESH'.
      NEW-PAGE WITH-HEADING WITH-TITLE.
      SET PF-STATUS '0001'.
      PERFORM select_documents TABLES so_vert so_pmnt
                               USING  pa_date .
    WHEN 'BACK'.
      EXIT.

  ENDCASE.


  INCLUDE YTEL05_pmnt_block_reset_f001.
*  INCLUDE cacs_pmnt_block_reset_f001.

  INCLUDE YTEL05_pmnt_block_reset_f002.
*  INCLUDE cacs_pmnt_block_reset_f002.

  INCLUDE YTEL05_pmnt_block_reset_f003.
*  INCLUDE cacs_pmnt_block_reset_f003.

  INCLUDE cacs_pmnt_block_reset_f004.

  INCLUDE cacs_pmnt_block_reset_f005.

  INCLUDE cacs_pmnt_block_reset_f006.


*&---------------------------------------------------------------------*
*&      Form  Update_docse
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LV_DOCHD_DOC_ID  text
*      -->P_LV_DOCHD_POST_YEAR  text
*      -->P_LV_DOCSE_SETTL_POS  text
*----------------------------------------------------------------------*
FORM update_docse USING    p_lv_dochd_doc_id
                           p_lv_dochd_post_year
                           p_lv_docse_settl_pos.

*local declarations
  DATA: lv_ts TYPE cacstimestamp.

*DB Conversion get the timestamp for database changes
  CALL FUNCTION 'YTEL05_DB_UPDATE_TS_GET'
    IMPORTING
      ev_timestamp = lv_ts.

*-Update the Pmnt-block mark in the Commision system (reset it with
*-blank)
  UPDATE YTEL05_docse "DBC_OK
    SET pmnt_block = ''
        upd_timestamp = lv_ts
  WHERE doc_id     = p_lv_dochd_doc_id
    AND post_year  = p_lv_dochd_post_year
    AND settl_pos  = p_lv_docse_settl_pos.

  IF sy-subrc <> 0.
    MESSAGE a507(cacspy). " database error
*    message id sy-msgid type sy-msgty number sy-msgno
*            with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ROLLBACK WORK.
  ENDIF.
ENDFORM.                    " Update_docse

INCLUDE YTEL05_pmnt_block_reset_f007.
