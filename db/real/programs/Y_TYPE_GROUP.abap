REPORT Y_TYPE_GROUP.

type-pools YSTAB.

data:stid type YSTAB_ty_stid,
      stname type YSTAB_ty_stname,
      stclass type  YSTAB_ty_stclass.

stid = '01'.
stname = 'pavan'.
stclass = '10'.

write:/'stdid:',stid,
      /'stdname:',stname,
      /'std class:', stclass .
