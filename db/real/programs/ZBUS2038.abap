*****           Implementation of object type ZBUS2038             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      NUMBER LIKE VIQMEL-QMNUM,
  END OF KEY,
      EMAIL TYPE ADR6-SMTP_ADDR.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD RUN_BACKGROUND CHANGING CONTAINER.

submit R_EHHSS_ACT_CHECK_COMPL_EXT_NO and return.

END_METHOD.



GET_PROPERTY EMAIL CHANGING CONTAINER.

CHECK object-key is NOT INITIAL.

DATA : l_objnr TYPE J_OBJNR.
DATA : l_equnr TYPE EQUNR.
DATA : l_parnr TYPE i_parnr.
break i311755.
SELECT SINGLE equnr
         from viqmel
         INTO l_equnr
        where QMNUM eq object-key.

CHECK l_equnr is NOT INITIAL.

SELECT SINGLE objnr
         from equi
         INTO l_objnr
        where EQUNR eq l_equnr.

check l_objnr is NOT INITIAL.

SELECT PARNR
  from ihpa
  into l_parnr
    UP TO 1 rows
 where objnr eq l_objnr
   and parvw eq 'AG'.
  ENDSELECT.

CHECK l_parnr is NOT INITIAL.

DATA : l_adrnr TYPE adrnr,
       l_kunnr TYPE kunnr.

l_kunnr = l_parnr.

CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
  EXPORTING
    INPUT         = l_kunnr
 IMPORTING
   OUTPUT        = l_kunnr.

SELECT SINGLE ADRNR
         from kna1
         INTO l_adrnr
        where kunnr eq l_kunnr.

CHECK l_adrnr is NOT INITIAL.

SELECT SMTP_ADDR
  from adr6
  into object-email
    up TO 1 rows
 where ADDRNUMBER = l_adrnr.
  ENDSELECT.

  SWC_SET_ELEMENT CONTAINER 'Email' OBJECT-EMAIL.
END_PROPERTY.
