*&---------------------------------------------------------------------*
*& Report  ZBC425_FILL_TABLES                                          *
*&                                                                     *
*&---------------------------------------------------------------------*
*&   Fills or deletes tables SFLIGHT01 to SFLIGHT18
*&   Fills an existing append structure
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZBC425_FILL_TABLES MESSAGE-ID BCTRAIN.

*----------------------------------------------------------------------*
* Global Data Declarations
*----------------------------------------------------------------------*
*TABLES: sflight.

*DATA: flighttab LIKE sflight01 OCCURS 300 WITH HEADER LINE.
* replaced by:
TYPES: BEGIN OF FLIGHTTYPE,
         MANDT      LIKE SFLIGHT-MANDT,
         CARRID     LIKE SFLIGHT-CARRID,
         CONNID     LIKE SFLIGHT-CONNID,
         FLDATE     LIKE SFLIGHT-FLDATE,
         PRICE      LIKE SFLIGHT-PRICE,
         CURRENCY   LIKE SFLIGHT-CURRENCY,
         PLANETYPE  LIKE SFLIGHT-PLANETYPE,
         SEATSMAX   LIKE SFLIGHT-SEATSMAX,
         SEATSOCC   LIKE SFLIGHT-SEATSOCC,
         PAYMENTSUM LIKE SFLIGHT-PAYMENTSUM,
         MEAL       LIKE ZMEALPILOT-MEAL,
         PILOT      LIKE ZMEALPILOT-PILOT,
       END   OF FLIGHTTYPE.

DATA: FLIGHTTAB TYPE TABLE OF FLIGHTTYPE "Internal table, from which
                WITH HEADER LINE.      "database table shall be filled

*ATA: numtab(2) OCCURS 0 WITH HEADER LINE. "contains numbers of tables
DATA: TABNAMES LIKE DD02V-TABNAME OCCURS 0 WITH HEADER LINE.
                                             "contains names of tables

DATA: TABNAME LIKE DCOBJDEF-NAME,      "Name of table to be filled
      COUNTER TYPE I VALUE 1,          "Counter
      TABLENUMBER(2) TYPE N,           "Table Nr of table to be filled
      NO_APPEND,
      BEGIN OF PILOT OCCURS 8,
        NAME(20),
      END OF PILOT,
      BEGIN OF EATING OCCURS 8,
        MENU(30),
      END OF EATING.
FIELD-SYMBOLS: <F1>, <F2>.
SELECTION-SCREEN BEGIN OF BLOCK MODE WITH FRAME TITLE TEXT-001.
PARAMETERS: COPY RADIOBUTTON GROUP MODE,
            DELETE RADIOBUTTON GROUP MODE,
            APPEND RADIOBUTTON GROUP MODE.
SELECTION-SCREEN END OF BLOCK MODE.
SELECTION-SCREEN BEGIN OF BLOCK RANGE WITH FRAME TITLE TEXT-002.
PARAMETERS: FIRSTRAN(2) TYPE P DEFAULT '01' OBLIGATORY,
            LASTRAN(2)  TYPE P DEFAULT '18' OBLIGATORY.
SELECTION-SCREEN END OF BLOCK RANGE.
*----------------------------------------------------------------------*
***  AT SELECTION-SCREEN
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
  TABNAMES = 'SFLIGHT'.
  APPEND TABNAMES.
  IF LASTRAN > 18. LASTRAN = 18. ENDIF.
  IF FIRSTRAN > LASTRAN. FIRSTRAN = LASTRAN. ENDIF.
  TABLENUMBER = FIRSTRAN.
  WHILE TABLENUMBER <= LASTRAN.
    CONCATENATE 'SFLIGHT' TABLENUMBER INTO TABNAME.
    CALL FUNCTION 'DDIF_NAMETAB_GET'
         EXPORTING
              TABNAME   = TABNAME
*        IMPORTING
*             X030L_WA  =
*        TABLES
*             X031L_TAB =
         EXCEPTIONS
              NOT_FOUND = 1
              OTHERS    = 2.
    CASE SY-SUBRC.
      WHEN 1 OR 2.
        MESSAGE E017 WITH TABNAME.
    ENDCASE.
    TABNAMES = TABNAME.
    APPEND TABNAMES.
    TABLENUMBER = TABLENUMBER + 1.
  ENDWHILE.

*----------------------------------------------------------------------*
***  START-OF-SELECTION                                                *
*----------------------------------------------------------------------*
START-OF-SELECTION.
*break kaura.
  IF APPEND NE 'X'.                    "Delete, Insert if necessary
*Delete all entries in Tables SFLIGHT01 to SFLIGHT18
    TABLENUMBER = FIRSTRAN.
    WHILE TABLENUMBER <= LASTRAN.
      CONCATENATE 'SFLIGHT' TABLENUMBER INTO TABNAME.
      DELETE FROM (TABNAME) WHERE CARRID LIKE '%'.
      IF SY-SUBRC = 0.
        WRITE: / SY-DBCNT, TEXT-003, TABNAME, TEXT-004.
      ELSE.
        WRITE: / TEXT-008, TABNAME.
      ENDIF.
      TABLENUMBER = TABLENUMBER + 1.
    ENDWHILE.
    SKIP.
    WRITE: TEXT-005.
    ULINE.
    SKIP.

*Fill Tables SFLIGHT01 to SFLIGHT18 with contents of SFLIGHT
    IF COPY = 'X'.                     "only in copy mode
      SELECT * FROM SFLIGHT
               INTO CORRESPONDING FIELDS OF TABLE FLIGHTTAB.

      TABLENUMBER = FIRSTRAN.
      WHILE TABLENUMBER <= LASTRAN.
        CONCATENATE 'SFLIGHT' TABLENUMBER INTO TABNAME.
        INSERT (TABNAME) FROM TABLE FLIGHTTAB.
        IF SY-SUBRC = 0.
          WRITE: / SY-DBCNT, TEXT-003, TABNAME, TEXT-006.
        ELSE.
          WRITE: / TEXT-009, TABNAME, TEXT-010.
        ENDIF.
        TABLENUMBER = TABLENUMBER + 1.
      ENDWHILE.
      SKIP.
      WRITE: / TEXT-007.
    ENDIF.

* Fill the append structure with data
*----------------------------------------------------------------------*
* 4.0B:
* Here major changes shall take place to protect the program
* of failure.
*----------------------------------------------------------------------*
  ELSE.                                "Insert for Appends
*   PERFORM fill_tabnames CHANGING tabnames[].
    PERFORM CHECK_APPENDS CHANGING TABNAMES[].
    PERFORM FILL.                      "fills meal and pilottable
*
* Ab hier neue Routine einbauen mit 'loop at tabnames' etc.
* wenns geht, Namen der Append-Spalten assignen
*
*   tablenumber = firstran.
*   WHILE tablenumber <= lastran.
*     CONCATENATE 'SFLIGHT' tablenumber INTO tabname.
* new:
    LOOP AT TABNAMES.
      SELECT * FROM (TABNAMES) INTO TABLE FLIGHTTAB.
      ASSIGN COMPONENT 11 OF STRUCTURE FLIGHTTAB TO <F1>.
      ASSIGN COMPONENT 12 OF STRUCTURE FLIGHTTAB TO <F2>.

      IF SY-SUBRC <> 0.
        NO_APPEND = 'X'.
      ENDIF.

      LOOP AT FLIGHTTAB.
        READ TABLE PILOT INDEX COUNTER.
        <F1> = PILOT-NAME.
        READ TABLE EATING INDEX COUNTER.
        <F2> = EATING-MENU.
        MODIFY FLIGHTTAB.
        COUNTER = COUNTER + 1.
        IF COUNTER = 9.
          COUNTER = 1.
        ENDIF.
        MODIFY FLIGHTTAB.
      ENDLOOP.

      UPDATE (TABNAMES) FROM TABLE FLIGHTTAB.
      IF SY-SUBRC = 0 AND NO_APPEND IS INITIAL.
        WRITE: / SY-DBCNT, TEXT-011, TABNAME, TEXT-006.
      ELSE.
        WRITE: / TEXT-009, TABNAME, TEXT-010.
      ENDIF.
*     tablenumber = tablenumber + 1.
    ENDLOOP.
*   ENDWHILE.
  ENDIF.

*---------------------------------------------------------------------*
*       FORM FILL                                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM FILL.
* fill internal tables MEAL and PILOT
*    pilot-name = 'Mr. Highfligh'.
  PILOT-NAME = 'Mr. Highfligh'(101).
  APPEND PILOT.
  PILOT-NAME = 'Mrs. Deepbreath'(102).
  APPEND PILOT.
  PILOT-NAME = 'Mr. Supersonic'(103).
  APPEND PILOT.
  PILOT-NAME = 'Mr. Concorde'(104).
  APPEND PILOT.
  PILOT-NAME = 'Mr. Magicair'(105).
  APPEND PILOT.
  PILOT-NAME = 'Mrs. Boeing'(106).
  APPEND PILOT.
  PILOT-NAME = 'Mr. Masterflight'(107).
  APPEND PILOT.
  PILOT-NAME = 'Mrs. Airsurf'(108).
  APPEND PILOT.

  EATING-MENU = 'Hamburger'(109).
  APPEND EATING.
  EATING-MENU = 'Chicken nuggets'(110).
  APPEND EATING.
  EATING-MENU = 'Dish in fish'(111).
  APPEND EATING.
  EATING-MENU = 'Vienna Schnitzel'(112).
  APPEND EATING.
  EATING-MENU = 'Russian eggs'(113).
  APPEND EATING.
  EATING-MENU = 'Nice surprise'(114).
  APPEND EATING.
  EATING-MENU = 'Flight duck'(115).
  APPEND EATING.
  EATING-MENU = 'Pasta bolognese'(116).
  APPEND EATING.
ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  CHECK_APPENDS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_NUMTAB[]  text                                             *
*----------------------------------------------------------------------*
FORM CHECK_APPENDS CHANGING VALUE(P_TABNAMES) LIKE TABNAMES[].

  DATA: WA_TABNAMES LIKE TABNAMES.     "Header line for p_tabnames
  DATA: APPEND_TAB LIKE TABLE OF DCAPPENDS "Table of existing appends
                   WITH HEADER LINE.   "for a specific SFLIGHT##
  DATA: LIN TYPE I.

  LOOP AT P_TABNAMES INTO WA_TABNAMES.
    CALL FUNCTION 'DDUT_APPENDS_GET'
         EXPORTING
              TABNAME       = WA_TABNAMES
*             STATE         = 'A'
         TABLES
              APPEND_TAB    = APPEND_TAB
         EXCEPTIONS
              ILLEGAL_INPUT = 1
              OTHERS        = 2.
    IF SY-SUBRC = 0.
      DESCRIBE TABLE APPEND_TAB LINES LIN.
      IF LIN = 0.
        DELETE P_TABNAMES.        "no append exists; append not filled
      ENDIF.
    ELSE.
      DELETE P_TABNAMES.       "another error occured; append not filled
    ENDIF.
  ENDLOOP.

ENDFORM.                               " CHECK_APPENDS
*&---------------------------------------------------------------------*
*&      Form  FILL_TABNAMES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_TABNAMES[]  text                                           *
*----------------------------------------------------------------------*
*FORM FILL_TABNAMES CHANGING VALUE(P_TABNAMES) LIKE TABNAMES[].
*
*  DATA: WA_TABNAMES LIKE TABNAMES.
*
*  CLEAR TABNAMES.
*  REFRESH TABNAMES.
*  WA_TABNAMES = 'SFLIGHT'.
*  APPEND WA_TABNAMES TO TABNAMES.
*  TABLENUMBER = FIRSTRAN.
*  WHILE TABLENUMBER < LASTRAN.
*    CONCATENATE 'SFLIGHT' TABLENUMBER INTO WA_TABNAMES.
*    APPEND WA_TABNAMES TO TABNAMES.
*    TABLENUMBER = TABLENUMBER + 1.
*  ENDWHILE.
*
*ENDFORM.                               " FILL_TABNAMES
