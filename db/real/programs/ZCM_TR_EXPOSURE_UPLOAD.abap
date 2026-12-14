*&---------------------------------------------------------------------*
*& Report  ZTR_EXPOSURE_UPLOAD
*& Autor: D047969 - no official standard enhancement
*&---------------------------------------------------------------------*

  REPORT  zcm_tr_exposure_upload.

* Data Declaration
  LOAD-OF-PROGRAM.
    INCLUDE sbal_constants.
    TABLES: vtbfha, t001, vtbfhazu.
    DATA: ld_creation TYPE flag VALUE '', ld_change TYPE flag VALUE ''.
    "ld_fc TYPE text.
    FIELD-SYMBOLS: <fs>.
    TYPE-POOLS: trff, kcde.
    DATA: out_file          TYPE string,
          g_s_log           TYPE bal_s_log,
          g_r_object        TYPE bal_s_obj,
          g_s_log_filter    TYPE bal_s_lfil,
          g_t_log_header    TYPE balhdr_t,
          g_r_log_date      TYPE bal_s_date,
          l_log_handle      TYPE balloghndl,
          g_dummy           TYPE c,
          l_error           TYPE flag,
          l_dbcnt           TYPE sy-dbcnt,
          l_file(100)       TYPE c,
          l_length          TYPE i,
          lt_intern           TYPE kcde_intern WITH HEADER LINE,
          lt_t001             TYPE TABLE OF t001,
          ls_return           TYPE          bapiret2,
          lt_message_out      TYPE          balmi OCCURS 0,
          lt_message_all_out  TYPE          balmi OCCURS 0,
          lt_bapiret2         TYPE          bapiret2_t,
          ls_bapiret2         LIKE LINE OF  lt_bapiret2,
          ls_intern           LIKE LINE OF  lt_intern,
          ls_t001             LIKE LINE OF  lt_t001,
          vf_index            TYPE          i,
          ld_gattungsart      TYPE string,
          lt_tab_return       TYPE bapiret2 OCCURS 0,
          lt_tab_return2      TYPE bapiret2 OCCURS 0,
          ld_prog_mess TYPE text, ld_count TYPE i,
          ls_message_out                LIKE balmi,
          ld_tabix(6),
          ld_error_flag TYPE flag VALUE '',
          ld_flow_error TYPE flag VALUE '',
          ld_any_error TYPE flag VALUE '',
          ld_transaction          LIKE bapi2042-transaction,
          ld_bukrs                LIKE bapi2042-company_code,
          ls_vtbfhazu TYPE vtbfhazu,
          ls_vtbfha TYPE vtbfha,
          lt_vtbfha TYPE TABLE OF vtbfha,
          lt_vtbfhazu TYPE TABLE OF vtbfhazu
          .

    DATA BEGIN OF lst_deals.
            INCLUDE STRUCTURE vw_vtbfha.
    DATA:
    xtext LIKE at02t-xtext, " Status Text
    xkurzbez LIKE tzst1-xkurzbez " Reversal Reason
    .
    DATA END OF lst_deals.
    DATA: lt_deals LIKE TABLE OF lst_deals,
          ls_deals LIKE LINE OF lt_deals
          .

    DATA:
      BEGIN OF ls_secids,
        id TYPE i,
        ranl TYPE ranl,
        exists TYPE flag,
      END OF ls_secids,
      lt_secids LIKE TABLE OF ls_secids.

    DATA:
* ------------------------------------------------
* EXPOSURES UPLOAD-STRUCTURE FROM XLS
* ------------------------------------------------
            BEGIN OF lst_exposures,
              external_doc_number TYPE  ftr_external_doc_number ,
              exposure_origin TYPE  ftr_exposure_origin ,
              log_system  TYPE  logsys  ,
              exp_flow_type TYPE  ftr_exposure_flow_type  ,
              transaction_cat TYPE  ftr_rawexpos_transcat ,
              country TYPE  land1 ,
              country_iso TYPE  intca ,
              company_code  TYPE  bukrs ,
              attribute_sh01  TYPE  ftr_attribute_short ,
              attribute_sh02  TYPE  ftr_attribute_short ,
              attribute_lh01  TYPE  ftr_attribute_long  ,
              attribute_dh01  TYPE  ftr_attribute_date  ,
              relevance_date  TYPE  ftr_valid_from  ,
              balance_indicator TYPE  ftr_bal_indicator,           " OR QV6
              release_state   TYPE  ftr_release_state,             " OR QV6

              ext_item_no TYPE  ftr_external_item_number  ,
              profit_center TYPE  prctr ,
              matnr TYPE  matnr ,
              commodity_id  TYPE  trco_comm_id  ,
              quantity  TYPE  ftr_quan  ,
              unit_of_measure TYPE  tpm_cty_uom ,
              unit_of_measure_iso TYPE  isocd_unit  ,
              foreign_amt TYPE  ftr_exposure_amount ,
              foreign_curr  TYPE  ftr_exposure_curr ,
              foreign_curr_iso  TYPE  isocd ,
              target_curr TYPE  ftr_exposure_currency_target  ,
              target_curr_iso TYPE  isocd ,
              planning_period TYPE  tem_planning_period ,
              planning_year TYPE  ftr_planning_year ,
              due_date  TYPE  ftr_exposure_date ,
              attribute_li01  TYPE  ftr_attribute_long  ,
              attribute_li02  TYPE  ftr_attribute_long  ,
              attribute_li03  TYPE  ftr_attribute_long  ,
              attribute_li04  TYPE  ftr_attribute_long  ,
              attribute_mi01  TYPE  ftr_attribute_medium  ,
              attribute_mi02  TYPE  ftr_attribute_medium  ,
              attribute_si01  TYPE  ftr_attribute_short ,
              attribute_di01  TYPE  ftr_attribute_date  ,
              payment_date    TYPE  ftr_payment_date  ,                     " HS QV6
              fix_variable_indicator  TYPE  ftr_fix_variable_indicator  ,   " HS QV6
              delivery_date   TYPE  ftr_delivery_date ,                     " OR QV6

              ext_item_no2 TYPE	ftr_external_item_number,             " OR QV6
              tableindex   TYPE tb_tableindex,                        " OR QV6
              price_date   TYPE ftr_pricing_date,                     " OR QV6
              commodity_id2	 TYPE	trco_comm_id,                       " OR QV6
              quotation_source   TYPE tcr_cty_quotsrc,                " OR QV6
              quotation_type   TYPE tcr_cty_quottype,                 " OR QV6
              quotation_time   TYPE ftr_quotation_time,               " OR QV6
              weightage	 TYPE	ftr_price_weight,                       " OR QV6
              fixed_price	 TYPE	ftr_exp_fixed_price,                  " OR QV6
              price_currency   TYPE ftr_exposure_curr,                " OR QV6
              price_currency_iso   TYPE isocd,                        " OR QV6
              price_unit_of_quotation	 TYPE	ftr_price_unit_of_quot,   " OR QV6
              price_unit_of_measure	 TYPE tpm_cty_uom,                " OR QV6
              price_unit_of_measure_iso	 TYPE	isocd_unit,             " OR QV6

            END OF lst_exposures,
            lt_exposures          LIKE TABLE OF lst_exposures,
            ls_exposures          LIKE LINE OF lt_exposures,
            BEGIN OF lst_release,
              exposure_id TYPE ftr_raw_expos_id,
            END OF lst_release,
            lt_release LIKE TABLE OF lst_release,
            ls_release LIKE LINE OF lt_release,


* ------------------------------------------------
* EXPOSURES UPLOAD-STRUCTURE FROM XLS
* ------------------------------------------------
              BEGIN OF lst_exposures_pdb,
                external_doc_number TYPE  ftr_external_doc_number ,
                exposure_origin TYPE  ftr_exposure_origin ,
                log_system  TYPE  logsys  ,
                exp_flow_type TYPE  ftr_exposure_flow_type  ,
                transaction_cat TYPE  ftr_rawexpos_transcat ,
                country TYPE  land1 ,
                country_iso TYPE  intca ,
                company_code  TYPE  bukrs ,
                attribute_sh01  TYPE  ftr_attribute_short ,
                attribute_sh02  TYPE  ftr_attribute_short ,
                attribute_lh01  TYPE  ftr_attribute_long  ,
                attribute_dh01  TYPE  ftr_attribute_date  ,
                relevance_date  TYPE  ftr_valid_from  ,
                balance_indicator TYPE  ftr_bal_indicator,           " OR QV6
                release_state   TYPE  ftr_release_state,             " OR QV6
                ext_item_no TYPE  ftr_external_item_number  ,
                profit_center TYPE  prctr ,
                matnr TYPE  matnr ,
                commodity_id  TYPE  trco_comm_id  ,
                quantity  TYPE  ftr_quan  ,
                unit_of_measure TYPE  tpm_cty_uom ,
                unit_of_measure_iso TYPE  isocd_unit  ,
                foreign_amt TYPE  ftr_exposure_amount ,
                foreign_curr  TYPE  ftr_exposure_curr ,
                foreign_curr_iso  TYPE  isocd ,
                target_curr TYPE  ftr_exposure_currency_target  ,
                target_curr_iso TYPE  isocd ,
                planning_period TYPE  tem_planning_period ,
                planning_year TYPE  ftr_planning_year ,
                due_date  TYPE  ftr_exposure_date ,
                attribute_li01  TYPE  ftr_attribute_long  ,
                attribute_li02  TYPE  ftr_attribute_long  ,
                attribute_li03  TYPE  ftr_attribute_long  ,
                attribute_li04  TYPE  ftr_attribute_long  ,
                attribute_mi01  TYPE  ftr_attribute_medium  ,
                attribute_mi02  TYPE  ftr_attribute_medium  ,
                attribute_si01  TYPE  ftr_attribute_short ,
                attribute_di01  TYPE  ftr_attribute_date  ,
                payment_date    TYPE  ftr_payment_date  ,                     " HS QV6
                fix_variable_indicator  TYPE  ftr_fix_variable_indicator  ,   " HS QV6
                delivery_date   TYPE  ftr_delivery_date ,                     " OR QV6

                subtableindex   TYPE  tb_tableindex ,
                price_date    TYPE  ftr_pricing_date  ,
                commodity_id2    TYPE  trco_comm_id  ,    " OR QV6
                quotation_source    TYPE  tcr_cty_quotsrc ,
                quotation_type    TYPE  tcr_cty_quottype  ,
                quotation_time    TYPE  ftr_quotation_time  ,
                weightage   TYPE  ftr_price_weight  ,
                fixed_price   TYPE  ftr_exp_fixed_price ,
                price_currency    TYPE  ftr_exposure_curr ,
                price_currency_iso    TYPE  isocd ,
                price_unit_of_quotation   TYPE  ftr_price_unit_of_quot  ,
                price_unit_of_measure   TYPE  tpm_cty_uom ,
                price_unit_of_measure_iso   TYPE  isocd_unit  ,
                " EXT_ITEM_NO   TYPE  FTR_EXTERNAL_ITEM_NUMBER  ,
                subtableindex2   TYPE  tb_tableindex ,
                delivery_date_2   TYPE  ftr_delivery_date ,
                delivery_quantity   TYPE  ftr_delivery_qty  ,
                delivery_percent    TYPE  ftr_delivery_percent  ,
                delivery_status   TYPE  ftr_delivery_flag ,
              END OF lst_exposures_pdb,
              lt_exposures_pdb          LIKE TABLE OF lst_exposures_pdb ,
              ls_exposures_pdb           LIKE LINE OF lt_exposures_pdb ,

* ------------------------------------------------
* FORWARDS UPLOAD-STRUCTURE FROM XLS
* ------------------------------------------------
            BEGIN OF lst_forward_deals,
              buy_currency  TYPE  tb_wgschft  ,
              buy_currency_iso  TYPE  isocd ,
              sell_currency TYPE  tb_wgschft  ,
              sell_currency_iso TYPE  isocd ,
              lead_currency TYPE  tb_wlwaers  ,
              lead_currency_iso TYPE  isocd ,
              follow_currency TYPE  tb_wfwaers  ,
              follow_currency_iso TYPE  isocd ,
              buy_amount  TYPE  bapitb_bzbetr ,
              sell_amount TYPE  bapitb_bzbetr ,
              value_date  TYPE  tb_dvaluta  ,
              forward_rate  TYPE  tb_kkurs  ,
              spot_rate TYPE  tb_kkassa ,
              swap_rate TYPE  tb_kswap  ,
              rollover_liquidity_effect TYPE  tx_kwliq  ,
              company_code  TYPE  bukrs ,
              product_type  TYPE  vvsart  ,
              transaction_type  TYPE  tb_sfhaart  ,
              external_transaction_number TYPE  tb_rfha ,
              partner TYPE  tb_kunnr_new  ,
              contract_date TYPE  tb_dvtrab ,
              contract_time TYPE  tb_tvtrab ,
              contact_person  TYPE  tb_gsppart  ,
              trader  TYPE  rdealer ,
              acct_assignment_ref TYPE  rrefkont_obsolete ,
              portfolio TYPE  rportb  ,
              finance_project TYPE  tb_tfproj ,
              guarantor TYPE  tb_rgarant_new  ,
              master_agreement  TYPE  tb_rmaid  ,
              assignment  TYPE  tb_zuond  ,
              external_reference  TYPE  tb_nordext  ,
              internal_reference  TYPE  tb_refer  ,
              characteristics TYPE  tb_merkm  ,
              auth_group  TYPE  tbegru  ,
              create_user TYPE  tb_cruser ,
              entry_date  TYPE  tb_dcrdat ,
              facility  TYPE  tb_facilitynr ,
              facility_company_code TYPE  tb_facilitybukrs  ,
              valuation_class TYPE  tpm_com_val_class ,
              fund  TYPE  fm_fund ,
              grant_nbr TYPE  gm_grant_nbr  ,
              expense_key TYPE  tb_spesen ,
              activitycat TYPE  tb_sfgzuty  ,
            END OF lst_forward_deals,
            lt_forward_deals          LIKE TABLE OF lst_forward_deals,
            ls_forward_deals          LIKE LINE OF lt_forward_deals,


* ------------------------------------------------
* FUTURES UPLOAD-STRUCTURE FROM XLS
* ------------------------------------------------
            BEGIN OF lst_future_deals,
                security_id TYPE  vvranlw ,
                position_account  TYPE  tpm_pos_account_fut ,
                position_value_date TYPE  tb_dbestand ,
                number_units  TYPE  tb_astueck  ,
                price TYPE  bapitm_buprc  ,
                price_unit  TYPE  tb_runit  ,
                payment_currency_iso  TYPE  isocd ,
                payment_currency  TYPE  tb_wgschft  ,
                payment_date  TYPE  dvalut  ,
                payment_amount  TYPE  bapitm_bzbetr ,
                exchange  TYPE  vvrhandpl ,
                order_date  TYPE  tb_dorder ,
                beweg_art TYPE  tb_sfhazba  ,
                local_amount  TYPE  bapitm_hwbetr ,
                company_code  TYPE  bukrs ,
                product_type  TYPE  vvsart  ,
                transaction_type  TYPE  tb_sfhaart  ,
                external_transaction_number TYPE  tb_rfha ,
                partner TYPE  tb_kunnr_new  ,
                contract_date TYPE  tb_dvtrab ,
                contract_time TYPE  tb_tvtrab ,
                contact_person  TYPE  tb_gsppart  ,
                trader  TYPE  rdealer ,
                acct_assignment_ref TYPE  rrefkont_obsolete ,
                portfolio TYPE  rportb  ,
                finance_project TYPE  tb_tfproj ,
                guarantor TYPE  tb_rgarant_new  ,
                master_agreement  TYPE  tb_rmaid  ,
                assignment  TYPE  tb_zuond  ,
                external_reference  TYPE  tb_nordext  ,
                internal_reference  TYPE  tb_refer  ,
                characteristics TYPE  tb_merkm  ,
                auth_group  TYPE  tbegru  ,
                create_user TYPE  tb_cruser ,
                entry_date  TYPE  tb_dcrdat ,
                facility  TYPE  tb_facilitynr ,
                facility_company_code TYPE  tb_facilitybukrs  ,
                valuation_class TYPE  tpm_com_val_class ,
                fund  TYPE  fm_fund ,
                grant_nbr TYPE  gm_grant_nbr  ,
                expense_key TYPE  tb_spesen ,
            END OF lst_future_deals,
            lt_future_deals          LIKE TABLE OF lst_future_deals,
            ls_future_deals          LIKE LINE OF lt_future_deals,


* ------------------------------------------------
* FUTURES MASTER DATA UPLOAD-STRUCTURE FROM XLS
* ------------------------------------------------
            BEGIN OF lst_futures,
              short_text  TYPE  xalkz ,
                long_text TYPE  xallb ,
                product_type  TYPE  vvsart  ,
                listed  TYPE  sec_listed  ,
                quotation TYPE  snoti ,
                issuer  TYPE  repke_new ,
                issue_currency  TYPE  rewhr ,
                issue_currency_iso  TYPE  isocd ,
                issue_price TYPE  vvkbempr  ,
                issue_rate  TYPE  pemkurs ,
                sstbe TYPE  sstbe ,
                factory_calendar  TYPE  skalid  ,
                opt_fut_category  TYPE  ti_softyp ,
                opt_fut_quotation TYPE  ti_nottype  ,
                margin_type TYPE  tb_margart  ,
                tick_in_percent TYPE  ti_pptick ,
                tick_amount TYPE  bapi_ti_betick  ,
                tick_in_points  TYPE  ti_pitick ,
                tick_value  TYPE  bapi_ti_bwtick  ,
                tick_currency TYPE  ti_wwtick ,
                tick_currency_iso TYPE  isocd ,
                last_trading_day  TYPE  ti_dlhand ,
                settlement_day  TYPE  ti_derfue ,
                expiry_date TYPE  ti_dverf  ,
                security_index  TYPE  idx ,
                index_point_value TYPE  bapi_ti_bpindex ,
                index_p_currency  TYPE  ti_wpindex  ,
                index_p_currency_iso  TYPE  isocd ,
                nominal_value_f TYPE  bapi_bnoms  ,
                nominal_currency  TYPE  rnwhr ,
                nominal_currency_iso  TYPE  isocd ,
                percentage_rate TYPE  pkond ,
                interest_calc_f TYPE  szbmeth ,
                ref_interest_rate TYPE  szsref  ,
                final_due_date_f  TYPE  dendf ,
                security_category TYPE  alwpkl  ,
                eligible_to_serve TYPE  sec_to_serve  ,
                issue_start TYPE  debeg ,
                settlement_method TYPE  ti_sabrmet  ,
                put_call_indicator  TYPE  ti_sputcal  ,
                settlement_opt  TYPE  ti_settlfl  ,
                exercise_type_opt TYPE  soptaus ,
                security_reference  TYPE  wp_ranl ,
                number_of_units TYPE  astueck ,
                strike_amount TYPE  bapi_ti_bstrike ,
                strike_in_points  TYPE  ti_pkstrik  ,
                org_opttype TYPE  tv_opttyp ,
                betick_cty  TYPE  ti_betick_commodity ,
                bwtick_cty  TYPE  ti_bwtick_commodity ,
                commodity_id  TYPE  trco_comm_id  ,
                quantity  TYPE  ftr_quan  ,
                quantity_unit TYPE  trco_comm_uom ,
                contract_size TYPE  tpm_cty_contract_size ,
                contract_sz_unit  TYPE  tpm_cty_contract_size_unit  ,
                stock_exchange  TYPE  vvrhandpl ,
                currency  TYPE  waers ,
                currency_iso  TYPE  isocd ,
                flat_price  TYPE  vvjflat ,
                home_exchange TYPE  vvjheiboe ,
                listing_key TYPE  vvsboen ,
                tick_currency_unit TYPE vvsrunit,
            END OF lst_futures,
            lt_futures          LIKE TABLE OF lst_futures,
            ls_futures          LIKE LINE OF lt_futures,

            ls_isin                     TYPE ranl,
            lt_exchange                 TYPE TABLE OF bapi1076_listing,
            lt_exchange2                TYPE TABLE OF bapi1076_listing,
            lt_rating                   TYPE TABLE OF bapi1076_rating,
            lt_rating2                  TYPE TABLE OF bapi1076_rating,
            ls_exchange                 LIKE bapi1076_listing,
            ls_exchange2                LIKE bapi1076_listing,
            ls_rating                   LIKE LINE OF lt_rating,
            ls_rating2                  LIKE LINE OF lt_rating,
            lt_indices                  TYPE TABLE OF bapi1076_index,
            lt_indices2                 TYPE TABLE OF bapi1076_index,
            ls_indices                  LIKE LINE OF lt_indices,
            ls_indices2                 LIKE bapi1076_index,
            ls_additionaldata           LIKE bapi1076_additionaldata,
            ls_additionaldatax          LIKE bapi1076_additionaldata

            .

    SELECTION-SCREEN: FUNCTION KEY 1.

    SELECTION-SCREEN: BEGIN OF BLOCK upload WITH FRAME TITLE text-100.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_mast RADIOBUTTON GROUP 1 USER-COMMAND md1 MODIF ID upl.
    SELECTION-SCREEN  COMMENT 5(30) text-107 FOR FIELD p_mast MODIF ID upl.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_expo RADIOBUTTON GROUP 1 MODIF ID upl DEFAULT 'X'.
    SELECTION-SCREEN  COMMENT 5(30) text-101 FOR FIELD p_expo MODIF ID upl.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_deal RADIOBUTTON GROUP 1 MODIF ID upl.
    SELECTION-SCREEN  COMMENT 5(30) text-102 FOR FIELD p_deal MODIF ID upl.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_post RADIOBUTTON GROUP 1 MODIF ID upl.
    SELECTION-SCREEN  COMMENT 5(30) text-103 FOR FIELD p_post MODIF ID upl.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN END    OF BLOCK upload.



    SELECTION-SCREEN: BEGIN OF BLOCK master WITH FRAME TITLE text-106.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_fum RADIOBUTTON GROUP 5 MODIF ID mas DEFAULT 'X'. " MODIF ID ERR.
    SELECTION-SCREEN  COMMENT 5(30) text-007 FOR FIELD p_fum MODIF ID mas.
    PARAMETERS:       p_fnam4   LIKE rlgrap-filename DEFAULT 'C:\fum.xls' MODIF ID mas. " MODIF ID ERR.
    SELECTION-SCREEN PUSHBUTTON (17) button4 USER-COMMAND exec4 MODIF ID mas VISIBLE LENGTH 10.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 37.
    PARAMETERS:       p_ext TYPE flag DEFAULT 'X' MODIF ID mas.
    SELECTION-SCREEN  COMMENT 39(79) text-009 FOR FIELD p_ext MODIF ID mas.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_com RADIOBUTTON GROUP 5 MODIF ID mas. " MODIF ID ERR.
    SELECTION-SCREEN  COMMENT 5(30) text-012 FOR FIELD p_com MODIF ID mas.
    PARAMETERS:       p_fnam7   LIKE rlgrap-filename DEFAULT 'C:\com.xls' MODIF ID mas. " MODIF ID ERR.
    SELECTION-SCREEN PUSHBUTTON (17) button7 USER-COMMAND exec7 MODIF ID mas VISIBLE LENGTH 10.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_quo RADIOBUTTON GROUP 5 MODIF ID mas. " MODIF ID ERR.
    SELECTION-SCREEN  COMMENT 5(68) text-013 FOR FIELD p_quo MODIF ID mas.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_bup RADIOBUTTON GROUP 5 MODIF ID mas. " MODIF ID ERR.
    SELECTION-SCREEN  COMMENT 5(59) text-014 FOR FIELD p_bup MODIF ID mas.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN END    OF BLOCK master.

    SELECTION-SCREEN: BEGIN OF BLOCK expo WITH FRAME TITLE text-104.
    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_exp RADIOBUTTON GROUP 2 USER-COMMAND md2 MODIF ID exp.
    SELECTION-SCREEN  COMMENT 5(30) text-110 FOR FIELD p_exp MODIF ID exp.
    PARAMETERS:       p_fnam1   LIKE rlgrap-filename DEFAULT 'C:\exp_classic.xls' MODIF ID exp.
    SELECTION-SCREEN PUSHBUTTON (17) button1 USER-COMMAND exec1 MODIF ID exp VISIBLE LENGTH 10.
    SELECTION-SCREEN  END OF LINE.


    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_pdb RADIOBUTTON GROUP 2 MODIF ID exp DEFAULT 'X'.
    SELECTION-SCREEN  COMMENT 5(30) text-111 FOR FIELD p_pdb MODIF ID exp.
    PARAMETERS:       p_fnam6   LIKE rlgrap-filename DEFAULT 'C:\exp_pdb.xls' MODIF ID exp.
    SELECTION-SCREEN PUSHBUTTON (17) button6 USER-COMMAND exec6 MODIF ID exp VISIBLE LENGTH 10.
    SELECTION-SCREEN  END OF LINE.


    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 37.
    PARAMETERS:       p_rel TYPE flag DEFAULT '' MODIF ID exp.
    SELECTION-SCREEN  COMMENT 39(79) text-008 FOR FIELD p_exp MODIF ID exp.
    SELECTION-SCREEN  END OF LINE.


    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_rup RADIOBUTTON GROUP 2 MODIF ID exp.
    SELECTION-SCREEN  COMMENT 5(30) text-010 FOR FIELD p_rup MODIF ID exp.
    PARAMETERS:       p_attr   LIKE text_rawexpos-creation_tcode DEFAULT 'ZTR_EXPODEAL_UPLOAD' MODIF ID exp.
    SELECTION-SCREEN  COMMENT 57(24) text-011 FOR FIELD p_attr MODIF ID exp.
    SELECTION-SCREEN PUSHBUTTON (10) button5 USER-COMMAND exec5 MODIF ID exp VISIBLE LENGTH 10.
    " SELECTION-SCREEN  COMMENT 60(5) text-011. " FOR FIELD p_next.
    " PARAMETERS:       p_next TYPE i.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN END    OF BLOCK expo.


    SELECTION-SCREEN: BEGIN OF BLOCK deals WITH FRAME TITLE text-105.
    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_fxf RADIOBUTTON GROUP 3 USER-COMMAND md3 DEFAULT 'X' MODIF ID trm.
    SELECTION-SCREEN  COMMENT 5(30) text-005 FOR FIELD p_fxf MODIF ID trm.
    PARAMETERS:       p_fnam2   LIKE rlgrap-filename DEFAULT 'C:\fxf.xls' MODIF ID trm.
    SELECTION-SCREEN PUSHBUTTON (17) button2 USER-COMMAND exec2 MODIF ID trm VISIBLE LENGTH 10.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_fut RADIOBUTTON GROUP 3 MODIF ID trm. " MODIF ID ERR.
    SELECTION-SCREEN  COMMENT 5(30) text-006 FOR FIELD p_fut MODIF ID trm.
    PARAMETERS:       p_fnam3   LIKE rlgrap-filename DEFAULT 'C:\fut.xls' MODIF ID trm. " MODIF ID ERR.
    SELECTION-SCREEN PUSHBUTTON (17) button3 USER-COMMAND exec3 MODIF ID trm VISIBLE LENGTH 10.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN END    OF BLOCK deals.



    SELECTION-SCREEN: BEGIN OF BLOCK postpro WITH FRAME TITLE text-103.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_dum1 TYPE flag NO-DISPLAY MODIF ID pro.
    SELECTION-SCREEN  COMMENT 3(40) text-118 FOR FIELD p_dum1 MODIF ID pro.
    SELECT-OPTIONS:     so_date0   FOR sy-datum MODIF ID pro DEFAULT sy-datum.
    " parameters:       p_exref   type nordext MODIF ID PRO DEFAULT 'UPLOAD'.
    " SELECTION-SCREEN  COMMENT 79(25) text-015 FOR FIELD p_exref MODIF ID PRO.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_dum2 TYPE flag NO-DISPLAY MODIF ID pro.
    SELECTION-SCREEN  COMMENT 3(40) text-119 FOR FIELD p_dum2 MODIF ID pro.
    SELECT-OPTIONS:   so_rfha   FOR vtbfha-rfha MODIF ID pro.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_dum3 TYPE flag NO-DISPLAY MODIF ID pro.
    SELECTION-SCREEN  COMMENT 3(40) text-120 FOR FIELD p_dum3 MODIF ID pro.
    SELECT-OPTIONS:   so_chbu   FOR t001-bukrs MODIF ID pro.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_dum4 TYPE flag NO-DISPLAY MODIF ID pro.
    SELECTION-SCREEN  COMMENT 3(40) text-121 FOR FIELD p_dum4 MODIF ID pro.
    SELECT-OPTIONS:   so_nord   FOR vtbfhazu-nordext NO INTERVALS DEFAULT 'UPLOAD' MODIF ID pro.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN ULINE  1(20) .
    SELECTION-SCREEN SKIP 1.
    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_chec RADIOBUTTON GROUP 4 MODIF ID pro USER-COMMAND md4 DEFAULT 'X'.
    SELECTION-SCREEN  COMMENT 5(41) text-112 FOR FIELD p_chec MODIF ID pro.
**      parameters:       p_date0   type datum MODIF ID PRO. " default sy-datum.
**      parameters:       p_exref   type nordext MODIF ID PRO DEFAULT 'UPLOAD'.
**      SELECTION-SCREEN  COMMENT 79(25) text-015 FOR FIELD p_exref MODIF ID PRO.
    " selection-screen  comment 56(25) text-011 for field p_attr.
    " selection-screen pushbutton (10) button5 user-command exec5 visible length 10.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_addf RADIOBUTTON GROUP 4 MODIF ID pro. "  MODIF ID dis.
    SELECTION-SCREEN  COMMENT 5(41) text-117 FOR FIELD p_addf MODIF ID pro.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_dum5 TYPE flag NO-DISPLAY MODIF ID add.
    SELECTION-SCREEN  COMMENT 3(40) text-122 FOR FIELD p_dum5 MODIF ID add.
    PARAMETERS:       p_ftyp TYPE tb_sfhazba MODIF ID add DEFAULT '1950'
                      MATCHCODE OBJECT h_tzb0a.
    SELECTION-SCREEN  COMMENT 56(40) ld_fc FOR FIELD p_ftyp MODIF ID add.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_dum6 TYPE flag NO-DISPLAY MODIF ID add.
    SELECTION-SCREEN  COMMENT 3(40) text-123 FOR FIELD p_dum6 MODIF ID add.
    PARAMETERS:       p_sign TYPE tb_ssign MODIF ID add DEFAULT '-'.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_dum7 TYPE flag NO-DISPLAY MODIF ID add.
    SELECTION-SCREEN  COMMENT 3(40) text-124 FOR FIELD p_dum7 MODIF ID add.
    PARAMETERS:       p_perc(2) TYPE p DECIMALS 0 MODIF ID add DEFAULT 10.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_dum8 TYPE flag NO-DISPLAY MODIF ID add.
    SELECTION-SCREEN  COMMENT 3(40) text-125 FOR FIELD p_dum8 MODIF ID add.
    PARAMETERS:       p_cont TYPE rantyp MODIF ID add DEFAULT '6'.
    SELECTION-SCREEN  COMMENT 56(40) ld_cc FOR FIELD p_cont MODIF ID add.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_sett RADIOBUTTON GROUP 4 MODIF ID pro. "  MODIF ID dis.
    SELECTION-SCREEN  COMMENT 5(41) text-113 FOR FIELD p_sett MODIF ID pro.
    " parameters:       p_dat1   type datum default sy-datum MODIF ID PRO. "  MODIF ID dis.
    " selection-screen  comment 56(25) text-011 for field p_attr.
    " selection-screen pushbutton (10) button5 user-command exec5 visible length 10.
    SELECTION-SCREEN  END OF LINE.


    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_revf RADIOBUTTON GROUP 4 MODIF ID pro. "  MODIF ID dis.
    SELECTION-SCREEN  COMMENT 5(41) text-114 FOR FIELD p_revf MODIF ID pro.
    " parameters:       p_dat2   type datum default sy-datum MODIF ID PRO. "  MODIF ID dis.
    PARAMETERS:       p_reas2 LIKE tzst-sstogrd DEFAULT '01' MODIF ID dis.
    SELECTION-SCREEN  COMMENT 55(30) text-115 FOR FIELD p_reas2 MODIF ID dis.
    "ld_reas for field p_reas MODIF ID KOM.
    " selection-screen  comment 56(25) text-011 for field p_attr.
    " selection-screen pushbutton (10) button5 user-command exec5 visible length 10.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN  BEGIN OF LINE.
    SELECTION-SCREEN  POSITION 1.
    PARAMETERS:       p_revs RADIOBUTTON GROUP 4 MODIF ID pro. "  MODIF ID dis.
    SELECTION-SCREEN  COMMENT 5(41) text-116 FOR FIELD p_revs MODIF ID pro.
    " parameters:       p_dat3   type datum default sy-datum MODIF ID PRO. "  MODIF ID dis.
    PARAMETERS:       p_reas3 LIKE tzst-sstogrd DEFAULT '01' MODIF ID dis.
    SELECTION-SCREEN  COMMENT 55(30) text-115 FOR FIELD p_reas3 MODIF ID dis.
    "ld_reas for field p_reas MODIF ID KOM.
    " selection-screen  comment 56(25) text-011 for field p_attr.
    " selection-screen pushbutton (10) button5 user-command exec5 visible length 10.
    SELECTION-SCREEN  END OF LINE.

    SELECTION-SCREEN END    OF BLOCK postpro.




    SELECTION-SCREEN BEGIN OF BLOCK c1 WITH FRAME TITLE text-003.
    PARAMETERS:       p_von     TYPE i DEFAULT   2 MODIF ID lin, " NO-DISPLAY,
                      p_bis     TYPE i DEFAULT  13 MODIF ID lin, " NO-DISPLAY,
                      p_test  TYPE c AS CHECKBOX USER-COMMAND tst  DEFAULT 'X' MODIF ID ctl,
                      p_debug TYPE c AS CHECKBOX   DEFAULT ''  MODIF ID ctl.
    SELECTION-SCREEN END OF BLOCK c1.


  INITIALIZATION.
    TABLES sscrfields.
    TYPE-POOLS icon.
    sscrfields-functxt_01 = '@0E@ Application Logs'.

    "so_date0-low = sy-datum.
*  p_dat1  = sy-datum.
*  p_dat2  = sy-datum.
*  p_dat2  = sy-datum.


    IF p_debug EQ 'X'.
      BREAK-POINT.
    ENDIF.


  AT SELECTION-SCREEN OUTPUT.
    LOOP AT SCREEN.

      IF screen-group3 EQ 'BLK'.
        " break-point.
      ENDIF.

      " Exposures selected
      IF p_expo EQ 'X' AND
        ( screen-group1 NE 'EXP' AND
          screen-group3 NE 'BLK' AND
          screen-group1 NE 'UPL' AND
          screen-group1 NE 'LIN' AND
          screen-group1 NE 'CTL'  ) .
        screen-invisible    = 1.
        screen-output       = 0.
        screen-input        = 0.
        screen-required     = 0.
        screen-intensified  = 0.
        MODIFY SCREEN.
      ELSEIF p_mast EQ 'X' AND
        ( screen-group1 NE 'MAS' AND
          screen-group3 NE 'BLK' AND
          screen-group1 NE 'UPL' AND
          screen-group1 NE 'LIN' AND
          screen-group1 NE 'CTL'  ) .
        screen-invisible    = 1.
        screen-output       = 0.
        screen-input        = 0.
        screen-required     = 0.
        screen-intensified  = 0.
        MODIFY SCREEN.
      ELSEIF p_deal EQ 'X' AND
        ( screen-group1 NE 'TRM' AND
          screen-group3 NE 'BLK' AND
          screen-group1 NE 'UPL' AND
          screen-group1 NE 'LIN' AND
          screen-group1 NE 'CTL'  ) .
        screen-invisible    = 1.
        screen-output       = 0.
        screen-input        = 0.
        screen-required     = 0.
        screen-intensified  = 0.
        MODIFY SCREEN.
      ELSEIF p_post EQ 'X' AND
        ( screen-group1 NE 'PRO' AND
          screen-group3 NE 'BLK' AND
          screen-group1 NE 'UPL' AND
          " screen-group1 NE 'LIN' AND
          screen-group1 NE 'CTL'
         ) .
        screen-invisible    = 1.
        screen-output       = 0.
        screen-input        = 0.
        screen-required     = 0.
        screen-intensified  = 0.
        MODIFY SCREEN.
      ENDIF.

      IF p_post EQ 'X' AND screen-group1 = 'DIS'.
        screen-invisible    = 0.
        screen-output       = 1.
        screen-input        = 0.
        screen-required     = 0.
        screen-intensified  = 0.
        MODIFY SCREEN.
      ENDIF.

      IF p_post EQ 'X' AND p_addf EQ 'X' AND screen-group1 = 'ADD'.
        screen-invisible    = 0.
        screen-output       = 1.
        screen-input        = 1.
        screen-required     = 0.
        screen-intensified  = 0.
        MODIFY SCREEN.
      ENDIF.

      IF screen-group1 = 'ERR'.
        screen-invisible    = 0.
        screen-output       = 1.
        screen-input        = 0.
        screen-required     = 0.
        screen-intensified  = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.


* Excel-Buttons
* --------------------------
    CONCATENATE icon_xls 'Excel' INTO button1.
    CONCATENATE icon_xls 'Excel' INTO button2.
    CONCATENATE icon_xls 'Excel' INTO button3.
    CONCATENATE icon_xls 'Excel' INTO button4.
    MOVE 'Count' TO button5.
    CONCATENATE icon_xls 'Excel' INTO button6.
    CONCATENATE icon_xls 'Excel' INTO button7.

    SELECT SINGLE xbewart FROM tzb0t INTO ld_fc
      WHERE sspras  EQ 'EN'
        AND sbewart EQ p_ftyp
        AND rantyp  EQ p_cont
        .
    IF sy-subrc NE 0.
      ld_fc = 'Chosen flow does NOT exist for contract type'.
    ENDIF.

    CASE p_cont.
      WHEN 1.
        ld_cc = 'Loans'.
      WHEN 2.
        ld_cc = 'Securities'.
      WHEN 3.
        ld_cc = 'Lease-Out - Real Estate'.
      WHEN 4.
        ld_cc = 'Foreign Exchange'.
      WHEN 5.
        ld_cc = 'Money Market'.
      WHEN 6.
        ld_cc = 'Derivatives'.
      WHEN OTHERS.
        ld_cc = 'Contract type is NOT valid'.
    ENDCASE.




* Matchcode f r Dateinamen
* ------------------------
  AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_fnam1.
*   Nur bei PC-UPLOAD darf F4-Hilfe f r Dateinamen aufgerufen werden
    CALL FUNCTION 'WS_FILENAME_GET'
      EXPORTING
        mask             = ',*.*,*.*.'
        mode             = 'O'
        title            = text-004
        def_filename     = p_fnam1
      IMPORTING
        filename         = out_file
      EXCEPTIONS
        inv_winsys       = 1
        no_batch         = 2
        selection_cancel = 3
        selection_error  = 4
        OTHERS           = 5.
    p_fnam1 = out_file.

  AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_fnam2.
*   Nur bei PC-UPLOAD darf F4-Hilfe f r Dateinamen aufgerufen werden
    CALL FUNCTION 'WS_FILENAME_GET'
      EXPORTING
        mask             = ',*.*,*.*.'
        mode             = 'O'
        title            = text-004
        def_filename     = p_fnam2
      IMPORTING
        filename         = out_file
      EXCEPTIONS
        inv_winsys       = 1
        no_batch         = 2
        selection_cancel = 3
        selection_error  = 4
        OTHERS           = 5.
    p_fnam2 = out_file.

  AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_fnam3.
*   Nur bei PC-UPLOAD darf F4-Hilfe f r Dateinamen aufgerufen werden
    CALL FUNCTION 'WS_FILENAME_GET'
      EXPORTING
        mask             = ',*.*,*.*.'
        mode             = 'O'
        title            = text-004
        def_filename     = p_fnam3
      IMPORTING
        filename         = out_file
      EXCEPTIONS
        inv_winsys       = 1
        no_batch         = 2
        selection_cancel = 3
        selection_error  = 4
        OTHERS           = 5.
    p_fnam3 = out_file.


  AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_fnam4.
*   Nur bei PC-UPLOAD darf F4-Hilfe f r Dateinamen aufgerufen werden
    CALL FUNCTION 'WS_FILENAME_GET'
      EXPORTING
        mask             = ',*.*,*.*.'
        mode             = 'O'
        title            = text-004
        def_filename     = p_fnam4
      IMPORTING
        filename         = out_file
      EXCEPTIONS
        inv_winsys       = 1
        no_batch         = 2
        selection_cancel = 3
        selection_error  = 4
        OTHERS           = 5.
    p_fnam4 = out_file.


  AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_fnam6.
*   Nur bei PC-UPLOAD darf F4-Hilfe f r Dateinamen aufgerufen werden
    CALL FUNCTION 'WS_FILENAME_GET'
      EXPORTING
        mask             = ',*.*,*.*.'
        mode             = 'O'
        title            = text-004
        def_filename     = p_fnam6
      IMPORTING
        filename         = out_file
      EXCEPTIONS
        inv_winsys       = 1
        no_batch         = 2
        selection_cancel = 3
        selection_error  = 4
        OTHERS           = 5.
    p_fnam6 = out_file.


  AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_fnam7.
*   Nur bei PC-UPLOAD darf F4-Hilfe f r Dateinamen aufgerufen werden
    CALL FUNCTION 'WS_FILENAME_GET'
      EXPORTING
        mask             = ',*.*,*.*.'
        mode             = 'O'
        title            = text-004
        def_filename     = p_fnam7
      IMPORTING
        filename         = out_file
      EXCEPTIONS
        inv_winsys       = 1
        no_batch         = 2
        selection_cancel = 3
        selection_error  = 4
        OTHERS           = 5.
    p_fnam7 = out_file.



  AT SELECTION-SCREEN.
    "break-point.
    IF sy-ucomm NE 'TST' AND sy-ucomm NE 'ONLI'.
      p_test = 'X'.
    ENDIF.

    DATA: ld_path TYPE string.
    CLEAR ld_path.
*  Button functions
    IF sscrfields-ucomm = 'FC01'.
      DATA: ld_object TYPE balobj_d  VALUE 'FS_PROT',
            ld_subobj TYPE balsubobj VALUE 'INFO'.
      SET PARAMETER ID: 'BALOBJ'    FIELD ld_object,
                        'BALSUBOBJ' FIELD ld_subobj.
      CALL TRANSACTION 'SLG1'. " AND SKIP FIRST SCREEN.
    ELSEIF sscrfields-ucomm = 'EXEC1'.
      MOVE p_fnam1 TO ld_path.
    ELSEIF sscrfields-ucomm = 'EXEC2'.
      MOVE p_fnam2 TO ld_path.
    ELSEIF sscrfields-ucomm = 'EXEC3'.
      MOVE p_fnam3 TO ld_path.
    ELSEIF sscrfields-ucomm = 'EXEC4'.
      MOVE p_fnam4 TO ld_path.
    ELSEIF sscrfields-ucomm = 'EXEC5'.
      PERFORM count_raw.
    ELSEIF sscrfields-ucomm = 'EXEC6'.
      MOVE p_fnam6 TO ld_path.
    ELSEIF sscrfields-ucomm = 'EXEC7'.
      MOVE p_fnam7 TO ld_path.
    ENDIF.

    IF ld_path IS NOT INITIAL.
      CALL METHOD cl_gui_frontend_services=>execute
        EXPORTING
          document               = ld_path
        EXCEPTIONS
          cntl_error             = 1
          error_no_gui           = 2
          bad_parameter          = 3
          file_not_found         = 4
          path_not_found         = 5
          file_extension_unknown = 6
          error_execute_failed   = 7
          synchronous_failed     = 8
          not_supported_by_gui   = 9.

    ENDIF.



* Start of Program
  START-OF-SELECTION.

    SELECT SINGLE xbewart FROM tzb0t INTO ld_fc
      WHERE sspras  EQ 'EN'
        AND sbewart EQ p_ftyp
        AND rantyp  EQ p_cont
        .
    IF sy-subrc NE 0.
      ld_fc = 'Chosen flow does NOT exist for contract type'.
    ENDIF.

    CASE p_cont.
      WHEN 1.
        ld_cc = 'Loans'.
      WHEN 2.
        ld_cc = 'Securities'.
      WHEN 3.
        ld_cc = 'Lease-Out - Real Estate'.
      WHEN 4.
        ld_cc = 'Foreign Exchange'.
      WHEN 5.
        ld_cc = 'Money Market'.
      WHEN 6.
        ld_cc = 'Derivatives'.
      WHEN OTHERS.
        ld_cc = 'Contract type is NOT valid'.
    ENDCASE.





* Start of Program
  END-OF-SELECTION.

***  IF sy-sysid NE 'IDT' AND sy-sysid NE 'DE3' AND sy-uname NE 'D047969'.
***    MESSAGE 'Please use this program ONLY in systems IDT and DE3. Exit.'
***    TYPE 'E'.
***    LEAVE PROGRAM.
***  ENDIF.

    IF p_debug EQ 'X'.
      BREAK-POINT.
    ENDIF.


* Upload data from XLS
    IF p_debug EQ 'X'.
      BREAK-POINT.
    ENDIF.

    IF p_mast EQ 'X' AND  p_fum EQ 'X'.
      PERFORM upload_futures_masterdata.
    ENDIF.

    IF p_mast EQ 'X' AND  p_com EQ 'X'.
      MESSAGE 'Function with BAPI_TRCO_COMMODITY_CREATE has not been developed yet. TBD.'
        TYPE 'I'.
      EXIT.
      PERFORM upload_commodities_masterdata.
    ENDIF.

    IF p_mast EQ 'X' AND  p_quo EQ 'X'.
      DATA: ld_tcode LIKE tstct-tcode.
      SELECT SINGLE tcode FROM tstct INTO ld_tcode
        WHERE tcode EQ 'ZTR_CTY_PRICES_SPRO'.
      IF sy-subrc EQ 0.
        CALL TRANSACTION ld_tcode.
      ELSE.
        MESSAGE 'Transaction does NOT exist in this system.' TYPE 'I'.
      ENDIF.
      EXIT.
    ENDIF.

    IF p_mast EQ 'X' AND  p_bup EQ 'X'.
      SELECT SINGLE tcode FROM tstct INTO ld_tcode
        WHERE tcode EQ 'ZTR_BPUPLOADSI'.
      IF sy-subrc EQ 0.
        CALL TRANSACTION ld_tcode.
      ELSE.
        MESSAGE 'Transaction does NOT exist in this system.' TYPE 'I'.
      ENDIF.
      EXIT.
    ENDIF.

    IF p_expo EQ 'X' AND p_exp EQ 'X'.
      PERFORM upload_exposure.
    ENDIF.

    IF p_expo EQ 'X' AND p_pdb EQ 'X'.
*      Ehp6
*      PERFORM upload_exposure_pdb.

*      Ehp7
      PERFORM upload_exposure_ehp7.
    ENDIF.

    IF p_expo EQ 'X' AND  p_rup EQ 'X'.
      PERFORM release_unreleased.
    ENDIF.

    IF p_deal EQ 'X' AND p_fxf EQ 'X'.
      PERFORM upload_fx_forward.
    ENDIF.

    IF p_deal EQ 'X' AND  p_fut EQ 'X'.
      PERFORM upload_future.
    ENDIF.

    IF p_post EQ 'X' AND  p_chec EQ 'X'.
      PERFORM check_upload_data.
      RETURN. CALL SELECTION-SCREEN 1000.
    ENDIF.

    IF p_post EQ 'X' AND  p_addf EQ 'X'.
      PERFORM add_flow.
    ENDIF.

    IF p_post EQ 'X' AND  p_sett EQ 'X'.
      PERFORM settle_deals.
    ENDIF.

    IF p_post EQ 'X' AND  p_revf EQ 'X'.
      PERFORM reverse_fx_deals.
    ENDIF.

    IF p_post EQ 'X' AND  p_revs EQ 'X'.
      PERFORM reverse_security_deals.
    ENDIF.


* Save application log and show it
    PERFORM create_log USING 'FS_PROT' 'INFO'.
    CALL FUNCTION 'APPL_LOG_WRITE_MESSAGES'
      EXPORTING
        object           = 'FS_PROT'
        subobject        = 'INFO'
        update_or_insert = 'I'
        log_handle       = l_log_handle
      TABLES
        messages         = lt_message_out.
    PERFORM save_log     USING l_log_handle.
    PERFORM display_logs USING 'X' 'Log' l_log_handle.






* FORMS ------------------------------------------------------------------------------


  FORM upload_exposure.
    DATA: ls_bapi_exposure_header_old   TYPE bapi_tex_raw_exposure_header,
          ls_bapi_exposure_header_flg   TYPE bapi_tex_raw_exposure_headerx,
          lt_bapi_exposure_items_old    TYPE TABLE OF bapi_tex_raw_exp_lineitem,
          lt_bapi_exposure_items_flg    TYPE TABLE OF bapi_tex_raw_exp_lineitemx,
          ls_bapi_exposure_items_flg    LIKE LINE OF lt_bapi_exposure_items_flg.

*       Mark all fields to be changed by BAPI in case of change
    MOVE 'X' TO ls_bapi_exposure_header_flg-exp_flow_type.
    MOVE 'X' TO ls_bapi_exposure_header_flg-transaction_cat.
    MOVE 'X' TO ls_bapi_exposure_header_flg-country.
    MOVE 'X' TO ls_bapi_exposure_header_flg-country_iso.
    MOVE 'X' TO ls_bapi_exposure_header_flg-company_code.
    MOVE 'X' TO ls_bapi_exposure_header_flg-attribute_sh01.
    MOVE 'X' TO ls_bapi_exposure_header_flg-attribute_sh02.
    MOVE 'X' TO ls_bapi_exposure_header_flg-attribute_lh01.
    MOVE 'X' TO ls_bapi_exposure_header_flg-attribute_dh01.
    MOVE 'X' TO ls_bapi_exposure_header_flg-relevance_date.


    MOVE 'X' TO ls_bapi_exposure_items_flg-ext_item_no.
    MOVE 'X' TO ls_bapi_exposure_items_flg-profit_center.
    MOVE 'X' TO ls_bapi_exposure_items_flg-matnr.
    MOVE 'X' TO ls_bapi_exposure_items_flg-commodity_id.
    MOVE 'X' TO ls_bapi_exposure_items_flg-quantity.
    MOVE 'X' TO ls_bapi_exposure_items_flg-unit_of_measure.
    MOVE 'X' TO ls_bapi_exposure_items_flg-unit_of_measure_iso.
    MOVE 'X' TO ls_bapi_exposure_items_flg-foreign_amt.
    MOVE 'X' TO ls_bapi_exposure_items_flg-foreign_curr.
    MOVE 'X' TO ls_bapi_exposure_items_flg-foreign_curr_iso.
    MOVE 'X' TO ls_bapi_exposure_items_flg-target_curr.
    MOVE 'X' TO ls_bapi_exposure_items_flg-target_curr_iso.
    MOVE 'X' TO ls_bapi_exposure_items_flg-planning_period.
    MOVE 'X' TO ls_bapi_exposure_items_flg-planning_year.
    MOVE 'X' TO ls_bapi_exposure_items_flg-due_date.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_li01.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_li02.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_li03.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_li04.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_mi01.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_mi02.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_si01.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_di01.
    MOVE 'X' TO ls_bapi_exposure_items_flg-payment_date.                  " HS QV6
    MOVE 'X' TO ls_bapi_exposure_items_flg-fix_variable_indicator.                  " HS QV6

    APPEND ls_bapi_exposure_items_flg TO lt_bapi_exposure_items_flg.

    DATA: ld_verarbeite TYPE string.
    CONCATENATE 'Processing ' 'EXPOSURES-DATA' INTO ld_verarbeite SEPARATED BY space.
    CONCATENATE ld_verarbeite '...' INTO ld_verarbeite.
    CALL FUNCTION 'SAPGUI_PROGRESS_INDICATOR'
      EXPORTING
        percentage = 20
        text       = ld_verarbeite.

    " Read in XLS file
    PERFORM read_file USING 'EXPOSURES-DATA'  p_fnam1.
    DATA: ld_tabix2 LIKE ld_tabix VALUE 0.
    ld_tabix2 = 0.
    " Assign values to raw table
    IF sy-subrc NE 2.
      LOOP AT lt_intern INTO ls_intern.
*       View Processing Status
        ADD 1 TO ld_tabix2.
**        CONCATENATE 'Importing XLS line' ld_tabix '...' INTO ld_prog_mess SEPARATED BY space.
**        CALL FUNCTION 'TB_PROGRESS_INDICATOR'
**          EXPORTING
**            text = ld_prog_mess.
        MOVE ls_intern-col TO vf_index.
        ASSIGN COMPONENT vf_index OF STRUCTURE ls_exposures TO <fs>.
        REPLACE ',' IN ls_intern-value WITH '.'.
        MOVE ls_intern-value TO <fs>.
        AT END OF row.
          APPEND ls_exposures TO lt_exposures.
          CLEAR: ls_exposures.
        ENDAT.
      ENDLOOP.
    ELSE.
      MESSAGE 'Problem while reading XLS file. Exit. Goodbye.' TYPE 'E'. LEAVE PROGRAM.
    ENDIF.


    " Prepare BAPI tables
    DATA: ls_bapi_exposure_header       LIKE bapi_tex_raw_exposure_header,
          ls_bapi_exposure_item         LIKE bapi_tex_raw_exp_lineitem,
          lt_bapi_exposure_items        LIKE TABLE OF ls_bapi_exposure_item,
          ld_external_raw_exp_nr        LIKE bapi5990-external_doc_number,
          ld_raw_exp_origin             LIKE bapi5990-exposure_origin,
          ld_raw_exp_log_system         LIKE bapi5990-log_system,
          ld_exposure_id                LIKE bapi5990-exposure_id.

    ld_tabix = p_von.
    ld_tabix = ld_tabix - 1.

    " TODO!! -->> Collect all line items for ONE raw exposure

    " Process each line from XLS file
    LOOP AT lt_exposures INTO ls_exposures.
      CLEAR: ld_error_flag.
      ADD 1 TO ld_tabix.
      CLEAR:   ls_bapi_exposure_header, ls_bapi_exposure_item, ls_message_out.
      REFRESH: lt_tab_return, lt_bapi_exposure_items.
      MOVE-CORRESPONDING ls_exposures TO ls_bapi_exposure_header.
      MOVE ls_exposures-external_doc_number TO ld_external_raw_exp_nr.
      MOVE ls_exposures-exposure_origin TO ld_raw_exp_origin.
      MOVE ls_exposures-log_system TO ld_raw_exp_log_system.
      MOVE-CORRESPONDING ls_exposures TO ls_bapi_exposure_item.
*     External Number plus Item number >> no multi items possible
      CONCATENATE ld_external_raw_exp_nr '-' ls_bapi_exposure_item-ext_item_no
             INTO ld_external_raw_exp_nr.
      ls_bapi_exposure_item-ext_item_no = 1.
*     Planning Year
      MOVE ls_bapi_exposure_item-due_date+0(4) TO ls_bapi_exposure_item-planning_year.
*     Planning Period
****      DATA: lt_expo_settings TYPE TABLE OF ztr_expointegrat,
****            ls_expo_settings LIKE LINE OF lt_expo_settings.
****      SELECT SINGLE * FROM ztr_expointegrat INTO ls_expo_settings
****        WHERE event EQ 'XL'
****          AND username EQ sy-uname.


      "MOVE 'K4' TO ls_expo_settings-planyearvariant.
      CONCATENATE 'M' ls_bapi_exposure_item-due_date+4(2) INTO ls_bapi_exposure_item-planning_period.


***      IF ls_expo_settings-planyearvariant EQ 'K4'.
***        CONCATENATE 'M' ls_bapi_exposure_item-DUE_DATE+4(2) INTO ls_bapi_exposure_item-PLANNING_PERIOD.
***      ELSEIF ls_expo_settings-planyearvariant EQ '24'.
***        DATA: ld_monat TYPE p LENGTH 2 DECIMALS 0, ld_monat_c(2) TYPE c.
***        MOVE ls_bapi_exposure_item-DUE_DATE+4(2) TO ld_monat.
***        MULTIPLY ld_monat BY 2.
***        IF ls_bapi_exposure_item-DUE_DATE+6(2) < 16.
***          ADD -1 TO ld_monat.
***        ENDIF.
***        MOVE ld_monat to ld_monat_c.
***
***        SHIFT ld_monat_c LEFT DELETING LEADING ' '.
***        SHIFT ld_monat_c LEFT DELETING LEADING '0'.
***        IF ld_monat < 10.
***          CONCATENATE '0' ld_monat_c INTO ld_monat_c.
***        ENDIF.
***        MOVE ld_monat_c TO ls_bapi_exposure_item-PLANNING_PERIOD.
***      ELSE.
***        IF ls_expo_settings-messages_on EQ 'X'.
***          CALL FUNCTION 'POPUP_TO_INFORM'
***              EXPORTING
***                titel         = 'EXPOSURE MANAGEMENT INTEGRATION'
***                txt1          = 'The following plan year variant needs to be encoded:'
***                txt2          = ls_expo_settings-planyearvariant
***                txt3          = 'Please choose K4 or 24 in ZTR_EXPOSURE_EVENTS'.
***        ENDIF.
***      ENDIF.


      CASE ls_bapi_exposure_header-transaction_cat.
        WHEN '01'.
          CONCATENATE ld_external_raw_exp_nr '-FT' INTO ld_external_raw_exp_nr.
        WHEN '02'.
          CONCATENATE ld_external_raw_exp_nr '-FC' INTO ld_external_raw_exp_nr.
        WHEN '03'.
          CONCATENATE ld_external_raw_exp_nr '-LI' INTO ld_external_raw_exp_nr.
      ENDCASE.

      " MOVE 'UPLOAD FROM XLS' TO ls_bapi_exposure_item-attribute_li02.
      " CONCATENATE p_fnam1+3(20) 'L' ld_tabix INTO ls_bapi_exposure_item-attribute_li04 SEPARATED BY space.

      " MOVE p_fnam1+0(20) TO ls_bapi_exposure_item-attribute_li04.
      APPEND ls_bapi_exposure_item TO lt_bapi_exposure_items.

*   View Processing Status
      DATA: ld_percentage TYPE p DECIMALS 2, ld_total TYPE i.
      MOVE ld_tabix TO ld_percentage.
      MOVE ld_tabix2 TO ld_total.
      DIVIDE ld_percentage BY ld_total.
      MULTIPLY ld_percentage BY 100.
      CONCATENATE 'Processing XLS line' ld_tabix '...' INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          percentage = ld_percentage
          text       = ld_prog_mess.


      IF p_debug EQ 'X'. BREAK-POINT. ENDIF.

*     Does an exposure position for the logistics position already exist?
      CALL FUNCTION 'BAPI_TEX_EXPOSURE_GETDETAIL'
        EXPORTING
          externaldocnumber = ld_external_raw_exp_nr
          exposureorigin    = ld_raw_exp_origin
          logsys            = ld_raw_exp_log_system
        IMPORTING
          exposureheader    = ls_bapi_exposure_header_old
          exposureid        = ld_exposure_id
        TABLES
          exposurelineitems = lt_bapi_exposure_items_old
          return            = lt_tab_return.

*   Message: Creation or Change by BAPI
      " TRANSLATE ls_bapi_futures-short_text TO UPPER CASE.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      IF ld_exposure_id IS INITIAL
        OR ls_bapi_exposure_header_old-transaction_cat NE ls_bapi_exposure_header-transaction_cat.
        ls_message_out-msgno  = '003'.
      ELSE.
        ls_message_out-msgno  = '015'.
      ENDIF.
      CONCATENATE ld_external_raw_exp_nr
                  '- Commodity:' ls_exposures-commodity_id
                  '- FX:' ls_exposures-foreign_curr
             INTO ls_message_out-msgv1 SEPARATED BY space.
      APPEND ls_message_out TO lt_message_out.


*     Move BAPI-Messages to LOG
      DESCRIBE TABLE lt_tab_return LINES ld_count.
      IF ld_count > 0.
        LOOP AT lt_tab_return INTO ls_return.
          CLEAR ls_message_out.
          ls_message_out-msgty           = ls_return-type.
          ls_message_out-msgid           = ls_return-id.
          ls_message_out-msgno           = ls_return-number.
          ls_message_out-msgv1           = ls_return-message_v1.
          ls_message_out-msgv2           = ls_return-message_v2.
          ls_message_out-msgv3           = ls_return-message_v3.
          ls_message_out-msgv4           = ls_return-message_v4.
          IF ls_message_out-msgno EQ '101'.
            ls_message_out-msgty = 'I'.
            ls_return-type = 'I'.
          ELSE.
            APPEND ls_message_out TO lt_message_out.
          ENDIF.
          IF ls_return-type EQ 'E'.
            ld_error_flag = 'X'.
          ENDIF.
        ENDLOOP.
      ENDIF.


      IF p_debug EQ 'X'. BREAK-POINT. ENDIF.

      REFRESH: lt_tab_return.
*     No raw exposure with the same key exists >> CREATE NEW EXPOSURE
      IF ld_exposure_id  IS INITIAL
        OR ls_bapi_exposure_header_old-transaction_cat NE ls_bapi_exposure_header-transaction_cat..
        ld_creation = 'X'.
        CALL FUNCTION 'BAPI_TEX_EXPOSURE_CREATE'
          EXPORTING
            externaldocnumberin = ld_external_raw_exp_nr
            exposureoriginin    = ld_raw_exp_origin
            logsysin            = ld_raw_exp_log_system
            exposureheader      = ls_bapi_exposure_header
            testrun             = p_test
          IMPORTING
            exposureid          = ld_exposure_id
          TABLES
            exposurelineitems   = lt_bapi_exposure_items
            return              = lt_tab_return.
*     Exposure position already exists >> CHANGE EXISTING EXPOSURE
      ELSE.
        " --> ToDo: Table to delete item lines from exposure or insert new item lines
        ld_change = 'X'.
        CALL FUNCTION 'BAPI_TEX_EXPOSURE_CHANGE'
          EXPORTING
            rawexposureid         = ld_exposure_id
*           EXTERNALDOCNUMBER     = ' '
*           EXPOSUREORIGIN        = ' '
*           LOGSYS                = ' '
            exposureheader        = ls_bapi_exposure_header
            exposureheaderx       = ls_bapi_exposure_header_flg
            testrun               = p_test
          TABLES
            chg_exposurelineitem  = lt_bapi_exposure_items
            chg_exposurelineitemx = lt_bapi_exposure_items_flg
*           INS_EXPOSURELINEITEM  =
*           DEL_EXPOSURELINEITEM  =
            return                = lt_tab_return.
      ENDIF.


      IF p_debug EQ 'X'. BREAK-POINT. ENDIF.


*    Check messages from BAPI and commit if no test and successfull.
      PERFORM check_and_commit.
      REFRESH lt_tab_return.
      MOVE ld_exposure_id TO ls_release-exposure_id.
      APPEND ls_release TO lt_release.
      CLEAR: ls_release, ld_exposure_id.

    ENDLOOP. " all XLS lines load up or processed by BAPIs...



*   If no errors at all Save all, if errors save none
    IF ld_any_error NE 'X' AND p_test NE 'X'.
      ld_prog_mess = 'Writing raw exposures to database...'.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait = 'X'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '009'.
    ELSEIF ld_any_error NE 'X' AND p_test EQ 'X'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '012'.
    ELSEIF ld_any_error EQ 'X'.
      ROLLBACK WORK.
      ls_message_out-msgty  = msgty_e.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '008'.
    ENDIF.
    APPEND ls_message_out TO lt_message_out.

*    Release exposures if requested, successfull and no test run
    IF p_test NE 'X' AND ld_any_error NE 'X' AND p_rel EQ 'X'.
      LOOP AT lt_release INTO ls_release.
        CONCATENATE 'Releasing raw exposures' ls_release-exposure_id
               INTO ld_prog_mess SEPARATED BY space.
        CALL FUNCTION 'TB_PROGRESS_INDICATOR'
          EXPORTING
            text = ld_prog_mess.
        CALL FUNCTION 'BAPI_TEX_EXPOSURE_STARTRELEASE'
          EXPORTING
            rawexposureid     = ls_release-exposure_id
*           EXTERNALDOCNUMBER = ' '
*           EXPOSUREORIGIN    = ' '
*           LOGSYS            = ' '
          TABLES
            return            = lt_tab_return.
        " BREAK-POINT.
        LOOP AT lt_tab_return INTO ls_return.
          ls_message_out-msgty           = ls_return-type.
          ls_message_out-msgid           = ls_return-id.
          ls_message_out-msgno           = ls_return-number.
          ls_message_out-msgv1           = ls_return-message_v1.
          ls_message_out-msgv2           = ls_return-message_v2.
          ls_message_out-msgv3           = ls_return-message_v3.
          ls_message_out-msgv4           = ls_return-message_v4.
          APPEND ls_message_out TO lt_message_out.
          IF ls_return-type EQ 'E'.
            ld_any_error = 'X'.
          ENDIF.
          CLEAR ls_message_out.
        ENDLOOP.
        REFRESH lt_tab_return.
      ENDLOOP.

*     If no errors at all Save all, if errors save none
      IF ld_any_error NE 'X'.
        CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
          EXPORTING
            wait = 'X'.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgno  = '013'.
      ELSE.
        ROLLBACK WORK.
        ls_message_out-msgty  = msgty_e.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgno  = '014'.
      ENDIF.
      APPEND ls_message_out TO lt_message_out.
    ENDIF.



*   Create FX Forward
*   ******************
*****    DATA: lt_trans_settings TYPE TABLE OF ZTR_EXPOTRANCONF,
*****          ls_trans_settings LIKE LINE OF lt_trans_settings.
*****    SELECT SINGLE * FROM ZTR_EXPOTRANCONF INTO ls_trans_settings
*****      WHERE event EQ 'STANDARD'
*****        AND username EQ sy-uname .
*****        " AND bukrs EQ .
*****    IF sy-subrc NE 0.
*****      EXIT.
*****    ENDIF.
*****    IF ld_any_error NE 'X' AND p_rel EQ 'X'
*****      " AND p_test NE 'X'
*****      AND ls_trans_settings-fxforward_on EQ 'X'.
*****
*****
*****    " Prepare BAPI tables
*****    DATA: ls_bapi_forward         LIKE bapi_ftr_create_fxt,
*****          ls_bapi_forward_general LIKE bapi_ftr_create,
*****          ld_activity             LIKE bapi2042-activitycat.
*****
*****      CLEAR:   ls_bapi_forward, ls_bapi_forward_general, ls_message_out, ld_activity,
*****               ld_transaction, ld_error_flag.
*****      REFRESH: lt_tab_return.
*****
*****      " Deal Data
*****      IF ls_bapi_exposure_header-EXP_FLOW_TYPE EQ 'FXPUR'.
*****        MOVE ls_bapi_exposure_item-FOREIGN_CURR TO ls_bapi_forward-BUY_CURRENCY.
*****        MOVE ls_bapi_exposure_item-FOREIGN_CURR TO ls_bapi_forward-LEAD_CURRENCY.
*****        MOVE ls_bapi_exposure_item-FOREIGN_CURR TO ls_bapi_forward-FOLLOW_CURRENCY.
*****        MOVE ls_bapi_exposure_item-TARGET_CURR  TO ls_bapi_forward-SELL_CURRENCY.
*****      ELSEIF ls_bapi_exposure_header-EXP_FLOW_TYPE EQ 'FXSAL'.
*****        MOVE ls_bapi_exposure_item-TARGET_CURR   TO ls_bapi_forward-BUY_CURRENCY.
*****        MOVE ls_bapi_exposure_item-TARGET_CURR   TO ls_bapi_forward-LEAD_CURRENCY.
*****        MOVE ls_bapi_exposure_item-TARGET_CURR   TO ls_bapi_forward-FOLLOW_CURRENCY.
*****        MOVE ls_bapi_exposure_item-FOREIGN_CURR  TO ls_bapi_forward-SELL_CURRENCY.
*****      ELSE.
*****        " MESSAGE 'Error while creating FX-Forward for Exposure. Exit.' TYPE 'W' DISPLAY LIKE 'I'.
*****        EXIT.
*****      ENDIF.
*****      MOVE ls_bapi_exposure_item-FOREIGN_AMT TO ls_bapi_forward-BUY_AMOUNT.
*****                                              " ls_bapi_forward-SELL_AMOUNT
*****      MOVE ls_bapi_exposure_item-DUE_DATE TO ls_bapi_forward-VALUE_DATE.
*****      " --> To Do check conversion from system table!
*****      MOVE '1.3' TO ls_bapi_forward-FORWARD_RATE.
*****      MOVE '1.2' TO ls_bapi_forward-SPOT_RATE.
*****      MOVE '0.1' TO ls_bapi_forward-SWAP_RATE.
*****
*****      " General data
*****      MOVE ls_bapi_exposure_header-COMPANY_CODE TO ls_bapi_forward_general-COMPANY_CODE.
*****      MOVE '8000' TO ls_bapi_forward_general-COMPANY_CODE.
*****      ls_bapi_forward_general-PRODUCT_TYPE = '60B'.
*****      ls_bapi_forward_general-TRANSACTION_TYPE = '102'.
*****      ls_bapi_forward_general-PARTNER = 'DEUBA'.
*****      ls_bapi_forward_general-CONTRACT_DATE = sy-datum.
*****      ls_bapi_forward_general-CONTRACT_TIME = sy-uzeit.
*****      ls_bapi_forward_general-CONTACT_PERSON = sy-uname.
*****      " EXTERNAL_REFERENCE
*****      " ls_bapi_forward_general-INTERNAL_REFERENCE = POS_ID
*****      " ls_bapi_forward_general-CHARACTERISTICS
*****      ls_bapi_forward_general-VALUATION_CLASS = 5.
*****      MOVE '01' TO ld_activity.
*****
*****      IF 1 EQ 2.
*****        CALL FUNCTION 'ZTR_CREATE_FXFORWARD_HEDGEDEAL'
*****          EXPORTING
*****            ls_bapi_forward               = ls_bapi_forward
*****            ls_bapi_forward_general       = ls_bapi_forward_general
*****            LD_ACTIVITY                   = ld_activity
*****            .
*****      ENDIF.
***** ENDIF.

  ENDFORM. " upload_exposure





*&---------------------------------------------------------------------*
*&      Form  upload_exposure_pdb
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM upload_exposure_pdb.

    "break-point.

    DATA: ls_bapi_exposure_header_old   TYPE bapi_tex_raw_exposure_header,
          ls_bapi_exposure_header_flg   TYPE bapi_tex_raw_exposure_headerx,
          lt_bapi_exposure_items_old    TYPE TABLE OF bapi_tex_raw_exp_lineitem,
          lt_bapi_exposure_items_flg    TYPE TABLE OF bapi_tex_raw_exp_lineitemx,
          ls_bapi_exposure_items_flg    LIKE LINE OF lt_bapi_exposure_items_flg,
          lt_exposure_prices_old        TYPE TABLE OF	bapi_tex_raw_exp_prices,
          lt_exposure_dly_data_old      TYPE TABLE OF bapi_tex_raw_exp_dly_data,
          ls_exposure_prices_old        LIKE LINE OF lt_exposure_prices_old,
          ls_exposure_dly_data_old      LIKE LINE OF lt_exposure_dly_data_old.

*       Mark all fields to be changed by BAPI in case of change
    MOVE 'X' TO ls_bapi_exposure_header_flg-exp_flow_type.
    MOVE 'X' TO ls_bapi_exposure_header_flg-transaction_cat.
    MOVE 'X' TO ls_bapi_exposure_header_flg-country.
    MOVE 'X' TO ls_bapi_exposure_header_flg-country_iso.
    MOVE 'X' TO ls_bapi_exposure_header_flg-company_code.
    MOVE 'X' TO ls_bapi_exposure_header_flg-attribute_sh01.
    MOVE 'X' TO ls_bapi_exposure_header_flg-attribute_sh02.
    MOVE 'X' TO ls_bapi_exposure_header_flg-attribute_lh01.
    MOVE 'X' TO ls_bapi_exposure_header_flg-attribute_dh01.
    MOVE 'X' TO ls_bapi_exposure_header_flg-relevance_date.


    MOVE 'X' TO ls_bapi_exposure_items_flg-ext_item_no.
    MOVE 'X' TO ls_bapi_exposure_items_flg-profit_center.
    MOVE 'X' TO ls_bapi_exposure_items_flg-matnr.
    MOVE 'X' TO ls_bapi_exposure_items_flg-commodity_id.
    MOVE 'X' TO ls_bapi_exposure_items_flg-quantity.
    MOVE 'X' TO ls_bapi_exposure_items_flg-unit_of_measure.
    MOVE 'X' TO ls_bapi_exposure_items_flg-unit_of_measure_iso.
    MOVE 'X' TO ls_bapi_exposure_items_flg-foreign_amt.
    MOVE 'X' TO ls_bapi_exposure_items_flg-foreign_curr.
    MOVE 'X' TO ls_bapi_exposure_items_flg-foreign_curr_iso.
    MOVE 'X' TO ls_bapi_exposure_items_flg-target_curr.
    MOVE 'X' TO ls_bapi_exposure_items_flg-target_curr_iso.
    MOVE 'X' TO ls_bapi_exposure_items_flg-planning_period.
    MOVE 'X' TO ls_bapi_exposure_items_flg-planning_year.
    MOVE 'X' TO ls_bapi_exposure_items_flg-due_date.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_li01.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_li02.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_li03.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_li04.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_mi01.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_mi02.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_si01.
    MOVE 'X' TO ls_bapi_exposure_items_flg-attribute_di01.

    APPEND ls_bapi_exposure_items_flg TO lt_bapi_exposure_items_flg.

    DATA: ld_verarbeite TYPE string.
    CONCATENATE 'Processing ' 'EXPOSURES-PDB-DATA' INTO ld_verarbeite SEPARATED BY space.
    CONCATENATE ld_verarbeite '...' INTO ld_verarbeite.
    CALL FUNCTION 'SAPGUI_PROGRESS_INDICATOR'
      EXPORTING
        percentage = 20
        text       = ld_verarbeite.

    " Read in XLS file
    PERFORM read_file USING 'EXPOSURES-PDB-DATA'  p_fnam6.
    DATA: ld_tabix2 LIKE ld_tabix VALUE 0.
    ld_tabix2 = 0.
    " Assign values to raw table
    IF sy-subrc NE 2.
      LOOP AT lt_intern INTO ls_intern.
*       View Processing Status
        ADD 1 TO ld_tabix2.
**        CONCATENATE 'Importing XLS line' ld_tabix '...' INTO ld_prog_mess SEPARATED BY space.
**        CALL FUNCTION 'TB_PROGRESS_INDICATOR'
**          EXPORTING
**            text = ld_prog_mess.
        MOVE ls_intern-col TO vf_index.
        ASSIGN COMPONENT vf_index OF STRUCTURE ls_exposures_pdb TO <fs>.
        REPLACE ',' IN ls_intern-value WITH '.'.
        MOVE ls_intern-value TO <fs>.
        AT END OF row.
          APPEND ls_exposures_pdb TO lt_exposures_pdb.
          CLEAR: ls_exposures_pdb.
        ENDAT.
      ENDLOOP.
    ELSE.
      MESSAGE 'Problem while reading XLS file. Exit. Goodbye.' TYPE 'E'. LEAVE PROGRAM.
    ENDIF.


    " Prepare BAPI tables
    DATA: ls_bapi_exposure_header       LIKE bapi_tex_raw_exposure_header,
          ls_bapi_exposure_item         LIKE bapi_tex_raw_exp_lineitem,
          lt_bapi_exposure_items        LIKE TABLE OF ls_bapi_exposure_item,
          ld_external_raw_exp_nr        LIKE bapi5990-external_doc_number,
          ld_raw_exp_origin             LIKE bapi5990-exposure_origin,
          ld_raw_exp_log_system         LIKE bapi5990-log_system,
          ld_exposure_id                LIKE bapi5990-exposure_id,

          lt_exposure_prices       TYPE TABLE OF  bapi_tex_raw_exp_prices,
          lt_exposure_dly_data     TYPE TABLE OF bapi_tex_raw_exp_dly_data,
          ls_exposure_prices       LIKE LINE OF lt_exposure_prices_old,
          ls_exposure_dly_data     LIKE LINE OF lt_exposure_dly_data_old.

    ld_tabix = p_von.
    ld_tabix = ld_tabix - 1.

    " TODO!! -->> Collect all line items for ONE raw exposure

    " Process each line from XLS file
    LOOP AT lt_exposures_pdb INTO ls_exposures_pdb.
      CLEAR: ld_error_flag.
      ADD 1 TO ld_tabix.
      CLEAR:   ls_bapi_exposure_header, ls_bapi_exposure_item, ls_message_out,
               ls_exposure_prices, ls_exposure_dly_data,
               ls_exposure_prices_old, ls_exposure_dly_data_old.
      REFRESH: lt_tab_return, lt_bapi_exposure_items,
               lt_exposure_prices, lt_exposure_dly_data,
               lt_exposure_prices_old, lt_exposure_dly_data_old.
      MOVE-CORRESPONDING ls_exposures_pdb TO ls_bapi_exposure_header.
      MOVE ls_exposures_pdb-external_doc_number TO ld_external_raw_exp_nr.
      MOVE ls_exposures_pdb-exposure_origin TO ld_raw_exp_origin.
      MOVE ls_exposures_pdb-log_system TO ld_raw_exp_log_system.
      MOVE-CORRESPONDING ls_exposures_pdb TO ls_bapi_exposure_item.
      MOVE-CORRESPONDING ls_exposures_pdb TO ls_exposure_prices.
      ls_exposure_prices-commodity_id = ls_exposures_pdb-commodity_id2.
      ls_exposure_prices-ext_item_no = 1.
      MOVE-CORRESPONDING ls_exposures_pdb TO ls_exposure_dly_data.
      ls_exposure_dly_data-ext_item_no = 1.
      " MOVE ls_exposures_pdb-subtableindex2 TO ls_exposure_dly_data-subtableindex.
      MOVE ls_exposures_pdb-subtableindex2 TO ls_exposure_dly_data-tableindex.
      " TODO --> more than 1 item of prices/dly-data per expo line item...
      APPEND ls_exposure_prices TO lt_exposure_prices.
      APPEND ls_exposure_dly_data TO lt_exposure_dly_data.
*     External Number plus Item number >> no multi items possible
      CONCATENATE ld_external_raw_exp_nr '-' ls_bapi_exposure_item-ext_item_no
             INTO ld_external_raw_exp_nr.
      ls_bapi_exposure_item-ext_item_no = 1.
*     Planning Year
* OR     MOVE ls_bapi_exposure_item-due_date+0(4) TO ls_bapi_exposure_item-planning_year.


      DATA: ld_monat TYPE p LENGTH 3 DECIMALS 0, ld_monat_c(3) TYPE c.
      MOVE ls_bapi_exposure_item-due_date+4(2) TO ld_monat.
      MULTIPLY ld_monat BY 2.
      IF ls_bapi_exposure_item-due_date+6(2) < 16.
        ADD -1 TO ld_monat.
      ENDIF.
      MOVE ld_monat TO ld_monat_c.

      SHIFT ld_monat_c LEFT DELETING LEADING ' '.
      SHIFT ld_monat_c LEFT DELETING LEADING '0'.
      IF ld_monat < 10.
        CONCATENATE '00' ld_monat_c INTO ld_monat_c.
      ELSE.
        CONCATENATE '0' ld_monat_c INTO ld_monat_c.
      ENDIF.

      "MOVE ld_monat_c TO ls_bapi_exposure_item-planning_period.
****      else.
****        if ls_expo_settings-messages_on eq 'X'.
****          call function 'POPUP_TO_INFORM'
****              exporting
****                titel         = 'EXPOSURE MANAGEMENT INTEGRATION'
****                txt1          = 'The following plan year variant needs to be encoded:'
****                txt2          = ls_expo_settings-planyearvariant
****                txt3          = 'Please choose K4 or 24 in ZTR_EXPOSURE_EVENTS'.
****        endif.
****      endif.


      CASE ls_bapi_exposure_header-transaction_cat.
        WHEN '01'.
          CONCATENATE ld_external_raw_exp_nr '-FT' INTO ld_external_raw_exp_nr.
        WHEN '02'.
          CONCATENATE ld_external_raw_exp_nr '-FC' INTO ld_external_raw_exp_nr.
        WHEN '03'.
          CONCATENATE ld_external_raw_exp_nr '-LI' INTO ld_external_raw_exp_nr.
      ENDCASE.

      " MOVE 'UPLOAD FROM XLS' TO ls_bapi_exposure_item-attribute_li02.
      " CONCATENATE p_fnam1+3(20) 'L' ld_tabix INTO ls_bapi_exposure_item-attribute_li04 SEPARATED BY space.
      " MOVE p_fnam1+0(20) TO ls_bapi_exposure_item-attribute_li03.
      APPEND ls_bapi_exposure_item TO lt_bapi_exposure_items.

*   View Processing Status
      DATA: ld_percentage TYPE p DECIMALS 2, ld_total TYPE i.
      MOVE ld_tabix TO ld_percentage.
      MOVE ld_tabix2 TO ld_total.
      DIVIDE ld_percentage BY ld_total.
      MULTIPLY ld_percentage BY 100.
      CONCATENATE 'Processing XLS line' ld_tabix '...' INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          percentage = ld_percentage
          text       = ld_prog_mess.


      IF p_debug EQ 'X'. BREAK-POINT. ENDIF.
*     Does an exposure position for the logistics position already exist?
      CALL FUNCTION 'BAPI_TEX_EXPOSURE_GETDETAIL'
        EXPORTING
          externaldocnumber    = ld_external_raw_exp_nr
          exposureorigin       = ld_raw_exp_origin
          logsys               = ld_raw_exp_log_system
        IMPORTING
          exposureheader       = ls_bapi_exposure_header_old
          exposureid           = ld_exposure_id
        TABLES
          exposurelineitems    = lt_bapi_exposure_items_old
          exposurelineprices   = lt_exposure_prices_old
          exposurelinedly_data = lt_exposure_dly_data_old
          return               = lt_tab_return.



*   Message: Creation or Change by BAPI
      " TRANSLATE ls_bapi_futures-short_text TO UPPER CASE.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      IF ld_exposure_id IS INITIAL
        OR ls_bapi_exposure_header_old-transaction_cat NE ls_bapi_exposure_header-transaction_cat.
        ls_message_out-msgno  = '003'.
      ELSE.
        ls_message_out-msgno  = '015'.
      ENDIF.
      CONCATENATE ld_external_raw_exp_nr
                  '- Commodity:' ls_exposures_pdb-commodity_id
                  '- FX:' ls_exposures_pdb-foreign_curr
             INTO ls_message_out-msgv1 SEPARATED BY space.
      APPEND ls_message_out TO lt_message_out.


*     Move BAPI-Messages to LOG
      DESCRIBE TABLE lt_tab_return LINES ld_count.
      IF ld_count > 0.
        LOOP AT lt_tab_return INTO ls_return.
          CLEAR ls_message_out.
          ls_message_out-msgty           = ls_return-type.
          ls_message_out-msgid           = ls_return-id.
          ls_message_out-msgno           = ls_return-number.
          ls_message_out-msgv1           = ls_return-message_v1.
          ls_message_out-msgv2           = ls_return-message_v2.
          ls_message_out-msgv3           = ls_return-message_v3.
          ls_message_out-msgv4           = ls_return-message_v4.
          IF ls_message_out-msgno EQ '101'.
            ls_message_out-msgty = 'I'.
            ls_return-type = 'I'.
          ELSE.
            APPEND ls_message_out TO lt_message_out.
          ENDIF.
          IF ls_return-type EQ 'E'.
            ld_error_flag = 'X'.
          ENDIF.
        ENDLOOP.
      ENDIF.




      REFRESH: lt_tab_return.
****      if p_cla eq 'X'.
****        refresh: lt_exposure_prices, lt_exposure_dly_data.
****      endif.
*
*      IF p_debug EQ 'X'. BREAK-POINT. ENDIF.
*
*     No raw exposure with the same key exists >> CREATE NEW EXPOSURE
*      IF ld_exposure_id  IS INITIAL
*        OR ls_bapi_exposure_header_old-transaction_cat NE ls_bapi_exposure_header-transaction_cat..
*        ld_creation = 'X'.
*        CALL FUNCTION 'BAPI_TEX_EXPOSURE_CREATE'
*          EXPORTING
*            externaldocnumberin  = ld_external_raw_exp_nr
*            exposureoriginin     = ld_raw_exp_origin
*            logsysin             = ld_raw_exp_log_system
*            exposureheader       = ls_bapi_exposure_header
*            testrun              = p_test
*          IMPORTING
*            exposureid           = ld_exposure_id
*          TABLES
*            exposurelineitems    = lt_bapi_exposure_items
*            exposurelineprices   = lt_exposure_prices
**           exposurelinedly_data = lt_exposure_dly_data      "OR EHP6
*            return               = lt_tab_return.
*
*
**     Exposure position already exists >> CHANGE EXISTING EXPOSURE
*      ELSE.
*        " --> ToDo: Table to delete item lines from exposure or insert new item lines
*        ld_change = 'X'.
*        CALL FUNCTION 'BAPI_TEX_EXPOSURE_CHANGE'
*          EXPORTING
*            rawexposureid         = ld_exposure_id
**           EXTERNALDOCNUMBER     = ' '
**           EXPOSUREORIGIN        = ' '
**           LOGSYS                = ' '
*            exposureheader        = ls_bapi_exposure_header
*            exposureheaderx       = ls_bapi_exposure_header_flg
*            testrun               = p_test
*          TABLES
*            chg_exposurelineitem  = lt_bapi_exposure_items
*            chg_exposurelineitemx = lt_bapi_exposure_items_flg
**           INS_EXPOSURELINEITEM  =
**           DEL_EXPOSURELINEITEM  =
*******CHG_EXPOSURELINEPRICES  LIKE  BAPI_TEX_RAW_EXP_PRICES
*******CHG_EXPOSURELINEPRICESX LIKE  BAPI_TEX_RAW_EXP_PRICESX
*******CHG_EXPOSURELINEDLY_DATA  LIKE  BAPI_TEX_RAW_EXP_DLY_DATA
*******CHG_EXPOSURELINEDLY_DATAX LIKE  BAPI_TEX_RAW_EXP_DLY_DATAX
*            return                = lt_tab_return.
*      ENDIF.

*********************New Call EHP6
*     Call internal Badi
      DATA l_badi TYPE REF TO badi_tr_exposure_notify.
      DATA lt_notifications TYPE trcin_t_exposure_notifications.

      DATA l_notification   LIKE LINE OF lt_notifications.
      DATA l_item           TYPE trcin_notification_item.
      DATA l_price          TYPE trcin_price_item.
      DATA lt_messages      TYPE trext_messages.
      DATA ls_messages      TYPE bal_s_msg.
      FIELD-SYMBOLS <l_notification> LIKE l_notification.
      FIELD-SYMBOLS <l_price> LIKE l_price.

      IF p_debug EQ 'X'. BREAK-POINT. ENDIF.

      TRY.
        IF l_badi IS INITIAL.
          GET BADI l_badi.
        ENDIF.
        CLEAR    l_notification.
        CLEAR    l_item.
        CLEAR    l_price.
        CLEAR    lt_notifications.
        CLEAR    lt_messages.

        READ TABLE lt_bapi_exposure_items INTO ls_bapi_exposure_item INDEX 1.
        MOVE-CORRESPONDING ls_bapi_exposure_item TO l_item.

        l_item-exposure_date              = ls_exposures_pdb-due_date.
        IF l_item-exposure_date IS INITIAL.
          l_item-exposure_date = l_item-payment_date.
        ENDIF.

        l_item-delivery_date              = ls_exposures_pdb-delivery_date.
        IF l_item-exposure_date IS INITIAL.
          l_item-delivery_date = l_item-payment_date + 10.
        ENDIF.

        l_item-external_item_number       = '00001'.

        l_item-transaction_amt          = ls_exposures_pdb-foreign_amt.
        l_item-transaction_curr         = ls_exposures_pdb-foreign_curr.

        READ TABLE lt_exposure_prices INTO ls_exposure_prices INDEX 1.
        MOVE-CORRESPONDING ls_exposure_prices TO l_price.
        l_price-weightage_numerator     = 1.
        l_price-weightage_denominator   = 1.
        l_price-quotation_name          = ls_exposure_prices-commodity_id.
        l_price-quotation_date          = ls_exposure_prices-price_date.

        APPEND l_price TO l_item-variable_price_items.
        IF l_item-fix_variable_indicator = '1'.
          CLEAR l_item-variable_price_items.
        ENDIF.

        MOVE-CORRESPONDING ls_bapi_exposure_header TO l_notification.

        l_notification-external_id          = ld_external_raw_exp_nr.
        l_notification-log_system           = ld_raw_exp_log_system.
        l_notification-country              = ls_bapi_exposure_header-country.
        l_notification-company_code         = ls_bapi_exposure_header-company_code.
        l_notification-origin               = ld_raw_exp_origin.
        IF l_notification-company_code IS INITIAL.
          l_notification-company_code = '0001'.
        ENDIF.
        l_notification-valid_from           = ls_bapi_exposure_header-relevance_date.

        l_notification-attribute_short_1    = ls_bapi_exposure_header-attribute_sh01.
        l_notification-attribute_short_2    = ls_bapi_exposure_header-attribute_sh02.

        DATA: lv_time_stamp TYPE char14.
        CONCATENATE sy-datum sy-uzeit INTO lv_time_stamp.
        l_notification-time_stamp = lv_time_stamp.

        APPEND l_item             TO l_notification-items.
        APPEND l_notification     TO lt_notifications.

        CALL BADI l_badi->send_notification
          EXPORTING
            it_exposure_notifications = lt_notifications
          CHANGING
            ct_messages               = lt_messages.

*       Move Messages to LOG
        DESCRIBE TABLE lt_messages LINES ld_count.
        IF ld_count > 0.
          LOOP AT lt_messages INTO ls_messages.
            CLEAR ls_message_out.
            ls_message_out-msgty           = ls_messages-msgty.
            ls_message_out-msgid           = ls_messages-msgid.
            ls_message_out-msgno           = ls_messages-msgno.
            ls_message_out-msgv1           = ls_messages-msgv1.
            ls_message_out-msgv2           = ls_messages-msgv2.
            ls_message_out-msgv3           = ls_messages-msgv3.
            ls_message_out-msgv4           = ls_messages-msgv4.
            IF ls_message_out-msgno EQ '101'.
              ls_message_out-msgty = 'I'.
              ls_messages-msgty = 'I'.
            ELSE.
              APPEND ls_message_out TO lt_message_out.
            ENDIF.
            IF ls_messages-msgty EQ 'E'.
              ld_error_flag = 'X'.
            ENDIF.
          ENDLOOP.
        ENDIF.

        CLEAR lt_messages.

        COMMIT WORK.

      ENDTRY.
*********************End of New Call EHP6

      IF p_debug EQ 'X'. BREAK-POINT. ENDIF.


*    Check messages from BAPI and commit if no test and successfull.
      PERFORM check_and_commit.
      REFRESH lt_tab_return.
      MOVE ld_exposure_id TO ls_release-exposure_id.
      APPEND ls_release TO lt_release.
      CLEAR: ls_release, ld_exposure_id.

    ENDLOOP. " all XLS lines load up or processed by BAPIs...


*   If no errors at all Save all, if errors save none
    IF ld_any_error NE 'X' AND p_test NE 'X'.
      ld_prog_mess = 'Writing raw exposures PDB to database...'.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait = 'X'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '009'.
    ELSEIF ld_any_error NE 'X' AND p_test EQ 'X'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '012'.
    ELSEIF ld_any_error EQ 'X'.
      ROLLBACK WORK.
      ls_message_out-msgty  = msgty_e.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '008'.
    ENDIF.
    APPEND ls_message_out TO lt_message_out.

*    Release exposures if requested, successfull and no test run
    IF p_test NE 'X' AND ld_any_error NE 'X' AND p_rel EQ 'X'.
      LOOP AT lt_release INTO ls_release.
        CONCATENATE 'Releasing raw exposures PDB' ls_release-exposure_id
               INTO ld_prog_mess SEPARATED BY space.
        CALL FUNCTION 'TB_PROGRESS_INDICATOR'
          EXPORTING
            text = ld_prog_mess.
        CALL FUNCTION 'BAPI_TEX_EXPOSURE_STARTRELEASE'
          EXPORTING
            rawexposureid     = ls_release-exposure_id
*           EXTERNALDOCNUMBER = ' '
*           EXPOSUREORIGIN    = ' '
*           LOGSYS            = ' '
          TABLES
            return            = lt_tab_return.
        " BREAK-POINT.
        LOOP AT lt_tab_return INTO ls_return.
          ls_message_out-msgty           = ls_return-type.
          ls_message_out-msgid           = ls_return-id.
          ls_message_out-msgno           = ls_return-number.
          ls_message_out-msgv1           = ls_return-message_v1.
          ls_message_out-msgv2           = ls_return-message_v2.
          ls_message_out-msgv3           = ls_return-message_v3.
          ls_message_out-msgv4           = ls_return-message_v4.
          APPEND ls_message_out TO lt_message_out.
          IF ls_return-type EQ 'E'.
            ld_any_error = 'X'.
          ENDIF.
          CLEAR ls_message_out.
        ENDLOOP.
        REFRESH lt_tab_return.
      ENDLOOP.

*     If no errors at all Save all, if errors save none
      IF ld_any_error NE 'X'.
        CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
          EXPORTING
            wait = 'X'.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgno  = '013'.
      ELSE.
        ROLLBACK WORK.
        ls_message_out-msgty  = msgty_e.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgno  = '014'.
      ENDIF.
      APPEND ls_message_out TO lt_message_out.
    ENDIF.




  ENDFORM. " upload_exposure_pdb.








*&---------------------------------------------------------------------*
*&      Form  upload_fx_forward
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM upload_fx_forward.
    " Read in XLS file
    PERFORM read_file USING 'FX-FORWARDS-DATA'  p_fnam2.
    " Assign values to raw table
    IF sy-subrc NE 2.
      LOOP AT lt_intern INTO ls_intern.
        MOVE ls_intern-col TO vf_index.
        ASSIGN COMPONENT vf_index OF STRUCTURE ls_forward_deals TO <fs>.
        REPLACE ',' IN ls_intern-value WITH '.'.
        MOVE ls_intern-value TO <fs>.
        AT END OF row.
          APPEND ls_forward_deals TO lt_forward_deals.
          CLEAR: ls_forward_deals.
        ENDAT.
      ENDLOOP.
    ELSE.
      MESSAGE 'Problem while reading XLS file. Exit. Goodbye.' TYPE 'E'. LEAVE PROGRAM.
    ENDIF.


    " Prepare BAPI tables
    DATA: ls_bapi_forward         LIKE bapi_ftr_create_fxt,
          ls_bapi_forward_general LIKE bapi_ftr_create,
          ld_activity             LIKE bapi2042-activitycat.

    ld_tabix = p_von.
    ld_tabix = ld_tabix - 1.


    " Process each line from XLS file
    LOOP AT lt_forward_deals INTO ls_forward_deals.
      ADD 1 TO ld_tabix.
      CLEAR:   ls_bapi_forward, ls_bapi_forward_general, ls_message_out, ld_activity,
               ld_transaction, ld_error_flag.
      REFRESH: lt_tab_return.
      MOVE-CORRESPONDING ls_forward_deals TO ls_bapi_forward.
      MOVE-CORRESPONDING ls_forward_deals TO ls_bapi_forward_general.
      MOVE ls_forward_deals-activitycat TO ld_activity.
      ls_bapi_forward_general-valuation_class = 5.

*   Message: Creation by BAPI
      " TRANSLATE ls_bapi_futures-short_text TO UPPER CASE.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '003'.
      CONCATENATE 'FX Forward' ls_forward_deals-buy_currency '/'
                  ls_forward_deals-sell_currency 'from XLS line' ld_tabix
             INTO ls_message_out-msgv1 SEPARATED BY space.
      APPEND ls_message_out TO lt_message_out.

*   View Processing Status
      CONCATENATE 'Processing XLS line' ld_tabix '...' INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.

      CALL FUNCTION 'BAPI_FTR_FXT_CREATE'
        EXPORTING
          forex                = ls_bapi_forward
          generalcontractdata  = ls_bapi_forward_general
          testrun              = p_test
          activity_category    = ld_activity
        IMPORTING
          financialtransaction = ld_transaction
          companycode          = ld_bukrs
        TABLES
          return               = lt_tab_return.

*    Check messages from BAPI and commit if no test and successfull.
      PERFORM check_and_commit.
      REFRESH lt_tab_return.

    ENDLOOP.

*   If no errors at all Save all, if errors save none
    IF ld_any_error NE 'X' AND p_test NE 'X'.
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait = 'X'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '009'.
    ELSEIF ld_any_error NE 'X' AND p_test EQ 'X'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '012'.
    ELSEIF ld_any_error EQ 'X'.
      ROLLBACK WORK.
      ls_message_out-msgty  = msgty_e.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '008'.
    ENDIF.
    APPEND ls_message_out TO lt_message_out.



  ENDFORM. " upload_fx_forward



*&---------------------------------------------------------------------*
*&      Form  upload_future
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM upload_future.

    " Read in XLS file
    PERFORM read_file USING 'FUTURES-DATA'  p_fnam3.
    " Assign values to raw table
    IF sy-subrc NE 2.
      LOOP AT lt_intern INTO ls_intern.
        MOVE ls_intern-col TO vf_index.
        ASSIGN COMPONENT vf_index OF STRUCTURE ls_future_deals TO <fs>.
        REPLACE ',' IN ls_intern-value WITH '.'.
        MOVE ls_intern-value TO <fs>.
        AT END OF row.
          APPEND ls_future_deals TO lt_future_deals.
          CLEAR: ls_future_deals.
        ENDAT.
      ENDLOOP.
    ELSE.
      MESSAGE 'Problem while reading XLS file. Exit. Goodbye.' TYPE 'E'. LEAVE PROGRAM.
    ENDIF.


    " Prepare BAPI tables
    DATA: ls_bapi_future         LIKE bapi_ftr_create_future,
          ls_bapi_future_general LIKE bapi_ftr_create,
          ld_activity            LIKE bapi2042-activitycat.

    ld_tabix = p_von.
    ld_tabix = ld_tabix - 1.


    " Process each line from XLS file
    LOOP AT lt_future_deals INTO ls_future_deals.
      ADD 1 TO ld_tabix.
      CLEAR:   ls_bapi_future, ls_bapi_future_general, ls_message_out, ld_activity,
               ld_transaction, ld_error_flag.
      REFRESH: lt_tab_return.
      MOVE-CORRESPONDING ls_future_deals TO ls_bapi_future.
      MOVE-CORRESPONDING ls_future_deals TO ls_bapi_future_general.
      " MOVE ls_future_deals-ACTIVITYCAT TO ld_activity.

*   Message: Creation by BAPI
      " TRANSLATE ls_bapi_futures-short_text TO UPPER CASE.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '003'.
      CONCATENATE 'Commodity Future' ls_future_deals-security_id 'from XLS line' ld_tabix
             INTO ls_message_out-msgv1 SEPARATED BY space.
      APPEND ls_message_out TO lt_message_out.

*   View Processing Status
      CONCATENATE 'Processing XLS line' ld_tabix '...' INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.

      CALL FUNCTION 'BAPI_FTR_FUTURE_CREATE'
        EXPORTING
          future               = ls_bapi_future
          generalcontractdata  = ls_bapi_future_general
          testrun              = p_test
        IMPORTING
          financialtransaction = ld_transaction
          companycode          = ld_bukrs
        TABLES
          return               = lt_tab_return.
      .


*        Check messages from BAPI and commit if no test and successfull.
      PERFORM check_and_commit.
      REFRESH lt_tab_return.

    ENDLOOP.

*   If no errors at all Save all, if errors save none
    IF ld_any_error NE 'X' AND p_test NE 'X'.
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait = 'X'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '009'.
    ELSEIF ld_any_error NE 'X' AND p_test EQ 'X'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '012'.
    ELSEIF ld_any_error EQ 'X'.
      ROLLBACK WORK.
      ls_message_out-msgty  = msgty_e.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '008'.
    ENDIF.
    APPEND ls_message_out TO lt_message_out.



  ENDFORM. " upload_future





*&---------------------------------------------------------------------*
*&      Form  upload_commodities_masterdata
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM upload_commodities_masterdata.

    " Read in XLS file
    PERFORM read_file USING 'COMMODITIES-MASTER-DATA'  p_fnam7.
    " Assign values to raw table
    IF sy-subrc NE 2.
      LOOP AT lt_intern INTO ls_intern.
        MOVE ls_intern-col TO vf_index.
        ASSIGN COMPONENT vf_index OF STRUCTURE ls_futures TO <fs>.
        REPLACE ',' IN ls_intern-value WITH '.'.
        MOVE ls_intern-value TO <fs>.
        AT END OF row.
          APPEND ls_futures TO lt_futures.
          CLEAR: ls_futures.
        ENDAT.
      ENDLOOP.
    ELSE.
      MESSAGE 'Problem while reading XLS file. Exit. Goodbye.' TYPE 'E'. LEAVE PROGRAM.
    ENDIF.
    " Prepare BAPI tables
    DATA: ls_message_out                LIKE balmi,
          ls_bapi_futures               LIKE bapi1076_future,
          ls_bapi_futures2              LIKE bapi1076_future,
          ld_tabix(4).

    ld_tabix = p_von.
    ld_tabix = ld_tabix - 1.

    " Process each line from XLS file
    LOOP AT lt_futures INTO ls_futures.
      DATA: ld_error_flag TYPE flag VALUE ''.
      CLEAR: ld_error_flag.
      ADD 1 TO ld_tabix.
      DATA: ld_securitynumber LIKE  bapi1076-security_number.
      CLEAR:   ls_bapi_futures, ls_exchange, ls_rating, ls_indices, ls_additionaldata, ls_message_out.
      REFRESH: lt_tab_return, lt_exchange, lt_rating, lt_indices.
      MOVE-CORRESPONDING ls_futures TO ls_bapi_futures.
      ls_additionaldata-status = '01'.
      TRANSLATE ls_futures-short_text TO UPPER CASE.
      " Long text
      IF ls_bapi_futures-long_text IS INITIAL.
        ls_bapi_futures-long_text = ls_bapi_futures-short_text.
      ENDIF.
      " Market Place
      ls_exchange-stock_exchange = ls_futures-stock_exchange.
      ls_exchange-currency       = ls_futures-issue_currency.
      ls_exchange-currency_iso   = ls_futures-issue_currency.
      APPEND ls_exchange TO lt_exchange.
**    " Rating
**    ls_rating-rating = ls_futures-rating.
**    ls_rating-valid_from = ls_futures-valid_from.
**    ls_rating-institute = ls_futures-institute.
**    APPEND ls_rating TO lt_rating.
**    " Indices
**    ls_indices-index_number = 2.
**    ls_indices-index_name   = ls_futures-isin.
**    APPEND ls_indices TO lt_indices.
*   Message: Creation by BAPI
      TRANSLATE ls_bapi_futures-short_text TO UPPER CASE.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '003'.
      ls_message_out-msgv1  = ls_bapi_futures-short_text.
      APPEND ls_message_out TO lt_message_out.
* View Processing Status
      DATA: ld_prog_mess TYPE text, ld_count TYPE i.
      CONCATENATE 'Processing XLS line' ld_tabix '...' INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.
*   Call BAPI
      IF p_debug EQ 'X'.
        BREAK-POINT.
      ENDIF. " BREAK-POINT.

      IF p_ext EQ 'X'.
        MOVE ls_bapi_futures-short_text TO ld_securitynumber.
      ELSE.
        MOVE '\INTERN\' TO ld_securitynumber.
      ENDIF.

      CALL FUNCTION 'BAPI_FP_CREATEFROMDATA'
        EXPORTING
          securitynumber  = ld_securitynumber
          productcategory = '700'                 " Produkt-Kategorie
          future          = ls_bapi_futures       " Daten zur Neuanlage des Finanzprodukts
          additionaldata  = ls_additionaldata     " Zusatzdaten --> Status aktiv
          testrun         = p_test                " Schalter ob Testlauf oder nicht
        IMPORTING
          securitynumber  = ls_isin               " ISIN des Finanzprodukts
        TABLES
          return          = lt_tab_return         " Ergebnistabelle
          listings        = lt_exchange           " Daten zum Handelsplatz des Finanzprodukts
                                                                                                                                                                        " ratings         = lt_rating             " Daten zum Rating des Finanzprodukts
        .        " indices         = lt_indices

* Check message return table for errors
      DESCRIBE TABLE lt_tab_return LINES ld_count.
      IF ld_count > 0.
        LOOP AT lt_tab_return INTO ls_return.
          CLEAR ls_message_out.
          ls_message_out-msgty           = ls_return-type.
          ls_message_out-msgid           = ls_return-id.
          ls_message_out-msgno           = ls_return-number.
          ls_message_out-msgv1           = ls_return-message_v1.
          ls_message_out-msgv2           = ls_return-message_v2.
          ls_message_out-msgv3           = ls_return-message_v3.
          ls_message_out-msgv4           = ls_return-message_v4.
          APPEND ls_message_out TO lt_message_out.
          IF ls_return-type EQ 'E'.
            ld_error_flag = 'X'.
          ENDIF.
        ENDLOOP.
      ENDIF.
* Record messages for TESTRUN.
      CLEAR: ls_message_out.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgv1  = ls_futures-short_text.
      IF p_test EQ 'X'.
        IF ld_error_flag EQ 'X'.
          ls_message_out-msgty  = msgty_e.
          ls_message_out-msgno  = '005'.
          APPEND ls_message_out TO lt_message_out.
        ELSE.
          ls_message_out-msgty  = msgty_i.
          ls_message_out-msgno  = '004'.
          " don't display -> same msg from BAPI...
        ENDIF.
* COMMIT BAPI when NO test run and NO errors and record messages.
      ELSE.
        IF ld_error_flag NE 'X'.
          ls_message_out-msgty  = msgty_i.
          ls_message_out-msgno  = '006'.
          CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
            EXPORTING
              wait = 'X'.
        ELSE.
          ls_message_out-msgty  = msgty_e.
          ls_message_out-msgno  = '007'.
        ENDIF.
        APPEND ls_message_out TO lt_message_out.
      ENDIF.


    ENDLOOP.


  ENDFORM. " upload_commodities_masterdata




*&---------------------------------------------------------------------*
*&      Form  upload_futures_masterdata
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM upload_futures_masterdata.

    " Read in XLS file
    PERFORM read_file USING 'FUTURES-MASTER-DATA'  p_fnam4.
    " Assign values to raw table
    IF sy-subrc NE 2.
      LOOP AT lt_intern INTO ls_intern.
        MOVE ls_intern-col TO vf_index.
        ASSIGN COMPONENT vf_index OF STRUCTURE ls_futures TO <fs>.
        REPLACE ',' IN ls_intern-value WITH '.'.
        MOVE ls_intern-value TO <fs>.
        AT END OF row.
          APPEND ls_futures TO lt_futures.
          CLEAR: ls_futures.
        ENDAT.
      ENDLOOP.
    ELSE.
      MESSAGE 'Problem while reading XLS file. Exit. Goodbye.' TYPE 'E'. LEAVE PROGRAM.
    ENDIF.
    " Prepare BAPI tables
    DATA: ls_message_out                LIKE balmi,
          ls_bapi_futures               LIKE bapi1076_future,
          ls_bapi_futures2              LIKE bapi1076_future,
          ld_tabix(4).

    ld_tabix = p_von.
    ld_tabix = ld_tabix - 1.

    " Process each line from XLS file
    LOOP AT lt_futures INTO ls_futures.
      DATA: ld_error_flag TYPE flag VALUE ''.
      CLEAR: ld_error_flag.
      ADD 1 TO ld_tabix.
      DATA: ld_securitynumber LIKE  bapi1076-security_number.
      CLEAR:   ls_bapi_futures, ls_exchange, ls_rating, ls_indices, ls_additionaldata, ls_message_out.
      REFRESH: lt_tab_return, lt_exchange, lt_rating, lt_indices.
      MOVE-CORRESPONDING ls_futures TO ls_bapi_futures.
      ls_additionaldata-status = '01'.
      TRANSLATE ls_futures-short_text TO UPPER CASE.
      " Long text
      IF ls_bapi_futures-long_text IS INITIAL.
        ls_bapi_futures-long_text = ls_bapi_futures-short_text.
      ENDIF.
      " Market Place
      ls_exchange-stock_exchange = ls_futures-stock_exchange.
      ls_exchange-currency       = ls_futures-issue_currency.
      ls_exchange-currency_iso   = ls_futures-issue_currency.
      APPEND ls_exchange TO lt_exchange.
**    " Rating
**    ls_rating-rating = ls_futures-rating.
**    ls_rating-valid_from = ls_futures-valid_from.
**    ls_rating-institute = ls_futures-institute.
**    APPEND ls_rating TO lt_rating.
**    " Indices
**    ls_indices-index_number = 2.
**    ls_indices-index_name   = ls_futures-isin.
**    APPEND ls_indices TO lt_indices.
*   Message: Creation by BAPI
      TRANSLATE ls_bapi_futures-short_text TO UPPER CASE.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '003'.
      ls_message_out-msgv1  = ls_bapi_futures-short_text.
      APPEND ls_message_out TO lt_message_out.
* View Processing Status
      DATA: ld_prog_mess TYPE text, ld_count TYPE i.
      CONCATENATE 'Processing XLS line' ld_tabix '...' INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.
*   Call BAPI
      IF p_debug EQ 'X'.
        BREAK-POINT.
      ENDIF. " BREAK-POINT.

      IF p_ext EQ 'X'.
        MOVE ls_bapi_futures-short_text TO ld_securitynumber.
      ELSE.
        MOVE '\INTERN\' TO ld_securitynumber.
      ENDIF.

      CALL FUNCTION 'BAPI_FP_CREATEFROMDATA'
        EXPORTING
          securitynumber  = ld_securitynumber
          productcategory = '700'                 " Produkt-Kategorie
          future          = ls_bapi_futures       " Daten zur Neuanlage des Finanzprodukts
          additionaldata  = ls_additionaldata     " Zusatzdaten --> Status aktiv
          testrun         = p_test                " Schalter ob Testlauf oder nicht
        IMPORTING
          securitynumber  = ls_isin               " ISIN des Finanzprodukts
        TABLES
          return          = lt_tab_return         " Ergebnistabelle
          listings        = lt_exchange           " Daten zum Handelsplatz des Finanzprodukts
                                                                                                                                                                        " ratings         = lt_rating             " Daten zum Rating des Finanzprodukts
        .        " indices         = lt_indices

* Check message return table for errors
      DESCRIBE TABLE lt_tab_return LINES ld_count.
      IF ld_count > 0.
        LOOP AT lt_tab_return INTO ls_return.
          CLEAR ls_message_out.
          ls_message_out-msgty           = ls_return-type.
          ls_message_out-msgid           = ls_return-id.
          ls_message_out-msgno           = ls_return-number.
          ls_message_out-msgv1           = ls_return-message_v1.
          ls_message_out-msgv2           = ls_return-message_v2.
          ls_message_out-msgv3           = ls_return-message_v3.
          ls_message_out-msgv4           = ls_return-message_v4.
          APPEND ls_message_out TO lt_message_out.
          IF ls_return-type EQ 'E'.
            ld_error_flag = 'X'.
          ENDIF.
        ENDLOOP.
      ENDIF.
* Record messages for TESTRUN.
      CLEAR: ls_message_out.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgv1  = ls_futures-short_text.
      IF p_test EQ 'X'.
        IF ld_error_flag EQ 'X'.
          ls_message_out-msgty  = msgty_e.
          ls_message_out-msgno  = '005'.
          APPEND ls_message_out TO lt_message_out.
        ELSE.
          ls_message_out-msgty  = msgty_i.
          ls_message_out-msgno  = '004'.
          " don't display -> same msg from BAPI...
        ENDIF.
* COMMIT BAPI when NO test run and NO errors and record messages.
      ELSE.
        IF ld_error_flag NE 'X'.
          ls_message_out-msgty  = msgty_i.
          ls_message_out-msgno  = '006'.
          CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
            EXPORTING
              wait = 'X'.
        ELSE.
          ls_message_out-msgty  = msgty_e.
          ls_message_out-msgno  = '007'.
        ENDIF.
        APPEND ls_message_out TO lt_message_out.
      ENDIF.


    ENDLOOP.


  ENDFORM. " upload_futures_masterdata






* Read data from selected XLS file
  FORM read_file USING ld_gattungsart ld_filename.

    DATA:    ls_message_out LIKE balmi, ld_verarbeite TYPE string.
    REFRESH: lt_intern.
    CLEAR:   ls_intern.

    CONCATENATE 'Processing ' ld_gattungsart INTO ld_verarbeite SEPARATED BY space.
    CONCATENATE ld_verarbeite '...' INTO ld_verarbeite.


    CALL FUNCTION 'SAPGUI_PROGRESS_INDICATOR'
      EXPORTING
        percentage = 20
        text       = ld_verarbeite.

    CALL FUNCTION 'KCD_EXCEL_OLE_TO_INT_CONVERT'
      EXPORTING
        filename                = ld_filename
        i_begin_col             = 1
        i_begin_row             = p_von
        i_end_col               = 100
        i_end_row               = p_bis
      TABLES
        intern                  = lt_intern
      EXCEPTIONS
        inconsistent_parameters = 1
        upload_ole              = 2
        OTHERS                  = 3.

    IF sy-subrc NE 0.
      ls_message_out-msgty           =  msgty_a.
      ls_message_out-msgid           = 'ZTR'.
      ls_message_out-msgno           = '001'.
      ls_message_out-msgv1           = ld_gattungsart.
      ls_message_out-msgv2           = ld_filename.
      APPEND ls_message_out TO lt_message_out.
      EXIT.
    ELSE.
      ls_message_out-msgty           =  msgty_x.
      ls_message_out-msgid           = 'ZTR'.
      ls_message_out-msgno           = '002'.
      ls_message_out-msgv1           = ld_gattungsart.
      ls_message_out-msgv2           = ld_filename.
      APPEND ls_message_out TO lt_message_out.
    ENDIF.

  ENDFORM.                    "read_file






***********************************************************************
* FORM CREATE_LOG                                                     *
***********************************************************************
* Erstelle Instanz des Anwendungs-Logs zur Protokollierung aller      *
* Fehlermeldungen                                                     *
***********************************************************************

  FORM create_log USING ld_filename  TYPE balnrext
                        ld_subobject TYPE text.


* Kopfdaten des Log-Files
    g_s_log-object       = 'FS_PROT'.
    g_s_log-subobject    = 'INFO'.
    MOVE 'Exposure-Upload' TO g_s_log-extnumber.
    g_s_log-aluser    = sy-uname.
    g_s_log-alprog    = sy-repid.

* Erzeuge Log-File
    CALL FUNCTION 'BAL_LOG_CREATE'
      EXPORTING
        i_s_log      = g_s_log
      IMPORTING
        e_log_handle = l_log_handle
      EXCEPTIONS
        OTHERS       = 1.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

  ENDFORM.                    "create_log

***********************************************************************
* FORM MSG_ADD                                                        *
***********************************************************************
* F ge Nachricht in das Anwendungs-Log ein                           *
***********************************************************************

  FORM msg_add USING VALUE(i_probclass) TYPE bal_s_msg-probclass.
    DATA:
      l_s_msg TYPE bal_s_msg.

* ggf. Variablen f llen
    l_s_msg-msgty     = sy-msgty.
    l_s_msg-msgid     = sy-msgid.
    l_s_msg-msgno     = sy-msgno.
    l_s_msg-msgv1     = sy-msgv1.
    l_s_msg-msgv2     = sy-msgv2.
    l_s_msg-msgv3     = sy-msgv3.
    l_s_msg-msgv4     = sy-msgv4.
    l_s_msg-probclass = i_probclass.

* Meldung hinzuf gen
    CALL FUNCTION 'BAL_LOG_MSG_ADD'
      EXPORTING
        i_log_handle  = l_log_handle
        i_s_msg       = l_s_msg
      EXCEPTIONS
        log_not_found = 0
        OTHERS        = 1.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

  ENDFORM.                    "msg_add

***********************************************************************
* FORM DISPLAY_LOGS                                                   *
***********************************************************************
* Zeige Protokoll an                                                  *
***********************************************************************

  FORM display_logs USING VALUE(i_show_all) TYPE c
                          roottext TYPE char30
                          l_log_handle TYPE balloghndl.

    DATA:
      l_s_display_profile TYPE bal_s_prof,
      l_s_fcat            TYPE bal_s_fcat,
      l_s_sort            TYPE bal_s_sort,
      l_t_log_handle      TYPE bal_t_logh.

* Anzeigeprofil erzeugen
    CONCATENATE  roottext
                 l_s_display_profile-root_text
                 INTO l_s_display_profile-root_text
                 SEPARATED BY space.
*
    l_s_display_profile-head_size = 57.
    l_s_display_profile-use_grid  = 'X'.
    l_s_display_profile-show_all = i_show_all.

    IF i_show_all = 'X'.
      l_s_display_profile-exp_level = 1.
    ENDIF.

    CLEAR l_s_fcat.
    l_s_fcat-ref_table = 'BAL_S_SHOW'.
    l_s_fcat-ref_field = 'ALDATE'.
    l_s_fcat-cltxt_add = 'X'.
    l_s_fcat-coltext   = 'ausgef hrt am: '.
    APPEND l_s_fcat TO l_s_display_profile-lev1_fcat.

    CLEAR l_s_fcat.
    l_s_fcat-ref_table = 'BAL_S_SHOW'.
    l_s_fcat-ref_field = 'ALTIME'.
    APPEND l_s_fcat TO l_s_display_profile-lev1_fcat.
    CLEAR l_s_fcat.
    l_s_fcat-ref_table = 'BAL_S_SHOW'.
    l_s_fcat-ref_field = 'T_MSG'.
    l_s_fcat-outputlen = 90.
    APPEND l_s_fcat TO l_s_display_profile-mess_fcat.

    CLEAR l_s_fcat.
    l_s_fcat-ref_table = 'BAL_S_SHOW'.
    l_s_fcat-ref_field = 'MSGTY'.
    l_s_fcat-outputlen = 5.
    APPEND l_s_fcat TO l_s_display_profile-mess_fcat.

    CLEAR l_s_sort.
*  l_s_sort-ref_table = 'BAL_S_SHOW'.
*  l_s_sort-ref_field = 'MSGTY'.
*  APPEND l_s_sort TO l_s_display_profile-mess_sort.
    l_s_display_profile-disvariant-report = sy-repid.
    l_s_display_profile-disvariant-handle = 'LOG'.
    APPEND l_log_handle TO l_t_log_handle.

    CALL FUNCTION 'BAL_DSP_LOG_DISPLAY'
      EXPORTING
        i_s_display_profile = l_s_display_profile
        i_t_log_handle      = l_t_log_handle
      EXCEPTIONS
        OTHERS              = 1.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE 'I' NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.


  ENDFORM.                    " display_log

***********************************************************************
* FORM SAVE_LOG                                                       *
***********************************************************************
* Protokoll persistent auf der Datenbank ablegen
***********************************************************************
  FORM save_log USING l_log_handle TYPE balloghndl.

    DATA: l_t_log_handle TYPE bal_t_logh.
    APPEND l_log_handle TO l_t_log_handle.


    CALL FUNCTION 'BAL_DB_SAVE'
      EXPORTING
        i_t_log_handle = l_t_log_handle
      EXCEPTIONS
        OTHERS         = 1.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

  ENDFORM.                    "save_log




*&---------------------------------------------------------------------*
*&      Form  check_and_commit
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM check_and_commit.

* Check message return table for errors
    DESCRIBE TABLE lt_tab_return LINES ld_count.
    IF ld_count > 0.
      LOOP AT lt_tab_return INTO ls_return.
        CLEAR ls_message_out.
        ls_message_out-msgty           = ls_return-type.
        ls_message_out-msgid           = ls_return-id.
        ls_message_out-msgno           = ls_return-number.
        ls_message_out-msgv1           = ls_return-message_v1.
        ls_message_out-msgv2           = ls_return-message_v2.
        ls_message_out-msgv3           = ls_return-message_v3.
        ls_message_out-msgv4           = ls_return-message_v4.
        APPEND ls_message_out TO lt_message_out.
        IF ls_return-type EQ 'E'.
          ld_error_flag = 'X'.
        ENDIF.
      ENDLOOP.
    ENDIF.
* Record messages for TESTRUN.
    CLEAR: ls_message_out.
    ls_message_out-msgid  = 'ZTR'.
    ls_message_out-msgv1  = ld_tabix.
    IF ld_transaction IS NOT INITIAL. " BREAK-POINT.
      CONCATENATE ls_message_out-msgv1
                  '>> CC:' ld_bukrs
                  '>> Transaction:' ld_transaction
             INTO ls_message_out-msgv1 SEPARATED BY space.
    ENDIF.
    IF p_test EQ 'X'.
      IF ld_error_flag EQ 'X'.
        ls_message_out-msgty  = msgty_e.
        ls_message_out-msgno  = '005'.
        APPEND ls_message_out TO lt_message_out.
      ELSE.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgno  = '004'.
        " don't display -> same msg from BAPI...
      ENDIF.
* Error or Success Message for single XLS line.
    ELSE.
      IF ld_error_flag NE 'X'.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgno  = '006'.
**      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
**        EXPORTING
**          wait = 'X'.
      ELSE.
        ls_message_out-msgty  = msgty_e.
        ls_message_out-msgno  = '007'.
      ENDIF.
      APPEND ls_message_out TO lt_message_out.
    ENDIF.
    CLEAR: ls_message_out.
    IF ld_any_error IS INITIAL.
      MOVE ld_error_flag TO ld_any_error.
    ENDIF.

  ENDFORM. " check_and_commit







*&---------------------------------------------------------------------*
*&      Form  count_raw
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM count_raw.

    DATA:
      lt_text_pos_flow LIKE TABLE OF text_pos_flow,
      ls_text_pos_flow LIKE LINE OF lt_text_pos_flow,
      lt_text_rawexpos LIKE TABLE OF text_rawexpos,
      ls_text_rawexpos LIKE LINE OF lt_text_rawexpos,
      ld_countpos_i TYPE i, ld_cpo_c(30) TYPE c.

    SELECT * FROM text_rawexpos INTO TABLE lt_text_rawexpos
      WHERE release_state NE 'R'
        AND creation_tcode EQ p_attr.

**    LOOP AT lt_text_rawexpos INTO ls_text_rawexpos.
**      SELECT SINGLE * FROM text_pos_flow INTO ls_text_pos_flow
**        WHERE exposure_id EQ ls_text_rawexpos-exposure_id.
**      IF ls_text_pos_flow IS NOT INITIAL.
**        APPEND ls_text_pos_flow TO lt_text_pos_flow.
**      ENDIF.
**      CLEAR ls_text_pos_flow.
**    ENDLOOP.

    DESCRIBE TABLE lt_text_rawexpos LINES ld_countpos_i.
    MOVE ld_countpos_i TO ld_cpo_c.
    SHIFT ld_cpo_c LEFT DELETING LEADING ' '.
    CONCATENATE ld_cpo_c 'unreleased raw exposure(s)' INTO ld_cpo_c SEPARATED BY space.

    CALL FUNCTION 'POPUP_TO_INFORM'
      EXPORTING
        titel = 'Number of entries'
        txt1  = ld_cpo_c
        txt2  = '(press enter to return)'
*       TXT3  = ' '
*       TXT4  = ' '
      .


  ENDFORM.                    "count_raw


*&---------------------------------------------------------------------*
*&      Form  release_unreleased
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM release_unreleased.
    IF p_test EQ 'X'.
      MESSAGE 'Release of Exposures in Test Mode not possible. Please un-flag checkbox.'
      TYPE 'W' DISPLAY LIKE 'I'.
      " EXIT.
    ENDIF.

    DATA:
      lt_text_pos_flow LIKE TABLE OF text_pos_flow,
      ls_text_pos_flow LIKE LINE OF lt_text_pos_flow,
      lt_text_rawexpos LIKE TABLE OF text_rawexpos,
      ls_text_rawexpos LIKE LINE OF lt_text_rawexpos,
      ld_countpos_i TYPE i, ld_cpo_c(30) TYPE c.

    SELECT * FROM text_rawexpos INTO TABLE lt_text_rawexpos
      WHERE release_state NE 'R'
        AND creation_tcode EQ p_attr.

    DESCRIBE TABLE lt_text_rawexpos LINES ld_countpos_i.
    MOVE ld_countpos_i TO ld_cpo_c.
    SHIFT ld_cpo_c LEFT DELETING LEADING ' '.

    LOOP AT lt_text_rawexpos INTO ls_text_rawexpos.
      IF sy-tabix > 3000.
        DELETE TABLE lt_text_rawexpos FROM ls_text_rawexpos.
      ENDIF.
    ENDLOOP.

    LOOP AT lt_text_rawexpos INTO ls_text_rawexpos.
      DATA: ld_expoid LIKE ls_text_rawexpos-exposure_id.
      MOVE ls_text_rawexpos-exposure_id TO ld_expoid.
      SHIFT ld_expoid LEFT DELETING LEADING '0'.
      CONCATENATE 'Releasing raw expo ID' ld_expoid
             INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.
      CALL FUNCTION 'BAPI_TEX_EXPOSURE_STARTRELEASE'
        EXPORTING
          rawexposureid     = ls_text_rawexpos-exposure_id
*         EXTERNALDOCNUMBER = ' '
*         EXPOSUREORIGIN    = ' '
*         LOGSYS            = ' '
        TABLES
          return            = lt_tab_return.
      " BREAK-POINT.
      LOOP AT lt_tab_return INTO ls_return.
        ls_message_out-msgty           = ls_return-type.
        ls_message_out-msgid           = ls_return-id.
        ls_message_out-msgno           = ls_return-number.
        ls_message_out-msgv1           = ls_return-message_v1.
        ls_message_out-msgv2           = ls_return-message_v2.
        ls_message_out-msgv3           = ls_return-message_v3.
        ls_message_out-msgv4           = ls_return-message_v4.
        APPEND ls_message_out TO lt_message_out.
        IF ls_return-type EQ 'E'.
          ld_any_error = 'X'.
        ENDIF.
        CLEAR ls_message_out.
      ENDLOOP.
      REFRESH lt_tab_return.
    ENDLOOP.

*     If no errors at all Save all, if errors save none
    IF ld_any_error NE 'X' OR ld_any_error EQ 'X'.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = 'BAPI-Commit: Writing releases to database...'.
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait = 'X'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgno  = '013'.
**      ELSE.
**        ROLLBACK WORK.
**        ls_message_out-msgty  = msgty_e.
**        ls_message_out-msgid  = 'ZTR'.
**        ls_message_out-msgno  = '014'.
    ENDIF.
    APPEND ls_message_out TO lt_message_out.


  ENDFORM.                    "release_unreleased

















*&---------------------------------------------------------------------*
*&      Form  settle_deals
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM settle_deals.
    DATA:
        lt_bapi_return LIKE STANDARD TABLE OF bapiret2,
        ls_bapi_return LIKE LINE OF lt_bapi_return
        .
    REFRESH: lt_vtbfha, lt_vtbfhazu, lt_bapi_return.
    CLEAR:   ls_bapi_return.

    CLEAR ls_message_out.
    ls_message_out-msgty           =  msgty_x.
    ls_message_out-msgid           = 'ZTR'.
    ls_message_out-msgno           = '024'.
    ls_message_out-msgv1           = so_date0-low.
    APPEND ls_message_out TO lt_message_out.
    CLEAR ls_message_out.


    SELECT * FROM vtbfhazu INTO TABLE lt_vtbfhazu
      WHERE dcrdat  IN so_date0
        AND rfha    IN so_rfha
        AND bukrs   IN so_chbu
        AND nordext IN so_nord.
    IF sy-subrc EQ 0.
      LOOP AT lt_vtbfhazu INTO ls_vtbfhazu.
        SELECT SINGLE * FROM vtbfha INTO ls_vtbfha
          WHERE rfha   EQ ls_vtbfhazu-rfha
            AND bukrs  EQ ls_vtbfhazu-bukrs
            AND dcrdat  IN so_date0
            AND saktiv NE 3
           .
        IF sy-subrc EQ 0.
          DATA ld_rfha LIKE ls_vtbfha-rfha.
          IF ls_vtbfha-rfha NE ld_rfha.
            APPEND ls_vtbfha TO lt_vtbfha.
            MOVE ls_vtbfha-rfha TO ld_rfha.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDIF.

    "break-point.
    IF lt_vtbfha IS INITIAL.
      " Message !!
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgno  = '000'.
      ls_message_out-msgv1  = 'No external deals found for settlement >> from upload date:'.
      ls_message_out-msgv2  = so_date0-low.
      APPEND ls_message_out TO lt_message_out.
      EXIT.
    ENDIF.

    DATA: ld_prog_mess TYPE text, ld_tabix TYPE i VALUE 0, ld_tabix_c TYPE string,
          ld_count_c TYPE string.
    DESCRIBE TABLE lt_vtbfha LINES ld_count. MOVE ld_count TO ld_count_c.
    LOOP AT lt_vtbfha INTO ls_vtbfha.

*     View Processing Status
      ADD 1 TO ld_tabix. MOVE ld_tabix TO ld_tabix_c.
      CONCATENATE 'Processing Deal' ld_tabix_c 'of' ld_count_c INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.

      CALL FUNCTION 'BAPI_FTR_SETTLE'
        EXPORTING
          companycode = ls_vtbfha-bukrs
          transaction = ls_vtbfha-rfha
          testrun     = p_test
        IMPORTING
          return      = ls_bapi_return.



*     Check message return table for errors
      IF ls_bapi_return IS NOT INITIAL.
        CLEAR ls_message_out.
        ls_message_out-msgty           = ls_bapi_return-type.
        ls_message_out-msgid           = ls_bapi_return-id.
        ls_message_out-msgno           = ls_bapi_return-number.
        ls_message_out-msgv1           = ls_bapi_return-message_v1.
        ls_message_out-msgv2           = ls_bapi_return-message_v2.
        APPEND ls_message_out TO lt_message_out.
        IF ls_return-type EQ 'E'.
          ld_error_flag = 'X'.
        ENDIF.
        CLEAR ls_bapi_return.

        CLEAR: ls_message_out.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgty  = msgty_e.
        ls_message_out-msgno  = '023'.
        ls_message_out-msgv1  = ls_vtbfha-rfha.
        ls_message_out-msgv2  = ls_vtbfha-bukrs.
        ls_message_out-msgv3  = 'would not be'.
        APPEND ls_message_out TO lt_message_out.
        " no errors
      ELSE.
        CLEAR: ls_message_out.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgno  = '022'.
        ls_message_out-msgv1  = ls_vtbfha-rfha.
        ls_message_out-msgv2  = ls_vtbfha-bukrs.
        IF p_test EQ 'X'.
          ls_message_out-msgv3  = '(TEST RUN)'.
        ENDIF.
        APPEND ls_message_out TO lt_message_out.

      ENDIF.

      IF ld_error_flag NE 'X' AND p_test NE 'X'.
        CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
          EXPORTING
            wait = 'X'.
      ELSEIF ld_error_flag EQ 'X' AND p_test NE 'X'.
        CLEAR: ls_message_out.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgty  = msgty_e.
        ls_message_out-msgno  = '023'.
        ls_message_out-msgv1  = ls_vtbfha-rfha.
        ls_message_out-msgv2  = ls_vtbfha-bukrs.
        ls_message_out-msgv3  = 'has not been'.
        APPEND ls_message_out TO lt_message_out.
      ENDIF.
    ENDLOOP.



  ENDFORM. " settle_deals




*&---------------------------------------------------------------------*
*&      Form  show_settled_deals
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM show_settled_deals.
    DATA:
        ld_alv_title     TYPE lvc_title,
        lt_fieldcat      TYPE TABLE OF slis_fieldcat_alv,
        ls_fieldcat      LIKE LINE OF lt_fieldcat,
        ls_alv_layout    TYPE slis_layout_alv,
        ld_variant       LIKE	disvariant,
        ld_fieldnum(2) TYPE n VALUE 0.

    ls_alv_layout-zebra = 'X'.
    ld_variant-report = sy-repid.

    IF p_sett EQ 'X'.
      ld_variant-variant = '/SETTLEMENT'.
      ld_alv_title = 'Settled deals'.
      IF p_test EQ 'X'.
        ld_alv_title = 'Deals to be settled (TESTRUN)'.
      ENDIF.
    ELSEIF p_revs EQ 'X'.
      ld_variant-variant = '/SETTLEMENT'.
      ld_alv_title = 'Reversed securities deals'.
      IF p_test EQ 'X'.
        ld_alv_title = 'Securities deals to be reversed (TESTRUN)'.
      ENDIF.
    ELSEIF p_revf EQ 'X'.
      ld_variant-variant = '/SETTLEMENT'.
      ld_alv_title = 'Reversed FX deals'.
      IF p_test EQ 'X'.
        ld_alv_title = 'FX deals to be reversed (TESTRUN)'.
      ENDIF.
    ENDIF.

    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
      EXPORTING
        i_callback_program      = sy-repid
        i_callback_user_command = 'DEALVIEW'      " Referenziert auf FORM speichern. Muss gross geschrieben sein.
        i_grid_title            = ld_alv_title
        is_layout               = ls_alv_layout
        is_variant              = ld_variant
        i_structure_name        = 'VTBFHA'
        i_save                  = 'A'
      TABLES
        t_outtab                = lt_vtbfha.
  ENDFORM.                    "show_settled_deals





*&---------------------------------------------------------------------*
*&      Form  reverse_fx_deals
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM reverse_fx_deals.
    DATA:
        lt_bapi_return LIKE STANDARD TABLE OF bapiret2,
        ls_bapi_return LIKE LINE OF lt_bapi_return
        .
    REFRESH: lt_vtbfha, lt_vtbfhazu, lt_bapi_return.
    CLEAR:   ls_bapi_return.

    CLEAR ls_message_out.
    ls_message_out-msgty           =  msgty_x.
    ls_message_out-msgid           = 'ZTR'.
    ls_message_out-msgno           = '025'.
    ls_message_out-msgv1           = so_date0-low.
    APPEND ls_message_out TO lt_message_out.
    CLEAR ls_message_out.


    SELECT * FROM vtbfhazu INTO TABLE lt_vtbfhazu
      WHERE dcrdat  IN so_date0
        AND rfha    IN so_rfha
        AND bukrs   IN so_chbu
        AND nordext IN so_nord.

    IF sy-subrc EQ 0.
      LOOP AT lt_vtbfhazu INTO ls_vtbfhazu.
        SELECT SINGLE * FROM vtbfha INTO ls_vtbfha
          WHERE rfha   EQ ls_vtbfhazu-rfha
            AND bukrs  EQ ls_vtbfhazu-bukrs
            AND dcrdat  IN so_date0
            AND saktiv NE 3
            AND (
                   rantyp EQ '4' OR
                   rantyp EQ '5' OR
                   rantyp EQ '6'
                )
           .
        IF sy-subrc EQ 0.
          DATA ld_rfha LIKE ls_vtbfha-rfha.
          IF ls_vtbfha-rfha NE ld_rfha.
            APPEND ls_vtbfha TO lt_vtbfha.
            MOVE ls_vtbfha-rfha TO ld_rfha.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDIF.

    IF lt_vtbfha IS INITIAL.
      " Message !!
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgno  = '000'.
      ls_message_out-msgv1  = 'No deals found for reversal >> from upload date:'.
      ls_message_out-msgv2  = so_date0-low.
      APPEND ls_message_out TO lt_message_out.
      EXIT.
    ENDIF.

    DATA: ld_prog_mess TYPE text, ld_tabix TYPE i VALUE 0, ld_tabix_c TYPE string,
          ld_count_c TYPE string.
    DESCRIBE TABLE lt_vtbfha LINES ld_count. MOVE ld_count TO ld_count_c.
    LOOP AT lt_vtbfha INTO ls_vtbfha.

*     View Processing Status
      ADD 1 TO ld_tabix. MOVE ld_tabix TO ld_tabix_c.
      CONCATENATE 'Processing Deal' ld_tabix_c 'of' ld_count_c INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.

      DATA: ld_sfgzustt LIKE vtbfhazu-sfgzustt.
      CLEAR: ld_sfgzustt.
      SELECT SINGLE sfgzustt FROM vtbfhazu INTO ld_sfgzustt
        WHERE bukrs EQ ls_vtbfha-bukrs
          AND rfha  EQ ls_vtbfha-rfha
          AND saktiv EQ 0.


      CALL FUNCTION 'BAPI_FTR_FXT_REVERSE'
        EXPORTING
          companycode                = ls_vtbfha-bukrs
          financialtransaction       = ls_vtbfha-rfha
          reversalreason             = p_reas2
                                                                                                                                                                         " ACTIVITYCAT                     =
          testrun                    = p_test
        IMPORTING
          returnfinancialtransaction = ls_vtbfha-rfha
          returncompanycode          = ls_vtbfha-bukrs
        TABLES
          return                     = lt_bapi_return.




*     Check message return table for errors
      IF lt_bapi_return IS NOT INITIAL.
        LOOP AT lt_bapi_return INTO ls_bapi_return.
          CLEAR ls_message_out.
          ls_message_out-msgty           = ls_bapi_return-type.
          ls_message_out-msgid           = ls_bapi_return-id.
          ls_message_out-msgno           = ls_bapi_return-number.
          ls_message_out-msgv1           = ls_bapi_return-message_v1.
          ls_message_out-msgv2           = ls_bapi_return-message_v2.
          ls_message_out-msgv3           = ls_bapi_return-message_v3.
          ls_message_out-msgv4           = ls_bapi_return-message_v4.
          APPEND ls_message_out TO lt_message_out.
          IF ls_bapi_return-type EQ 'E'.
            ld_error_flag = 'X'.
          ENDIF.
          CLEAR ls_bapi_return.
        ENDLOOP.
        CLEAR: ls_message_out.
        IF ld_error_flag EQ 'X'.
          "break-point.
          ls_message_out-msgid  = 'ZTR'.
          ls_message_out-msgty  = msgty_e.
          ls_message_out-msgno  = '027'.
          ls_message_out-msgv1  = ls_vtbfha-rfha.
          ls_message_out-msgv2  = ls_vtbfha-bukrs.
          IF p_test EQ 'X'.
            ls_message_out-msgv3  = 'would not be'.
          ELSE.
            ls_message_out-msgv3  = 'has not been'.
          ENDIF.
          APPEND ls_message_out TO lt_message_out.
        ELSE.
          CLEAR: ls_message_out.
          ls_message_out-msgid  = 'ZTR'.
          ls_message_out-msgty  = msgty_i.
          ls_message_out-msgno  = '026'.
          ls_message_out-msgv1  = ls_vtbfha-rfha.
          ls_message_out-msgv2  = ls_vtbfha-bukrs.
          IF ld_sfgzustt EQ '0020'.
            ls_message_out-msgv3  = 'CONTRACT'.
          ELSEIF ld_sfgzustt EQ '0030'.
            ls_message_out-msgv3  = 'CONTRACT SETTLEMENT'.
          ENDIF.
          IF p_test EQ 'X'.
            ls_message_out-msgv4  = '(TEST RUN)'.
          ENDIF.
          APPEND ls_message_out TO lt_message_out.
        ENDIF.
        " no errors
      ELSE.
        CLEAR: ls_message_out.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgno  = '026'.
        ls_message_out-msgv1  = ls_vtbfha-rfha.
        ls_message_out-msgv2  = ls_vtbfha-bukrs.
        IF ld_sfgzustt EQ '0020'.
          ls_message_out-msgv3  = 'CONTRACT'.
        ELSEIF ld_sfgzustt EQ '0030'.
          ls_message_out-msgv3  = 'CONTRACT SETTLEMENT'.
        ENDIF.
        IF p_test EQ 'X'.
          ls_message_out-msgv4  = '(TEST RUN)'.
        ENDIF.
        APPEND ls_message_out TO lt_message_out.

      ENDIF.

      IF ld_error_flag NE 'X' AND p_test NE 'X'.
        CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
          EXPORTING
            wait = 'X'.
      ELSEIF ld_error_flag EQ 'X' AND p_test NE 'X'.
        ld_error_flag = ''.
      ENDIF.
    ENDLOOP.



  ENDFORM. " reverse_deals






*&---------------------------------------------------------------------*
*&      Form  reverse_security_deals
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM reverse_security_deals.
    DATA:
        lt_bapi_return LIKE STANDARD TABLE OF bapiret2,
        ls_bapi_return LIKE LINE OF lt_bapi_return
        .
    REFRESH: lt_vtbfha, lt_vtbfhazu, lt_bapi_return.
    CLEAR:   ls_bapi_return.

    CLEAR ls_message_out.
    ls_message_out-msgty           =  msgty_x.
    ls_message_out-msgid           = 'ZTR'.
    ls_message_out-msgno           = '025'.
    ls_message_out-msgv1           = so_date0-low.
    APPEND ls_message_out TO lt_message_out.
    CLEAR ls_message_out.


    SELECT * FROM vtbfhazu INTO TABLE lt_vtbfhazu
      WHERE dcrdat  IN so_date0
        AND rfha    IN so_rfha
        AND bukrs   IN so_chbu
        AND nordext IN so_nord.

    IF sy-subrc EQ 0.
      LOOP AT lt_vtbfhazu INTO ls_vtbfhazu.
        SELECT SINGLE * FROM vtbfha INTO ls_vtbfha
          WHERE rfha   EQ ls_vtbfhazu-rfha
            AND bukrs  EQ ls_vtbfhazu-bukrs
            AND dcrdat IN so_date0
            AND saktiv NE 3
            AND rantyp EQ '6'.
        IF sy-subrc EQ 0.
          DATA ld_rfha LIKE ls_vtbfha-rfha.
          IF ls_vtbfha-rfha NE ld_rfha.
            APPEND ls_vtbfha TO lt_vtbfha.
            MOVE ls_vtbfha-rfha TO ld_rfha.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDIF.

    IF lt_vtbfha IS INITIAL.
      " Message !!
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgno  = '000'.
      ls_message_out-msgv1  = 'No deals found for reversal >> from upload date:'.
      ls_message_out-msgv2  = so_date0-low.
      APPEND ls_message_out TO lt_message_out.
      EXIT.
    ENDIF.

    DATA: ld_prog_mess TYPE text, ld_tabix TYPE i VALUE 0, ld_tabix_c TYPE string,
          ld_count_c TYPE string.
    DESCRIBE TABLE lt_vtbfha LINES ld_count. MOVE ld_count TO ld_count_c.
    LOOP AT lt_vtbfha INTO ls_vtbfha.

*     View Processing Status
      ADD 1 TO ld_tabix. MOVE ld_tabix TO ld_tabix_c.
      CONCATENATE 'Processing Deal' ld_tabix_c 'of' ld_count_c INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.

      DATA: ld_sfgzustt LIKE vtbfhazu-sfgzustt.
      CLEAR: ld_sfgzustt.
      SELECT SINGLE sfgzustt FROM vtbfhazu INTO ld_sfgzustt
        WHERE bukrs EQ ls_vtbfha-bukrs
          AND rfha  EQ ls_vtbfha-rfha
          AND saktiv EQ 0.

      CALL FUNCTION 'BAPI_FTR_FUTURE_REVERSE'
        EXPORTING
          companycode                = ls_vtbfha-bukrs
          financialtransaction       = ls_vtbfha-rfha
          reversalreason             = p_reas3
*         ACTIVITYCAT                =
          testrun                    = p_test
        IMPORTING
          returnfinancialtransaction = ls_vtbfha-rfha
          returncompanycode          = ls_vtbfha-bukrs
        TABLES
          return                     = lt_bapi_return.


*     Check message return table for errors
      IF lt_bapi_return IS NOT INITIAL.
        LOOP AT lt_bapi_return INTO ls_bapi_return.
          CLEAR ls_message_out.
          ls_message_out-msgty           = ls_bapi_return-type.
          ls_message_out-msgid           = ls_bapi_return-id.
          ls_message_out-msgno           = ls_bapi_return-number.
          ls_message_out-msgv1           = ls_bapi_return-message_v1.
          ls_message_out-msgv2           = ls_bapi_return-message_v2.
          ls_message_out-msgv3           = ls_bapi_return-message_v3.
          ls_message_out-msgv4           = ls_bapi_return-message_v4.
          APPEND ls_message_out TO lt_message_out.
          IF ls_return-type EQ 'E'.
            ld_error_flag = 'X'.
          ENDIF.
          CLEAR ls_bapi_return.
        ENDLOOP.
        CLEAR: ls_message_out.
        IF ld_error_flag EQ 'X'.
          " break-point.
          ls_message_out-msgid  = 'ZTR'.
          ls_message_out-msgty  = msgty_e.
          ls_message_out-msgno  = '027'.
          ls_message_out-msgv1  = ls_vtbfha-rfha.
          ls_message_out-msgv2  = ls_vtbfha-bukrs.
          IF p_test EQ 'X'.
            ls_message_out-msgv3  = 'would not be'.
          ELSE.
            ls_message_out-msgv3  = 'has not been'.
          ENDIF.
          APPEND ls_message_out TO lt_message_out.
        ELSE.
          CLEAR: ls_message_out.
          ls_message_out-msgid  = 'ZTR'.
          ls_message_out-msgty  = msgty_i.
          ls_message_out-msgno  = '026'.
          ls_message_out-msgv1  = ls_vtbfha-rfha.
          ls_message_out-msgv2  = ls_vtbfha-bukrs.
          IF ld_sfgzustt EQ '0020'.
            ls_message_out-msgv3  = 'CONTRACT'.
          ELSEIF ld_sfgzustt EQ '0030'.
            ls_message_out-msgv3  = 'CONTRACT SETTLEMENT'.
          ENDIF.
          IF p_test EQ 'X'.
            ls_message_out-msgv4  = '(TEST RUN)'.
          ENDIF.
          APPEND ls_message_out TO lt_message_out.
        ENDIF.
        " no errors
      ELSE.
        CLEAR: ls_message_out.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgno  = '026'.
        ls_message_out-msgv1  = ls_vtbfha-rfha.
        ls_message_out-msgv2  = ls_vtbfha-bukrs.
        IF ld_sfgzustt EQ '0020'.
          ls_message_out-msgv3  = 'CONTRACT'.
        ELSEIF ld_sfgzustt EQ '0030'.
          ls_message_out-msgv3  = 'CONTRACT SETTLEMENT'.
        ENDIF.
        IF p_test EQ 'X'.
          ls_message_out-msgv4  = '(TEST RUN)'.
        ENDIF.
        APPEND ls_message_out TO lt_message_out.

      ENDIF.

      IF ld_error_flag NE 'X' AND p_test NE 'X'.
        CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
          EXPORTING
            wait = 'X'.
      ELSEIF ld_error_flag EQ 'X' AND p_test NE 'X'.
        ld_error_flag = ''.
      ENDIF.
    ENDLOOP.



  ENDFORM. " reverse_deals






*&---------------------------------------------------------------------*
*&      Form  show_masterdata_result
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM show_masterdata_result.

    DATA:
        ld_alv_title     TYPE lvc_title,
        ld_count         TYPE i VALUE 33,
        ld_countstring   TYPE string,
        ls_alv_layout    TYPE slis_layout_alv,
        lt_vw_vtbfha     TYPE TABLE OF vw_vtbfha,
        ld_variant       LIKE	disvariant,
        ld_fieldnum(2) TYPE n VALUE 0,
        lt_fieldcat TYPE slis_t_fieldcat_alv, " with header line,
        ls_fieldcat LIKE LINE OF lt_fieldcat
**        lt_fieldcat      TYPE lvc_t_fcat,
**        ls_fieldcat      LIKE LINE OF lt_fieldcat
        .

    ls_alv_layout-zebra = 'X'.
    ld_variant-report = sy-repid.
    ld_variant-variant = '/MASTERDATA'.
    CONCATENATE 'Futures Master Data' 'Check' INTO ld_alv_title SEPARATED BY space.


    CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
      EXPORTING
        i_program_name         = sy-repid
*       I_INTERNAL_TABNAME     = 'LT_SECIDS'
        i_structure_name       = 'LS_SECIDS'
*       I_CLIENT_NEVER_DISPLAY = 'X'
*       I_INCLNAME             =
*       I_BYPASSING_BUFFER     =
*       I_BUFFER_ACTIVE        =
      CHANGING
        ct_fieldcat            = lt_fieldcat
      EXCEPTIONS
        inconsistent_interface = 1
        program_error          = 2
        OTHERS                 = 3.

    CLEAR  ls_fieldcat.
    ls_fieldcat-tabname = 'LT_SECIDS'.
    ls_fieldcat-fieldname = 'ID'.
    ls_fieldcat-seltext_l = 'Line'.
    ls_fieldcat-col_pos   = 0.
    ls_fieldcat-key       = 'X'.
    APPEND ls_fieldcat TO lt_fieldcat.
    CLEAR  ls_fieldcat.

    ls_fieldcat-tabname = 'LT_SECIDS'.
    ls_fieldcat-fieldname = 'RANL'.
    ls_fieldcat-seltext_l = 'MASTER'.
    ls_fieldcat-col_pos   = 1.
    APPEND ls_fieldcat TO lt_fieldcat.
    CLEAR  ls_fieldcat.

    ls_fieldcat-tabname = 'LT_SECIDS'.
    ls_fieldcat-fieldname = 'EXISTS'.
    ls_fieldcat-seltext_l = 'Exists?'.
    ls_fieldcat-col_pos   = 2.
    APPEND ls_fieldcat TO lt_fieldcat.
    CLEAR  ls_fieldcat.


    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
      EXPORTING
        i_callback_program      = sy-repid
        i_callback_user_command = 'MASTERDATA'      " Referenziert auf FORM speichern. Muss gross geschrieben sein.
        i_grid_title            = ld_alv_title
        is_layout               = ls_alv_layout
        is_variant              = ld_variant
                                                                                                                                " I_STRUCTURE_NAME                  = 'LS_SECIDS'
        it_fieldcat             = lt_fieldcat
        i_save                  = 'A'
      TABLES
        t_outtab                = lt_secids.



  ENDFORM.                    "show_masterdata_result

*&---------------------------------------------------------------------*
*&      Form  masterdata
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->UCOMM      text
*      -->P_SELFIELD text
*----------------------------------------------------------------------*
  FORM masterdata USING ucomm p_selfield.
    DATA: ls_selfield TYPE slis_selfield.
    MOVE p_selfield TO ls_selfield.

    IF p_debug EQ 'X'.
      BREAK-POINT.
    ENDIF.

    READ TABLE lt_secids INDEX ls_selfield-tabindex INTO ls_secids.
    SET PARAMETER ID 'RAN' FIELD ls_secids-ranl.

    CALL TRANSACTION 'FWZZ'.


  ENDFORM.                    "masterdata



*&---------------------------------------------------------------------*
*&      Form  check_upload_data
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM check_upload_data.
    DATA:
        ld_alv_title     TYPE lvc_title,
        ld_count         TYPE i VALUE 33,
        ld_countstring   TYPE string,
        ls_alv_layout    TYPE slis_layout_alv,
        lt_vw_vtbfha     TYPE TABLE OF vw_vtbfha,
        ld_variant       LIKE	disvariant,
        ld_fieldnum(2) TYPE n VALUE 0.


    SELECT *  FROM vw_vtbfha INTO TABLE lt_deals
      WHERE dcrdat_vtbfha IN so_date0
        AND saktiv_vtbfhazu EQ 0
        AND rfha    IN so_rfha
        AND bukrs   IN so_chbu
        AND nordext IN so_nord
        AND rfhazb EQ 1
        AND dfaell EQ '00000000'
        " AND ( SFHAZBA EQ 'LONG' OR SFHAZBA EQ 'SHRT' )
**       and v1~SAKTIV_VTBFHA   = '0'                    " 0 = Current Transaction Activity
**       and  ( v1~SFGZUSTT     = '20'                   " Transaction Activity - 20=Contract
**           or v1~SFGZUSTT     = '30' )                 " Transaction Activity - 30=Contract Settlement
**       " and v1~rfhazu          = '0001'                 " Number of Activity (just pick one)
**       " and t1~settlement_acc  = 'HEDGE'
      .


****    SELECT * FROM VTBFHAZU INTO TABLE lt_vtbfhazu
****      WHERE DCRDAT EQ p_date0
****        AND NORDEXT EQ 'TXT-UPLOAD'.
****    IF sy-subrc EQ 0.
****      LOOP AT lt_vtbfhazu INTO ls_vtbfhazu.
****        SELECT SINGLE * FROM vtbfha INTO ls_vtbfha
****          WHERE rfha   EQ ls_vtbfhazu-rfha
****            AND bukrs  EQ ls_vtbfhazu-bukrs.
****        APPEND ls_vtbfha TO lt_vtbfha.
****      ENDLOOP.
****    ENDIF.

    ls_alv_layout-zebra = 'X'.
    ld_variant-report = sy-repid.
    ld_variant-variant = '/STANDARD'.
    CONCATENATE so_date0-low+6(2) '.'  so_date0-low+4(2) '.' so_date0-low+0(4) INTO ld_alv_title.
    CONCATENATE 'Uploaded deals from' ld_alv_title INTO ld_alv_title SEPARATED BY space.
    IF so_date0-high IS NOT INITIAL.
      DATA: ld_alv_title2 LIKE ld_alv_title.
      CONCATENATE so_date0-high+6(2) '.'  so_date0-high+4(2) '.' so_date0-high+0(4)
        INTO ld_alv_title2.
      CONCATENATE ld_alv_title 'to' ld_alv_title2 INTO ld_alv_title SEPARATED BY space.
    ENDIF.

    DATA: lt_fieldcat TYPE slis_t_fieldcat_alv, " with header line,
          ls_fieldcat LIKE LINE OF lt_fieldcat
**        lt_fieldcat      TYPE lvc_t_fcat,
**        ls_fieldcat      LIKE LINE OF lt_fieldcat
          .
    CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
      EXPORTING
        i_program_name         = sy-repid
        i_internal_tabname     = 'LT_DEALS'
        i_structure_name       = 'LST_DEALS'
*       I_CLIENT_NEVER_DISPLAY = 'X'
*       I_INCLNAME             =
*       I_BYPASSING_BUFFER     =
*       I_BUFFER_ACTIVE        =
      CHANGING
        ct_fieldcat            = lt_fieldcat
      EXCEPTIONS
        inconsistent_interface = 1
        program_error          = 2
        OTHERS                 = 3.



    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
      EXPORTING
        i_callback_program      = sy-repid
        i_callback_user_command = 'DEALVIEW'      " Referenziert auf FORM speichern. Muss gross geschrieben sein.
        i_grid_title            = ld_alv_title
        is_layout               = ls_alv_layout
        is_variant              = ld_variant
        i_structure_name        = 'VW_VTBFHA'
        i_save                  = 'A'
      TABLES
        t_outtab                = lt_deals.



  ENDFORM. "  check_upload_data



*&---------------------------------------------------------------------*
*&      Form  DEALVIEW
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->UCOMM      text
*      -->P_SELFIELD text
*----------------------------------------------------------------------*
  FORM dealview USING ucomm p_selfield.
    DATA: ls_selfield TYPE slis_selfield.
    MOVE p_selfield TO ls_selfield.

    IF p_debug EQ 'X'.
      BREAK-POINT.
    ENDIF.

    SET PARAMETER ID: 'FAN' FIELD space,
                      'BUK' FIELD space.

    READ TABLE lt_deals INDEX ls_selfield-tabindex INTO ls_deals.
    SHIFT ls_deals-rfha LEFT DELETING LEADING '0'.
    DATA: ld_rfha TYPE tb_rfha.
    MOVE ls_deals-rfha TO ld_rfha.
    SET PARAMETER ID: 'BUK' FIELD ls_deals-bukrs,
                      'FAN' FIELD ld_rfha.

    CALL TRANSACTION 'FTR_EDIT' AND SKIP FIRST SCREEN. " 'TI5CN'. " AND SKIP FIRST SCREEN.


  ENDFORM. " dealview



*&---------------------------------------------------------------------*
*&      Form  add_flow
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
  FORM add_flow.
    DATA: ls_additional_flow TYPE bapi_ftr_addflow_create,
          ld_flow_key TYPE  bapi_ftr_addflow_detail-flow_key,
          lt_bapi_return LIKE STANDARD TABLE OF bapiret2,
          ls_bapi_return LIKE LINE OF lt_bapi_return.
    REFRESH: lt_tab_return.
    CLEAR: ls_return, ls_additional_flow.

    REFRESH: lt_vtbfha, lt_vtbfhazu, lt_bapi_return.
    CLEAR:   ls_bapi_return.

    CLEAR ls_message_out.
    ls_message_out-msgty           =  msgty_x.
    ls_message_out-msgid           = 'ZTR'.
    ls_message_out-msgno           = '042'.
    ls_message_out-msgv1           = p_ftyp.
    ls_message_out-msgv2           = ld_fc.
    ls_message_out-msgv3           = ld_cc.
    APPEND ls_message_out TO lt_message_out.
    CLEAR ls_message_out.


    SELECT * FROM vtbfhazu INTO TABLE lt_vtbfhazu
      WHERE dcrdat  IN so_date0
        AND rfha    IN so_rfha
        AND bukrs   IN so_chbu
        AND nordext IN so_nord.
    IF sy-subrc EQ 0.
      LOOP AT lt_vtbfhazu INTO ls_vtbfhazu.
        SELECT SINGLE * FROM vtbfha INTO ls_vtbfha
          WHERE rfha   EQ ls_vtbfhazu-rfha
            AND bukrs  EQ ls_vtbfhazu-bukrs
            AND dcrdat  IN so_date0
            AND saktiv NE 3
           .
        IF sy-subrc EQ 0.
          DATA ld_rfha LIKE ls_vtbfha-rfha.
          IF ls_vtbfha-rfha NE ld_rfha.
            APPEND ls_vtbfha TO lt_vtbfha.
            MOVE ls_vtbfha-rfha TO ld_rfha.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDIF.

    "break-point.
    IF lt_vtbfha IS INITIAL.
      " Message !!
      ls_message_out-msgid  = 'ZTR'.
      ls_message_out-msgty  = msgty_i.
      ls_message_out-msgno  = '000'.
      ls_message_out-msgv1  = 'No deals found to add flow >> from upload date:'.
      ls_message_out-msgv2  = so_date0-low.
      APPEND ls_message_out TO lt_message_out.
      EXIT.
    ENDIF.

    DATA: ld_prog_mess TYPE text, ld_tabix TYPE i VALUE 0, ld_tabix_c TYPE string,
          ld_count_c TYPE string.
    DESCRIBE TABLE lt_vtbfha LINES ld_count. MOVE ld_count TO ld_count_c.



*    Add flow to each selected deal
*   ---------------------------------
    LOOP AT lt_vtbfha INTO ls_vtbfha.

*     View Processing Status
      ADD 1 TO ld_tabix. MOVE ld_tabix TO ld_tabix_c.
      CONCATENATE 'Processing Deal' ld_tabix_c 'of' ld_count_c INTO ld_prog_mess SEPARATED BY space.
      CALL FUNCTION 'TB_PROGRESS_INDICATOR'
        EXPORTING
          text = ld_prog_mess.

      MOVE ls_vtbfha-bukrs TO ld_bukrs.
      MOVE ls_vtbfha-rfha TO ld_transaction.
      MOVE p_ftyp TO ls_additional_flow-flow_type. "
      MOVE p_sign TO ls_additional_flow-flow_sign.
      MOVE ls_vtbfha-dcrdat TO ls_additional_flow-payment_date.

      SELECT SINGLE wzbetr INTO ls_additional_flow-payment_cur FROM vtbfhapo
        WHERE bukrs  EQ ld_bukrs
          AND rfha   EQ ld_transaction
          AND rfhazb EQ '0001'
          .
      MOVE ls_additional_flow-payment_cur TO ls_additional_flow-payment_cur_iso.

      SELECT SINGLE bzbetr INTO ls_additional_flow-payment_amount
        FROM vtbfhapo
        WHERE bukrs  EQ ld_bukrs
          AND rfha   EQ ld_transaction
          AND rfhazb EQ '0001'
          .
      MULTIPLY ls_additional_flow-payment_amount BY p_perc.
      DIVIDE   ls_additional_flow-payment_amount BY 100.

      .
      "MOVE ls_fut_raw-field24 TO ls_additional_flow-PAYMENT_AMOUNT.
      " SHIFT ld_transaction LEFT DELETING LEADING '0'.

      "BREAK-POINT.
      CALL FUNCTION 'BAPI_FTR_ADDFLOW_CREATE'
        EXPORTING
          companycodein          = ld_bukrs
          financialtransactionin = ld_transaction
          additionalflow         = ls_additional_flow
          testrun                = p_test
                                                                                                                                                                            " SIDE                         = '-'
        IMPORTING
          flowkey                = ld_flow_key
          financialtransaction   = ld_transaction
          companycode            = ld_bukrs
        TABLES
          return                 = lt_tab_return.
      "BREAK-POINT.



*     Check message return table for errors
      DESCRIBE TABLE lt_tab_return LINES ld_count.
      IF ld_count > 0.
        LOOP AT lt_tab_return INTO ls_return.
          CLEAR ls_message_out.
          ls_message_out-msgty           = ls_return-type.
          ls_message_out-msgid           = ls_return-id.
          ls_message_out-msgno           = ls_return-number.
          ls_message_out-msgv1           = ls_return-message_v1.
          ls_message_out-msgv2           = ls_return-message_v2.
          ls_message_out-msgv3           = ls_return-message_v3.
          ls_message_out-msgv4           = ls_return-message_v4.
          " APPEND ls_message_out TO lt_message_out.
          IF ls_return-type EQ 'E'.
            ld_error_flag = 'X'.
            ld_flow_error = 'X'.
          ENDIF.
        ENDLOOP.
      ENDIF.


      DATA: ld_amount TYPE string.
      CLEAR: ls_message_out.
      " no errors for THIS deal
      IF ld_flow_error NE 'X'.
        MOVE ls_additional_flow-payment_amount TO ld_amount.
        SHIFT ld_amount LEFT DELETING LEADING ' '.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgno  = '035'.
        ls_message_out-msgv1  = ld_bukrs.
        ls_message_out-msgv2  = ld_transaction.
        CONCATENATE ld_fc 'of' ld_amount
          INTO ls_message_out-msgv3
          SEPARATED BY space.
        ls_message_out-msgv4  = ls_additional_flow-payment_cur.
        REPLACE ALL OCCURRENCES OF '.00' IN ls_message_out-msgv3 WITH '.'.
        APPEND ls_message_out TO lt_message_out.
*        break-point.
        REFRESH: lt_tab_return.
        CLEAR: ld_count, ls_additional_flow .
      ELSE.
        MOVE ls_additional_flow-payment_amount TO ld_amount.
        SHIFT ld_amount LEFT DELETING LEADING ' '.
        ls_message_out-msgid  = 'ZTR'.
        ls_message_out-msgty  = msgty_e.
        ls_message_out-msgno  = '035'.
        ls_message_out-msgv1  = ld_bukrs.
        ls_message_out-msgv2  = ld_transaction.
        CONCATENATE ld_fc 'of' ld_amount 'NOT'
          INTO ls_message_out-msgv3
          SEPARATED BY space.
        ls_message_out-msgv4  = ls_additional_flow-payment_cur.
        REPLACE ALL OCCURRENCES OF '.00' IN ls_message_out-msgv3 WITH '.'.
        APPEND ls_message_out TO lt_message_out.
*        break-point.
        REFRESH: lt_tab_return.
        CLEAR: ld_count, ls_additional_flow .
      ENDIF.
      CLEAR: ld_flow_error.

    ENDLOOP.

**    LOOP AT lt_message_out INTO ls_message_out
**      WHERE msgty EQ 'E'.
**    ENDLOOP.
**    IF sy-subrc NE 0 AND p_test NE 'X'.
**      COMMIT WORK.
****      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
****        EXPORTING
****          wait = 'X'.
**    ELSE.
**      ROLLBACK WORK.
**    ENDIF.

*   Record messages for TESTRUN.
    CLEAR: ls_message_out.
    ls_message_out-msgid  = 'ZTR'.
    ls_message_out-msgv1  = ''.
    IF p_test EQ 'X'.
      IF ld_error_flag EQ 'X'.
        ls_message_out-msgty  = msgty_e.
        ls_message_out-msgno  = '037'.
        APPEND ls_message_out TO lt_message_out.
      ELSE.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgno  = '036'.
        " don't display -> same msg from BAPI...
      ENDIF.
      APPEND ls_message_out TO lt_message_out.
*   COMMIT BAPI when NO test run and NO errors and record messages.
    ELSE.
      IF ld_error_flag NE 'X'.
        ls_message_out-msgty  = msgty_i.
        ls_message_out-msgno  = '038'.
        CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
          EXPORTING
            wait = 'X'.
      ELSE.
        ls_message_out-msgty  = msgty_e.
        ls_message_out-msgno  = '039'.
      ENDIF.
      APPEND ls_message_out TO lt_message_out.
    ENDIF.

    " break-point.
    IF ls_message_out-msgno  EQ '039'.
      ls_message_out-msgno  = '040'.
      APPEND ls_message_out TO lt_message_out.
    ELSEIF ls_message_out-msgno  EQ '038'.
      ls_message_out-msgno  = '041'.
      APPEND ls_message_out TO lt_message_out.

    ENDIF.

  ENDFORM.  " add_flow

*&---------------------------------------------------------------------*
*&      Form  upload_EXPOSURE_EHP7
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM upload_exposure_ehp7 .

    TYPES:  BEGIN OF l_ty_exposure_line,
            external_doc_number TYPE ftr_external_doc_number,
            exposure_origin TYPE  ftr_exposure_origin,
            log_system  TYPE  logsys  ,
            exp_flow_type TYPE  bapi_tex_raw_exposure_header-exp_flow_type,
            transaction_cat TYPE bapi_tex_raw_exposure_header-transaction_cat,
            country TYPE bapi_tex_raw_exposure_header-country,
            country_iso TYPE bapi_tex_raw_exposure_header-country_iso,
            company_code TYPE bapi_tex_raw_exposure_header-company_code,
            attribute_sh01 TYPE bapi_tex_raw_exposure_header-attribute_sh01,
            attribute_sh02 TYPE bapi_tex_raw_exposure_header-attribute_sh02,
            attribute_lh01 TYPE bapi_tex_raw_exposure_header-attribute_lh01,
            attribute_lh02 TYPE bapi_tex_raw_exposure_header-attribute_dh01,
            relevance_date TYPE bapi_tex_raw_exposure_header-relevance_date,
            balance_indicator TYPE bapi_tex_raw_exposure_header-balance_indicator,
            release_state TYPE bapi_tex_raw_exposure_header-release_state,
            ext_item_no TYPE bapi_tex_raw_exp_lineitem-ext_item_no,
            profit_center TYPE bapi_tex_raw_exp_lineitem-profit_center,
            matnr TYPE bapi_tex_raw_exp_lineitem-matnr,
            commodity_id TYPE bapi_tex_raw_exp_lineitem-commodity_id,
            quantity TYPE bapi_tex_raw_exp_lineitem-quantity,
            unit_of_measure TYPE bapi_tex_raw_exp_lineitem-unit_of_measure,
            unit_of_measure_iso TYPE bapi_tex_raw_exp_lineitem-unit_of_measure_iso,
            foreign_amt TYPE bapi_tex_raw_exp_lineitem-foreign_amt,
            foreign_curr TYPE bapi_tex_raw_exp_lineitem-foreign_curr,
            foreign_curr_iso TYPE bapi_tex_raw_exp_lineitem-foreign_curr_iso,
            target_curr TYPE bapi_tex_raw_exp_lineitem-target_curr,
            target_curr_iso TYPE bapi_tex_raw_exp_lineitem-target_curr_iso,
            planning_period TYPE bapi_tex_raw_exp_lineitem-planning_period,
            planning_year TYPE bapi_tex_raw_exp_lineitem-planning_year,
            due_date TYPE bapi_tex_raw_exp_lineitem-due_date,
            attribute_li01 TYPE bapi_tex_raw_exp_lineitem-attribute_li01,
            attribute_li02 TYPE bapi_tex_raw_exp_lineitem-attribute_li02,
            attribute_li03 TYPE bapi_tex_raw_exp_lineitem-attribute_li03,
            attribute_li04 TYPE bapi_tex_raw_exp_lineitem-attribute_li04,
            attribute_mi01 TYPE bapi_tex_raw_exp_lineitem-attribute_mi01,
            attribute_mi02 TYPE bapi_tex_raw_exp_lineitem-attribute_mi02,
            attribute_si01 TYPE bapi_tex_raw_exp_lineitem-attribute_si01,
            attribute_di01 TYPE bapi_tex_raw_exp_lineitem-attribute_di01,
            payment_date TYPE bapi_tex_raw_exp_lineitem-payment_date,
            fix_variable_indicator TYPE bapi_tex_raw_exp_lineitem-fix_variable_indicator,
            plant TYPE bapi_tex_raw_exp_lineitem-plant,
            stge_loc TYPE bapi_tex_raw_exp_lineitem-stge_loc,
            batch TYPE bapi_tex_raw_exp_lineitem-batch,
            mp_exposure_rule TYPE bapi_tex_raw_exp_lineitem-mp_exposure_rule,
            condition_type TYPE bapi_tex_raw_exp_lineitem-condition_type,
            var_price_cat TYPE bapi_tex_raw_exp_lineitem-var_price_cat,
            prc_fixation_status TYPE bapi_tex_raw_exp_lineitem-prc_fixation_status,
            exer_date_earliest TYPE bapi_tex_raw_exp_lineitem-exer_date_earliest,
            exer_date_latest TYPE bapi_tex_raw_exp_lineitem-exer_date_latest,
            tableindex TYPE bapi_tex_raw_exp_prices-tableindex,
            price_date TYPE bapi_tex_raw_exp_prices-price_date,
            commodity_id2 TYPE bapi_tex_raw_exp_prices-commodity_id,
            quotation_source TYPE bapi_tex_raw_exp_prices-quotation_source,
            quotation_type TYPE bapi_tex_raw_exp_prices-quotation_type,
            quotation_time TYPE bapi_tex_raw_exp_prices-quotation_time,
            weightage TYPE bapi_tex_raw_exp_prices-weightage,
            fixed_price TYPE bapi_tex_raw_exp_prices-fixed_price,
            price_currency TYPE bapi_tex_raw_exp_prices-price_currency,
            price_currency_iso TYPE bapi_tex_raw_exp_prices-price_currency_iso,
            price_unit_of_quotation TYPE bapi_tex_raw_exp_prices-price_unit_of_quotation,
            price_unit_of_measure TYPE bapi_tex_raw_exp_prices-price_unit_of_measure,
            price_unit_of_measure_iso TYPE bapi_tex_raw_exp_prices-price_unit_of_measure_iso,
            dcsid TYPE bapi_tex_raw_exp_prices-dcsid,
            mic TYPE bapi_tex_raw_exp_prices-mic,
            price_type TYPE bapi_tex_raw_exp_prices-price_type,
            price_time TYPE bapi_tex_raw_exp_prices-price_time,
            time_to_maturity TYPE bapi_tex_raw_exp_prices-time_to_maturity,
            keydate TYPE bapi_tex_raw_exp_prices-keydate,
            fixing_status TYPE bapi_tex_raw_exp_prices-fixing_status,
            tableindex2 TYPE bapi_tex_raw_exp_dly_data-tableindex,
            delivery_date TYPE bapi_tex_raw_exp_dly_data-delivery_date,
            delivery_quantity TYPE bapi_tex_raw_exp_dly_data-delivery_quantity,
            delivery_percent TYPE bapi_tex_raw_exp_dly_data-delivery_percent,
            delivery_status TYPE bapi_tex_raw_exp_dly_data-delivery_status,
          END OF l_ty_exposure_line.

  DATA: ld_exposure_id TYPE bapi5990-exposure_id,
        ls_exposure_header TYPE bapi_tex_raw_exposure_header,
        ls_exposure_headerx TYPE bapi_tex_raw_exposure_headerx,
        lt_exposure_line_item TYPE TABLE OF bapi_tex_raw_exp_lineitem,
        ls_exposure_line_item TYPE bapi_tex_raw_exp_lineitem,
        ls_exposure_line_itemx TYPE bapi_tex_raw_exp_lineitemx,
        lt_exposure_line_itemx TYPE TABLE OF bapi_tex_raw_exp_lineitemx,
        lt_exposure_prices TYPE TABLE OF bapi_tex_raw_exp_prices,
        ls_exposure_prices TYPE bapi_tex_raw_exp_prices,
        ls_exposure_pricesx TYPE bapi_tex_raw_exp_pricesx,
        lt_exposure_pricesx TYPE TABLE OF bapi_tex_raw_exp_pricesx,
        lt_exposure_delivery_data TYPE TABLE OF bapi_tex_raw_exp_dly_data,
        ls_exposure_delivery_data TYPE bapi_tex_raw_exp_dly_data,
        lt_return TYPE TABLE OF bapiret2,
        ls_return_line TYPE bapiret2,
        ld_tabix(6),
        vf_index TYPE i,
        ls_raw_exposure TYPE l_ty_exposure_line,
        lt_raw_exposure TYPE TABLE OF l_ty_exposure_line,
        ld_external_doc_number TYPE bapi5990-external_doc_number.

  DATA: ld_count TYPE i value 0,
        ld_success TYPE c LENGTH 1 VALUE ' '.

* Read Excel File
  PERFORM read_file
              USING
                 'EXPOSURES-DATA'
                 p_fnam6.

*   Loop at table lt_intern (row, column, value) read from Excel file to build raw exposure table
  IF sy-subrc NE 2.
    ld_tabix = 0.
    LOOP AT lt_intern INTO ls_intern.
      ADD 1 TO ld_tabix.

      MOVE ls_intern-col TO vf_index.

      ASSIGN COMPONENT vf_index OF STRUCTURE ls_raw_exposure TO <fs>.
      REPLACE ',' IN ls_intern-value WITH '.'.
      MOVE ls_intern-value TO <fs>.
      AT END OF row.
        APPEND ls_raw_exposure TO lt_raw_exposure.
        CLEAR ls_raw_exposure.
      ENDAT.
    ENDLOOP.

*    map raw exposure lines to BAPI structures

    LOOP AT lt_raw_exposure INTO ls_raw_exposure.
      CLEAR: ld_exposure_id,
             ls_exposure_header,
             ls_exposure_line_item,
             lt_exposure_line_item,
             ls_exposure_prices,
             lt_exposure_prices,
             ls_exposure_delivery_data,
             lt_exposure_delivery_data.

      ADD 1 TO ld_count.

      MOVE-CORRESPONDING: ls_raw_exposure TO ls_exposure_header,
                          ls_raw_exposure TO ls_exposure_line_item,
                          ls_raw_exposure TO ls_exposure_prices,
                          ls_raw_exposure TO ls_exposure_delivery_data.
                          .

*      Correct entries that might differ

*      ls_exposure_delivery_data-tableindex = ls_raw_exposure-tableindex2.
      ls_exposure_prices-commodity_id = ls_raw_exposure-commodity_id2.

      ld_external_doc_number = ls_raw_exposure-external_doc_number.

      ls_exposure_prices-weightage  = 100 * ls_exposure_prices-weightage.

      ls_exposure_delivery_data-tableindex = ls_raw_exposure-tableindex2.

      IF ls_raw_exposure-log_system IS INITIAL.
            ls_raw_exposure-log_system = 'T90CLNT090'.
          ENDIF.

*     Check if Exposure already exists
      CALL FUNCTION 'BAPI_TEX_EXPOSURE_GETDETAIL'
         EXPORTING
*           RAWEXPOSUREID              = '288'
           externaldocnumber          = ld_external_doc_number
           exposureorigin             = ls_raw_exposure-exposure_origin
           logsys                     = ls_raw_exposure-log_system
         IMPORTING
*           exposureheader             = ls_exposure_header
           exposureid                 = ld_exposure_id
          TABLES
*           exposurelineitems          = lt_exposure_line_item
           return                     = lt_return
*           exposurelineprices         = lt_exposure_prices
*           exposurelinedly_data       = lt_exposure_delivery_data
                  .

      APPEND: ls_exposure_line_item TO lt_exposure_line_item,
                  ls_exposure_prices TO lt_exposure_prices,
                  ls_exposure_delivery_data TO lt_exposure_delivery_data.
                  .

      IF ld_exposure_id IS INITIAL.
*        New Exposure

             CALL FUNCTION 'BAPI_TEX_EXPOSURE_CREATE'
            EXPORTING
              externaldocnumberin           = ld_external_doc_number
              exposureoriginin              = ls_raw_exposure-exposure_origin
              logsysin                      = ls_raw_exposure-log_system
              exposureheader                = ls_exposure_header
              testrun                       = p_test
           IMPORTING
             exposureid                    = ld_exposure_id
*             RETURNEXTERNALDOCNUMBER       =
*             RETURNEXPOSUREORIGIN          =
*             RETURNLOGSYS                  =
            TABLES
              exposurelineitems             = lt_exposure_line_item
              return                        = lt_return
              exposurelineprices            = lt_exposure_prices
*              exposurelinedly_data          = lt_exposure_delivery_data
                    .


************  Message Log ********************

            ld_success = ' '.
            DESCRIBE TABLE lt_return LINES ld_count.
            IF ld_count > 0.
              LOOP AT lt_return INTO ls_return_line.
                CLEAR ls_message_out.
                ls_message_out-msgty           = ls_return_line-type.
                ls_message_out-msgty           = ls_return_line-type.
                ls_message_out-msgid           = ls_return_line-id.
                ls_message_out-msgno           = ls_return_line-number.
                ls_message_out-msgv1           = ls_return_line-message_v1.
                ls_message_out-msgv2           = ls_return_line-message_v2.
                ls_message_out-msgv3           = ls_return_line-message_v3.
                ls_message_out-msgv4           = ls_return_line-message_v4.


                 IF ls_message_out-msgno EQ '101'.
                    ls_message_out-msgty = 'I'.
                    ls_return_line-type = 'I'.
                 ELSE.
                    APPEND ls_message_out TO lt_message_out.
                 ENDIF.
                 IF ls_return_line-type EQ 'E'.
                    ld_error_flag = 'X'.
                 ENDIF.

                 IF ls_message_out-msgty EQ 'S' AND ls_message_out-msgno EQ '004'.
                   ld_success = 'X'.
                 ENDIF.
              ENDLOOP.

              IF ld_success EQ 'X'.
*               New raw exposure &1 created
                CLEAR ls_message_out.
                ls_message_out-msgty = 'S'.
                ls_message_out-msgno = '056'.
                ls_message_out-msgid = 'FTR_TEX1'.
                ls_message_out-msgv1 = ld_exposure_id.

                APPEND ls_message_out TO lt_message_out.
              ENDIF.
            ENDIF.

        ELSE.
*        Update Exposure

          ls_exposure_headerx-exp_flow_type = 'X'.
          ls_exposure_headerx-transaction_cat = 'X'.
          ls_exposure_headerx-country = 'X'.
          ls_exposure_headerx-country_iso = 'X'.
          ls_exposure_headerx-company_code = 'X'.
          ls_exposure_headerx-attribute_sh01 = 'X'.
          ls_exposure_headerx-attribute_sh02 = 'X'.
          ls_exposure_headerx-attribute_lh01 = 'X'.
          ls_exposure_headerx-attribute_dh01 = 'X'.
          ls_exposure_headerx-relevance_date = 'X'.
          ls_exposure_headerx-balance_indicator = 'X'.

          ls_exposure_line_itemx-ext_item_no = 'X'.
          ls_exposure_line_itemx-profit_center = 'X'.
          ls_exposure_line_itemx-matnr = 'X'.
          ls_exposure_line_itemx-commodity_id = 'X'.
          ls_exposure_line_itemx-quantity = 'X'.
          ls_exposure_line_itemx-unit_of_measure = 'X'.
          ls_exposure_line_itemx-unit_of_measure_iso = 'X'.
          ls_exposure_line_itemx-foreign_amt = 'X'.
          ls_exposure_line_itemx-foreign_curr = 'X'.
          ls_exposure_line_itemx-foreign_curr_iso = 'X'.
          ls_exposure_line_itemx-target_curr = 'X'.
          ls_exposure_line_itemx-target_curr_iso = 'X'.
          ls_exposure_line_itemx-planning_period = 'X'.
          ls_exposure_line_itemx-planning_year = 'X'.
          ls_exposure_line_itemx-due_date = 'X'.
          ls_exposure_line_itemx-attribute_li01 = 'X'.
          ls_exposure_line_itemx-attribute_li02 = 'X'.
          ls_exposure_line_itemx-attribute_li03 = 'X'.
          ls_exposure_line_itemx-attribute_li04 = 'X'.
          ls_exposure_line_itemx-attribute_mi01 = 'X'.
          ls_exposure_line_itemx-attribute_mi02 = 'X'.
          ls_exposure_line_itemx-attribute_si01 = 'X'.
          ls_exposure_line_itemx-attribute_di01 = 'X'.
          ls_exposure_line_itemx-payment_date = 'X'.
          ls_exposure_line_itemx-fix_variable_indicator = 'X'.
          ls_exposure_line_itemx-plant = 'X'.
          ls_exposure_line_itemx-stge_loc = 'X'.
          ls_exposure_line_itemx-batch = 'X'.
          ls_exposure_line_itemx-mp_exposure_rule = 'X'.
          ls_exposure_line_itemx-condition_type = 'X'.
          ls_exposure_line_itemx-var_price_cat = 'X'.
          ls_exposure_line_itemx-prc_fixation_status = 'X'.
          ls_exposure_line_itemx-exer_date_earliest = 'X'.
          ls_exposure_line_itemx-exer_date_latest = 'X'.

          APPEND ls_exposure_line_itemx TO lt_exposure_line_itemx.

          ls_exposure_pricesx-ext_item_no = ls_exposure_line_item-ext_item_no.
          ls_exposure_pricesx-tableindex = ls_exposure_prices-tableindex.
          ls_exposure_pricesx-price_date = 'X'.
          ls_exposure_pricesx-commodity_id = 'X'.
          ls_exposure_pricesx-quotation_source = 'X'.
          ls_exposure_pricesx-quotation_type = 'X'.
          ls_exposure_pricesx-quotation_time = 'X'.
          ls_exposure_pricesx-weightage = 'X'.
          ls_exposure_pricesx-fixed_price = 'X'.
          ls_exposure_pricesx-price_currency = 'X'.
          ls_exposure_pricesx-price_currency_iso = 'X'.
          ls_exposure_pricesx-price_unit_of_quotation = 'X'.
          ls_exposure_pricesx-price_unit_of_measure = 'X'.
          ls_exposure_pricesx-price_unit_of_measure_iso = 'X'.
          ls_exposure_pricesx-dcsid = 'X'.
          ls_exposure_pricesx-mic = 'X'.
          ls_exposure_pricesx-price_type = 'X'.
          ls_exposure_pricesx-price_time = 'X'.
          ls_exposure_pricesx-time_to_maturity = 'X'.
          ls_exposure_pricesx-keydate = 'X'.

          APPEND ls_exposure_pricesx TO lt_exposure_pricesx.


              CALL FUNCTION 'BAPI_TEX_EXPOSURE_CHANGE'
                EXPORTING
*                 rawexposureid                   = ld_exposure_id
                 externaldocnumber               = ld_external_doc_number
                 exposureorigin                  = ls_raw_exposure-exposure_origin
                 logsys                          = ls_raw_exposure-log_system
                 exposureheader                  = ls_exposure_header
                 exposureheaderx                 = ls_exposure_headerx
                 testrun                         = p_test
                TABLES
                 chg_exposurelineitem            = lt_exposure_line_item
                 chg_exposurelineitemx           = lt_exposure_line_itemx
*                 INS_EXPOSURELINEITEM            =
*                 DEL_EXPOSURELINEITEM            =
                  return                          = lt_return
                 chg_exposurelineprices          = lt_exposure_prices
                 chg_exposurelinepricesx         = lt_exposure_pricesx
*                 INS_EXPOSURELINEPRICES          =
*                 DEL_EXPOSURELINEPRICES          =
                        .


************  Message Log ********************

              DESCRIBE TABLE lt_return LINES ld_count.
               IF ld_count > 0.
                 LOOP AT lt_return INTO ls_return_line.
                   CLEAR ls_message_out.
                   ls_message_out-msgty           = ls_return_line-type.
                   ls_message_out-msgid           = ls_return_line-id.
                   ls_message_out-msgno           = ls_return_line-number.
                   ls_message_out-msgv1           = ls_return_line-message_v1.
                   ls_message_out-msgv2           = ls_return_line-message_v2.
                   ls_message_out-msgv3           = ls_return_line-message_v3.
                   ls_message_out-msgv4           = ls_return_line-message_v4.

                   IF ls_return_line-type EQ 'E'.
                    ld_error_flag = 'X'.
                   ENDIF.

                   IF ls_message_out-msgno EQ '101'.
                    ls_message_out-msgty = 'I'.
                    ls_return_line-type = 'I'.
                   ELSE.
                      APPEND ls_message_out TO lt_message_out.
                   ENDIF.
                   IF ls_message_out-msgty EQ 'S' AND ls_message_out-msgno EQ '004'.
                     ld_success = 'X'.
                   ENDIF.
                 ENDLOOP.

                 IF ld_success EQ 'X' AND p_test NE 'X'.

*                   Raw exposure &1 successfully changed
                    CLEAR ls_message_out.
                    ls_message_out-msgty = 'S'.
                    ls_message_out-msgno = '057'.
                    ls_message_out-msgid = 'FTR_TEX1'.
                    ls_message_out-msgv1 = ld_exposure_id.

                    APPEND ls_message_out TO lt_message_out.

                 ENDIF.
               ENDIF.
        ENDIF.
        CLEAR ls_raw_exposure.

        DATA: ls_return TYPE bapiret2.

*     Commit changes
        CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
*         EXPORTING
*           WAIT          =
         IMPORTING
           return        = ls_return
                  .

    ENDLOOP.


  ELSE.
    MESSAGE 'Problem while reading XLS file. Exit. Goodbye.' TYPE 'E'. LEAVE PROGRAM.
  ENDIF.

ENDFORM.                    " CREATE_EXPOSURE_EHP7
