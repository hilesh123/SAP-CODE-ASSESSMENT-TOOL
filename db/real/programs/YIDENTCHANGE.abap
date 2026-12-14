REPORT YIDENTCHANGE .


*----------------------------------------------------------
tables: yit_trai.
selection-screen begin of block charly
                 with frame title text-001.
selection-screen begin of line.
  selection-screen comment 14(16) text-002 for field p0_old.
  parameters: p0_old like yit_trai-ident.
  selection-screen comment 41(23) text-003 for field p0_new.
  parameters: p0_new like yit_trai-ident.
selection-screen end of line.
selection-screen end   of block charly.


*----------------------------------------------------------
* common part function groups YIDA/YIUS
include yidacomm.                          " data common
* type definitions
type-pools cxtab.
types cname(15) type c.
* macros   IDA
include yidamacr.                          " macros
* constans IDA
include yidacons.                          " constants
* data     IDA
include yidadata.                          " data
include yidaotab.                          " data


*----------------------------------------------------------
define number_change.
data    tab_ins&1 type type_sav&1  with header line.
select * from yit_r1&1 into table tab_sav&1
  where utype = 'T' and ident = p0_old.
if sy-subrc = 0.
  tab_ins&1[] = tab_sav&1[].
  loop at tab_ins&1 transporting no fields
  where ident <> space or ident = space.
    tab_ins&1-ident = p0_new.
    modify tab_ins&1 transporting ident.
  endloop.
  insert yit_r1&1 from table tab_ins&1.
  if sy-subrc = 0.
    delete yit_r1&1 from table tab_sav&1.
  endif.
endif.
end-of-definition. "number_change.


*----------------------------------------------------------------------*
data: tab_savtrai like yit_trai occurs 0 with header line.
data: tab_instrai like yit_trai occurs 0 with header line.
select * from yit_trai into table tab_savtrai where ident = p0_old.
if sy-subrc <> 0.
  message i001(cj) with text-e01 p0_old.
  exit.
endif.
tab_instrai[] = tab_savtrai[].
loop at tab_instrai transporting no fields
  where ident <> space or ident = space.
    tab_instrai-ident = p0_new.
    modify tab_instrai transporting ident.
endloop.
insert yit_trai from table tab_instrai.
if sy-subrc <> 0.
  message i001(cj) with text-e02 p0_new.
  exit.
endif.
delete yit_trai from table tab_savtrai.


*----------------------------------------------------------------------*
number_change  __1.
number_change  __2.
number_change  acc.
number_change  ass.
number_change  bom.
number_change  bnk.
number_change  cat.
number_change  coe.
number_change  cos.
number_change  cre.
number_change  deb.
number_change  doc.
number_change  equ.
number_change  ipr.
number_change  mat.
number_change  net.
number_change  mpl.
number_change  obj.
number_change  ord.
number_change  per.
number_change  pro.
number_change  prc.
number_change  rou.
number_change  stn.
number_change  stp.
number_change  tpl.
number_change  wor.


*----------------------------------------------------------
message s001(cj) with text-e03.
