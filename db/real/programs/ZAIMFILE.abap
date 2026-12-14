REPORT RAIMFILE MESSAGE-ID AP LINE-SIZE 80.

PARAMETERS: PA_KOKRS      LIKE IMPR-KOKRS OBLIGATORY.
SELECTION-SCREEN SKIP 1.
SELECTION-SCREEN BEGIN OF BLOCK IPG.
PARAMETERS: PA_PRNAM      LIKE IMTP-PRNAM OBLIGATORY,
            PA_GJAHR      LIKE IMTP-GJAHR OBLIGATORY.
SELECTION-SCREEN END   OF BLOCK IPG.
SELECTION-SCREEN SKIP 1.
PARAMETERS: PA_FILE       LIKE KONSPARAM-PCU40_FILE OBLIGATORY.

TABLES: IMTP, IMPR, T100, TKA01.

DATA:  UPD_IMPR           LIKE RIMPR OCCURS 0   WITH HEADER LINE.
DATA:  UPD_IMPU           LIKE RIMPU OCCURS 0   WITH HEADER LINE.

DATA: BEGIN OF OLD_IMPR OCCURS 100,
        LEVEL(2)  TYPE N,
        POST1     LIKE IMPU-POST1.
        INCLUDE   STRUCTURE IMPR.
DATA: END   OF OLD_IMPR.

DATA: BEGIN OF RELTAB OCCURS 0,
        LEVEL(2) TYPE N,
        POSID    LIKE IMPR-POSID,
        PARID    LIKE IMPR-POSID,
        LEFID    LIKE IMPR-POSID,
      END   OF RELTAB.

DATA: BEGIN OF POSTAB OCCURS 0,
        POSID LIKE IMPR-POSID,
      END   OF POSTAB.

DATA: HLP_LENGTH_IMPR     TYPE I,
      HLP_LAST_LEVEL(2)   TYPE N VALUE '00',
      HLP_DELTA_LEVEL(2)  TYPE N VALUE '00',
      HLP_POS_COUNT       TYPE I.


DATA: GD_FILE   LIKE RLGRAP-FILENAME,
      GD_FORMAT LIKE RLGRAP-FILETYPE VALUE 'DAT'.
*--------------------------------------------------------------------*

DATA l_fname TYPE STRING.

AT SELECTION-SCREEN ON PA_KOKRS.

*  KoKrs vorhanden?
   SELECT SINGLE * FROM TKA01
     WHERE KOKRS EQ PA_KOKRS.
   IF SY-SUBRC NE 0.
      MESSAGE E048 WITH PA_KOKRS.
   ENDIF.


AT SELECTION-SCREEN ON BLOCK IPG.

*  Programmdefinition zur Verf gung stellen.
*  Programm mu  bereits vorhanden sein.
   SELECT SINGLE * FROM IMTP
     WHERE PRNAM EQ PA_PRNAM
     AND   GJAHR EQ PA_GJAHR.
   IF SY-SUBRC NE 0.
      MESSAGE E003 WITH PA_PRNAM PA_GJAHR.
   ENDIF.

*----------------------------------------------------------------------*
*       AT SELECTION-SCREEN ON VALUE-REQUEST FOR PA_FILE
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR PA_FILE.

  CALL FUNCTION 'WS_FILENAME_GET'
       EXPORTING
*           DEF_FILENAME     = ' '
*           DEF_PATH         = ' '
            MASK             = ',*.*,*.*.'
            MODE             = 'O'
            TITLE            = TEXT-T01
       IMPORTING
            FILENAME         = PA_FILE
       EXCEPTIONS
            INV_WINSYS       = 1
            NO_BATCH         = 2
            SELECTION_CANCEL = 3
            SELECTION_ERROR  = 4
            OTHERS           = 5.

*--------------------------------------------------------------------*


START-OF-SELECTION.


* Programm sperren.
PERFORM ENQUEUE_PROGRAM(SAPLAIP2) USING PA_PRNAM PA_GJAHR.  "enq
*CALL FUNCTION 'AIPE_ENQUEUE_INVPROG'                        "enq
*     EXPORTING                                              "enq
*          I_PRNAM      = PA_PRNAM                           "enq
*          I_POSID      = ' '                                "enq
*          I_GJAHR      = PA_GJAHR                           "enq
*          I_FLG_SHARED = ' '                                "enq
*          I_MSG_TYPE   = 'E'.                               "enq

* Alle bereits vorhandenen POSIDs lesen,
* zwecks sp teren Vergleich mit bereits vorhandenen POSIDs.
SELECT POSID FROM IMPR
  INTO CORRESPONDING FIELDS OF TABLE POSTAB
  WHERE PRNAM EQ PA_PRNAM
  AND   GJAHR EQ PA_GJAHR.

* Satzl nge von IMPR merken.
DESCRIBE FIELD IMPR LENGTH HLP_LENGTH_IMPR IN BYTE MODE.

* Eingabedatei lesen.
GD_FILE = PA_FILE.

l_fname = pa_file.

CALL METHOD cl_gui_frontend_services=>gui_upload
       EXPORTING
         FILENAME = l_fname
         FILETYPE = 'ASC'
       CHANGING
         DATA_TAB = OLD_IMPR[]
       EXCEPTIONS
         others = 8.

*CALL FUNCTION 'WS_UPLOAD'
*     EXPORTING
*          FILENAME            = GD_FILE
*          FILETYPE            = GD_FORMAT
*     TABLES
*          DATA_TAB            = OLD_IMPR
*     EXCEPTIONS
*          CONVERSION_ERROR    = 1
*          INVALID_TABLE_WIDTH = 2
*          INVALID_TYPE        = 3
*          NO_BATCH            = 4
*          UNKNOWN_ERROR       = 5
*          FILE_OPEN_ERROR     = 6
*          FILE_READ_ERROR     = 7
*          OTHERS              = 8.

IF SY-SUBRC NE 0.
   CASE SY-SUBRC.
     WHEN 1.  MESSAGE A100 WITH SY-REPID 'FILE_CONVERSION_ERROR'.
     WHEN 2.  MESSAGE A100 WITH SY-REPID 'FILE_INVALID_TABLE_WIDTH'.
     WHEN 3.  MESSAGE A100 WITH SY-REPID 'FILE_INVALID_TYPE'.
     WHEN 4.  MESSAGE A100 WITH SY-REPID 'FILE_NO_BATCH'.
     WHEN 5.  MESSAGE A100 WITH SY-REPID 'FILE_UNKNOWN_ERROR'.
     WHEN 6.  MESSAGE A100 WITH SY-REPID 'FILE_OPEN_ERROR'.
     WHEN 7.  MESSAGE A100 WITH SY-REPID 'FILE_READ_ERROR'.
     WHEN 8.  MESSAGE A100 WITH SY-REPID 'FILE_ERROR'.
   ENDCASE.
ENDIF.


LOOP AT OLD_IMPR.

  HLP_POS_COUNT = HLP_POS_COUNT + 1.

* Level mu  numerisch sein.
  IF NOT OLD_IMPR-LEVEL CO '0123456789'.
     MESSAGE A100 WITH SY-REPID 'LEVEL_NOT_NUMERIC'.
  ENDIF.
* Level mu  > 0 sein.
  IF OLD_IMPR-LEVEL = '00'.
     MESSAGE A100 WITH SY-REPID 'LEVEL_EQ_ZERO'.
  ENDIF.
* Der erste Satz mu  die Top-Position enthalten.
  IF HLP_POS_COUNT  EQ 1    AND
     OLD_IMPR-LEVEL NE '01' .
     MESSAGE A100 WITH SY-REPID 'FIRST_RECORD_NOT_TOP_POSITION'.
  ENDIF.
* Weitere S tze d rfen keine Top-Position enthalten.
  IF HLP_POS_COUNT  > 1    AND
     OLD_IMPR-LEVEL = '01' .
     MESSAGE A100 WITH SY-REPID 'MORE_THAN_ONE_TOP_POSITION'.
  ENDIF.
* Level darf zum vorigen Level nie um mehr als 1 abweichen!
  IF OLD_IMPR-LEVEL > HLP_LAST_LEVEL.
     HLP_DELTA_LEVEL =  OLD_IMPR-LEVEL - HLP_LAST_LEVEL.
     IF HLP_DELTA_LEVEL > 1.
        MESSAGE A100 WITH SY-REPID 'INVALID_LEVEL_SEQUENCE'.
     ENDIF.
  ENDIF.
* IF HLP_LAST_LEVEL > OLD_IMPR-LEVEL.
*    HLP_DELTA_LEVEL = HLP_LAST_LEVEL - OLD_IMPR-LEVEL.
*    IF HLP_DELTA_LEVEL > 1.
*       MESSAGE A100 WITH SY-REPID 'INVALID_LEVEL_SEQUENCE'.
*    ENDIF.
* ENDIF.
*
  HLP_LAST_LEVEL = OLD_IMPR-LEVEL.

* Position aufbauen (bis auf Verwandschaftsbeziehungen).
  PERFORM CREATE_POSITION.

* RELTAB f r sp tere Ermittlung der Verwandschaftsbeziehungen.
  CLEAR RELTAB.
  RELTAB-LEVEL = OLD_IMPR-LEVEL.
  RELTAB-POSID = OLD_IMPR-POSID.
  APPEND RELTAB.

ENDLOOP.

* Verwandschftsbeziehungen nachtr glich aufbauen.
PERFORM COMPLETE_RELTAB.

* PARNRs und LEFNRs nachtr glich einarbeiten.
PERFORM CREATE_PARNR_LEFNR.

* Update.
PERFORM UPDATE_ALL.

* Check  bernommene Positionen.
PERFORM CHECK_POSITIONS.


END-OF-SELECTION.


*--------------------------------------------------------------------*


FORM CREATE_POSITION.

  DATA: L_NUMBER_SUBRC LIKE INRI-RETURNCODE,
        L_NUMBER(8)    TYPE N,
        L_SUBRC        LIKE SY-SUBRC,
        L_TABIX        LIKE SY-TABIX,
        L_IMPR         LIKE IMPR,
        L_OBJNR_TMP    LIKE IMZO-OBJNR.

* Neue Positions-IDs d rfen noch nicht vorhanden sein.
  READ TABLE POSTAB
       WITH KEY POSID = OLD_IMPR-POSID
       BINARY SEARCH.
  L_SUBRC = SY-SUBRC.
  L_TABIX = SY-TABIX.
*
  IF L_SUBRC EQ 0.
     MESSAGE A006 WITH PA_PRNAM OLD_IMPR-POSID PA_GJAHR.
  ELSE.
     POSTAB-POSID = OLD_IMPR-POSID.
     INSERT POSTAB INDEX L_TABIX.
  ENDIF.

  CLEAR UPD_IMPR.
* Altdaten-IMPR-Satz  bernehmen ...
  MOVE OLD_IMPR+42(HLP_LENGTH_IMPR) TO UPD_IMPR(HLP_LENGTH_IMPR).
* ... OBJNR/PARNR/LEFNR/POSNR werden jedoch ermittelt ...
  CLEAR: UPD_IMPR-OBJNR,
         UPD_IMPR-PARNR,
         UPD_IMPR-LEFNR.
  UPD_IMPR-ERNAM = SY-UNAME.
  UPD_IMPR-ERDAT = SY-DATUM.
*
  CALL FUNCTION 'NUMBER_GET_NEXT'
       EXPORTING
            NR_RANGE_NR             = '01'
            OBJECT                  = 'IM_POSNR'
       IMPORTING
            NUMBER                  = L_NUMBER
            RETURNCODE              = L_NUMBER_SUBRC
       EXCEPTIONS
            INTERVAL_NOT_FOUND      = 01
            NUMBER_RANGE_NOT_INTERN = 02
            OBJECT_NOT_FOUND        = 03
            QUANTITY_IS_0           = 04.
  IF SY-SUBRC NE 0.
     MESSAGE A119.
  ENDIF.
  UPD_IMPR-POSNR = L_NUMBER.
* ... KOKRS/PRNAM/GJAHR werden zwangsweise einheitlich gehalten.
  UPD_IMPR-KOKRS = PA_KOKRS.
  UPD_IMPR-PRNAM = PA_PRNAM.
  UPD_IMPR-GJAHR = PA_GJAHR.
*
  UPD_IMPR-UPDKZ = 'I'.
* Statusobjekt erzeugen.
  CALL FUNCTION 'AIP9_STATUS_INIT'
       EXPORTING
            I_PRART              = IMTP-PRART
       IMPORTING
            E_OBJNR_TMP          = L_OBJNR_TMP.
* Tempor re Objektnummer merken.
  UPD_IMPR-OBJNR_TMP = L_OBJNR_TMP.
* Zugeh rige IMPS-S tze erzeugen.
  CLEAR L_IMPR.
  MOVE UPD_IMPR(HLP_LENGTH_IMPR) TO L_IMPR.
  CALL FUNCTION 'AIPO_MEASURE_TYPES_INIT'
       EXPORTING
            I_OBJNR_TMP = L_OBJNR_TMP
            I_IMTP      = IMTP
            I_IMPR      = L_IMPR.
*  berhaupt Berechtigung zum Anlegen von Position vorhanden?
  CALL FUNCTION 'AIPA_AUTHORITY_CHECK_IP'
       EXPORTING
            I_OBTYP       = 'POS '
       "    I_AUTH_OBJECT =
            I_IMPR        = L_IMPR
            I_IMTP        = IMTP
            I_ACTVT       = '01'                 " Anlegen.
            I_MESSAGE     = 'A'
       EXCEPTIONS
            OTHERS        = 1.
*
  APPEND UPD_IMPR.

*
  CLEAR UPD_IMPU.
  UPD_IMPU-MANDT = SY-MANDT.
  UPD_IMPU-POSNR = L_NUMBER.
  UPD_IMPU-SPRAS = SY-LANGU.
  UPD_IMPU-POST1 = OLD_IMPR-POST1.
*
  UPD_IMPU-UPDKZ = 'I'.
*
  APPEND UPD_IMPU.

ENDFORM.


FORM COMPLETE_RELTAB.

* In der Tabelle STACK wird der Pfad bis (ausschlie lich)
* der aktuellen Position gehalten. Dazu geh ren also
* -  alle Vorg nger h herer Stufen,
* -  alle Vorg nger gleicher Stufe nach dem letzten Vorg nger
*    h herere Stufe bis vor die aktuelle Position.
  DATA: STACK LIKE RELTAB OCCURS 0 WITH HEADER LINE.

  DATA: L_TFILL     LIKE SY-TFILL.

  LOOP AT RELTAB.
    IF SY-TABIX > 1.
       IF     RELTAB-LEVEL > STACK-LEVEL.
*             STACK lesen.
              DESCRIBE TABLE STACK LINES L_TFILL.
              READ TABLE STACK INDEX L_TFILL.
*             RELTAB aktualisieren.
              RELTAB-PARID = STACK-POSID.
              RELTAB-LEFID = SPACE.
              MODIFY RELTAB.
*             STACK aktualisieren f r n chsten Durchlauf.
              STACK = RELTAB.
              APPEND STACK.
       ELSEIF RELTAB-LEVEL = STACK-LEVEL.
*             STACK lesen.
              DESCRIBE TABLE STACK LINES L_TFILL.
              READ TABLE STACK INDEX L_TFILL.
*             RELTAB aktualisieren.
              RELTAB-PARID = STACK-PARID.
              RELTAB-LEFID = STACK-POSID.
              MODIFY RELTAB.
*             STACK aktualisieren f r n chsten Durchlauf.
              STACK = RELTAB.
              APPEND STACK.
       ELSEIF RELTAB-LEVEL <  STACK-LEVEL.
*             STACK aktualisieren f r diesen Durchlauf.
              DELETE STACK
                WHERE LEVEL > RELTAB-LEVEL.
*             STACK lesen.
              DESCRIBE TABLE STACK LINES L_TFILL.
              READ TABLE STACK INDEX L_TFILL.
*             RELTAB aktualisieren.
              RELTAB-PARID = STACK-PARID.
              RELTAB-LEFID = STACK-POSID.
              MODIFY RELTAB.
*             STACK aktualisieren f r n chsten Durchlauf.
              STACK = RELTAB.
              APPEND STACK.
       ENDIF.
    ELSE.
*      STACK aktualisieren f r n chsten Durchlauf.
       STACK = RELTAB.
       APPEND STACK.
    ENDIF.
  ENDLOOP.

ENDFORM.


FORM CREATE_PARNR_LEFNR.

* Nachtr glich PARNR/LEFNR in UPD_IMPR setzen.

  DATA: BEGIN OF T_POSTAB OCCURS 0,
          POSID LIKE IMPR-POSID,
          POSNR LIKE IMPR-POSNR,
        END   OF T_POSTAB.

* Zun chst einmal Indextabelle zum finden POSID-->POSNR aufbauen.
  LOOP AT UPD_IMPR.
    MOVE: UPD_IMPR-POSID TO T_POSTAB-POSID,
          UPD_IMPR-POSNR TO T_POSTAB-POSNR.
    APPEND T_POSTAB.
  ENDLOOP.
*
  SORT T_POSTAB BY POSID.

  SORT RELTAB   BY POSID.

* PARNR/LEFNR nachtr glich setzen.
  LOOP AT UPD_IMPR.
    READ TABLE RELTAB
         WITH KEY POSID = UPD_IMPR-POSID
         BINARY SEARCH.
    IF NOT RELTAB-PARID IS INITIAL.
       READ TABLE T_POSTAB
            WITH KEY POSID = RELTAB-PARID
            BINARY SEARCH.
       IF SY-SUBRC NE 0.
          MESSAGE A100 WITH SY-REPID 'PARNR_NOT_FOUND'.
       ENDIF.
       UPD_IMPR-PARNR = T_POSTAB-POSNR.
    ENDIF.
    IF NOT RELTAB-LEFID IS INITIAL.
       READ TABLE T_POSTAB
            WITH KEY POSID = RELTAB-LEFID
            BINARY SEARCH.
       IF SY-SUBRC NE 0.
          MESSAGE A100 WITH SY-REPID 'LEFNR_NOT_FOUND'.
       ENDIF.
       UPD_IMPR-LEFNR = T_POSTAB-POSNR.
    ENDIF.
*
    MODIFY UPD_IMPR.
  ENDLOOP.

ENDFORM.


FORM UPDATE_ALL.

  CALL FUNCTION 'AIPU_POSITION_PREPARE_UPDATE'
       TABLES
            T_UPD_IMPR = UPD_IMPR
            T_UPD_IMPU = UPD_IMPU.
  "         T_UPD_IMPS =
  "         T_UPD_IMZO =
  "         T_UPD_IMZR =
  "    EXCEPTIONS
  "         OTHERS     = 1.

  CALL FUNCTION 'AIPU_POSITION_UPDATE' IN UPDATE TASK
       TABLES
            T_UPD_IMPR = UPD_IMPR
            T_UPD_IMPU = UPD_IMPU.
  "         T_UPD_IMPS =
  "         T_UPD_IMZO =
  "         T_UPD_IMZR =
  "    EXCEPTIONS
  "         OTHERS     = 1.

  COMMIT WORK AND WAIT.

ENDFORM.


FORM CHECK_POSITIONS.

  DATA: XBDCDATA        LIKE BDCDATA    OCCURS 0 WITH HEADER LINE.
  DATA: XMSGTAB         LIKE BDCMSGCOLL OCCURS 0 WITH HEADER LINE.

  DATA: L_PROT01(80)    TYPE C,
        L_PROT02(80)    TYPE C.
  DATA: L_TEXT(200)     TYPE C,
        L_FLG_ERROR(1)  TYPE C.

* Protokoll: Positionen wurden angelegt.
  MOVE TEXT-P01 TO L_PROT01(60).
  REPLACE '&' WITH PA_PRNAM INTO L_PROT01.
  REPLACE '&' WITH PA_GJAHR INTO L_PROT01.
  CONDENSE L_PROT01.
  SKIP 1.
  WRITE: /(80) L_PROT01     COLOR COL_POSITIVE.

  LOOP AT UPD_IMPR.
    REFRESH: XBDCDATA, XMSGTAB.
*   Position  ndern: Einstiegsbild wird  bersprungen
*   wegen SUPPRESS DIALOG im Call-Modus.
    SET PARAMETER ID 'IMT' FIELD UPD_IMPR-PRNAM.
    SET PARAMETER ID 'IMP' FIELD UPD_IMPR-POSID.
    SET PARAMETER ID 'GJR' FIELD UPD_IMPR-GJAHR.
*   Position  ndern: Detailbild.
    CLEAR XBDCDATA.
    XBDCDATA-PROGRAM  = 'SAPLAIP2'.
    XBDCDATA-DYNPRO   = '0600'.
    XBDCDATA-DYNBEGIN = 'X'.
    APPEND XBDCDATA.
*   Zur ck ==> Fehler werden angemeckert!
    CLEAR XBDCDATA.
    XBDCDATA-FNAM     = 'BDC_OKCODE'.
    XBDCDATA-FVAL     = '/3  '.
    APPEND XBDCDATA.
*   Test-Batch-Input.
    CALL TRANSACTION     'IM12' USING XBDCDATA
         MODE            'N'
         UPDATE          'S'
         MESSAGES INTO   XMSGTAB.
*   Meldungen aufgetreten?
    DESCRIBE TABLE XMSGTAB LINES SY-TFILL.
    IF SY-TFILL > 0.
       L_FLG_ERROR = 'X'.
*      Protokoll: Position fehlerhaft.
       MOVE TEXT-P02 TO L_PROT02(60).
       REPLACE '&' WITH UPD_IMPR-PRNAM INTO L_PROT02.
       REPLACE '&' WITH UPD_IMPR-POSID INTO L_PROT02.
       REPLACE '&' WITH UPD_IMPR-GJAHR INTO L_PROT02.
       CONDENSE L_PROT02.
       SKIP 1.
       WRITE: /(80) L_PROT02     COLOR COL_NEGATIVE INTENSIFIED OFF.
       LOOP AT XMSGTAB.
         SELECT SINGLE * FROM T100
           WHERE SPRSL EQ XMSGTAB-MSGSPRA
           AND   ARBGB EQ XMSGTAB-MSGID
           AND   MSGNR EQ XMSGTAB-MSGNR.
         CLEAR L_TEXT.
         MOVE T100-TEXT TO L_TEXT.
         REPLACE '&' WITH XMSGTAB-MSGV1 INTO L_TEXT.
         REPLACE '&' WITH XMSGTAB-MSGV2 INTO L_TEXT.
         REPLACE '&' WITH XMSGTAB-MSGV3 INTO L_TEXT.
         REPLACE '&' WITH XMSGTAB-MSGV4 INTO L_TEXT.
         CONDENSE L_TEXT.
         WRITE: / XMSGTAB-MSGTYP  COLOR COL_NORMAL INTENSIFIED ON,
                  XMSGTAB-MSGID   COLOR COL_NORMAL INTENSIFIED ON,
                  XMSGTAB-MSGNR   COLOR COL_NORMAL INTENSIFIED ON,
            (71)  L_TEXT          COLOR COL_NORMAL INTENSIFIED OFF.
       ENDLOOP.
    ENDIF.
  ENDLOOP.

* Fehler aufgetreten ...
  IF L_FLG_ERROR NE SPACE.
*    ... dann Nachbearbeitung n tig.
     SKIP 1.
     WRITE: /(80) TEXT-P03     COLOR COL_NEGATIVE.
  ENDIF.

ENDFORM.
