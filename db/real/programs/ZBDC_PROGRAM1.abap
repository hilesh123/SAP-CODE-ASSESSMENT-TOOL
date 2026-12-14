REPORT ZBDC_PROGRAM1.




INCLUDE z_bdc_top.      " Top - Types, Data Declaration
INCLUDE z_bdc_sel.      " Selection Screen
INCLUDE z_bdc_class.    " Class Definition
INCLUDE z_bdc_impl.     " Class Implementation
include z_bdc_form.


START-OF-SELECTION.
  DATA(lo_bdc) = NEW lcl_bdc_hana( ).

  lo_bdc->get_data( ).        " 1. HANA Select - Get Data
  lo_bdc->process_bdc( ).     " 2. BDC Call Transaction
  lo_bdc->display_alv( ).     " 3. Display Result
