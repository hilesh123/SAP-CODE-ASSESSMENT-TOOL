REPORT  zalv_enh.

DATA: BEGIN OF wa,
       carrid   TYPE spfli-carrid,
       connid   TYPE spfli-connid,
       cityfrom TYPE spfli-cityfrom,
       cityto   TYPE spfli-cityto,
      END OF wa.

DATA: it_spfli LIKE TABLE OF wa.

DATA: r_alvtab TYPE REF TO cl_salv_table.


START-OF-SELECTION.

  SELECT * FROM spfli INTO CORRESPONDING FIELDS OF TABLE it_spfli.

  CALL METHOD cl_salv_table=>factory
    IMPORTING
      r_salv_table = r_alvtab
    CHANGING
      t_table      = it_spfli.

  r_alvtab->display( ).
