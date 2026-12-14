*&---------------------------------------------------------------------*
*& Report  ZDS400_APDX_SQL
**&
*
*&---------------------------------------------------------------------*
*&
**&
*
*&---------------------------------------------------------------------*

REPORT  ZDS400_APDX_SQL.
data: begin of itab_out occurs 0,
      EBELN like ZDS400_HEAD-EBELN,
      DATUM like ZDS400_HEAD-DATUM,
      WGRP  like ZDS400_MAT-WGRP,
      NAME  like ZDS400_MAT-NAME,
      CITY  like ZDS400_PLNT-CITY,
      ERR   like ZDS400_DEL-ERR,
      FLAG  like ZDS400_HEAD2-FLAG,
end   of itab_out.

data: ITAB_DRIVE  like standard table of ZDS400_HEAD2 with header line.
data: ITAB_ZHEAD  like standard table of ZDS400_HEAD  with header line.
data: ITAB_ZHEAD2 like standard table of ZDS400_HEAD2 with header line.
data: ITAB_ZPOS   like standard table of ZDS400_POS   with header line.
data: ITAB_ZDEL   like standard table of ZDS400_DEL   with header line.
data: ITAB_ZPLNT  like standard table of ZDS400_PLNT  with header line.

data: WA_ZHEAD like ZDS400_HEAD.
data: WA_ZPOS like ZDS400_POS, WA_ZDEL like ZDS400_DEL.
data: WA_ZHEAD2 like ZDS400_HEAD2, WA_ZMAT  like ZDS400_MAT.
data: WA_ZATT like ZDS400_ATT.

parameters: P_ERF like ZDS400_HEAD2-ERNAM default 'ZDS400_001'.

perform read_head2.

perform read_head.

loop at ITAB_ZHEAD.
  perform read_pos using ITAB_ZHEAD.
endloop.

loop at ITAB_ZPOS.
  perform process_zpos using ITAB_ZPOS.
endloop.

perform prepare_output.

sort itab_out by name.
delete adjacent duplicates from itab_out comparing name.

refresh itab_zpos.
loop at itab_out.
   select * from ZDS400_POS appending table itab_zpos
       where matnr = itab_out-name.
endloop.

perform ausgabe.

*&---------------------------------------------------------------------*
*&      Form  read_head2
*&---------------------------------------------------------------------*
*       Read all records from ZDS400_HEAD2 with ERNAM = P_ERF
*       and BUKRS is
*       one of the entries in ITAB_DRIVE
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM read_head2.

  select * from ZDS400_HEAD2 into WA_ZHEAD2
      for all entries in ITAB_DRIVE
      where ERNAM = P_ERF
      and BUKRS = ITAB_DRIVE-BUKRS.

* for what reason ever we also get records with ERNAM in not equal to
* P_ERF (bug in the database ?) => check the results here again.
    if WA_ZHEAD2-ERNAM = P_ERF.
      append WA_ZHEAD2 to ITAB_ZHEAD2.
    endif.

  endselect.

ENDFORM.                               " read_head2

*&---------------------------------------------------------------------*
*&      Form  read_head
*&---------------------------------------------------------------------*
*       For all records in ITAB_ZHEAD2 read the scooresponding records
*       from ZHEAD into ITAB_ZHEAD
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM read_head.

  loop at ITAB_ZHEAD2.
    SELECT SINGLE * FROM ZDS400_HEAD into WA_ZHEAD
       where EBELN = ITAB_ZHEAD2-EBELN.
    append WA_ZHEAD TO ITAB_ZHEAD.
  endloop.
ENDFORM.                    " read_head

*&---------------------------------------------------------------------*
*&      Form  read_pos
*&---------------------------------------------------------------------*
*       Read from ZPOS the item records to the record in P_ZHEAD if the
*       value of MENGE is greater than 5
*----------------------------------------------------------------------*
*      -->P_ZHEAD  text
*----------------------------------------------------------------------*
FORM read_pos USING    P_ZHEAD type ZDS400_HEAD.
  select * from ZDS400_POS into WA_ZPOS where EBELN = P_ZHEAD-EBELN.
    if WA_ZPOS-MENGE gt 5.
      append WA_ZPOS to ITAB_ZPOS.
    endif.
  endselect.

ENDFORM.                               " read_pos
*&---------------------------------------------------------------------*
*&      Form  process_zpos
*&---------------------------------------------------------------------*
*       fill itab_out with further data
*----------------------------------------------------------------------*
*      -->P_ZPOS  text
*----------------------------------------------------------------------*
FORM process_zpos USING    P_ZPOS type ZDS400_POS.
  data: termin like sy-datum.
  data: it_ZATT like standard table of ZDS400_ATT.

  clear WA_ZDEL.
  termin = sy-datum - 100.

  select single * from ZDS400_HEAD into WA_ZHEAD
         where EBELN = P_ZPOS-EBELN.
  if WA_ZHEAD-DATUM < termin.
    exit.
  endif.

* read material master
  select single * from ZDS400_MAT into WA_ZMAT
           where MATNR = P_ZPOS-MATNR.

* read plants associated to the material class
  select * from ZDS400_ATT into table IT_ZATT
          where CLASS = WA_ZMAT-CLASS.

  select * FROM ZDS400_PLNT into table ITAB_ZPLNT
          for all entries in it_zatt
          where PLNT = IT_ZATT-PLNT.

  select SINGLE * FROM ZDS400_DEL into WA_ZDEL
          WHERE EBELN = P_ZPOS-EBELN.

  ITAB_OUT-EBELN = WA_ZHEAD-EBELN.
  ITAB_OUT-DATUM = WA_ZHEAD-DATUM.
  ITAB_OUT-WGRP  = WA_ZMAT-WGRP.
  ITAB_OUT-NAME  = WA_ZMAT-NAME.
  ITAB_OUT-CITY  = ITAB_ZPLNT-CITY.
  ITAB_OUT-ERR   = WA_ZDEL-ERR.

  append ITAB_OUT.
ENDFORM.                               " process_zpos

*&---------------------------------------------------------------------*
*&      Form  ausgabe
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM ausgabe.
write: / 'affected documents:'.
  loop at ITAB_OUT.
    write:/ ITAB_OUT-ebeln.
  endloop.
ENDFORM.                               " ausgabe
*&---------------------------------------------------------------------*
*&      Form  prepare_output
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM prepare_output.
  loop at ITAB_OUT.
    select single * from ZDS400_HEAD2 into WA_ZHEAD2
         where EBELN = ITAB_OUT-EBELN.
    ITAB_OUT-FLAG = WA_ZHEAD2-FLAG.
    MODIFY ITAB_OUT.
  endloop.
ENDFORM.                    " prepare_output
