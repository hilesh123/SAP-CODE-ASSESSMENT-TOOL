REPORT ZGRIDLIST.
type-pools slis.
tables ekko.
select-options s_ebeln for ekko-ebeln.

types:begin of ty_ekko,
ebeln type ekko-ebeln,
bedat type ekko-bedat,
lifnr type ekko-lifnr,
end of ty_ekko.
data: it_ekko type table of ty_ekko.

select ebeln bedat lifnr from ekko into table it_ekko
 where ebeln in s_ebeln.

data:it_fcat type slis_t_fieldcat_alv,
wa_fact like line of it_fcat.

wa_fact-fieldname = 'ebeln'.
wa_fact-col_pos = '1'.
wa_fact-seltext_m = 'pur.doc'.
wa_fact-emphasize = 'c310'.
append wa_fact to it_fcat.
clear wa_fact.
wa_fact-fieldname = 'bedat'.
wa_fact-col_pos = '2'.
wa_fact-seltext_m = 'doc.dt'.
wa_fact-edit = 'X'.
append wa_fact to it_fcat.
clear wa_fact.
wa_fact-fieldname = 'lifnr'.
wa_fact-col_pos = '3'.
wa_fact-seltext_m = 'vendor'.
wa_fact-hotspot = 'X'.
append wa_fact to it_fcat.
clear wa_fact.
CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
EXPORTING
it_fieldcat   = it_fcat
  TABLES
  T_OUTTAB                          = it_ekko.
* EXCEPTIONS
*   PROGRAM_ERROR                     = 1
*   OTHERS                            = 2
