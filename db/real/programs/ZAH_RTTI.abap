REPORT  zah_rtti.

DATA: gr_type_description TYPE REF TO cl_abap_typedescr.

DATA: var_simple TYPE p LENGTH 3. " or c

* 1st step: examine simple simple variable
CALL METHOD cl_abap_typedescr=>describe_by_data
EXPORTING
  p_data      = var_simple
  RECEIVING
  p_descr_ref = gr_type_description.
.
IF gr_type_description->kind = cl_abap_typedescr=>kind_elem.
  WRITE: / 'elementar'.
  IF gr_type_description->type_kind = cl_abap_typedescr=>typekind_char.
    WRITE: / 'Typ ist zeichenartig'.
  ELSE.
    WRITE: / 'Typ ist nicht zeichenartig'.
  ENDIF.
ELSE.
  WRITE: / 'Was Nichtelementares'.
ENDIF.


* 2nd step: examine structured variable
DATA:
      var_structure         TYPE spfli,
      gr_struct_description TYPE REF TO cl_abap_structdescr,
      gt_ddic_fields        TYPE ddfields,
      gt_components         TYPE abap_component_tab. "<> ABAP_COMPDESCR_TAB

gr_type_description = cl_abap_typedescr=>describe_by_data(
p_data      = var_structure ).

IF gr_type_description->type_kind = cl_abap_typedescr=>typekind_struct1.
  gr_struct_description ?= gr_type_description.
  gt_ddic_fields = gr_struct_description->get_ddic_field_list( ).
ENDIF.
gt_components = gr_struct_description->get_components( ).
BREAK-POINT.
* In the debugger, compare two fields with similar names
* but completely different structure:
* 1st: attribute gr_struct_description->components
* 2nd: gt_components (result from get_components call)

* 3rd step: examine object variable
DATA:
      gr_container TYPE REF TO cl_gui_custom_container,
      gr_class_descr TYPE REF TO cl_abap_classdescr,
      gv_class_name TYPE abap_abstypename.
CREATE OBJECT gr_container EXPORTING container_name = 'DUMMY'.

CALL METHOD cl_abap_classdescr=>get_class_name
EXPORTING
  p_object = gr_container
  RECEIVING
  p_name   = gv_class_name.

BREAK-POINT.
