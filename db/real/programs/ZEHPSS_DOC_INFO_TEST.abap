*&---------------------------------------------------------------------*
*& Report  ZEHPSS_DOC_INFO_TEST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zehpss_doc_info_test.

PARAMETERS: p_matnr TYPE matnr.


DATA go_document_data TYPE REF TO zcl_ehpss_od_document_data.
DATA gt_document_types TYPE /iwbep/t_cod_select_options.
DATA gs_document_type LIKE LINE OF gt_document_types.
DATA gt_document_info TYPE zcl_ehpss_od_document_data=>gty_t_doc_info.
DATA gs_document_info LIKE LINE OF gt_document_info.


CREATE OBJECT go_document_data.

CLEAR gt_document_types.

gs_document_type-sign = 'I'.
gs_document_type-option = 'EQ'.
gs_document_type-low = 'CP_MDB'.
APPEND gs_document_type TO gt_document_types.
gs_document_type-low = 'CP_COMPL'.
APPEND gs_document_type TO gt_document_types.
gs_document_type-low = 'LB_GHS3'.
APPEND gs_document_type TO gt_document_types.
gs_document_type-low = 'LB_GHS4'.
APPEND gs_document_type TO gt_document_types.
gs_document_type-low = 'LB_PROD'.
APPEND gs_document_type TO gt_document_types.
gs_document_type-low = 'LB_PRIM'.
APPEND gs_document_type TO gt_document_types.
gs_document_type-low = 'LB_SHIP'.
APPEND gs_document_type TO gt_document_types.
gs_document_type-low = 'LB_TRASNS'.
APPEND gs_document_type TO gt_document_types.
gs_document_type-low = 'MSDS'.
APPEND gs_document_type TO gt_document_types.

go_document_data->determine_document_info(
  EXPORTING
    iv_material_number = p_matnr
    iv_language = 'E'
    it_document_types = gt_document_types
  IMPORTING
    et_document_info = gt_document_info
).

LOOP AT gt_document_info INTO gs_document_info.
  WRITE: / gs_document_info-material_id,
           gs_document_info-document_type_descr,
           gs_document_info-document_key,
           gs_document_info-material_name.
ENDLOOP.
