*****           Implementation of object type ZADR6                *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      ADDRESSNUMBER LIKE ADR6-ADDRNUMBER,
  END OF KEY,
      _ADR6 LIKE ADR6.
END_DATA OBJECT. " Do not change.. DATA is generated

TABLES ADR6.
*
GET_TABLE_PROPERTY ADR6.
DATA SUBRC LIKE SY-SUBRC.
* Fill TABLES ADR6 to enable Object Manager Access to Table Properties
  PERFORM SELECT_TABLE_ADR6 USING SUBRC.
  IF SUBRC NE 0.
    EXIT_OBJECT_NOT_FOUND.
  ENDIF.
END_PROPERTY.
*
* Use Form also for other(virtual) Properties to fill TABLES ADR6
FORM SELECT_TABLE_ADR6 USING SUBRC LIKE SY-SUBRC.
* Select single * from ADR6, if OBJECT-_ADR6 is initial
  IF OBJECT-_ADR6-CLIENT IS INITIAL
  AND OBJECT-_ADR6-ADDRNUMBER IS INITIAL
  AND OBJECT-_ADR6-PERSNUMBER IS INITIAL
  AND OBJECT-_ADR6-DATE_FROM IS INITIAL
  AND OBJECT-_ADR6-CONSNUMBER IS INITIAL.
    SELECT SINGLE * FROM ADR6 CLIENT SPECIFIED
        WHERE CLIENT = SY-MANDT
        AND ADDRNUMBER = OBJECT-KEY-ADDRESSNUMBER.
*       AND PERSNUMBER = ??????????
*       AND DATE_FROM = ??????????
*       AND CONSNUMBER = ??????????.
    SUBRC = SY-SUBRC.
    IF SUBRC NE 0. EXIT. ENDIF.
    OBJECT-_ADR6 = ADR6.
  ELSE.
    SUBRC = 0.
    ADR6 = OBJECT-_ADR6.
  ENDIF.
ENDFORM.
