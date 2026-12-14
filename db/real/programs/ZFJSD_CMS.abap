*&---------------------------------------------------------------------*
*& Report  ZFJSD_CMS
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZFJSD_CMS.
data: gv_dsavb_on.
tables: but100.


data: lx type ref to CX_DYNAMIC_CHECK.

try.

  message x100(ukm_bp).

 catch CX_DYNAMIC_CHECK into lx.
   write 'hello'..
endtry.

*
*delete  from but100 where dfval = '0000' or dfval = '0001'.
*delete  from bp3100 where criter = '0000' or criter = '0001'.



form set_dif using icriter like bpcriterflds-criter.

*function fsdt_bupa_event_dsavb.
*"----------------------------------------------------------------------
*"*"Lokale Schnittstelle:
*"----------------------------------------------------------------------

  data:
    lt_current_roles  type tty_but100,
    lt_role_cats      type fsbp_tb003a_tty,
    lt_criter_uses    type fsbp_diff_cust_tty,
    lt_criterions_new type fsbp_diff_criterion_tty,
    lt_roles          type fsbp_role_tty,
    lv_criterion      type bu_dftval,
    lv_changeind      type xo_change_indicator.
  field-symbols:
    <current_role>    like line of lt_current_roles,
    <role_cat>        like line of lt_role_cats.

   data: bpcriterflds like bpcriterflds.
  check gv_dsavb_on is initial. " avoid infinite loop 1(3)
*  check bpcriterflds-criter is not initial.
  move icriter to bpcriterflds-criter.
  lv_criterion = bpcriterflds-criter.
  check fsbp_so_diff_criterion=>check_criterion( lv_criterion ) is not initial.

  gv_dsavb_on = 'X'.            "avoid infinite loop 2(3)
  lt_criterions_new = fsbp_bdt_adapter=>get_criterions_new( ).
  lt_current_roles  = fsbp_bdt_adapter=>get_roles_with_differentation( ).
  lt_criter_uses    = fsbp_so_diff_criterion=>get_criterion_uses( ).
  clear gv_dsavb_on.            " avoid infinite loop 3(3)

  sort lt_current_roles.
* if criterion has no data, we don't need to store in BUT100
  read table lt_criterions_new transporting no fields
    with table key table_line = lv_criterion.

  if sy-subrc = 0.
* better add the criterion
    loop at lt_current_roles assigning <current_role>.
      read table lt_current_roles transporting no fields
        with key rltyp = <current_role>-rltyp
                 dfval = lv_criterion.
      check sy-subrc <> 0.

      lt_role_cats = fsbp_bupa_services=>get_role_categories( i_role = <current_role>-rltyp ).
      loop at lt_role_cats assigning <role_cat>.
        read table lt_criter_uses transporting no fields
          with key rltyp = <role_cat>-rolecategory.
        check sy-subrc = 0.
        append <current_role>-rltyp to lt_roles.
        exit.
      endloop.

    endloop.

    check lt_roles is not initial
      and fsbp_bdt_adapter=>add_new_role_entries_diff(
            i_criterion = lv_criterion
            i_roles     = lt_roles
          ) = 'X'.
    lv_changeind = if_xo_const_change_indicators=>insert.
  else.
* try to erase the criterion
    loop at lt_current_roles assigning <current_role>.
      append <current_role>-rltyp to lt_roles.
    endloop.

    check lt_roles is not initial
      and fsbp_bdt_adapter=>remove_new_role_entries_diff(
            i_criterion = lv_criterion
            i_roles     = lt_roles
          ) = 'X'.
    lv_changeind = if_xo_const_change_indicators=>delete.
  endif.

  call function 'BUP_BUPA_BUT100_DFVAL_COLLECT'
    exporting
      i_dftyp     = if_fsbp_const_diff_criterion=>differentiation_type_element
      i_dfval     = lv_criterion
      i_changeind = lv_changeind.
endform.

form ext_test1  using is_item type ukm_s_check_item
                 is_schedule type ukm_t_check_schedule.



endform.


DATA: BEGIN OF ls_item2.
.INCLUDE TYPE ukm_s_check_item.
DATA:     group TYPE ukm_t_check_schedule,
       END OF ls_item2.

form ext_test2 using ls_item2 structure ls_item2.

endform.
