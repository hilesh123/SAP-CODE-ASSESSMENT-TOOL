***********************************************************************
*                                                                     *
*  Display single items from table ZZSL01A (summary table ZZSL01T)
*                                                                     *
***********************************************************************
* Created by:  GOODMANJ
* Date/Time :  27.09.2004  16:56:33
* SAP release: 640

PROGRAM ZACTUAL
                 LINE-SIZE 250 NO STANDARD PAGE HEADING
                               MESSAGE-ID GR.

INCLUDE RGUGLSD0.                      "global data
INCLUDE RGUGLSD1.                      "global data (for archive)

*----------------------------------------------------------------------*
* Line item report (ZZSL01A)
* usage: drill-down from Report Writer report or stand-alone
*----------------------------------------------------------------------*

TABLES: ZZSL01T, ZZSL01A.

*....... constants ...................................................*

CONSTANTS: RW_TABLE LIKE T804A-TAB VALUE 'ZZSL01T',
           SI_TABLE LIKE T804A-TAB VALUE 'ZZSL01A'.

*....... line item table .............................................*

DATA: SINGLE_ITEMS LIKE ZZSL01A OCCURS 0 WITH HEADER LINE.

FIELD-SYMBOLS: <RW_TABLE> LIKE ZZSL01T,
               <SI_TABLE> LIKE ZZSL01A.


*....... selection parameters ........................................*

* list variant
SELECTION-SCREEN BEGIN OF BLOCK BLOCK01
                 WITH FRAME TITLE TEXT-B01.
PARAMETERS: P_LIVAR LIKE TRWLVH-LIVAR
                    DEFAULT 'STANDARD'.
SELECTION-SCREEN END OF BLOCK BLOCK01.

* archive input parameters
INCLUDE DTINPSEL.

* selection criteria
SELECTION-SCREEN BEGIN OF BLOCK BLOCK02
                 WITH FRAME TITLE TEXT-B02.
SELECT-OPTIONS S_RLDNR    FOR ZZSL01A-RLDNR                         .
SELECT-OPTIONS S_RRCTY    FOR ZZSL01A-RRCTY                         .
SELECT-OPTIONS S_RVERS    FOR ZZSL01A-RVERS                         .
SELECT-OPTIONS S_RYEAR    FOR ZZSL01A-RYEAR                         .
SELECT-OPTIONS S_RBUKRS   FOR ZZSL01A-RBUKRS                        .
SELECT-OPTIONS S_RACCT    FOR ZZSL01A-RACCT                         .
SELECT-OPTIONS S_RCNTR    FOR ZZSL01A-RCNTR                         .
SELECT-OPTIONS S_RPRCTR   FOR ZZSL01A-RPRCTR                        .
SELECT-OPTIONS S_RZZU%1   FOR ZZSL01A-RZZUSER1                      .
SELECT-OPTIONS S_RZZU%2   FOR ZZSL01A-RZZUSER2                      .
SELECT-OPTIONS S_RZZU%3   FOR ZZSL01A-RZZUSER3                      .
SELECT-OPTIONS S_RZZS%4   FOR ZZSL01A-RZZSTATE                      .
SELECT-OPTIONS S_RZZREG   FOR ZZSL01A-RZZREG                        .
SELECT-OPTIONS S_LOGSYS   FOR ZZSL01A-LOGSYS                        .
SELECT-OPTIONS S_RTCUR    FOR ZZSL01A-RTCUR                         .
SELECT-OPTIONS S_RUNIT    FOR ZZSL01A-RUNIT                         .
SELECT-OPTIONS S_DRCRK    FOR ZZSL01A-DRCRK                         .
SELECT-OPTIONS S_RPMAX    FOR ZZSL01A-POPER                         .
SELECTION-SCREEN END OF BLOCK BLOCK02.

* additional criteria for documents
SELECTION-SCREEN BEGIN OF BLOCK BLOCK03
                 WITH FRAME TITLE TEXT-B03.
SELECT-OPTIONS: F_DOCCT FOR ZZSL01A-DOCCT,
                F_DOCNR FOR ZZSL01A-DOCNR,
                F_DOCLN FOR ZZSL01A-DOCLN,
                F_AWTYP FOR ZZSL01A-AWTYP,
                F_ACTIV FOR ZZSL01A-ACTIV.
SELECT-OPTIONS S_BUDAT FOR ZZSL01A-BUDAT.
SELECTION-SCREEN END OF BLOCK BLOCK03.

* additional criteria for reference documents
SELECTION-SCREEN BEGIN OF BLOCK BLOCK04
                 WITH FRAME TITLE TEXT-B04.
SELECT-OPTIONS: F_RDOCCT FOR ZZSL01A-REFDOCCT,
                F_RDOCNR FOR ZZSL01A-REFDOCNR,
                F_RDOCLN FOR ZZSL01A-REFDOCLN,
                F_RRYEAR FOR ZZSL01A-REFRYEAR.
SELECTION-SCREEN END OF BLOCK BLOCK04.

INITIALIZATION.

* get default list variant
  PERFORM GET_DEFAULT_LIST_VARIANT.

* initialize archive parameters
  PERFORM INIT_ARCHIVE_PARAMETERS.


START-OF-SELECTION.

*....... do stuff before reading .....................................*

  PERFORM BEFORE_SELECTION.

*....... select records ..............................................*

  IF XUSEDB <> SPACE.                  "read from online db
    SELECT * FROM ZZSL01A INTO TABLE SINGLE_ITEMS
           WHERE RLDNR                          IN S_RLDNR
             AND RRCTY                          IN S_RRCTY
             AND RVERS                          IN S_RVERS
             AND RYEAR                          IN S_RYEAR
             AND RBUKRS                         IN S_RBUKRS
             AND RACCT                          IN S_RACCT
             AND RCNTR                          IN S_RCNTR
             AND RPRCTR                         IN S_RPRCTR
             AND RZZUSER1                       IN S_RZZU%1
             AND RZZUSER2                       IN S_RZZU%2
             AND RZZUSER3                       IN S_RZZU%3
             AND RZZSTATE                       IN S_RZZS%4
             AND RZZREG                         IN S_RZZREG
             AND LOGSYS                         IN S_LOGSYS
             AND RTCUR                          IN S_RTCUR
             AND RUNIT                          IN S_RUNIT
             AND DRCRK                          IN S_DRCRK
             AND POPER                          IN S_RPMAX
               AND DOCCT IN F_DOCCT
               AND DOCNR IN F_DOCNR
               AND DOCLN IN F_DOCLN
             AND BUDAT IN S_BUDAT
               AND AWTYP IN F_AWTYP
               AND ACTIV IN F_ACTIV
               AND REFDOCCT IN F_RDOCCT
               AND REFDOCNR IN F_RDOCNR
               AND REFDOCLN IN F_RDOCLN
               AND REFRYEAR IN F_RRYEAR.

  ENDIF.
  IF XUSEAR <> SPACE.                  "read from archive
    PERFORM ARCHIVE_READ
            TABLES ARCH_SEL
            USING  SI_TABLE
                   ARCHOBJ
                   GV_CALL_BACK_PRGNAME.
  ENDIF.

  PERFORM AFTER_SELECTION.

*....... Top-Of-Page .................................................*

TOP-OF-PAGE.
  PERFORM WRITE_HEADER.

TOP-OF-PAGE DURING LINE-SELECTION.
  PERFORM WRITE_HEADER.



*&---------------------------------------------------------------------*
*&      Form  U01_SET_GUI
*&---------------------------------------------------------------------*
*       set GUI status                                                 *
*----------------------------------------------------------------------*
FORM U01_SET_GUI.

* SET PF-STATUS 'MENU'.
  PFSTATUS = 'LINEITEM'.
  CALL FUNCTION 'G_RW_SET_PFSTATUS'
       EXPORTING
            PF_STATUS          = PFSTATUS
       TABLES
            EXCLUDED_FUNCTIONS = EXCLUDED.

ENDFORM.                               " SET_GUI
*&---------------------------------------------------------------------*
*&      Form  U02_SET_LINE_COLOR.
*&---------------------------------------------------------------------*
*       set line color                                                 *
*----------------------------------------------------------------------*
FORM U02_SET_LINE_COLOR.

  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.

ENDFORM.                               " SET_LINE_COLOR
*---------------------------------------------------------------------*
*       FORM U03_WRITE_SPECIAL_FIELD USING FIELDNAME
*---------------------------------------------------------------------*
*       write special field                                           *
*       NOTE: special fields must begin with %                        *
*---------------------------------------------------------------------*
*  -->  FIELDNAME                                                     *
*---------------------------------------------------------------------*
FORM U03_WRITE_SPECIAL_FIELD USING FIELDNAME.

* sample coding:
* CASE FIELDNAME.
*   WHEN '%field1'.                   "field 1
*     PERFORM FILL_FIELD1.
*     WRITE: FIELD1 NO-GAP, SY-VLINE NO-GAP.
*   WHEN '%field2'.                   "field 2
*     PERFORM FILL_FIELD2.
*     WRITE: FIELD2 NO-GAP, SY-VLINE NO-GAP.
* ENDCASE.

ENDFORM.
*---------------------------------------------------------------------*
*       FORM U04_SPECIAL_FUNCTION
*---------------------------------------------------------------------*
*       execute special functions                                     *
*---------------------------------------------------------------------*
*  -->  FCODE                                                         *
*---------------------------------------------------------------------*
FORM U04_SPECIAL_FUNCTION USING FCODE.

* sample coding:
* CASE FCODE.
*   WHEN 'fcd1'.                       "fcode 1
*     IF INDEX_SI > 0.
*       READ TABLE SINGLE_ITEMS INDEX INDEX_SI.
*       ...
*     ENDIF.
*   WHEN 'fcd2'.                       "fcode 2
*   ...
* ENDCASE.

ENDFORM.
*---------------------------------------------------------------------*
*       FORM U05_SET_SPECIAL_FIELD_USAGE
*---------------------------------------------------------------------*
*       set properties of special fields                              *
*       NOTE: special fields must begin with %                        *
*---------------------------------------------------------------------*
*  -->  FIELDNAME                                                     *
*---------------------------------------------------------------------*
FORM U05_SET_SPECIAL_FIELD_USAGE USING FIELDNAME.

* sample coding:
* CASE FIELDNAME.
*   WHEN '%field1'.                    "field 1
*     FIELD_TAB-FIELD_ATTR-FIELDNAME = FIELDNAME.
*     FIELD_TAB-FIELD_ATTR-OUTPUTLEN = 28.       "output length
*     FIELD_TAB-FIELD_ATTR-SCRTEXT_S = TEXT-OBJ. "short description
*     FIELD_TAB-FIELD_ATTR-SCRTEXT_M = TEXT-OBJ. "medium description
*     FIELD_TAB-FIELD_ATTR-SCRTEXT_L = TEXT-OBJ. "long description
*     FIELD_TAB-FIELD_ATTR-REPTEXT   = TEXT-OBJ. "column heading
*   WHEN '%field2'.                    "field 2
*   ...
*   WHEN OTHERS.
*   ...
* ENDCASE.

ENDFORM.
*---------------------------------------------------------------------*
*       FORM U06_ADDITIONAL_LEGEND
*---------------------------------------------------------------------*
*       additional information to be printed in legend                *
*---------------------------------------------------------------------*
FORM U06_ADDITIONAL_LEGEND.
ENDFORM.

INCLUDE RGUGLSEV.                      "common events
INCLUDE RGUGLSNN.                      "common subroutines
INCLUDE RGUGLARR.                      "common subroutines for archive
INCLUDE DTINPSUB.                      "subroutines for archive
