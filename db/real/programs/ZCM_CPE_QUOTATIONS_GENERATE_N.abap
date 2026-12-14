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

report  zcm_cpe_quotations_generate_n.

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

parameters:
    p_qsrc              type cpet_quotsrc     obligatory,
    p_qtype             type cpet_quottype    obligatory,
    p_qname             type cpet_quotname    obligatory,
    p_date_l            type cpet_quotdate    obligatory,
    p_date_h            type cpet_quotdate,
    p_time              type cpet_quottime.

selection-screen skip.

parameters: p_hpl type vvrhandpl        matchcode object h_twh01_core obligatory,
            p_krs type ti_kursart       obligatory.

************************************************************************
* Data Definition
************************************************************************

* read cpe customizing
data:
      ls_cpec_quotname type cpec_quotname.

* cpe quotation table
data:
      lt_cped_upd               type standard table of cped_pricequot,
      ls_cped_upd               like line of lt_cped_upd,
      lv_cped_lines             type i.

data:
      lv_price like ls_cped_upd-pricequot,
      lv_date  type cpet_quotdate,
      lv_date1  type cpet_quotdate.

data: ls_vtideri        type vtideri,
      ls_atras          type atras,
      ls_quottype       type trcocc_quottype,
      ls_quot_source    type trcocc_quotsrc,
      ls_tzuni          type tzuni,
      ls_quot_gen       type zcm_quot_gen,
      " tables
      lt_vtideri        type standard table of vtideri,
      lt_atras          type standard table of atras,
      lt_quottype       type standard table of trcocc_quottype,
      lt_quot_source    type standard table of trcocc_quotsrc,
      "variables
      lv_cty_quot_name  type tcr_cty_quotname,
      lv_commodity_id   type trco_comm_id,
      lv_error          type flag.

ranges: lrt_quottype    for trcocc_quottype-cty_quot_type,
        lrt_quot_source for trcocc_quotsrc-cty_quot_source.
data:   lrs_quottype    like line of lrt_quottype,
        lrs_quot_source like line of lrt_quot_source.

************************************************************************
* Source Code
************************************************************************


if p_date_h > sy-datum.
  p_date_h = sy-datum.
endif.

if p_date_h is initial.     " set end date if empty
  p_date_h = p_date_l.
endif.

if p_date_l > p_date_h.     " check start date is before end date
  write 'wrong input, start date greater than end date'.
  exit.
endif.

* read quotation customizing (uom, currency, ...) and check is maintained
select single * from cpec_quotname
                into corresponding fields of ls_cpec_quotname
                where quotsrc  = p_qsrc      and
                      quottype = p_qtype    and
                      quotname = p_qname.
*check input
if sy-subrc <> 0.
  write 'wrong input, combination of source, type and quotation name does not exist'.
  exit.
endif.

" Check customizing if we are allowed to process this entry or if it's supposed to be handled by a different report...
select single * from zcm_quot_gen
                into ls_quot_gen
                where quotname = ls_cpec_quotname-quotname
                  and repid = sy-repid.
if sy-subrc <> 0.
  write 'Quotation not assigned to Report ID'.
  exit.
endif.

* set startdate for loop
lv_date = p_date_l.

* loop to create for each day an table entry.
while lv_date le p_date_h.

  clear: lv_price, lv_date1.
  clear ls_cped_upd.

*{   INSERT         EC3K900436                                        1
  data: lv_day like scal-indicator.
  call function 'DATE_COMPUTE_DAY'
    exporting
      date = lv_date
    importing
      day  = lv_day.

  if lv_day ='6' or lv_day = '7'.
*   increase date for next loop.
    lv_date = lv_date + 1.
    continue.
  endif.
*}   INSERT

*... D047473 BEGIN
*.. instead of random number, get the closest future price from ATRAS and subrtact a little to have realistic values

  " get quotation name (TRM) from Quotation Name (CPE) from TRCOCC_QUOTNAM
  select single cty_quot_name
    from trcocc_quotnam
    into lv_cty_quot_name
    where quotname = p_qname.

  if not sy-subrc = 0.
    lv_error = 'X'.
    write: 'TRM Quotation not determined.'.
    exit.
  endif.

  " with the quotname, derive the commodity ID from trcot_cty_master
  select single commodity_id
    into lv_commodity_id
    from trcot_cty_master
    where quotname = lv_cty_quot_name.

  if not sy-subrc = 0.
    lv_error = 'X'.
    write: 'Commodity ID not determined.'.
    exit.
  endif.

  " get future from atras
  select * from vtideri
    into table lt_vtideri
    where commodity_id = lv_commodity_id.

  " get the most current one
  sort lt_vtideri by dlhandel ascending.
  delete lt_vtideri where dlhandel < lv_date.
  read table lt_vtideri into ls_vtideri index 1.

  select * from atras
    into table lt_atras
    where ranl = ls_vtideri-ranl
    and rhandpl = p_hpl
    and skursart = p_krs.

  sort lt_atras by dkurs descending.
  delete lt_atras where dkurs > lv_date.

  read table lt_atras into ls_atras index 1.
  " this is the one!
  if sy-subrc = 0.
    lv_price = ls_atras-pktkur / 100 * 99.

    " conversion...
    select single * from tzuni into ls_tzuni where srunit = ls_atras-waers and sswhr = ls_cpec_quotname-quotcurr.
    if sy-subrc = 0.
      lv_price = lv_price * ls_tzuni-brunit.
    endif.
    " date
    lv_date1 = ls_atras-dkurs.
  else.
    lv_error = 'X'.
    write: 'No data found.'.
    exit.
  endif.
*... D047473 END

  ls_cped_upd-quotsrc       = p_qsrc.
  ls_cped_upd-quottype      = p_qtype.
  ls_cped_upd-quotname      = p_qname.
  ls_cped_upd-quotdate      = lv_date1.
  ls_cped_upd-quottime      = p_time.
  ls_cped_upd-validto       = '99991231000000'.
  ls_cped_upd-pricequot     = lv_price.
  ls_cped_upd-quotcurr      = ls_cpec_quotname-quotcurr.
  ls_cped_upd-quotprun      = ls_cpec_quotname-quotprun.
  ls_cped_upd-quotuom       = ls_cpec_quotname-quotuom.

  append ls_cped_upd to lt_cped_upd.

* increase date for next loop.
  lv_date = lv_date + 1.

endwhile.

check lv_error is initial.

* number of lines created
lv_cped_lines = lines( lt_cped_upd ).

write lv_cped_lines.
write 'lines created'.

modify cped_pricequot from table lt_cped_upd.

if sy-subrc eq 0.
  commit work.
  write 'and saved successfully'.
else.
  write 'and NOT saved successfully'.
endif.
