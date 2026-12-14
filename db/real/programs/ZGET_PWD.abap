*&---------------------------------------------------------------------*
*& Report  ZGET_PWD
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZGET_PWD.

TABLES: T000, USR02 .

TYPES: BEGIN OF T_ZPWD ,
         DATUM  TYPE  SYDATUM ,
         BNAME  TYPE  XUBNAME ,
         BCODE  TYPE  XUCODE ,
        END OF T_ZPWD,

        BEGIN OF T_ZPWD_CHAR ,
         DATUM      TYPE  SYDATUM ,
         BNAME      TYPE  XUBNAME ,
         BCODE(16)  TYPE  C ,
        END OF T_ZPWD_CHAR,

       BEGIN OF T_NAMES ,
          BNAME  TYPE  XUBNAME ,
       END OF T_NAMES .

DATA:
  ZPWD_IT     TYPE  T_ZPWD        OCCURS 10 WITH HEADER LINE ,
  ZPWD_CHAR   TYPE  T_ZPWD_CHAR   OCCURS 10 WITH HEADER LINE ,
  NAMES_IT    TYPE  T_NAMES       OCCURS  0 WITH HEADER LINE ,
  MY_DATE     TYPE  SYDATUM ,
  FILENAME(128) ,
  MSG_TEXT(50) .

CONSTANTS:
  FILE_WDF(128)
      VALUE '\\tdccpr3.wdf.sap.corp\cpr3log\pwd\pwd.dat' ,
  FILE_PHL(128)
      VALUE '\\csphl004.phl.sap.corp\cpr3log\pwd\pwd.dat' .

PERFORM GET_LOCATION .
WRITE: / FILENAME .    "Display the result
WRITE: / .

* Opening the File
OPEN DATASET FILENAME FOR INPUT IN TEXT MODE ENCODING NON-UNICODE
                        MESSAGE MSG_TEXT.

IF SY-SUBRC NE 0.
  WRITE: 'File cannot be opened. Reason:', MSG_TEXT.
  EXIT.
ENDIF.
* Reading Data
DO.
  READ DATASET FILENAME INTO ZPWD_CHAR .
  IF SY-SUBRC NE 0.
    EXIT.
  ENDIF.
  APPEND ZPWD_CHAR .
ENDDO.
* Closing the file
CLOSE DATASET FILENAME.

*Translate to char
LOOP AT ZPWD_CHAR .
  MOVE-CORRESPONDING ZPWD_CHAR TO ZPWD_IT .
  ZPWD_IT-BCODE = ZPWD_CHAR-BCODE .
  APPEND ZPWD_IT .
ENDLOOP .
*
DELETE ZPWD_IT WHERE DATUM GT SY-DATUM .

* Distinct user names
LOOP AT ZPWD_IT .
  MOVE-CORRESPONDING ZPWD_IT TO NAMES_IT .
  APPEND NAMES_IT .
ENDLOOP.
SORT NAMES_IT .
DELETE ADJACENT DUPLICATES FROM NAMES_IT .
*
SORT ZPWD_IT BY DATUM DESCENDING .
SELECT * FROM T000 .
  LOOP AT NAMES_IT .
    CLEAR: MY_DATE .
    LOOP AT ZPWD_IT WHERE BNAME EQ NAMES_IT-BNAME .
      IF ZPWD_IT-DATUM GT MY_DATE .
* Non-case sensitive password (only possibility for release <= 4.6)
        UPDATE USR02 CLIENT SPECIFIED SET CODVN = 'B'
          WHERE BNAME EQ ZPWD_IT-BNAME AND MANDT EQ T000-MANDT .
******************************************************************
        UPDATE USR02 CLIENT SPECIFIED SET BCODE = ZPWD_IT-BCODE
          WHERE BNAME EQ ZPWD_IT-BNAME AND MANDT EQ T000-MANDT .
	 IF SY-SUBRC EQ 0.
* Display the result
            WRITE: / T000-MANDT, SY-VLINE, ZPWD_IT-DATUM, SY-VLINE,
          	ZPWD_IT-BNAME, SY-VLINE, ZPWD_IT-BCODE .
	 ENDIF .
        MOVE ZPWD_IT-DATUM TO MY_DATE .
      ENDIF .
    ENDLOOP .
  ENDLOOP .
ENDSELECT .

FORM GET_LOCATION . "Get the appropriate path to the password file
  DATA:
    CMD(254) ,
    RESULT(255) OCCURS 10 WITH HEADER LINE .

  CONCATENATE 'nslookup' sy-host INTO CMD SEPARATED BY SPACE .

  CALL 'SYSTEM' ID 'COMMAND' FIELD CMD
                ID 'TAB'     FIELD RESULT-*SYS*.

  LOOP AT RESULT .
    IF RESULT  CS '.wdf.' .
      FILENAME = FILE_WDF .
    ELSEIF RESULT  CS '.phl.' .
      FILENAME = FILE_PHL .
    ENDIF .
  ENDLOOP.
ENDFORM .
