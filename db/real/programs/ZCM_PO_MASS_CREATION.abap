*&---------------------------------------------------------------------*
*& Report  Z_PO_MASS_CREATION
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZCM_PO_MASS_CREATION.


DATA: lt_ekpo TYPE ekpo_tty,
      lt_poitem TYPE bapimepoitem_tp,
      lt_poitemx TYPE bapimepoitemx_tp,
      lt_return  TYPE bapiret2_t,
      ls_poheaderx TYPE bapimepoheaderx,
      ls_poitem    TYPE bapimepoitem,
      ls_poitemx  TYPE bapimepoitemx,
      ls_ekko TYPE ekko,
      ls_poheader TYPE bapimepoheader,
      lv_doc_number type ekko-ebeln,
      lv_no_commit type abap_bool.

DATA: t1    TYPE i,
      t2    TYPE i,
      t0    TYPE i,
      lv_odm_num type i.

FIELD-SYMBOLS: <ls_ekpo> TYPE ekpo,
               <fs_return>   TYPE bapiret2.


parameters: p_ebeln    type ekko-ebeln,
            p_items    type i.

CALL FUNCTION 'ME_EKKO_SINGLE_READ'
  EXPORTING
    PI_EBELN = p_ebeln
  IMPORTING
    PO_EKKO  = ls_ekko.

IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.



CALL FUNCTION 'ME_EKPO_READ_WITH_EBELN'
  EXPORTING
    PI_EBELN = p_ebeln
  TABLES
    PTO_EKPO = lt_ekpo.

IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.

read table lt_ekpo ASSIGNING <ls_ekpo> index 1.
if sy-subrc ne 0.
  return.
endif.

* header
ls_poheader-comp_code = ls_ekko-bukrs.
ls_poheaderx-comp_code = abap_true.
ls_poheader-doc_type = ls_ekko-bsart.
ls_poheaderx-doc_type = abap_true.
ls_poheader-vendor = ls_ekko-lifnr .
ls_poheaderx-vendor = abap_true.
ls_poheader-purch_org = ls_ekko-ekorg.
ls_poheaderx-purch_org = abap_true.
ls_poheader-pur_group = ls_ekko-ekgrp.
ls_poheaderx-pur_group = abap_true.

* break gollm.

GET RUN TIME FIELD t0.

DO p_items TIMES.

* item
  IF ls_poitem-po_item IS INITIAL.
    ls_poitem-po_item   = <ls_ekpo>-ebelp.
    ls_poitemx-po_item   = <ls_ekpo>-ebelp.
  ELSE.
    ls_poitem-po_item   = ls_poitem-po_item + 10.
    ls_poitemx-po_item   = ls_poitemx-po_item + 10.
  ENDIF.
  ls_poitemx-po_itemx = abap_true.
  ls_poitem-material  = <ls_ekpo>-matnr.
  ls_poitemx-material = abap_true.
  ls_poitem-short_text  = <ls_ekpo>-txz01.
  ls_poitemx-short_text = abap_true.
  ls_poitem-plant = <ls_ekpo>-werks.
  ls_poitemx-plant = abap_true.
  ls_poitem-matl_group = <ls_ekpo>-matkl.
  ls_poitemx-matl_group = abap_true.
  ls_poitem-info_rec = <ls_ekpo>-infnr.
  ls_poitemx-info_rec = abap_true.
  IF ls_poitem-quantity IS INITIAL.
    ls_poitem-quantity = <ls_ekpo>-menge.
  ELSE.
    ls_poitem-quantity = ls_poitem-quantity + 1.
  ENDIF.
  ls_poitemx-quantity = abap_true.
  ls_poitem-po_unit = <ls_ekpo>-meins.
  ls_poitemx-po_unit = abap_true.
  ls_poitem-net_price = <ls_ekpo>-netpr.
  ls_poitemx-net_price = abap_true.
  ls_poitem-price_unit = <ls_ekpo>-peinh.
  ls_poitemx-price_unit = abap_true.
  ls_poitem-item_cat = <ls_ekpo>-pstyp.
  ls_poitemx-item_cat = abap_true.
  ls_poitem-gr_ind = <ls_ekpo>-wepos.
  ls_poitemx-gr_ind = abap_true.
  ls_poitem-gr_non_val = <ls_ekpo>-weunb.
  ls_poitemx-gr_non_val = abap_true.
  ls_poitem-ir_ind = <ls_ekpo>-repos.
  ls_poitemx-ir_ind = abap_true.
  ls_poitem-gr_basediv = <ls_ekpo>-webre.
  ls_poitemx-gr_basediv = abap_true.
  ls_poitem-tax_code = <ls_ekpo>-mwskz.
  ls_poitemx-tax_code = abap_true.
  APPEND ls_poitem TO lt_poitem.
  APPEND ls_poitemx TO lt_poitemx.
ENDDO.


CALL FUNCTION 'BAPI_PO_CREATE1'
  EXPORTING
    POHEADER         = ls_poheader
    POHEADERX        = ls_poheaderx
  IMPORTING
    EXPPURCHASEORDER = lv_doc_number
  TABLES
    RETURN           = lt_return
    POITEM           = lt_poitem
    POITEMX          = lt_poitemx.


loop at lt_return assigning <fs_return> where type = 'E' or
                                              type = 'A'.
  lv_no_commit = abap_true.
  exit. "from loop
endloop.

if lv_no_commit is initial.
  COMMIT WORK.
endif.

GET RUN TIME FIELD t1.

t2 = t1 - t0.

* break gollm.

write: lv_doc_number, 'PO created:'.
write: t2 , 'Duration for'.
write: p_items , 'items'.
