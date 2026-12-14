*&---------------------------------------------------------------------*
*& Report  ZGETBILLDOCINFO
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZGETBILLDOCINFO_TEST.

tables nast.

*form entry using return_code us_screen.

*   get the billing document number.


*  Header Info.

  data:billingdocnumber type vbeln_va,
       salesdocnumber type vgbel.
  data:custpurchaseordernum type bstkd,
       accountnumber type belnr_d,
       invoicedate type fkdat.

  data:totaltax type mwsbp,
       totalval type netwr.

  data:formoutput type fpformoutput.

  data:soldtonumber type char10,
  soldtoname  type  char35,
  soldtohousenumberstreet type  char35,
  soldtopostalcode  type  char10,
  soldtocity  type  char25,
  soldtocountry type  char3,
  soldtophonenumber type  char16,
  soldtoregion type char3,
  soldtodistrict type ort02_gp,
  soldtopo_box type pfach  .

  data:shiptonumber type char10,
  shiptoname  type  char35,
  shiptohousenumberstreet type  char35,
  shiptopostalcode  type  char10,
  shiptocity  type  char25,
  shiptocountry type  char3,
  shiptophonenumber type  char16,
  shiptoregion type char3,
  shiptodistrict type ort02_gp,
  shiptopo_box type pfach  .

  data: wbs_ele like vbrp-ps_psp_pnr.
  data : wbs_desc like prps-post1.

*Get the billing document number.
  billingdocnumber =   nast-objky.

  call function 'CONVERSION_EXIT_ALPHA_INPUT'
    exporting
      input         = billingdocnumber
   importing
     output        = billingdocnumber
            .
*Get the sales document number for this billing document.
  select single  vgbel from  vbrp into salesdocnumber where vbeln =
  billingdocnumber.

  data: order_view type order_view.
  data :key type sales_key occurs 0.
  data :it_header type bapisdhd occurs 0 with header line.
  data :it_item type bapisdit occurs 0 with header line.
 data :partners type standard table of bapisdpart,
 wa_partner type bapisdpart.



  order_view-header = 'X'.
  order_view-item = 'X'.
  order_view-partner = 'X'.

  append salesdocnumber to key.

*get  the details of this sales document.mainly for shipping point.
  call function 'BAPISDORDER_GETDETAILEDLIST'
    exporting
      i_bapi_view                   = order_view
*     I_MEMORY_READ                 =
    tables
      sales_documents               = key
      order_headers_out             = it_header
      order_items_out               = it_item
*     ORDER_SCHEDULES_OUT           =
*     ORDER_BUSINESS_OUT            =
      order_partners_out            = partners
*     ORDER_ADDRESS_OUT             =
*     ORDER_STATUSHEADERS_OUT       =
*     ORDER_STATUSITEMS_OUT         =
*     ORDER_CONDITIONS_OUT          =
*     ORDER_COND_HEAD               =
*     ORDER_COND_ITEM               =
*     ORDER_COND_QTY_SCALE          =
*     ORDER_COND_VAL_SCALE          =
*     ORDER_CONTRACTS_OUT           =
*     ORDER_TEXTHEADERS_OUT         =
*     ORDER_TEXTLINES_OUT           =
*     ORDER_FLOWS_OUT               =
*     ORDER_CFGS_CUREFS_OUT         =
*     ORDER_CFGS_CUCFGS_OUT         =
*     ORDER_CFGS_CUINS_OUT          =
*     ORDER_CFGS_CUPRTS_OUT         =
*     ORDER_CFGS_CUVALS_OUT         =
*     ORDER_CFGS_CUBLBS_OUT         =
*     ORDER_CFGS_CUVKS_OUT          =
*     ORDER_BILLINGPLANS_OUT        =
*     ORDER_BILLINGDATES_OUT        =
*     ORDER_CREDITCARDS_OUT         =
*     EXTENSIONOUT                  =
            .


*******Get the item details and populate the internal table

data tempprevmaterial type matnr.

data:  lt_laboritems type table of zlaboritems,
        wa_laboritems type zlaboritems,
        lt_itemdetail type table of zitemdetail,
        wa_itemdetails type zitemdetail,
        l_totalhours type fkimg,
        l_totaltax type mwsbp,
        l_totalvalue type netwr.


if it_item is not initial.
    sort it_item by material.
    loop at it_item where matl_group = '401'.

*    *****Setting it only once
    if tempprevmaterial is initial.
      tempprevmaterial = it_item-material.
    endif.

*      wa_laborItems-matnr = it_item-material.

      if tempprevmaterial eq it_item-material.

        move-corresponding it_item to wa_itemdetails.

        l_totalhours = l_totalhours + wa_itemdetails-target_qty.
        l_totaltax = l_totaltax + wa_itemdetails-tax_amount.
        l_totalvalue = l_totalvalue + wa_itemdetails-net_value.

        wa_itemdetails-rate = wa_itemdetails-net_value /
        wa_itemdetails-target_qty.

        append wa_itemdetails to lt_itemdetail.


*              **          To do : Get the dates
         continue.
        else.
        call function 'CONVERSION_EXIT_MATN1_INPUT'
          exporting
            input              = tempprevmaterial
         importing
           output             = tempprevmaterial.

              select single maktx into wa_laboritems-matnr from makt
              where matnr = tempprevmaterial and spras eq 'E'.
*              wa_laborItems-matnr = tempPrevMaterial.
              wa_laboritems-zitemdetail_ttype = lt_itemdetail.
              refresh lt_itemdetail.
              append wa_laboritems to lt_laboritems.
              append it_item.
              clear tempprevmaterial.
      endif.
    endloop.

    if lt_itemdetail is not initial.
        call function 'CONVERSION_EXIT_MATN1_INPUT'
          exporting
            input              = tempprevmaterial
         importing
           output             = tempprevmaterial.

        select single maktx into wa_laboritems-matnr from makt where
        matnr = tempprevmaterial and spras eq 'E'.

      wa_laboritems-zitemdetail_ttype = lt_itemdetail.
      refresh lt_itemdetail.
      append wa_laboritems to lt_laboritems.
    endif.


***    Get the travel expense items

data : lt_travelitems type ztravelitems,
       lt_travelexpenses type table of ztravelexpenses,
       wa_travelexpenses type ztravelexpenses,

        t_totaltax type mwsbp,
        t_totalvalue type netwr.


loop at it_item where matl_group eq '404'.
        call function 'CONVERSION_EXIT_MATN1_INPUT'
          exporting
            input              = it_item-material
         importing
           output             = it_item-material.

 select single maktx into lt_travelitems-material from makt where matnr
 = it_item-material and spras eq 'E'.

*     lt_travelItems-material = it_item-material.
    if it_item is not initial.
        clear tempprevmaterial.
        move-corresponding it_item to wa_travelexpenses.
        t_totaltax = t_totaltax + wa_travelexpenses-tax_amount.
        t_totalvalue = t_totalvalue + wa_travelexpenses-net_value.
        append wa_travelexpenses to lt_travelexpenses.
    endif.
endloop.

if lt_travelexpenses is not initial.
*     lt_travelItems-material = lt_travel.
  lt_travelitems-ztravelexpenses_ttype = lt_travelexpenses.
endif.
*endif.

*       Totalval = L_totalValue + T_totalValue.
*       totalTax = L_totalTax + T_totalTax.


*******End of Get the item details and populate the internal table

**************Get the contractor type Items

*******This was just copy pasted from the travel items,
data : lt_contractoritems type ztravelitems,
       lt_contractorexpenses type table of ztravelexpenses,
       wa_contractorexpenses type ztravelexpenses,

        c_totaltax type mwsbp,
        c_totalvalue type netwr,
        c_totalhours like l_totalhours.

loop at it_item where matl_group eq '409'.
        call function 'CONVERSION_EXIT_MATN1_INPUT'
          exporting
            input              = it_item-material
         importing
           output             = it_item-material.

 select single maktx into lt_contractoritems-material from makt where
 matnr = it_item-material and spras eq 'E'.

*     lt_travelItems-material = it_item-material.
    if it_item is not initial.
        clear tempprevmaterial.
        move-corresponding it_item to wa_contractorexpenses.
        wa_contractorexpenses-rate = it_item-net_value /
        it_item-target_qty.
        c_totalhours = c_totalhours + wa_contractorexpenses-target_qty.


        c_totaltax = c_totaltax +  wa_contractorexpenses-tax_amount.
        c_totalvalue = c_totalvalue +  wa_contractorexpenses-net_value.
        append  wa_contractorexpenses to lt_contractorexpenses.
    endif.
endloop.

if    lt_contractorexpenses is not initial.
*     lt_travelItems-material = lt_travel.
  lt_contractoritems-ztravelexpenses_ttype = lt_contractorexpenses.
endif.
*endif.

*       Totalval = L_totalValue + T_totalValue + C_totalValue .
*       totalTax = L_totalTax + T_totalTax + C_totalTax.


**************End of Get the contractor type Items

********All Other kind of materials

data : lt_others type table of zitemdetail,
       wa_others type zitemdetail,

        o_totaltax type mwsbp,
        o_totalvalue type netwr,
        o_totalhours like l_totalhours.


loop at it_item where matl_group <> '409' and matl_group <> '401' and
matl_group <>'404'.

        call function 'CONVERSION_EXIT_MATN1_INPUT'
          exporting
            input              = it_item-material
         importing
           output             = it_item-material.


*     lt_travelItems-material = it_item-material.
    if it_item is not initial.
       select single maktx into wa_others-material from makt where matnr
       = it_item-material and spras eq 'E'.
*        clear tempPrevMaterial.
        move-corresponding it_item to wa_others.
        wa_others-rate = it_item-net_value /
        it_item-target_qty.

        o_totalhours = o_totalhours + wa_others-target_qty.
        o_totaltax = o_totaltax +  wa_others-tax_amount.
        o_totalvalue = o_totalvalue +  wa_others-net_value.
        append  wa_others to lt_others.
    endif.
endloop.
endif.
       totalval = l_totalvalue + t_totalvalue + c_totalvalue +
o_totalvalue.
       totaltax = l_totaltax + t_totaltax + c_totaltax + o_totaltax .

********End of All Other kind of materials


data billtoparty like soldtonumber.
loop at partners into wa_partner.
if wa_partner-partn_role eq 'WE'.
shiptonumber  = wa_partner-customer.
endif.

if wa_partner-partn_role eq 'RE'.
  billtoparty = wa_partner-customer.
endif.

endloop.

select single bstnk_vf belnr fkdat kunag mwsbk from vbrk into
(custpurchaseordernum,accountnumber,invoicedate,soldtonumber,
totaltax )  where vbeln = billingdocnumber.

  call function 'CONVERSION_EXIT_ALPHA_INPUT'
      exporting
        input  = salesdocnumber
      importing
        output = salesdocnumber.

  if shiptonumber is initial.
  shiptonumber = soldtonumber.
  endif.


  call function 'ZGETCUSTOMERDETAILS'
    exporting
      partnernumber           = billtoparty              "suneetha
   importing
     name                    = soldtoname
     housenumberstreet       = soldtohousenumberstreet
     postalcode              = soldtopostalcode
     city                    = soldtocity
     country                 = soldtocountry
   region = soldtoregion
  district = soldtodistrict
  po_box = soldtopo_box.


  call function 'ZGETCUSTOMERDETAILS'
    exporting
      partnernumber           = shiptonumber
   importing
     name                    = shiptoname
     housenumberstreet       = shiptohousenumberstreet
     postalcode              = shiptopostalcode
     city                    = shiptocity
     country                 = shiptocountry
       region = shiptoregion
  district = shiptodistrict
  po_box = shiptopo_box
            .

  data:iteminfo type standard table of vbrp.
  data:wa type  vbrp.
  data:wa_temp type  vbrk.
  wa_temp-waerk = 'USD'.

  select * from vbrp into wa  where vbeln = billingdocnumber.
  append wa to iteminfo.

  endselect.



  select single ps_psp_pnr from vbrp into wbs_ele where vbeln =
  billingdocnumber.
  if sy-subrc eq 0.
*  CALL FUNCTION 'CONVERSION_EXIT_ABPSP_OUTPUT'
*    EXPORTING
*      INPUT         = WBS_ELE
*   IMPORTING
*     OUTPUT        = WBS_ELE
*            .

  select single post1 from prps into wbs_desc where pspnr =  wbs_ele.
  endif.


  data:mattab type  ziteminfostructtab,
  wa_mat like line of  mattab.
data:puritem type vbeln_nach.

  loop at iteminfo into wa.
  wa_mat-materialnum = wa-matnr.
  wa_mat-qty = wa-fkimg.
  wa_mat-desc = wa-arktx.
  wa_mat-freq  = wa-mvgr2.
*  wa_mat-PUBORDERNUM = wa-VGBEL_EX.
  wa_mat-term = wa-mvgr1.
  wa_mat-nrrenewal = wa-kdkg1.



  loop at it_item.
  if wa_mat-materialnum eq it_item-material.
  wa_mat-netext = it_item-net_value.
    wa_mat-netprice = it_item-net_price.


***************************
  select single vbeln from vbfa into  puritem
  where vbelv = salesdocnumber and
        posnv = it_item-itm_number and
        vbtyp_n = 'V'.
wa_mat-pubordernum = puritem.

*****************************

  endif.
  endloop.

  append wa_mat to mattab.
  endloop.





  data:  fp_docparams type sfpdocparams,
         form_name type fpname,
         fm_name type rs38l_fnam.
         fp_docparams-fillable = 'X'.
         fp_docparams-dynamic = 'X'.
         fp_docparams-langu   = 'E'.
         fp_docparams-country = 'US'.


  data:  fp_outputparams   type sfpoutputparams,
    e_result type sfpjoboutput.




    form_name = 'ZBILLFORMDISPLAY'.

  call function 'FP_FUNCTION_MODULE_NAME'
    exporting
      i_name                     = form_name
    importing
      e_funcname                 = fm_name
  .

  fp_outputparams-dest = 'LP01'.
      fp_outputparams-device = 'PRINTER'.
*      FP_OUTPUTPARAMS-REQNEW = 'X'.
      fp_outputparams-connection = 'ADS'.
*      FP_OUTPUTPARAMS-GETPDF = 'X'.
      fp_outputparams-preview = 'X'.
*******************

*******************
      fp_outputparams-nodialog = 'X'.


     call function 'ENQUE_SLEEP'
            exporting
              seconds              = '2'
*           EXCEPTIONS
*             SYSTEM_FAILURE       = 1
*             OTHERS               = 2
       .
************ONLY TO BE USED IF CALLED FROM EXTERNAL SOURCE-ADOBE
*FORM**************
*Sets the output parameters and opens the spool job
      call function 'FP_JOB_OPEN'
        changing
          ie_outputparams = fp_outputparams
        exceptions
          cancel          = 1
          usage_error     = 2
          system_error    = 3
          internal_error  = 4
          others          = 5.

          call function 'ENQUE_SLEEP'
            exporting
              seconds              = '2'
*           EXCEPTIONS
*             SYSTEM_FAILURE       = 1
*             OTHERS               = 2
          .

*  *******************END********************
          if sy-subrc <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*           WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
          endif.



**********************get the FI account document
*number**********************
select single belnr from bsid into accountnumber where  xblnr =
billingdocnumber .
************************************************************************
*******

  call function fm_name
   exporting
     /1bcdwb/docparams             = fp_docparams
     totaltaxes                    = totaltax
     invoicedate                   = invoicedate
     accountnumber                 = accountnumber
     custpurchaseordernum          = custpurchaseordernum
     shiptophonenumber             = shiptophonenumber
     shiptocountry                 = shiptocountry
     shiptocity                    = shiptocity
     shiptopostalcode              = shiptopostalcode
     shiptohousenumberstreet       = shiptohousenumberstreet
     shiptoname                    = shiptoname
     shiptonumber                  = shiptonumber
     soldtophonenumber             = soldtophonenumber
     soldtocountry                 = soldtocountry
     soldtocity                    = soldtocity
     soldtopostalcode              = soldtopostalcode
     soldtohousenumberstreet       = soldtohousenumberstreet
     soldtoname                    = soldtoname
     soldtonumber                  =  soldtonumber
     billingdocnumber              = billingdocnumber
     totalprice                    = totalval
     currency                      = 'USD'
     zmatinfo                      =  mattab
     vbrk                          = wa_temp
     vrkmeref =                     'EA'
     wbs_ele                       = wbs_ele
     wbs_desc                      =  wbs_desc
     laboritems                    = lt_laboritems
     travelitems                   = lt_travelitems
     contractoritems              = lt_contractoritems
     otheritems                   = lt_others
     l_totalhours = l_totalhours
     l_totalvalue = l_totalvalue
     l_totaltax = l_totaltax
     t_totaltax = t_totaltax
     t_totalvalue = t_totalvalue
          c_totalhours = c_totalhours
          c_totalvalue = c_totalvalue
     c_totaltax = c_totaltax
          o_totalhours = o_totalhours
          o_totalvalue = o_totalvalue
     o_totaltax = o_totaltax
       soldtoregion = soldtoregion
       soldtodistrict = soldtodistrict
       soldtopo_box = soldtopo_box
       shiptoregion = shiptoregion
      shiptodistrict = shiptodistrict
  shiptopo_box = shiptopo_box
   importing
     /1bcdwb/formoutput            =  formoutput
   exceptions
     usage_error                   = 1
     system_error                  = 2
     internal_error                = 3
     others                        = 4
            .
  if sy-subrc <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*           WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
 else.
*return_code = 0.
  endif.


  call function 'FP_JOB_CLOSE'
      importing
        e_result       = e_result
      exceptions
        usage_error    = 1
        system_error   = 2
        internal_error = 3
        others         = 4.

*endform.
