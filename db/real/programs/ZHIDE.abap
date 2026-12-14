REPORT ZHIDE.
data v1 type ekko-ebeln.
select-OPTIONS: s_ebeln for v1.
types:BEGIN OF ty_ekko,
        EBELN TYPE EKKO-EBELN,
        BEDAT TYPE EKKO-BEDAT,
        lifnr type ekko-lifnr,
      END OF ty_ekko.
data:it_ekko type table of ty_ekko,
     wa_ekko type ty_ekko.


 types: BEGIN OF ty_ekpo,
        EBELN TYPE EKPO-EBELN,
        ebelp type ekpo-ebelp,
                 MENGE TYPE EKPO-MENGE,
                 MEINS TYPE EKPO-MEINS,
                 NETPR TYPE EKPO-NETPR,
               END OF ty_ekpo.
data:it_ekpo type table of ty_ekpo,
     wa_ekpo type ty_ekpo.

select ebeln bedat lifnr from ekko into table it_ekko where ebeln in s_ebeln.
loop at it_ekko into wa_ekko.
 write:/ wa_ekko-ebeln, wa_ekko-bedat, wa_ekko-lifnr.
hide: wa_ekko-ebeln, wa_ekko-bedat, wa_ekko-lifnr.
endloop.
at line-selection.
if sy-lsind = 1.
select ebeln ebelp menge meins netwr from ekpo into table it_ekpo where ebeln = wa_ekko-ebeln.
loop at it_ekpo into wa_ekpo.
write:/ wa_ekpo-ebeln, wa_ekpo-ebelp, wa_ekpo-menge, wa_ekpo-meins, wa_ekpo-netpr.
endloop.
endif.
