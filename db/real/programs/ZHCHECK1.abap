*3.0
* VWMKS11K121046  berarbeitung wg. Transparenz (Pr fung Pointer)
*50D
* YNKK74813 121092 PCHTIMED
*50B
* YCLK60039 211191 INFOTYPES-Anweisung verbessert
REPORT RHCHECK1.

TABLES : OBJEC, GDSTR, T77EO, T778S.
TABLES : T777D, T77AD, T77AR, HRITABNR, HRIADATANR, HRV1001.

*NFOTYPES : 1001 MODE 'N'.                                   "YCLK60039
INFOTYPES : 1001 MODE N.                                    "YCLK60039

INCLUDE FPH5ATOP.

DATA BEGIN OF BDCDATA OCCURS 100.
        INCLUDE STRUCTURE BDCDATA.
DATA END OF BDCDATA.

DATA BEGIN OF MESSTAB OCCURS 10.
        INCLUDE STRUCTURE BDCMSGCOLL.
DATA END OF MESSTAB.

DATA : BEGIN OF SAVE_OBJEC.
        INCLUDE STRUCTURE OBJEC.
DATA : END   OF SAVE_OBJEC.

DATA : BEGIN OF INFTY_TAB OCCURS 5.
        INCLUDE STRUCTURE WPLOG.
DATA : END   OF INFTY_TAB.
DATA : INFTY_TAB_COUNT TYPE P.

DATA : BEGIN OF ISTAT_INTERVAL OCCURS 5,
         ISTAT LIKE PLOG-ISTAT,
         BEGDA LIKE PLOG-BEGDA,
         ENDDA LIKE PLOG-ENDDA,
       END OF ISTAT_INTERVAL.

DATA : BEGIN OF RELA_ISTAT_INTERVAL OCCURS 5,
         ISTAT LIKE PLOG-ISTAT,
         BEGDA LIKE PLOG-BEGDA,
         ENDDA LIKE PLOG-ENDDA,
       END OF RELA_ISTAT_INTERVAL.

* Interne T77AR erweitert um DB-Tabelle (aus T77AD)
DATA: BEGIN OF I77AR OCCURS 1.
        INCLUDE STRUCTURE T77AR.
DATA:   DBTAB LIKE T77AD-DBTAB.
DATA: END OF I77AR.

* Schl ssel f r Zugriff auf T77AR
DATA: BEGIN OF I77AR_KEY,
        MANDT LIKE T77AR-MANDT,
        RELAT LIKE T77AR-RELAT,
      END OF I77AR_KEY.

DATA: BEGIN OF I777D OCCURS 1.
        INCLUDE STRUCTURE T777D.
DATA: END OF I777D.

DATA : VARYANZ(3) TYPE P.
DATA : VARYFIELD(5).
DATA : VARYISTAT LIKE PLOG-ISTAT.
DATA : OBJECT_COUNT     TYPE P.
DATA : A_ISTAT_DATE_COUNT TYPE P.
DATA : A_ISTAT_COUNT      TYPE P.
DATA : A_DATE_COUNT       TYPE P.
DATA : RELA_COUNT       TYPE P.
DATA : B_ISTAT_DATE_COUNT TYPE P.
DATA : B_ISTAT_COUNT      TYPE P.
DATA : B_DATE_COUNT       TYPE P.

DATA : RSIGN LIKE P1001-RSIGN.

DATA : TABNR_ADATANR_FULL_CHECK.

DATA : TABNR_HRTNNNN_COUNT TYPE P.
DATA : TABNR_HRITABNR_COUNT TYPE P.
DATA : A_ADATANR_HRPADNN_COUNT TYPE P.
DATA : A_ADATANR_HRIADATANR_COUNT TYPE P.
DATA : B_ADATANR_HRPADNN_COUNT TYPE P.
DATA : B_ADATANR_HRIADATANR_COUNT TYPE P.


INITIALIZATION.
* PCHOBEG  = LOW_DATE.                                     "YNKK74813
* PCHOEND  = HIGH_DATE.                                    "YNKK74813
* PCHBEGDA = LOW_DATE.                                     "YNKK74813
* PCHENDDA = HIGH_DATE.                                    "YNKK74813
START-OF-SELECTION.

* Nur bei Auswertung  ber alle Planvarianten
* volle Konsistenzpr fung Tabelleninfotypen/Zusatzdaten
  IF PC-PLVAR IS INITIAL.
    TABNR_ADATANR_FULL_CHECK = 'X'.
  ENDIF.

  SELECT * FROM T777D INTO TABLE I777D ORDER BY PRIMARY KEY.
  PERFORM FILL_I77AR.

GET OBJEC.
  SAVE_OBJEC = OBJEC.
  REFRESH ISTAT_INTERVAL.
  SELECT * FROM T778S.
    CLEAR ISTAT_INTERVAL.
    ISTAT_INTERVAL-ISTAT = T778S-ISTAT.
    PERFORM GET_OBJECT_TIME USING T778S-ISTAT
                                  ISTAT_INTERVAL-BEGDA
                                  ISTAT_INTERVAL-ENDDA
                                  SUBRC.
    IF SUBRC EQ 0 AND
       ISTAT_INTERVAL-BEGDA LE ISTAT_INTERVAL-ENDDA.
      APPEND ISTAT_INTERVAL.
    ENDIF.
  ENDSELECT.
  OBJECT_COUNT = OBJECT_COUNT + 1.
  PERFORM READ_INFTY(SAPDBPCH)
                     TABLES INFTY_TAB
                     USING  SAVE_OBJEC-PLVAR SAVE_OBJEC-OTYPE
                            SAVE_OBJEC-OBJID SPACE SPACE.
  DESCRIBE TABLE INFTY_TAB LINES INFTY_TAB_COUNT.
  LOOP AT INFTY_TAB.
    ISTAT_INTERVAL = SPACE.
    ISTAT_INTERVAL-ISTAT = INFTY_TAB-ISTAT.
    READ TABLE ISTAT_INTERVAL.
    IF INFTY_TAB-ISTAT LT SAVE_OBJEC-ISTAT AND
       ( INFTY_TAB-BEGDA LT ISTAT_INTERVAL-BEGDA OR
         INFTY_TAB-ENDDA GT ISTAT_INTERVAL-ENDDA ).
      PERFORM ERROR_DATE_ISTAT USING 'A'.
    ENDIF.
    IF INFTY_TAB-ISTAT LT SAVE_OBJEC-ISTAT.
      PERFORM ERROR_ISTAT USING 'A'.
    ENDIF.
    IF INFTY_TAB-BEGDA LT ISTAT_INTERVAL-BEGDA OR
       INFTY_TAB-ENDDA GT ISTAT_INTERVAL-ENDDA.
      PERFORM ERROR_DATE USING 'A'.
    ENDIF.
    IF INFTY_TAB-INFTY EQ RELA_INFTY.
      SELECT * FROM T77EO WHERE OTYPE EQ INFTY_TAB-VARYF(2).
        EXIT.
      ENDSELECT.
      IF SY-SUBRC GT 0.
*        berpr fung Zusatzdaten-Pointer
        DATA P1001_wa TYPE P1001.
        MOVE-CORRESPONDING infty_tab TO P1001_wa.
        PERFORM CHECK_ADATANR USING P1001_wa.
        PERFORM READ_INFTY(SAPDBPCH)
           TABLES P1001
           USING INFTY_TAB-PLVAR INFTY_TAB-VARYF(2)
                 INFTY_TAB-VARYF+2(8)
                 RELA_INFTY INFTY_TAB-ISTAT.
        RSIGN = INFTY_TAB-SUBTY.
        IF RSIGN EQ 'A'.
          RSIGN = 'B'.
        ELSE.
          RSIGN = 'A'.
        ENDIF.
        LOOP AT P1001 WHERE PLVAR EQ INFTY_TAB-PLVAR
                      AND   OTYPE EQ INFTY_TAB-VARYF(2)
                      AND   OBJID EQ INFTY_TAB-VARYF+2(8)
                      AND   INFTY EQ INFTY_TAB-INFTY
                      AND   RSIGN EQ RSIGN
                      AND   RELAT EQ INFTY_TAB-SUBTY+1(3)
                      AND   ISTAT EQ INFTY_TAB-ISTAT
                      AND   PRIOX EQ INFTY_TAB-PRIOX
                      AND   BEGDA EQ INFTY_TAB-BEGDA
                      AND   ENDDA EQ INFTY_TAB-ENDDA
                      AND   SEQNR EQ INFTY_TAB-SEQNR
                      AND   SCLAS EQ INFTY_TAB-OTYPE
                      AND   SOBID EQ INFTY_TAB-OBJID.
*          berpr fung Zusatzdaten-Pointer
          PERFORM CHECK_ADATANR USING P1001.
          EXIT.
        ENDLOOP.
        IF SY-SUBRC GT 0.
          PERFORM ERROR_RELA.
        ENDIF.
        CLEAR OBJEC.
        OBJEC-PLVAR = INFTY_TAB-PLVAR.
        OBJEC-OTYPE = INFTY_TAB-VARYF(2).
        OBJEC-OBJID = INFTY_TAB-VARYF+2(8).
        OBJEC-BEGDA = PC-OBEG.
        OBJEC-ENDDA = PC-OEND.
        PERFORM READ_OBJEC(SAPDBPCH).
        IF SY-SUBRC EQ 0.
          REFRESH RELA_ISTAT_INTERVAL.
          SELECT * FROM T778S.
            CLEAR RELA_ISTAT_INTERVAL.
            RELA_ISTAT_INTERVAL-ISTAT = T778S-ISTAT.
            PERFORM GET_OBJECT_TIME USING T778S-ISTAT
                                          RELA_ISTAT_INTERVAL-BEGDA
                                          RELA_ISTAT_INTERVAL-ENDDA
                                          SUBRC.
            IF SUBRC EQ 0 AND
               RELA_ISTAT_INTERVAL-BEGDA LE RELA_ISTAT_INTERVAL-ENDDA.
              APPEND RELA_ISTAT_INTERVAL.
            ENDIF.
          ENDSELECT.
          IF INFTY_TAB-ISTAT LT OBJEC-ISTAT AND
             ( INFTY_TAB-BEGDA LT RELA_ISTAT_INTERVAL-BEGDA OR
               INFTY_TAB-ENDDA GT RELA_ISTAT_INTERVAL-ENDDA ).
            PERFORM ERROR_DATE_ISTAT USING 'B'.
          ENDIF.
          IF INFTY_TAB-ISTAT LT OBJEC-ISTAT.
            PERFORM ERROR_ISTAT USING 'B'.
          ENDIF.
          IF INFTY_TAB-BEGDA LT RELA_ISTAT_INTERVAL-BEGDA OR
             INFTY_TAB-ENDDA GT RELA_ISTAT_INTERVAL-ENDDA.
            PERFORM ERROR_DATE USING 'B'.
          ENDIF.
        ELSE.
          PERFORM ERROR_DATE_ISTAT USING 'B'.
        ENDIF.
      ENDIF.
    ELSE.
*     Pr fung, Tabellen-Pointer bei neuem Tabelleninfotyp
      PERFORM CHECK_TABNR USING INFTY_TAB.
    ENDIF.
  ENDLOOP.

END-OF-SELECTION.
  NEW-PAGE.
  SUMMARY.
  WRITE : / 'Gepruefte Objekte'(001),             60 OBJECT_COUNT.
  WRITE : / 'Fehler Status/Gueltigkeit'(002),     60 A_ISTAT_DATE_COUNT.
  WRITE : / 'Fehler Status'(003),                 60 A_ISTAT_COUNT.
  WRITE : / 'Fehler Gueltigkeit'(004),            60 A_DATE_COUNT.
  WRITE : / 'Fehler Tabellenpointer HRTnnnn'(015),
            60 TABNR_HRTNNNN_COUNT.
  WRITE : / 'Fehler Tabellenpointer HRITABNR'(016),
            60 TABNR_HRITABNR_COUNT.
  WRITE : / 'Fehler Zusatzdatenpointer HRPADnn'(017),
            60 A_ADATANR_HRPADNN_COUNT.
  WRITE : / 'Fehler Zusatzdatenpointer HRIADATANR'(018),
            60 A_ADATANR_HRIADATANR_COUNT.
  WRITE : / 'Fehler Konsistenz Verknuepfung'(008),60 RELA_COUNT.
  WRITE : / TEXT-002,TEXT-010,                    60 B_ISTAT_DATE_COUNT.
  WRITE : / TEXT-003,TEXT-010,                    60 B_ISTAT_COUNT.
  WRITE : / TEXT-004,TEXT-010,                    60 B_DATE_COUNT.
  WRITE : / 'Fehler Zusatzdatenpointer HRPADnn'(017),TEXT-010,
            60 B_ADATANR_HRPADNN_COUNT.
  WRITE : / 'Fehler Zusatzdatenpointer HRIADATANR'(018),TEXT-010,
            60 B_ADATANR_HRIADATANR_COUNT.

AT LINE-SELECTION.

  PERFORM CALL_PP01 USING SY-LISEL(2) SY-LISEL+3(1) SY-LISEL+6(12).

*---------------------------------------------------------------------*
*       FORM SHOW_ERROR                                               *
*---------------------------------------------------------------------*
*       text                                                          *
*---------------------------------------------------------------------*
*       Keine USING-Parameter                                         *
*---------------------------------------------------------------------*
FORM SHOW_ERROR.
  SUMMARY.
  RESERVE 4 LINES.
  WRITE : / SAVE_OBJEC-PLVAR, SAVE_OBJEC-OTYPE, SAVE_OBJEC-OBJID,
            26 SAVE_OBJEC-ISTAT, SAVE_OBJEC-BEGDA DD/MM/YYYY,
            SAVE_OBJEC-ENDDA DD/MM/YYYY, SAVE_OBJEC-SHORT.
  DETAIL.
  WRITE : /16 INFTY_TAB-INFTY, INFTY_TAB-SUBTY, INFTY_TAB-ISTAT,
              INFTY_TAB-BEGDA DD/MM/YYYY,
              INFTY_TAB-ENDDA DD/MM/YYYY,
              INFTY_TAB-VARYF.
  SUMMARY.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR_RELA                                               *
*---------------------------------------------------------------------*
*       text                                                          *
*---------------------------------------------------------------------*
FORM ERROR_RELA.
  RELA_COUNT = RELA_COUNT + 1.
  PERFORM SHOW_ERROR.
  WRITE : / 'Fehler : Konsistenz Verknuepfung'(009).
  ULINE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR_TABNR_HRTNNNN                                      *
*---------------------------------------------------------------------*
*       Tabellenpointer nicht in HRTnnnn                              *
*---------------------------------------------------------------------*
FORM ERROR_TABNR_HRTNNNN.
  TABNR_HRTNNNN_COUNT = TABNR_HRTNNNN_COUNT + 1.
  PERFORM SHOW_ERROR.
  WRITE : / 'Fehler : Tabellen-Pointer nicht in HRTnnnn'(011).
  ULINE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR_TABNR_HRITABNR                                     *
*---------------------------------------------------------------------*
*       Tabellenpointer nicht in HRITABNR                             *
*---------------------------------------------------------------------*
FORM ERROR_TABNR_HRITABNR.
  TABNR_HRITABNR_COUNT = TABNR_HRITABNR_COUNT + 1.
  PERFORM SHOW_ERROR.
  WRITE : / 'Fehler : Tabellen-Pointer nicht in HRITABNR'(012).
  ULINE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR_ADATANR_HRPADNN                                    *
*---------------------------------------------------------------------*
*       Zusatzdatenpointer nicht in HRPADnn                           *
*---------------------------------------------------------------------*
* --->  VALUE(EAH_RSIGN)                                              *
*---------------------------------------------------------------------*
FORM ERROR_ADATANR_HRPADNN USING VALUE(EAH_RSIGN).
  IF EAH_RSIGN = 'A'.
    A_ADATANR_HRPADNN_COUNT = A_ADATANR_HRPADNN_COUNT + 1.
  ELSE.
    B_ADATANR_HRPADNN_COUNT = B_ADATANR_HRPADNN_COUNT + 1.
  ENDIF.
  PERFORM SHOW_ERROR.
  WRITE : / 'Fehler : Zusatzdaten-Pointer nicht in HRPADnn'(013).
  IF EAH_RSIGN EQ 'B'.
    WRITE TEXT-010.
  ENDIF.
  ULINE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR_ADATANR_HRIADATNR                                  *
*---------------------------------------------------------------------*
*       Zusatzdatenpointer nicht in HRIADATANR                        *
*---------------------------------------------------------------------*
* --->  VALUE(EAH_RSIGN)                                              *
*---------------------------------------------------------------------*
FORM ERROR_ADATANR_HRIADATANR USING VALUE(EAH_RSIGN).
  IF EAH_RSIGN = 'A'.
    A_ADATANR_HRIADATANR_COUNT = A_ADATANR_HRIADATANR_COUNT + 1.
  ELSE.
    B_ADATANR_HRIADATANR_COUNT = B_ADATANR_HRIADATANR_COUNT + 1.
  ENDIF.
  PERFORM SHOW_ERROR.
  WRITE : / 'Fehler : Zusatzdaten-Pointer nicht in HRIADATANR'(014).
  IF EAH_RSIGN EQ 'B'.
    WRITE TEXT-010.
  ENDIF.
  ULINE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR_DATE_ISTAT                                         *
*---------------------------------------------------------------------*
*       text                                                          *
*---------------------------------------------------------------------*
*       VALUE(EDI_RSIGN)                                              *
*---------------------------------------------------------------------*
FORM ERROR_DATE_ISTAT USING VALUE(EDI_RSIGN).
  IF EDI_RSIGN EQ 'A'.
    A_ISTAT_DATE_COUNT = A_ISTAT_DATE_COUNT + 1.
  ELSE.
    B_ISTAT_DATE_COUNT = B_ISTAT_DATE_COUNT + 1.
  ENDIF.
  PERFORM SHOW_ERROR.
  WRITE : / 'Fehler : Gueltigkeit/Status'(005).
  IF EDI_RSIGN EQ 'B'.
    WRITE TEXT-010.
  ENDIF.
  ULINE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR_ISTAT                                              *
*---------------------------------------------------------------------*
*       text                                                          *
*---------------------------------------------------------------------*
*       VALUE(EI_RSIGN)                                               *
*---------------------------------------------------------------------*
FORM ERROR_ISTAT USING VALUE(EI_RSIGN).
  IF EI_RSIGN EQ 'A'.
    A_ISTAT_COUNT = A_ISTAT_COUNT + 1.
  ELSE.
    B_ISTAT_COUNT = B_ISTAT_COUNT + 1.
  ENDIF.
  PERFORM SHOW_ERROR.
  WRITE : / 'Fehler : Satz-Status ausserhalb Objektstatus'(006).
  IF EI_RSIGN EQ 'B'.
    WRITE : TEXT-010.
  ENDIF.
  ULINE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR_DATE                                               *
*---------------------------------------------------------------------*
*       text                                                          *
*---------------------------------------------------------------------*
*       VALUE(ED_RSIGN)                                               *
*---------------------------------------------------------------------*
FORM ERROR_DATE USING VALUE(ED_RSIGN).
  IF ED_RSIGN EQ 'A'.
    A_DATE_COUNT = A_DATE_COUNT + 1.
  ELSE.
    B_DATE_COUNT = B_DATE_COUNT + 1.
  ENDIF.
  PERFORM SHOW_ERROR.
  WRITE : /
      'Fehler : Satz-Gueltigkeit ausserhalb Objektgueltigkeit'(007).
  IF ED_RSIGN EQ 'B'.
    WRITE : TEXT-010.
  ENDIF.
  ULINE.
ENDFORM.


*---------------------------------------------------------------------*
*       FORM SET_VARYFIELD                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  VALUE(SV_ISTAT)                                               *
*---------------------------------------------------------------------*
FORM SET_VARYFIELD USING VALUE(SV_ISTAT).
  CASE SV_ISTAT.
    WHEN '1'. VARYANZ = 1. VARYFIELD = '1    '.
    WHEN '2'. VARYANZ = 2. VARYFIELD = '21   '.
    WHEN '3'. VARYANZ = 3. VARYFIELD = '312  '.
    WHEN '4'. VARYANZ = 4. VARYFIELD = '4123 '.
    WHEN '5'. VARYANZ = 5. VARYFIELD = '51234'.
    WHEN ' '. VARYANZ = 5. VARYFIELD = '12345'.
  ENDCASE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM GET_OBJECT_TIME                                          *
*---------------------------------------------------------------------*
*       .....                                                         *
*---------------------------------------------------------------------*
*  -->  VALUE(GOT_ISTAT)                                              *
*  -->  GOT_BEGDA                                                     *
*  -->  GOT_ENDDA                                                     *
*  -->  GOT_SUBRC                                                     *
*---------------------------------------------------------------------*
FORM GET_OBJECT_TIME USING VALUE(GOT_ISTAT)
                           GOT_BEGDA GOT_ENDDA
                           GOT_SUBRC.
  PERFORM SET_VARYFIELD USING GOT_ISTAT.
  DO VARYANZ TIMES VARYING VARYISTAT FROM VARYFIELD(1)
                       NEXT VARYFIELD+1(1) RANGE VARYFIELD.
    PERFORM GET_OBJECT_INTERVAL USING VARYISTAT
                                      GOT_BEGDA GOT_ENDDA
                                      GOT_SUBRC.
    IF GOT_SUBRC EQ 0.
      EXIT.
    ENDIF.
  ENDDO.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM GET_OBJECT_INTERVAL                                      *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  VALUE(GOI_ISTAT)                                              *
*  -->  GOI_BEGDA                                                     *
*  -->  GOI_ENDDA                                                     *
*  -->  GOI_SUBRC                                                     *
*---------------------------------------------------------------------*
FORM GET_OBJECT_INTERVAL USING VALUE(GOI_ISTAT)
                               GOI_BEGDA GOI_ENDDA
                               GOI_SUBRC.
  GOI_BEGDA = DATE_INITIAL.
  LOOP AT  $EXIST$ WHERE ISTAT EQ GOI_ISTAT.
    IF GOI_BEGDA EQ DATE_INITIAL.
      GOI_BEGDA = $EXIST$-BEGDA.
    ENDIF.
    GOI_ENDDA = $EXIST$-ENDDA.
  ENDLOOP.
  GOI_SUBRC = SY-SUBRC.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM FILL_I77AR                                               *
*---------------------------------------------------------------------*
*       F llen interne Tabelle T77AR (Zusatzdatentabellen)            *
*---------------------------------------------------------------------*
FORM FILL_I77AR.
  SELECT * FROM T77AR INTO TABLE I77AR
  WHERE PASUB NE SPACE
  ORDER BY PRIMARY KEY.
* Zusatzdatentabelle aus T77AD dazulesen
  LOOP AT I77AR.
    SELECT SINGLE * FROM T77AD WHERE PASUB = I77AR-PASUB.
    IF SY-SUBRC = 0.
      I77AR-DBTAB = T77AD-DBTAB.
      MODIFY I77AR.
    ENDIF.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM CHECK_ADATANR                                            *
*---------------------------------------------------------------------*
*       Pr fung, ob Zusatzdatenpointer in HRPADnn und HRIADATANR      *
*---------------------------------------------------------------------*
*  -->  VALUE(CA_P1001)                                               *
*---------------------------------------------------------------------*
FORM CHECK_ADATANR USING VALUE(CA_P1001) STRUCTURE P1001.
  DATA: CA_ADATANR LIKE HRIADATANR-ADATANR.
* Pr fung, ob Verkn pfung mit Zusatzdaten vorliegt
  CLEAR I77AR_KEY.
  I77AR_KEY-MANDT = SY-MANDT.
  I77AR_KEY-RELAT = CA_P1001-RELAT.
  READ TABLE I77AR WITH KEY I77AR_KEY BINARY SEARCH.
  CHECK SY-SUBRC = 0.
* Ermittle Zusatzdaten-Pointer in HRP1001 ( ber View HRV1001)
  SELECT SINGLE * FROM HRV1001 WHERE PLVAR EQ CA_P1001-PLVAR
                               AND   OTYPE EQ CA_P1001-OTYPE
                               AND   OBJID EQ CA_P1001-OBJID
                               AND   RSIGN EQ CA_P1001-RSIGN
                               AND   RELAT EQ CA_P1001-RELAT
                               AND   ISTAT EQ CA_P1001-ISTAT
                               AND   PRIOX EQ CA_P1001-PRIOX
                               AND   BEGDA EQ CA_P1001-BEGDA
                               AND   ENDDA EQ CA_P1001-ENDDA
                               AND   VARYF EQ CA_P1001-VARYF
                               AND   SEQNR EQ CA_P1001-SEQNR.
  CHECK SY-SUBRC EQ 0.
  CA_ADATANR = HRV1001-ADATANR.
*  berpr fung, ob Pointer in Tabelle HRPADnn existiert
  SELECT COUNT(*) FROM (I77AR-DBTAB)
  WHERE ADATANR = CA_ADATANR.
  IF SY-DBCNT = 0.
*   Fehler Zusatzdaten-Pointer HRPADnnnn
    PERFORM ERROR_ADATANR_HRPADNN USING CA_P1001-RSIGN.
  ENDIF.
*  berpr fung, ob Pointer in Tabelle HRIADATANR existiert
  SELECT SINGLE * FROM HRIADATANR
  WHERE ADATANR = CA_ADATANR.
  IF SY-SUBRC NE 0.
*   Fehler Zusatzdaten-Pointer HRIADATANR
    PERFORM ERROR_ADATANR_HRIADATANR USING CA_P1001-RSIGN.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM CHECK_TABNR                                              *
*---------------------------------------------------------------------*
*       Pr fung, ob Tabellenpointer in HRTnnnn und HRITABNR           *
*---------------------------------------------------------------------*
*  -->  VALUE(CT_WPLOG)                                               *
*---------------------------------------------------------------------*
FORM CHECK_TABNR USING VALUE(CT_WPLOG) STRUCTURE WPLOG.
  DATA: CT_TABNR LIKE HRITABNR-TABNR.
*  berpr fung, ob neuer Tabelleninfotyp vorliegt
  READ TABLE I777D WITH KEY CT_WPLOG-INFTY BINARY SEARCH.
  CHECK SY-SUBRC = 0.
  CHECK NOT I777D-TBTAB IS INITIAL.
* Ermitteln Pointerwert
  CALL FUNCTION 'RH_GET_TABNR'
       EXPORTING
            SET             = CT_WPLOG
            PPNNN           = I777D-PPNNN
       IMPORTING
            TABNR           = CT_TABNR
       EXCEPTIONS
            TABNR_NOT_FOUND = 01.

*  berpr fung, ob Pointer in Tabelle HRTnnnn existiert
  SELECT COUNT(*) FROM (I777D-TBTAB)
  WHERE TABNR = CT_TABNR.
  IF SY-DBCNT = 0.
*   Fehler Tabellen-Pointer HRTnnnn
    PERFORM ERROR_TABNR_HRTNNNN.
  ENDIF.
*  berpr fung, ob Pointer in Tabelle HRITABNR existiert
  SELECT SINGLE * FROM HRITABNR
  WHERE TABNR = CT_TABNR.
  IF SY-SUBRC NE 0.
*   Fehler Tabellen-Pointer HRITABNR
    PERFORM ERROR_TABNR_HRITABNR.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM CALL_PP01                                                *
*---------------------------------------------------------------------*
*  -->  PLVAR                                                         *
*  -->  OTYPE                                                         *
*  -->  OBJID                                                         *
*---------------------------------------------------------------------*
FORM CALL_PP01 USING PLVAR OTYPE OBJID.
  CLEAR BDCDATA. REFRESH BDCDATA.
  BDCDATA-PROGRAM  = 'SAPMH5A0'.
  BDCDATA-DYNPRO   = '5000'.
  BDCDATA-DYNBEGIN = 'X'.
  APPEND BDCDATA.
  CLEAR BDCDATA.
  BDCDATA-FNAM     = 'PPHDR-PLVAR'.
  BDCDATA-FVAL     = PLVAR.
  APPEND BDCDATA.
  BDCDATA-FNAM     = 'PPHDR-OTYPE'.
  BDCDATA-FVAL     = OTYPE.
  APPEND BDCDATA.
  BDCDATA-FNAM     = 'PM0D1-SEARK'.
  BDCDATA-FVAL     = OBJID.
  APPEND BDCDATA.
  BDCDATA-FNAM     = 'PPHDR-BEGDA'.
  BDCDATA-FVAL     = '01011900'.
  APPEND BDCDATA.
  BDCDATA-FNAM     = 'PPHDR-ENDDA'.
  BDCDATA-FVAL     = '31129999'.
  BDCDATA-FNAM     = 'BDC_OKCODE'.
  BDCDATA-FVAL     = 'ENTER'.
  APPEND BDCDATA.

  CALL TRANSACTION 'PP01'  USING BDCDATA  MODE 'A'
                           MESSAGES INTO MESSTAB.

ENDFORM.
