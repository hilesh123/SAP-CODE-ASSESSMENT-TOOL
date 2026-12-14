REPORT yz_rplstmc0 .
* 4.6C
* QASPH0K008854 01.02.2000 E/A-Datum mit FB bestimmen

INCLUDE yz_rplstmcd.


SELECTION-SCREEN BEGIN OF BLOCK b01 WITH FRAME TITLE text-b01.
*parameters: molga like t500t-molga  memory id mol,
PARAMETERS: stamm LIKE t5ce0t-stamm,
            refda TYPE p02st_refda DEFAULT sy-datum,
            no_msg type flag default 'X',
            no_prt type flag default 'X'.
SELECTION-SCREEN END OF BLOCK b01.



*-----------------------------------------------------------------------
INITIALIZATION.
* get parameter id 'MOL' field molga.
  g_molga = c_molga.


  SELECT * FROM t5ce1 INTO TABLE i5ce1.


  SELECT stamm FROM t5ce0 INTO stamm
               WHERE molga EQ g_molga
               ORDER BY stamm.
    EXIT.
  ENDSELECT.


*-----------------------------------------------------------------------
AT SELECTION-SCREEN ON VALUE-REQUEST FOR stamm.
  PERFORM stamm_popup USING g_molga.


*-----------------------------------------------------------------------
*at selection-screen on molga.
*  g_molga = molga.



*-----------------------------------------------------------------------
START-OF-SELECTION.
  SELECT SINGLE intca FROM t500l INTO g_intca
                      WHERE molga EQ g_molga.

  IF sy-subrc EQ 0.
    SELECT land1 FROM t005 INTO g_fromcntry
                 UP TO 1 ROWS
                 WHERE intca EQ g_intca.
      EXIT.
    ENDSELECT.
  ENDIF.

  pn-begda = pn-endda = refda.


  SELECT SINGLE * FROM t5ce0 WHERE molga EQ g_molga
                               AND stamm EQ stamm.
  IF sy-subrc NE 0.
    MESSAGE s198(5c) WITH stamm g_molga.
*   Stammblatt &1 wurde im Land &2 nicht gefunden

    STOP.
  ENDIF.

  SELECT * FROM t5ce2 INTO TABLE i5ce2
                      WHERE molga EQ g_molga
                        AND stamm EQ stamm.
  IF i5ce2[] IS INITIAL.
*   message s199(5c) with stamm molga.
*   Dem Stammblatt &1 des Landes &2 ist keine Datenherkunft zugeordnet
    CLEAR pernr-pernr.
    append_message 'W' '199' stamm g_molga ' '  ' '.
  ELSE.
    SORT i5ce2.
  ENDIF.

  SELECT  * FROM t5ce3 INTO TABLE i5ce3
                       WHERE molga EQ g_molga
                         AND stamm EQ stamm.
  SORT i5ce3.


  IF sy-batch IS INITIAL.
    MOVE:
          '*' TO pr_options-tddest,
          '*' TO pr_options-tddelete,
          '*' TO pr_options-tdimmed,
* relevant zur Unterdr ckung der Druckparameterabfrage
          'X' to pr_options-TDPREVIEW.
  ELSE.
    CALL FUNCTION 'GET_PRINT_PARAMETERS'
         EXPORTING
*             ARCHIVE_ID             = C_CHAR_UNKNOWN
*             ARCHIVE_INFO           = C_CHAR_UNKNOWN
*             ARCHIVE_MODE           = C_CHAR_UNKNOWN
*             ARCHIVE_TEXT           = C_CHAR_UNKNOWN
*             AR_OBJECT              = C_CHAR_UNKNOWN
*             ARCHIVE_REPORT         = C_CHAR_UNKNOWN
*             AUTHORITY              = C_CHAR_UNKNOWN
*             COPIES                 = C_NUM3_UNKNOWN
*             COVER_PAGE             = C_CHAR_UNKNOWN
*             DATA_SET               = C_CHAR_UNKNOWN
*             DEPARTMENT             = C_CHAR_UNKNOWN
*             DESTINATION            = C_CHAR_UNKNOWN
*             EXPIRATION             = C_NUM1_UNKNOWN
*             IMMEDIATELY            = C_CHAR_UNKNOWN
*             IN_ARCHIVE_PARAMETERS  = ' '
              in_parameters          = pri_params
*             LAYOUT                 = C_CHAR_UNKNOWN
*             LINE_COUNT             = C_INT_UNKNOWN
*             LINE_SIZE              = C_INT_UNKNOWN
*             LIST_NAME              = C_CHAR_UNKNOWN
*             LIST_TEXT              = C_CHAR_UNKNOWN
              mode                   = 'PARAMS'
*             NEW_LIST_ID            = C_CHAR_UNKNOWN
              no_dialog              = 'X'
*             RECEIVER               = C_CHAR_UNKNOWN
*             RELEASE                = C_CHAR_UNKNOWN
*             REPORT                 = C_CHAR_UNKNOWN
*             SAP_COVER_PAGE         = C_CHAR_UNKNOWN
*             SAP_OBJECT             = C_CHAR_UNKNOWN
*             TYPE                   = C_CHAR_UNKNOWN
              user                   = sy-uname
         IMPORTING
*             OUT_ARCHIVE_PARAMETERS =
              out_parameters         = pri_params
*             VALID                  =
         EXCEPTIONS
              invalid_print_params   = 1
              invalid_archive_params = 2
              OTHERS                 = 3.

    pr_options = itcpo.

    MOVE: pri_params-pdest TO pr_options-tddest,
          pri_params-primm TO pr_options-tdimmed,
          pri_params-pdest TO pr_options-tdsuffix1,
          pri_params-plist TO pr_options-tdsuffix2,
          pri_params-prrel TO pr_options-tddelete.
  ENDIF.

  if no_prt = 'X'.
    PERFORM open_form_screen USING g_subrc.
  else.
    PERFORM open_form USING g_subrc.
  endif.

  IF g_subrc NE 0.
    STOP.
  ENDIF.

  ASSIGN: (c_height_fnam) TO <g_saps_height>,
          (c_remhgt_fnam) TO <g_saps_remhgt>,
          (c_top_fnam)    TO <g_saps_top>,
          (c_wpx_fnam)    TO <g_saps_x>,
          (c_wpy_fnam)    TO <g_saps_y>.


*-----------------------------------------------------------------------
GET pernr.
  CLEAR windata.


*-----------------------------------------------------------------------
* Molga pr fen
*-----------------------------------------------------------------------
  LOOP AT p0001 WHERE begda LE pn-endda
                  AND endda GE pn-begda.
    EXIT.
  ENDLOOP.


  IF p0001-werks NE t500p-persa.
    SELECT SINGLE * FROM t500p WHERE persa EQ p0001-werks.
  ENDIF.

  IF sy-subrc EQ 0.
    g_per_molga = t500p-molga.

    IF g_per_molga NE g_molga.
*     message w194(5c) with & &.
*     L nderkennzeichen &1 des Mitarbeiters weicht von Sel.parameter &2
      append_message 'W' '194' g_per_molga g_molga ' '  ' '.
    ENDIF.
  ENDIF.


*-----------------------------------------------------------------------
*  ber alle Datenherk nfte
*-----------------------------------------------------------------------
  LOOP AT i5ce2 INTO f_t5ce2.
    READ TABLE i5ce1 INTO f_t5ce1
                     WITH KEY dator = f_t5ce2-dator.

    IF sy-subrc EQ 0.
*-----------------------------------------------------------------------
*     Daten beschaffen
*-----------------------------------------------------------------------
      CALL FUNCTION f_t5ce1-rfunc
           EXPORTING
                molga      = g_molga
                stamm      = stamm
                dator      = f_t5ce2-dator
                pernr      = pernr-pernr
                begda      = refda
                endda      = refda
           TABLES
                messagetab = messagetab
           CHANGING
                winda      = windata.
    ENDIF.
  ENDLOOP.


  PERFORM write_windata.



*-----------------------------------------------------------------------
END-OF-SELECTION.

  CALL FUNCTION 'CLOSE_FORM'
*      IMPORTING
*           RESULT                   =
*           RDI_RESULT               =
*      TABLES
*           OTFDATA                  =
       EXCEPTIONS
            unopened                 = 1
            bad_pageformat_for_print = 2
            OTHERS                   = 3.


  IF NOT messagetab[] IS INITIAL.
    IF sy-batch IS INITIAL.
      SELECT SINGLE * FROM t5ce0t WHERE sprsl EQ sy-langu
                                    AND molga EQ g_molga
                                    AND stamm EQ stamm.
      if no_msg <> 'X'.
        CALL FUNCTION 'HR_CH_DISPLAY_MESSAGE_LIST'
             EXPORTING
                  root_title = 'Meldungen'(010)
                  root_descr = t5ce0t-ltext
             TABLES
                  errorlist  = messagetab
*               REJECTLIST =
             .
      endif.
    ENDIF.
  ENDIF.

  INCLUDE rplstmcf.


* XOL fecit MCMXCVIII

FORM open_form_SCREEN USING p_subrc LIKE sy-subrc.

  DATA: l_result LIKE itcpp,
        l_dialog TYPE c.

  IF sy-batch IS INITIAL.                  " kein Batch-Prozess
* relevant zur Unterdr ckung der Druckparameterabfrage
    clear: l_dialog.
  else.
    l_dialog = sy-batch.
    TRANSLATE l_dialog USING 'X  X'.
  endif.
  TRANSLATE l_dialog USING 'X  X'.

  CALL FUNCTION 'OPEN_FORM'
       EXPORTING
            application                 = 'TX'
*           ARCHIVE_INDEX               =
*           ARCHIVE_PARAMS              =
            device                      = 'PRINTER'
            dialog                      = ' '
            form                        = t5ce0-formu
            language                    = sy-langu
            options                     = pr_options
*           MAIL_SENDER                 =
*           MAIL_RECIPIENT              =
*           MAIL_APPL_OBJECT            =
*           RAW_DATA_INTERFACE          = '*'
       IMPORTING
*           LANGUAGE                    =
*           NEW_ARCHIVE_PARAMS          =
            result                      = l_result
       EXCEPTIONS
            canceled                    = 1
            device                      = 2
            form                        = 3
            options                     = 4
            unclosed                    = 5
            mail_options                = 6
            archive_error               = 7
            invalid_fax_number          = 8
            more_params_needed_in_batch = 9
            OTHERS                      = 10.

  IF sy-subrc EQ 0  OR  sy-subrc EQ 5.
    MOVE-CORRESPONDING l_result TO pr_options.
    p_subrc = 0.
  ELSE.
    MESSAGE ID sy-msgid TYPE 'S' NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.

    p_subrc = 4.
  ENDIF.

ENDFORM.                               " OPEN_FORM_SCREEN
