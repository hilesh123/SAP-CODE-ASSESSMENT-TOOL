REPORT ZALV_CREATION.



START-OF-SELECTION.

  SELECT vbak~vbeln, vbap~posnr, kna1~name1
    FROM vbak
    INNER JOIN vbap ON vbak~vbeln = vbap~vbeln
    INNER JOIN kna1 ON vbak~kunnr = kna1~kunnr
    INTO TABLE @DATA(lt_data).

  cl_salv_table=>factory(
    IMPORTING r_salv_table = DATA(lo_alv)
    CHANGING  t_table = lt_data ).
  lo_alv->display( ).
