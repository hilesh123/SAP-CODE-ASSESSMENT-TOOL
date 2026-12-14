*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

REPORT  YHITEC_convert_docs           .

*-----------------------------------------------------------------------
* Standard EWU INCLUDEs f r Datendefinitione
*-----------------------------------------------------------------------
INCLUDE ewustddd.                      "Allg. EWU Datendefinitionen
INCLUDE ewcstddd. "Spezielle EWU Cluster Datendefinitionen


*-----------------------------------------------------------------------
* Tables
*-----------------------------------------------------------------------
TABLES: YHITEC_dochd,
        YHITEC_docse,
        YHITEC_docre,
        YHITEC_docdt,
        YHITEC_docva.


*-----------------------------------------------------------------------
* (LOCAL) DATA DEFINITIONS
*-----------------------------------------------------------------------
*interne Tabellen
DATA:
  upd_rec        LIKE YHITEC_dochd OCCURS 0 WITH HEADER LINE,
  umsu           LIKE upd_rec      OCCURS 0 WITH HEADER LINE,
  t_YHITEC_docse LIKE YHITEC_docse OCCURS 0 WITH HEADER LINE,
  t_YHITEC_docre LIKE YHITEC_docre OCCURS 0 WITH HEADER LINE,
  t_YHITEC_docdt LIKE YHITEC_docdt OCCURS 0 WITH HEADER LINE,
  t_YHITEC_docva LIKE YHITEC_docva OCCURS 0 WITH HEADER LINE,
  t_tcacs_upd    LIKE tcacs_upd    OCCURS 0 WITH HEADER LINE.

*allgemeine Variablen
DATA:
  testrun TYPE bool VALUE yes,
  d_prodflag   LIKE ewupak-prodflag,
  paket LIKE ewufz-paket,
  cursor_tab TYPE cursor,
*Satzz hler Verarbeitung Kopftabelle
  lineread_old  TYPE i,                "Anzahl verarbeiteter Kopfs tze
  lineupd_old  TYPE i,                 "Anzahl aktualisierter Kopfs tze
*Satzz hler abh ngige Tabellen
  lineread_YHITEC_docse TYPE i,        "Anzahl gelesener S tze
  lineupd_YHITEC_docse  TYPE i,        "Anzahl ge nderter S tze
  number_YHITEC_docse   TYPE i,        "Anzahl aktualisierter S tze
  lineread_YHITEC_docre TYPE i,        "Anzahl gelesener S tze
  lineupd_YHITEC_docre  TYPE i,        "Anzahl ge nderter S tze
  number_YHITEC_docre   TYPE i,        "Anzahl aktualisierter S tze
  lineread_YHITEC_docdt TYPE i,        "Anzahl gelesener S tze
  lineupd_YHITEC_docdt  TYPE i,        "Anzahl ge nderter S tze
  number_YHITEC_docdt   TYPE i,        "Anzahl aktualisierter S tze
  lineread_YHITEC_docva TYPE i,        "Anzahl gelesener S tze
  lineupd_YHITEC_docva  TYPE i,        "Anzahl ge nderter S tze
  number_YHITEC_docva   TYPE i.        "Anzahl aktualisierter S tze

*zu verarbeitende Tabellen
DATA:
  acttable   LIKE dd02l-tabname VALUE 'YHITEC_DOCHD',
  acttable01 LIKE dd02l-tabname VALUE 'YHITEC_DOCVA',
  acttable02 LIKE dd02l-tabname VALUE 'YHITEC_DOCRE',
  acttable03 LIKE dd02l-tabname VALUE 'YHITEC_DOCDT',
  acttable04 LIKE dd02l-tabname VALUE 'YHITEC_DOCSE'.

*Fehlerprotokollierung
TYPES:
  BEGIN OF ys_errrec,
    tabname     LIKE ewufz-tabname,
    key         TYPE XSTRING,
    viewname    LIKE ewufz-tabname,
    t_error     TYPE ys_error     OCCURS 1,
  END OF ys_errrec,
  yt_errrec TYPE ys_errrec OCCURS 0.
DATA:
  gt_error TYPE yt_errrec WITH HEADER LINE.


*-----------------------------------------------------------------------
* Initialisierung
*-----------------------------------------------------------------------
START-OF-SELECTION.
*  berpr fen ob laut Customizing Umsetzung  berhaupt m glich
  DATA: ts TYPE cacstimestamp,
        ts2 TYPE timestamp.
  GET TIME STAMP FIELD ts2.
  ts = ts2.
  t_tcacs_upd-appl = 'YHITEC'.
  CALL FUNCTION 'CACS_VERSION_HANDLING'
       EXPORTING
            i_selection = '14'
            i_tabnam    = 'TCACS_UPD'
            i_begin     = ts
            i_structure = t_tcacs_upd
       TABLES
            cacs_back   = t_tcacs_upd
       EXCEPTIONS
            OTHERS      = 0.
  READ TABLE t_tcacs_upd WITH KEY
  flg_claim = 'X' flg_offset = ' ' flg_resp = ' ' flg_due = ' '
  TRANSPORTING NO FIELDS.
  IF sy-subrc = 0.
    READ TABLE t_tcacs_upd WITH KEY
    flg_claim = ' ' flg_offset = 'X' flg_resp = ' ' flg_due = ' '
    TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      READ TABLE t_tcacs_upd WITH KEY
      flg_claim = ' ' flg_offset = ' ' flg_resp = 'X' flg_due = ' '
      TRANSPORTING NO FIELDS.
      IF sy-subrc = 0.
        READ TABLE t_tcacs_upd WITH KEY
        flg_claim = ' ' flg_offset = ' ' flg_resp = ' ' flg_due = 'X'
        TRANSPORTING NO FIELDS.
        IF sy-subrc = 0.
          READ TABLE t_tcacs_upd WITH KEY
          flg_claim = 'X' flg_offset = 'X' flg_resp = 'X' flg_due = 'X'
          TRANSPORTING NO FIELDS.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
  IF sy-subrc <> 0.
    PERFORM append_line USING '1' 'A' 'CACS_EURO' '001' space
                                  sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    PERFORM update_status_and_exit USING 'A'.
    MESSAGE a001(cacs_euro).
*   Belegumrechnung wegen fehlender Fortschreibungstypen nicht m glich
  ENDIF.
*Lesen des Pakets und seines zugeh rigen Status f r weitere Verarbeitung
  CALL FUNCTION 'EWU_PAKET_GET'
       IMPORTING
            prodflag = d_prodflag
       CHANGING
            paket    = paket
       EXCEPTIONS
            OTHERS   = 1.

  IF d_prodflag = 'P'.
    testrun = space.
  ELSEIF d_prodflag = 'T'.
    time_esti = yes.
  ENDIF.

  programm = sy-repid.

*Initialsieren des Cluster-Handlings
  PERFORM init_parms.

*Initialsieren des Status-Handlings
  PERFORM initialize_status.

*Parallelisierung der Konvertierung (prinzipiell) erm glichen. Die
*Entscheidung  ber tats chliche parallele Abarbeitung wird durch EWU
*Steuerung getroffen
  PERFORM make_parallel_acttables USING acttable.


*-----------------------------------------------------------------------
* Start Verarbeitung
* Innerhalb von MAIN_STEPS werden die Formroutinen
*    --> SEL_DATA
*    --> UPD_DATA
*    --> END_DATA
* aufgerufen. Diese Routinen sind lokal implementiert.
*-----------------------------------------------------------------------
  PERFORM main_steps.


*-----------------------------------------------------------------------
* Standard EWU INCLUDEs f r Formroutinen
*-----------------------------------------------------------------------
  INCLUDE ewustdpe.                    "Allg. EWU Routinen
  INCLUDE ewwususi.                    "Allg. EWU Routinen
  INCLUDE ewucsusi.                    "Spezielle EWU Cluster Routinen


*-----------------------------------------------------------------------
* IS-IS-CS INCLUDE f r spezielle Umsetzroutinen
*-----------------------------------------------------------------------
  INCLUDE YHITEC_convert_docs_forms.
*INCLUDE CACS_CONVERT_DOCS_FORMS.
*  INCLUDE YHITEC_CONVERT_DOCS_FORMS.


*-----------------------------------------------------------------------
* Lokale Formroutinen
*-----------------------------------------------------------------------
FORM error_handling.
  PERFORM append_line USING '1' sy-msgty sy-msgid sy-msgno space
                                sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  MAKE_PARALLEL_ACTTABLES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_PROGRAMM  text                                             *
*----------------------------------------------------------------------*
FORM make_parallel_acttables USING    p_acttable LIKE acttable.
  DATA: ld_egal(30), ld_nummer LIKE ewuclct-task_numb, ld_delimiter(2).

  IF p_acttable CA '/'.
    ld_nummer = p_acttable+sy-fdpos.
    CALL FUNCTION 'EWU_CL_CREATE_PARALLEL_TABNAME'
         EXPORTING
              number           = ld_nummer
              tabname_original = acttable01
         IMPORTING
              tabname_parallel = acttable01.
    CALL FUNCTION 'EWU_CL_CREATE_PARALLEL_TABNAME'
         EXPORTING
              number           = ld_nummer
              tabname_original = acttable02
         IMPORTING
              tabname_parallel = acttable02.
    CALL FUNCTION 'EWU_CL_CREATE_PARALLEL_TABNAME'
         EXPORTING
              number           = ld_nummer
              tabname_original = acttable03
         IMPORTING
              tabname_parallel = acttable03.
    CALL FUNCTION 'EWU_CL_CREATE_PARALLEL_TABNAME'
         EXPORTING
              number           = ld_nummer
              tabname_original = acttable04
         IMPORTING
              tabname_parallel = acttable04.

  ENDIF.
ENDFORM.                               " MAKE_PARALLEL_ACTTABLES


*---------------------------------------------------------------------*
*       FORM SEL_DATA                                                 *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM sel_data.
*initialisiere Anzahl S tze im Cluster
  MOVE 0 TO: h_clunoe.
*setze aktuelle Cluster Nummer
  h_umsid = 1.
*initialisiere itab f r Kopftabelle
  REFRESH: umsu. CLEAR umsu.

*Open Cursor auf Kopftabelle -> das Lesen erfolgt mandantenunabh ngig,
*die  bernahme eines gelesenen Satzes allerdings mandantenabh ngig
*(Hintergrund Performance)
  OPEN CURSOR WITH HOLD cursor_tab FOR
       SELECT * FROM YHITEC_dochd CLIENT SPECIFIED. "#EC CI_NOWHERE

*Verarbeitung der Kopftabelle
  DO.
* GET NEXT RECORD
    FETCH NEXT CURSOR cursor_tab INTO upd_rec.
    IF    ( h_clunoe >= p_clunoe ) "max. Satzanz. f r Cluster erreicht ?
       OR ( sy-subrc NE 0 )            "Ende erreicht ?
*Laufzeitprognose und Anzahl gelesener Kopfs tze >= 50000 ?
       OR ( time_esti = 'X' AND lineread >= prognose_run ).
      d_subrc = sy-subrc.
      IF sy-subrc = 0 OR h_umsid > 1.
        PERFORM write_cluster IN PROGRAM (h_prog)
                TABLES umsu USING h_umsid.
        PERFORM write_lineread_cluster USING lineread.
        ADD 1 TO h_umsid.
        h_clunoe = 0.
        REFRESH umsu.
        IF time_esti EQ ''.
          CALL FUNCTION 'DB_COMMIT'.
        ENDIF.
      ENDIF.
      IF    d_subrc <> 0
         OR ( time_esti = 'X' AND lineread >= prognose_run ).
        CLOSE CURSOR cursor_tab.
        EXIT.
      ENDIF.
    ENDIF.
*
    CHECK upd_rec-mandt EQ sy-mandt.

    lineread = lineread + 1.

    APPEND  upd_rec TO umsu.
    ADD 1 TO h_clunoe.
  ENDDO.

ENDFORM.                                                    " SEL_DATA


*---------------------------------------------------------------------*
*       form upd_data                                                 *
*---------------------------------------------------------------------*
*       ........
*
*---------------------------------------------------------------------*
FORM upd_data.
  h_umsid = p_umsid. "akt. Cluster Nr. = untere Int.grenze Par.update
  MOVE 0 TO: lineread, lineupd.
  lineupd = lineupd_old.

  WHILE h_umsid <= p_umsi2 AND exit_prog = ''.
    IF p_umsi2 > 1.
      PERFORM read_cluster IN PROGRAM (h_prog)
              TABLES umsu USING h_umsid.
      IF sy-subrc <> 0.
        IF h_umsid < p_umsi2.
          MESSAGE x010(ad) WITH 'Import of Cluster No.' p_relid
          h_umsid 'failed. See Note 169094.'.               "#EC NOTEXT
        ENDIF.
        EXIT.
      ENDIF.
    ENDIF.

* Satzanzahl, bei welcher Commit abgesetzt wird errechnen.
    DESCRIBE TABLE umsu LINES h_clu_lineread.
    commit_pro_lines = h_clu_lineread DIV anzcomclu.
    IF commit_pro_lines = 0.
      commit_pro_lines = h_clu_lineread.
    ENDIF.
    commit_counter = 0.

    LOOP AT umsu INTO upd_rec.
*EXIT_PROG ist global definiert und wird in den einzelnen Conv.Routinen
*gesetzt
      IF exit_prog = 'X'. EXIT. ENDIF.

      lineread = lineread + 1.
      CHECK:  lineread > lineread_old.

* process time-estimation
      IF time_esti = yes AND lineread >= prognose_pre.
        IF lineread = prognose_pre.
          REFRESH upd_rec. CLEAR: lineupd, number.
          REFRESH: t_YHITEC_docse, t_YHITEC_docre, t_YHITEC_docdt,
                   t_YHITEC_docva.
          CLEAR: lineupd_YHITEC_docse, number_YHITEC_docse,
                 lineupd_YHITEC_docre, number_YHITEC_docre,
                 lineupd_YHITEC_docdt, number_YHITEC_docdt,
                 lineupd_YHITEC_docva, number_YHITEC_docva.
          CLEAR commit_block.
          GET RUN TIME FIELD zeit.
        ENDIF.
        IF lineread >= prognose_run.
          GET RUN TIME FIELD zeit.
          EXPORT zeit TO MEMORY ID 'ZEIT'.
          exit_prog = 'X'.
          EXIT.
        ENDIF.
      ENDIF.

*-----------------------------------------------------------------------
* BEFORE START OF CONVERSION PER RECORD
*-----------------------------------------------------------------------
      YHITEC_dochd = upd_rec.

*-----------------------------------------------------------------------
* CONVERSION PER RECORD
*-----------------------------------------------------------------------
*Verarbeitung aller abh ngigen Tabellen eines Beleges
*Die Formroutine ist dem Include 'YHITEC_CURR_CONVERSION_FORMS'
*enthalten. Durch Setzen von 'M_CONVERSION' ruft diese Formroutine in
*das aufrufende Programm zur ck, in dem dann die eigentliche Umsetzung
*stattfindet -- in diesem Programm durch die speziellen Euroroutinen
*CONVERT_SV und CONVERT_CUKEY
      PERFORM convert_single_document TABLES t_YHITEC_docva
                                             t_YHITEC_docre
                                             t_YHITEC_docdt
                                             t_YHITEC_docse
                                      USING YHITEC_dochd
                                            'EUR'
                                            'M_CONVERSION'.
*Umsetzen des W hrungsschl ssels in der Kopftabelle
      PERFORM convert_cukey TABLES it_messg
                            USING  upd_rec-led_curr
                                   changed.

*-----------------------------------------------------------------------
* AFTER CONVERSION PER RECORD
*-----------------------------------------------------------------------
      IF NOT it_messg IS INITIAL.
        PERFORM process_error TABLES gt_error it_messg
          USING    acttable 'YHITEC_DOCHD' YHITEC_dochd ''
          CHANGING g_severity g_maxseverity.
        IF     g_severity EQ 'E'.
          changed = no.
        ELSEIF g_severity EQ 'A'.
          exit_prog = 'X'.
          EXIT.
        ENDIF.
      ENDIF.

      IF changed = yes.
        APPEND upd_rec.
        number = number + 1.
        changed = no.
      ENDIF.

* Check if new commit is necessary
      commit_counter = commit_counter + 1.
      IF commit_counter >= commit_pro_lines
         AND p_umsi2 > 1.
        PERFORM count_and_db_commit.
        commit_counter = 0.
      ENDIF.

    ENDLOOP. "loop  ber alle Eintr ge eines Clusters

    ADD 1 TO h_umsid.
    IF commit_counter > 0.
      PERFORM count_and_db_commit.
    ENDIF.

  ENDWHILE. "Schleife zur Verarbeitung aller Cluster

ENDFORM.


*---------------------------------------------------------------------*
*       FORM END_DATA                                                 *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM end_data.
* PREPARE PROTOCOL
  PERFORM add_status
     TABLES gt_tab_status
     USING  'YHITEC_DOCHD' lineread lineupd 0.
  PERFORM add_status
     TABLES gt_tab_status
     USING  'YHITEC_DOCVA' lineread_YHITEC_docva lineupd_YHITEC_docva 0.
  PERFORM add_status
     TABLES gt_tab_status
     USING  'YHITEC_DOCRE' lineread_YHITEC_docre lineupd_YHITEC_docre 0.
  PERFORM add_status
     TABLES gt_tab_status
     USING  'YHITEC_DOCDT' lineread_YHITEC_docdt lineupd_YHITEC_docdt 0.
  PERFORM add_status
     TABLES gt_tab_status
     USING  'YHITEC_DOCSE' lineread_YHITEC_docse lineupd_YHITEC_docse 0.

  PERFORM write_protocol
    TABLES gt_error gt_tab_status USING testrun acttable.

* UPDATE STATUS, LEAVE PROGRAM
  PERFORM update_status_and_exit USING g_maxseverity.

ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  convert_docva_record
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_IT_MESSG  text
*      -->P_YHITEC_DOCHD_POST_YEAR  text
*      -->P_YHITEC_DOCHD_DOC_ID  text
*----------------------------------------------------------------------*
FORM convert_docva_record TABLES pt_docva STRUCTURE YHITEC_docva
                          USING  value(pv_newline)
                                 value(ps_docva) STRUCTURE YHITEC_docva
                                 value(first_call)
                          CHANGING exit_flg.

  DATA:    lt_messg   LIKE ewumesg OCCURS 0 WITH HEADER LINE.
  STATICS: l_severity LIKE sy-msgty VALUE space.


  IF first_call = 'X'.
*erster abh ngiger Satz soll umgerechnet werden
    CLEAR l_severity.
  ENDIF.

  IF pv_newline = 'X'. "ein neuer Satz soll umgerechnet werden
*   before conversion per record
    CLEAR exit_flg.
    changed = no.
    lineread_YHITEC_docva = lineread_YHITEC_docva + 1.

*   conversion per record
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docva-dvalue_amnt
                              ps_docva-led_curr
                              changed.
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docva-value_amnt
                              ps_docva-led_curr
                              changed.
    PERFORM convert_cukey TABLES lt_messg
                          USING  ps_docva-led_curr
                                 changed.

*   after conversion per record
    IF NOT lt_messg IS INITIAL.
      PERFORM process_error TABLES   gt_error
                                     lt_messg
                            USING    'YHITEC_DOCVA'
                                     'YHITEC_DOCVA'
                                     ps_docva        "aktuelle Werte
                                     ''
                            CHANGING g_severity
                                     l_severity.
      IF g_severity EQ 'E'.
        changed = no.
      ELSEIF g_severity EQ 'A'.
        changed = no.
        exit_prog = 'X'. "globalen exit setzen -> Verarbeitung abbrechen
        exit_flg = 'X'.
        EXIT.
      ENDIF.
    ENDIF.

    IF changed = yes.
      APPEND ps_docva TO pt_docva.
      changed = no.
      number_YHITEC_docva = number_YHITEC_docva + 1.
    ENDIF.

  ELSE.
*CHECK nach Verarbeitung aller S tze
    IF l_severity EQ 'W'.
      IF g_maxseverity EQ ' '.
        g_maxseverity = l_severity.
      ENDIF.
    ELSEIF l_severity EQ 'E'.
      IF g_maxseverity NE 'A'.
        g_maxseverity = l_severity.
      ENDIF.
*    bergeordneter Satz kann ohne Probleme umgesetzt werden!
    ELSEIF l_severity = 'A'.
      g_maxseverity = l_severity.
*    bergeordneter Satz darf nicht umgesetzt werden!
      PERFORM add_msg TABLES it_messg
                             USING '2' l_severity 'MQ' '654'
                                   'YHITEC_DOCHD' 'YHITEC_DOCVA' '' ''.
*Satz von &1 wegen eines Fehlers bei Umsetzung von &2 nicht umgesetzt
    ENDIF.
  ENDIF.

ENDFORM.                               " convert_docva


*&---------------------------------------------------------------------*
*&      Form  convert_docre_record
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_PT_DOCRE  text
*      -->P_0140   text
*      -->P_LS_UPD_REC_RE  text
*      -->P_FIRST_CALL  text
*      <--P_EXIT_FLG  text
*----------------------------------------------------------------------*
FORM convert_docre_record TABLES pt_docre STRUCTURE YHITEC_docre
                          USING  value(pv_newline)
                                 value(ps_docre) STRUCTURE YHITEC_docre
                                 value(first_call)
                          CHANGING exit_flg.

  DATA:    lt_messg   LIKE ewumesg OCCURS 0 WITH HEADER LINE.
  STATICS: l_severity LIKE sy-msgty VALUE space.


  IF first_call = 'X'.
*erster abh ngiger Satz soll umgerechnet werden
    CLEAR l_severity.
  ENDIF.

  IF pv_newline = 'X'. "ein neuer Satz soll umgerechnet werden
*   before conversion per record
    CLEAR exit_flg.
    changed = no.
    lineread_YHITEC_docre = lineread_YHITEC_docre + 1.

*   conversion per record
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docre-due_ledamnt
                              ps_docre-led_curr
                              changed.
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docre-offset_ledamnt
                              ps_docre-led_curr
                              changed.
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docre-remval_ledamnt
                              ps_docre-led_curr
                              changed.
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docre-rem_ledamnt
                              ps_docre-led_curr
                              changed.
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docre-respval_ledamnt
                              ps_docre-led_curr
                              changed.
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docre-resp_ledamnt
                              ps_docre-led_curr
                              changed.
    PERFORM convert_cukey TABLES lt_messg
                          USING  ps_docre-led_curr
                                 changed.

*   after conversion per record
    IF NOT lt_messg IS INITIAL.
      PERFORM process_error TABLES   gt_error
                                     lt_messg
                            USING    'YHITEC_DOCRE'
                                     'YHITEC_DOCRE'
                                     ps_docre        "aktuelle Werte
                                     ''
                            CHANGING g_severity
                                     l_severity.
      IF g_severity EQ 'E'.
        changed = no.
      ELSEIF g_severity EQ 'A'.
        changed = no.
        exit_prog = 'X'. "globalen exit setzen -> Verarbeitung abbrechen
        exit_flg = 'X'.
        EXIT.
      ENDIF.
    ENDIF.

    IF changed = yes.
      APPEND ps_docre TO pt_docre.
      changed = no.
      number_YHITEC_docre = number_YHITEC_docre + 1.
    ENDIF.

  ELSE.
*CHECK nach Verarbeitung aller S tze
    IF l_severity EQ 'W'.
      IF g_maxseverity EQ ' '.
        g_maxseverity = l_severity.
      ENDIF.
    ELSEIF l_severity EQ 'E'.
      IF g_maxseverity NE 'A'.
        g_maxseverity = l_severity.
      ENDIF.
*    bergeordneter Satz kann ohne Probleme umgesetzt werden!
    ELSEIF l_severity = 'A'.
      g_maxseverity = l_severity.
*    bergeordneter Satz darf nicht umgesetzt werden!
      PERFORM add_msg TABLES it_messg
                             USING '2' l_severity 'MQ' '654'
                                   'YHITEC_DOCHD' 'YHITEC_DOCRE' '' ''.
*Satz von &1 wegen eines Fehlers bei Umsetzung von &2 nicht umgesetzt
    ENDIF.
  ENDIF.

ENDFORM.                               " convert_docre_record


*&---------------------------------------------------------------------*
*&      Form  convert_docdt_record
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_PT_DOCDT  text
*      -->P_0211   text
*      -->P_LS_UPD_REC_DT  text
*      -->P_FIRST_CALL  text
*      <--P_EXIT_FLG  text
*----------------------------------------------------------------------*
FORM convert_docdt_record TABLES pt_docdt STRUCTURE YHITEC_docdt
                                 pt_docre_orig STRUCTURE YHITEC_docre
                          USING  value(pv_newline)
                                 value(ps_docdt) STRUCTURE YHITEC_docdt
                                 value(first_call)
                          CHANGING exit_flg.

  DATA:    lt_messg LIKE ewumesg OCCURS 0 WITH HEADER LINE,
           ls_docre LIKE YHITEC_docre.
  STATICS: l_severity LIKE sy-msgty VALUE space.


  IF first_call = 'X'.
*erster abh ngiger Satz soll umgerechnet werden
    CLEAR l_severity.
  ENDIF.

  IF pv_newline = 'X'. "ein neuer Satz soll umgerechnet werden
*   before conversion per record
    CLEAR exit_flg.
    changed = no.
    lineread_YHITEC_docdt = lineread_YHITEC_docdt + 1.

    CLEAR ls_docre.
    READ TABLE pt_docre_orig WITH KEY mandt     = sy-mandt
                                      post_year = ps_docdt-post_year
                                      doc_id    = ps_docdt-doc_id
                                      remun_pos = ps_docdt-remun_pos
                                      BINARY SEARCH.
    ls_docre = pt_docre_orig.

*    select single * from YHITEC_docre into ls_docre
*                         where post_year eq ps_docdt-post_year
*                           and doc_id    eq ps_docdt-doc_id
*                           and REMUN_POS eq ps_docdt-remun_pos.

*   conversion per record
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docdt-drem_ledamnt
                              ls_docre-led_curr
                              changed.

*   after conversion per record
    IF NOT lt_messg IS INITIAL.
      PERFORM process_error TABLES   gt_error
                                     lt_messg
                            USING    'YHITEC_DOCDT'
                                     'YHITEC_DOCDT'
                                     ps_docdt        "aktuelle Werte
                                     ''
                            CHANGING g_severity
                                     l_severity.
      IF g_severity EQ 'E'.
        changed = no.
      ELSEIF g_severity EQ 'A'.
        changed = no.
        exit_prog = 'X'. "globalen exit setzen -> Verarbeitung abbrechen
        exit_flg = 'X'.
        EXIT.
      ENDIF.
    ENDIF.

    IF changed = yes.
      APPEND ps_docdt TO pt_docdt.
      changed = no.
      number_YHITEC_docdt = number_YHITEC_docdt + 1.
    ENDIF.

  ELSE.
*CHECK nach Verarbeitung aller S tze
    IF l_severity EQ 'W'.
      IF g_maxseverity EQ ' '.
        g_maxseverity = l_severity.
      ENDIF.
    ELSEIF l_severity EQ 'E'.
      IF g_maxseverity NE 'A'.
        g_maxseverity = l_severity.
      ENDIF.
*    bergeordneter Satz kann ohne Probleme umgesetzt werden!
    ELSEIF l_severity = 'A'.
      g_maxseverity = l_severity.
*    bergeordneter Satz darf nicht umgesetzt werden!
      PERFORM add_msg TABLES it_messg
                             USING '2' l_severity 'MQ' '654'
                                   'YHITEC_DOCHD' 'YHITEC_DOCDT' '' ''.
*Satz von &1 wegen eines Fehlers bei Umsetzung von &2 nicht umgesetzt
    ENDIF.
  ENDIF.

ENDFORM.                               " convert_docdt_record


*&---------------------------------------------------------------------*
*&      Form  convert_docse_record
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LT_DOCSE  text
*      -->P_0374   text
*      -->P_LS_UPD_REC_SE  text
*      -->P_FIRST_CALL  text
*      <--P_EXIT_FLG  text
*----------------------------------------------------------------------*
FORM convert_docse_record TABLES pt_docse STRUCTURE YHITEC_docse
                          USING  value(pv_newline)
                                 value(ps_docse) STRUCTURE YHITEC_docse
                                 value(first_call)
                          CHANGING exit_flg.

  DATA:    lt_messg   LIKE ewumesg OCCURS 0 WITH HEADER LINE.
  STATICS: l_severity LIKE sy-msgty VALUE space.


  IF first_call = 'X'.
*erster abh ngiger Satz soll umgerechnet werden
    CLEAR l_severity.
  ENDIF.

  IF pv_newline = 'X'. "ein neuer Satz soll umgerechnet werden
*   before conversion per record
    CLEAR exit_flg.
    changed = no.
    lineread_YHITEC_docse = lineread_YHITEC_docse + 1.

*   conversion per record
    PERFORM convert_sv TABLES lt_messg
                       USING  ps_docse-due_ledamnt
                              ps_docse-led_curr
                              changed.
    PERFORM convert_cukey TABLES lt_messg
                          USING  ps_docse-led_curr
                                 changed.

*   after conversion per record
    IF NOT lt_messg IS INITIAL.
      PERFORM process_error TABLES   gt_error
                                     lt_messg
                            USING    'YHITEC_DOCSE'
                                     'YHITEC_DOCSE'
                                     ps_docse        "aktuelle Werte
                                     ''
                            CHANGING g_severity
                                     l_severity.
      IF g_severity EQ 'E'.
        changed = no.
      ELSEIF g_severity EQ 'A'.
        changed = no.
        exit_prog = 'X'. "globalen exit setzen -> Verarbeitung abbrechen
        exit_flg = 'X'.
        EXIT.
      ENDIF.
    ENDIF.

    IF changed = yes.
      APPEND ps_docse TO pt_docse.
      changed = no.
      number_YHITEC_docse = number_YHITEC_docse + 1.
    ENDIF.

  ELSE.
*CHECK nach Verarbeitung aller S tze
    IF l_severity EQ 'W'.
      IF g_maxseverity EQ ' '.
        g_maxseverity = l_severity.
      ENDIF.
    ELSEIF l_severity EQ 'E'.
      IF g_maxseverity NE 'A'.
        g_maxseverity = l_severity.
      ENDIF.
*    bergeordneter Satz kann ohne Probleme umgesetzt werden!
    ELSEIF l_severity = 'A'.
      g_maxseverity = l_severity.
*    bergeordneter Satz darf nicht umgesetzt werden!
      PERFORM add_msg TABLES it_messg
                             USING '2' l_severity 'MQ' '654'
                                   'YHITEC_DOCHD' 'YHITEC_DOCSE' '' ''.
*Satz von &1 wegen eines Fehlers bei Umsetzung von &2 nicht umgesetzt
    ENDIF.
  ENDIF.


ENDFORM.                               " convert_docse_record


*&---------------------------------------------------------------------*
*&      Form  COUNT_AND_DB_COMMIT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
*---------------------------------------------------------------------*
*       FORM COUNT_AND_DB_COMMIT
*---------------------------------------------------------------------*
*       DATABASE COMMIT                                               *
*---------------------------------------------------------------------*
FORM count_and_db_commit.
  IF lineread > lineread_old.
*S tze z hlen
    lineupd = lineupd + number.
    lineupd_YHITEC_docva = lineupd_YHITEC_docva + number_YHITEC_docva.
    lineupd_YHITEC_docre = lineupd_YHITEC_docre + number_YHITEC_docre.
    lineupd_YHITEC_docdt = lineupd_YHITEC_docdt + number_YHITEC_docdt.
    lineupd_YHITEC_docse = lineupd_YHITEC_docse + number_YHITEC_docse.

*aktualisieren der DB-Tabellen (nur im Produktivlauf)
*Alle Bewertgss tze werden mit einem einfachen Update zur ckgeschrieben.
*F r Verg tungs-, Verg tungsdetails tze und F lligkeitss tze k nnen im
*Rahmen der Abstimmung neue Zeilen hinzukommen -> modify erforderlich
    IF testrun = no.
      SORT upd_rec BY mandt post_year doc_id.
      SORT t_YHITEC_docre BY mandt post_year doc_id remun_pos.
      SORT t_YHITEC_docse BY mandt post_year doc_id settl_pos.
      SORT t_YHITEC_docva BY mandt post_year doc_id value_pos.
      SORT t_YHITEC_docdt BY mandt post_year doc_id detail_pos.
      UPDATE YHITEC_dochd FROM TABLE upd_rec.
      UPDATE YHITEC_docva FROM TABLE t_YHITEC_docva.
      MODIFY YHITEC_docre FROM TABLE t_YHITEC_docre.
      MODIFY YHITEC_docdt FROM TABLE t_YHITEC_docdt.
      MODIFY YHITEC_docse FROM TABLE t_YHITEC_docse.
    ENDIF.

* Tabellen f r Monitoring aktualisieren
    UPDATE ewupgtab
      SET anzumsread = lineread
          anzumsupd  = lineupd
          datum      = sy-datum
      WHERE paket  = paket
      AND programm = programm
      AND tabname  = acttable.
    UPDATE ewupgtab
      SET anzumsread = lineread_YHITEC_docva
          anzumsupd  = lineupd_YHITEC_docva
          datum      = sy-datum
      WHERE paket  = paket
      AND programm = programm
      AND tabname  = acttable01.
    UPDATE ewupgtab
      SET anzumsread = lineread_YHITEC_docre
          anzumsupd  = lineupd_YHITEC_docre
          datum      = sy-datum
      WHERE paket  = paket
      AND programm = programm
      AND tabname  = acttable02.
    UPDATE ewupgtab
      SET anzumsread = lineread_YHITEC_docdt
          anzumsupd  = lineupd_YHITEC_docdt
          datum      = sy-datum
      WHERE paket  = paket
      AND programm = programm
      AND tabname  = acttable03.
    UPDATE ewupgtab
      SET anzumsread = lineread_YHITEC_docse
          anzumsupd  = lineupd_YHITEC_docse
          datum      = sy-datum
      WHERE paket  = paket
      AND programm = programm
      AND tabname  = acttable04.

* Fehlerprotokoll wegschreiben
    PERFORM write_error_protocol TABLES gt_error USING ''.

* Logischen Status des Programms wegschreiben.
    PERFORM write_status_log_in_ewuclstat USING
                                            paket
                                            acttable
                                            g_maxseverity.

* clear itabs and minor counters
    CLEAR: number, number_YHITEC_docva, number_YHITEC_docre,
           number_YHITEC_docdt, number_YHITEC_docse, commit_block.
    REFRESH: upd_rec, t_YHITEC_docva, t_YHITEC_docre, t_YHITEC_docdt,
             t_YHITEC_docse.

* commit
    IF time_esti EQ ''.
      COMMIT WORK.
    ENDIF.
  ENDIF.

ENDFORM.                               " COUNT_AND_DB_COMMIT
