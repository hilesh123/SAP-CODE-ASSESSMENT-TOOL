REPORT zmm_batch_chk.

DATA lt_batch TYPE STANDARD TABLE OF i_batch.

START-OF-SELECTION.
  SELECT batch, material FROM i_batch
    INTO CORRESPONDING FIELDS OF TABLE @lt_batch
    WHERE material = 'TEST'.
  cl_demo_output=>display( lt_batch ).
