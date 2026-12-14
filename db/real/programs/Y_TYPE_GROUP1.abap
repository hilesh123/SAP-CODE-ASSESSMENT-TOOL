REPORT Y_TYPE_GROUP1.

type-pools YSTAB.

types:begin of ty_stab,
   stid type YSTAB_ty_stid,
   stname type YSTAB_ty_stname,
   stclass type  YSTAB_ty_stclass,
  end of ty_stab.


data: it_stab type table of ty_stab,
      wa_stab type ty_stab.

wa_stab-stid = '01'.
wa_stab-stname = 'pavan'.
wa_stab-stclass = '10'.
append wa_stab to it_stab.

wa_stab-stid = '02'.
wa_stab-stname = 'ravi'.
wa_stab-stclass = '10'.
append wa_stab to it_stab.

wa_stab-stid = '03'.
wa_stab-stname = 'vishal'.
wa_stab-stclass = '11'.
append wa_stab to it_stab.


loop at it_stab into wa_stab.
write: / wa_stab-stid,wa_stab-stname,wa_stab-stclass.
endloop.
