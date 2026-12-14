*&---------------------------------------------------------------------*
*& Report  ZCOST1
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZCRYSTALCS.

TABLES COSP                          .
TABLES COSS                          .
TABLES COSPP                         .
TABLES COSSP                         .
TABLES COSR                          .
TABLES CCR1S                         .
TABLES CCSS                          .
TABLES CCR1Z                         .
TABLES COEP                         .
TABLES SETLEAF.


types : begin of ty_data,
        belnr type coep-belnr,
        WTGBTR type coep-wtgbtr,
        KSTAR  type coep-KSTAR,
        OBJNR type coep-OBJNR,
  end of ty_data.

types : begin of ty_data1,
            belnr type bseg-belnr,
            WTGBTR type coep-wtgbtr,
            KSTAR  type coep-KSTAR,
            KOSET  type CCR1S-KOSTL,
            GJAHR  LIKE COSP-GJAHR,
            plan type cosp-wtg001,
            commit type cosp-wtg001,
            setname type SETLEAF-setname,
            name  type csku-KTEXT,
            SHKZG type bseg-SHKZG,
end of ty_data1.

types : begin of ty_cosp,
        WTG001  type cosp-WTG001,
        WTG002 type cosp-WTG002,
        WTG003 type cosp-WTG003,
        WTG004 type cosp-WTG004,
        WTG005 type cosp-WTG005,
        WTG006 type cosp-WTG006,
        WTG007 type cosp-WTG007,
        WTG008 type cosp-WTG008,
        WTG009 type cosp-WTG009,
        WTG010 type cosp-WTG010,
        WTG011 type cosp-WTG011,
        WTG012 type cosp-WTG012,
        WTG013 type cosp-WTG013,
        WTG014 type cosp-WTG014,
        WTG015 type cosp-WTG015,
        WTG016 type cosp-WTG016,
end of ty_cosp.

types : begin of ty_cosp1,
          objnr type cosp-objnr,
          kstar type cosp-kstar,
          WTG001  type cosp-WTG001,
          WTG002 type cosp-WTG002,
          WTG003 type cosp-WTG003,
          WTG004 type cosp-WTG004,
          WTG005 type cosp-WTG005,
          WTG006 type cosp-WTG006,
          WTG007 type cosp-WTG007,
          WTG008 type cosp-WTG008,
          WTG009 type cosp-WTG009,
          WTG010 type cosp-WTG010,
          WTG011 type cosp-WTG011,
          WTG012 type cosp-WTG012,
          WTG013 type cosp-WTG013,
          WTG014 type cosp-WTG014,
          WTG015 type cosp-WTG015,
          WTG016 type cosp-WTG016,
end of ty_cosp1.

types : begin of ty_coss,
          objnr type coss-objnr,
          kstar type coss-kstar,
          WTG001  type coss-WTG001,
          WTG002 type coss-WTG002,
          WTG003 type coss-WTG003,
          WTG004 type coss-WTG004,
          WTG005 type coss-WTG005,
          WTG006 type coss-WTG006,
          WTG007 type coss-WTG007,
          WTG008 type coss-WTG008,
          WTG009 type coss-WTG009,
          WTG010 type coss-WTG010,
          WTG011 type coss-WTG011,
          WTG012 type coss-WTG012,
          WTG013 type coss-WTG013,
          WTG014 type coss-WTG014,
          WTG015 type coss-WTG015,
          WTG016 type coss-WTG016,
end of ty_coss.


data : it_tab type table of ty_data,
       wa_tab type ty_Data,
       it_tab1 type table of ty_data1,
       wa_tab1 type ty_Data1,
       it_cosp type table of ty_cosp,
       wa_cosp type ty_cosp,
       it_coss type table of ty_coss,
       wa_coss type ty_coss,
       it_cosp1 type table of ty_cosp1,
       wa_cosp1 type ty_cosp1,
       it_cosp2 type table of ty_cosp1,
       wa_cosp2 type ty_cosp1..

DATA: lit_fieldcat  TYPE lvc_t_fcat,                                                         " Internal table for Field Catalog of ALV Grid
     ls_fieldcat   LIKE LINE OF lit_fieldcat.                                               " Work Area for Field Catalog of ALV Grid

DATA: ok_code TYPE sy-ucomm,
      v_layout     TYPE lvc_s_layo,
      v_container  TYPE  REF TO cl_gui_custom_container,
      grid         TYPE REF TO cl_gui_alv_grid.

DATA: rs_selfield TYPE slis_selfield.

DATA: ls_selfield TYPE slis_selfield,
      lt_fcat   TYPE slis_t_fieldcat_alv.

DATA: ls_fcat TYPE slis_fieldcat_alv,
      i_sort TYPE  slis_t_sortinfo_alv,
      wa_sort type slis_sortinfo_alv,
      i_event TYPE slis_t_event.

DATA: v_gjahr TYPE gjahr,
      v_bukrs TYPE bukrs.

DATA:  standard_header TYPE slis_t_listheader.

DATA: line TYPE slis_listheader.

DATA: v_koset TYPE coep-objnr.

DATA : v_kostl type RANGE OF vnames_pat WITH HEADER LINE,
       v_kostl1 type coep-objnr.

types : begin of ty_node,
           SUBSETNAME type setnode-SUBSETNAME,
  end of ty_node.

types : begin of ty_leaf,
          VALFROM type SETLEAF-VALFROM,
          SETNAME type SETLEAF-SETNAME,
end of ty_leaf.

types : begin of ty_bseg,
            belnr type bseg-belnr,
            dmbtr type bseg-dmbtr,
            SHKZG type bseg-SHKZG,
  end of ty_bseg.

data :  wa_node type ty_node,
        it_node type table of ty_node,
        wa_leaf type ty_leaf,
        it_leaf type table of ty_leaf,
        wa_leaf1 type ty_leaf,
        it_leaf1 type table of ty_leaf,
        wa_bseg type ty_bseg,
        it_bseg type table of ty_bseg.

data : begin of it_bkpf occurs 0,
        belnr type bkpf-belnr,
    end of it_bkpf.

data : begin of it_bkpf1 occurs 0,
belnr type bkpf-belnr,
end of it_bkpf1.

data : perl type char3,
   perh type char3.
data : dmbtr type char10.

SELECTION-SCREEN BEGIN OF BLOCK VALUE_SELECTION
                 WITH FRAME TITLE TEXT-003.
PARAMETERS: KOKRE  LIKE CCR1S-KOKRS .

PARAMETERS: GJAHR  LIKE COSP-GJAHR .

SELECT-OPTIONS: PERIV  for COSP-PERBL no-extension .

SELECTION-SCREEN END OF BLOCK VALUE_SELECTION.


*......... set variables ..............................................*

SELECTION-SCREEN BEGIN OF BLOCK SET_SELECTION
                 WITH FRAME TITLE TEXT-004.

parameters  : koset    type SETLEAF-VALFROM.
parameters  : cosgrp   like SETLEAF-SETNAME.

SELECTION-SCREEN END OF BLOCK SET_SELECTION.

data : v_kstar type coep-objnr.
*      v_koset type coep-objnr.

*****************************************************************************Cost Center Group wise details

select SUBSETNAME from SETNODE into table it_node where SUBCLASS = KOKRE and SETNAME = cosgrp.

if it_node is not initial.
  select SUBSETNAME from setnode  appending table it_node for all ENTRIES IN it_node where subclass = kokre and setname = it_node-subsetname.

  select SUBSETNAME from setnode  appending table it_node for all ENTRIES IN it_node where subclass = kokre and setname = it_node-subsetname.

endif.
delete ADJACENT DUPLICATES FROM it_node.
if it_node is not initial.

  if koset is not initial.
    select valfrom SETNAME from setleaf into table  it_leaf for all entries in it_node  where setname = it_node-subsetname and valfrom = koset.
  else.
    select valfrom SETNAME from setleaf into table  it_leaf for all entries in it_node  where setname = it_node-subsetname.
  endif.

  if koset is not initial.

    select valfrom SETNAME from setleaf into table it_leaf1 where setname = cosgrp and valfrom = koset.
  else.
    select valfrom SETNAME from setleaf into table it_leaf1 where setname = cosgrp.
  endif.

  loop at it_leaf1 into wa_leaf1.

    read table it_leaf into wa_leaf with key valfrom = wa_leaf1-valfrom ."setname  = wa_leaf1-setname.

    if sy-subrc ne 0.

      wa_leaf-valfrom = wa_leaf1-valfrom.
      wa_leaf-SETname = wa_leaf1-setname.

      append wa_leaf to it_leaf.
    endif.
    clear : wa_leaf1,wa_leaf.

  endloop.

else.

  if koset is not initial.
    select valfrom setname from setleaf into table  it_leaf  where setname = cosgrp and valfrom = koset.
  else.
    select valfrom setname from setleaf into table  it_leaf  where setname = cosgrp.
  endif.
endif.
sort it_leaf.
delete adjacent duplicates from it_leaf.

if koset is  initial and cosgrp is not initial.

  loop at it_leaf into wa_leaf ."where valfrom = koset.


    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        INPUT  = wa_leaf-VALFROM
      IMPORTING
        OUTPUT = wa_leaf-VALFROM.


    concatenate 'KS2000000000' wa_leaf-VALFROM into v_kostl1.

    refresh : it_tab.


    select BELNR WTGBTR KSTAR OBJNR into table it_tab from coep  where GJAHR =  GJAHR and KOKRS = kokre and  PERIO in periv and objnr = v_kostl1.

    sort it_tab by kstar objnr.


    loop at it_tab into wa_tab.


      check wa_tab-kstar ne v_kstar.

      wa_tab1-setname = wa_leaf-setname.

      wa_tab1-KSTAR = wa_tab-KSTAR.

*       select   ktext from csku into wa_tab1-name up to 1 rows where SPRAS = 'E' and KSTAR = wa_tab-KSTAR.
*         endselect.

      select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E' and KSTAR = wa_tab-KSTAR.

      v_kstar = wa_tab-KSTAR.

      v_koset = wa_tab-objnr+12(4).

      wa_tab1-KOset = wa_tab-objnr+12(4).
      wa_tab1-GJAHR = GJAHR.

*****************************************************************************************************Individual documents for the actual amount
      data : v_kstar1 type bseg-hkont,
             v_koset1 type bseg-kostl.


      v_kstar1 = wa_tab-KSTAR.

      v_koset1 = wa_tab-objnr+12(4).

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          INPUT  = v_kstar1
        IMPORTING
          OUTPUT = v_kstar1.

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          INPUT  = v_koset1
        IMPORTING
          OUTPUT = v_koset1.


      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          INPUT  = wa_tab1-KSTAR
        IMPORTING
          OUTPUT = wa_tab1-KSTAR.



*    wa_tab1-belnr = wa_tab-belnr.
      select  BELNR dmbtr SHKZG from bseg into table it_bseg where GJAHR = GJAHR and BUKRS = '3000' and KOSTL = v_koset1 and HKONT = v_kstar1.


      if it_bseg is not initial.
        select belnr  from bkpf into table it_bkpf for all entries in it_bseg where belnr = it_bseg-belnr and BSTAT ne '' and GJAHR = GJAHR and BUKRS = '3000'  .
        select belnr  from bkpf into table it_bkpf1 for all entries in it_bseg where belnr = it_bseg-belnr and MONAT in periv and GJAHR = GJAHR and BUKRS = '3000'  .
      endif.
      loop at it_bkpf.    "deleting document no of Document status is 'D'.
*      delete it_bseg from it_bkpf .
        read table it_bseg into wa_bseg with key belnr = it_bkpf-belnr.
        if sy-subrc = 0.
          delete it_bseg  where belnr = wa_bseg-belnr. "WITH TABLE KEY carrid = p_carrid.
        endif.
      endloop.
      clear : v_koset1,v_kstar1.
      loop at it_bseg into wa_bseg. "deleting document no of not in the given period

        read table it_bkpf1  with key belnr = wa_bseg-belnr.

        if sy-subrc ne 0.

          delete it_bseg  where belnr = wa_bseg-belnr.

        endif.

      endloop.
      refresh : it_bkpf,it_bkpf1.

*****************************************************************************************************
*    loop at it_tab into wa_tab where kstar = wa_tab1-kstar." and objnr+12(4) = wa_tab1-KOset .

      loop at it_bseg into wa_bseg.
        wa_tab1-WTGBTR =   wa_bseg-dmbtr.
        if wa_bseg-shkzg = 'H'.
*      data : dmbtr type char10.
*          dmbtr = wa_bseg-dmbtr.
      wa_tab1-WTGBTR =   wa_bseg-dmbtr.
      wa_tab1-SHKZG = 'H'.
*          concatenate '-' dmbtr  into wa_tab1-WTGBTR.
*          condense wa_tab1-wtgbtr.
        else.
          wa_tab1-WTGBTR =   wa_bseg-dmbtr.
          wa_tab1-SHKZG = 'S'.
        endif.
        wa_tab1-belnr   = wa_bseg-belnr.

        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            INPUT  = wa_tab1-belnr
          IMPORTING
            OUTPUT = wa_tab1-belnr.
*    endloop.

*************************************************************Plan Amount
        if sy-tabix = 1.

          select  WTG001
         WTG002
         WTG003
         WTG004
         WTG005
         WTG006
         WTG007
         WTG008
         WTG009
         WTG010
         WTG011
         WTG012
         WTG013
         WTG014
         WTG015
         WTG016 from cosp into table it_cosp where OBJNR = wa_tab-objnr and GJAHR = GJAHR and WRTTP = '01' and KSTAR = wa_tab-KSTAR.


          loop at it_cosp into wa_cosp.

            perl = periv-low.
            perh = periv-high.

            case perl.
              when '001'.
                wa_tab1-plan = wa_cosp-WTG001.
                case perh.
                  when '002'.
                    wa_tab1-plan = wa_cosp-WTG001 + wa_cosp-WTG002.
                  when '003'.
                    wa_tab1-plan = wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '004'.
                    wa_tab1-plan = wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '005'.
                    wa_tab1-plan = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '006'.
                    wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '007'.
                    wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '008'.
                    wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '009'.
                    wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '010'.
                    wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001..
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001...
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001....
                endcase.
              when '002'.
                wa_tab1-plan =  wa_cosp-WTG002.
                case perh.
                  when '003'.
                    wa_tab1-plan = wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '004'.
                    wa_tab1-plan = wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                  when '005'.
                    wa_tab1-plan = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '006'.
                    wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '007'.
                    wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '008'.
                    wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '009'.
                    wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                  when '010'.
                    wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                endcase.
              when '003'.
                wa_tab1-plan =  wa_cosp-WTG003.
                case perh.

                  when '004'.
                    wa_tab1-plan = wa_cosp-WTG004 + wa_cosp-WTG003.
                  when '005'.
                    wa_tab1-plan = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '006'.
                    wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                  when '007'.
                    wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                  when '008'.
                    wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '009'.
                    wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '010'.
                    wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                endcase.

              when '004'.
                wa_tab1-plan =  wa_cosp-WTG004.
                case perh.

                  when '005'.
                    wa_tab1-plan = wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '006'.
                    wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '007'.
                    wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '008'.
                    wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004  .
                  when '009'.
                    wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004.
                  when '010'.
                    wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                endcase.

              when '005'.
                wa_tab1-plan =  wa_cosp-WTG005.
                case perh.

                  when '006'.
                    wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 .
                  when '007'.
                    wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                  when '008'.
                    wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                  when '009'.
                    wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005.
                  when '010'.
                    wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005.
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005  .
                endcase.

              when '006'.
                wa_tab1-plan =  wa_cosp-WTG006.
                case perh.

                  when '007'.
                    wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 .
                  when '008'.
                    wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006  .
                  when '009'.
                    wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006.
                  when '010'.
                    wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 .
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006  .
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006   .
                endcase.

              when '007'.
                wa_tab1-plan =  wa_cosp-WTG007.
                case perh.

                  when '008'.
                    wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007  .
                  when '009'.
                    wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 .
                  when '010'.
                    wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 .
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007  .
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007  .
                endcase.

              when '008'.
                wa_tab1-plan =  wa_cosp-WTG008.
                case perh.
                  when '009'.
                    wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008  .
                  when '010'.
                    wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008.
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 .
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008  .
                endcase.
              when '009'.
                wa_tab1-plan =  wa_cosp-WTG009.
                case perh.
                  when '010'.
                    wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 .
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 .
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009  .
                endcase.

              when '010'.
                wa_tab1-plan =  wa_cosp-WTG010.
                case perh.
                  when '011'.
                    wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010.
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010.
                endcase.

              when '011'.
                wa_tab1-plan =  wa_cosp-WTG011.
                case perh.
                  when '012'.
                    wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011.
                endcase.

              when '012'.
                wa_tab1-plan =  wa_cosp-WTG012.

            endcase.
*          wa_tab1-plan = wa_cosp-WTG001 + wa_cosp-WTG002 + wa_cosp-WTG003 + wa_cosp-WTG004 + wa_cosp-WTG005 + wa_cosp-WTG006 + wa_cosp-WTG007 + wa_cosp-WTG008 +
*          wa_cosp-WTG009 + wa_cosp-WTG010 + wa_cosp-WTG011 + wa_cosp-WTG012 + wa_cosp-WTG013 + wa_cosp-WTG014 + wa_cosp-WTG015 + wa_cosp-WTG016.

*      endif.
          endloop.

          refresh : it_cosp.
          clear : wa_cosp,perl,perh.

************************************************************************

***********************************************************************Commitment Amount

          select  WTG001
          WTG002
          WTG003
          WTG004
          WTG005
          WTG006
          WTG007
          WTG008
          WTG009
          WTG010
          WTG011
          WTG012
          WTG013
          WTG014
          WTG015
          WTG016 from cosp into table it_cosp where OBJNR = wa_tab-objnr and GJAHR = GJAHR and WRTTP = '22' and KSTAR = wa_tab-KSTAR.

          loop at it_cosp into wa_cosp.

            perl = periv-low.
            perh = periv-high.
            case perl.
              when '001'.
                wa_tab1-commit = wa_cosp-WTG001.
                case perh.
                  when '002'.
                    wa_tab1-commit = wa_cosp-WTG001 + wa_cosp-WTG002.
                  when '003'.
                    wa_tab1-commit = wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '004'.
                    wa_tab1-commit = wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '005'.
                    wa_tab1-commit = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '006'.
                    wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '007'.
                    wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '008'.
                    wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '009'.
                    wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                  when '010'.
                    wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001..
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001...
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001....
                endcase.
              when '002'.
                wa_tab1-commit =  wa_cosp-WTG002.
                case perh.
                  when '003'.
                    wa_tab1-commit = wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '004'.
                    wa_tab1-commit = wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                  when '005'.
                    wa_tab1-commit = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '006'.
                    wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '007'.
                    wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '008'.
                    wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '009'.
                    wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                  when '010'.
                    wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                endcase.
              when '003'.
                wa_tab1-commit =  wa_cosp-WTG003.
                case perh.

                  when '004'.
                    wa_tab1-commit = wa_cosp-WTG004 + wa_cosp-WTG003.
                  when '005'.
                    wa_tab1-commit = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '006'.
                    wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                  when '007'.
                    wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                  when '008'.
                    wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '009'.
                    wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '010'.
                    wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                endcase.

              when '004'.
                wa_tab1-commit =  wa_cosp-WTG004.
                case perh.

                  when '005'.
                    wa_tab1-commit = wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '006'.
                    wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '007'.
                    wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '008'.
                    wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004  .
                  when '009'.
                    wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004.
                  when '010'.
                    wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                endcase.

              when '005'.
                wa_tab1-commit =  wa_cosp-WTG005.
                case perh.

                  when '006'.
                    wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 .
                  when '007'.
                    wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                  when '008'.
                    wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                  when '009'.
                    wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005.
                  when '010'.
                    wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005.
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005  .
                endcase.

              when '006'.
                wa_tab1-commit =  wa_cosp-WTG006.
                case perh.

                  when '007'.
                    wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 .
                  when '008'.
                    wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006  .
                  when '009'.
                    wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006.
                  when '010'.
                    wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 .
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006  .
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006   .
                endcase.

              when '007'.
                wa_tab1-commit =  wa_cosp-WTG007.
                case perh.

                  when '008'.
                    wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007  .
                  when '009'.
                    wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 .
                  when '010'.
                    wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 .
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007  .
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007  .
                endcase.

              when '008'.
                wa_tab1-commit =  wa_cosp-WTG008.
                case perh.
                  when '009'.
                    wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008  .
                  when '010'.
                    wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008.
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 .
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008  .
                endcase.
              when '009'.
                wa_tab1-commit =  wa_cosp-WTG009.
                case perh.
                  when '010'.
                    wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 .
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 .
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009  .
                endcase.

              when '010'.
                wa_tab1-commit =  wa_cosp-WTG010.
                case perh.
                  when '011'.
                    wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010.
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010.
                endcase.

              when '011'.
                wa_tab1-commit =  wa_cosp-WTG011.
                case perh.
                  when '012'.
                    wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011.
                endcase.

              when '012'.
                wa_tab1-commit =  wa_cosp-WTG012.

            endcase.

*          wa_tab1-commit = wa_cosp-WTG001 + wa_cosp-WTG002 + wa_cosp-WTG003 + wa_cosp-WTG004 + wa_cosp-WTG005 + wa_cosp-WTG006 + wa_cosp-WTG007 + wa_cosp-WTG008 +
*          wa_cosp-WTG009 + wa_cosp-WTG010 + wa_cosp-WTG011 + wa_cosp-WTG012 + wa_cosp-WTG013 + wa_cosp-WTG014 + wa_cosp-WTG015 + wa_cosp-WTG016.
          endloop.

          refresh : it_cosp.
          clear : wa_cosp.

        endif.
***********************************************************************
        append wa_tab1 to it_tab1.

        clear : wa_tab1-plan,wa_tab1-commit,wa_tab,wa_bseg.


      endloop.

      refresh it_bseg.
      clear : wa_bseg,wa_tab1.

    endloop.
    clear : v_kstar,v_koset.

*endloop.
************************************************************************************************************************************

************************************************************************************Internal Postings value type = '04'(Actual Amount) Value type = '01' (Plan Amount)

***************************************Actual Amount
    select
    objnr
    KSTAR
    WTG001
    WTG002
    WTG003
    WTG004
    WTG005
    WTG006
    WTG007
    WTG008
    WTG009
    WTG010
    WTG011
    WTG012
    WTG013
    WTG014
    WTG015
    WTG016 from coss into table it_coss where OBJNR = v_kostl1 and GJAHR = GJAHR and WRTTP = '04' ."and KSTAR = wa_tab-KSTAR.

*wa_tab1-WTGB.
    loop at it_coss into wa_coss.
      perl = periv-low.
      perh = periv-high.
      case perl.
        when '001'.
          wa_tab1-WTGBTR = wa_coss-WTG001.
          case perh.
            when '002'.
              wa_tab1-WTGBTR = wa_coss-WTG001 + wa_coss-WTG002.
            when '003'.
              wa_tab1-WTGBTR = wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '004'.
              wa_tab1-WTGBTR = wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '005'.
              wa_tab1-WTGBTR = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '006'.
              wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '007'.
              wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '008'.
              wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '009'.
              wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '010'.
              wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001..
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001...
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001....
          endcase.
        when '002'.
          wa_tab1-WTGBTR =  wa_coss-WTG002.
          case perh.
            when '003'.
              wa_tab1-WTGBTR = wa_coss-WTG003 + wa_coss-WTG002 .
            when '004'.
              wa_tab1-WTGBTR = wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
            when '005'.
              wa_tab1-WTGBTR = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '006'.
              wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '007'.
              wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '008'.
              wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '009'.
              wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
            when '010'.
              wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
          endcase.
        when '003'.
          wa_tab1-WTGBTR =  wa_coss-WTG003.
          case perh.

            when '004'.
              wa_tab1-WTGBTR = wa_coss-WTG004 + wa_coss-WTG003.
            when '005'.
              wa_tab1-WTGBTR = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '006'.
              wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
            when '007'.
              wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
            when '008'.
              wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '009'.
              wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '010'.
              wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
          endcase.

        when '004'.
          wa_tab1-WTGBTR =  wa_coss-WTG004.
          case perh.

            when '005'.
              wa_tab1-WTGBTR = wa_coss-WTG005 + wa_coss-WTG004 .
            when '006'.
              wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
            when '007'.
              wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
            when '008'.
              wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004  .
            when '009'.
              wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004.
            when '010'.
              wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          endcase.

        when '005'.
          wa_tab1-WTGBTR =  wa_coss-WTG005.
          case perh.

            when '006'.
              wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 .
            when '007'.
              wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
            when '008'.
              wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
            when '009'.
              wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005.
            when '010'.
              wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005.
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005  .
          endcase.

        when '006'.
          wa_tab1-WTGBTR =  wa_coss-WTG006.
          case perh.

            when '007'.
              wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 .
            when '008'.
              wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006  .
            when '009'.
              wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006.
            when '010'.
              wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 .
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006  .
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006   .
          endcase.

        when '007'.
          wa_tab1-WTGBTR =  wa_coss-WTG007.
          case perh.

            when '008'.
              wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007  .
            when '009'.
              wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 .
            when '010'.
              wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 .
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007  .
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007  .
          endcase.

        when '008'.
          wa_tab1-WTGBTR =  wa_coss-WTG008.
          case perh.
            when '009'.
              wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008  .
            when '010'.
              wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008.
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 .
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008  .
          endcase.
        when '009'.
          wa_tab1-WTGBTR =  wa_coss-WTG009.
          case perh.
            when '010'.
              wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 .
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 .
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009  .
          endcase.

        when '010'.
          wa_tab1-WTGBTR =  wa_coss-WTG010.
          case perh.
            when '011'.
              wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010.
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010.
          endcase.

        when '011'.
          wa_tab1-WTGBTR =  wa_coss-WTG011.
          case perh.
            when '012'.
              wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011.
          endcase.

        when '012'.
          wa_tab1-WTGBTR =  wa_coss-WTG012.

      endcase.
*  endif.
*    wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002 + wa_cosp1-WTG003 + wa_cosp1-WTG004 + wa_cosp1-WTG005 + wa_cosp1-WTG006 + wa_cosp1-WTG007 + wa_cosp1-WTG008 +
*    wa_cosp1-WTG009 + wa_cosp1-WTG010 + wa_cosp1-WTG011 + wa_cosp1-WTG012 + wa_cosp1-WTG013 + wa_cosp1-WTG014 + wa_cosp1-WTG015 + wa_cosp1-WTG016.

      wa_tab1-KSTAR = wa_coss-KSTAR.

      select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E'  and KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          INPUT  = wa_tab1-KSTAR
        IMPORTING
          OUTPUT = wa_tab1-KSTAR.

      wa_tab1-setname = wa_leaf-setname.
      wa_tab1-KOset = wa_coss-objnr+12(4).
      wa_tab1-GJAHR = GJAHR.
      append wa_tab1 to it_tab1.

      clear : wa_cosp1,wa_tab1.

*  endif.
    endloop.

******************************************************************************Plan Amount
    refresh : it_coss.
    clear wa_coss.
    select
    objnr
    KSTAR
    WTG001
    WTG002
    WTG003
    WTG004
    WTG005
    WTG006
    WTG007
    WTG008
    WTG009
    WTG010
    WTG011
    WTG012
    WTG013
    WTG014
    WTG015
    WTG016 from coss into table it_coss where OBJNR = v_kostl1 and GJAHR = GJAHR and WRTTP = '01' ."and KSTAR = wa_tab-KSTAR.

*wa_tab1-WTGB.
    loop at it_coss into wa_coss.
      perl = periv-low.
      perh = periv-high.
      case perl.
        when '001'.
          wa_tab1-plan = wa_coss-WTG001.
          case perh.
            when '002'.
              wa_tab1-plan = wa_coss-WTG001 + wa_coss-WTG002.
            when '003'.
              wa_tab1-plan = wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '004'.
              wa_tab1-plan = wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '005'.
              wa_tab1-plan = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '006'.
              wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '007'.
              wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '008'.
              wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '009'.
              wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
            when '010'.
              wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001..
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001...
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001....
          endcase.
        when '002'.
          wa_tab1-plan =  wa_coss-WTG002.
          case perh.
            when '003'.
              wa_tab1-plan = wa_coss-WTG003 + wa_coss-WTG002 .
            when '004'.
              wa_tab1-plan = wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
            when '005'.
              wa_tab1-plan = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '006'.
              wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '007'.
              wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '008'.
              wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '009'.
              wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
            when '010'.
              wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
          endcase.
        when '003'.
          wa_tab1-plan =  wa_coss-WTG003.
          case perh.

            when '004'.
              wa_tab1-plan = wa_coss-WTG004 + wa_coss-WTG003.
            when '005'.
              wa_tab1-plan = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '006'.
              wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
            when '007'.
              wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
            when '008'.
              wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '009'.
              wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '010'.
              wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
          endcase.

        when '004'.
          wa_tab1-plan =  wa_coss-WTG004.
          case perh.

            when '005'.
              wa_tab1-plan = wa_coss-WTG005 + wa_coss-WTG004 .
            when '006'.
              wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
            when '007'.
              wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
            when '008'.
              wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004  .
            when '009'.
              wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004.
            when '010'.
              wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          endcase.

        when '005'.
          wa_tab1-plan =  wa_coss-WTG005.
          case perh.

            when '006'.
              wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 .
            when '007'.
              wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
            when '008'.
              wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
            when '009'.
              wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005.
            when '010'.
              wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005.
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005  .
          endcase.

        when '006'.
          wa_tab1-plan =  wa_coss-WTG006.
          case perh.

            when '007'.
              wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 .
            when '008'.
              wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006  .
            when '009'.
              wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006.
            when '010'.
              wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 .
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006  .
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006   .
          endcase.

        when '007'.
          wa_tab1-plan =  wa_coss-WTG007.
          case perh.

            when '008'.
              wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007  .
            when '009'.
              wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 .
            when '010'.
              wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 .
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007  .
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007  .
          endcase.

        when '008'.
          wa_tab1-plan =  wa_coss-WTG008.
          case perh.
            when '009'.
              wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008  .
            when '010'.
              wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008.
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 .
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008  .
          endcase.
        when '009'.
          wa_tab1-plan =  wa_coss-WTG009.
          case perh.
            when '010'.
              wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 .
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 .
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009  .
          endcase.

        when '010'.
          wa_tab1-plan =  wa_coss-WTG010.
          case perh.
            when '011'.
              wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010.
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010.
          endcase.

        when '011'.
          wa_tab1-plan =  wa_coss-WTG011.
          case perh.
            when '012'.
              wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011.
          endcase.

        when '012'.
          wa_tab1-plan =  wa_coss-WTG012.

      endcase.
*  endif.
*    wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002 + wa_cosp1-WTG003 + wa_cosp1-WTG004 + wa_cosp1-WTG005 + wa_cosp1-WTG006 + wa_cosp1-WTG007 + wa_cosp1-WTG008 +
*    wa_cosp1-WTG009 + wa_cosp1-WTG010 + wa_cosp1-WTG011 + wa_cosp1-WTG012 + wa_cosp1-WTG013 + wa_cosp1-WTG014 + wa_cosp1-WTG015 + wa_cosp1-WTG016.

      wa_tab1-KSTAR = wa_coss-KSTAR.

      select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E'  and KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          INPUT  = wa_tab1-KSTAR
        IMPORTING
          OUTPUT = wa_tab1-KSTAR.

      wa_tab1-setname = wa_leaf-setname.
      wa_tab1-KOset = wa_coss-objnr+12(4).
      wa_tab1-GJAHR = GJAHR.
      append wa_tab1 to it_tab1.

      clear : wa_cosp1,wa_tab1.

*  endif.
    endloop.



***********************************************************************************************************************************
***********************************************************************************Commitment Amount for no actuall amount


*loop at it_leaf into wa_leaf.

    select
      objnr
    KSTAR
    WTG001
    WTG002
    WTG003
    WTG004
    WTG005
    WTG006
    WTG007
    WTG008
    WTG009
    WTG010
    WTG011
    WTG012
    WTG013
    WTG014
    WTG015
    WTG016 from cosp into table it_cosp1 where OBJNR = v_kostl1 and GJAHR = GJAHR and WRTTP = '21' ."and KSTAR = wa_tab-KSTAR.

    loop at it_cosp1 into wa_cosp1.

*  if wa_tab-objnr+0(12) = 'KS2000000000' and wa_tab-objnr+12(4) >= koset-low and wa_tab-objnr+12(4) <= koset-high.
      perl = periv-low.
      perh = periv-high.
      case perl.
        when '001'.
          wa_tab1-commit = wa_cosp1-WTG001.
          case perh.
            when '002'.
              wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002.
            when '003'.
              wa_tab1-commit = wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
            when '004'.
              wa_tab1-commit = wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
            when '005'.
              wa_tab1-commit = wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
            when '006'.
              wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
            when '007'.
              wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
            when '008'.
              wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
            when '009'.
              wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
            when '010'.
              wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001..
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001...
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001....
          endcase.
        when '002'.
          wa_tab1-commit =  wa_cosp1-WTG002.
          case perh.
            when '003'.
              wa_tab1-commit = wa_cosp1-WTG003 + wa_cosp1-WTG002 .
            when '004'.
              wa_tab1-commit = wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002.
            when '005'.
              wa_tab1-commit = wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
            when '006'.
              wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
            when '007'.
              wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
            when '008'.
              wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
            when '009'.
              wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002.
            when '010'.
              wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002.
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002.
          endcase.
        when '003'.
          wa_tab1-commit =  wa_cosp1-WTG003.
          case perh.

            when '004'.
              wa_tab1-commit = wa_cosp1-WTG004 + wa_cosp1-WTG003.
            when '005'.
              wa_tab1-commit = wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
            when '006'.
              wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003.
            when '007'.
              wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003.
            when '008'.
              wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
            when '009'.
              wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
            when '010'.
              wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003.
          endcase.

        when '004'.
          wa_tab1-commit =  wa_cosp1-WTG004.
          case perh.

            when '005'.
              wa_tab1-commit = wa_cosp1-WTG005 + wa_cosp1-WTG004 .
            when '006'.
              wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
            when '007'.
              wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
            when '008'.
              wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004  .
            when '009'.
              wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004.
            when '010'.
              wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
          endcase.

        when '005'.
          wa_tab1-commit =  wa_cosp1-WTG005.
          case perh.

            when '006'.
              wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 .
            when '007'.
              wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 .
            when '008'.
              wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 .
            when '009'.
              wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005.
            when '010'.
              wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005.
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 .
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005  .
          endcase.

        when '006'.
          wa_tab1-commit =  wa_cosp1-WTG006.
          case perh.

            when '007'.
              wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 .
            when '008'.
              wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006  .
            when '009'.
              wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006.
            when '010'.
              wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 .
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006  .
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006   .
          endcase.

        when '007'.
          wa_tab1-commit =  wa_cosp1-WTG007.
          case perh.

            when '008'.
              wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007  .
            when '009'.
              wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 .
            when '010'.
              wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 .
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007  .
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007  .
          endcase.

        when '008'.
          wa_tab1-commit =  wa_cosp1-WTG008.
          case perh.
            when '009'.
              wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008  .
            when '010'.
              wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008.
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 .
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008  .
          endcase.
        when '009'.
          wa_tab1-commit =  wa_cosp1-WTG009.
          case perh.
            when '010'.
              wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 .
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 .
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009  .
          endcase.

        when '010'.
          wa_tab1-commit =  wa_cosp1-WTG010.
          case perh.
            when '011'.
              wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010.
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010.
          endcase.

        when '011'.
          wa_tab1-commit =  wa_cosp1-WTG011.
          case perh.
            when '012'.
              wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011.
          endcase.

        when '012'.
          wa_tab1-commit =  wa_cosp1-WTG012.

      endcase.
*  endif.
*    wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002 + wa_cosp1-WTG003 + wa_cosp1-WTG004 + wa_cosp1-WTG005 + wa_cosp1-WTG006 + wa_cosp1-WTG007 + wa_cosp1-WTG008 +
*    wa_cosp1-WTG009 + wa_cosp1-WTG010 + wa_cosp1-WTG011 + wa_cosp1-WTG012 + wa_cosp1-WTG013 + wa_cosp1-WTG014 + wa_cosp1-WTG015 + wa_cosp1-WTG016.

      wa_tab1-KSTAR = wa_cosp1-KSTAR.

      select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E'  and KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          INPUT  = wa_tab1-KSTAR
        IMPORTING
          OUTPUT = wa_tab1-KSTAR.

      wa_tab1-setname = wa_leaf-setname.
      wa_tab1-KOset = wa_cosp1-objnr+12(4).
      wa_tab1-GJAHR = GJAHR.
      append wa_tab1 to it_tab1.

      clear : wa_cosp1,wa_tab1.

*  endif.
    endloop.

*endloop.

*********************************************************************************Plan Amount for no actual amount.



    select
     objnr
    KSTAR
    WTG001
    WTG002
    WTG003
    WTG004
    WTG005
    WTG006
    WTG007
    WTG008
    WTG009
    WTG010
    WTG011
    WTG012
    WTG013
    WTG014
    WTG015
    WTG016 from cosp into table it_cosp2  where OBJNR = v_kostl1 and GJAHR = GJAHR and WRTTP = '01' .

    delete adjacent duplicates from it_tab comparing kstar.

    loop at it_tab into wa_tab.

      loop at it_cosp2 into wa_cosp2 where  kstar = wa_tab-kstar.

        delete table it_cosp2 from wa_cosp2.

      endloop.
    endloop.

    loop at it_cosp2 into wa_cosp2.

*    check wa_cosp2-objnr+12(4) ne v_koset.
*     wa_tab1-KSTAR = wa_cosp2-KSTAR.
      check wa_cosp2-kstar ne v_kstar.
*      if wa_cosp2-objnr+0(12) = 'KS2000000000' and wa_cosp2-objnr+12(4) >= koset-low and wa_cosp2-objnr+12(4) <= koset-high.

      v_koset = wa_cosp2-objnr+12(4).
      wa_tab1-KOset = wa_cosp2-objnr+12(4).
      wa_tab1-GJAHR = GJAHR.
      wa_tab1-KSTAR = wa_cosp2-KSTAR.
      v_kstar = wa_cosp2-KSTAR.
      wa_tab1-setname = wa_leaf-setname.
      select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E' and   KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

      loop at it_cosp2 into wa_cosp2 where kstar = wa_tab1-KSTAR." objnr+0(12) = 'KS2000000000' and objnr+12(4) = wa_tab1-KOset.

        perl = periv-low.
        perh = periv-high.

        case perl.
          when '001'.
            wa_tab1-plan = wa_cosp2-WTG001.
            case perh.
              when '002'.
                wa_tab1-plan = wa_cosp2-WTG001 + wa_cosp2-WTG002.
              when '003'.
                wa_tab1-plan = wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
              when '004'.
                wa_tab1-plan = wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
              when '005'.
                wa_tab1-plan = wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
              when '006'.
                wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
              when '007'.
                wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
              when '008'.
                wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
              when '009'.
                wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
              when '010'.
                wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001..
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001...
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001....
            endcase.
          when '002'.
            wa_tab1-plan =  wa_cosp-WTG002.
            case perh.
              when '003'.
                wa_tab1-plan = wa_cosp2-WTG003 + wa_cosp2-WTG002 .
              when '004'.
                wa_tab1-plan = wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp-WTG002.
              when '005'.
                wa_tab1-plan = wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
              when '006'.
                wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
              when '007'.
                wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
              when '008'.
                wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
              when '009'.
                wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002.
              when '010'.
                wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002.
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002.
            endcase.
          when '003'.
            wa_tab1-plan =  wa_cosp2-WTG003.
            case perh.

              when '004'.
                wa_tab1-plan = wa_cosp2-WTG004 + wa_cosp2-WTG003.
              when '005'.
                wa_tab1-plan = wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
              when '006'.
                wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003.
              when '007'.
                wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003.
              when '008'.
                wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
              when '009'.
                wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
              when '010'.
                wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003.
            endcase.

          when '004'.
            wa_tab1-plan =  wa_cosp2-WTG004.
            case perh.

              when '005'.
                wa_tab1-plan = wa_cosp2-WTG005 + wa_cosp2-WTG004 .
              when '006'.
                wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
              when '007'.
                wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
              when '008'.
                wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004  .
              when '009'.
                wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004.
              when '010'.
                wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
            endcase.

          when '005'.
            wa_tab1-plan =  wa_cosp2-WTG005.
            case perh.

              when '006'.
                wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp2-WTG005 .
              when '007'.
                wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 .
              when '008'.
                wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 .
              when '009'.
                wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005.
              when '010'.
                wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005.
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 .
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005  .
            endcase.

          when '006'.
            wa_tab1-plan =  wa_cosp2-WTG006.
            case perh.

              when '007'.
                wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 .
              when '008'.
                wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006  .
              when '009'.
                wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006.
              when '010'.
                wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 .
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006  .
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006   .
            endcase.

          when '007'.
            wa_tab1-plan =  wa_cosp2-WTG007.
            case perh.

              when '008'.
                wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007  .
              when '009'.
                wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 .
              when '010'.
                wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 .
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007  .
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007  .
            endcase.

          when '008'.
            wa_tab1-plan =  wa_cosp2-WTG008.
            case perh.
              when '009'.
                wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008  .
              when '010'.
                wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008.
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 .
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008  .
            endcase.
          when '009'.
            wa_tab1-plan =  wa_cosp2-WTG009.
            case perh.
              when '010'.
                wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 .
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 .
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009  .
            endcase.

          when '010'.
            wa_tab1-plan =  wa_cosp2-WTG010.
            case perh.
              when '011'.
                wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010.
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010.
            endcase.

          when '011'.
            wa_tab1-plan =  wa_cosp2-WTG011.
            case perh.
              when '012'.
                wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011.
            endcase.

          when '012'.
            wa_tab1-plan =  wa_cosp2-WTG012.

        endcase.
*      wa_tab1-plan = wa_cosp2-WTG001 + wa_cosp2-WTG002 + wa_cosp2-WTG003 + wa_cosp2-WTG004 + wa_cosp2-WTG005 + wa_cosp2-WTG006 + wa_cosp2-WTG007 + wa_cosp2-WTG008 +
*      wa_cosp2-WTG009 + wa_cosp2-WTG010 + wa_cosp2-WTG011 + wa_cosp2-WTG012 + wa_cosp2-WTG013 + wa_cosp2-WTG014 + wa_cosp2-WTG015 + wa_cosp2-WTG016.
      endloop.


      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          INPUT  = wa_tab1-KSTAR
        IMPORTING
          OUTPUT = wa_tab1-KSTAR.



      append wa_tab1 to it_tab1.

      clear : wa_cosp2,wa_tab1.
*  endif.
    endloop.
    clear : v_koset,v_kstar,wa_leaf.
  endloop.
else.
******************************************************************************************************************************cost center wise details
  concatenate 'KS2000000000' koset into v_kostl1.

  refresh : it_tab.


  select BELNR WTGBTR KSTAR OBJNR into table it_tab from coep  where GJAHR =  GJAHR and KOKRS = kokre and  PERIO in periv and objnr = v_kostl1.

*select KSTAR OBJNR from coss appending CORRESPONDING FIELDS OF TABLE  it_tab  where GJAHR =  GJAHR  and objnr = v_kostl1..

*  select   into table it_tab from coep  where GJAHR =  GJAHR and KOKRS = kokre and  PERIO in periv and objnr = v_kostl1.

  sort it_tab by kstar objnr.


  loop at it_tab into wa_tab.


    check wa_tab-kstar ne v_kstar.

*    wa_tab1-setname = wa_leaf-setname.

    wa_tab1-KSTAR = wa_tab-KSTAR.

    select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E' and KSTAR = wa_tab-KSTAR.

    v_kstar = wa_tab-KSTAR.

    v_koset = wa_tab-objnr+12(4).

    wa_tab1-KOset = wa_tab-objnr+12(4).
    wa_tab1-GJAHR = GJAHR.

*****************************************************************************************************Individual documents for the actual amount
*  data : v_kstar1 type bseg-hkont,
*         v_koset1 type bseg-kostl.


    v_kstar1 = wa_tab-KSTAR.

    v_koset1 = wa_tab-objnr+12(4).

    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        INPUT  = v_kstar1
      IMPORTING
        OUTPUT = v_kstar1.

    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        INPUT  = v_koset1
      IMPORTING
        OUTPUT = v_koset1.


    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        INPUT  = wa_tab1-KSTAR
      IMPORTING
        OUTPUT = wa_tab1-KSTAR.



*    wa_tab1-belnr = wa_tab-belnr.
    select  BELNR dmbtr SHKZG from bseg  into table it_bseg where GJAHR = GJAHR and BUKRS = '3000' and KOSTL = v_koset1
            and HKONT = v_kstar1 .

*    data : begin of it_bkpf occurs 0,
*          belnr type bkpf-belnr,
*      end of it_bkpf.
*
*    data : begin of it_bkpf1 occurs 0,
*    belnr type bkpf-belnr,
*  end of it_bkpf1.

    if it_bseg is not initial.
      select belnr  from bkpf into table it_bkpf for all entries in it_bseg where belnr = it_bseg-belnr and BSTAT ne '' and GJAHR = GJAHR and BUKRS = '3000'  .
      select belnr  from bkpf into table it_bkpf1 for all entries in it_bseg where belnr = it_bseg-belnr and MONAT in periv and GJAHR = GJAHR and BUKRS = '3000'  .
    endif.
    loop at it_bkpf.    "deleting document no of Document status is 'D'.
*      delete it_bseg from it_bkpf .
      read table it_bseg into wa_bseg with key belnr = it_bkpf-belnr.
      if sy-subrc = 0.
        delete it_bseg  where belnr = wa_bseg-belnr. "WITH TABLE KEY carrid = p_carrid.
      endif.
    endloop.
    clear : v_koset1,v_kstar1.

    loop at it_bseg into wa_bseg. "deleting document no of not in the given period

      read table it_bkpf1  with key belnr = wa_bseg-belnr.

      if sy-subrc ne 0.

        delete it_bseg  where belnr = wa_bseg-belnr.

      endif.

    endloop.
    refresh : it_bkpf,it_bkpf1.
*****************************************************************************************************
*    loop at it_tab into wa_tab where kstar = wa_tab1-kstar." and objnr+12(4) = wa_tab1-KOset .

    loop at it_bseg into wa_bseg.

*      wa_tab1-WTGBTR =   wa_bseg-wtgbtr.
      if wa_bseg-shkzg = 'H'.
*        data : dmbtr type char10.
*        dmbtr = wa_bseg-dmbtr.
      wa_tab1-WTGBTR =   wa_bseg-dmbtr.
*        concatenate '-' dmbtr  into wa_tab1-WTGBTR.
*        condense wa_tab1-wtgbtr.
      wa_tab1-SHKZG = 'H'.
      else.
        wa_tab1-WTGBTR =   wa_bseg-dmbtr.
        wa_tab1-SHKZG = 'S'.
      endif.
      wa_tab1-belnr   = wa_bseg-belnr.

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          INPUT  = wa_tab1-belnr
        IMPORTING
          OUTPUT = wa_tab1-belnr.
*    endloop.

*************************************************************Plan Amount
      if sy-tabix = 1.

        select  WTG001
       WTG002
       WTG003
       WTG004
       WTG005
       WTG006
       WTG007
       WTG008
       WTG009
       WTG010
       WTG011
       WTG012
       WTG013
       WTG014
       WTG015
       WTG016 from cosp into table it_cosp where OBJNR = wa_tab-objnr and GJAHR = GJAHR and WRTTP = '01' and KSTAR = wa_tab-KSTAR.

*        data : perl type char3,
*               perh type char3.




        loop at it_cosp into wa_cosp.

          perl = periv-low.
          perh = periv-high.

          case perl.
            when '001'.
              wa_tab1-plan = wa_cosp-WTG001.
              case perh.
                when '002'.
                  wa_tab1-plan = wa_cosp-WTG001 + wa_cosp-WTG002.
                when '003'.
                  wa_tab1-plan = wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '004'.
                  wa_tab1-plan = wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '005'.
                  wa_tab1-plan = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '006'.
                  wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '007'.
                  wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '008'.
                  wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '009'.
                  wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '010'.
                  wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001..
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001...
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001....
              endcase.
            when '002'.
              wa_tab1-plan =  wa_cosp-WTG002.
              case perh.
                when '003'.
                  wa_tab1-plan = wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '004'.
                  wa_tab1-plan = wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                when '005'.
                  wa_tab1-plan = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '006'.
                  wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '007'.
                  wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '008'.
                  wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '009'.
                  wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                when '010'.
                  wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
              endcase.
            when '003'.
              wa_tab1-plan =  wa_cosp-WTG003.
              case perh.

                when '004'.
                  wa_tab1-plan = wa_cosp-WTG004 + wa_cosp-WTG003.
                when '005'.
                  wa_tab1-plan = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '006'.
                  wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                when '007'.
                  wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                when '008'.
                  wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '009'.
                  wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '010'.
                  wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
              endcase.

            when '004'.
              wa_tab1-plan =  wa_cosp-WTG004.
              case perh.

                when '005'.
                  wa_tab1-plan = wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '006'.
                  wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '007'.
                  wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '008'.
                  wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004  .
                when '009'.
                  wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004.
                when '010'.
                  wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
              endcase.

            when '005'.
              wa_tab1-plan =  wa_cosp-WTG005.
              case perh.

                when '006'.
                  wa_tab1-plan = wa_cosp-WTG006 + wa_cosp-WTG005 .
                when '007'.
                  wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                when '008'.
                  wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                when '009'.
                  wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005.
                when '010'.
                  wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005.
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005  .
              endcase.

            when '006'.
              wa_tab1-plan =  wa_cosp-WTG006.
              case perh.

                when '007'.
                  wa_tab1-plan = wa_cosp-WTG007 + wa_cosp-WTG006 .
                when '008'.
                  wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006  .
                when '009'.
                  wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006.
                when '010'.
                  wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 .
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006  .
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006   .
              endcase.

            when '007'.
              wa_tab1-plan =  wa_cosp-WTG007.
              case perh.

                when '008'.
                  wa_tab1-plan = wa_cosp-WTG008 + wa_cosp-WTG007  .
                when '009'.
                  wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 .
                when '010'.
                  wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 .
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007  .
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007  .
              endcase.

            when '008'.
              wa_tab1-plan =  wa_cosp-WTG008.
              case perh.
                when '009'.
                  wa_tab1-plan = wa_cosp-WTG009 + wa_cosp-WTG008  .
                when '010'.
                  wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008.
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 .
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008  .
              endcase.
            when '009'.
              wa_tab1-plan =  wa_cosp-WTG009.
              case perh.
                when '010'.
                  wa_tab1-plan = wa_cosp-WTG010 + wa_cosp-WTG009 .
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 .
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009  .
              endcase.

            when '010'.
              wa_tab1-plan =  wa_cosp-WTG010.
              case perh.
                when '011'.
                  wa_tab1-plan = wa_cosp-WTG011 + wa_cosp-WTG010.
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010.
              endcase.

            when '011'.
              wa_tab1-plan =  wa_cosp-WTG011.
              case perh.
                when '012'.
                  wa_tab1-plan = wa_cosp-WTG012 + wa_cosp-WTG011.
              endcase.

            when '012'.
              wa_tab1-plan =  wa_cosp-WTG012.

          endcase.
*          wa_tab1-plan = wa_cosp-WTG001 + wa_cosp-WTG002 + wa_cosp-WTG003 + wa_cosp-WTG004 + wa_cosp-WTG005 + wa_cosp-WTG006 + wa_cosp-WTG007 + wa_cosp-WTG008 +
*          wa_cosp-WTG009 + wa_cosp-WTG010 + wa_cosp-WTG011 + wa_cosp-WTG012 + wa_cosp-WTG013 + wa_cosp-WTG014 + wa_cosp-WTG015 + wa_cosp-WTG016.

*      endif.
        endloop.

        refresh : it_cosp.
        clear : wa_cosp,perl,perh.

************************************************************************

***********************************************************************Commitment Amount

        select  WTG001
        WTG002
        WTG003
        WTG004
        WTG005
        WTG006
        WTG007
        WTG008
        WTG009
        WTG010
        WTG011
        WTG012
        WTG013
        WTG014
        WTG015
        WTG016 from cosp into table it_cosp where OBJNR = wa_tab-objnr and GJAHR = GJAHR and WRTTP = '22' and KSTAR = wa_tab-KSTAR.

        loop at it_cosp into wa_cosp.

          perl = periv-low.
          perh = periv-high.
          case perl.
            when '001'.
              wa_tab1-commit = wa_cosp-WTG001.
              case perh.
                when '002'.
                  wa_tab1-commit = wa_cosp-WTG001 + wa_cosp-WTG002.
                when '003'.
                  wa_tab1-commit = wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '004'.
                  wa_tab1-commit = wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '005'.
                  wa_tab1-commit = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '006'.
                  wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '007'.
                  wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '008'.
                  wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '009'.
                  wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001.
                when '010'.
                  wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001..
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001...
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 + wa_cosp-WTG001....
              endcase.
            when '002'.
              wa_tab1-commit =  wa_cosp-WTG002.
              case perh.
                when '003'.
                  wa_tab1-commit = wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '004'.
                  wa_tab1-commit = wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                when '005'.
                  wa_tab1-commit = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '006'.
                  wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '007'.
                  wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '008'.
                  wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '009'.
                  wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                when '010'.
                  wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002 .
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 + wa_cosp-WTG002.
              endcase.
            when '003'.
              wa_tab1-commit =  wa_cosp-WTG003.
              case perh.

                when '004'.
                  wa_tab1-commit = wa_cosp-WTG004 + wa_cosp-WTG003.
                when '005'.
                  wa_tab1-commit = wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '006'.
                  wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                when '007'.
                  wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
                when '008'.
                  wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '009'.
                  wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '010'.
                  wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003 .
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 + wa_cosp-WTG003.
              endcase.

            when '004'.
              wa_tab1-commit =  wa_cosp-WTG004.
              case perh.

                when '005'.
                  wa_tab1-commit = wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '006'.
                  wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '007'.
                  wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '008'.
                  wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004  .
                when '009'.
                  wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004.
                when '010'.
                  wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 + wa_cosp-WTG004 .
              endcase.

            when '005'.
              wa_tab1-commit =  wa_cosp-WTG005.
              case perh.

                when '006'.
                  wa_tab1-commit = wa_cosp-WTG006 + wa_cosp-WTG005 .
                when '007'.
                  wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                when '008'.
                  wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                when '009'.
                  wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005.
                when '010'.
                  wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005.
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005 .
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 + wa_cosp-WTG005  .
              endcase.

            when '006'.
              wa_tab1-commit =  wa_cosp-WTG006.
              case perh.

                when '007'.
                  wa_tab1-commit = wa_cosp-WTG007 + wa_cosp-WTG006 .
                when '008'.
                  wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006  .
                when '009'.
                  wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006.
                when '010'.
                  wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006 .
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006  .
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 + wa_cosp-WTG006   .
              endcase.

            when '007'.
              wa_tab1-commit =  wa_cosp-WTG007.
              case perh.

                when '008'.
                  wa_tab1-commit = wa_cosp-WTG008 + wa_cosp-WTG007  .
                when '009'.
                  wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 .
                when '010'.
                  wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007 .
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007  .
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 + wa_cosp-WTG007  .
              endcase.

            when '008'.
              wa_tab1-commit =  wa_cosp-WTG008.
              case perh.
                when '009'.
                  wa_tab1-commit = wa_cosp-WTG009 + wa_cosp-WTG008  .
                when '010'.
                  wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008.
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008 .
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 + wa_cosp-WTG008  .
              endcase.
            when '009'.
              wa_tab1-commit =  wa_cosp-WTG009.
              case perh.
                when '010'.
                  wa_tab1-commit = wa_cosp-WTG010 + wa_cosp-WTG009 .
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009 .
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010 + wa_cosp-WTG009  .
              endcase.

            when '010'.
              wa_tab1-commit =  wa_cosp-WTG010.
              case perh.
                when '011'.
                  wa_tab1-commit = wa_cosp-WTG011 + wa_cosp-WTG010.
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011 + wa_cosp-WTG010.
              endcase.

            when '011'.
              wa_tab1-commit =  wa_cosp-WTG011.
              case perh.
                when '012'.
                  wa_tab1-commit = wa_cosp-WTG012 + wa_cosp-WTG011.
              endcase.

            when '012'.
              wa_tab1-commit =  wa_cosp-WTG012.

          endcase.

*          wa_tab1-commit = wa_cosp-WTG001 + wa_cosp-WTG002 + wa_cosp-WTG003 + wa_cosp-WTG004 + wa_cosp-WTG005 + wa_cosp-WTG006 + wa_cosp-WTG007 + wa_cosp-WTG008 +
*          wa_cosp-WTG009 + wa_cosp-WTG010 + wa_cosp-WTG011 + wa_cosp-WTG012 + wa_cosp-WTG013 + wa_cosp-WTG014 + wa_cosp-WTG015 + wa_cosp-WTG016.
        endloop.

        refresh : it_cosp.
        clear : wa_cosp.

      endif.
***********************************************************************
      append wa_tab1 to it_tab1.

      clear : wa_tab1-plan,wa_tab1-commit,wa_tab,wa_bseg.


    endloop.

    refresh it_bseg.
    clear : wa_bseg,wa_tab1.

  endloop.
  clear : v_kstar,v_koset.

*endloop.
************************************************************************************************************************************

************************************************************************************Internal Postings value type = '04'(Actual Amount) Value type = '01' (Plan Amount)

***************************************Actual Amount
  select
  objnr
  KSTAR
  WTG001
  WTG002
  WTG003
  WTG004
  WTG005
  WTG006
  WTG007
  WTG008
  WTG009
  WTG010
  WTG011
  WTG012
  WTG013
  WTG014
  WTG015
  WTG016 from coss into table it_coss where OBJNR = v_kostl1 and GJAHR = GJAHR and WRTTP = '04' ."and KSTAR = wa_tab-KSTAR.

*wa_tab1-WTGB.
  loop at it_coss into wa_coss.
    perl = periv-low.
    perh = periv-high.
    case perl.
      when '001'.
        wa_tab1-WTGBTR = wa_coss-WTG001.
        case perh.
          when '002'.
            wa_tab1-WTGBTR = wa_coss-WTG001 + wa_coss-WTG002.
          when '003'.
            wa_tab1-WTGBTR = wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '004'.
            wa_tab1-WTGBTR = wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '005'.
            wa_tab1-WTGBTR = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '006'.
            wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '007'.
            wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '008'.
            wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '009'.
            wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '010'.
            wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001..
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001...
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001....
        endcase.
      when '002'.
        wa_tab1-WTGBTR =  wa_coss-WTG002.
        case perh.
          when '003'.
            wa_tab1-WTGBTR = wa_coss-WTG003 + wa_coss-WTG002 .
          when '004'.
            wa_tab1-WTGBTR = wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
          when '005'.
            wa_tab1-WTGBTR = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '006'.
            wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '007'.
            wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '008'.
            wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '009'.
            wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
          when '010'.
            wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
        endcase.
      when '003'.
        wa_tab1-WTGBTR =  wa_coss-WTG003.
        case perh.

          when '004'.
            wa_tab1-WTGBTR = wa_coss-WTG004 + wa_coss-WTG003.
          when '005'.
            wa_tab1-WTGBTR = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '006'.
            wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
          when '007'.
            wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
          when '008'.
            wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '009'.
            wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '010'.
            wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
        endcase.

      when '004'.
        wa_tab1-WTGBTR =  wa_coss-WTG004.
        case perh.

          when '005'.
            wa_tab1-WTGBTR = wa_coss-WTG005 + wa_coss-WTG004 .
          when '006'.
            wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          when '007'.
            wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          when '008'.
            wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004  .
          when '009'.
            wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004.
          when '010'.
            wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
        endcase.

      when '005'.
        wa_tab1-WTGBTR =  wa_coss-WTG005.
        case perh.

          when '006'.
            wa_tab1-WTGBTR = wa_coss-WTG006 + wa_coss-WTG005 .
          when '007'.
            wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
          when '008'.
            wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
          when '009'.
            wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005.
          when '010'.
            wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005.
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005  .
        endcase.

      when '006'.
        wa_tab1-WTGBTR =  wa_coss-WTG006.
        case perh.

          when '007'.
            wa_tab1-WTGBTR = wa_coss-WTG007 + wa_coss-WTG006 .
          when '008'.
            wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006  .
          when '009'.
            wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006.
          when '010'.
            wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 .
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006  .
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006   .
        endcase.

      when '007'.
        wa_tab1-WTGBTR =  wa_coss-WTG007.
        case perh.

          when '008'.
            wa_tab1-WTGBTR = wa_coss-WTG008 + wa_coss-WTG007  .
          when '009'.
            wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 .
          when '010'.
            wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 .
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007  .
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007  .
        endcase.

      when '008'.
        wa_tab1-WTGBTR =  wa_coss-WTG008.
        case perh.
          when '009'.
            wa_tab1-WTGBTR = wa_coss-WTG009 + wa_coss-WTG008  .
          when '010'.
            wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008.
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 .
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008  .
        endcase.
      when '009'.
        wa_tab1-WTGBTR =  wa_coss-WTG009.
        case perh.
          when '010'.
            wa_tab1-WTGBTR = wa_coss-WTG010 + wa_coss-WTG009 .
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 .
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009  .
        endcase.

      when '010'.
        wa_tab1-WTGBTR =  wa_coss-WTG010.
        case perh.
          when '011'.
            wa_tab1-WTGBTR = wa_coss-WTG011 + wa_coss-WTG010.
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010.
        endcase.

      when '011'.
        wa_tab1-WTGBTR =  wa_coss-WTG011.
        case perh.
          when '012'.
            wa_tab1-WTGBTR = wa_coss-WTG012 + wa_coss-WTG011.
        endcase.

      when '012'.
        wa_tab1-WTGBTR =  wa_coss-WTG012.

    endcase.
*  endif.
*    wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002 + wa_cosp1-WTG003 + wa_cosp1-WTG004 + wa_cosp1-WTG005 + wa_cosp1-WTG006 + wa_cosp1-WTG007 + wa_cosp1-WTG008 +
*    wa_cosp1-WTG009 + wa_cosp1-WTG010 + wa_cosp1-WTG011 + wa_cosp1-WTG012 + wa_cosp1-WTG013 + wa_cosp1-WTG014 + wa_cosp1-WTG015 + wa_cosp1-WTG016.

    wa_tab1-KSTAR = wa_coss-KSTAR.

    select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E'  and KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        INPUT  = wa_tab1-KSTAR
      IMPORTING
        OUTPUT = wa_tab1-KSTAR.

    wa_tab1-setname = wa_leaf-setname.
    wa_tab1-KOset = wa_coss-objnr+12(4).
    wa_tab1-GJAHR = GJAHR.
    append wa_tab1 to it_tab1.

    clear : wa_cosp1,wa_tab1.

*  endif.
  endloop.

******************************************************************************Plan Amount
  refresh : it_coss.
  clear wa_coss.
  select
  objnr
  KSTAR
  WTG001
  WTG002
  WTG003
  WTG004
  WTG005
  WTG006
  WTG007
  WTG008
  WTG009
  WTG010
  WTG011
  WTG012
  WTG013
  WTG014
  WTG015
  WTG016 from coss into table it_coss where OBJNR = v_kostl1 and GJAHR = GJAHR and WRTTP = '01' ."and KSTAR = wa_tab-KSTAR.

*wa_tab1-WTGB.
  loop at it_coss into wa_coss.
    perl = periv-low.
    perh = periv-high.
    case perl.
      when '001'.
        wa_tab1-plan = wa_coss-WTG001.
        case perh.
          when '002'.
            wa_tab1-plan = wa_coss-WTG001 + wa_coss-WTG002.
          when '003'.
            wa_tab1-plan = wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '004'.
            wa_tab1-plan = wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '005'.
            wa_tab1-plan = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '006'.
            wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '007'.
            wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '008'.
            wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '009'.
            wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001.
          when '010'.
            wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001..
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001...
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 + wa_coss-WTG001....
        endcase.
      when '002'.
        wa_tab1-plan =  wa_coss-WTG002.
        case perh.
          when '003'.
            wa_tab1-plan = wa_coss-WTG003 + wa_coss-WTG002 .
          when '004'.
            wa_tab1-plan = wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
          when '005'.
            wa_tab1-plan = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '006'.
            wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '007'.
            wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '008'.
            wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '009'.
            wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
          when '010'.
            wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002 .
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 + wa_coss-WTG002.
        endcase.
      when '003'.
        wa_tab1-plan =  wa_coss-WTG003.
        case perh.

          when '004'.
            wa_tab1-plan = wa_coss-WTG004 + wa_coss-WTG003.
          when '005'.
            wa_tab1-plan = wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '006'.
            wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
          when '007'.
            wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
          when '008'.
            wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '009'.
            wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '010'.
            wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003 .
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 + wa_coss-WTG003.
        endcase.

      when '004'.
        wa_tab1-plan =  wa_coss-WTG004.
        case perh.

          when '005'.
            wa_tab1-plan = wa_coss-WTG005 + wa_coss-WTG004 .
          when '006'.
            wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          when '007'.
            wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          when '008'.
            wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004  .
          when '009'.
            wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004.
          when '010'.
            wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 + wa_coss-WTG004 .
        endcase.

      when '005'.
        wa_tab1-plan =  wa_coss-WTG005.
        case perh.

          when '006'.
            wa_tab1-plan = wa_coss-WTG006 + wa_coss-WTG005 .
          when '007'.
            wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
          when '008'.
            wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
          when '009'.
            wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005.
          when '010'.
            wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005.
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005 .
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 + wa_coss-WTG005  .
        endcase.

      when '006'.
        wa_tab1-plan =  wa_coss-WTG006.
        case perh.

          when '007'.
            wa_tab1-plan = wa_coss-WTG007 + wa_coss-WTG006 .
          when '008'.
            wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006  .
          when '009'.
            wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006.
          when '010'.
            wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006 .
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006  .
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 + wa_coss-WTG006   .
        endcase.

      when '007'.
        wa_tab1-plan =  wa_coss-WTG007.
        case perh.

          when '008'.
            wa_tab1-plan = wa_coss-WTG008 + wa_coss-WTG007  .
          when '009'.
            wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 .
          when '010'.
            wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007 .
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007  .
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 + wa_coss-WTG007  .
        endcase.

      when '008'.
        wa_tab1-plan =  wa_coss-WTG008.
        case perh.
          when '009'.
            wa_tab1-plan = wa_coss-WTG009 + wa_coss-WTG008  .
          when '010'.
            wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008.
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008 .
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 + wa_coss-WTG008  .
        endcase.
      when '009'.
        wa_tab1-plan =  wa_coss-WTG009.
        case perh.
          when '010'.
            wa_tab1-plan = wa_coss-WTG010 + wa_coss-WTG009 .
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009 .
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010 + wa_coss-WTG009  .
        endcase.

      when '010'.
        wa_tab1-plan =  wa_coss-WTG010.
        case perh.
          when '011'.
            wa_tab1-plan = wa_coss-WTG011 + wa_coss-WTG010.
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011 + wa_coss-WTG010.
        endcase.

      when '011'.
        wa_tab1-plan =  wa_coss-WTG011.
        case perh.
          when '012'.
            wa_tab1-plan = wa_coss-WTG012 + wa_coss-WTG011.
        endcase.

      when '012'.
        wa_tab1-plan =  wa_coss-WTG012.

    endcase.
*  endif.
*    wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002 + wa_cosp1-WTG003 + wa_cosp1-WTG004 + wa_cosp1-WTG005 + wa_cosp1-WTG006 + wa_cosp1-WTG007 + wa_cosp1-WTG008 +
*    wa_cosp1-WTG009 + wa_cosp1-WTG010 + wa_cosp1-WTG011 + wa_cosp1-WTG012 + wa_cosp1-WTG013 + wa_cosp1-WTG014 + wa_cosp1-WTG015 + wa_cosp1-WTG016.

    wa_tab1-KSTAR = wa_coss-KSTAR.

    select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E'  and KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        INPUT  = wa_tab1-KSTAR
      IMPORTING
        OUTPUT = wa_tab1-KSTAR.

    wa_tab1-setname = wa_leaf-setname.
    wa_tab1-KOset = wa_coss-objnr+12(4).
    wa_tab1-GJAHR = GJAHR.
    append wa_tab1 to it_tab1.

    clear : wa_cosp1,wa_tab1.

*  endif.
  endloop.



***********************************************************************************************************************************
***********************************************************************************Commitment Amount for no actuall amount


*loop at it_leaf into wa_leaf.

  select
    objnr
  KSTAR
  WTG001
  WTG002
  WTG003
  WTG004
  WTG005
  WTG006
  WTG007
  WTG008
  WTG009
  WTG010
  WTG011
  WTG012
  WTG013
  WTG014
  WTG015
  WTG016 from cosp into table it_cosp1 where OBJNR = v_kostl1 and GJAHR = GJAHR and WRTTP = '21' ."and KSTAR = wa_tab-KSTAR.

  loop at it_cosp1 into wa_cosp1.

*  if wa_tab-objnr+0(12) = 'KS2000000000' and wa_tab-objnr+12(4) >= koset-low and wa_tab-objnr+12(4) <= koset-high.
    perl = periv-low.
    perh = periv-high.
    case perl.
      when '001'.
        wa_tab1-commit = wa_cosp1-WTG001.
        case perh.
          when '002'.
            wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002.
          when '003'.
            wa_tab1-commit = wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
          when '004'.
            wa_tab1-commit = wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
          when '005'.
            wa_tab1-commit = wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
          when '006'.
            wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
          when '007'.
            wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
          when '008'.
            wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
          when '009'.
            wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001.
          when '010'.
            wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001..
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001...
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 + wa_cosp1-WTG001....
        endcase.
      when '002'.
        wa_tab1-commit =  wa_cosp1-WTG002.
        case perh.
          when '003'.
            wa_tab1-commit = wa_cosp1-WTG003 + wa_cosp1-WTG002 .
          when '004'.
            wa_tab1-commit = wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002.
          when '005'.
            wa_tab1-commit = wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
          when '006'.
            wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
          when '007'.
            wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
          when '008'.
            wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
          when '009'.
            wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002.
          when '010'.
            wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002 .
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002.
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 + wa_cosp1-WTG002.
        endcase.
      when '003'.
        wa_tab1-commit =  wa_cosp1-WTG003.
        case perh.

          when '004'.
            wa_tab1-commit = wa_cosp1-WTG004 + wa_cosp1-WTG003.
          when '005'.
            wa_tab1-commit = wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
          when '006'.
            wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003.
          when '007'.
            wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003.
          when '008'.
            wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
          when '009'.
            wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
          when '010'.
            wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003 .
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 + wa_cosp1-WTG003.
        endcase.

      when '004'.
        wa_tab1-commit =  wa_cosp1-WTG004.
        case perh.

          when '005'.
            wa_tab1-commit = wa_cosp1-WTG005 + wa_cosp1-WTG004 .
          when '006'.
            wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
          when '007'.
            wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
          when '008'.
            wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004  .
          when '009'.
            wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004.
          when '010'.
            wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 + wa_cosp1-WTG004 .
        endcase.

      when '005'.
        wa_tab1-commit =  wa_cosp1-WTG005.
        case perh.

          when '006'.
            wa_tab1-commit = wa_cosp1-WTG006 + wa_cosp1-WTG005 .
          when '007'.
            wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 .
          when '008'.
            wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 .
          when '009'.
            wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005.
          when '010'.
            wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005.
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005 .
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 + wa_cosp1-WTG005  .
        endcase.

      when '006'.
        wa_tab1-commit =  wa_cosp1-WTG006.
        case perh.

          when '007'.
            wa_tab1-commit = wa_cosp1-WTG007 + wa_cosp1-WTG006 .
          when '008'.
            wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006  .
          when '009'.
            wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006.
          when '010'.
            wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006 .
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006  .
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 + wa_cosp1-WTG006   .
        endcase.

      when '007'.
        wa_tab1-commit =  wa_cosp1-WTG007.
        case perh.

          when '008'.
            wa_tab1-commit = wa_cosp1-WTG008 + wa_cosp1-WTG007  .
          when '009'.
            wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 .
          when '010'.
            wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007 .
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007  .
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 + wa_cosp1-WTG007  .
        endcase.

      when '008'.
        wa_tab1-commit =  wa_cosp1-WTG008.
        case perh.
          when '009'.
            wa_tab1-commit = wa_cosp1-WTG009 + wa_cosp1-WTG008  .
          when '010'.
            wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008.
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008 .
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 + wa_cosp1-WTG008  .
        endcase.
      when '009'.
        wa_tab1-commit =  wa_cosp1-WTG009.
        case perh.
          when '010'.
            wa_tab1-commit = wa_cosp1-WTG010 + wa_cosp1-WTG009 .
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009 .
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010 + wa_cosp1-WTG009  .
        endcase.

      when '010'.
        wa_tab1-commit =  wa_cosp1-WTG010.
        case perh.
          when '011'.
            wa_tab1-commit = wa_cosp1-WTG011 + wa_cosp1-WTG010.
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011 + wa_cosp1-WTG010.
        endcase.

      when '011'.
        wa_tab1-commit =  wa_cosp1-WTG011.
        case perh.
          when '012'.
            wa_tab1-commit = wa_cosp1-WTG012 + wa_cosp1-WTG011.
        endcase.

      when '012'.
        wa_tab1-commit =  wa_cosp1-WTG012.

    endcase.
*  endif.
*    wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002 + wa_cosp1-WTG003 + wa_cosp1-WTG004 + wa_cosp1-WTG005 + wa_cosp1-WTG006 + wa_cosp1-WTG007 + wa_cosp1-WTG008 +
*    wa_cosp1-WTG009 + wa_cosp1-WTG010 + wa_cosp1-WTG011 + wa_cosp1-WTG012 + wa_cosp1-WTG013 + wa_cosp1-WTG014 + wa_cosp1-WTG015 + wa_cosp1-WTG016.

    wa_tab1-KSTAR = wa_cosp1-KSTAR.

    select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E'  and KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        INPUT  = wa_tab1-KSTAR
      IMPORTING
        OUTPUT = wa_tab1-KSTAR.

    wa_tab1-setname = wa_leaf-setname.
    wa_tab1-KOset = wa_cosp1-objnr+12(4).
    wa_tab1-GJAHR = GJAHR.
    append wa_tab1 to it_tab1.

    clear : wa_cosp1,wa_tab1.

*  endif.
  endloop.

*endloop.

*********************************************************************************Plan Amount for no actual amount.



  select
   objnr
  KSTAR
  WTG001
  WTG002
  WTG003
  WTG004
  WTG005
  WTG006
  WTG007
  WTG008
  WTG009
  WTG010
  WTG011
  WTG012
  WTG013
  WTG014
  WTG015
  WTG016 from cosp into table it_cosp2  where OBJNR = v_kostl1 and GJAHR = GJAHR and WRTTP = '01' .

  delete adjacent duplicates from it_tab comparing kstar.

  loop at it_tab into wa_tab.

    loop at it_cosp2 into wa_cosp2 where  kstar = wa_tab-kstar.

      delete table it_cosp2 from wa_cosp2.

    endloop.
  endloop.

  loop at it_cosp2 into wa_cosp2.

*    check wa_cosp2-objnr+12(4) ne v_koset.
*     wa_tab1-KSTAR = wa_cosp2-KSTAR.
    check wa_cosp2-kstar ne v_kstar.
*      if wa_cosp2-objnr+0(12) = 'KS2000000000' and wa_cosp2-objnr+12(4) >= koset-low and wa_cosp2-objnr+12(4) <= koset-high.

    v_koset = wa_cosp2-objnr+12(4).
    wa_tab1-KOset = wa_cosp2-objnr+12(4).
    wa_tab1-GJAHR = GJAHR.
    wa_tab1-KSTAR = wa_cosp2-KSTAR.
    v_kstar = wa_cosp2-KSTAR.
    wa_tab1-setname = wa_leaf-setname.
    select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E' and   KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

    loop at it_cosp2 into wa_cosp2 where kstar = wa_tab1-KSTAR." objnr+0(12) = 'KS2000000000' and objnr+12(4) = wa_tab1-KOset.

      perl = periv-low.
      perh = periv-high.

      case perl.
        when '001'.
          wa_tab1-plan = wa_cosp2-WTG001.
          case perh.
            when '002'.
              wa_tab1-plan = wa_cosp2-WTG001 + wa_cosp2-WTG002.
            when '003'.
              wa_tab1-plan = wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
            when '004'.
              wa_tab1-plan = wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
            when '005'.
              wa_tab1-plan = wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
            when '006'.
              wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
            when '007'.
              wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
            when '008'.
              wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
            when '009'.
              wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001.
            when '010'.
              wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001..
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001...
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 + wa_cosp2-WTG001....
          endcase.
        when '002'.
          wa_tab1-plan =  wa_cosp-WTG002.
          case perh.
            when '003'.
              wa_tab1-plan = wa_cosp2-WTG003 + wa_cosp2-WTG002 .
            when '004'.
              wa_tab1-plan = wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp-WTG002.
            when '005'.
              wa_tab1-plan = wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
            when '006'.
              wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
            when '007'.
              wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
            when '008'.
              wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
            when '009'.
              wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002.
            when '010'.
              wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002 .
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002.
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 + wa_cosp2-WTG002.
          endcase.
        when '003'.
          wa_tab1-plan =  wa_cosp2-WTG003.
          case perh.

            when '004'.
              wa_tab1-plan = wa_cosp2-WTG004 + wa_cosp2-WTG003.
            when '005'.
              wa_tab1-plan = wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
            when '006'.
              wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003.
            when '007'.
              wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003.
            when '008'.
              wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
            when '009'.
              wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
            when '010'.
              wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003 .
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 + wa_cosp2-WTG003.
          endcase.

        when '004'.
          wa_tab1-plan =  wa_cosp2-WTG004.
          case perh.

            when '005'.
              wa_tab1-plan = wa_cosp2-WTG005 + wa_cosp2-WTG004 .
            when '006'.
              wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
            when '007'.
              wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
            when '008'.
              wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004  .
            when '009'.
              wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004.
            when '010'.
              wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 + wa_cosp2-WTG004 .
          endcase.

        when '005'.
          wa_tab1-plan =  wa_cosp2-WTG005.
          case perh.

            when '006'.
              wa_tab1-plan = wa_cosp2-WTG006 + wa_cosp2-WTG005 .
            when '007'.
              wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 .
            when '008'.
              wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 .
            when '009'.
              wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005.
            when '010'.
              wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005.
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005 .
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 + wa_cosp2-WTG005  .
          endcase.

        when '006'.
          wa_tab1-plan =  wa_cosp2-WTG006.
          case perh.

            when '007'.
              wa_tab1-plan = wa_cosp2-WTG007 + wa_cosp2-WTG006 .
            when '008'.
              wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006  .
            when '009'.
              wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006.
            when '010'.
              wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006 .
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006  .
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 + wa_cosp2-WTG006   .
          endcase.

        when '007'.
          wa_tab1-plan =  wa_cosp2-WTG007.
          case perh.

            when '008'.
              wa_tab1-plan = wa_cosp2-WTG008 + wa_cosp2-WTG007  .
            when '009'.
              wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 .
            when '010'.
              wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007 .
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007  .
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 + wa_cosp2-WTG007  .
          endcase.

        when '008'.
          wa_tab1-plan =  wa_cosp2-WTG008.
          case perh.
            when '009'.
              wa_tab1-plan = wa_cosp2-WTG009 + wa_cosp2-WTG008  .
            when '010'.
              wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008.
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008 .
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 + wa_cosp2-WTG008  .
          endcase.
        when '009'.
          wa_tab1-plan =  wa_cosp2-WTG009.
          case perh.
            when '010'.
              wa_tab1-plan = wa_cosp2-WTG010 + wa_cosp2-WTG009 .
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009 .
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010 + wa_cosp2-WTG009  .
          endcase.

        when '010'.
          wa_tab1-plan =  wa_cosp2-WTG010.
          case perh.
            when '011'.
              wa_tab1-plan = wa_cosp2-WTG011 + wa_cosp2-WTG010.
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011 + wa_cosp2-WTG010.
          endcase.

        when '011'.
          wa_tab1-plan =  wa_cosp2-WTG011.
          case perh.
            when '012'.
              wa_tab1-plan = wa_cosp2-WTG012 + wa_cosp2-WTG011.
          endcase.

        when '012'.
          wa_tab1-plan =  wa_cosp2-WTG012.

      endcase.
*      wa_tab1-plan = wa_cosp2-WTG001 + wa_cosp2-WTG002 + wa_cosp2-WTG003 + wa_cosp2-WTG004 + wa_cosp2-WTG005 + wa_cosp2-WTG006 + wa_cosp2-WTG007 + wa_cosp2-WTG008 +
*      wa_cosp2-WTG009 + wa_cosp2-WTG010 + wa_cosp2-WTG011 + wa_cosp2-WTG012 + wa_cosp2-WTG013 + wa_cosp2-WTG014 + wa_cosp2-WTG015 + wa_cosp2-WTG016.
    endloop.


    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        INPUT  = wa_tab1-KSTAR
      IMPORTING
        OUTPUT = wa_tab1-KSTAR.



    append wa_tab1 to it_tab1.

    clear : wa_cosp2,wa_tab1.
*  endif.
  endloop.
  clear : v_koset,v_kstar,wa_leaf.

endif.
************************************************************************************************
CLEAR ls_fcat.
ls_fcat-fieldname = 'BELNR'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Document Number'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.

CLEAR ls_fcat.
ls_fcat-fieldname = 'GJAHR'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Year'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.

CLEAR ls_fcat.
ls_fcat-fieldname = 'SETNAME'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Cost center group'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.

CLEAR ls_fcat.
ls_fcat-fieldname = 'KSTAR'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Cost Element'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.
CLEAR ls_fcat.

CLEAR ls_fcat.
ls_fcat-fieldname = 'NAME'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Cost Element Name'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.
CLEAR ls_fcat.


ls_fcat-fieldname = 'KOSET'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Cost Center'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.

CLEAR ls_fcat.
ls_fcat-fieldname = 'WTGBTR'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Actual'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.


CLEAR ls_fcat.
ls_fcat-fieldname = 'SHKZG'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Actual Indicator'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.


CLEAR ls_fcat.
ls_fcat-fieldname = 'PLAN'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Plan'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.

CLEAR ls_fcat.
ls_fcat-fieldname = 'COMMIT'.
*  ls_fcat-ref_tabname = 'LFC1'.
ls_fcat-seltext_l   = 'Commitment'.
*  ls_fcat-col_pos   = 0.
ls_fcat-ddictxt = 'L'.
*  LS_FIELDCAT-DATATYPE = 'DATS'.
APPEND ls_fcat TO lt_fcat.

CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
  EXPORTING
    i_bypassing_buffer = 'X'
    i_callback_program = sy-repid
*_callback_user_command = 'USER_COMMAND'
    it_sort            = i_sort
*s_layout               = layout
    it_fieldcat        = lt_fcat
    i_save             = 'A'
*_callback_top_of_page  = 'TOP_OF_PAGE'
  TABLES
    t_outtab           = it_TAB1
  EXCEPTIONS
    program_error      = 1
    OTHERS             = 2.
IF sy-subrc <> 0.
  MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
ENDIF.
