REPORT RHTTBZC7 LINE-SIZE 105.

* Geplante Erweiterungen:
* - Download: Referierte CATTs ber cksichtigen ----> O.K.
* - Up-/Download der Dokubausteine mit Sprache E/J/... --> O.K.
* - Anzeige bei sel. und Referierten Catts modif. --> 0.K.
* - Upload:   Pr fen, ob referierte CATTs vorhanden sind --> O.K.
* - Selektion  ber Appl/SAppl/Komp/Bearbeiter
* - Anzeige der FCodes, wenn CUA nicht da
* - Einbau in SCAM


TABLES: CATA,       "CATT - Allgemeine Daten eines Testablaufs ALT
        TNODE02_A,  "CATT - Allgemeine Daten eines Testablaufs NEU
        TNODE02_AC, "CATT - Catt-spezifische Attribute
        TNODE02_AT, "CATT - Catt sprachabh. Kurztexte
        CATF,       "CATT - Folgedaten/Coding des Testablauf
        CATG,       "CATT - Grundtexte eines Testablaufs
        CATK,       "CATT - Protokoll Vorgangsdaten
        CATL,       "CATT - Protokoll Ablaufdaten
        CATU,       "CATT - Ablaufvarianten
        CATV,       "CATT - Variablentexte
        CATP,       "CATT - Variablentypen
        CATR,       "CATT - R cksetzen von Tabellen nderungen
        CATFS,      "CATT -  bergabestruktur Start von Testabl ufen
        CATFP,      "CATT - Parameter bergabe beim Start von Testabl uf
        TADIR,      "CATT - Katalog der R/3-Repository-Objekte
        E071.       "Transport: Objekt-Eintr ge von Auftr gen/Aufgaben


***********************************************************************
* Eingabemasken
***********************************************************************

* Selektionsmaske f r das erste Bild
* Aktion ( Up/Download, Pfad, Selektion der CATTs

* Up/Download
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS DNFLAG RADIOBUTTON GROUP GR1.
SELECTION-SCREEN COMMENT 3(31) TEXT-C02.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS UPFLAG RADIOBUTTON GROUP GR1.
SELECTION-SCREEN COMMENT 3(31) TEXT-C01.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS DELFLAG RADIOBUTTON GROUP GR1.
SELECTION-SCREEN COMMENT 3(31) TEXT-C05.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN SKIP.

* Pfad PC-File
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS PCFLAG RADIOBUTTON GROUP GR2.
SELECTION-SCREEN COMMENT 3(31) TEXT-C03.
PARAMETERS PCFILE LIKE IBIPPARMS-PATH DEFAULT 'C:\catt.dat'.
SELECTION-SCREEN END OF LINE.

* Pfad Unix-File
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS UXFLAG RADIOBUTTON GROUP GR2.
SELECTION-SCREEN COMMENT 3(31) TEXT-C04.
PARAMETERS UXFILE LIKE RLGRAP-FILENAME
           DEFAULT '/net/usr.sap.trans/tmp/CATT.DAT'.
SELECTION-SCREEN END OF LINE.

* Selection Catt nach Namen
SELECTION-SCREEN BEGIN OF BLOCK BL1 WITH FRAME TITLE TEXT-BL1.
SELECT-OPTIONS ABLNR FOR CATA-ABLNR.
PARAMETERS TRKORR LIKE E070-TRKORR.
SELECTION-SCREEN END OF BLOCK BL1.

* Selection Catt nach Release/Datum
SELECTION-SCREEN BEGIN OF BLOCK BL2 WITH FRAME TITLE TEXT-BL2.
SELECT-OPTIONS LRELEASE FOR TNODE02_A-LRELEASE.
SELECT-OPTIONS LDATE FOR TNODE02_A-LDATE.
SELECTION-SCREEN END OF BLOCK BL2.


***********************************************************************
* Variablen
***********************************************************************

* Filename des Catts
DATA: FILENAME LIKE RLGRAP-FILENAME,
      FILETYPE LIKE RLGRAP-FILETYPE VALUE 'ASC',
      FILESIZE TYPE I.

* Struktur zum Einlesen/Rausschereiben
DATA: BEGIN OF REC OCCURS 1,
        TABNAME(12),
        DATA(1500),
      END OF REC.

* Technische Informationen
DATA: BEGIN OF HEAD,
        SYSID LIKE SY-SYSID,
        MANDT LIKE SY-MANDT,
        UNAME LIKE SY-UNAME,
        DATUM LIKE SY-DATUM,
        UZEIT LIKE SY-UZEIT,
        TCODE LIKE SY-TCODE,
        REPID LIKE SY-REPID,
      END OF HEAD.

*** Interne temp. Tabellen

DATA: BEGIN OF ICATA OCCURS 1.
        INCLUDE STRUCTURE CATA.
DATA: END OF ICATA.

DATA: BEGIN OF ITNODE OCCURS 1.
        INCLUDE STRUCTURE TNODE02_A.
DATA: END OF ITNODE.
* data itnode like tnode02_a occurs 0 with header line.

DATA: BEGIN OF ITNODEAC OCCURS 1.
        INCLUDE STRUCTURE TNODE02_AC.
DATA: END OF ITNODEAC.

DATA: BEGIN OF ITNODEAT OCCURS 1.
        INCLUDE STRUCTURE TNODE02_AT.
DATA: END OF ITNODEAT.

DATA: BEGIN OF ICATF OCCURS 1.
        INCLUDE STRUCTURE CATF.
DATA: END OF ICATF.

DATA: BEGIN OF ICATG OCCURS 1.
        INCLUDE STRUCTURE CATG.
DATA: END OF ICATG.

DATA: BEGIN OF ICATP OCCURS 1.
        INCLUDE STRUCTURE CATP.
DATA: END OF ICATP.

DATA: BEGIN OF ICATU OCCURS 1.
        INCLUDE STRUCTURE CATU.
DATA: END OF ICATU.

DATA: BEGIN OF ICATV OCCURS 1.
        INCLUDE STRUCTURE CATV.
DATA: END OF ICATV.

DATA: BEGIN OF ITADIR OCCURS 1.
        INCLUDE STRUCTURE TADIR.
DATA: END OF ITADIR.

DATA: OBJECT LIKE DOKHL-OBJECT,
      VERSION LIKE DOKHL-DOKVERSION VALUE 1.

DATA: BEGIN OF THEAD OCCURS 1.
        INCLUDE STRUCTURE THEAD.
DATA: END OF THEAD.

DATA: BEGIN OF TLINE OCCURS 1.
        INCLUDE STRUCTURE TLINE.
DATA: END OF TLINE.

DATA: BEGIN OF IHEAD OCCURS 1.
        INCLUDE STRUCTURE THEAD.
DATA: END OF IHEAD.

DATA: BEGIN OF ILINE OCCURS 1,
        NAME LIKE DOKIL-OBJECT,
        TDOBJECT LIKE THEAD-TDOBJECT.
        INCLUDE STRUCTURE TLINE.
DATA: END OF ILINE.

DATA: THEAD_LIN TYPE I, TLINE_LIN TYPE I.

* Referierte Catts
RANGES: REF_ABLNR FOR TNODE02_A-TC_NAME.

* Initiale Auswahlcatts Catts als Backup
RANGES: ABLNR_SAVE FOR TNODE02_A-TC_NAME.

DATA: HIDE_ABLNR LIKE TNODE02_A-TC_NAME,
      FILE(80), INDEX TYPE I, REF_NAME LIKE CATF-ABLNR,
      SEL.

*  bergabestruktur f r Namen der Testabl ufe
DATA: BEGIN OF CATTS OCCURS 10.
        INCLUDE STRUCTURE CATFS.
DATA: END OF CATTS.

* bergabestruktur f r Daten der Testabl ufe
DATA: BEGIN OF CATTFP OCCURS 10.
        INCLUDE STRUCTURE CATFP.
DATA: END OF CATTFP.


***********************************************************************
* Infosysteme
***********************************************************************

*** Infosystem f r Filename
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR PCFILE.
  TABLES TFDIR.
  DATA: PROGRAM_NAME  LIKE  SY-REPID,
        DYNPRO_NUMBER LIKE  SY-DYNNR,
        FIELD_NAME    LIKE  DYNPREAD-FIELDNAME.
  SELECT SINGLE * FROM TFDIR WHERE FUNCNAME = 'F4_FILENAME'.
  IF SY-SUBRC = 0.
    PROGRAM_NAME  = SY-REPID.
    DYNPRO_NUMBER = SY-DYNNR.
    FIELD_NAME    = 'PCFILE'.
    CALL FUNCTION 'F4_FILENAME'
         EXPORTING
              PROGRAM_NAME  = PROGRAM_NAME
              DYNPRO_NUMBER = DYNPRO_NUMBER
              FIELD_NAME    = FIELD_NAME
         IMPORTING
              FILE_NAME     = PCFILE
         EXCEPTIONS
              OTHERS        = 1.
  ENDIF.
  IF SY-SUBRC NE 0.
    MESSAGE I508(ID).
  ENDIF.


*** Infosystem f r Catts
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR ABLNR-LOW.
  CALL FUNCTION 'REPOSITORY_INFO_SYSTEM_F4'
       EXPORTING
            OBJECT_TYPE               = 'C'
*            object_name               =
*            enclosing_object          = 'X'
            SUPPRESS_SELECTION        = ' '
        IMPORTING
             OBJECT_NAME_SELECTED      = ABLNR-LOW
*             enclosing_object_selected =
        EXCEPTIONS
             CANCEL                    = 01
             WRONG_TYPE                = 02.


*** Infosystem f r Catts
*-----------------------------------------------------------------------
AT SELECTION-SCREEN ON VALUE-REQUEST FOR ABLNR-HIGH.
  CALL FUNCTION 'REPOSITORY_INFO_SYSTEM_F4'
       EXPORTING
            OBJECT_TYPE               = 'C'
*            object_name               =
*            enclosing_object          = 'X'
            SUPPRESS_SELECTION        = ' '
        IMPORTING
             OBJECT_NAME_SELECTED      = ABLNR-HIGH
*             enclosing_object_selected =
        EXCEPTIONS
             CANCEL                    = 01
             WRONG_TYPE                = 02.



*** Infosystem f r  nderungsauftr ge
*-----------------------------------------------------------------------
AT SELECTION-SCREEN ON VALUE-REQUEST FOR TRKORR.
* CONCATENATE SY-SYSID 'K*' INTO TRKORR.
  EXPORT MAINT_FLAG FROM 'P' TO MEMORY.
  SUBMIT RDDIT070 AND RETURN VIA SELECTION-SCREEN.
*                 WITH COMNAME   =  TRKORR
*                 WITH UNAME     =  SY-UNAME
*                 WITH STATUS    =  '<>RELE'
*                 WITH FUNCTION  =  'TRAN,CONS,CHEC'
*                 WITH KORRTEXT  =  ' '
*                 WITH TARSYST   =  ' '
*                 WITH DATUM     =  SY-DATUM
  IMPORT E070-TRKORR TO TRKORR FROM MEMORY.
  IF TRKORR  =  SPACE.
    GET PARAMETER ID 'KOR' FIELD TRKORR.
  ENDIF.
  IF TRKORR  =  SPACE.
    GET PARAMETER ID 'KOL' FIELD TRKORR.
  ENDIF.

***********************************************************************
* Flow
***********************************************************************

*****************************
*** Programmflow Screen I
*****************************


START-OF-SELECTION.

  FORMAT RESET.

  IF DNFLAG = 'X'.
    SET PF-STATUS 'DOWN'.
    PERFORM LOAD_CATTS.
    PERFORM WRITE_STAT.
    PERFORM WRITE_CATT USING SPACE.
  ELSEIF UPFLAG = 'X'.
    SET PF-STATUS 'UP  '.
    PERFORM UPLOAD.
    IF SY-SUBRC = 0.
      PERFORM WRITE_STAT.
      PERFORM WRITE_CATT USING 'X'.
    ENDIF.
  ELSEIF DELFLAG = 'X'.
    PERFORM LOAD_CATTS.
    SET PF-STATUS 'DEL '.
    PERFORM WRITE_STAT.
    PERFORM WRITE_CATT USING 'X'.
  ENDIF.


***************************
*** Programmflow Screen II
***************************

AT USER-COMMAND.
  IF SY-UCOMM = 'DOWN'.
    PERFORM PROTOKOLL USING 'DOWN'.
    PERFORM DOWNLOAD.
  ELSEIF SY-UCOMM = 'UP'.
    PERFORM PROTOKOLL USING 'UP  '.
    PERFORM SAVE.
  ELSEIF SY-UCOMM = 'DEL'.
    PERFORM PROTOKOLL USING 'DEL '.
    PERFORM DELETE.
  ENDIF.

***********************************************************************
* FORMS
***********************************************************************

*---------------------------------------------------------------------*
*       FORM LOAD_CATTS                                               *
*---------------------------------------------------------------------*

FORM LOAD_CATTS.
  DATA: LIN TYPE I.

  CLEAR: THEAD_LIN, TLINE_LIN.

* Alle Catts aus einem  nderungsauftrag ermitteln
* Auftrag/Aufgabe lesen
  IF TRKORR NE SPACE.
    CLEAR ABLNR.
    ABLNR-SIGN   = 'I'.
    ABLNR-OPTION = 'EQ'.
*   SELECT * FROM E071           "Schlechte Performance!
*     WHERE TRKORR = TRKORR
*     AND   PGMID  = 'R3TR'
*     AND   OBJECT = 'SCAT'
*     ORDER BY PRIMARY KEY.
    SELECT * FROM E071
      WHERE TRKORR = TRKORR
      ORDER BY PGMID.
      CHECK E071-PGMID  = 'R3TR'
      AND   E071-OBJECT = 'SCAT'.
      ABLNR-LOW = E071-OBJ_NAME.
      COLLECT ABLNR.
    ENDSELECT.
  ENDIF.

* Alle Catts aus Releasesequenz ermitteln

  IF NOT LRELEASE IS INITIAL .
    SELECT * FROM TNODE02_A WHERE
    LRELEASE IN LRELEASE
       ORDER BY LRELEASE.
      CLEAR ABLNR.
      ABLNR-SIGN = 'I'. ABLNR-OPTION = 'EQ'.
      ABLNR-LOW = TNODE02_A-TC_NAME.
      APPEND ABLNR.
    ENDSELECT.
  ENDIF.

* Alle Catts aus Datumssequenz ermitteln

  IF NOT LDATE IS INITIAL .
    SELECT * FROM TNODE02_A WHERE
       LDATE IN LDATE
       ORDER BY LDATE.
      CLEAR ABLNR.
      ABLNR-SIGN = 'I'. ABLNR-OPTION = 'EQ'.
      ABLNR-LOW = TNODE02_A-TC_NAME.
      APPEND ABLNR.
    ENDSELECT.
  ENDIF.

  IF DELFLAG = 'X'.
    SELECT * FROM TNODE02_A INTO TABLE ITNODE
       WHERE TC_NAME IN ABLNR
       ORDER BY PRIMARY KEY.
  ENDIF.

* Check ABLNR
  DESCRIBE TABLE ABLNR LINES LIN.
  IF LIN = 0.
    MESSAGE E899(5A) WITH 'Keine CATTs selektiert'(M01).
  ENDIF.

*** Sichern der initial selektierten Catts

  LOOP AT ABLNR.
    CLEAR ABLNR_SAVE.
    ABLNR_SAVE-SIGN = ABLNR-SIGN.
    ABLNR_SAVE-OPTION = ABLNR-OPTION.
    ABLNR_SAVE-LOW = ABLNR-LOW.
    ABLNR_SAVE-HIGH = ABLNR-HIGH.
    APPEND ABLNR_SAVE.
  ENDLOOP.

* Header auff llen
  IF DELFLAG = ' '.
    CLEAR HEAD.
    HEAD-SYSID = SY-SYSID.
    HEAD-MANDT = SY-MANDT.
    HEAD-UNAME = SY-UNAME.
    HEAD-DATUM = SY-DATUM.
    HEAD-UZEIT = SY-UZEIT.
    HEAD-TCODE = SY-TCODE.
    HEAD-REPID = SY-REPID.
    REC-TABNAME  = 'HEAD'. REC-DATA = HEAD. APPEND REC.

* CATF
    SELECT * FROM CATF INTO TABLE ICATF
*    where ( ( ablnr between ablnr-low and ablnr-high )  or
*            ablnr eq ablnr-low or ablnr eq ablnr-high  or
      WHERE ABLNR IN ABLNR
      ORDER BY PRIMARY KEY.

    CLEAR REC. REC-TABNAME = 'CATF'.
    LOOP AT ICATF. REC-DATA = ICATF. APPEND REC. ENDLOOP.

* Referierte CATTs ber cksichtigen

    CLEAR REF_ABLNR.
    REF_ABLNR-SIGN = 'I'. REF_ABLNR-OPTION = 'EQ'.

    CLEAR ABLNR.
    ABLNR-SIGN = 'I'. ABLNR-OPTION = 'EQ'.

* Reinkopieren der Refenrenzen
    INDEX = 0.

*   Abfrage in den Referenzlisten

    LOOP AT ICATF WHERE FKTC = 'REF'.
      INDEX = SY-TABIX.
      REF_NAME = ICATF-REFNR.
      READ TABLE ICATF WITH KEY ICATF-REFNR BINARY SEARCH.
      IF SY-SUBRC NE 0.
        SELECT * FROM CATF WHERE ABLNR = ICATF-REFNR.
          ICATF = CATF.
          APPEND ICATF.
        ENDSELECT.
      ENDIF.

*     Referenz schon in der Liste der Abl ufe vorhanden?

      SY-TABIX = INDEX.
      IF REF_NAME <> SPACE.
        READ TABLE ABLNR WITH KEY LOW = REF_NAME.
        IF SY-SUBRC NE 0.
          CLEAR ABLNR.
          ABLNR-SIGN = 'I'. ABLNR-OPTION = 'EQ'.
          ABLNR-LOW = REF_NAME.
          APPEND ABLNR.
        ENDIF.

*     Referenz schon in der Liste der Referenzen vorhanden?

        READ TABLE REF_ABLNR WITH KEY LOW = REF_NAME.
        IF SY-SUBRC > 2.
          CLEAR REF_ABLNR.
          REF_ABLNR-SIGN = 'I'. REF_ABLNR-OPTION = 'EQ'.
          REF_ABLNR-LOW = REF_NAME.
          APPEND REF_ABLNR.
        ENDIF.
      ENDIF.

*    read table itnode with key ref_name binary search.
*    if ( sy-subrc ne 0 )  and ( not ref_name is initial ) .
*      ref_ablnr-low = ref_name.
*      read table ref_ablnr with key ref_ablnr binary search.
*      if sy-subrc ne 0.
*        insert ref_ablnr index sy-tabix.
*      endif.
*    endif.

    ENDLOOP.

* CATF
    SELECT * FROM CATF INTO TABLE ICATF
*    where ( ( ablnr between ablnr-low and ablnr-high )  or
*            ablnr eq ablnr-low or ablnr eq ablnr-high  or
  WHERE ABLNR IN ABLNR
      ORDER BY PRIMARY KEY.
    CLEAR REC. REC-TABNAME = 'CATF'.
    LOOP AT ICATF. REC-DATA = ICATF. APPEND REC. ENDLOOP.

* CATP
    SELECT * FROM CATP INTO TABLE ICATP
*    where ( ( ablnr between ablnr-low and ablnr-high )  or
*            ablnr eq ablnr-low or ablnr eq ablnr-high  or
    WHERE ABLNR IN ABLNR
      ORDER BY PRIMARY KEY.
    CLEAR REC. REC-TABNAME = 'CATP'.
    LOOP AT ICATP. REC-DATA = ICATP. APPEND REC. ENDLOOP.

* Tnode02_a
    SELECT * FROM TNODE02_A INTO TABLE ITNODE
       WHERE TC_NAME IN ABLNR
       ORDER BY PRIMARY KEY.
    CLEAR REC. REC-TABNAME = 'TNODE02'.
    DATA l_wkreq(20) TYPE C.

    LOOP AT ITNODE.
      WRITE ITNODE-TWB_WKREQ TO l_wkreq UNIT ITNODE-TWB_WKUNIT.
      CONDENSE l_wkreq.
      CONCATENATE  ITNODE-TC_NAME
             ITNODE-FUSER
             ITNODE-FDATE
             ITNODE-FTIME
             ITNODE-FRELEASE
             ITNODE-LUSER
             ITNODE-LDATE
             ITNODE-LTIME
             ITNODE-LRELEASE
             ITNODE-TWB_TYP
             ITNODE-TWB_SYSTEM
             ITNODE-TWB_SYST_L
             ITNODE-TWB_RESP
             ITNODE-TWB_DISTL
             ITNODE-TWB_REFTC
             ITNODE-CLASS
             ITNODE-OBJID
             ITNODE-TWB_PRIO
             l_wkreq
             ITNODE-TWB_WKUNIT
             ITNODE-TWB_EUBOBJ
             ITNODE-TWB_EUTYPE
             ITNODE-TWB_EUOBJL
             ITNODE-TWB_EUOBJT
             ITNODE-TWB_DEVCLS
             ITNODE-TWB_FRANGE
             ITNODE-TWB_PRPE
             ITNODE-TWB_EDTX
             ITNODE-TWB_STATUS
             ITNODE-TWB_RELE
             ITNODE-TWB_LANGU
             ITNODE-TWB_DEP_S
             ITNODE-TWB_DEPV_S
             ITNODE-TWB_DEP_L
             ITNODE-TWB_DEPV_L
             ITNODE-TWB_DEP_C
             ITNODE-TWB_DEP_VC
             ITNODE-TWB_DEP_F
             ITNODE-TWB_DEP_VF
             ITNODE-TWB_DEP_P
             ITNODE-TWB_DEP_VP
             ITNODE-PRODUCT_S
             ITNODE-TWB_DEP_RF
             ITNODE-TWB_DEP_RT
             ITNODE-TWB_DEPRFT
             ITNODE-TWB_DEP_DB
             ITNODE-TWB_DEPVDB
             ITNODE-TWB_USE_A
             ITNODE-TWB_USE_P
             ITNODE-TWB_USE_H
             ITNODE-TWB_USE_E
             ITNODE-TWB_S_TXT
             ITNODE-DOC_ID
             ITNODE-PRODUCT
           INTO REC-DATA.
*      REC-DATA = ITNODE.
      APPEND REC.
    ENDLOOP.

    DESCRIBE TABLE ITNODE LINES LIN.
    IF LIN = 0.
      MESSAGE E899(5A) WITH ' Keine catts selektiert'(M01).
    ENDIF.

* Tnode02_at
    SELECT * FROM TNODE02_AT INTO TABLE ITNODEAT
       WHERE TC_NAME IN ABLNR
       ORDER BY PRIMARY KEY.
    CLEAR REC. REC-TABNAME = 'TNODE02_AT'.
    LOOP AT ITNODEAT. REC-DATA = ITNODEAT. APPEND REC. ENDLOOP.

* Tnode02_ac
    SELECT * FROM TNODE02_AC INTO TABLE ITNODEAC
       WHERE TC_NAME IN ABLNR
       ORDER BY PRIMARY KEY.
    CLEAR REC. REC-TABNAME = 'TNODE02_AC'.
    LOOP AT ITNODEAC. REC-DATA = ITNODEAC. APPEND REC. ENDLOOP.


* CATF
*  select * from catf into table icatf
*    where ( ( ablnr between ablnr-low and ablnr-high )  or
*            ablnr eq ablnr-low or ablnr eq ablnr-high  or
*            ablnr in ablnr )
*    order by primary key.
*  clear rec. rec-tabname = 'CATF'.
*  loop at icatf. rec-data = icatf. append rec. endloop.

* Referierte CATTs ber cksichtigen
*  refresh ref_ablnr.
*  clear ref_ablnr. ref_ablnr-sign = 'I'. ref_ablnr-option = 'EQ'.
*  loop at icatf
*    where fktc = 'REF'.
*    read table itnode with key icatf-refnr binary search.
*    if sy-subrc ne 0.
*      ref_ablnr-low = icatf-refnr.
*      read table ref_ablnr with key ref_ablnr binary search.
*      if sy-subrc ne 0.
*        insert ref_ablnr index sy-tabix.
*      endif.
*    endif.
*  endloop.


* CATG
    SELECT * FROM CATG INTO TABLE ICATG
      WHERE ABLNR IN ABLNR
      ORDER BY PRIMARY KEY.
    CLEAR REC. REC-TABNAME = 'CATG'.
    LOOP AT ICATG. REC-DATA = ICATG. APPEND REC. ENDLOOP.

* CATU
    SELECT * FROM CATU INTO TABLE ICATU
      WHERE ABLNR IN ABLNR
      ORDER BY PRIMARY KEY.
    CLEAR REC. REC-TABNAME = 'CATU'.
    LOOP AT ICATU. REC-DATA = ICATU. APPEND REC. ENDLOOP.

* CATV
    SELECT * FROM CATV INTO TABLE ICATV
      WHERE ABLNR IN ABLNR
      ORDER BY PRIMARY KEY.
    CLEAR REC. REC-TABNAME = 'CATV'.
    LOOP AT ICATV. REC-DATA = ICATV. APPEND REC. ENDLOOP.

* TADIR
    SELECT * FROM TADIR INTO TABLE ITADIR
      WHERE PGMID    = 'R3TR'
      AND   OBJECT   = 'SCAT'
      AND   OBJ_NAME IN ABLNR
      ORDER BY PRIMARY KEY.
    CLEAR REC. REC-TABNAME = 'TADIR'.
    LOOP AT ITADIR. REC-DATA = ITADIR. APPEND REC. ENDLOOP.

* Doku
    LOOP AT ITNODE.
*   concatenate 'CATE' icata-ablnr into object. "erst ab 3.0
      MOVE 'CATE' TO OBJECT.
      REPLACE SPACE WITH ITNODE-TC_NAME INTO OBJECT.

      CALL FUNCTION 'DOCU_INIT'
           EXPORTING
                ID     = 'HY'
                OBJECT = OBJECT
                TYP    = 'E'
                LANGU  = 'D'
           IMPORTING
                FOUND  = SY-SUBRC.

      IF SY-SUBRC = 0.
        CALL FUNCTION 'DOCU_READ'
             EXPORTING
                  ID       = 'HY'
                  OBJECT   = OBJECT
                  TYP      = 'E'
                  LANGU    = 'D'
                  VERSION  = VERSION   "0001"
             IMPORTING
                  HEAD     = THEAD
*               DOKTITLE = DSYST-DOKTITLE
             TABLES
                  LINE     = TLINE.

        IHEAD = THEAD. APPEND IHEAD.
        ILINE-TDOBJECT = THEAD-TDOBJECT.
        LOOP AT TLINE.
          MOVE-CORRESPONDING TLINE TO ILINE.
          ILINE-NAME = OBJECT.
          APPEND ILINE.
        ENDLOOP.

        SELECT SINGLE * FROM TADIR
          WHERE PGMID    = 'R3TR'
          AND   OBJECT   = 'DSYS'
          AND   OBJ_NAME = OBJECT.
        IF SY-SUBRC = 0.
          ITADIR = TADIR. APPEND ITADIR.
        CLEAR REC. REC-TABNAME = 'TADIR'. REC-DATA = ITADIR. APPEND REC.
        ENDIF.
      ENDIF.
    ENDLOOP.

    CLEAR REC. REC-TABNAME = 'THEAD'.
    LOOP AT IHEAD. REC-DATA = IHEAD. APPEND REC. ENDLOOP.
    CLEAR REC. REC-TABNAME = 'TLINE'.
    LOOP AT ILINE. REC-DATA = ILINE. APPEND REC. ENDLOOP.

  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM WRITE_STAT                                               *
*---------------------------------------------------------------------*
FORM WRITE_STAT.

  DATA: LEN TYPE I,
        LIN TYPE I.

  IF SY-UNAME = 'HAMED'.
    FORMAT COLOR COL_HEADING INTENSIFIED ON.
    WRITE: /(76) SY-ULINE.
    WRITE: / SY-VLINE NO-GAP,  (8) 'System',
             SY-VLINE NO-GAP,  (7) 'Mandant',
             SY-VLINE NO-GAP, (12) 'Benutzer',
             SY-VLINE NO-GAP, (10) 'Datum',
             SY-VLINE NO-GAP, (10) 'Uhrzeit',
             SY-VLINE NO-GAP,  (6) 'T-Code',
             SY-VLINE NO-GAP,  (8) 'Program', SY-VLINE NO-GAP.
    WRITE: /(76) SY-ULINE.
    FORMAT RESET.
    WRITE: / SY-VLINE NO-GAP,  (8) HEAD-SYSID,
             SY-VLINE NO-GAP,  (7) HEAD-MANDT,
             SY-VLINE NO-GAP, (12) HEAD-UNAME,
             SY-VLINE NO-GAP, (10) HEAD-DATUM DD/MM/YYYY,
             SY-VLINE NO-GAP, (10) HEAD-UZEIT,
             SY-VLINE NO-GAP,  (6) HEAD-TCODE,
             SY-VLINE NO-GAP,  (8) HEAD-REPID, SY-VLINE NO-GAP.
    WRITE: /(76) SY-ULINE.

    SKIP.
    WRITE: / 'Tabelle    L nge      Zeilen' COLOR COL_HEADING.

    DESCRIBE FIELD HEAD LENGTH LEN IN BYTE MODE.
    LIN = 1.
    WRITE: / 'HEAD ', LEN, LIN.

    DESCRIBE FIELD CATA LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATA LINES LIN.
    WRITE: / 'CATA ', LEN, LIN.

    DESCRIBE FIELD TNODE02_A LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ITNODE LINES LIN.
    WRITE: / 'Tnode ', LEN, LIN.

    DESCRIBE FIELD TNODE02_AC LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ITNODEAC LINES LIN.
    WRITE: / 'Tnode_AC ', LEN, LIN.

    DESCRIBE FIELD TNODE02_AT LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ITNODEAT LINES LIN.
    WRITE: / 'Tnode_AT ', LEN, LIN.

    DESCRIBE FIELD CATF LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATF LINES LIN.
    WRITE: / 'CATF ', LEN, LIN.

    DESCRIBE FIELD CATG LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATG LINES LIN.
    WRITE: / 'CATG ', LEN, LIN.

    DESCRIBE FIELD CATP LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATP LINES LIN.
    WRITE: / 'CATP ', LEN, LIN.

    DESCRIBE FIELD CATU LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATU LINES LIN.
    WRITE: / 'CATU ', LEN, LIN.

    DESCRIBE FIELD CATV LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATV LINES LIN.
    WRITE: / 'CATV ', LEN, LIN.

    DESCRIBE FIELD TADIR LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ITADIR LINES LIN.
    WRITE: / 'TADIR', LEN, LIN.

    DESCRIBE FIELD IHEAD LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE IHEAD LINES LIN.
    WRITE: / 'THEAD', LEN, LIN.

    DESCRIBE FIELD ILINE LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ILINE LINES LIN.
    WRITE: / 'TLINE', LEN, LIN.

    FORMAT INTENSIFIED ON.
    DESCRIBE FIELD REC-DATA LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE REC LINES LIN.
    WRITE: / 'REC  ', LEN, LIN.
  ENDIF.

  FORMAT RESET.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM DELETE                                                   *
*---------------------------------------------------------------------*
FORM DELETE.
  DATA: LFD_NR TYPE I.
  LFD_NR = 0.

  DO.
*   Listenzeile lesen
    CLEAR SEL.
    READ LINE SY-INDEX FIELD VALUE SEL.
    IF SY-SUBRC NE 0. EXIT. ENDIF.
    CHECK SEL = 'X'.

    READ TABLE ITNODE WITH KEY TC_NAME = HIDE_ABLNR.
    IF SY-SUBRC <> 0.
      EXIT.
    ENDIF.
    WRITE: / 'DELETING: ' , HIDE_ABLNR.

    MOVE 'CATE' TO OBJECT.
    REPLACE SPACE WITH HIDE_ABLNR INTO OBJECT.

*   CATT l schen
    DELETE FROM TNODE02_A WHERE TC_NAME = HIDE_ABLNR.
    MODIFY TNODE02_A.
    DELETE FROM TNODE02_AT WHERE TC_NAME = HIDE_ABLNR.
    MODIFY TNODE02_AT.
    DELETE FROM TNODE02_AC WHERE TC_NAME = HIDE_ABLNR.
    MODIFY TNODE02_AC.
    DELETE FROM CATF WHERE ABLNR = HIDE_ABLNR.
    MODIFY CATF.
    DELETE FROM CATG WHERE ABLNR = HIDE_ABLNR.
    MODIFY CATG.
    DELETE FROM CATP WHERE ABLNR = HIDE_ABLNR.
    MODIFY CATP.
    DELETE FROM CATU WHERE ABLNR = HIDE_ABLNR.
    MODIFY CATU.
    DELETE FROM CATV WHERE ABLNR = HIDE_ABLNR.
    MODIFY CATV.

    DELETE FROM TADIR
      WHERE PGMID    = 'R3TR'
      AND   OBJECT   = 'SCAT'
      AND   OBJ_NAME = HIDE_ABLNR.

    DELETE FROM TADIR
      WHERE PGMID    = 'R3TR'
      AND   OBJECT   = 'DSYS'
      AND   OBJ_NAME = OBJECT.
    MODIFY TADIR.
  ENDDO.

  CLEAR: ITNODE, ABLNR.

  WRITE: /10(30) '*'.
  WRITE: /10 'Deleted all selected Files'.
  WRITE: /10(30) '*'.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM DOWNLOAD                                                 *
*---------------------------------------------------------------------*
FORM DOWNLOAD.
  IF PCFLAG = 'X'.
*   Download auf Pr sentationsserver
    DATA l_fname TYPE STRING.

    l_fname = pcfile.
    CALL METHOD cl_gui_frontend_services=>gui_download
           EXPORTING
             FILENAME = l_fname
             FILETYPE = 'ASC'
           CHANGING
             DATA_TAB = rec[]
           EXCEPTIONS
             others = 4.

    FILENAME = PCFILE.
*    CALL FUNCTION 'DOWNLOAD'
*      EXPORTING
**       BIN_FILESIZE        = 1500     "Dateil nge bei Bin rdateien
*.
**       CODEPAGE            = ' '      "Codepage bei Ascii-Download
*.
*        FILENAME            = FILENAME "Name der Datei (Vorschlagswert
*.
*        FILETYPE            = FILETYPE "Dateityp (Ascii, Binaer, ...)
*.
*        ITEM                = 'CATTs'  " berschrift f r Datei-Dialog
*.
*        MODE                = ' '      "Schreibmode ( berschreiben, An
*.
**       WK1_N_FORMAT        = ' '
**       WK1_N_SIZE          = ' '
**       WK1_T_FORMAT        = ' '
**       WK1_T_SIZE          = ' '
*        FILEMASK_MASK       = '*.dat'  "Maske f r Dateiauswahl (z.B. '
*.
*        FILEMASK_TEXT       = 'CATTs'  "Maske f r Dateiauswahl (Erl ut
*.
*        FILETYPE_NO_CHANGE  = 'X'      "'x' verhindert  nderung des Da
*.
*        FILEMASK_ALL        = '*.dat'  "Dateimaske wie FB 'WS_FILENAME
*.
*        FILETYPE_NO_SHOW    = 'X'      "'x' verhinder Anzeige des Date
*.
*      IMPORTING
*        ACT_FILENAME        = FILENAME "Name der Datei (eingegebener W
*.
*        ACT_FILETYPE        = FILETYPE "Dateityp (eingegebener Wert)
*.
*        FILESIZE            = FILESIZE "Anzahl der  bertragenen Bytes
*.
**       CANCEL              =          "Wird gesetzt bei 'Abbrechen'
*.
*      TABLES
*        DATA_TAB            = REC      " bergabetabelle
*.
**       FIELDNAMES          =          "Feldnamen bei Filetype 'DBF'
*.
*      EXCEPTIONS
*          INVALID_FILESIZE    = 01
*          INVALID_TABLE_WIDTH = 02
*          INVALID_TYPE        = 03
*          NO_BATCH            = 04
*          UNKNOWN_ERROR       = 05.
    IF SY-SUBRC = 0.
      MESSAGE S899(5A)
        WITH 'Datei gesichert:'(M02) FILENAME FILESIZE 'Bytes'(M03).
    ENDIF.
  ELSEIF UXFLAG = 'X'.
*   Download auf Applikationsserver
    FILENAME = UXFILE.
    OPEN DATASET FILENAME FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      MESSAGE E899(5A) WITH 'Open'(M04) FILENAME 'fehlgeschlagen'(M05).
    ENDIF.

    LOOP AT REC.
      TRANSFER REC TO FILENAME.
    ENDLOOP.
    CLOSE DATASET FILENAME.
    MESSAGE S899(5A)
      WITH 'Datei gesichert:'(M02) FILENAME.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM UPLOAD                                                   *
*---------------------------------------------------------------------*
FORM UPLOAD.

  CLEAR:   ICATA, ITNODE, ITNODEAC, ITNODEAT, ICATF, ICATG, ICATU,
           ICATP, ICATV, ITADIR, REC.
  REFRESH: ICATA, ITNODE, ITNODEAC, ITNODEAT, ICATF, ICATG,
           ICATP, ICATU, ICATV, ITADIR, REC.

  DATA l_fname TYPE STRING.

  IF PCFLAG = 'X'.
*   Upload von Pr sentationsserver
    FILENAME = PCFILE.

  l_fname = pcfile.
  CALL METHOD cl_gui_frontend_services=>gui_upload
         EXPORTING
           filename = l_fname
           filetype = 'ASC'
         CHANGING
           data_tab = rec[]
         EXCEPTIONS
           others = 8.

*    CALL FUNCTION 'UPLOAD'
*       EXPORTING
**         CODEPAGE            = ' '      "Codepage bei Ascii-Download
*          FILENAME            = FILENAME "Name der
*Datei(Vorschlagswert)
*          FILETYPE            = FILETYPE "Dateityp (Ascii, Binaer, ...)
*          ITEM                = 'CATTs'" berschrift f r Datei-Dialog.
*          FILEMASK_MASK       = '*.dat'"Maske f r Dateiauswahl
*          FILEMASK_TEXT       = 'CATTs'"Maske f r Dateiauswahl
*          FILETYPE_NO_CHANGE  = 'X'    "'x' verhindert  nderung desTyp
*          FILEMASK_ALL        = '*.dat'"Dateimaske wie FB 'WS_FILENAME
*          FILETYPE_NO_SHOW    = 'X'    "'x' verhinder Anzeige des Date
*       IMPORTING
*          FILESIZE            = FILESIZE
**         CANCEL              =
*          ACT_FILENAME        = FILENAME
*          ACT_FILETYPE        = FILETYPE
*       TABLES
*          DATA_TAB            = REC
*       EXCEPTIONS
*          CONVERSION_ERROR    = 01
*          INVALID_TABLE_WIDTH = 02
*          INVALID_TYPE        = 03
*          NO_BATCH            = 04
*          UNKNOWN_ERROR       = 05.
    IF SY-SUBRC = 0.
      MESSAGE S899(5A)
        WITH 'Datei geladen:'(M06) FILENAME FILESIZE 'Bytes'(M03).
    ELSE.
      EXIT.
    ENDIF.
  ELSEIF UXFLAG = 'X'.
*   Upload von Applikationsserver
    FILENAME = UXFILE.
    OPEN DATASET FILENAME FOR INPUT IN TEXT MODE ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      MESSAGE E899(5A) WITH 'Open'(M04) FILENAME 'fehlgeschlagen'(M05).
    ENDIF.

    DO.
      READ DATASET FILENAME INTO REC.
      IF SY-SUBRC NE 0. EXIT. ENDIF.
      APPEND REC.
    ENDDO.
    CLOSE DATASET FILENAME.
    MESSAGE S899(5A)
      WITH 'Datei geladen:'(M06) FILENAME.
  ENDIF.

  LOOP AT REC.
    CASE REC-TABNAME.
      WHEN 'HEAD'.  HEAD   = REC-DATA.
      WHEN 'THEAD'. IHEAD  = REC-DATA. APPEND IHEAD.
      WHEN 'TLINE'. ILINE  = REC-DATA. APPEND ILINE.
      WHEN 'CATA'.  ICATA  = REC-DATA. APPEND ICATA.
      WHEN 'CATF'.  ICATF  = REC-DATA. APPEND ICATF.
      WHEN 'CATG'.  ICATG  = REC-DATA. APPEND ICATG.
      WHEN 'CATP'.  ICATP  = REC-DATA. APPEND ICATP.
      WHEN 'CATU'.  ICATU  = REC-DATA. APPEND ICATU.
      WHEN 'CATV'.  ICATV  = REC-DATA. APPEND ICATV.
      WHEN 'TADIR'. ITADIR = REC-DATA. APPEND ITADIR.
      WHEN 'TNODE02'.
        FIELD-SYMBOLS: <fs1>  TYPE X,
                       <fs2>  TYPE X.

        ASSIGN ITNODE TO <fs1> CASTING.
        ASSIGN REC-DATA TO <fs2> CASTING.
        <fs1> = <fs2>.
*        ITNODE = REC-DATA.
        APPEND ITNODE.

      WHEN 'TNODE02_AC'. ITNODEAC = REC-DATA. APPEND ITNODEAC.
      WHEN 'TNODE02_AT'. ITNODEAT = REC-DATA. APPEND ITNODEAT.
    ENDCASE.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM SAVE                                                     *
*---------------------------------------------------------------------*
FORM SAVE.
  DATA: LOC_VIEW_NAME LIKE  OCUS-TABLE, LOC_ACTION.

  DO.
*   Listenzeile lesen
    CLEAR SEL.
    READ LINE SY-INDEX FIELD VALUE SEL.
    IF SY-SUBRC NE 0. EXIT. ENDIF.
    CHECK SEL = 'X'.

*   Check: RESTAB notwendig? d.h. Pr fen ob der CATT-Ablauf gerade
*   ge ndert wird

*   Abfrage ob CATT-Lauf gearde aktiv oder ge ndert wird

    SELECT * FROM CATK WHERE SDAT = SY-DATUM.
      IF SY-SUBRC <> '0'.
        EXIT.
      ENDIF.
      SELECT * FROM CATL WHERE LVORN = CATK-LVORN AND
                               ABLNR = HIDE_ABLNR.
        IF SY-SUBRC = '0' AND CATL-EZEIT = '00:00:00'.
          WRITE: / HIDE_ABLNR,
    ' ist aktiv gerade und wurde nicht  bernommen. Bitte beenden!'(M07).
          CHECK SY-SUBRC EQ 0.
        ENDIF.
      ENDSELECT.
    ENDSELECT.


*    select * from catr up to 1 rows where ablnr  = hide_ablnr.
*      exit.
*    endselect.
*    if sy-subrc = 0.
*      write: / hide_ablnr,
*     'nicht gesichert. Zun chst RESTAB Tabelle catr aufrufen'(m07).
*    endif.
*    check sy-subrc ne 0.

*   Ablauf sperren

    LOC_ACTION = 'E'.
    LOC_VIEW_NAME = HIDE_ABLNR.

    CALL FUNCTION 'ENQUEUE_E_TWB_ATTR'
         EXPORTING
              TC_NAME          = LOC_VIEW_NAME
*              spras            = 'DE'
              ENQUEUE_MODE    = 'E'
         EXCEPTIONS
              FOREIGN_LOCK     = 1
              SYSTEM_FAILURE   = 2.

    CASE SY-SUBRC.
      WHEN '0'.
*        nop.
      WHEN '1'.
        WRITE: / HIDE_ABLNR,
         'ist durch einen anderen Modus gesperrt.'(M08).
        CHECK SY-SUBRC <> 1.
      WHEN '2'.
        WRITE: / HIDE_ABLNR,
          ' interner Systemfehler beim Sperrmechanismus.'(M11).
        CHECK SY-SUBRC <> 2.
      WHEN OTHERS.
        WRITE: / HIDE_ABLNR,
          ' Systemfehler beim Sperrmechanismus.'(M12).
        CHECK SY-SUBRC <> 0.
    ENDCASE.

*   Doku sperren
*   concatenate 'CATE' hide_ablnr into object. "erst ab 3.0
    MOVE 'CATE' TO OBJECT.
    REPLACE SPACE WITH HIDE_ABLNR INTO OBJECT.

    CALL FUNCTION 'ENQUEUE_ESDOC'
         EXPORTING
              ID             = 'HY'
              OBJECT         = OBJECT
              LANGU          = 'D'
              TYP            = 'E'
         EXCEPTIONS
              FOREIGN_LOCK   = 1
              SYSTEM_FAILURE = 2.
    IF SY-SUBRC NE 0.
      WRITE: / HIDE_ABLNR, 'Doku ist gesperrt'(M09).
    ENDIF.
    CHECK SY-SUBRC = 0.

    WRITE: / HIDE_ABLNR, 'wurde  bernommen'(M10).

*   CATT  bernehmen
    DELETE FROM TNODE02_A WHERE TC_NAME = ABLNR.
    LOOP AT ITNODE WHERE TC_NAME = HIDE_ABLNR.
      MOVE-CORRESPONDING ITNODE TO TNODE02_A.
      CLEAR TNODE02_A-TWB_WKREQ.
      INSERT TNODE02_A.
    ENDLOOP.

    DELETE FROM TNODE02_AT WHERE TC_NAME = ABLNR.
    LOOP AT ITNODEAT WHERE TC_NAME = HIDE_ABLNR.
      MOVE-CORRESPONDING ITNODEAT TO TNODE02_AT.
      INSERT TNODE02_AT.
    ENDLOOP.

    DELETE FROM TNODE02_AC WHERE TC_NAME = ABLNR.
    LOOP AT ITNODEAC WHERE TC_NAME = HIDE_ABLNR.
      MOVE-CORRESPONDING ITNODEAC TO TNODE02_AC.
      INSERT TNODE02_AC.
    ENDLOOP.

    DELETE FROM CATF WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATF WHERE ABLNR = HIDE_ABLNR.
      CATF = ICATF. INSERT CATF.
    ENDLOOP.

    DELETE FROM CATG WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATG WHERE ABLNR = HIDE_ABLNR.
      CATG = ICATG. INSERT CATG.
    ENDLOOP.

    DELETE FROM CATP WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATP WHERE ABLNR = HIDE_ABLNR.
      CATP = ICATP. INSERT CATP.
    ENDLOOP.

    DELETE FROM CATU WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATU WHERE ABLNR = HIDE_ABLNR.
      CATU = ICATU. INSERT CATU.
    ENDLOOP.

    DELETE FROM CATV WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATV WHERE ABLNR = HIDE_ABLNR.
      CATV = ICATV. INSERT CATV.
    ENDLOOP.

    DELETE FROM TADIR
      WHERE PGMID    = 'R3TR'
      AND   OBJECT   = 'SCAT'
      AND   OBJ_NAME = HIDE_ABLNR.
    LOOP AT ITADIR WHERE OBJECT = 'SCAT' AND OBJ_NAME = HIDE_ABLNR.
      TADIR = ITADIR. INSERT TADIR.
    ENDLOOP.

*   Doku  bernehmen
    CLEAR: THEAD, TLINE. REFRESH TLINE.

    LOOP AT IHEAD WHERE TDNAME = OBJECT.
      MOVE-CORRESPONDING IHEAD TO THEAD.
      APPEND THEAD.
    ENDLOOP.

    LOOP AT ILINE WHERE NAME = OBJECT.
      MOVE-CORRESPONDING ILINE TO TLINE. APPEND TLINE.
*      thead-tdobject = iline-name.
    ENDLOOP.

    CALL FUNCTION 'DOCU_UPDATE'
         EXPORTING
*             ACTCLASS      = ' '
              HEAD          = THEAD
*             NO_MASTERLANG = ' '
              STATE         = 'R'
              TYP           = 'E'
              VERSION       = VERSION
         TABLES
              LINE          = TLINE.

    DELETE FROM TADIR
      WHERE PGMID    = 'R3TR'
      AND   OBJECT   = 'DSYS'
      AND   OBJ_NAME = OBJECT.
    LOOP AT ITADIR WHERE OBJECT = 'DSYS' AND OBJ_NAME = OBJECT.
      TADIR = ITADIR. INSERT TADIR.
    ENDLOOP.

    LOC_ACTION = 'D'.
    LOC_VIEW_NAME =  HIDE_ABLNR.

    CALL FUNCTION 'DEQUEUE_E_TWB_ATTR'
         EXPORTING
              TC_NAME        = LOC_VIEW_NAME
              MODE_TNODE02_A = 'E'
         EXCEPTIONS
              FOREIGN_LOCK   = 1
              SYSTEM_FAILURE = 2.

    CASE SY-SUBRC.
      WHEN '0'.
*        nop.
      WHEN '1'.
        WRITE: / HIDE_ABLNR,
        'ist gesperrt. Bitte aus dem Editiermodus herausgehen! '(M08).
        CHECK SY-SUBRC = 1.
      WHEN '2'.
        WRITE: / HIDE_ABLNR, 'Systemfehler in Sperrtabelle '(M11).
        CHECK SY-SUBRC = 2.
      WHEN OTHERS.
        WRITE: / HIDE_ABLNR, 'sonstiger Systemfehler '(M12).
        CHECK SY-SUBRC <> 0.
    ENDCASE.


    CALL FUNCTION 'DEQUEUE_ESDOC'
         EXPORTING
              ID     = 'HY'
              OBJECT = OBJECT
              LANGU  = 'D'
              TYP    = 'E'.
*             DOKVERSION   = ' '
  ENDDO.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM WRITE_CATT                                               *
*---------------------------------------------------------------------*
FORM WRITE_CATT USING FLAG.
  DATA: NOTIN.

* Erste Zeile der Ausgabeliste der sel. CATTs

  SKIP.
  FORMAT COLOR COL_HEADING INTENSIFIED ON.
  WRITE: /(105) SY-ULINE.
  WRITE: / SY-VLINE,  (25) 'CATT'(040),
         SY-VLINE NO-GAP, (4) 'Bau.'(025) NO-GAP,
         SY-VLINE, (40) 'Text'(030),
         SY-VLINE, (12) 'Verantwortl.'(032),
         SY-VLINE, (10) ' nderung'(033),
         SY-VLINE.
  WRITE: /(105) SY-ULINE.

* Schleife der Ausgabeliste  ber sel. CATTs

  LOOP AT ITNODE.
    IF FLAG = 'X'.
      CLEAR TNODE02_A.
      SELECT SINGLE * FROM TNODE02_A WHERE TC_NAME = ITNODE-TC_NAME.
      IF SY-SUBRC <> '0'.
        NOTIN = '1'.
      ELSE.
        NOTIN = '0'.
      ENDIF.

*     Falls rekursiver/referierter CATT rauswerfen und in erster Liste
*     nicht ber cksichtigen
      IF DNFLAG <> 'X'.
        IF NOT ITNODE-TC_NAME IN ABLNR_SAVE.
          CONTINUE.
        ENDIF.
      ENDIF.
      SEL = 'X'.
    ENDIF.

*   Element positionieren
    CLEAR ITNODEAT.
    LOOP AT ITNODEAT WHERE TC_NAME = ITNODE-TC_NAME
                              AND SPRAS = SY-LANGU.
      EXIT.
    ENDLOOP.

    IF NOT ITNODE-TC_NAME IN ABLNR_SAVE.
      CONTINUE.
    ENDIF.

    FORMAT COLOR COL_POSITIVE INTENSIFIED OFF.
    HIDE_ABLNR = ITNODE-TC_NAME.
    WRITE: / SY-VLINE NO-GAP.

*   Alle Elemente in der Liste ausw hlbar markieren ausser Upload
    IF FLAG = 'X' AND UPFLAG <> 'X'.
      WRITE: SEL AS CHECKBOX NO-GAP.
    ELSEIF UPFLAG <> 'X'.
      SEL = 'X'.
      WRITE: SEL AS CHECKBOX INPUT OFF NO-GAP.
    ENDIF.

*   Alle Elemente in der Liste ausw hlbar markieren die beim Upload
*   NICHT schon im System liegen

    IF NOTIN = '1' AND UPFLAG = 'X'.
      SEL = 'X'.
      WRITE: SEL AS CHECKBOX NO-GAP.
    ELSEIF NOTIN = '0' AND UPFLAG = 'X'.
      SEL = ' '.
      WRITE: SEL AS CHECKBOX NO-GAP.
    ENDIF.

    WRITE:   ' ' COLOR OFF, (23) ITNODE-TC_NAME,
             SY-VLINE, (2) ITNODE-LRELEASE,
             SY-VLINE, (40) ITNODEAT-TWB_TITLE,
             SY-VLINE, (12) ITNODE-LUSER,
             SY-VLINE, (10) ITNODE-LDATE.
    WRITE: SY-VLINE.
    HIDE: HIDE_ABLNR.

*    if flag = 'X'.
*      format color col_negative intensified off.
*      select single * from tnode02_a where tc_name = itnode-tc_name.
*      if sy-subrc = 0.
*       ENDCASE.
*      else.
*        write: / sy-vline no-gap, (12) space color off no-gap,
*                 sy-vline,  (23) space,
*                 sy-vline, (40) space,
*                 sy-vline, (12) space,
*                 sy-vline, (10) space.
*       WRITE:   SY-VLINE,  (7) SPACE.
*      endif.
*      write: sy-vline.
*      hide: hide_ablnr.
*    endif.

  ENDLOOP.
  WRITE: /(105) SY-ULINE.

*** Referierte CATTs

  SEL = 'X'.
  LOOP AT REF_ABLNR.

*   Erste Zeile der Ausgabeliste der ref. CATTs
    AT FIRST.
      FORMAT COLOR COL_NEGATIVE INTENSIFIED ON.
      WRITE: / SY-VLINE NO-GAP, '  ' COLOR OFF, (23) SPACE,
               SY-VLINE,  (2) SPACE,
               SY-VLINE, (40) 'Davon referierte CATTs'(M11),
               SY-VLINE, (12) SPACE,
               SY-VLINE, (10) SPACE.
      WRITE: SY-VLINE.
    ENDAT.

*   Schleife  ber Ausgabeliste der ref. CATTs

    FORMAT COLOR COL_NEGATIVE INTENSIFIED OFF.
    CLEAR TNODE02_A.
    SELECT SINGLE * FROM TNODE02_A WHERE TC_NAME = REF_ABLNR-LOW.
    CLEAR TNODE02_AT.
    SELECT SINGLE * FROM TNODE02_AT
      WHERE TC_NAME = REF_ABLNR-LOW AND SPRAS = SY-LANGU.
    WRITE: / SY-VLINE NO-GAP, SEL AS CHECKBOX INPUT OFF NO-GAP,
            ' ' COLOR OFF, (23) REF_ABLNR-LOW,
            SY-VLINE,  (2) TNODE02_A-FRELEASE,
            SY-VLINE, (40) TNODE02_AT-TWB_TITLE,
            SY-VLINE, (12) TNODE02_A-LUSER,
            SY-VLINE, (10) TNODE02_A-LDATE.
    WRITE:   SY-VLINE.
    HIDE_ABLNR = REF_ABLNR-LOW.
    HIDE: HIDE_ABLNR.
    AT LAST.
      WRITE: /(105) SY-ULINE.
    ENDAT.
  ENDLOOP.

  CLEAR: HIDE_ABLNR, SEL.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM PROTOKOLL                                                *
*---------------------------------------------------------------------*
FORM PROTOKOLL USING CODE.
* data: prot_para like tkcallprot-parameter.
* clear prot_para.
* read table ablnr index 1.
* prot_para+00(04) = code.
* prot_para+05(12) = ablnr-low.
* prot_para+18(12) = trkorr.
* perform protokoll(rhttbzc1) using 'RHTTBZC7' prot_para.
ENDFORM.
