*&---------------------------------------------------------------------*
*& Report  /AIF/TEST_PERS_XML_FLBOOKINGS
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zaif_demo_create_flbookings.

* input parameters for booking generation
PARAMETERS:
            p_agency TYPE stravelag-agencynum,
            p_cnt_b TYPE i DEFAULT 100,
            p_cnt_fl TYPE i DEFAULT 10,
            p_cnt_cu TYPE i DEFAULT 100,
            p_cntry TYPE t005-land1,
            p_chkst TYPE c,
            p_datum TYPE sy-datum DEFAULT sy-datum.

START-OF-SELECTION.

* declare local data
  DATA: lrs_flight_booking TYPE REF TO data,
        lrt_flight_booking TYPE REF TO data,
        lt_pers_bookings TYPE /aif/pers_test_raw_flbook_tt,
        lv_tabix TYPE sy-tabix,
        lv_comp TYPE /aif/rectype VALUE 'BOOKING'.
  FIELD-SYMBOLS: <ls_pers_booking> TYPE /aif/pers_test_raw_flbook,
                 <ls_flight_booking> TYPE any,
                 <ls_comp> TYPE any,
                 <lt_comp_table> TYPE STANDARD TABLE,
                 <ls_comp_table_line> TYPE any,
                 <lt_flight_bookings> TYPE STANDARD TABLE,
                 <lv_class> TYPE any.

* generate flight booking data
* convert to given structure

* the following structures are supported:
* 1. /AIF/PERS_TEST_RAW_FLBOOK --> in <lt_flight_bookings>, many XML messages are stored
* 2. Other structure, no record type --> other structures should have same field names as /AIF/TEST_RAW_FLBOOKING
* 3. Other structure, structured record type --> record type should have same field names as /AIF/TEST_RAW_FLBOOKING
* 4. Other structure, sub-table as record type --> line structure should have same field names as /AIF/TEST_RAW_FLBOOKING
  CALL FUNCTION '/AIF/TEST_GEN_FLBOOKING_DATA'
    EXPORTING
      p_agency         = p_agency
      p_cnt_b          = p_cnt_b
      p_cnt_fl         = p_cnt_fl
      p_cnt_cu         = p_cnt_cu
      p_cntry          = p_cntry
      p_chk_seats      = p_chkst
      p_datum          = p_datum
    IMPORTING
      et_pers_bookings = lt_pers_bookings
    EXCEPTIONS
      error            = 1
      OTHERS           = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

* copy generated test data to raw structure
  CREATE DATA lrs_flight_booking TYPE zaif_demo_pers_raw_flbook.
  ASSIGN lrs_flight_booking->* TO <ls_flight_booking>. " RAW structure
  ASSIGN COMPONENT lv_comp OF STRUCTURE <ls_flight_booking> TO <ls_comp>.

  CREATE DATA lrt_flight_booking TYPE TABLE OF zaif_demo_pers_raw_flbook.
  ASSIGN lrt_flight_booking->* TO <lt_flight_bookings>.

  LOOP AT lt_pers_bookings ASSIGNING <ls_pers_booking>.
    lv_tabix = sy-tabix.

    ASSIGN COMPONENT lv_comp OF STRUCTURE <ls_flight_booking> TO <ls_comp>.
    CHECK <ls_comp> IS ASSIGNED.
    MOVE-CORRESPONDING <ls_pers_booking>-booking TO <ls_comp>.

    ASSIGN COMPONENT 'CLASS' OF STRUCTURE <ls_comp> TO <lv_class>.
    CHECK <lv_class> IS ASSIGNED.

    <lv_class> = 'Economy'.
    IF lv_tabix MOD 25 = 0.
      <lv_class> = 'First'.
    ELSEIF lv_tabix MOD 10 = 0.
      <lv_class> = 'Business'.
    ENDIF.

    APPEND <ls_flight_booking> TO <lt_flight_bookings>.
  ENDLOOP.

* call XML Enabler
  CALL METHOD /aif/cl_enabler_xml=>transfer_to_aif_mult
    EXPORTING
      iv_queue_ns      = 'DEMO'
      iv_queue_name    = 'ASY'
      it_any_structure = <lt_flight_bookings>.
