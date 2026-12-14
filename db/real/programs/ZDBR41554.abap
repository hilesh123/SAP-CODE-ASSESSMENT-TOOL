*&---------------------------------------------------------------------*
*& Report  ZDBR41554
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zdbr41554.

TYPE-POOLS: slis.                                 "ALV Declarations
TABLES : ekpo, ekko.

TYPES : BEGIN OF ty_struc,
          ebeln TYPE ekko-ebeln,
          bukrs TYPE bukrs,
          aedat TYPE erdat,
          ernam TYPE ernam,
          lifnr TYPE elifn,
          brtwr TYPE bbwert,
        END OF ty_struc.


TYPES: BEGIN OF ty_ekko,
         ebeln TYPE ekko-ebeln,
         bukrs TYPE ekko-bukrs,
         aedat TYPE ekko-aedat,
         ernam TYPE ekko-ernam,
         lifnr TYPE ekko-lifnr,
       END OF ty_ekko.

TYPES: BEGIN OF ty_ekpo,
         ebeln TYPE ekpo-ebeln,
         brtwr TYPE ekpo-brtwr,
       END OF ty_ekpo.
TYPES: BEGIN OF ty_dte,
         sign      TYPE c,
         option(2) TYPE c,
         low       TYPE dats,
         high      TYPE dats,
       END OF ty_dte.
DATA : lt_ekko   TYPE TABLE OF ty_ekko,
       lt_ekko1  TYPE TABLE OF ty_ekko,
       lt_ekko2  TYPE TABLE OF ty_ekko,
       lwa_ekko  TYPE          ty_ekko,
       lwa_ekko1 TYPE          ty_ekko,
       lwa_ekko2 TYPE          ty_ekko.

DATA : lt_ekpo  TYPE TABLE OF ty_ekpo,
       lwa_ekpo TYPE          ty_ekpo.

DATA : lt_struc  TYPE TABLE OF ty_struc,
       lt_struc1 TYPE TABLE OF ty_struc,
       lwa_struc TYPE          ty_struc.

DATA : lt_goldcorp  TYPE TABLE OF zgoldcorp,
       lwa_goldcorp TYPE          zgoldcorp.
DATA: lt_date TYPE TABLE OF ty_dte,
      wa_date TYPE          ty_dte.

DATA : lv_ddate TYPE dats.
*DATA : lv_brtwr TYPE bbwert.
DATA : lv_brtwr TYPE p DECIMALS 2.

*********************************************
*ALV data declarations
DATA: fieldcatalog  TYPE slis_t_fieldcat_alv WITH HEADER LINE,
      gd_tab_group  TYPE slis_t_sp_group_alv,
      gd_layout     TYPE slis_layout_alv,
      gd_repid      LIKE sy-repid,
      gt_events     TYPE slis_t_event,
      gd_prntparams TYPE slis_print_alv.

**BUILD FIELD CATALOG
fieldcatalog-fieldname   = 'EBELN'.
fieldcatalog-seltext_m   = 'Document Number'.
fieldcatalog-col_pos     = 1.
fieldcatalog-ddic_outputlen = 20.
fieldcatalog-outputlen = 13.
APPEND fieldcatalog TO fieldcatalog.
CLEAR  fieldcatalog.

fieldcatalog-fieldname   = 'BUKRS'.
fieldcatalog-seltext_m   = 'Company Code'.
fieldcatalog-col_pos     = 2.
fieldcatalog-outputlen = 6.
APPEND fieldcatalog TO fieldcatalog.
CLEAR  fieldcatalog.

fieldcatalog-fieldname   = 'AEDAT'.
fieldcatalog-seltext_m   = 'Document date'.
fieldcatalog-col_pos     = 3.
fieldcatalog-outputlen = 16.
APPEND fieldcatalog TO fieldcatalog.
CLEAR  fieldcatalog.

fieldcatalog-fieldname   = 'ERNAM'.
fieldcatalog-seltext_m   = 'User ID'.
fieldcatalog-col_pos     = 4.
fieldcatalog-outputlen = 15.
APPEND fieldcatalog TO fieldcatalog.
CLEAR  fieldcatalog.

fieldcatalog-fieldname   = 'LIFNR'.
fieldcatalog-seltext_m   = 'Vendor'.
fieldcatalog-col_pos     = 5.
fieldcatalog-outputlen = 15.
APPEND fieldcatalog TO fieldcatalog.
CLEAR  fieldcatalog.

fieldcatalog-fieldname   = 'BRTWR'.
fieldcatalog-seltext_m   = 'Gross Amount'.
fieldcatalog-col_pos     = 6.
fieldcatalog-outputlen = 30.
*fieldcatalog-do_sum = 'X'.
APPEND fieldcatalog TO fieldcatalog.
CLEAR  fieldcatalog.

***************************Logic Begin**********************
START-OF-SELECTION.

SELECT * FROM zgoldcorp INTO TABLE lt_goldcorp.

SELECT ebeln
       bukrs
       aedat
       ernam
       lifnr
            FROM ekko
            INTO TABLE lt_ekko FOR ALL ENTRIES IN lt_goldcorp  WHERE ernam = lt_goldcorp-userid.

lt_ekko1[] = lt_ekko[].
SELECT ebeln
       brtwr
              FROM ekpo
              INTO TABLE lt_ekpo FOR ALL ENTRIES IN lt_ekko WHERE ebeln = lt_ekko-ebeln.

LOOP AT lt_goldcorp INTO lwa_goldcorp.
  lt_ekko[] = lt_ekko1[].
  wa_date-low = sy-datum - lwa_goldcorp-freq.
  DELETE lt_ekko WHERE ernam ne lwa_goldcorp-userid.
  DELETE lt_ekko WHERE aedat LE wa_date-low.

  APPEND LINES OF lt_ekko TO lt_ekko2.
ENDLOOP.
SORT lt_ekko2 BY ebeln ASCENDING.
DELETE ADJACENT DUPLICATES FROM lt_ekko2 COMPARING ebeln.

LOOP AT lt_goldcorp INTO lwa_goldcorp.
  LOOP AT lt_ekko2 INTO lwa_ekko WHERE ernam = lwa_goldcorp-userid.
    LOOP AT lt_ekpo INTO lwa_ekpo WHERE ebeln = lwa_ekko-ebeln.
      lwa_struc-ebeln = lwa_ekko-ebeln.
      lwa_struc-bukrs = lwa_ekko-bukrs.
      lwa_struc-aedat = lwa_ekko-aedat.
      lwa_struc-ernam = lwa_ekko-ernam.
      lwa_struc-lifnr = lwa_ekko-lifnr.
      lwa_struc-brtwr = lwa_ekpo-brtwr.
      APPEND lwa_struc TO lt_struc1.
      lv_brtwr =  lv_brtwr + lwa_ekpo-brtwr .
    ENDLOOP.
  ENDLOOP.

  IF  lv_brtwr  GE lwa_goldcorp-pamount.
    APPEND LINES OF lt_struc1 TO lt_struc.
    REFRESH: lt_struc1[].

  ELSE.
    REFRESH: lt_struc1[].
  ENDIF.
  CLEAR : lv_brtwr.
ENDLOOP.
************************** Logic End*********************************

CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
  EXPORTING
    i_callback_program      = sy-repid
*    i_callback_top_of_page  = 'TOP-OF-PAGE'  "see FORM
    i_callback_user_command = 'USER_COMMAND'
*   i_grid_title            = outtext
    is_layout               = gd_layout
    it_fieldcat             = fieldcatalog[]
*   it_special_groups       = gd_tabgroup
    it_events               = gt_events
    is_print                = gd_prntparams
    i_save                  = 'X'
*   is_variant              = z_template
  TABLES
    t_outtab                = lt_struc
  EXCEPTIONS
    program_error           = 1
    OTHERS                  = 2.
