*&---------------------------------------------------------------------*
*& Report  ZCM_DCS_MKT_DATA_STREAM_TEST
*&
*&---------------------------------------------------------------------*
*&test report that generates a definable amount of quotes over a
*& definable period of time
*&---------------------------------------------------------------------*
REPORT ZCM_DCS_MKT_DATA_STREAM_TEST.


*********************************************************************************
* Code which changes the quotation
*********************************************************************************

DATA:       lv_rand            TYPE  INT4,
            lv_factor          type P decimals 4,
            lt_quotations_ddic TYPE TABLE OF tbat_pricequot_f,
            ls_pricequot       TYPE tbat_pricequot_f.

DATA:
  lo_producer TYPE REF TO if_amc_message_producer_text,
  lv_message  TYPE string.
lv_message = |Quuote has been changed. Reload the page to view the updated quotes|.


PARAMETERS: p_dcsid LIKE tbat_pricequot_f-dcsid,
            p_mic   LIKE tbat_pricequot_f-mic,
            p_kd    LIKE tbat_pricequot_f-keydate,
            p_pt    LIKE tbat_pricequot_f-pricetype,
            p_noquo TYPE int3 DEFAULT 10,
            p_secp  TYPE int3 DEFAULT 10.

"create AMC message producer
TRY.
    lo_producer ?= cl_amc_channel_manager=>create_message_producer(
    i_application_id = 'ZDCS_QUOTE_AMC'
    i_channel_id = '/quotechange' ).
  CATCH cx_amc_error INTO DATA(lx_amc_error).
    RETURN.
ENDTRY.


" get an entry (we dont care which one)
SELECT SINGLE * FROM tbat_pricequot_f  INTO ls_pricequot
          WHERE
    dcsid = p_dcsid AND
    mic = p_mic AND
    keydate = p_kd AND
    pricetype = p_pt
 .

 " set current data as pricedate
 ls_pricequot-pricedate = sy-datum.


DO p_noquo TIMES.

* generate price
* generate random number
  CALL FUNCTION 'QF05_RANDOM_INTEGER'
    EXPORTING
      ran_int_max   = 100
      ran_int_min   = -100
    IMPORTING
      ran_int       = lv_rand
    EXCEPTIONS
      invalid_input = 1
      OTHERS        = 2.

  lv_factor = round( val = 1 + ( lv_rand / 100000 ) dec = 5 ).

  ls_pricequot-price = round( val =  ls_pricequot-price * lv_factor dec = 2 ).

* set validfrom
GET TIME STAMP FIELD ls_pricequot-validfrom.

* insert and commit
insert into tbat_pricequot_f VALUES ls_pricequot.
COMMIT WORK.

"BREAK-POINT.


*********************************************************************************
* Code to invoke the APC to notify the quotation level change
*********************************************************************************

  TRY.
       lo_producer->send( i_message = lv_message ).
  ENDTRY.

*********************************************************************************
  WRITE : / 'Quote Has been updated successfully. Random Number ', lv_factor, ' Price ', ls_pricequot-price.


* wait x seconds
  WAIT UP TO p_secp SECONDS.

ENDDO.
