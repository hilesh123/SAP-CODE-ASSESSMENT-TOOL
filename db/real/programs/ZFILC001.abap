***********************************************************************
*                                                                     *
*  Display single items from table FILCA (summary table FILCT)
*                                                                     *
***********************************************************************
* Created by:  LUEHMANN
* Date/Time :  10/08/1997  21:48:35
* SAP release: 31H

PROGRAM ZFILC001 LINE-SIZE 250 NO STANDARD PAGE HEADING
                               MESSAGE-ID GR.

INCLUDE RGUGLSD0.                      "global Data

*----------------------------------------------------------------------*
* Line item report (FILCA)
* usage: drill-down from Report Writer report or stand-alone
*----------------------------------------------------------------------*

TABLES: FILCT, FILCA.

*....... constants ...................................................*

CONSTANTS: RW_TABLE LIKE T804A-TAB VALUE 'FILCT',
           SI_TABLE LIKE T804A-TAB VALUE 'FILCA'.

*....... line item table .............................................*

DATA: SINGLE_ITEMS LIKE FILCA OCCURS 0 WITH HEADER LINE.

*IELD-SYMBOLS <RW_TABLE> LIKE FILCT.                          "P30K09253
FIELD-SYMBOLS: <RW_TABLE> LIKE FILCT,                         "P30K09253
               <SI_TABLE> LIKE FILCA.                         "P30K09253


*....... selection parameters ........................................*

* list variant
SELECTION-SCREEN BEGIN OF BLOCK BLOCK01
                 WITH FRAME TITLE TEXT-B01.
PARAMETERS: P_LIVAR LIKE TRWLVH-LIVAR
                    DEFAULT 'STANDARD'.
SELECTION-SCREEN END OF BLOCK BLOCK01.

* selection criteria
SELECTION-SCREEN BEGIN OF BLOCK BLOCK02
                 WITH FRAME TITLE TEXT-B02.
SELECT-OPTIONS S_RLDNR    FOR FILCA-RLDNR     .
SELECT-OPTIONS S_RRCTY    FOR FILCA-RRCTY     .
SELECT-OPTIONS S_RVERS    FOR FILCA-RVERS     .
SELECT-OPTIONS S_RYEAR    FOR FILCA-RYEAR     .
SELECT-OPTIONS S_RCOMP    FOR FILCA-RCOMP     .
SELECT-OPTIONS S_RACCT    FOR FILCA-RACCT     .
SELECT-OPTIONS S_RBUSA    FOR FILCA-RBUSA     .
SELECT-OPTIONS S_ROBU%1   FOR FILCA-ROBUKRS   .
SELECT-OPTIONS S_RLEVL    FOR FILCA-RLEVL     .
SELECT-OPTIONS S_DOCTY    FOR FILCA-DOCTY     .
SELECT-OPTIONS S_RSUBD    FOR FILCA-RSUBD     .
SELECT-OPTIONS S_RMVCT    FOR FILCA-RMVCT     .
SELECT-OPTIONS S_RYACQ    FOR FILCA-RYACQ     .
SELECT-OPTIONS S_RPACQ    FOR FILCA-RPACQ     .
SELECT-OPTIONS S_OCLNT    FOR FILCA-OCLNT     .
SELECT-OPTIONS S_ADFLD1   FOR FILCA-ADFLD1    .
SELECT-OPTIONS S_ADFLD2   FOR FILCA-ADFLD2    .
SELECT-OPTIONS S_ADFLD3   FOR FILCA-ADFLD3    .
SELECT-OPTIONS S_RTCUR    FOR FILCA-RTCUR     .
SELECT-OPTIONS S_RUNIT    FOR FILCA-RUNIT     .
SELECT-OPTIONS S_DRCRK    FOR FILCA-DRCRK     .
SELECT-OPTIONS S_POPER    FOR FILCA-POPER     .
SELECTION-SCREEN END OF BLOCK BLOCK02.


INITIALIZATION.

*....... get default list variant ....................................*

  PERFORM GET_DEFAULT_LIST_VARIANT.


START-OF-SELECTION.

*....... do stuff before reading .....................................*

  PERFORM BEFORE_SELECTION.

*....... select records ..............................................*

  SELECT * FROM FILCA INTO TABLE SINGLE_ITEMS
           WHERE RLDNR      IN S_RLDNR
             AND RRCTY      IN S_RRCTY
             AND RVERS      IN S_RVERS
             AND RYEAR      IN S_RYEAR
             AND RCOMP      IN S_RCOMP
             AND RACCT      IN S_RACCT
             AND RBUSA      IN S_RBUSA
             AND ROBUKRS    IN S_ROBU%1
             AND RLEVL      IN S_RLEVL
             AND DOCTY      IN S_DOCTY
* comment out following line.  subgroup not part of FI document key.
*            AND RSUBD      IN S_RSUBD
* end comment
             AND RMVCT      IN S_RMVCT
             AND RYACQ      IN S_RYACQ
             AND RPACQ      IN S_RPACQ
             AND OCLNT      IN S_OCLNT
             AND ADFLD1     IN S_ADFLD1
             AND ADFLD2     IN S_ADFLD2
             AND ADFLD3     IN S_ADFLD3
             AND RTCUR      IN S_RTCUR
             AND RUNIT      IN S_RUNIT
             AND DRCRK      IN S_DRCRK
             AND POPER      IN S_POPER   .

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
