*****           Implementation of object type ZAFVC_NET            *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      ROUTINGNUMBER LIKE AFVC-AUFPL,
      COUNTER LIKE AFVC-APLZL,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD FETCH_PROJECT CHANGING CONTAINER.



DATA: LV_WBS TYPE PS_PSP_ELE,
      PROJ_DEF TYPE PS_VORLAGE,
      PROJ_INT TYPE PS_PSPHI,
      AUFPL TYPE AFVC-AUFPL,
      COUNTER TYPE AFVC-APLZL.

SWC_GET_ELEMENT CONTAINER 'AUFPL' AUFPL.
SWC_GET_ELEMENT CONTAINER 'COUNTER' COUNTER.

SELECT SINGLE PROJN INTO LV_WBS FROM AFVC WHERE AUFPL = AUFPL AND
                                                APLZL = COUNTER.
IF SY-SUBRC = 0.

  SELECT SINGLE PSPHI INTO PROJ_INT FROM PRPS WHERE PSPNR = LV_WBS.
  IF SY-SUBRC = 0.

    CALL FUNCTION 'CONVERSION_EXIT_KONPD_OUTPUT'
      EXPORTING
        INPUT  = PROJ_INT
      IMPORTING
        OUTPUT = PROJ_DEF
*       PSELT  =
      .

  ENDIF.

ENDIF.

SWC_SET_ELEMENT CONTAINER 'PROJ_DEF' PROJ_DEF .

END_METHOD.
