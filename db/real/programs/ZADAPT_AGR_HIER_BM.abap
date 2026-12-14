*&---------------------------------------------------------------------*
*& Report  ZADAPT_AGR_HIER_BM
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZADAPT_AGR_HIER_BM .

parameters: ZTARGET like AGR_HIER-TARGET_SYS Default 'DTO_800_NWBC_RFC',
            ZTARGRP like AGR_HIER-TARGET_SYS default 'APO_800_NWBC_RFC'.

data: AGR_HIER.


data: wa_hier type agr_hier,
      rep type c.

constants: string1 type string value 'DTO_800_NWBC_RFC',
           rep1    type string value 'APO_800_NWBC_RFC'.

select * from agr_hier client specified into wa_hier.
  rep = space.
  if     wa_hier-target_sys cs ztarget.
    write: / 'OLD:', wa_hier.
    replace string1 in wa_hier-target_sys with rep1.
   rep = 'X'.
  endif.

  if rep = 'X'.
    modify agr_hier client specified from wa_hier.
    write: / 'NEW:', wa_hier.
    if sy-subrc eq 0.
      write: 'Successfully modified'.
    else.
      write: 'Error modifying'.
    endif.
  endif.
endselect.
