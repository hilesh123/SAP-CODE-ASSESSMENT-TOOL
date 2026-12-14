*&---------------------------------------------------------------------*
*& Report  YZ_588Z_FORM_POOL
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&  Routinen, die aus dynamischen Ma nahmen (t588z) aufgerufen werden  *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  z_588z_form_pool   MESSAGE-ID z_xxb.

TABLES: pspar,
        rp50d.
TABLES: p0000,
        p0002,
        p0595.

*--- Initial Values zur Daten bergabe an Formroutine
DATA: BEGIN OF COMMON PART initial_values.
DATA initial_values LIKE pinit OCCURS 10 WITH HEADER LINE.
DATA: END OF COMMON PART.

*--- Ermittlung Variantenname f r Submit
*DATA: variante LIKE rp50d-field1.

*--- Parameter zum starten als Testreport -----
PARAMETERS: via_sel AS CHECKBOX DEFAULT ' '.

START-OF-SELECTION.
* Daten f r den Testfall
  pspar-pernr = '00771110'.
  pspar-begda = sy-datum.
  pspar-endda = sy-datum + 10.
*  PERFORM calculate_endda_probation.
*  PERFORM word_call.
  PERFORM submit_lico.

*--- Ende Testreport --------------------------



*---------------------------------------------------------------------*
*       FORM SUBMIT_LICO                                              *
*---------------------------------------------------------------------*
*       stellt die Daten aus Infotyp 0008 in einen Serienbrief        *
*       ruft Brief nach 0080 etc.
*
*       Steuerung des Aufrufs vom 'ZPLICO10' mittels Report-Variante,
*       die sich aus Ma nahme und Username zusammensetzen mu
*       -> Unabh ngigkeit bei den Pr sentationen
*---------------------------------------------------------------------*
FORM submit_lico.

  DATA: lt_repvar  TYPE rsvcat,
*        ls_repvar  TYPE cat_var,
        lf_variant TYPE syslset,
        lf_varfix  TYPE syslset,
        lf_varnam  TYPE syslset.

* Aufbau des Variantennamens
  IF NOT pspar-massn IS INITIAL.
    CONCATENATE pspar-massn sy-uname INTO lf_varnam.
  ENDIF.
  LOOP AT initial_values WHERE field_name EQ 'VARIANTE'.
    lf_varfix = initial_values-field_value.
    EXIT.
  ENDLOOP.

  CALL FUNCTION 'YZ_GET_VARIANTS_4_REPORT'
    EXPORTING
      program                   = 'YZ_RPLICO10'
    IMPORTING
      CAT                       = lt_repvar.

*  CALL FUNCTION 'RM_GET_VARIANTS_4_REPORT_USER'
*       EXPORTING
*            program = 'YZ_RPLICO10'
*       IMPORTING
*            cat     = lt_repvar.

  READ TABLE lt_repvar-cat TRANSPORTING NO FIELDS
                           WITH KEY variant = lf_varnam.
  IF sy-subrc IS INITIAL.
    lf_variant = lf_varnam.
  ELSE.
    READ TABLE lt_repvar-cat TRANSPORTING NO FIELDS
                             WITH KEY variant = lf_varfix.
    IF sy-subrc IS INITIAL.
      lf_variant = lf_varfix.
    ELSE.
      lf_variant = 'CUS&HRVERTRIEB'.
    ENDIF.
  ENDIF.

* Auruf eines einzigen Reports
  IF  via_sel EQ 'X'.
    SUBMIT yz_rplico10 VIA SELECTION-SCREEN
                       USING SELECTION-SET lf_variant
                       WITH  pnppernr-low EQ pspar-pernr
                       WITH  pnpbegda     EQ pspar-begda
                       AND RETURN.
  ELSE.
    if pspar-begda = '00000000'.
       pspar-begda = sy-datum.
    endif.
    SUBMIT yz_rplico10 USING SELECTION-SET lf_variant
                       WITH  pnppernr-low EQ pspar-pernr
                       WITH  pnpbegda     EQ pspar-begda
                       AND RETURN.
  ENDIF.

ENDFORM.                   "submit_lico

*---------------------------------------------------------------------*
*       FORM SETZEN_FLAG                                              *
*---------------------------------------------------------------------*
*       Vorgang wird nur einmalig abgearbeitet                        *
*--------------------------------------------------------------------*
FORM setzen_flag.
  rp50d-flag1 = 'X'.
ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  call_transaction
*&---------------------------------------------------------------------*
*       Aufruf der OAAD um das erstellte Dokument direkt ins Archiv
*       einzuchecken
*
*    ?? funktioniert noch nicht!!!
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM call_transaction.

  DATA: lf_bo  TYPE saeanwdid VALUE 'PREL',
        lf_dt  TYPE saeobjart VALUE 'ZHRCONTRA8',
        lt_tab TYPE TABLE OF bdcmsgcoll.

  SET PARAMETER ID 'OAO' FIELD lf_bo.
  SET PARAMETER ID 'DOK' FIELD lf_dt.
**  ok_code = 'NEW'.
*  GET PARAMETER ID 'OAO' FIELD lf_bo.
*  GET PARAMETER ID 'DOK' FIELD lf_dt.

*  GET PARAMETER ID 'OAO' FIELD sap_object.
*  GET PARAMETER ID 'DOK' FIELD saeobjart.

  CALL TRANSACTION 'OAOH'." AND SKIP FIRST SCREEN.

*  CALL FUNCTION 'ARCHIV_CREATE_DIALOG_META'
*    EXPORTING
**     ARCHIV_ID                      = ' '
*      ar_object                      =
**     DEL_DATE                       = ' '
**     NOTE                           = ' '
*      object_id                      =
*      sap_object                     = 'HR'
**     FILE                           = ' '
**     COMMIT_FLAG                    = ' '
**   IMPORTING
**     ARCHIV                         =
**     ARCHIV_DOC_ID                  =
**     DOCUMENTCLASS                  =
**   EXCEPTIONS
**     ERROR_ARCHIV                   = 1
**     ERROR_COMMUNICATIONTABLE       = 2
**     ERROR_CONNECTIONTABLE          = 3
**     ERROR_KERNEL                   = 4
**     ERROR_PARAMETER                = 5
**     ERROR_SCANQUEUE                = 6
**     OTHERS                         = 7
*            .
*  IF sy-subrc <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.

ENDFORM.                    " call_transaction


*---------------------------------------------------------------------*
*       FORM Delete_childinfo                                         *
*---------------------------------------------------------------------*
*       spezielle Ma nahme zum l schen aller Daten zu einem Kind
*       nur zum Aufbau der Prozesse eingebaut worden
*---------------------------------------------------------------------*
FORM delete_childinfo.

  DELETE FROM  pa0118
         WHERE  pernr  = p0595-pernr
         AND    objps  = p0595-objps.
  DELETE FROM  pa0021
         WHERE  pernr  = p0595-pernr
         AND    objps  = p0595-objps.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM add_child_to_ANZKD                                       *
*---------------------------------------------------------------------*
*       nach der Anzeige der Geburt (IT0080) soll sich automatisch
*       die Anzahl der Kinder im IT0002  ndern
*
*    ?? k nnte man vielleicht auch ausschlie lich in der t588z abbilden
*---------------------------------------------------------------------*
FORM add_child_to_anzkd.

  ADD 1 TO p0002-anzkd.

  UPDATE pa0002 SET anzkd = p0002-anzkd
                WHERE pernr = p0002-pernr.

* das ist nat rlich so nur eine tempor re L sung; war aber n tig, da
* nach der Pflege des 2 automatisch nochmals ein 21er angeboten wurde
  COMMIT WORK.

ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  calculate_endda_probation
*&---------------------------------------------------------------------*
*       Bei  nderungen der tats chlichen Arbeitszeit w hrend der
*       Probezeit verschiebt sich das Ende der Probezeit:
*       - bei Mehrarbeiten  um die Anzahl an Tagen
*       - bei Abwesenheiten um die Summe der Tage minus 10
*
* Alternative: f llen der Felder RP50D  -> tables p2001 nicht n tig
* DATA: lf_abs_endda TYPE d.
* get data from dynamical measure          --> nicht n tig
*  LOOP AT initial_values WHERE field_name EQ 'RP50D-DATE1'.
*    lf_abs_endda = initial_values-field_value.
*    EXIT.
*  ENDLOOP.
*  CHECK NOT lf_abs_endda IS INITIAL.
*
*  direkter update verus Aufruf des 19er
*      UPDATE pa0019 SET   begda = lt_p0019-termn
*                          endda = lt_p0019-termn
*                          termn = lt_p0019-termn
*                          mndat = lt_p0019-mndat
*                          rese1 = lt_p0019-rese1
*                          WHERE pernr = pspar-pernr
*                          AND   subty = '01  '.

*----------------------------------------------------------------------*
FORM calculate_endda_probation.
  TABLES: p2001, p0019.
* DATA: lf_abs_endda TYPE d.
  DATA: lf_dynmeas.
  DATA: BEGIN OF lt_p0019 OCCURS 10.
          INCLUDE STRUCTURE p0019.
  DATA: END OF lt_p0019,
        lf_days  TYPE i,
        lf_days1 TYPE i.

* check if an absence is inserted
  CHECK p2001-subty CS '02'.
  CHECK sy-fdpos = 0.

* check if called via dynamival measure
  LOOP AT initial_values WHERE field_name EQ 'RP50D-FLAG1'.
    lf_dynmeas = initial_values-field_value.
    EXIT.
  ENDLOOP.

* lesen der Terminverfolgung Subtyp '01'
  CALL FUNCTION 'HR_READ_INFOTYPE_AUTHC_DISABLE'.
  CALL FUNCTION 'HR_READ_INFOTYPE'
       EXPORTING
            pernr           = pspar-pernr
            infty           = '0019'
       TABLES
            infty_tab       = lt_p0019
       EXCEPTIONS
            infty_not_found = 1
            OTHERS          = 2.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ELSE.
    READ TABLE lt_p0019 WITH KEY subty = '01  '.
    CHECK sy-subrc = 0.
*   liegt die Abwesenheit in der Probezeit
    CHECK p2001-begda <= lt_p0019-termn.
    IF lt_p0019-rese1 <= 10.
      lf_days = p2001-endda - p2001-begda + 1 .
*     check if value gets bigger than 99 (rese1 is a char2 field)
      lf_days1 = lf_days + lt_p0019-rese1.
      IF lf_days1 < 100.
        ADD lf_days TO lt_p0019-rese1.
      ELSE.
        lt_p0019-rese1 = 99.
      ENDIF.
      IF lt_p0019-rese1 > 10.
        lf_days1 = lt_p0019-rese1 - 10.
*       change infotype 19 accordingly
        ADD lf_days1 TO lt_p0019-termn.
        ADD lf_days1 TO lt_p0019-mndat.
        PERFORM update_p0019 USING lf_dynmeas
                                   lt_p0019.
      ELSE.
        UPDATE pa0019 SET   rese1 = lt_p0019-rese1
                            WHERE pernr = pspar-pernr
                            AND   subty = '01  '.
        IF NOT lf_dynmeas IS INITIAL.
          MESSAGE i001.
*         Die Probezeit  ndert sich nicht
          rp50d-date1  = lt_p0019-termn.
          rp50d-date2  = lt_p0019-mndat.
          rp50d-field1 = lt_p0019-rese1.
        ENDIF.
      ENDIF.
    ELSE.
      lf_days = p2001-endda - p2001-begda + 1 .
*     check if value gets bigger than 99 (rese1 is a char2 field)
      lf_days1 = lf_days + lt_p0019-rese1.
      IF lf_days1 < 100.
        ADD lf_days TO lt_p0019-rese1.
      ELSE.
        lt_p0019-rese1 = 99.
      ENDIF.
*     change infotype 19 accordingly
      ADD lf_days TO lt_p0019-termn.
      ADD lf_days1 TO lt_p0019-mndat.
      PERFORM update_p0019 USING lf_dynmeas
                                 lt_p0019.
    ENDIF.
  ENDIF.

  CALL FUNCTION 'RH_UPDATE_BUFFER'.

ENDFORM.                    " calculate_endda_probation

*&---------------------------------------------------------------------*
*&      Form  update_p0019
*&---------------------------------------------------------------------*
*       Aufruf aus 'calculate_endda_probation'
*----------------------------------------------------------------------*
*      -->P_DYNMEAS  text
*      <->PT_p0019   text
*----------------------------------------------------------------------*
FORM update_p0019 USING    p_dynmeas
                           pt_p0019 TYPE p0019.

  IF p_dynmeas IS INITIAL.
    UPDATE pa0019 SET   begda = pt_p0019-termn
                        endda = pt_p0019-termn
                        termn = pt_p0019-termn
                        mndat = pt_p0019-mndat
                        rese1 = pt_p0019-rese1
                        WHERE pernr = pspar-pernr
                        AND   subty = '01  '.
  ELSE.
    rp50d-flag1  = 'X'.
    rp50d-date1  = pt_p0019-termn.
    rp50d-date2  = pt_p0019-mndat.
    rp50d-field1 = pt_p0019-rese1.
  ENDIF.

ENDFORM.                    " update_p0019

*---------------------------------------------------------------------*
*       FORM PROBATION                                                *
*---------------------------------------------------------------------*
*       Errechnet Ende der Probezeit                                  *
*
*    ?? wird die Routine hier  berhaupt benutzt (Standard??)
*---------------------------------------------------------------------*
FORM probation.
  TABLES: p0016, psyst.
  DATA q0016 TYPE q0016.
  DATA: prbend  TYPE d,
        pack1   TYPE p,
        probend TYPE d.          "Probezeitende

  pack1 = p0016-prbzt.

  IF p0016-prbeh IS INITIAL.
    CASE q0016-prbet.
      WHEN '010'.  "Tage
        prbend = psyst-begda + q0016-prbez.
      WHEN '011'.  "Wochen
        MULTIPLY pack1 BY 7.
        prbend = psyst-begda + pack1.
      WHEN '012'.  "Monate
        PERFORM day_plus_months(sapfp500)
                USING psyst-begda q0016-prbez prbend.
      WHEN '013'.  "Jahre
        PERFORM day_plus_years(sapfp500)
                USING psyst-begda q0016-prbez prbend.
    ENDCASE.
    MOVE prbend TO probend.
    MOVE prbend TO rp50d-date1.
  ELSE.
    CASE p0016-prbeh.
      WHEN '010'.  "Tage
        prbend = psyst-begda + p0016-prbzt.
      WHEN '011'.  "Wochen
        MULTIPLY pack1 BY 7.
        prbend = psyst-begda + pack1.
      WHEN '012'.  "Monate
        PERFORM day_plus_months(sapfp500)
                USING psyst-begda p0016-prbzt prbend.
      WHEN '013'.  "Jahre
        PERFORM day_plus_years(sapfp500)
                USING psyst-begda p0016-prbzt prbend.
    ENDCASE.
    MOVE prbend TO probend.
    MOVE prbend TO rp50d-date1.
  ENDIF.

ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  FORM WORD_CALL.
*&---------------------------------------------------------------------*
*       einfacher Aufruf eines Wordbriefes (kein Serienbrief)
*       --> Liste der Leihgaben (IT00400)
*----------------------------------------------------------------------*
FORM word_call.
  DATA: BEGIN OF download_tab OCCURS 0,
         langtext1(60), langtext2(60),  langtext3(60),  langtext4(60),
        END OF download_tab.
  DATA: BEGIN OF download_fieldnames OCCURS 20,
          field(60),
        END OF download_fieldnames.

  CHECK rp50d-flag1 IS INITIAL.

  download_fieldnames-field = 'dada'.
  APPEND download_fieldnames.

  CALL FUNCTION 'MS_WORD_OLE_FORMLETTER'
       EXPORTING
            word_document       = 'c:\users\Word\Checkliste.doc'
            file_name           = 'DADA'
            new_document        = ' '
            download_path       = 'C:\users\Word\'
       TABLES
            data_tab            = download_tab
            fieldnames          = download_fieldnames
       EXCEPTIONS
            invalid_fieldnames  = 1
            user_cancelled      = 2
            download_problem    = 3
            communication_error = 4
            OTHERS              = 5.
  IF sy-subrc <> 0.
    sy-subrc    = 0.
    rp50d-flag1 = 'X'.
  ENDIF.

ENDFORM.                    " FORM WORD_CALL.

*---------------------------------------------------------------------*
*       FORM SETZE_DATUM_VORTAG                                       *
*---------------------------------------------------------------------*
*       spezielle BDA-Berechnung                                      *
*--------------------------------------------------------------------*
FORM setze_datum_vortag.

  LOOP AT initial_values WHERE field_name EQ 'RP50D-DATE1'.
    rp50d-date1 = initial_values-field_value.
    SUBTRACT 1 FROM rp50d-date1.
    initial_values-field_value = rp50d-date1.
    MODIFY initial_values.
  ENDLOOP.
* rp50d-date1 = p0000-begda.
* subtract 1 from rp50d-date1.
ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  Plausi_diszi
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM plausi_diszi.
  TABLES: p0304.
  DATA: BEGIN OF lt_p0304 OCCURS 10.
          INCLUDE STRUCTURE p0304.
  DATA: END OF lt_p0304.

* lesen des Infotyps 0304
  CALL FUNCTION 'HR_READ_INFOTYPE_AUTHC_DISABLE'.
  CALL FUNCTION 'HR_READ_INFOTYPE'
       EXPORTING
            pernr           = pspar-pernr
            infty           = '0304'
            begda           = p0000-begda
            endda           = '99991231'
       TABLES
            infty_tab       = lt_p0304
       EXCEPTIONS
            infty_not_found = 1
            OTHERS          = 2.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ELSE.
*   Liegt ein Disziplinarverfahren im gegeben Zeitraum vor?
    IF NOT lt_p0304 IS INITIAL.
      MESSAGE i002.
*     Disziplinarma nahme liegt vor
*      DELETE pa0000 WHERE pernr = p0000-pernr
*                    AND   begda = p0000-begda.

      PERFORM exit(sapfp50m).
*     --> Abbruch der Ma nahme
    ENDIF.
  ENDIF.

ENDFORM.                    " Plausi_diszi

*&---------------------------------------------------------------------*
*&      Form  set_muschu
*&---------------------------------------------------------------------*
*       Feld f r dynamische Ma n. Mutterschutz setzen
* --> so nicht n tig, wenn man direkt initial_values-FIELD_VALUE abfragt
*----------------------------------------------------------------------*
FORM set_muschu.
  rp50d-field1 = 'MUSCHU'.
ENDFORM.                    " set_muschu
