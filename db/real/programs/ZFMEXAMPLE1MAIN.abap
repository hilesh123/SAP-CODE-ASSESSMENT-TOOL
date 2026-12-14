REPORT ZFMEXAMPLE1MAIN.
parameter p_ebeln type ekko-ebeln.
data: wa_ekko type ekko,
lv_found type char1.
CALL FUNCTION 'ZFMEXAMPLE1'
  EXPORTING
    P_EBELN       = p_ebeln
 IMPORTING
   E_EKKO        = wa_ekko
   E_FOUND       = lv_found.
if lv_found = 'x'.
write:/ 'purchase order details'.
write:/ 'po number:',
wa_ekko-ebeln.
write:/ 'company code:',
wa_ekko-bukrs.

else.

write:/ 'purchase order not found:'.
endif.
          .
