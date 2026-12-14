REPORT YZ_ZTIMECOP USING DATABASE PNP MESSAGE-ID PN
                NO STANDARD PAGE HEADING.

*----------------------------------------------------------------------*
* Tabellenblock
*----------------------------------------------------------------------*

TABLES: PA0007, PCL1, PCL2, TEVEN, PA2001.
TABLES: PERNR, PTPRG, PTPSP,
        T001P,
        T100,
        T246,
        T503,
        T508Z,
        T550A,
        T550S,
        T554T,
        T582S,
        THOLT,
        THOC,
        SCAL.

INFOTYPES: 0000,
           0001,
           0002,
           0007,
           2001 MODE N,                "Absences
           2002 MODE N,                "Attendance
           2003 MODE N,                "Substitution
           2004 MODE N,                "On-Call Duty
           2005 MODE N.                "Overtime

*----------------------------------------------------------------------*
* Selection screen f r Batchinput
*----------------------------------------------------------------------*

SELECTION-SCREEN BEGIN OF BLOCK BL01 WITH FRAME
                          TITLE TEXT-001.
SELECTION-SCREEN END OF BLOCK BL01.
SELECTION-SCREEN BEGIN OF BLOCK BL02 WITH FRAME
                          TITLE TEXT-002.
PARAMETERS: TRANS RADIOBUTTON GROUP RB01,
            BATCH RADIOBUTTON GROUP RB01,
            TEST  RADIOBUTTON GROUP RB01 default 'X'.

SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS overw as checkbox.
SELECTION-SCREEN COMMENT (79) COMM1234 for field overw.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
selection-screen comment 4(60) COMM5678.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK BL02.
SELECTION-SCREEN BEGIN OF BLOCK BL03 WITH FRAME
                          TITLE TEXT-003.
PARAMETERS: GROUP(12) TYPE C DEFAULT 'IT2011',
                                       " Gruppenname der Mappe
            USER(12) TYPE C DEFAULT SY-UNAME.
SELECTION-SCREEN END OF BLOCK BL03.
SELECTION-SCREEN BEGIN OF BLOCK BL04 WITH FRAME
                          TITLE TEXT-004.
PARAMETERS: ERROR RADIOBUTTON GROUP RB02,
            BOPEN RADIOBUTTON GROUP RB02,
            DARK  RADIOBUTTON GROUP RB02.
SELECTION-SCREEN END OF BLOCK BL04.


*----------------------------------------------------------------------*
* Datenblock f r  Zeitwirtschaft PSP
*----------------------------------------------------------------------*
INCLUDE MPZDAT02.
INCLUDE FP51TPRT.

DATA: BEGIN OF PSP OCCURS 100.
        INCLUDE STRUCTURE PC2BA.
DATA: END OF PSP.

DATA: $EDIT-NAME(23).
DATA: $RET-CODE LIKE SY-SUBRC.
DATA: RET_CD LIKE SY-SUBRC.
DATA: RET_CD2 LIKE SY-SUBRC.

DATA: BEGIN OF HD OCCURS 100,
      PERNR LIKE PERNR-PERNR,
      NAME(40),
      DATE(10),
      HIDDEN_DATE LIKE PN-BEGDA,
      KURZT LIKE T246-KURZT,
      TPROG LIKE PSP-TPROG,
      VARIA LIKE PSP-VARIA,
      VTART LIKE P2003-VTART,
      MOTPR LIKE PSP-MOTPR,
      SOBEG(8),
      SOEND(8),
      SOLLZ(5),
      FTKLA LIKE PSP-FTKLA,
      TAGTY LIKE PSP-TAGTY,
      ZMODN LIKE PSP-ZMODN,
      MOFID LIKE PTPRG-MOFID,
      MENGE(2),
      END OF HD.

DATA: BEGIN OF ERT OCCURS 20.
        INCLUDE STRUCTURE HRERROR.
DATA: END OF ERT.
DATA: ERROR_BEGDA(10).
DATA: ERROR_ENDDA(10).

DATA: BEGIN OF ERRORTEXTS OCCURS 100,
      TEXT(100),
      END OF ERRORTEXTS.

DATA: WOTNR TYPE I,
      CDATUM TYPE D,
      PACK TYPE P.

DATA: DATUM_VMC(10).
DATA: DIW_WOTNR.
DATA: INFOTYPETEXT(5).
DATA: SUBSTITUTION_TYPE(4).
DATA: COUNTER(2) TYPE P.               "temp. field for HD-MENGE
DATA: TABIX TYPE I VALUE 0.            "for P0007 list or single screen
DATA: ENTRIES TYPE I VALUE 0.          "avoid pushbuttons if value 0
DATA: NUMBER TYPE I VALUE 0.           "no. of pernos selected -> I050
DATA: ERROR_MESSAGE(50).               "concatenate for T100
data: bdc_open_flag.                   "Flag

*----------------------------------------------------------------------*
* CONSTANTS
*----------------------------------------------------------------------*
constants: true value '1',
           false value '0'.

*----------------------------------------------------------------------*
* Datenblock f r  Batchinput
*----------------------------------------------------------------------*

DATA: BEGIN OF SELTAB OCCURS 0,
        SIGN(1) VALUE 'I',
        OPTION(2) VALUE 'EQ',
        LOW LIKE PA0007-PERNR,
        HIGH LIKE PA0007-PERNR,
      END OF SELTAB.

DATA: BEGIN OF I2001 OCCURS 0.
        INCLUDE STRUCTURE PA2001.
DATA: END OF I2001.

DATA: BEGIN OF I2011 OCCURS 0.
        INCLUDE STRUCTURE P2011.
DATA: END OF I2011.

DATA: BEGIN OF ITEVEN OCCURS 0.
        INCLUDE STRUCTURE TEVEN.
DATA: END OF ITEVEN.


DATA: BEGIN OF RECORD OCCURS 1,
        DATA(660),
      END OF RECORD.

DATA BEGIN OF BDCDATA OCCURS 100.
        INCLUDE STRUCTURE BDCDATA.
DATA END OF BDCDATA.

DATA BEGIN OF MESSTAB OCCURS 10.
        INCLUDE STRUCTURE BDCMSGCOLL.
DATA END OF MESSTAB.

DATA: BDCTYPE VALUE ' '.               " M = Batch-Input-Mappe anlegen
" T = Transaktion aufrufen
DATA: DMODE TYPE C VALUE  'A'.         "  Anzeigemodus
" 'A' = Alle Bilder anzeigen
" 'E' = Nur Fehler anzeigen
" 'N' = nichts anzeigen
DATA: FILENAME LIKE RLGRAP-FILENAME,
      FILETYPE LIKE RLGRAP-FILETYPE VALUE 'ASC',
      FILESIZE TYPE I.

CONSTANTS: PLUS VALUE '+',
           MINUS VALUE '-'.
DATA: SIGN VALUE '+'.
DATA: ANSWER, RCODE.

INITIALIZATION.
  move 'Generelles  berschreiben bereits existierender Zeitereignisse?'
       to comm1234.
  move '... ansonsten erfolgt im Dialog eine Einzelabfrage!'
       to comm5678.
  PNPTIMED = 'M'.

AT SELECTION-SCREEN.
*  DESCRIBE TABLE PNPPERNR LINES SY-TFILL.
* if pernr is initial.
*  IF SY-TFILL EQ 0.
*    CALL FUNCTION 'POPUP_WITH_WARNING'
*         EXPORTING
*              TEXTLINE1 = 'Bitte Personalnummer eingeben'.
*    STOP.
*  ELSEIF SY-TFILL EQ 1.
*    READ TABLE PNPPERNR INDEX 1.
*    IF NOT PNPPERNR-HIGH IS INITIAL.
*      CALL FUNCTION 'POPUP_WITH_WARNING'
*           EXPORTING
*                TEXTLINE1 = 'Bitte nur eine Personalnummer eingeben'.
*      STOP.
*    ENDIF.
*  ELSEIF SY-TFILL GT 1.
*    CALL FUNCTION 'POPUP_WITH_WARNING'
*         EXPORTING
*              TEXTLINE1 = 'Bitte nur eine Personalnummer eingeben'.
*    STOP.
* ENDIF.

START-OF-SELECTION.
  DESCRIBE TABLE PNPPERNR LINES SY-TFILL.
* if pernr is initial.
  IF SY-TFILL EQ 0.
    CALL FUNCTION 'POPUP_WITH_WARNING'
         EXPORTING
              TEXTLINE1 = 'Bitte Personalnummer eingeben'.
    exit.
  endif.

  IF BATCH EQ 'X'.
    BDCTYPE = 'M'.
  ENDIF.
  IF TRANS EQ 'X'.
    BDCTYPE = 'T'.
  ENDIF.
  IF BOPEN EQ 'X'.
    DMODE = 'A'.
  ENDIF.
  IF ERROR EQ 'X'.
    DMODE = 'E'.
  ENDIF.
  IF DARK EQ 'X'.
    DMODE = 'N'.
  ENDIF.

* Refresh der Tabellen
  clear: i2011, bdc_open_flag.
  refresh: i2011.


* if genpsp eq 'X'.
* perform read_pa0007.
*   submit rptpsh10 with pnppernr in seltab
*     via selection-screen and return.
* endif.
* check gonogo eq 'X'.
* perform upload.

GET PERNR.
  PERFORM READ_PA0007.
  PERFORM GENERATE_PSP.
  PERFORM FILL_I2001.
  PERFORM FILL_I2011.
  PERFORM CHECK_I2011_CONSISTENT.

END-OF-SELECTION.
* perform error_handle.


*  IF BDCTYPE EQ 'M'.
*    clear: bDC_open_flag.
*    describe table I2011 lines sy-tfill.
*    if sy-tfill > 0.
*      PERFORM BDC_OPEN.
*      bdc_open_flag = true.
*    endif.
*  ENDIF.

  PERFORM GENERATE_TIME_EVENTS.

  IF BDCTYPE EQ 'M'.
    if bdc_open_flag = true.
      PERFORM BDC_CLOSE.
    endif.
  ENDIF.

  skip.
  CALL FUNCTION 'HR_DISPLAY_ERROR_LIST'
    EXPORTING
      NO_POPUP               = 'X'
      NO_PRINT               = ' '
*     NO_IMG                 = ' '
*     NO_MSGNO               = 'X'
      LINESIZE               = '132'
*     LISTHEADER             = ' '
*     COLHEADER              = ' '
*     HIDEMSG                = ' '
*   TABLES
*     ERROR                  =
*   EXCEPTIONS
*     INVALID_LINESIZE       = 1
*     OTHERS                 = 2
            .
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  CALL FUNCTION 'HR_REFRESH_ERROR_LIST'.

*---------------------------------------------------------------------*
*       FORM READ_PA0007                                              *
*---------------------------------------------------------------------*
FORM READ_PA0007.

  clear: p0007.
  refresh: p0007.

* Lesen IT0007
  CALL FUNCTION 'HR_READ_INFOTYPE'
    EXPORTING
      TCLAS                 = 'A'
      PERNR                 = pernr-pernr
      INFTY                 = '0007'
      BEGDA                 = pn-begda
      ENDDA                 = pn-begda
*     BYPASS_BUFFER         = ' '
*   IMPORTING
*     subrc                 =
    TABLES
      INFTY_TAB             = p0007
*   EXCEPTIONS
*     INFTY_NOT_FOUND       = 1
*     OTHERS                = 2
            .
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.


  read table p0007 index 1.
  if sy-subrc ne '0' or p0007-zterf ne '1'.
    PERFORM error_handling USING pernr-pernr 'PN' '016'
                                 text-005
                                 text-006
                                 space space.
* Programm l uft nicht im Hintergrund
    if sy-batch is initial or sy-batch = space.
      CALL FUNCTION 'POPUP_WITH_WARNING'
           EXPORTING
* 'Personalnummer ohne Istzeiterfassung!'
                TEXTLINE1 = text-005
* 'Bitte Infotyp 0007 pflegen!'
                TEXTLINE2 = text-006.
    endif.
    reject.
  ENDIF.
ENDFORM.


*---------------------------------------------------------------------*
*       FORM FILL_I2001                                               *
*---------------------------------------------------------------------*
FORM FILL_I2001.
  DATA: PSP_BEGDA LIKE PSP-DATUM,
        PSP_ENDDA LIKE PSP-DATUM.
  READ TABLE HD INDEX 1.
  TRANSLATE HD-DATE USING '. '.
  CONDENSE HD-DATE NO-GAPS.
  PSP_BEGDA = HD-DATE+4(4).
  PSP_BEGDA+4(2) = HD-DATE+2(2).
  PSP_BEGDA+6(2) = HD-DATE(2).
  LOOP AT HD. ENDLOOP.
  TRANSLATE HD-DATE USING '. '.
  CONDENSE HD-DATE NO-GAPS.
  PSP_ENDDA = HD-DATE+4(4).
  PSP_ENDDA+4(2) = HD-DATE+2(2).
  PSP_ENDDA+6(2) = HD-DATE(2).
  SELECT * FROM PA2001 INTO TABLE I2001
                WHERE PERNR EQ HD-PERNR
                AND   BEGDA LE PSP_ENDDA
                AND   ENDDA GE PSP_BEGDA
                AND   ( AWART EQ '0100' OR AWART EQ '0200' ).
ENDFORM.



*---------------------------------------------------------------------*
*       FORM FILL_I2011                                               *
*---------------------------------------------------------------------*
FORM FILL_I2011.
  DATA: LDATE LIKE I2001-BEGDA,
        LTIME LIKE I2011-LTIME VALUE '000000',
        SOLL  LIKE I2011-LTIME VALUE '000000',
        SOLL2 LIKE I2011-LTIME VALUE '000000'.
  DATA: DATUM LIKE SY-DATUM.
* loop at hd where ftkla eq '0' and not sobeg is initial.
  LOOP AT HD WHERE NOT SOBEG IS INITIAL AND SOBEG NE '00:00   '
       AND SOEND NE '00:00   ' AND TAGTY NE '1'.
*   Kommen
    I2011-PERNR = HD-PERNR.
    I2011-LDATE(2) = HD-DATE(2).
    I2011-LDATE+2(2) = HD-DATE+3(2).
    I2011-LDATE+4(4) = HD-DATE+6(4).
    I2011-LTIME(2) = HD-SOBEG(2).
    I2011-LTIME+2(2) = HD-SOBEG+3(2).
    I2011-SATZA = 'P10'.
*   if i2011-ltime ne '000000'.
    LDATE = I2011-LDATE+4(4).
    LDATE+4(2) = I2011-LDATE+2(2).
    LDATE+6(2) = I2011-LDATE(2).
    LOOP AT I2001 WHERE BEGDA LE LDATE
                  AND   ENDDA GE LDATE.
      EXIT.
    ENDLOOP.
    IF SY-SUBRC EQ 0.
      CONTINUE.
    ENDIF.
    PERFORM RANDOM_TIME USING I2011-LTIME I2011-LTIME MINUS.
*   endif.
    LTIME = I2011-LTIME.
    APPEND I2011.
    CLEAR I2011-LTIME.
*   Gehen
    I2011-PERNR = HD-PERNR.
    I2011-LDATE(2) = HD-DATE(2).
    I2011-LDATE+2(2) = HD-DATE+3(2).
    I2011-LDATE+4(4) = HD-DATE+6(4).
    I2011-LTIME(2) = HD-SOEND(2).
    I2011-LTIME+2(2) = HD-SOEND+3(2).
*   if i2011-ltime ne '000000'.
    PERFORM RANDOM_TIME USING I2011-LTIME I2011-LTIME PLUS.
*   endif.
    I2011-SATZA = 'P20'.
* Nachtschicht?
    SOLL(2) = HD-SOLLZ(2).
    SOLL+2(2) = HD-SOLLZ+3(2).
    IF SOLL(1) EQ SPACE.
      SOLL(1) = '0'.
    ENDIF.
    CLEAR SOLL2.
    SOLL2 = SOLL2 + SOLL.
    IF LTIME LT '235959' AND I2011-LTIME GT '000000'
      AND I2011-LTIME LT SOLL2.
      CALL FUNCTION 'DATE_IN_FUTURE'
           EXPORTING
                ANZAHL_TAGE             = 1
*               import_datum            = record-data+120(10)
                IMPORT_DATUM            = HD-DATE
           IMPORTING
                EXPORT_DATUM_INT_FORMAT = DATUM.
      I2011-LDATE(2) = DATUM+6(2).
      I2011-LDATE+2(2) = DATUM+4(2).
      I2011-LDATE+4(4) = DATUM(4).
    ENDIF.
    APPEND I2011.
    CLEAR I2011-LTIME.
    CLEAR LTIME.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR_HANDLE                                             *
*---------------------------------------------------------------------*
FORM ERROR_HANDLE.
  CALL FUNCTION 'HR_GET_ERROR_LIST'
       TABLES
            ERROR      = ERT
            ERRORTEXTS = ERRORTEXTS
       EXCEPTIONS
            NO_ERRORS  = 1
            OTHERS     = 2.


  DESCRIBE TABLE HD LINES NUMBER.
  DESCRIBE TABLE ERT LINES SY-TFILL.
  IF NUMBER EQ 0 AND SY-TFILL EQ 0.
    MESSAGE  I050.
    STOP.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM GENERATE_TIME_EVENTS                                     *
*---------------------------------------------------------------------*
FORM GENERATE_TIME_EVENTS.
  CHECK TEST IS INITIAL.
  LOOP AT I2011.
    CHECK I2011-LTIME NE '000000'.
    PERFORM P2011_EXIST USING RCODE.
    check Rcode <> 'X'.
* BTCI-Mappe  ffnen
    IF BDCTYPE EQ 'M'.
      describe table I2011 lines sy-tfill.
      if bdc_open_flag <> true.
        if sy-tfill > 0.
          PERFORM BDC_OPEN.
          bdc_open_flag = true.
        endif.
      endif.
    ENDIF.


    CLEAR BDCDATA.
*    LOOP AT ITEVEN WHERE LDATE(4)   EQ I2011-LDATE+4(4)
*                   AND   LDATE+4(2) EQ I2011-LDATE+2(2)
*                   AND   LDATE+6(2) EQ I2011-LDATE(2)
*                   AND   SATZA EQ I2011-SATZA
*                   AND   STOKZ EQ SPACE.
*      EXIT.
*    ENDLOOP.
*    IF SY-SUBRC EQ 0.                  "L schen falls Satz vorhanden
*      TEVEN = ITEVEN.
*      READ TABLE TEVEN.
*      IF SY-SUBRC EQ 0.
*        DELETE TEVEN.
*      ENDIF.
*    ENDIF.
    PERFORM BDC_DYNPRO USING 'SAPMP50A' '1000'.
    PERFORM BDC_FIELDS USING 'RP50G-PERNR' I2011-PERNR.
    PERFORM BDC_FIELDS USING 'RP50G-CHOIC' '2011'.
    PERFORM BDC_FIELDS USING 'RP50G-BEGDA' I2011-LDATE.
    PERFORM BDC_FIELDS USING 'RP50G-ENDDA' I2011-LDATE.
    PERFORM BDC_FIELDS USING 'BDC_OKCODE'  '/05'.
    PERFORM BDC_DYNPRO USING 'MP200000' '2500'.
    PERFORM BDC_FIELDS USING 'P2011-LDATE' I2011-LDATE.
    PERFORM BDC_FIELDS USING 'P2011-LTIME' I2011-LTIME.
    PERFORM BDC_FIELDS USING 'P2011-SATZA' I2011-SATZA.
    PERFORM BDC_FIELDS USING 'BDC_OKCODE'  '/11'.
    PERFORM BDC_START.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM BDC_OPEN                                                 *
*---------------------------------------------------------------------*
FORM BDC_OPEN.
* if not update is initial.
*   message w016 with 'Batchinputmappe l scht vorhandene S tze'.
* endif.
  WRITE: / 'Create group'.

  CALL FUNCTION 'BDC_OPEN_GROUP'
       EXPORTING
            CLIENT   = SY-MANDT
            GROUP    = GROUP
            USER     = USER.
*           KEEP     = 'X'
*           HOLDDATE = SY-DATUM.

  WRITE: / 'BDC_OPEN_GROUP    rc ='(999), SY-SUBRC.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM BDC_DYNPRO                                               *
*---------------------------------------------------------------------*
*  -->  PROGRAM                                                       *
*  -->  DYNPRO                                                        *
*---------------------------------------------------------------------*
FORM BDC_DYNPRO USING PROGRAM DYNPRO.
  CLEAR BDCDATA.
  BDCDATA-PROGRAM  = PROGRAM.
  BDCDATA-DYNPRO   = DYNPRO.
  BDCDATA-DYNBEGIN = 'X'.
  APPEND BDCDATA. CLEAR BDCDATA.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM BDC_FIELDS                                               *
*---------------------------------------------------------------------*
*  -->  FNAM                                                          *
*  -->  FVAL                                                          *
*---------------------------------------------------------------------*
FORM BDC_FIELDS USING FNAM FVAL.
  CLEAR BDCDATA.
  BDCDATA-FNAM  = FNAM.
  BDCDATA-FVAL  = FVAL.
  APPEND BDCDATA. CLEAR BDCDATA.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM BDC_START                                                *
*---------------------------------------------------------------------*
FORM BDC_START.
  CASE BDCTYPE.
    WHEN 'M'.
      PERFORM BDC_INSERT.
    WHEN 'T'.
      PERFORM CALL_PA61.
  ENDCASE.
  CLEAR BDCDATA. REFRESH BDCDATA.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM BDC_INSERT                                               *
*---------------------------------------------------------------------*
FORM BDC_INSERT.
  CALL FUNCTION 'BDC_INSERT'
       EXPORTING
            TCODE     = 'PA61'
       TABLES
            DYNPROTAB = BDCDATA.
* WRITE: / 'BDC_INSERT        rc ='(999), SY-SUBRC.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM BDC_CLOSE                                                *
*---------------------------------------------------------------------*
FORM BDC_CLOSE.
  CALL FUNCTION 'BDC_CLOSE_GROUP'.

  WRITE: / 'BDC_CLOSE_GROUP   rc ='(999), SY-SUBRC.

ENDFORM.                               " End CREATE_GROUP

*---------------------------------------------------------------------*
*       FORM CALL_PA61                                                *
*---------------------------------------------------------------------*
FORM CALL_PA61.
  CALL TRANSACTION 'PA61'  USING BDCDATA  MODE DMODE
                           MESSAGES INTO MESSTAB.
  CLEAR BDCDATA. REFRESH BDCDATA.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM CHECK_I2011_CONSISTENT                                   *
*---------------------------------------------------------------------*
FORM CHECK_I2011_CONSISTENT.
  DATA: OUTDATE LIKE SY-DATUM.
  FORMAT COLOR COL_NORMAL.
  WRITE: / 'Folgende Zeitereignisse wurden f r Personalnummer',
            pernr-pernr,
            ' ermittelt:'.
  SKIP.
  DATA: OLD_SATZA LIKE I2011-SATZA.
  DATA: BEGIN OF ERRORS OCCURS 0,
          PERNR LIKE I2011-PERNR,
          LDATE LIKE I2011-LDATE,
          LTIME LIKE I2011-LTIME,
          SATZA LIKE I2011-SATZA,
        END OF ERRORS.
  LOOP AT I2011 where pernr = pernr-pernr.
    CHECK I2011-LTIME NE '000000'.
    IF I2011-SATZA EQ OLD_SATZA.
      MOVE-CORRESPONDING I2011 TO ERRORS.
      APPEND ERRORS.
    ENDIF.
    OLD_SATZA = I2011-SATZA.
    OUTDATE(4) = I2011-LDATE+4(4).
    OUTDATE+4(2) = I2011-LDATE+2(2).
    OUTDATE+6(2) = I2011-LDATE(2).
*   WRITE: / I2011-PERNR,
    WRITE: / OUTDATE DD/MM/YYYY,
             I2011-LTIME,
             I2011-SATZA.
    IF I2011-SATZA EQ 'P20'. SKIP. ENDIF.
    AT END OF PERNR. SKIP. ENDAT.
  ENDLOOP.

  SKIP 2.
  DESCRIBE TABLE ERRORS LINES SY-TABIX.
  CHECK SY-TABIX NE 0.
  SKIP.
  WRITE: / 'Folgende Zeitereignisse waren inkonsistent:'.
  SKIP.
  LOOP AT ERRORS.
    OUTDATE(4) = ERRORS-LDATE+4(4).
    OUTDATE+4(2) = ERRORS-LDATE+2(2).
    OUTDATE+6(2) = ERRORS-LDATE(2).
    WRITE: / ERRORS-PERNR,
             OUTDATE DD/MM/YYYY,
             ERRORS-LTIME,
             ERRORS-SATZA.
  ENDLOOP.
  STOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM RANDOM_TIME                                              *
*---------------------------------------------------------------------*
*  -->  TIME_INPUT                                                    *
*  <--  TIME_OUTPUT                                                   *
*---------------------------------------------------------------------*
FORM RANDOM_TIME USING TIME_INPUT TIME_OUTPUT SIGN.
  DATA: ZAHL LIKE  DATATYPE-INTEGER4.
  DO 5 TIMES.
    CALL FUNCTION 'RANDOM_I4'
         EXPORTING
              RND_MIN   = 0
              RND_MAX   = 1200
         IMPORTING
              RND_VALUE = ZAHL.
    CHECK SY-INDEX GT 4.
    IF SIGN EQ PLUS.
      TIME_OUTPUT = TIME_INPUT + ZAHL.
    ELSEIF SIGN EQ MINUS.
      TIME_OUTPUT = TIME_INPUT - ZAHL.
    ENDIF.
  ENDDO.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM P2011_EXIST                                              *
*---------------------------------------------------------------------*
*  <--  RCODE                                                         *
*---------------------------------------------------------------------*
FORM P2011_EXIST USING RCODE.
  DATA: BEGDA LIKE I2011-LDATE,
        ENDDA LIKE I2011-LDATE,
        datum1(10),
        datum2(10),
        textline1(70),
        textline2(70).

  clear: rcode,
         datum1,
         datum2.
  refresh: iteven.

*  READ TABLE I2011 INDEX 1.
  BEGDA(4) = I2011-LDATE+4(4).
  BEGDA+4(2) = I2011-LDATE+2(2).
  BEGDA+6(2) = I2011-LDATE+(2).
* LOOP AT I2011. ENDLOOP.
  ENDDA(4) = I2011-LDATE+4(4).
  ENDDA+4(2) = I2011-LDATE+2(2).
  ENDDA+6(2) = I2011-LDATE+(2).
* Stichtagsbezogene Abfrage ...
  SELECT * FROM TEVEN INTO TABLE ITEVEN
            WHERE PERNR EQ I2011-PERNR
            AND LDATE eq begda
            AND SATZA EQ I2011-SATZA
            AND STOKZ EQ SPACE.

  DESCRIBE TABLE ITEVEN LINES SY-TFILL.
  CHECK SY-TFILL GT 0.
* Dialog-Verarbeitung
  if sy-batch is initial or sy-batch = space.
* Kein generelles  berschreiben ... Einzelabfrage
    if overw <> 'X'.
      clear: textline1, textline2.
      WRITE begda DD/MM/YYYY to datum1.
      concatenate 'Es ist bereits ein Zeitereignisse Satzart'
                  i2011-satza 'zum' datum1 'vorhanden' into textline1
                   separated by space.
      textline2 = 'Zeitereignis  berschreiben?'.
      CALL FUNCTION 'POPUP_TO_CONFIRM_LOSS_OF_DATA'
           EXPORTING
                TITEL     = 'Update Infotyp 2011'
                textline1 = textline1
                TEXTLINE2 = textline2
           IMPORTING
                ANSWER    = ANSWER.

      IF ANSWER = 'N'.
        WRITE begda DD/MM/YYYY to datum1.
        PERFORM error_handling USING i2011-pernr 'PN' '016'
                             datum1
                             I2011-SATZA
* 'Es sind bereits Zeitereignisse vorhanden!'
                             text-007
* 'Die ermittelten Daten wurden nicht gebucht.'
                             text-008.
        rcode = 'X'.
      else.                    " ANSWER = Y
        perform delete_exist_P2011.
        clear: rcode.
      ENDIF.                   "ENDIF ... ANSWER = N
    else.                      "... generelles  berschreiben aktiv
      perform delete_exist_P2011.
      clear: rcode.
    endif.                     "ENDIF ... kein generelles  berschreiben
* Batch-Verarbeitung
  else.
* Kein generelles  berschreiben
    if overw <> 'X'.
      WRITE begda DD/MM/YYYY to datum1.
      PERFORM error_handling USING i2011-pernr 'PN' '016'
                            datum1
                            I2011-SATZA
* 'Es sind bereits Zeitereignisse vorhanden!'
                            text-007
* 'Die ermittelten Daten wurden nicht gebucht.'
                            text-008.
      rcode = 'X'.
    else.                      "... generelles  berschreiben aktiv
      clear: rcode.
    endif.                     "ENDIF ... kein generelles  berschreiben
  endif.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM GENERATE_PSP                                             *
*---------------------------------------------------------------------*
FORM GENERATE_PSP.
  COUNTER = '0'.
  CLEAR: HD.
  refresh: HD.
  HD-PERNR = PERNR-PERNR.
  RP-PROVIDE-FROM-LAST P0001 ' ' PN-BEGDA PN-ENDDA.
  IF PNP-SW-FOUND EQ '0'.
    WRITE PN-BEGDA DD/MM/YYYY TO ERROR_BEGDA.
    WRITE PN-ENDDA DD/MM/YYYY TO ERROR_ENDDA.
    CONCATENATE ERROR_BEGDA ERROR_ENDDA INTO ERROR_MESSAGE
                SEPARATED BY SPACE.
    PERFORM ERROR_HANDLING USING PERNR-PERNR space '111'
      'Org. Zuordnung'(I01) ERROR_MESSAGE SPACE SPACE.
    REJECT.
  ENDIF.
  RP-PROVIDE-FROM-LAST P0002 ' ' PN-BEGDA PN-ENDDA.
  IF PNP-SW-FOUND EQ '0'.
    WRITE PN-BEGDA DD/MM/YYYY TO ERROR_BEGDA.
    WRITE PN-ENDDA DD/MM/YYYY TO ERROR_ENDDA.
    CONCATENATE ERROR_BEGDA ERROR_ENDDA INTO ERROR_MESSAGE
                SEPARATED BY SPACE.
    PERFORM ERROR_HANDLING USING PERNR-PERNR space '111'
      'Daten zur Person'(I02) ERROR_MESSAGE SPACE SPACE.
    REJECT.
  ENDIF.
  RP-SET-NAME-FORMAT.
  RP-EDIT-NAME P0001 P0002 T001P-MOLGA SPACE.
  MOVE $EDIT-NAME TO HD-NAME.
  RP-READ-ALL-TIME-ITY PN-BEGDA PN-ENDDA.
  PERFORM BUILD_PSP.
  LOOP AT PSP.
    CLEAR HD-VTART.
    CLEAR COUNTER.
    RP-READ-T001P P0001-WERKS P0001-BTRTL SPACE.            "P30K099554
    MOVE T001P-MOFID TO HD-MOFID.                           "P30K099554
    PERFORM RE508Z USING T001P-MOSID.                       "P30K099554
    PERFORM EDIT_2001 USING PSP-DATUM.
    PERFORM EDIT_2002 USING PSP-DATUM.
    PERFORM EDIT_2003 USING PSP-DATUM.
    PERFORM EDIT_2004 USING PSP-DATUM.
    PERFORM EDIT_2005 USING PSP-DATUM.
    MOVE COUNTER TO HD-MENGE.
    PERFORM WOCHENTAG.
    PERFORM RE246 USING SY-LANGU WOTNR.
    MOVE T246-KURZT TO HD-KURZT.
    MOVE-CORRESPONDING PSP TO HD.
    MOVE PSP-DATUM TO HD-HIDDEN_DATE.
    WRITE PSP-DATUM DD/MM/YYYY TO HD-DATE.
    LOOP AT P2003 WHERE PERNR EQ PERNR-PERNR
                  AND   BEGDA LE PSP-DATUM
                  AND   ENDDA GE PSP-DATUM.
      IF NOT P2003-MOFID IS INITIAL.                        "P30K099554
        HD-MOFID = P2003-MOFID.                             "P30K099554
      ENDIF.                                                "P30K099554
      HD-VTART = P2003-VTART.
      IF P2003-BEGUZ CN '0 '.
        HD-TPROG = '****'.
      ENDIF.
      IF HD-TPROG NE '****'.
        PERFORM RE550A USING T508Z-MOTPR PSP-TPROG PSP-VARIA '01'
                             PSP-DATUM.
*       IF P0001-ABKRS EQ 'D1'.
        IF T550A-NOBEG =  '      '.
          WRITE T550A-SOBEG TO HD-SOBEG USING EDIT MASK '__:__'.
          WRITE T550A-SOEND TO HD-SOEND USING EDIT MASK '__:__'.
          WRITE PSP-STDAZ   TO HD-SOLLZ DECIMALS 2          "P30K107317
                            USING EDIT MASK  'RR__,__'.     "P30K107317
*       elseif p0001-abkrs eq 'D2'.
        ELSEIF T550A-NOBEG <> '      '.
          WRITE T550A-NOBEG TO HD-SOBEG USING EDIT MASK '__:__'.
          WRITE T550A-NOEND TO HD-SOEND USING EDIT MASK '__:__'.
          WRITE PSP-STDAZ   TO HD-SOLLZ DECIMALS 2          "P30K107317
                            USING EDIT MASK  'RR__,__'.     "P30K107317
        ELSE.
          WRITE T550A-NOBEG TO HD-SOBEG USING EDIT MASK '__:__'.
          WRITE T550A-NOEND TO HD-SOEND USING EDIT MASK '__:__'.
          WRITE PSP-STDAZ   TO HD-SOLLZ DECIMALS 2          "P30K107317
                            USING EDIT MASK  'RR__,__'.     "P30K107317
        ENDIF.
      ELSE.
        WRITE P2003-BEGUZ TO HD-SOBEG USING EDIT MASK '__:__'.
        WRITE P2003-ENDUZ TO HD-SOEND USING EDIT MASK '__:__'.
        WRITE P2003-STDAZ TO HD-SOLLZ DECIMALS 2
                           USING EDIT MASK  'RR__,__'.
      ENDIF.
    ENDLOOP.
    IF HD-TPROG NE '****'.
      PERFORM RE550A USING T508Z-MOTPR PSP-TPROG PSP-VARIA '01'
                           PSP-DATUM.
*     if p0001-abkrs eq 'D1'.
      IF T550A-NOBEG =  '      '.
        WRITE T550A-SOBEG TO HD-SOBEG USING EDIT MASK '__:__'.
        WRITE T550A-SOEND TO HD-SOEND USING EDIT MASK '__:__'.
        WRITE PSP-STDAZ   TO HD-SOLLZ DECIMALS 2            "P30K107317
                          USING EDIT MASK  'RR__,__'.       "P30K107317
*     elseif p0001-abkrs eq 'US'.
      ELSEIF T550A-NOBEG <> '      '.
        WRITE T550A-NOBEG TO HD-SOBEG USING EDIT MASK '__:__'.
        WRITE T550A-NOEND TO HD-SOEND USING EDIT MASK '__:__'.
        WRITE PSP-STDAZ   TO HD-SOLLZ DECIMALS 2            "P30K107317
                          USING EDIT MASK  'RR__,__'.       "P30K107317
      ENDIF.
    ELSE.
      WRITE P2003-BEGUZ TO HD-SOBEG USING EDIT MASK '__:__'.
      WRITE P2003-ENDUZ TO HD-SOEND USING EDIT MASK '__:__'.
      WRITE P2003-STDAZ TO HD-SOLLZ DECIMALS 2
                         USING EDIT MASK  'RR__,__'.
    ENDIF.
    APPEND HD.
  ENDLOOP.
ENDFORM.


*----------------------------------------------------------------------
*       FORM BUILD_PSP
*----------------------------------------------------------------------
FORM BUILD_PSP.
  CLEAR PTPRG.
  MOVE TASK020     TO PTPRG-OPKEN.
  MOVE PERNR-PERNR TO PTPRG-PERNR.
  CALL FUNCTION 'RP_BUILD_PSP'
       EXPORTING
            INPUT  = PTPRG
            BEGDA  = PN-BEGDA
            ENDDA  = PN-ENDDA
            ERROR  = '0'
       IMPORTING
            OUTPUT = PTPRG
       TABLES
            I550AN = I550AN
            I550AO = I550AO
            I550PN = I550PN
            I550PO = I550PO
            PP0000 = P0000
            PP0001 = P0001
            PP0002 = P0002
            PP0007 = P0007
            PP2001 = P2001
            PP2002 = P2002
            PP2003 = P2003
            PPSP   = PSP.
  PERFORM WRITE_FAULT.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM WRITE_FAULT                                              *
*---------------------------------------------------------------------*
FORM WRITE_FAULT.
  IF NOT ( PTPRG-RETCD IS INITIAL ).
    CALL FUNCTION 'RP_ZRETCD'
         EXPORTING
              MSGTY = 'F'
              PTPRG = PTPRG.
  ENDIF.
ENDFORM.




*---------------------------------------------------------------------*
*       Read ATAB-Tables                                              *
*---------------------------------------------------------------------*

*---------------------------------------------------------------------*
*       FORM RE246                                                    *
*---------------------------------------------------------------------*
FORM RE246  USING  RE_LANGU RE_WOTNR.
  CLEAR SY-SUBRC.
  CHECK T246-SPRSL NE RE_LANGU OR T246-WOTNR NE RE_WOTNR.
  CLEAR T246.
  SELECT SINGLE * FROM T246  WHERE SPRSL EQ RE_LANGU AND
                                   WOTNR EQ RE_WOTNR.
  IF SY-SUBRC NE 0.
    T246-SPRSL = RE_LANGU.
    T246-WOTNR = RE_WOTNR.
    CONCATENATE T246-SPRSL T246-WOTNR INTO ERROR_MESSAGE.
    PERFORM ERROR_HANDLING USING PERNR-PERNR space '020'
                                 ERROR_MESSAGE SPACE SPACE SPACE.
    CLEAR T246.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM RE508Z                                                   *
*---------------------------------------------------------------------*
*  -->  RE_MOSID                                                      *
*---------------------------------------------------------------------*
FORM RE508Z USING  RE_MOSID.
  CLEAR SY-SUBRC.
  CHECK T508Z-MOSID NE  RE_MOSID.
  SELECT SINGLE * FROM T508Z WHERE MOSID EQ  RE_MOSID.
  IF SY-SUBRC NE 0.
    T508Z-MOSID = RE_MOSID.
    MOVE T508Z-MOSID TO ERROR_MESSAGE.
    PERFORM ERROR_HANDLING USING PERNR-PERNR space '021'
                                 ERROR_MESSAGE SPACE SPACE SPACE.
    CLEAR T508Z.
    REJECT.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM RE550A                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  RE_MOTPR                                                      *
*  -->  RE_TPROG                                                      *
*  -->  RE_VARIA                                                      *
*  -->  RE_SEQNO                                                      *
*  -->  RE_ENDDA                                                      *
*---------------------------------------------------------------------*
FORM RE550A USING  RE_MOTPR RE_TPROG RE_VARIA RE_SEQNO RE_ENDDA.
  CHECK T550A-MOTPR NE  RE_MOTPR OR
        T550A-TPROG NE  RE_TPROG OR
        T550A-VARIA NE  RE_VARIA OR
        T550A-SEQNO NE  RE_SEQNO OR
        T550A-BEGDA GT  RE_ENDDA OR
        T550A-ENDDA LT  RE_ENDDA.
  SELECT        * FROM T550A WHERE MOTPR EQ  RE_MOTPR AND
                                   TPROG EQ  RE_TPROG AND
                                   VARIA EQ  RE_VARIA AND
                                   SEQNO EQ  RE_SEQNO AND
                                   BEGDA LE  RE_ENDDA AND
                                   ENDDA GE  RE_ENDDA.
    EXIT.
  ENDSELECT.
  IF SY-SUBRC NE 0.
    T550A-MOTPR = RE_MOTPR.
    T550A-TPROG = RE_TPROG.
    T550A-VARIA = RE_VARIA.
    T550A-SEQNO = RE_SEQNO.
    T550A-ENDDA = RE_ENDDA.
    CONCATENATE T550A-MOTPR T550A-TPROG T550A-VARIA T550A-SEQNO
                T550A-ENDDA INTO ERROR_MESSAGE.
    PERFORM ERROR_HANDLING USING PERNR-PERNR space '009'
                                 ERROR_MESSAGE SPACE SPACE SPACE.
    CLEAR T550A.
    REJECT.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM RE550S                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  RE_LANGU                                                      *
*  -->  RE_MOTPR                                                      *
*  -->  RE_TPROG                                                      *
*---------------------------------------------------------------------*
FORM RE550S USING  RE_LANGU   RE_MOTPR  RE_TPROG.
  CHECK T550S-SPRAS NE  RE_LANGU OR
        T550S-MOTPR NE  RE_MOTPR OR
        T550S-TPROG NE  RE_TPROG.
  SELECT SINGLE * FROM T550S WHERE SPRAS EQ  RE_LANGU AND
                                   MOTPR EQ  RE_MOTPR AND
                                   TPROG EQ  RE_TPROG.
  IF SY-SUBRC NE 0.
    T550S-SPRAS = RE_LANGU.
    T550S-MOTPR = RE_MOTPR.
    T550S-TPROG = RE_TPROG.
    CONCATENATE T550S-SPRAS  T550S-MOTPR T550S-TPROG
                INTO ERROR_MESSAGE.
    PERFORM ERROR_HANDLING USING PERNR-PERNR space '022'
                                 ERROR_MESSAGE SPACE SPACE SPACE.
    CLEAR T550S.
    REJECT.
  ENDIF.
ENDFORM.


*---------------------------------------------------------------------*
*       FORM RE582S                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  RE_SPRAS                                                      *
*  -->  RE_INFTY                                                      *
*  -->  RE_ITBLD                                                      *
*  <--  T582S-ITEXT                                                   *
*---------------------------------------------------------------------*
FORM RE582S USING  RE_SPRAS  RE_INFTY  RE_ITBLD.
  CHECK T582S-SPRSL NE  RE_SPRAS OR
        T582S-INFTY NE  RE_INFTY OR
        T582S-ITBLD NE  RE_ITBLD.
  SELECT SINGLE * FROM T582S WHERE SPRSL EQ  RE_SPRAS AND
                                   INFTY EQ  RE_INFTY AND
                                   ITBLD EQ  RE_ITBLD.
  IF SY-SUBRC NE 0.
    T582S-SPRSL = RE_SPRAS.
    T582S-INFTY = RE_INFTY.
    T582S-ITBLD = RE_ITBLD.
    CONCATENATE T582S-SPRSL  T582S-INFTY T582S-ITBLD
                INTO ERROR_MESSAGE.
    PERFORM ERROR_HANDLING USING PERNR-PERNR space '023'
                                 ERROR_MESSAGE SPACE SPACE SPACE.
    CLEAR T582S.
    REJECT.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM WOCHENTAG                                                *
*---------------------------------------------------------------------*
FORM WOCHENTAG.
  PACK = PSP-DATUM MOD 7.
  PACK = PACK + 6.
  WOTNR = PACK MOD 7.
  IF WOTNR EQ 0.
    WOTNR = 7.
  ENDIF.
ENDFORM.



*---------------------------------------------------------------------*
*       FORM EDIT_2001                                                *
*---------------------------------------------------------------------*
*       Read number of P2001 records for current day                  *
*---------------------------------------------------------------------*
FORM EDIT_2001 USING ED_DATUM.
  LOOP AT P2001 WHERE BEGDA LE ED_DATUM  AND
                      ENDDA GE ED_DATUM.
    COUNTER  = COUNTER + 1.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM EDIT_2002                                                *
*---------------------------------------------------------------------*
*       Read number of P2002 records for current day                  *
*---------------------------------------------------------------------*
FORM EDIT_2002 USING ED_DATUM.
  LOOP AT P2002 WHERE BEGDA LE ED_DATUM  AND
                      ENDDA GE ED_DATUM.
    COUNTER  = COUNTER + 1.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM EDIT_2003                                                *
*---------------------------------------------------------------------*
*       Read number of P2003 records for current day                  *
*---------------------------------------------------------------------*
FORM EDIT_2003 USING ED_DATUM.
  LOOP AT P2003 WHERE BEGDA LE ED_DATUM  AND
                      ENDDA GE ED_DATUM.
    COUNTER  = COUNTER + 1.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM EDIT_2004                                                *
*---------------------------------------------------------------------*
*       Read number of P2004 records for current day                  *
*---------------------------------------------------------------------*
FORM EDIT_2004 USING ED_DATUM.
  LOOP AT P2004 WHERE BEGDA LE ED_DATUM  AND
                      ENDDA GE ED_DATUM.
    COUNTER  = COUNTER + 1.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM EDIT_2005                                                *
*---------------------------------------------------------------------*
*       Read number of P2005 records for current day                  *
*---------------------------------------------------------------------*
FORM EDIT_2005 USING ED_DATUM.
  LOOP AT P2005 WHERE BEGDA LE ED_DATUM  AND
                      ENDDA GE ED_DATUM.
    COUNTER  = COUNTER + 1.
  ENDLOOP.
ENDFORM.

*----------------------------------------------------------------------*
*       Form  ERROR_HANDLING
*----------------------------------------------------------------------*
*       Fuellen der Fehlertabelle                                      *
*----------------------------------------------------------------------*
FORM ERROR_HANDLING USING PERNR ARBGB MSGNO MSGV1 MSGV2 MSGV3 MSGV4.
  if ARBGB is initial.
    CALL FUNCTION 'HR_APPEND_ERROR_LIST'
         EXPORTING
              PERNR  = PERNR
              ARBGB  = '72'
              MSGTY  = 'E'
              MSGNO  = MSGNO
              MSGV1  = MSGV1
              MSGV2  = MSGV2
              MSGV3  = MSGV3
              MSGV4  = MSGV4
         EXCEPTIONS
              OTHERS = 1.
  else.
    CALL FUNCTION 'HR_APPEND_ERROR_LIST'
         EXPORTING
              PERNR  = PERNR
              ARBGB  = ARBGB
              MSGTY  = 'E'
              MSGNO  = MSGNO
              MSGV1  = MSGV1
              MSGV2  = MSGV2
              MSGV3  = MSGV3
              MSGV4  = MSGV4
         EXCEPTIONS
              OTHERS = 1.

  endif.

ENDFORM.                               " ERROR_HANDLING

*&---------------------------------------------------------------------*
*&      Form  delete_exist_P2011
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM delete_exist_P2011.
* read table iteven index 1.
  loop at iteven.
*    LOOP AT ITEVEN WHERE LDATE(4)   EQ I2011-LDATE+4(4)
*                   AND   LDATE+4(2) EQ I2011-LDATE+2(2)
*                   AND   LDATE+6(2) EQ I2011-LDATE(2)
*                   AND   SATZA EQ I2011-SATZA
*                   AND   STOKZ EQ SPACE.
*      EXIT.
*    ENDLOOP.
    IF SY-SUBRC EQ 0.                  "L schen falls Satz vorhanden
      TEVEN = ITEVEN.
      READ TABLE TEVEN.
      IF SY-SUBRC EQ 0.
        DELETE TEVEN.
      ENDIF.
    ENDIF.
  endloop.
ENDFORM.                    " delete_exist_P2011
