REPORT ZFM_PRGM.
PARAMETERS: p_bukrs type t001-bukrs.
data wa_bukrs like zstr1.
CALL FUNCTION 'ZFM1'
  EXPORTING
    I_BUKRS       = p_bukrs.
* IMPORTING
*   E_WA          =
write:/ wa_bukrs-bukrs, wa_bukrs-butxt, wa_bukrs-ort01.
