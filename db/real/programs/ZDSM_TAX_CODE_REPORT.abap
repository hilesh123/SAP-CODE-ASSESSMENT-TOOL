*&---------------------------------------------------------------------*
*& Report  ZDSM_TAX_CODE_REPORT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZDSM_TAX_CODE_REPORT.

DATA: lo_ui_execution TYPE REF TO if_fdt_wd_ui_execution,
      lo_ui_mode      TYPE REF TO if_fdt_wd_ui_mode,
      lv_mmode        TYPE if_fdt_wd_types=>catalog_maintenance_mode.


lo_ui_execution = cl_fdt_wd_factory=>if_fdt_wd_factory~get_instance( )->get_ui_execution( ).


CREATE OBJECT lo_ui_mode TYPE ztax_code_catalog_ui_config.
lo_ui_execution->set_ui_mode( lo_ui_mode ).


lo_ui_execution->execute_catalog_browser(
  EXPORTING
    iv_id                      = '0050568569171ED396EAF0AC20C27085'
    iv_maintenance_mode        = if_fdt_wd_constants=>gc_catalog_mmode_no_maint
    iv_enable_structure_change = abap_false
).
