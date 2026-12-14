*****           Implementation of object type ZKNA1_01             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      NUMBER LIKE ZMY310_KNA1-KUNNR20,
  END OF KEY,
      _ZMY310_KNA1 LIKE ZMY310_KNA1.
END_DATA OBJECT. " Do not change.. DATA is generated

TABLES ZMY310_KNA1.
*
GET_TABLE_PROPERTY ZMY310_KNA1.
DATA SUBRC LIKE SY-SUBRC.
* Fill TABLES ZMY310_KNA1 to enable Object Manager Access to Table
* Properties
  PERFORM SELECT_TABLE_ZMY310_KNA1 USING SUBRC.
  IF SUBRC NE 0.
    EXIT_OBJECT_NOT_FOUND.
  ENDIF.
END_PROPERTY.
*
* Use Form also for other(virtual) Properties to fill TABLES ZMY310_KNA1
FORM SELECT_TABLE_ZMY310_KNA1 USING SUBRC LIKE SY-SUBRC.
* Select single * from ZMY310_KNA1, if OBJECT-_ZMY310_KNA1 is initial
  IF OBJECT-_ZMY310_KNA1-MANDT IS INITIAL
  AND OBJECT-_ZMY310_KNA1-KUNNR IS INITIAL.
    SELECT SINGLE * FROM ZMY310_KNA1 CLIENT SPECIFIED
        WHERE MANDT = SY-MANDT
        AND KUNNR = OBJECT-KEY-NUMBER.
    SUBRC = SY-SUBRC.
    IF SUBRC NE 0. EXIT. ENDIF.
    OBJECT-_ZMY310_KNA1 = ZMY310_KNA1.
  ELSE.
    SUBRC = 0.
    ZMY310_KNA1 = OBJECT-_ZMY310_KNA1.
  ENDIF.
ENDFORM.

BEGIN_METHOD DISPLAY CHANGING CONTAINER.
move object-key-number to zmy310_kna1-kunnr20.
select single * from zmy310_kna1 where kunnr20 = zmy310_kna1-kunnr20.
set parameter id 'KUN' field zmy310_kna1-kunnr20.
call transaction 'ZMY310_SHOW_PARTNER'.
END_METHOD.









