report ZSAPMP56T.

data: pernr like PSKEY-pernr,                       "ts01
      tripno LIKE BAPITRIP-TRIPNO,
      req_plan like syst-input.

data: custom_control    TYPE REF TO  cl_gui_custom_container,
      html_control      TYPE REF TO  cl_gui_html_viewer.

INCLUDE ZMP56T_PBO_0009O01.
