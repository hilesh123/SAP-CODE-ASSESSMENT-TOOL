*&---------------------------------------------------------------------*
*& Report  Z_CPE_QUOTATIONS_UPLOAD
*&
*&---------------------------------------------------------------------*
*& This reports creates quotation table entries for CPE Testing.
*& Existing data will be overwritten.
*& The price is a random number between lower and upper limit. If a
*&     fixed values is needed just set both values to the same or leave
*&     price maximum empty.
*& - quot-source, quot-type and quot-name have to be maintained
*&     in the cpe table.
*& - Start date is obligary.
*& - If End date is empty: End date = Start date.
*& - Price Minimum is obligary.
*& - If Price Maximum is empty: Price Max = Price Min.
*&
*& You could choose which database table shall be updated:
*&     CPE Quotation table or the ATRAS table
*&---------------------------------------------------------------------*

REPORT  zcm_cpe_quotations_generate.

* Selection Texts
* P_QSRC      Source of Quotation             --> from dictionary
* P_QTYPE	    Type of Quotation               --> from dictionary
* P_QNAME	    Quotation Name                  --> from dictionary
* P_DATE_L    Date of Price Quot - Start Date
* P_DATE_H    Date of Price Quot - End Dat
* P_TIME      Time of Price Quot              --> from dictionary
* P_PRICEL    Quotation Price - Minimum
* P_PRICEH    Quotation Price - Maximum
* P_FUTURE    Allow future values
* P_CPETAB    CPE Quotation Table
* P_ATRAS	    ATRAS Table

* Texts
* 001	        Which table shall be updated?

************************************************************************
* Selection Screen
************************************************************************
PARAMETERS:
    p_qsrc              TYPE cpet_quotsrc     OBLIGATORY,
    p_qtype             TYPE cpet_quottype    OBLIGATORY,
    p_qname             TYPE cpet_quotname    OBLIGATORY,
    p_date_l            TYPE cpet_quotdate    OBLIGATORY,
    p_date_h            TYPE cpet_quotdate,
    p_time              TYPE cpet_quottime,
    p_pricel            TYPE qf00-ran_int     OBLIGATORY,
    p_priceh            TYPE qf00-ran_int.

*SELECTION-SCREEN SKIP.
*PARAMETERS:
*    p_future            TYPE c AS CHECKBOX.

SELECTION-SCREEN SKIP.
SELECTION-SCREEN COMMENT /1(30) text-001.

PARAMETERS:
* Update CPE Quotation Database Table or Atrac Database Table
    p_cpetab            TYPE c1 RADIOBUTTON GROUP 1 DEFAULT 'X',
    p_atras             TYPE c1 RADIOBUTTON GROUP 1.

************************************************************************
* Data Definition
************************************************************************

* read cpe customizing
DATA:
      ls_cpec_quotname TYPE cpec_quotname.

* cpe quotation table
DATA:
      lt_cped_upd               TYPE STANDARD TABLE OF cped_pricequot,
      ls_cped_upd               LIKE LINE OF lt_cped_upd,
      lv_cped_lines             TYPE i.

* atras table
DATA:
      ls_atras TYPE atras,
      lt_atras TYPE TABLE OF atras.


DATA:
      lv_price TYPE qf00-ran_int,
      lv_date  TYPE cpet_quotdate.
*{   INSERT         EC3K901732                                        5
DATA:
      ls_quot_gen       type zcm_quot_gen.
*
*}   INSERT

************************************************************************
* Source Code
************************************************************************

* check if future values are allowed. If not and end date is in future set to current date.
*IF p_future NE 'X' AND p_date_h > sy-datum.
*  p_date_h = sy-datum.
*ENDIF.


IF p_date_h > sy-datum.
  p_date_h = sy-datum.
ENDIF.

IF p_date_h IS INITIAL.     " set end date if empty
  p_date_h = p_date_l.
ENDIF.

IF p_date_l > p_date_h.     " check start date is before end date
  WRITE 'wrong input, start date greater than end date'.
  EXIT.
ENDIF.

IF p_priceh IS INITIAL.     " set price max if empty
  p_priceh = p_pricel.
ENDIF.

IF p_pricel > p_priceh.     " check maximum is higher than minimum
  WRITE 'wrong input, price minimum is higher than price maximum'.
  EXIT.
ENDIF.

* read quotation customizing (uom, currency, ...) and check is maintained
SELECT SINGLE * FROM cpec_quotname
                INTO CORRESPONDING FIELDS OF ls_cpec_quotname
                WHERE quotsrc  = p_qsrc      AND
                      quottype = p_qtype    AND
                      quotname = p_qname.
*check input
IF sy-subrc <> 0.
  WRITE 'wrong input, combination of source, type and quotation name does not exist'.
  EXIT.
ENDIF.

*{   INSERT         EC3K901732                                        4

" Check customizing if we are allowed to process this entry or if it's supposed to be handled by a different report...
IF p_qtype = 'D'. "market data are available for Type D only at the moment.
  select single * from zcm_quot_gen
                  into ls_quot_gen
                  where quotname = ls_cpec_quotname-quotname
                    and repid = 'ZCM_CPE_QUOTATIONS_GENERATE_N'.
  if sy-subrc = 0. "handling is done in separat report or data is coming form data proviver
    write 'Market data is created by other report or coming from market data provider'.
    exit.
  endif.
endif.
*
*}   INSERT
* set startdate for loop
lv_date = p_date_l.

* loop to create for each day an table entry.
WHILE lv_date LE p_date_h.

  CLEAR lv_price.
  CLEAR ls_cped_upd.

*{   INSERT         EC3K900436                                        1
  DATA: lv_day LIKE scal-indicator.
  CALL FUNCTION 'DATE_COMPUTE_DAY'
    EXPORTING
      date = lv_date
    IMPORTING
      day  = lv_day.

  IF lv_day ='6' OR lv_day = '7'.
*   increase date for next loop.
    lv_date = lv_date + 1.
    CONTINUE.
  ENDIF.
*}   INSERT
* get random number within the given boundaries
*{   REPLACE        EC3K901543                                        2
*\  CALL FUNCTION 'QF05_RANDOM_INTEGER'
*\    EXPORTING
*\      ran_int_max   = p_priceh
*\      ran_int_min   = p_pricel
*\    IMPORTING
*\      ran_int       = lv_price
*\    EXCEPTIONS
*\      invalid_input = 1
*\      OTHERS        = 2.
*\  IF sy-subrc <> 0.
*\    EXIT.
*\  ENDIF.
Data L_priceh like p_priceh.
data l_pricel like P_pricel.

L_priceh = p_priceh * 100.
L_pricel = p_pricel * 100.
  CALL FUNCTION 'QF05_RANDOM_INTEGER'
    EXPORTING
      ran_int_max   = l_priceh
      ran_int_min   = l_pricel
    IMPORTING
      ran_int       = lv_price
    EXCEPTIONS
      invalid_input = 1
      OTHERS        = 2.
  IF sy-subrc <> 0.
    EXIT.
  ENDIF.
*}   REPLACE

  IF p_cpetab = 'X'.    " Update CPE Quotation Table
    ls_cped_upd-quotsrc       = p_qsrc.
    ls_cped_upd-quottype      = p_qtype.
    ls_cped_upd-quotname      = p_qname.
    ls_cped_upd-quotdate      = lv_date.
    ls_cped_upd-quottime      = p_time.
    ls_cped_upd-validto       = '99991231000000'.
*{   REPLACE        EC3K901543                                        3
*\    ls_cped_upd-pricequot     = lv_price.
    ls_cped_upd-pricequot     = lv_price / 100.
*}   REPLACE
    ls_cped_upd-quotcurr      = ls_cpec_quotname-quotcurr.
    ls_cped_upd-quotprun      = ls_cpec_quotname-quotprun.
    ls_cped_upd-quotuom       = ls_cpec_quotname-quotuom.

    APPEND ls_cped_upd TO lt_cped_upd.

  ELSE.                 " Update ATRAS Table
    ls_atras-rantyp           = '6'.                         " Contract Type
    ls_atras-ranl             = p_qname.                     " Treasury ID number
    ls_atras-rhandpl          = p_qsrc.                      "  Exchange
    ls_atras-skursart         = p_qtype.                     " Rate/Price Type - Treasury Instruments
    ls_atras-dkurs            = lv_date.                     " Rate/Price Date
    ls_atras-waers            = ls_cpec_quotname-quotcurr.   " Quotation currency
    ls_atras-pktkur           = lv_price.                    " Price of Unit
    ls_atras-skherk           = 'Z_REPORT'.                  " Source
    ls_atras-rbear            = sy-uname.                    " Employee ID
    ls_atras-dbear            = sy-datum.                    " Last Edited on
    ls_atras-tbear            = sy-uzeit.                    " Last Edited at

    APPEND ls_atras TO lt_atras.

  ENDIF.

* increase date for next loop.
  lv_date = lv_date + 1.

ENDWHILE.

* number of lines created
IF p_cpetab = 'X'.    " Update CPE Quotation Table
  lv_cped_lines = lines( lt_cped_upd ).
ELSE.                 " Update ATRAS Table
  lv_cped_lines = lines( lt_atras ).
ENDIF.

WRITE lv_cped_lines.
WRITE 'lines created'.

* database update
IF p_cpetab = 'X'.    " Update CPE Quotation Table
  MODIFY cped_pricequot FROM TABLE lt_cped_upd.
ELSE.                 " Update ATRAS Table
  MODIFY atras FROM TABLE lt_atras.
ENDIF.

IF sy-subrc EQ 0.
  COMMIT WORK.
  WRITE 'and saved successfully'.
ELSE.
  WRITE 'and NOT saved successfully'.
ENDIF.
