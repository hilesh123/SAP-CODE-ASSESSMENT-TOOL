REPORT zfb_testdata .

DATA lv_carrid TYPE s_carr_id VALUE 'LH'.
DATA lv_connid TYPE s_conn_id VALUE '0400'.

CALL FUNCTION 'BC415_RFC_READ_SPFLI'
 EXPORTING
   carrid             = lv_carrid
   connid             = lv_connid
* IMPORTING
*   EX_SPFLI           =
*   SYS                =
* EXCEPTIONS
*   INVALID_DATA       = 1
*   OTHERS             = 2
          .
WRITE / 'Ende'.
