REPORT ZHDEC4.
CLASS lcl_customer DEFINITION.
  PUBLIC SECTION.
  METHODS m1 IMPORTING i_kunnr type kna1-kunnr
             EXPORTING e_name1 type kna1-name1
                       e_ort01 type kna1-ort01.
  ENDCLASS.

  CLASS lcl_customer IMPLEMENTATION.
    method m1.
      SELECT SINGLE name1 ort01 INTO ( e_name1,e_ort01 ) FROM kna1 WHERE kunnr = i_kunnr.



      ENDMETHOD.

    ENDCLASS.
