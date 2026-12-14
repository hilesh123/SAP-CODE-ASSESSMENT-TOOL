REPORT ZGGBS800.
*---------------------------------------------------------------------*
*                                                                     *
*   Substitutions: EXIT-Formpool for Uxxx-Exits                       *
*                                                                     *
*   This formpool is used by SAP for testing purposes only.           *
*                                                                     *
*   In the US IDES example, we are using form U901 as a user exit to  *
*   populate the correct function area on documents where WBS         *
*   elements are posted.                                              *
*---------------------------------------------------------------------*
INCLUDE FGBBGD00.              "Standard data types

TABLES: CSKS,
        GLU1,
        BKPF,
        BSEG,
        ACCIT,
        ACCHD,
*{   INSERT         IDTK911943                                        1
        fila_valsup,
        zzprctr,
        COBL,
        PRPS.                                          "for form U901
*       zzper.
TYPE-POOLS: GB002.

* ...  Global constant definitioin for function area substitution .... *
* ...  Order number ranges ........................................... *
 DATA: RANGE1_FROM LIKE ACCIT-AUFNR VALUE '000100000000',
       RANGE1_TO   LIKE RANGE1_FROM VALUE '000999999999',
       RANGE2_FROM LIKE RANGE1_FROM VALUE '9A0000000000',
       RANGE2_TO   LIKE RANGE1_FROM VALUE '9ZZZZZZZZZZZ',
       RANGE3_FROM LIKE RANGE1_FROM VALUE 'A',
       RANGE3_TO   LIKE RANGE1_FROM VALUE 'AZZZZZZZZZZZ'.

* ... Function area values ........................................... *
 DATA: BEGIN OF FAREA,
         PROD_DEVIATION LIKE ACCIT-FKBER VALUE '0100',
         SALES_COSTS    LIKE ACCIT-FKBER VALUE '0300',
         ADMIN_COSTS    LIKE ACCIT-FKBER VALUE '0400',
         R_AND_D_COSTS  LIKE ACCIT-FKBER VALUE '0500',
       END   OF FAREA.


*----------------------------------------------------------------------*
*       FORM GET_EXIT_TITLES                                           *
*----------------------------------------------------------------------*
*       returns name and title of all available standard-exits         *
*       every exit in this formpool has to be added to this form       *
*----------------------------------------------------------------------*
*  -->  EXIT_TAB  table with exit-name and exit-titles                 *
*                 structure: NAME(5), PARAM(1), TITEL(60)
*----------------------------------------------------------------------*
FORM GET_EXIT_TITLES TABLES ETAB.

  DATA: BEGIN OF EXITS OCCURS 50,
          NAME(5)   TYPE C,
          PARAM     LIKE C_EXIT_PARAM_NONE,
          TITLE(60) TYPE C,
        END OF EXITS.

  EXITS-NAME  = 'U100'.
  EXITS-PARAM = C_EXIT_PARAM_NONE.
  EXITS-TITLE = TEXT-100.             "Cost center from CSKS
  APPEND EXITS.

  EXITS-NAME  = 'U901'.
  EXITS-PARAM = C_EXIT_PARAM_NONE.
  EXITS-TITLE = TEXT-100.             "Cost center from CSKS
  APPEND EXITS.

  EXITS-NAME  = 'U101'.
  EXITS-PARAM = C_EXIT_PARAM_FIELD.
  EXITS-TITLE = TEXT-101.             "Cost center from CSKS
  APPEND EXITS.

  EXITS-NAME  = 'U102'.
  EXITS-PARAM = C_EXIT_PARAM_CLASS.
  EXITS-TITLE = TEXT-102.             "Sum is used for the reference.
  APPEND EXITS.

  EXITS-NAME  = 'UFBER'.
  EXITS-PARAM = C_EXIT_PARAM_NONE.
  EXITS-TITLE = TEXT-103.             "FKBER substitution
  APPEND EXITS.

  EXITS-NAME  = 'U150'.
  EXITS-PARAM = C_EXIT_PARAM_FIELD.
  EXITS-TITLE = TEXT-150.             "Personalnummer von ZZPER
  APPEND EXITS.
*{   INSERT         IDTK911943                                        1
Exits-Name = 'UGAI'.
EXITS-PARAM = C_EXIT_PARAM_none.
EXITS-TITLE = TEXT-170.
Append exits.
*
*}   INSERT

  EXITS-NAME  = 'U990'.
  EXITS-PARAM = C_EXIT_PARAM_NONE.
  EXITS-TITLE = TEXT-990.          	"FKBER validation.
  APPEND EXITS.

   EXITS-NAME  = 'U995'.
  EXITS-PARAM = C_EXIT_PARAM_FIELD.
  EXITS-TITLE = TEXT-995.             "Profit Center aus Tabelle ZZPRCTR
  APPEND EXITS.


  REFRESH ETAB.
  LOOP AT EXITS.
    ETAB = EXITS.
    APPEND ETAB.
  ENDLOOP.

ENDFORM.


* eject
*---------------------------------------------------------------------*
*       FORM U100                                                     *
*---------------------------------------------------------------------*
*       Reads the cost-center from the CSKS table .                   *
*---------------------------------------------------------------------*
FORM U100.

  SELECT * FROM CSKS
            WHERE KOSTL EQ COBL-KOSTL
              AND KOKRS EQ COBL-KOKRS.
    IF CSKS-DATBI >= SY-DATUM AND
       CSKS-DATAB <= SY-DATUM.

      MOVE CSKS-ABTEI TO COBL-KOSTL.

    ENDIF.
  ENDSELECT.

ENDFORM.

* eject
*---------------------------------------------------------------------*
*       FORM U101                                                     *
*---------------------------------------------------------------------*
*       Reads the cost-center from the CSKS table for accounting      *
*       area '0001'.                                                  *
*       This exit uses a parameter for the cost_center so it can      *
*       be used irrespective of the table used in the callup point.   *
*---------------------------------------------------------------------*
FORM U101 USING COST_CENTER.

  SELECT * FROM CSKS
            WHERE KOSTL EQ COST_CENTER
              AND KOKRS EQ '0001'.
    IF CSKS-DATBI >= SY-DATUM AND
       CSKS-DATAB <= SY-DATUM.

      MOVE CSKS-ABTEI TO COST_CENTER .

    ENDIF.
  ENDSELECT.

ENDFORM.

* eject
*---------------------------------------------------------------------*
*       FORM U102                                                     *
*---------------------------------------------------------------------*
*       Inserts the sum of the posting into the reference field.      *
*       This exit can be used in FI for the complete document.        *
*       The complete data is passed in one parameter.                 *
*---------------------------------------------------------------------*
FORM U102 USING BOOL_DATA TYPE GB002_015.
DATA: SUM(10) TYPE C.

    LOOP AT BOOL_DATA-BSEG INTO BSEG
                    WHERE    SHKZG = 'S'.
       ADD BSEG-DMBTR TO SUM.
    ENDLOOP.

    BOOL_DATA-BKPF-XBLNR = TEXT-001.
    REPLACE '&' WITH SUM INTO BOOL_DATA-BKPF-XBLNR.

ENDFORM.

* eject
*---------------------------------------------------------------------*
*       FORM UFBER                                                    *
*---------------------------------------------------------------------*
*       Assigns a value to the FKBER field corresponding to the       *
*       cost center type or the  order type, respectively.            *
*       The rules are defined as follows:                             *
*                                                                     *
*          Cost Center Type     Order Type     Function area          *
*                                                                     *
*   (1)         1,2           0800, 0850, 0860     0100 prod. dev.    *
*                             0100, 0150, 0400                        *
*                             0450, 0600, 0650                        *
*                             1000, 9A0                               *
*   (2)          3            all profitablity     0200 sales costs   *
*                             segments                                *
*   (3)         4,5                                0400 admin costs   *
*   (4)          6                                 0500 R&D costs     *
*---------------------------------------------------------------------*
FORM UFBER.

 DATA: CC_TYPE12(1)  TYPE N VALUE 1,
       CC_TYPE3      LIKE CC_TYPE12 VALUE 2,
       CC_TYPE45     LIKE CC_TYPE12 VALUE 3,
       CC_TYPE6      LIKE CC_TYPE12 VALUE 4.

 DATA: B_RESULT LIKE D_BOOL.


* ... First case ..................................................... *
* ... Cost center is type 1 or 2  OR ................................. *
* ... Order type is in a certain range ............................... *
  PERFORM CHECK_KOSTL_TYPE  USING    ACCIT-KOSTL
                                     CC_TYPE12
                            CHANGING B_RESULT.

  IF B_RESULT <> B_TRUE.        "=> value found, thus check order number
    PERFORM CHECK_AUFTRAGS_NUMMER  USING ACCIT-AUFNR
                                CHANGING B_RESULT.
  ENDIF.

  IF B_RESULT = B_TRUE.                    "=> value found
    ACCIT-FKBER = FAREA-PROD_DEVIATION.
    EXIT.
  ENDIF.

* ... Second case..................................................... *
* ... Cost center is type 3 OR ....................................... *
* ... All profitability segments ..................................... *
  PERFORM CHECK_KOSTL_TYPE  USING    ACCIT-KOSTL
                                     CC_TYPE3
                            CHANGING B_RESULT.

  IF B_RESULT = B_TRUE OR                  "=> value found OR
     NOT ( ACCIT-PAOBJNR IS INITIAL ).     "   profit. object filled
* IF B_RESULT = B_TRUE.                   "changed for GM demo, Zimmerer
     ACCIT-FKBER = FAREA-SALES_COSTS.
    EXIT.
  ENDIF.

* ... Third case ..................................................... *
* ... Cost center is type 4 or 5 ..................................... *
  PERFORM CHECK_KOSTL_TYPE  USING    ACCIT-KOSTL
                                     CC_TYPE45
                            CHANGING B_RESULT.

  IF B_RESULT = B_TRUE.                    "=> value found
    ACCIT-FKBER = FAREA-ADMIN_COSTS.
    EXIT.
  ENDIF.

* ... Fourth case .................................................... *
* ... Cost center is type 6 .......................................... *
  PERFORM CHECK_KOSTL_TYPE  USING    ACCIT-KOSTL
                                     CC_TYPE6
                            CHANGING B_RESULT.

  IF B_RESULT = B_TRUE.                    "=> value found
    ACCIT-FKBER = FAREA-R_AND_D_COSTS.
    EXIT.
  ENDIF.


ENDFORM.


*----------------------------------------------------------------------*
*       FORM CHECK_KOSTL_TYPE                                          *
*----------------------------------------------------------------------*
*       Looks if the cost center is of a given type.
*       For each new cost center, you have to add new
*       "P_FIELD_VALUE <> field_value"-line into the
*       coding for the corresponding cost center type.
*----------------------------------------------------------------------*
*  -->  P_FIELD_VALUE  Value of the cost center to look up             *
*  -->  P_CC_TYPE      Type of the cost center set manager structure   *
*  <--  P_RESULT       B_TRUE = Value found in set                     *
*----------------------------------------------------------------------*
FORM CHECK_KOSTL_TYPE   USING VALUE(P_FIELD_VALUE)
                              VALUE(P_CC_TYPE)
                     CHANGING P_RESULT.

 DATA: CC_TYPE12(1)  TYPE N VALUE 1,
       CC_TYPE3      LIKE CC_TYPE12 VALUE 2,
       CC_TYPE45     LIKE CC_TYPE12 VALUE 3,
       CC_TYPE6      LIKE CC_TYPE12 VALUE 4.


   P_RESULT = B_TRUE.

* ... Look up the value in the corresponding to the given type ....... *
  CASE P_CC_TYPE.
    WHEN CC_TYPE12.
      CHECK P_FIELD_VALUE <> '0000004200' AND
            P_FIELD_VALUE <> '0000004205' AND
            P_FIELD_VALUE <> '0000004210' AND
            P_FIELD_VALUE <> '0000004220' AND
            P_FIELD_VALUE <> '0000004230' AND
            P_FIELD_VALUE <> '0000004240' AND
            P_FIELD_VALUE <> '0000004250' AND
            P_FIELD_VALUE <> '0000004255' AND
            P_FIELD_VALUE <> '0000004260' AND
            P_FIELD_VALUE <> '0000004270' AND
            P_FIELD_VALUE <> '0000004275' AND
            P_FIELD_VALUE <> '0000004276' AND
            P_FIELD_VALUE <> '0000004277' AND
            P_FIELD_VALUE <> '0000004278' AND
            P_FIELD_VALUE <> '0000004279' AND
            P_FIELD_VALUE <> '0000004280' AND
            P_FIELD_VALUE <> '0000004290' AND
            P_FIELD_VALUE <> '0000004295' AND
            P_FIELD_VALUE <> '0000004296' AND
            P_FIELD_VALUE <> '0000004400' AND
            P_FIELD_VALUE <> '2-4200    ' AND
            P_FIELD_VALUE <> '2-4210    ' AND
            P_FIELD_VALUE <> '21-4200   ' AND
            P_FIELD_VALUE <> '21-4210   ' AND         "Type 1
            P_FIELD_VALUE <> '0000004100' AND
            P_FIELD_VALUE <> '0000004110' AND
            P_FIELD_VALUE <> '0000004120' AND
            P_FIELD_VALUE <> '0000004130' AND
            P_FIELD_VALUE <> '0000004300' AND
            P_FIELD_VALUE <> '2-4100    ' AND
            P_FIELD_VALUE <> '2-4210    ' AND
            P_FIELD_VALUE <> '21-4200   ' AND
            P_FIELD_VALUE <> '21-4210   '.
    WHEN CC_TYPE3.
      CHECK P_FIELD_VALUE <> '0000003100' AND
            P_FIELD_VALUE <> '0000003110' AND
            P_FIELD_VALUE <> '0000003120' AND
            P_FIELD_VALUE <> '0000003130' AND
            P_FIELD_VALUE <> '0000003140' AND
            P_FIELD_VALUE <> '0000003150' AND
            P_FIELD_VALUE <> '0000003200' AND
            P_FIELD_VALUE <> '2-3100    ' AND
            P_FIELD_VALUE <> '2-3110    ' AND
            P_FIELD_VALUE <> '2-3200    ' AND
            P_FIELD_VALUE <> '21-3100   ' AND
            P_FIELD_VALUE <> '21-3110   '.
    WHEN CC_TYPE45.
      CHECK P_FIELD_VALUE <> '0000001000' AND
            P_FIELD_VALUE <> '0000001200' AND
            P_FIELD_VALUE <> '0000001210' AND
            P_FIELD_VALUE <> '0000001220' AND
            P_FIELD_VALUE <> '0000001230' AND
            P_FIELD_VALUE <> '0000002100' AND
            P_FIELD_VALUE <> '0000002200' AND
            P_FIELD_VALUE <> '0000002300' AND
            P_FIELD_VALUE <> '2-1000    ' AND
            P_FIELD_VALUE <> '2-1200    ' AND
            P_FIELD_VALUE <> '2-1210    ' AND
            P_FIELD_VALUE <> '2-1220    ' AND
            P_FIELD_VALUE <> '2-1230    ' AND
            P_FIELD_VALUE <> '2-2100    ' AND
            P_FIELD_VALUE <> '2-2200    ' AND
            P_FIELD_VALUE <> '2-2300    ' AND         "Type 4
            P_FIELD_VALUE <> '0000001110' AND
            P_FIELD_VALUE <> '2-1110    '.            "Type 5
    WHEN CC_TYPE6.
      CHECK P_FIELD_VALUE <> '0000004500'.
  ENDCASE.

* ... When NO check was false => not of requested cost center type ... *
  P_RESULT = B_FALSE.

ENDFORM.         "CHECK_KOSTL_TYPE

*----------------------------------------------------------------------*
*       FORM CHECK_AUFTRAGS_NUMMER                                     *
*----------------------------------------------------------------------*
*       Looks if a given order number is in a center interval.
*       The interval represents certain order types.
*
*       Number range             Order type
*       ------------             ----------
*       '000100..'-'000999..'    0100, 0150, 0400, 0450, 0600, 0650
*                                0800, 0850
*       '9A'      -'9ZZ..'       9A00
*       'A'       -'AZZ..'       1000
*----------------------------------------------------------------------*
*  -->  P_AUFNR        Number of the order                             *
*  <--  P_RESULT       B_TRUE = Value found in set                     *
*----------------------------------------------------------------------*
FORM CHECK_AUFTRAGS_NUMMER  USING VALUE(P_AUFNR) LIKE ACCIT-AUFNR
                         CHANGING P_RESULT.

   P_RESULT = B_FALSE.

*... Check if order number is in range1 .............................. *
    IF P_AUFNR BETWEEN RANGE1_FROM
               AND     RANGE1_TO.
      P_RESULT = B_TRUE.
      EXIT.
    ENDIF.

*... Check if order number is in range2 .............................. *
    IF P_AUFNR BETWEEN RANGE2_FROM
               AND     RANGE2_TO.
      P_RESULT = B_TRUE.
      EXIT.
    ENDIF.

*... Check if order number is in range3 .............................. *
    IF P_AUFNR BETWEEN RANGE3_FROM
               AND     RANGE3_TO.
      P_RESULT = B_TRUE.
      EXIT.
    ENDIF.


ENDFORM.              "CHECK_AUFTRAGS_NUMMER

*---------------------------------------------------------------------*
*        Form U901                                                    *
*---------------------------------------------------------------------*
*  This form is used in the US IDES example to populate the  correct  *
*  functional area  on a document when WBS elements are posted to.    *
*  First, we make sure thta the project is not a statistical project. *
*  If it passes that check, then we read the project type and assign  *
*  a functional area.                                                 *
*                                                                     *
*---------------------------------------------------------------------*

FORM U901.

SELECT * FROM PRPS
           WHERE PSPNR EQ ACCIT-PS_PSP_PNR.
  IF PRPS-XSTAT EQ ' '.
   IF PRPS-PRART EQ '01'.
    MOVE '0600' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ '02'.
   MOVE '0500' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ '03'.
   MOVE '0400' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ '04'.
   MOVE '0100' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ '05'.
   MOVE '0600' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ '06'.
   MOVE '0100' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ '08'.
   MOVE '0300' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ 'CP'.
   MOVE '0100' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ 'CQ'.
   MOVE '0100' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ 'IP'.
   MOVE '0600' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ 'PM'.
   MOVE '0100' TO ACCIT-FKBER.

  ELSEIF PRPS-PRART EQ 'SP'.
   MOVE '0100' TO ACCIT-FKBER.

ENDIF.
ENDIF.
ENDSELECT.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM U990                                                     *
*---------------------------------------------------------------------*
*       Check whether ACCIT-FKBER is space.                           *
*       If result is true: ACCIT-FKBER = '0990'                       *
*       additionaly a warning appears.                                *
*---------------------------------------------------------------------*
FORM U990.
check ACCIT-FKBER = '0990'.
message id 'Z_BPACC' TYPE 'I' Number '005'.
ENDFORM.

*  * ------------------------------------------------------.
*  *       form u150
*  *
*  *       reads the personnel number from table zzper
*  *-------------------------------------------------------.
*  form u150 using pernum.
*  clear pernum.
*    select * from zzper
*              where subuser  eq syst-uname.
*              move zzper-subper to pernum.
*
*            endselect.
*
*  endform.

 FORM U995 USING BSEG-MATNR.

   SELECT * FROM ZZPRCTR
            WHERE ZZKONTO EQ BSEG-HKONT.
    MOVE ZZPRCTR-ZZSUBPRCTR TO BSEG-PRCTR.

   ENDSELECT.

  ENDFORM.


*---------------------------------------------------------------------*
*      FORM UGAI                                                      *
*---------------------------------------------------------------------*
*       Inserts the sum of the posting into the reference field.      *
*       This exit can be used in FI for the complete document.        *
*       The complete data is passed in one parameter.                 *
*---------------------------------------------------------------------*
*---------------------------------------------------------------------*
*       FORM UGAI                                                     *
*---------------------------------------------------------------------*
*         *
*---------------------------------------------------------------------*
FORM UGAI.


clear: fila_valsup-value.


fila_valsup-value = fila_valsup-field20+4(12).

ENDFORM.
*
*}   INSERT
