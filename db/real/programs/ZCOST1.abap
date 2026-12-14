*&---------------------------------------------------------------------*
*& Report  ZCOST1
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZCOST1.

TABLES COSP                          .
TABLES COSS                          .
TABLES COSPP                         .
TABLES COSSP                         .
TABLES COSR                          .
TABLES CCR1S                         .
TABLES CCSS                          .
TABLES CCR1Z                         .
TABLES COEP                         .


types : begin of ty_data,
        belnr type coep-belnr,
        WTGBTR type coep-wtgbtr,
        KSTAR  type coep-KSTAR,
        OBJNR type coep-OBJNR,
  end of ty_data.

types : begin of ty_data1,
      belnr type coep-belnr,
     WTGBTR type coep-wtgbtr,
     KSTAR  type coep-KSTAR,
     KOSET  type CCR1S-KOSTL,
     GJAHR  LIKE COSP-GJAHR,
      plan type cosp-wtg001,
      commit type cosp-wtg001,
      name  type csku-KTEXT,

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


data : it_tab type table of ty_data,
       wa_tab type ty_Data,
       it_tab1 type table of ty_data1,
       wa_tab1 type ty_Data1,
       it_cosp type table of ty_cosp,
       wa_cosp type ty_cosp,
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
  i_event TYPE slis_t_event..
DATA: v_gjahr TYPE gjahr,
      v_bukrs TYPE bukrs.
DATA:  standard_header TYPE slis_t_listheader.
DATA: line TYPE slis_listheader.
DATA: v_koset TYPE coep-objnr.
DATA : v_kostl type RANGE OF vnames_pat WITH HEADER LINE.


SELECTION-SCREEN BEGIN OF BLOCK VALUE_SELECTION
                 WITH FRAME TITLE TEXT-003.
PARAMETERS: KOKRE  LIKE CCR1S-KOKRS .

PARAMETERS: GJAHR  LIKE COSP-GJAHR .

SELECT-OPTIONS: PERIV  for COSP-PERBL no-extension .

SELECTION-SCREEN END OF BLOCK VALUE_SELECTION.


*......... set variables ..............................................*

SELECTION-SCREEN BEGIN OF BLOCK SET_SELECTION
                 WITH FRAME TITLE TEXT-004.

select-options : KOSET  for cosp-objnr no-extension ."cosp-fkber.
*parameters : KOSET  like coep-objnr.

SELECTION-SCREEN END OF BLOCK SET_SELECTION.

data : v_kstar type coep-objnr.
*      v_koset type coep-objnr.




if koset-high is not initial and  koset-low ne koset-high.

IF NOT koset is INITIAL.
  v_kostl-sign = 'I'.

  concatenate 'KS2000000000' koset-low into v_kostl-low."v_kstar.
  if koset-high is not initial.
    concatenate 'KS2000000000' koset-high into v_kostl-high.
    v_kostl-option = 'BT'.
  else.
    v_kostl-option = 'EQ'.

    loop at koset.
      concatenate 'KS2000000000' koset-low into v_kostl-low.
      append v_kostl.
    endloop.
    if koset-high is not initial.
      append v_kostl.
    endif.
  endif.

ENDIF.

select BELNR WTGBTR KSTAR OBJNR into table it_tab from coep  where GJAHR =  GJAHR and KOKRS = kokre and  PERIO in periv and objnr in v_kostl.




sort it_tab by kstar objnr.


loop at it_tab into wa_tab.

  if wa_tab-objnr+0(12) = 'KS2000000000' .

*    if koset-high is not initial.
*
*   endif.


    if wa_tab-objnr+12(4) >= koset-low and wa_tab-objnr+12(4) <= koset-high.

*      else.
*        if wa_tab-objnr+12(4) >= koset-low .



  check wa_tab-objnr+12(4) ne v_koset.


  wa_tab1-belnr = wa_tab-belnr.


  wa_tab1-KSTAR = wa_tab-KSTAR.

  select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E' and KSTAR = wa_tab-KSTAR.

    v_kstar = wa_tab-KSTAR.

  v_koset = wa_tab-objnr+12(4).

  wa_tab1-KOset = wa_tab-objnr+12(4).
  wa_tab1-GJAHR = GJAHR.
  loop at it_tab into wa_tab where kstar = wa_tab1-kstar and objnr+12(4) = wa_tab1-KOset .

    wa_tab1-WTGBTR = wa_tab1-WTGBTR +  wa_tab-wtgbtr.

  endloop.

*************************************************************Plan Amount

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
    wa_tab1-plan = wa_cosp-WTG001 + wa_cosp-WTG002 + wa_cosp-WTG003 + wa_cosp-WTG004 + wa_cosp-WTG005 + wa_cosp-WTG006 + wa_cosp-WTG007 + wa_cosp-WTG008 +
    wa_cosp-WTG009 + wa_cosp-WTG010 + wa_cosp-WTG011 + wa_cosp-WTG012 + wa_cosp-WTG013 + wa_cosp-WTG014 + wa_cosp-WTG015 + wa_cosp-WTG016.
  endloop.

  refresh : it_cosp.
  clear : wa_cosp.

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

    wa_tab1-commit = wa_cosp-WTG001 + wa_cosp-WTG002 + wa_cosp-WTG003 + wa_cosp-WTG004 + wa_cosp-WTG005 + wa_cosp-WTG006 + wa_cosp-WTG007 + wa_cosp-WTG008 +
    wa_cosp-WTG009 + wa_cosp-WTG010 + wa_cosp-WTG011 + wa_cosp-WTG012 + wa_cosp-WTG013 + wa_cosp-WTG014 + wa_cosp-WTG015 + wa_cosp-WTG016.
  endloop.

  refresh : it_cosp.
  clear : wa_cosp.


***********************************************************************



  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
    EXPORTING
      INPUT  = wa_tab1-KSTAR
    IMPORTING
      OUTPUT = wa_tab1-KSTAR.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
    EXPORTING
      INPUT  = wa_tab1-belnr
    IMPORTING
      OUTPUT = wa_tab1-belnr.


  append wa_tab1 to it_tab1.

  clear : wa_tab1,wa_tab.
endif.
endif.
endloop.

clear : v_kstar,v_koset.
***********************************************************************************Commitment Amount for no actuall amount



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
WTG016 from cosp into table it_cosp1 where OBJNR in v_kostl and GJAHR = GJAHR and WRTTP = '21' ."and KSTAR = wa_tab-KSTAR.

loop at it_cosp1 into wa_cosp1.

  if wa_tab-objnr+0(12) = 'KS2000000000' and wa_tab-objnr+12(4) >= koset-low and wa_tab-objnr+12(4) <= koset-high.

  wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002 + wa_cosp1-WTG003 + wa_cosp1-WTG004 + wa_cosp1-WTG005 + wa_cosp1-WTG006 + wa_cosp1-WTG007 + wa_cosp1-WTG008 +
  wa_cosp1-WTG009 + wa_cosp1-WTG010 + wa_cosp1-WTG011 + wa_cosp1-WTG012 + wa_cosp1-WTG013 + wa_cosp1-WTG014 + wa_cosp1-WTG015 + wa_cosp1-WTG016.

  wa_tab1-KSTAR = wa_cosp1-KSTAR.

  select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E'  and KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
    EXPORTING
      INPUT  = wa_tab1-KSTAR
    IMPORTING
      OUTPUT = wa_tab1-KSTAR.

  wa_tab1-KOset = wa_cosp1-objnr+12(4).
  wa_tab1-GJAHR = GJAHR.
  append wa_tab1 to it_tab1.

  clear : wa_cosp1,wa_tab1.

  endif.
endloop.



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
WTG016 from cosp into table it_cosp2  where OBJNR in v_kostl and GJAHR = GJAHR and WRTTP = '01' .

delete adjacent duplicates from it_tab comparing kstar.

  loop at it_tab into wa_tab.

    loop at it_cosp2 into wa_cosp2 where  kstar = wa_tab-kstar.

*    if sy-subrc = 0.

    delete table it_cosp2 from wa_cosp2.
*endif.
    endloop.
    endloop.

    loop at it_cosp2 into wa_cosp2.

      check wa_cosp2-objnr+12(4) ne v_koset.

      if wa_cosp2-objnr+0(12) = 'KS2000000000' and wa_cosp2-objnr+12(4) >= koset-low and wa_cosp2-objnr+12(4) <= koset-high.

        v_koset = wa_cosp2-objnr+12(4).
        wa_tab1-KOset = wa_cosp2-objnr+12(4).
        wa_tab1-GJAHR = GJAHR.
          wa_tab1-KSTAR = wa_cosp2-KSTAR.
          select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E' and   KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

        loop at it_cosp2 into wa_cosp2 where objnr+0(12) = 'KS2000000000' and objnr+12(4) = wa_tab1-KOset.

  wa_tab1-plan = wa_cosp2-WTG001 + wa_cosp2-WTG002 + wa_cosp2-WTG003 + wa_cosp2-WTG004 + wa_cosp2-WTG005 + wa_cosp2-WTG006 + wa_cosp2-WTG007 + wa_cosp2-WTG008 +
  wa_cosp2-WTG009 + wa_cosp2-WTG010 + wa_cosp2-WTG011 + wa_cosp2-WTG012 + wa_cosp2-WTG013 + wa_cosp2-WTG014 + wa_cosp2-WTG015 + wa_cosp2-WTG016.
endloop.


  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
    EXPORTING
      INPUT  = wa_tab1-KSTAR
    IMPORTING
      OUTPUT = wa_tab1-KSTAR.



  append wa_tab1 to it_tab1.

  clear : wa_cosp2,wa_tab1.
  endif.
endloop.
clear v_koset.


********************************************************************************If only single cost center
else.

  IF NOT koset is INITIAL.
  v_kostl-sign = 'I'.

  concatenate 'KS2000000000' koset-low into v_kostl-low."v_kstar.
    v_kostl-option = 'EQ'.

      append v_kostl.

ENDIF.

select BELNR WTGBTR KSTAR OBJNR into table it_tab from coep  where GJAHR =  GJAHR and KOKRS = kokre and  PERIO in periv and objnr in v_kostl.




sort it_tab by kstar objnr.


loop at it_tab into wa_tab.

*  if wa_tab-objnr+0(12) = 'KS2000000000' .

*    if koset-high is not initial.
*
*   endif.


*    if wa_tab-objnr+12(4) >= koset-low and wa_tab-objnr+12(4) <= koset-high.

*      else.
*        if wa_tab-objnr+12(4) >= koset-low .



  check wa_tab-kstar ne v_kstar.


  wa_tab1-belnr = wa_tab-belnr.


  wa_tab1-KSTAR = wa_tab-KSTAR.

  select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E' and KSTAR = wa_tab-KSTAR.

    v_kstar = wa_tab-KSTAR.

  v_koset = wa_tab-objnr+12(4).

  wa_tab1-KOset = wa_tab-objnr+12(4).
  wa_tab1-GJAHR = GJAHR.
  loop at it_tab into wa_tab where kstar = wa_tab1-kstar and objnr+12(4) = wa_tab1-KOset .

    wa_tab1-WTGBTR = wa_tab1-WTGBTR +  wa_tab-wtgbtr.

  endloop.

*************************************************************Plan Amount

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
    wa_tab1-plan = wa_cosp-WTG001 + wa_cosp-WTG002 + wa_cosp-WTG003 + wa_cosp-WTG004 + wa_cosp-WTG005 + wa_cosp-WTG006 + wa_cosp-WTG007 + wa_cosp-WTG008 +
    wa_cosp-WTG009 + wa_cosp-WTG010 + wa_cosp-WTG011 + wa_cosp-WTG012 + wa_cosp-WTG013 + wa_cosp-WTG014 + wa_cosp-WTG015 + wa_cosp-WTG016.
  endloop.

  refresh : it_cosp.
  clear : wa_cosp.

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

    wa_tab1-commit = wa_cosp-WTG001 + wa_cosp-WTG002 + wa_cosp-WTG003 + wa_cosp-WTG004 + wa_cosp-WTG005 + wa_cosp-WTG006 + wa_cosp-WTG007 + wa_cosp-WTG008 +
    wa_cosp-WTG009 + wa_cosp-WTG010 + wa_cosp-WTG011 + wa_cosp-WTG012 + wa_cosp-WTG013 + wa_cosp-WTG014 + wa_cosp-WTG015 + wa_cosp-WTG016.
  endloop.

  refresh : it_cosp.
  clear : wa_cosp.


***********************************************************************



  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
    EXPORTING
      INPUT  = wa_tab1-KSTAR
    IMPORTING
      OUTPUT = wa_tab1-KSTAR.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
    EXPORTING
      INPUT  = wa_tab1-belnr
    IMPORTING
      OUTPUT = wa_tab1-belnr.


  append wa_tab1 to it_tab1.

  clear : wa_tab1,wa_tab.
*endif.
*endif.
endloop.

clear : v_kstar,v_koset.
***********************************************************************************Commitment Amount for no actuall amount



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
WTG016 from cosp into table it_cosp1 where OBJNR in v_kostl and GJAHR = GJAHR and WRTTP = '21' ."and KSTAR = wa_tab-KSTAR.

loop at it_cosp1 into wa_cosp1.

*  if wa_tab-objnr+0(12) = 'KS2000000000' and wa_tab-objnr+12(4) >= koset-low and wa_tab-objnr+12(4) <= koset-high.

  wa_tab1-commit = wa_cosp1-WTG001 + wa_cosp1-WTG002 + wa_cosp1-WTG003 + wa_cosp1-WTG004 + wa_cosp1-WTG005 + wa_cosp1-WTG006 + wa_cosp1-WTG007 + wa_cosp1-WTG008 +
  wa_cosp1-WTG009 + wa_cosp1-WTG010 + wa_cosp1-WTG011 + wa_cosp1-WTG012 + wa_cosp1-WTG013 + wa_cosp1-WTG014 + wa_cosp1-WTG015 + wa_cosp1-WTG016.

  wa_tab1-KSTAR = wa_cosp1-KSTAR.

  select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E'  and KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
    EXPORTING
      INPUT  = wa_tab1-KSTAR
    IMPORTING
      OUTPUT = wa_tab1-KSTAR.

  wa_tab1-KOset = wa_cosp1-objnr+12(4).
  wa_tab1-GJAHR = GJAHR.
  append wa_tab1 to it_tab1.

  clear : wa_cosp1,wa_tab1.

*  endif.
endloop.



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
WTG016 from cosp into table it_cosp2  where OBJNR in v_kostl and GJAHR = GJAHR and WRTTP = '01' .

delete adjacent duplicates from it_tab comparing kstar.

  loop at it_tab into wa_tab.

    loop at it_cosp2 into wa_cosp2 where  kstar = wa_tab-kstar.

*    if sy-subrc = 0.

    delete table it_cosp2 from wa_cosp2.
*endif.
    endloop.
    endloop.

    loop at it_cosp2 into wa_cosp2.

      check wa_cosp2-kstar ne v_kstar.

*      if wa_cosp2-objnr+0(12) = 'KS2000000000' and wa_cosp2-objnr+12(4) >= koset-low and wa_cosp2-objnr+12(4) <= koset-high.

        v_koset = wa_cosp2-objnr+12(4).
        wa_tab1-KOset = wa_cosp2-objnr+12(4).
        wa_tab1-GJAHR = GJAHR.
          wa_tab1-KSTAR = wa_cosp2-KSTAR.
          v_kstar = wa_tab1-KSTAR.
          select single  KTEXT from csku into wa_tab1-name where SPRAS = 'E' and   KSTAR = wa_tab1-KSTAR."and  KTOPL = 'INT'

        loop at it_cosp2 into wa_cosp2 where kstar = wa_tab1-KSTAR."where objnr+0(12) = 'KS2000000000' and objnr+12(4) = wa_tab1-KOset.

  wa_tab1-plan = wa_cosp2-WTG001 + wa_cosp2-WTG002 + wa_cosp2-WTG003 + wa_cosp2-WTG004 + wa_cosp2-WTG005 + wa_cosp2-WTG006 + wa_cosp2-WTG007 + wa_cosp2-WTG008 +
  wa_cosp2-WTG009 + wa_cosp2-WTG010 + wa_cosp2-WTG011 + wa_cosp2-WTG012 + wa_cosp2-WTG013 + wa_cosp2-WTG014 + wa_cosp2-WTG015 + wa_cosp2-WTG016.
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
clear : v_koset,v_kstar..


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
    i_bypassing_buffer      = 'X'
    i_callback_program      = sy-repid
*   i_callback_user_command = 'USER_COMMAND'
    it_sort                 = i_sort
*   is_layout               = layout
    it_fieldcat             = lt_fcat
    i_save                  = 'A'
*   i_callback_top_of_page  = 'TOP_OF_PAGE'
  TABLES
    t_outtab                = it_TAB1
  EXCEPTIONS
    program_error           = 1
    OTHERS                  = 2.
IF sy-subrc <> 0.
  MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
ENDIF.
