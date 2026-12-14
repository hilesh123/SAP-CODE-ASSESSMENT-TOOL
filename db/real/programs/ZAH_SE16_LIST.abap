REPORT  zah_se16.

PARAMETERS:
  pa_tab TYPE dd02t-tabname VALUE CHECK MEMORY ID dtb.

DATA:
  itab TYPE REF TO data.


FIELD-SYMBOLS:
  <tab>  TYPE ANY TABLE,
  <wa>   TYPE ANY,
  <comp> TYPE ANY.

START-OF-SELECTION.
  CREATE DATA itab TYPE TABLE OF (pa_tab).
  ASSIGN itab->* TO <tab>.

  SELECT * FROM (pa_tab) INTO TABLE <tab>.

  LOOP AT <tab> ASSIGNING <wa>.
    DO.
      ASSIGN COMPONENT sy-index OF STRUCTURE <wa> TO <comp>.
      IF sy-subrc <> 0.
        NEW-LINE.
        EXIT.
      ENDIF.
      WRITE: <comp>.
    ENDDO.
  ENDLOOP.


************************************************************
TOP-OF-PAGE.
  DATA:
  ref_type_struct TYPE REF TO cl_abap_structdescr,
  it_ddfields     TYPE ddfields,
  wa              LIKE LINE OF it_ddfields.

  FORMAT COLOR COL_HEADING.

* Herausfinden des Typs
  ref_type_struct ?= cl_abap_typedescr=>describe_by_data( <wa> ).

* Alternative:
*  ref_type_struct ?= cl_abap_typedescr=>describe_by_name( pa_tab ).

  CALL METHOD ref_type_struct->get_ddic_field_list
    RECEIVING
      p_field_list = it_ddfields.

  BREAK-POINT.

  LOOP AT it_ddfields
    INTO wa.
    WRITE AT (wa-outputlen) wa-reptext.
  ENDLOOP.
