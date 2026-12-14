REPORT ZGCAC240 MESSAGE-ID GC NO STANDARD PAGE HEADING LINE-SIZE 80.

************************************************************************
*   Kopieren der Daten des SWW-Konzerns in neue Gesellschaften und     *
*   Teilkonzern gem   Pr fix                                           *
*   --> Aufruf durch CATT-Ablauf ZTG10089                              *
*                                                                      *
*   Betroffene Objekte:                                                *
*   - Alle Tabellen, die Gesellschaft und Teilkonzern enthalten        *
*   - Datenbanktabelle FILCT mit Level Space, 0 und 1                  *
*     --> Anpassungsbuchungen auch, da f r Umrechnung Beteiligung      *
*         und Kapital die entsprechenden Werte in T851 und T871        *
*     --> Aber keine Einzelposten, da in den  bungen selbst Buchungen  *
*         durchgef hrt werden,  ber die dann reportet werden kann      *
*                                                                      *
*   Besonderheiten:                                                    *
*   - Set-Pr fix in T850 auch umsetzen, um entsprechende Sets der      *
*     Partnergesellschaften zu haben                                   *
*     --> Korrektur QBE210597                                          *
*   - T853-Eintrag f r alle erzeugen                                   *
*     --> Bei Ges. 7 und 8 das CHP-Kennzeichen setzen                  *
*   - Beispieldaten zur Stufenkonsolidierung werden nicht kopiert,     *
*     diese sind nur f r Teilkonzern SWW g ltig                        *
*   - Version 101 wird auch ber cksichtigt, um die Daten f r die       *
*     Versions bung zur Verf gung zu stellen (nur Tabellen, keine DB)  *
*     --> Korrektur QBE081096                                          *
************************************************************************

*----------------------------------------------------------------------*
*   Datendeklarationen
*----------------------------------------------------------------------*
INCLUDE FF10ID00.
INCLUDE FF10ID01.

TABLES: T850,
        T850I,
        T850K,
        T850S,
        T851,
        T852,
        T852G,
        T852U,
        T852V,
        T853,
        T864,
        T868B,
        T868L,
        T870,
        T871,
        T872,
        T872I,
        T873,
        T875D,
        T880B,
        T882C.

* Interne DB-Tabelle
DATA: BEGIN OF KONDB OCCURS 0.
       INCLUDE STRUCTURE FILCT.
DATA: END OF KONDB.

* Globale Parameter
DATA: GD_RLDNR LIKE FILCT-RLDNR VALUE '12',
      GD_RVERS LIKE FILCT-RVERS VALUE '100',
      GD_RYEAR LIKE FILCT-RYEAR VALUE '1995',
      GD_RRCTY LIKE FILCT-RRCTY VALUE '0',
      GD_RSUBD LIKE FILCT-RSUBD VALUE 'SWW',
      DUMMY_COMPANY LIKE FILCT-RCOMP VALUE '999999'.

DATA: NEW_RCOMP LIKE FILCT-RCOMP.

* Selektionstabellen
RANGES: SEL_RCOMP FOR FILCT-RCOMP,
        SEL_RLEVL FOR FILCT-RLEVL.

* Pr fix f r neue Gesellschaften und Teilkonzern
SELECTION-SCREEN SKIP 2.
PARAMETERS: P_PRAEF(1) OBLIGATORY,
            P_UPD LIKE KONSPARAM-UPDTE.


*----------------------------------------------------------------------*
*   Haupt-Verarbeitung
*----------------------------------------------------------------------*
* Nicht im ID3 startbar
CHECK: SY-SYSID NE 'ID3'.

IF P_UPD NE SPACE.

* F llen der Gesellschaftstabelle
  PERFORM GET_COMP_RANGE.

* F llen der Level-Tabelle
* --> Nur Level 0 und Space
  CLEAR SEL_RLEVL.
  REFRESH SEL_RLEVL.
  MOVE: 'I'  TO SEL_RLEVL-SIGN,
        'EQ' TO SEL_RLEVL-OPTION,
        ' '  TO SEL_RLEVL-LOW.
  APPEND SEL_RLEVL.
  MOVE: 'I'  TO SEL_RLEVL-SIGN,
        'EQ' TO SEL_RLEVL-OPTION,
        '0'  TO SEL_RLEVL-LOW.
  APPEND SEL_RLEVL.

* Behandlung der Customizing-Tabellen
  PERFORM TRANSFORM_TABLES.

* Behandlung der Summens tze pro Gesellschaft
  LOOP AT SEL_RCOMP.
    PERFORM TRANSFORM_DATABASE USING SEL_RCOMP-LOW.
  ENDLOOP.

* Ergebnisprotokoll
  ULINE.
  IF SY-SUBRC EQ 0.
    FORMAT COLOR COL_KEY INTENSIFIED ON.
    WRITE: / TEXT-002.
  ELSE.
    FORMAT COLOR COL_NEGATIVE INTENSIFIED ON.
    WRITE: / TEXT-003.
  ENDIF.
  ULINE.

ELSE.

  ULINE.
  FORMAT COLOR COL_KEY INTENSIFIED ON.
  WRITE: / TEXT-004.
  ULINE.

ENDIF.

*eject
*----------------------------------------------------------------------*
*   Routinen
*----------------------------------------------------------------------*

*---------------------------------------------------------------------*
*       FORM GET_COMP_RANGE                                           *
*---------------------------------------------------------------------*
*       Bereitstellen der Selektionstabelle f r Gesellschaft          *
*---------------------------------------------------------------------*
FORM GET_COMP_RANGE.

  CLEAR SEL_RCOMP.
  REFRESH SEL_RCOMP.
  MOVE: 'I'      TO SEL_RCOMP-SIGN,
        'EQ'     TO SEL_RCOMP-OPTION,
        'S00001' TO SEL_RCOMP-LOW.
  APPEND SEL_RCOMP.
  MOVE: 'I'      TO SEL_RCOMP-SIGN,
        'EQ'     TO SEL_RCOMP-OPTION,
        'S00002' TO SEL_RCOMP-LOW.
  APPEND SEL_RCOMP.
  MOVE: 'I'      TO SEL_RCOMP-SIGN,
        'EQ'     TO SEL_RCOMP-OPTION,
        'S00003' TO SEL_RCOMP-LOW.
  APPEND SEL_RCOMP.
  MOVE: 'I'      TO SEL_RCOMP-SIGN,
        'EQ'     TO SEL_RCOMP-OPTION,
        'S00004' TO SEL_RCOMP-LOW.
  APPEND SEL_RCOMP.
  MOVE: 'I'      TO SEL_RCOMP-SIGN,
        'EQ'     TO SEL_RCOMP-OPTION,
        'S00005' TO SEL_RCOMP-LOW.
  APPEND SEL_RCOMP.
  MOVE: 'I'      TO SEL_RCOMP-SIGN,
        'EQ'     TO SEL_RCOMP-OPTION,
        'S00006' TO SEL_RCOMP-LOW.
  APPEND SEL_RCOMP.
  MOVE: 'I'      TO SEL_RCOMP-SIGN,
        'EQ'     TO SEL_RCOMP-OPTION,
        'S00007' TO SEL_RCOMP-LOW.
  APPEND SEL_RCOMP.
  MOVE: 'I'      TO SEL_RCOMP-SIGN,
        'EQ'     TO SEL_RCOMP-OPTION,
        'S00008' TO SEL_RCOMP-LOW.
  APPEND SEL_RCOMP.
  MOVE: 'I'      TO SEL_RCOMP-SIGN,
        'EQ'     TO SEL_RCOMP-OPTION,
        'S00009' TO SEL_RCOMP-LOW.
  APPEND SEL_RCOMP.

ENDFORM.

*eject
*---------------------------------------------------------------------*
*       FORM TRANSFORM_TABLES                                         *
*---------------------------------------------------------------------*
*       Lesen und umsetzen der T8*-Tabellen                           *
*---------------------------------------------------------------------*
FORM TRANSFORM_TABLES.

* Gesellschaftsdaten
  SELECT * FROM T850 WHERE RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO T850-RCOMP(1).
    IF NOT T850-PASET IS INITIAL.                          "QBE210597
      MOVE P_PRAEF TO T850-PASET+1(1).                     "QBE210597
    ENDIF.                                                 "QBE210597
    UPDATE T850.
    IF SY-SUBRC NE 0.
      INSERT T850.
    ENDIF.
  ENDSELECT.

* Gesellschaftsdaten Import
* --> Alle Versionen ber cksichtigen
  SELECT * FROM T850I WHERE RCOMP IN SEL_RCOMP.
*                     AND   RVERS EQ GD_RVERS.             "QBE081096
    MOVE P_PRAEF TO T850I-RCOMP(1).
    UPDATE T850I.
    IF SY-SUBRC NE 0.
      INSERT T850I.
    ENDIF.
  ENDSELECT.

* Gesellschaftsdaten Korrespondenz
  SELECT * FROM T850K WHERE RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO T850K-RCOMP(1).
    UPDATE T850K.
    IF SY-SUBRC NE 0.
      INSERT T850K.
    ENDIF.
  ENDSELECT.

* Steuers tze
  SELECT * FROM T850S WHERE RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO T850S-RCOMP(1).
    UPDATE T850S.
    IF SY-SUBRC NE 0.
      INSERT T850S.
    ENDIF.
  ENDSELECT.

* Beteiligungen
  SELECT * FROM T851 WHERE RLDNR EQ GD_RLDNR
                     AND   RVERS EQ GD_RVERS
                     AND   RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO: T851-RCOMP(1),
                     T851-RASSC(1).
    UPDATE T851.
    IF SY-SUBRC NE 0.
      INSERT T851.
    ENDIF.
  ENDSELECT.

* Teilkonzerne
  SELECT * FROM T852 WHERE RSUBD EQ GD_RSUBD.
    MOVE P_PRAEF TO T852-RSUBD(1).
    UPDATE T852.
    IF SY-SUBRC NE 0.
      INSERT T852.
    ENDIF.
  ENDSELECT.

* Teilkonzern-Gesellschaften
  SELECT * FROM T852G WHERE RVERS EQ GD_RVERS
                      AND   RSUBD EQ GD_RSUBD.
    MOVE P_PRAEF TO: T852G-RSUBD(1),
                     T852G-RCOMP(1).
    UPDATE T852G.
    IF SY-SUBRC NE 0.
      INSERT T852G.
    ENDIF.
  ENDSELECT.

* Teilkonzerndaten unterj hrig
  SELECT * FROM T852U WHERE RSUBD EQ GD_RSUBD.
    MOVE P_PRAEF TO: T852U-RSUBD(1),
                     T852U-RCOMP(1).
    UPDATE T852U.
    IF SY-SUBRC NE 0.
      INSERT T852U.
    ENDIF.
  ENDSELECT.

* Teilkonzern-Versionen
* --> Nur Version 100, da 101 selbst erzeugt wird
  SELECT * FROM T852V WHERE RSUBD EQ GD_RSUBD
                      AND   RVERS EQ GD_RVERS.             "QBE081096
    MOVE P_PRAEF TO T852V-RSUBD(1).
    UPDATE T852V.
    IF SY-SUBRC NE 0.
      INSERT T852V.
    ENDIF.
  ENDSELECT.

* Statustabelle
* --> Alle Versionen ber cksichtigen
  SELECT * FROM T853 WHERE RLDNR EQ GD_RLDNR
*                    AND   RVERS EQ GD_RVERS               "QBE081096
                     AND   RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO T853-RCOMP(1).
*   Status auf Erfassung er ffnet setzen
    CLEAR: T853-INERR, T853-INBIN, T853-INBDT, T853-INBUS, T853-PORDT,
           T853-PORUS, T853-PODAT, T853-POBIN, T853-POBDT, T853-POBUS,
           T853-CCRIN, T853-CCRDT, T853-CCRUS, T853-CCDAT, T853-CCBIN,
           T853-CCBDT, T853-CCBUS, T853-CCTIM, T853-CCERR,
           T853-RSBIN, T853-RSDAT, T853-RSTIM, T853-POTIM, T853-KZCHP,
           T853-CHDAT, T853-CHTIM, T853-CHUSE, T853-IMSTS, T853-IMDAT,
           T853-IMTIM, T853-IMUSR, T853-IMDBCNT.
*   CHP-Kennzeichen bei Ges. 7 und 8 setzen
    IF T853-RCOMP+5(1) EQ '7' OR
       T853-RCOMP+5(1) EQ '8'.
      T853-KZCHP = 'X'.
      T853-CHDAT = SY-DATUM.
      T853-CHTIM = SY-UZEIT.
      T853-CHUSE = SY-UNAME.
    ENDIF.
    UPDATE T853.
    IF SY-SUBRC NE 0.
      INSERT T853.
    ENDIF.
  ENDSELECT.

* ZGE Bestandsf hrende
  SELECT * FROM T868B WHERE RVERS EQ GD_RVERS
                      AND   RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO: T868B-RCOMP(1),
                     T868B-RASSC(1).
    UPDATE T868B.
    IF SY-SUBRC NE 0.
      INSERT T868B.
    ENDIF.
  ENDSELECT.

* ZGE Lieferanten
  SELECT * FROM T868L WHERE RVERS EQ GD_RVERS
                      AND   RASSC IN SEL_RCOMP.
    MOVE P_PRAEF TO: T868L-RASSC(1),
                     T868L-RCOMP(1).
    UPDATE T868L.
    IF SY-SUBRC NE 0.
      INSERT T868L.
    ENDIF.
  ENDSELECT.

* Methodenzuordnung
  SELECT * FROM T870 WHERE RSUBD EQ GD_RSUBD.
    MOVE P_PRAEF TO: T870-RSUBD(1),
                     T870-RCOMP(1).
    UPDATE T870.
    IF SY-SUBRC NE 0.
      INSERT T870.
    ENDIF.
  ENDSELECT.

* Kapital
  SELECT * FROM T871 WHERE RLDNR EQ GD_RLDNR
                     AND   RVERS EQ GD_RVERS
                     AND   RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO T871-RCOMP(1).
    UPDATE T871.
    IF SY-SUBRC NE 0.
      INSERT T871.
    ENDIF.
  ENDSELECT.

* Ergebnisentwicklung
  SELECT * FROM T872 WHERE LEDNR EQ GD_RLDNR
                     AND   RVERS EQ GD_RVERS
                     AND   RASSC IN SEL_RCOMP.
    MOVE P_PRAEF TO: T872-RASSC(1),
                     T872-RCOMP(1).
    UPDATE T872.
    IF SY-SUBRC NE 0.
      INSERT T872.
    ENDIF.
  ENDSELECT.

* Stille Reserven
  SELECT * FROM T873 WHERE LEDNR EQ GD_RLDNR
                     AND   RVERS EQ GD_RVERS
                     AND   RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO: T873-RCOMP(1),
                     T873-RSUBD(1).
    UPDATE T873.
    IF SY-SUBRC NE 0.
      INSERT T873.
    ENDIF.
  ENDSELECT.

* Anlagentransfer
  SELECT * FROM T875D WHERE RVERS EQ GD_RVERS
                      AND   RLDNR EQ GD_RLDNR
                      AND   RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO: T875D-RCOMP(1),
                     T875D-RASSC(1).
    UPDATE T875D.
    IF SY-SUBRC NE 0.
      INSERT T875D.
    ENDIF.
  ENDSELECT.

* Gesellschaftstabelle
  SELECT * FROM T880 WHERE RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO T880-RCOMP(1).
    UPDATE T880.
    IF SY-SUBRC NE 0.
      INSERT T880.
    ENDIF.
  ENDSELECT.

* Umrechnungsmethoden-Zuordnung
  SELECT * FROM T880B WHERE RVERS EQ GD_RVERS
                      AND   RCOMP IN SEL_RCOMP.
    MOVE P_PRAEF TO T880B-RCOMP(1).
    UPDATE T880B.
    IF SY-SUBRC NE 0.
      INSERT T880B.
    ENDIF.
  ENDSELECT.

* Gesellschaft/Ledger-Zuordnung
  SELECT * FROM T882C WHERE RCOMP IN SEL_RCOMP
                      AND   RLDNR EQ GD_RLDNR.
    MOVE P_PRAEF TO T882C-RCOMP(1).
    UPDATE T882C.
    IF SY-SUBRC NE 0.
      INSERT T882C.
    ENDIF.
  ENDSELECT.

ENDFORM.


*eject
*---------------------------------------------------------------------*
*       FORM TRANSFORM_DATABASE                                       *
*---------------------------------------------------------------------*
*       Lesen und umsetzen der Summentabelle FILCT                    *
*---------------------------------------------------------------------*
*  -->  TD_RCOMP    Zu bearbeitende Gesellschaft                      *
*---------------------------------------------------------------------*
FORM TRANSFORM_DATABASE USING TD_RCOMP.


  CLEAR NEW_RCOMP.
  MOVE: TD_RCOMP TO NEW_RCOMP,
        P_PRAEF  TO NEW_RCOMP(1).

* Datenbank-Selektion pro Gesellschaft
  SELECT * FROM FILCT INTO  TABLE KONDB
                      WHERE RLDNR = GD_RLDNR
                      AND   RRCTY = GD_RRCTY
                      AND   RVERS = GD_RVERS
                      AND   RYEAR = GD_RYEAR
                      AND   RCOMP = TD_RCOMP
                      AND   RLEVL LE '1'.

* Umsetzung auf neue Gesellschaftsnummer
  CLEAR I_FILCT.
  REFRESH I_FILCT.

* Bereitstellen der Verbuchungstabelle
  LOOP AT KONDB.

    MOVE-CORRESPONDING KONDB TO I_FILCT.
*   Umsetzen Gesellschafts- und Partnernamen
    MOVE NEW_RCOMP TO I_FILCT-RCOMP.
    IF I_FILCT-RASSC NE SPACE AND
       I_FILCT-RASSC NE DUMMY_COMPANY.
*     Umsetzen Partner, wenn vorhanden
      MOVE P_PRAEF TO I_FILCT-RASSC(1).
    ENDIF.

    APPEND I_FILCT.

  ENDLOOP.

  CLEAR KONDB.
  REFRESH KONDB.

* Datenbank-Sperre
  PERFORM ENQUEUE_FILCT USING GD_RLDNR
                              GD_RVERS
                              NEW_RCOMP
                              GD_RYEAR.

* Verbuchung Gesellschaftsdaten (alle Perioden)
* --> Entsperren erfolgt in FF10IE02
  PERFORM FILCT_ARRAY_UPDATE USING GD_RLDNR
                                   GD_RVERS
                                   GD_RYEAR
                                   NEW_RCOMP.
  COMMIT WORK.

ENDFORM.

*----------------------------------------------------------------------*
*                       Seitenkopf-Verarbeitung                        *
*----------------------------------------------------------------------*
TOP-OF-PAGE.

* Systeminformationen
  FORMAT COLOR COL_HEADING INTENSIFIED OFF.
  ULINE.
  WRITE: SY-VLINE,
       2 SY-DATUM DD/MM/YY,
      11 SY-UZEIT,
      20 TEXT-001,
      80 SY-VLINE.
  ULINE.


*-Verbuchung --------------------------------------------------------*
INCLUDE FF10IE00.               "FORM ENQUEUE_FILCT
INCLUDE FF10IE02.               "FORM FILCT_ARRAY_UPDATE u. DEQUEUE
