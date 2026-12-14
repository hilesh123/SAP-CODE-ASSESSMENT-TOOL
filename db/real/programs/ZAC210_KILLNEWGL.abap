
REPORT  ZAC210_KILLNEWGL.
* data
data: ls_bkpf type bkpf.

* alle neuen Tabellen putzen
delete from faglflext.
delete from faglflexa.
delete from faglflex00.
delete from faglflex01.
delete from faglflex02.
delete from faglflex03.
delete from faglflex04.
delete from faglflex05.
delete from faglflex06.
delete from faglflex07.
delete from faglflex08.

* BKPF putzen f r exklusive Buchungen in nichtf hrende Ledger
select  *
into    corresponding fields of ls_bkpf
from    ( bkpf as k inner join bseg_add as a
        on      k~mandt = a~mandt
        and     k~bukrs = a~bukrs
        and     k~belnr = a~belnr
        and     k~gjahr = a~gjahr ).

  delete bkpf from ls_bkpf.
endselect.

delete from bseg_add.

* BKPF putzen f r Belege von FBKP
SELECT *
FROM bkpf
INTO ls_bkpf
WHERE  monat = 00
AND   stblg = space.

  delete from bseg
  where  bukrs = ls_bkpf-bukrs
  and    belnr = ls_bkpf-belnr
  and    gjahr = ls_bkpf-gjahr.

  delete bkpf from ls_bkpf.

endselect.


* Phase 0 - Mussbadi
*method IF_EX_FAGL_MIGR_SUBST~SUBST_ITEM.
*
*  data: ls_bseg like   line of it_bseg.
*  data: ld_empty_prctr type prctr.
*  loop at  it_bseg
*  into     ls_bseg
*  where    bukrs =  is_accit-bukrs
*  and      belnr =  is_accit-belnr
*  and      gjahr =  is_accit-gjahr
**  and      buzei =  is_accit-buzei
*  and      prctr <> ld_empty_prctr.
*    cs_mig_asgmt-prctr = ls_bseg-prctr.
*    exit.
*  endloop.
*
*
*endmethod.

** Phase 0 - Saldenvortragsbadi
*method IF_EX_FAGL_UPLOAD_CF~MOVE_FIELDS.
*  case is_GLU1_SOURCE-RACCT.
*    when  '000113100'.
*      CS_GLU1_TARGET-SEGMENT = 'SEGA'.
*    when others.
*      cs_GLU1_TARGET-segment = 'SEGB'.
*  endcase.
*endmethod.                    "
