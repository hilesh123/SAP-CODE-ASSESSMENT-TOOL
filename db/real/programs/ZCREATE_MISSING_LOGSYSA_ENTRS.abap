*&---------------------------------------------------------------------*
*& Report  ZCREATE_MISSING_LOGSYSA_ENTRS
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZCREATE_MISSING_LOGSYSA_ENTRS.
PARAMETERS: sysrel TYPE esh_e_om_sysrel DEFAULT 'PLMWUI'.

DATA:
    lt_dest_all                 TYPE esh_t_co_dest_bos,
    lt_logsysa_ext              TYPE esh_t_om_logsysa_ext,
    lt_sysrel_ext               TYPE esh_t_om_sysrel_ext,
    lv_lines                    TYPE i.

FIELD-SYMBOLS:
    <ls_dest>                   TYPE esh_s_co_dest_bos,
    <ls_logsysa_ext>            TYPE esh_s_om_logsysa_ext,
    <ls_sysrel_ext>             TYPE esh_s_om_sysrel_ext.


cl_esh_om_models=>get_sysrel(
    EXPORTING
      iv_get_sysrel_all = abap_true
    CHANGING
      ct_sysrel_ext     = lt_sysrel_ext ).

READ TABLE lt_sysrel_ext TRANSPORTING NO FIELDS
  WITH KEY sysrel = sysrel.
IF sy-subrc IS NOT INITIAL.
     WRITE: / 'Software component', sysrel, 'does not exist.'.
   RETURN.
 ENDIF.

 CHECK sysrel IS NOT INITIAL.

* Get local connectivity
 cl_esh_con_bos=>if_esh_con_generic~get_all_connections(
   EXPORTING
     iv_connector_type   = cl_esh_om_constants=>gc_template_type_cr
     iv_prodvers         = sysrel
     iv_no_add_to_buffer = abap_true
     iv_all_connections  = abap_true
   IMPORTING
     et_connection       = lt_dest_all ).



 READ TABLE lt_dest_all ASSIGNING <ls_dest>
   WITH KEY co_type         = cl_esh_om_constants=>gc_template_type_cr
            system_id       = sy-sysid
            client          = sy-mandt
            is_local_system = abap_true.

 IF sy-subrc IS NOT INITIAL.
   WRITE: / 'There is nothing to be done as the local connectivity does n ot exist.'.
   RETURN.
 ENDIF.

* Set LOGSYSA for complete stack
 TRY.
     cl_esh_om_models=>get_all_sysrel_used(
       EXPORTING
         iv_sysrel                   = sysrel
         iv_stack_type               = cl_esh_om_constants=>gc_stack_type_default
                 CHANGING
          ct_sysrel_ext               = lt_sysrel_ext ).
    CATCH cx_esh_om_engine .
      WRITE: / 'Error while reading the software components included belowsoftware component', sysrel.
      RETURN.
  ENDTRY.

  LOOP AT lt_sysrel_ext ASSIGNING <ls_sysrel_ext>.

    APPEND INITIAL LINE TO lt_logsysa_ext
        ASSIGNING <ls_logsysa_ext>.
    <ls_logsysa_ext>-sysrel           = <ls_sysrel_ext>-sysrel.
    <ls_logsysa_ext>-logsys           = <ls_dest>-connection_guid.

  ENDLOOP.


  CHECK lt_logsysa_ext IS NOT INITIAL.

  TRY.
      cl_esh_om_models=>set_logsysa( it_logsysa_ext = lt_logsysa_ext
                                     ir_applog      = cl_esh_mu_ui_log=>applog ).


      cl_esh_om_models=>save( iv_synchronous = abap_true
                              iv_wait        = abap_false
                              iv_commit      = abap_false
                              iv_mode        = cl_esh_om_constants=>gc_mode_config ).

    CATCH cx_esh_om_engine.
      WRITE: / 'Insert of missing entries into table ESH_OM_LOGSYSA was not successful for software component', sysrel.
      RETURN.
  ENDTRY.

 cl_esh_con_bos=>commit( ).

 WRITE: / 'Insert of missing entries into table ESH_OM_LOGSYSA was succes  sful for software component', sysrel.

 DESCRIBE TABLE lt_logsysa_ext LINES lv_lines.

 WRITE: / lv_lines, 'entries have been inserted'.
