REPORT  ych_d08e_4_ialiste_eingabe MESSAGE-ID ychmsg
                                   NO STANDARD PAGE HEADING.
*       Interaktive Liste, Eingabe von Daten
*HINWEIS=========================================================
* Das Programm verwaltet die DB-Tabelle YCHDBTAB_TEILN.
* Diese enth lt folgende Felder.
*
*    Feld     Key Ini Datenelement        DTyp  Lng
*    -------- --- --- ------------------- ----- ---
*    MANDT     X   X  S_MANDT             CLNT    3
*    NACHNAME  X   X  YCHDE_NACHNAME      CHAR   20
*    VORNAME   X   X  YCHDE_VORNAME       CHAR   20
*    FIRMA     X   X  YCHDE_FIRMA         CHAR   20
*    LOESCH        X  YCHDE_LOESCH        CHAR    1
*
* Zu der DB-Tabelle YCHDBTAB_TEILN ist ein Sperrobjekt mit dem
* Namen YCHSPERR_TEILN angelegt worden. Mithilfe dieses Sperr-
* objekts sind die beiden Funktionsbausteine f r das Sperren und
* Entsperren generiert worden:
*    Sperren:   ENQUEUE_EYCHSPERR_TEILN
*    Freigeben: DEQUEUE_EYCHSPERR_TEILN
*
*
* Das Programm verwendet zwei Titel:
*
*    Titel= "TITEL0", Text= "Teilnehmer anzeigen"
*    Titel= "TITEL1", Text= "Teilnehmer pflegen"
*
* Das Programm verwendet zwei Status, in denen neben den
* Standardfunktionen f r die Listausgabe folgende zus tzliche
* Funktionen aufrufbar sind:
*
*   Status "STATUS0"
*      Code= "AEND",  Text= "Teilnehmer Pflegen"
*
*   Status "STATUS1"
*      Code= "RUECK", Text= "Zur ck"     (ersetzt "BACK")
*      Code= "SICH",  Text= "Sichern"

*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA    lestab    TYPE TABLE OF ychdbtab_teiln.
DATA    lesber    LIKE LINE OF lestab.

DATA    aentab    TYPE TABLE OF ychdbtab_teiln.
DATA    aenber    LIKE LINE OF aentab.

*Arbeitsfelder
DATA    loesch(1) TYPE c.
DATA    hilf(1)   TYPE c VALUE '.'.
DATA    satznr    TYPE i.

*EREIGNISBL CKE==================================================
START-OF-SELECTION.
  PERFORM lesen_von_dbtabelle.

  IF lestab IS INITIAL.
    PERFORM ausgeben_keine_daten.
  ELSE.
    PERFORM ausgeben_zur_anzeige.
  ENDIF.

*----------------------------------------------------------------
AT USER-COMMAND.
  CHECK sy-lsind = 1.
  CASE sy-ucomm.
    WHEN 'AEND'.
      PERFORM lesen_von_dbtabelle.
      PERFORM sperren_dbtabelle.
      PERFORM vorbereiten_bearbeitung.
      PERFORM ausgeben_zur_eingabe.

    WHEN 'RUECK'.
      PERFORM freigeben_dbtabelle.
      PERFORM lesen_von_dbtabelle.
      PERFORM ausgeben_zur_anzeige.

    WHEN 'SICH'.
      PERFORM uebernehmen_aus_listbuffer.
      PERFORM speichern_in_dbtabelle.
      PERFORM freigeben_dbtabelle.
      PERFORM lesen_von_dbtabelle.
      PERFORM ausgeben_zur_anzeige.
  ENDCASE.
  sy-lsind = 0.

*FORM-ROUTINEN===================================================
FORM lesen_von_dbtabelle.
  FREE lestab.
  SELECT * FROM ychdbtab_teiln INTO TABLE lestab.
ENDFORM.

*----------------------------------------------------------------
FORM ausgeben_keine_daten.
  SET TITLEBAR 'TITEL0'.
  SET PF-STATUS 'STATUS0'.
  WRITE:/ 'Keine Daten'.
ENDFORM.

*----------------------------------------------------------------
FORM ausgeben_zur_anzeige.
  SET TITLEBAR 'TITEL0'.
  SET PF-STATUS 'STATUS0'.
  WRITE:/ 'Nachname............',
          'Vorname.............',
          'Firma...............'.
  ULINE.
  LOOP AT lestab INTO lesber.
    WRITE:/ lesber-nachname,
            lesber-vorname,
            lesber-firma.
    HIDE:   lesber.
  ENDLOOP.
ENDFORM.

*----------------------------------------------------------------
FORM vorbereiten_bearbeitung.
  FREE aentab.
  MOVE lestab TO aentab.
  CLEAR aenber.
  DO 5 TIMES.
    APPEND aenber TO aentab.
  ENDDO.
ENDFORM.

*----------------------------------------------------------------
FORM ausgeben_zur_eingabe.
  SET TITLEBAR 'TITEL1'.
  SET PF-STATUS 'STATUS1'.
  WRITE:/ 'Nachname............',
          'Vorname.............',
          'Firma...............',
          'L schen'.
  ULINE.
  LOOP AT aentab INTO aenber.
    WRITE:/ aenber-nachname INPUT,
            aenber-vorname  INPUT,
            aenber-firma    INPUT,
            aenber-loesch   AS CHECKBOX,
            hilf.
    HIDE:   aenber.
  ENDLOOP.
ENDFORM.

*----------------------------------------------------------------
FORM uebernehmen_aus_listbuffer.
  FREE aentab.
  DO.
    CLEAR aenber.
    READ LINE sy-index FIELD VALUE aenber-nachname
                                   aenber-vorname
                                   aenber-firma
                                   aenber-loesch.
    IF sy-subrc NE 0. EXIT. ENDIF.
    IF NOT aenber IS INITIAL AND NOT aenber-loesch = 'X'..
      APPEND aenber TO aentab.
    ENDIF.
  ENDDO.
  SORT aentab.
ENDFORM.

*----------------------------------------------------------------
FORM speichern_in_dbtabelle.
  DELETE ychdbtab_teiln FROM TABLE lestab.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim L schen'.
  ENDIF.
  MODIFY ychdbtab_teiln FROM TABLE aentab.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim Speichern'.
  ELSE.
    MESSAGE s000 WITH 'Daten gespeichert'.
  ENDIF.
ENDFORM.

*----------------------------------------------------------------
FORM sperren_dbtabelle.
  CALL FUNCTION 'ENQUEUE_EYCHSPERR_TEILN'
       EXPORTING
            mode_ychdbtab_teiln = 'E'
            mandt               = sy-mandt
            _scope              = '2'
            _wait               = ' '
            _collect            = ' '
       EXCEPTIONS
            foreign_lock        = 1
            system_failure      = 2
            OTHERS              = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDFORM.

*----------------------------------------------------------------
FORM freigeben_dbtabelle.
  CALL FUNCTION 'DEQUEUE_EYCHSPERR_TEILN'
       EXPORTING
            mode_ychdbtab_teiln = 'E'
            mandt               = sy-mandt
            _scope              = '3'
            _synchron           = ' '
            _collect            = ' '.
ENDFORM.
