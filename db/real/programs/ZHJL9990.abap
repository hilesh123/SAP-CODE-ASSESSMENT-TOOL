REPORT RSTS9990 LINE-SIZE 120.
*
* rsts9990: Abgleich TST01 mit TBTCO (JobLogs mit Job Tabelle)
* Copyright 1998 SAP AG        Autor Hans-Juergen Lattrell
*
* develop name rsts9990, release name unknown/not released
* internal name zhjl9990 (-> uk)
*
* Der Parameter FRIST bestimmt die Anzahl Tage, die ein Joblog
* mindestens alt sein muss, um ueberprueft zu werden. Diese Zahl
* haengt von der maximalen Anzahl Tage ab, die ein Kundenreport
* laeuft (ja, es gibt Reports, die bei grossen Kunden tagelang
* laufen). Minimum dafuer ist 2 Tage, damit nicht zufaellig Logs
* geloescht werden, fuer die der Commit auf TBTCO noch nicht
* gelaufen ist. Im Normalfall Tage aus RSBTCDEL Variante des Kd.
*
* Es darf kein Commit work verwendet werden, da innerhalb Select
* Schleife. Der C Call darf auch kein Commit=x enthalten, gleicher
* Grund. Das ist unschoen, da Rollback Segmente ueberlaufen koennen.
*
TABLES: TST01, TBTCO.
PARAMETERS: FRIST(4) TYPE N DEFAULT 30.
DATA: SELDAT LIKE SY-DATUM, SELTIM LIKE SY-UZEIT, STIM LIKE SY-UZEIT,
      SELKEY LIKE TST01-DCRETIME, LEN TYPE I, DIFF LIKE SY-UZEIT,
      RC(5) TYPE C, ERRMSG(64) TYPE C,
      ITAB LIKE TBTCO OCCURS 100 WITH HEADER LINE.
*
DATA: TST01CNT TYPE I,
      TBTCOCNT TYPE I,
      MATCHCNT TYPE I,
      REMOVCNT TYPE I,
      DSUMMCNT TYPE I,
      DELETCNT TYPE I.
*
CLEAR: SELKEY,
       TST01CNT,
       TBTCOCNT,
       MATCHCNT,
       REMOVCNT,
       DSUMMCNT,
       DELETCNT.
SUMMARY.
GET TIME FIELD STIM.
WRITE: / 'Parameter                               ', SY-DATUM, STIM.
WRITE: / '   OS        =', SY-OPSYS.
WRITE: / '   Datenbank =', SY-DBSYS.
WRITE: / '   SystemId  =', SY-SYSID.
WRITE: / '   Mandant   =', SY-MANDT.
WRITE: / '   Benutzer  =', SY-UNAME.
ULINE.
WRITE: / 'Bearbeite Joblogs aelter als', FRIST, 'Tage'.
*
* Frist wird auf min 2 Tage gesetzt, damit nicht Joblogs unberechtigt
* geloescht werden.
IF FRIST <= 1.
   WRITE: / 'Frist', FRIST, 'wurde auf 2 Tage gesetzt.'.
   FRIST = 2.               " minimum 2 Tage Frist vorsichtshalber
ENDIF.
ULINE. ULINE.
SELDAT = SY-DATUM - FRIST.
SELKEY(8) = SELDAT.
SELKEY+8(8) = '00000000'.
*
SELECT * INTO TABLE ITAB FROM TBTCO.
TBTCOCNT = SY-DBCNT.
SORT ITAB BY JOBLOG.
DETAIL.
SELECT * FROM TST01 WHERE DNAME LIKE 'JOBLG%' AND DCRETIME < SELKEY.
  TST01CNT = TST01CNT + 1.
  READ TABLE ITAB WITH KEY JOBLOG = TST01-DNAME BINARY SEARCH.
  IF SY-SUBRC = 0.
*   WRITE: / 'in TBTCO gefunden', tst01-dname, '/', tst01-dpart,
*                                 tst01-dcretime.
    MATCHCNT = MATCHCNT + 1.
  ENDIF.
*
  IF SY-SUBRC <> 0.
    DSUMMCNT = DSUMMCNT + 1.   "Summe not found in tbtco
    CALL 'C_RSTS_REMOVE'
      ID 'CLIENT'  FIELD SY-MANDT
      ID 'NAME'    FIELD TST01-DNAME
      ID 'COMMIT'  FIELD ' '
      ID 'FORCE'   FIELD 'X'
      ID 'RC'      FIELD RC
      ID 'ERRMSG'  FIELD ERRMSG.
    IF SY-SUBRC > 0.
      LEN = STRLEN( ERRMSG ).
      WRITE: / 'Rc =', RC, TST01-DNAME, '/', TST01-DPART,
                           TST01-DCRETIME, ':'.
      WRITE AT (LEN) ERRMSG.
      IF RC = -1 OR RC = 128.
         DELETE FROM TST01 WHERE DNAME = TST01-DNAME.
         DELETCNT = DELETCNT + 1.
         WRITE: / '*** delete from TST01:', TST01-DNAME,'/',TST01-DPART.
       ENDIF.
    ELSE.
      REMOVCNT = REMOVCNT + 1.
      WRITE: / 'gel scht', TST01-DNAME,'/', TST01-DPART, TST01-DCRETIME.
    ENDIF.
  ENDIF.
ENDSELECT.
COMMIT WORK.
SUMMARY.
ULINE.
WRITE: / TST01CNT, ' Joblogs bearbeitet'.
WRITE: / TBTCOCNT, ' Jobs in der Tabelle TBTCO'.
WRITE: / MATCHCNT, ' Joblogs in der TBTCO gefunden'.
WRITE: / REMOVCNT, ' Joblogs geloescht'.
WRITE: / DELETCNT, ' inkonsistente Joblogs geloescht'.
WRITE: / DSUMMCNT, ' Joblogs insgesamt geloescht'.
ULINE.
GET TIME.
DIFF = SY-UZEIT - STIM.
IF SY-SUBRC = 0.
  WRITE: / 'Report beendet.', SY-DATUM, SY-UZEIT, DIFF.
ENDIF.
IF TST01CNT = 0. WRITE: / 'Keine Treffer bei Frist =', FRIST. ENDIF.
