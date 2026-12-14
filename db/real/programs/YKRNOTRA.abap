REPORT YKRNOTRA         LINE-SIZE 80.
PARAMETERS: P_TEST(1) DEFAULT 'X'.
TABLES: NOTRA,
        DD09L, DD09V, TADIR,
        DD02L.
DATA: BEGIN OF T_NOTRA OCCURS 100.
        INCLUDE STRUCTURE NOTRA.
DATA: END OF T_NOTRA.
DATA: BEGIN OF T_DD09L OCCURS 100.
        INCLUDE STRUCTURE DD09L.
DATA: END OF T_DD09L.
DATA: BEGIN OF X_ERR.
        INCLUDE STRUCTURE DDERR_O.
DATA: END OF X_ERR.

DATA: CNT_TOTAL TYPE I,
      CNT_ERR TYPE I,
      CNT_UPD TYPE I.
DATA: TABVERSION.
DATA: UEBERSETZ LIKE DD09L-UEBERSETZ.
DATA:TRNSCNT TYPE I.
DATA:TRINDEX LIKE SY-TABIX.
DATA  BEGIN OF DDERR_O_WA.
        INCLUDE STRUCTURE DDERR_O.
DATA  END   OF DDERR_O_WA.
DATA  BEGIN OF CONTROL_WA.
        INCLUDE STRUCTURE CONTROL.
DATA  END   OF CONTROL_WA.
WRITE:/4 'Start of program', SY-REPID, 'at', SY-DATUM,' ', SY-UZEIT.
SKIP 1.
WRITE:/4  'System    :', SY-SYSID.
WRITE:/4  'user      :', SY-UNAME.
WRITE:/4  'Parameters: '.
WRITE:/6  '- testmode         ',   P_TEST.
ULINE.
SKIP 2.
*  bernehmen NOTRA, nur relevante Eintr ge.
SELECT * FROM NOTRA INTO TABLE T_NOTRA
                    WHERE REASON IN ('T', 'A', 'B', 'C').
*                                   ('U' und 'Z' werden ignoriert).
* bearbeiten alle Eintr ge
* SELECT * FROM DD09L INTO TABLE T_DD09L
*                              WHERE AS4LOCAL = 'A' AND UEBERSETZ = ' '.
SELECT * FROM DD09L INTO TABLE T_DD09L
                               WHERE AS4LOCAL = 'A'.
*BREAK-POINT.
LOOP AT T_DD09L.
 SELECT * FROM DD02L WHERE TABNAME = T_DD09L-TABNAME AND AS4LOCAL = 'A'.
  ENDSELECT.
  IF SY-SUBRC = 0.
    PERFORM CHECK_TRANSLATION USING X_ERR T_DD09L-TABNAME UEBERSETZ.
    IF UEBERSETZ <> ' '.
WRITE: /,'Tabelle',T_DD09L-TABNAME,' als  bersetzungsrelevant erkannt.'.
    ENDIF.
*   IF T_DD09L-UEBERSETZ IS INITIAL AND UEBERSETZ <> ' '.
    T_DD09L-UEBERSETZ = UEBERSETZ.
    IF UEBERSETZ <> ' '.
      ADD 1 TO TRNSCNT.
    ENDIF.
*WRITE: 'Tabelle:',T_DD09L-TABNAME,' als  bersetzungsrelevant erkannt.'.
    MODIFY T_DD09L.
*   ENDIF.
  ELSE.
    DELETE T_DD09L.
  ENDIF.
ENDLOOP.
SORT T_DD09L.
WRITE: /,'Anzahl der gefundenen sprachabh ngigen Tabellen:', TRNSCNT,/.
*BREAK-POINT.
LOOP AT T_NOTRA.
  READ TABLE T_DD09L WITH KEY T_NOTRA-TABNAME.
  TRINDEX = SY-TABIX.
  IF SY-SUBRC = 0.
* DD09-Eintrag vorhanden: rein mit richtigem Flagwert.
    IF T_DD09L-UEBERSETZ = SPACE.
      WRITE:/ 'Achtung: Tabelle', T_NOTRA-TABNAME,
              'nicht bearbeitet, weil laut DD09L nicht sprachabh'.
      CNT_ERR = CNT_ERR + 1.
      CHECK '1' = '2'.                 "skip rest of loop step.
    ENDIF.
    CNT_TOTAL = CNT_TOTAL + 1.
    CASE T_NOTRA-REASON.
      WHEN 'T'.  T_DD09L-UEBERSETZ = 'N'.
      WHEN 'A'.  T_DD09L-UEBERSETZ = 'T'.
      WHEN 'B'.  T_DD09L-UEBERSETZ = 'T'.
      WHEN 'C'.  T_DD09L-UEBERSETZ = 'T'.
      WHEN OTHERS. WRITE:/ 'Typ', T_NOTRA-REASON, 'kann nicht sein'.
    ENDCASE.
    MODIFY T_DD09L INDEX TRINDEX.
    ADD 1 TO CNT_UPD.
*   if p_test = space.                 "nur wenn produktivlauf.
*     update  dd09l.
*     if sy-subrc = 0.
*       cnt_upd = cnt_upd + 1.
*     endif.
*     write:/ 'upd-subrc =', sy-subrc.
*   else.
*     write:/ ' '.                     "neue Zeile.
*   endif.
* statistic: print processed table
    WRITE:
       'table/KZ =', T_NOTRA-TABNAME, T_NOTRA-REASON, T_DD09L-UEBERSETZ.
  ENDIF.
ENDLOOP.
* BREAK-POINT.
IF P_TEST = SPACE.
   MODIFY DD09L FROM TABLE T_DD09L.
ENDIF.
DATA: BEGIN OF XLLFILES OCCURS 0,
        TABNAME   LIKE DD03L-TABNAME,
        FIELDNAME LIKE DD03L-FIELDNAME,
      END OF XLLFILES.
PERFORM DETERMINE_LLFILES IN PROGRAM YKRAEXST TABLES XLLFILES.
SORT XLLFILES.
SORT T_DD09L.
LOOP AT T_DD09L WHERE UEBERSETZ = 'X'.
  READ TABLE XLLFILES WITH KEY T_DD09L-TABNAME BINARY SEARCH.
  IF SY-SUBRC <> 0.
SELECT * FROM DD02L WHERE TABNAME = T_DD09L-TABNAME AND AS4LOCAL = 'A'.
      ENDSELECT.
    WRITE: /,'Tabelle',T_DD09L-TABNAME,' falsch selektiert'.
    WRITE: 'Ausl. Klasse:',DD02L-CONTFLAG.
SELECT * FROM TADIR WHERE OBJ_NAME = T_DD09L-TABNAME
  AND PGMID = 'R3TR' AND OBJECT = 'TABL'.
      ENDSELECT.
    WRITE: 'Entw. Klasse:',TADIR-DEVCLASS.
  ENDIF.
ENDLOOP.
LOOP AT XLLFILES.
  READ TABLE T_DD09L WITH KEY XLLFILES-TABNAME BINARY SEARCH.
  IF SY-SUBRC <> 0.
    WRITE: /,'Tabelle',XLLFILES-TABNAME,' fehlt.',/.
    IF P_TEST = SPACE.
SELECT * FROM DD02L WHERE TABNAME = XLLFILES-TABNAME AND AS4LOCAL = 'A'.
      ENDSELECT.
     PERFORM ACTIVATE_TABLE
                 USING
                    XLLFILES-TABNAME
                    'X'
                    DD02L-AS4USER
                    DD02L-MASTERLANG.
    ENDIF.
  ELSE.
    IF T_DD09L-UEBERSETZ IS INITIAL.
      WRITE: /,'Tabelle',XLLFILES-TABNAME,' falsch als nicht zu '.
      WRITE: ' bersetzen erkannt.'.
    ENDIF.
  ENDIF.
ENDLOOP.
*REAK-POINT.

SKIP 2.
WRITE:/4 'S t a t i s t i c s'.
WRITE:/6 '- nbr of processed NOTRA entries               :',  CNT_TOTAL.
WRITE:/6 '- nbr of rejected entries (not lang-dep?)      :',  CNT_ERR.
WRITE:/6 '- nbr of updates in dd09l                      :',  CNT_UPD.
*----------------------------------------------------------------------*
* Form CHECK_TRANSLATION
* Die Routine  berpr ft bei  bersetzungsrelevanz der Tabelle, ob das
* aktuelle System das Original-System der Tabelle ist. Stimmen sie
* nicht  berein, wird das Flag ' bersetzungsrelevanz' zur ckgenommen.
* Stimmen Sie  berein so wird  berpr ft, da  die Tabelle im Schl ssel
* ein Sprachenfeld vom Typ LANG enth lt. Im Funktionsteil wird genau
* ein Textfeld erwartet.
*----------------------------------------------------------------------*
* IN
*  - DD03V_TAB    : Tabellenfelder, Struktur DD03P
*----------------------------------------------------------------------*
* OUT
*    -UEBERSETZ   : Enth lt Art der  bersetzung f r die Tabelle
*    -SUBRC  : Returncode wie DDERR_O
*              N(0) alles o.k
*              E(1) Anzahl der Schl sselfelder beim generischen
*                   Puffern ist nicht erlaubt
*
* Fehlernummer f r SET_DDERR_NEW
* ERRNUM05: 5, Fehler bei Festwerten oder Pr fungen auf  bersetzungs-
*              relevanz oder Protokollierung fehlerhaft
*----------------------------------------------------------------------*
FORM CHECK_TRANSLATION USING  SUBRC     STRUCTURE DDERR_O    " IN/OUT
                              TABNAME                        " IN
                              UEBERSETZ.                     " OUT

* Maske f r Keyflag
  DATA  MASK01(1) TYPE X VALUE '01'.
* Variablen zur Pr fung der Felder
  DATA  FOUND_LANG(1).
  DATA: BEGIN OF DD03P_TAB_N OCCURS 50.
          INCLUDE STRUCTURE DD03P.
  DATA: END OF DD03P_TAB_N.
  DATA: BEGIN OF DD03P_TAB_A OCCURS 50.
          INCLUDE STRUCTURE DD03P.
  DATA: END OF DD03P_TAB_A.
  DATA  GOT_STATE LIKE DDREFSTRUC-STATE.
  DATA  TFILL LIKE SYST-TABIX.
  DATA  BEGIN OF SUBRC_TEMP.
          INCLUDE STRUCTURE   DDERR_O.
  DATA  END OF SUBRC_TEMP.
* Vorherige Eintr ge l schen
  CLEAR SUBRC_TEMP.
  SUBRC_TEMP-MESSID   = SUBRC-MESSID.
  SUBRC_TEMP-PROTNAME = SUBRC-PROTNAME.
  SUBRC_TEMP-ERRLIST  = SUBRC-ERRLIST.
  SUBRC_TEMP-PROTTYPE = SUBRC-PROTTYPE.
  SUBRC_TEMP-NEW_PROT = SUBRC-NEW_PROT.
  SUBRC_TEMP-FILE     = SUBRC-FILE.
  CLEAR SUBRC.
  SUBRC = SUBRC_TEMP.

  SUBRC-ROUTNAME = 'CHECK_TRANSLATION'.
  SUBRC-SEVERITY = 'N'.
  SUBRC-ERRNUM   = '0'.
  SUBRC-FIELDNAME = SPACE.

* Felder lesen
  CALL FUNCTION 'DD_TBFD_GET'
       EXPORTING
            GET_STATE     = 'A'
            LANGU         = SY-LANGU
            PRID          = 0
            TABL_NAME     = TABNAME
       IMPORTING
            GOT_STATE     = GOT_STATE
       TABLES
            DD03P_TAB_A   = DD03P_TAB_A
            DD03P_TAB_N   = DD03P_TAB_N
       EXCEPTIONS
            ILLEGAL_VALUE = 01.
  IF SYST-SUBRC = 1. EXIT. ENDIF.

  DESCRIBE TABLE DD03P_TAB_A LINES TFILL.
  IF TFILL = 0. EXIT. ENDIF.

* Ermittlung, ob im Tabelle  bersetzungsrelevant ist
  CLEAR FOUND_LANG.
  LOOP AT DD03P_TAB_A.
    IF DD03P_TAB_A-KEYFLAG = 'X'.
*   Schl sselfeld
      IF FOUND_LANG = ''.
        IF DD03P_TAB_A-DATATYPE = 'LANG'.
          FOUND_LANG  = 'X'.
        ENDIF.
      ENDIF.
    ELSE.
      EXIT.
    ENDIF.
  ENDLOOP.
  CLEAR UEBERSETZ.
  IF FOUND_LANG = 'X'. UEBERSETZ = 'X'. ENDIF.

ENDFORM.
*---------------------------------------------------------------------*
*       FORM ACTIVATE_TABLE                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  TABNAME                                                       *
*  -->  UEBERSETZ                                                     *
*  -->  AS4USER                                                       *
*---------------------------------------------------------------------*
FORM ACTIVATE_TABLE USING TABNAME UEBERSETZ AS4USER LANGU.
  DD09L-TABNAME = TABNAME.
  DD09L-UEBERSETZ = UEBERSETZ.
 IF LANGU IS INITIAL.
 DD09V-DDLANGUAGE = SY-LANGU.
 ELSE.
 DD09V-DDLANGUAGE = LANGU.
 ENDIF.

  DD09L-AS4USER = AS4USER.

  CLEAR DDERR_O_WA. CLEAR CONTROL_WA.
*       Kontrolleiste f r Aktivierung setzen
  DDERR_O_WA-ERRLIST    = 'FFFF'. DDERR_O_WA-PROTTYPE = 'D'.
  DDERR_O_WA-NEW_PROT   = 'X'.    CLEAR DDERR_O_WA-FILE.
  DDERR_O_WA-PROTNAME   = 'YKRNOTRA'.
  MOVE SY-DATUM TO DDERR_O_WA-PROTNAME+8(8).
  CONTROL_WA-TABNAM_CHE = 'X'.
  CONTROL_WA-PUFFER_CHE = 'X'.
  CONTROL_WA-FLDANZ_CHE = 'X'.
  CONTROL_WA-FESTWT_CHE = 'X'.
  CONTROL_WA-SPEICH_CHE = 'X'.
  CONTROL_WA-FLDANZ_CHE = 'X'.
  CONTROL_WA-AKTIVIEREN = 'X'.    CONTROL_WA-OBJSPERRE = ' '.
  CONTROL_WA-AEND_FLAG  = '01'.        "Aktivierer ist DDIC
  CONTROL_WA-MASSENGEN  = ' '.         "Schreiben der aktiven Nametab
* Dies kann nur in eingeschaltet werden, falls Release > 2.1G
* Vorliegende XPRA-Version l uft mindestens auf 2.2B
  CONTROL_WA-NO_TRCHE   = ' '.         "Checks, ob Umsetzung m glich
  CONTROL_WA-UMSETZUNG  = 'N'.         "N-Version schreiben, TRANSPFLAG
  "setzen, Umsetzung wird nicht ausg.
  CONTROL_WA-AKTSPERRE  = 'X'.
  CONTROL_WA-TRANSAKT   = 'X'.
  MOVE-CORRESPONDING DD09L TO DD09V.
*       Technische Einstellungen aktivieren
  PERFORM ACTDD09L(RDD09KON) USING DDERR_O_WA TABNAME
    CONTROL_WA.
  IF DDERR_O_WA-SEVERITY = 'N' OR DDERR_O_WA-SEVERITY = 'W'.
*       Akivierung der Technischen Einstellungen erfolgreich
    WRITE: 'Tabelle ',TABNAME,' erfolgreich aktiviert'.
  ELSE.
*       Akivierung der Technischen Einstellungen mi lungen
    WRITE: 'Tabelle ',TABNAME,' nicht erfolgreich aktiviert'.
  ENDIF.
ENDFORM.
