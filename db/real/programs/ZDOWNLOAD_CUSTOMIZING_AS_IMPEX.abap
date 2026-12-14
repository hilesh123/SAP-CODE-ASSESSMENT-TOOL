*&---------------------------------------------------------------------*
*& Report  ZDOWNLOAD_CUSTOMIZING_AS_IMPEX
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZDOWNLOAD_CUSTOMIZING_AS_IMPEX.

CLASS lcl_customizing_extractor DEFINITION
FINAL
CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES:
      tr_currency_keys TYPE RANGE OF tcurc-waers .
    TYPES:
      BEGIN OF ts_currency,
        waers   TYPE tcurc-waers,
        isocd   TYPE tcurc-isocd,
        currdec TYPE tcurx-currdec,
      END OF ts_currency .
    TYPES:
      tt_currencies TYPE STANDARD TABLE OF ts_currency .
    TYPES:
      BEGIN OF ts_currency_description,
        spras TYPE tcurt-spras,
        waers TYPE tcurt-waers,
        ltext TYPE tcurt-ltext,
      END OF ts_currency_description .
    TYPES:
      tt_currency_descriptions TYPE HASHED TABLE OF ts_currency_description WITH UNIQUE KEY spras waers .
    TYPES:
      tr_language_keys TYPE RANGE OF spras .
    TYPES:
      BEGIN OF ts_language,
        spras TYPE t002-spras,
        laiso TYPE t002-laiso,
      END OF ts_language .
    TYPES:
      tt_languages TYPE STANDARD TABLE OF ts_language .
    TYPES:
      BEGIN OF ts_language_description,
        spras TYPE t002t-spras,
        sprsl TYPE t002t-sprsl,
        sptxt TYPE t002t-sptxt,
      END OF ts_language_description .
    TYPES:
      tt_language_descriptions TYPE HASHED TABLE OF ts_language_description WITH UNIQUE KEY spras sprsl .
    TYPES:
      BEGIN OF ts_unit,
        msehi   TYPE t006-msehi,
        isocode TYPE t006-isocode,
        dimid   TYPE t006-dimid,
        zaehl   TYPE t006-zaehl,
        nennr   TYPE t006-nennr,
        exp10   TYPE t006-exp10,
        " Conversion : ZAEHL, NENNR, EXP10, ADDKO
      END OF ts_unit .
    TYPES:
      tt_units TYPE STANDARD TABLE OF ts_unit .
    TYPES:
      tr_unit_keys TYPE RANGE OF t006-msehi .
    TYPES:
      BEGIN OF ts_unit_description,
        spras TYPE t006a-spras,
        msehi TYPE t006a-msehi,
        mseht TYPE t006a-mseht,
        msehl TYPE t006a-msehl,
      END OF ts_unit_description .
    TYPES:
      tt_unit_descriptions TYPE HASHED TABLE OF ts_unit_description WITH UNIQUE KEY spras msehi .
    TYPES:
* Countries
      BEGIN OF ts_country,
        land1 TYPE t005-land1, "country key
        intca TYPE t005-intca, "country iso code
      END OF ts_country .
    TYPES:
      tt_countries TYPE STANDARD TABLE OF ts_country .
    TYPES:
      tr_country_keys TYPE RANGE OF t005-land1 .
    TYPES:
      BEGIN OF ts_country_description,
        spras   TYPE t005t-spras, "language key
        land1   TYPE t005t-land1,
        landx   TYPE t005t-landx, "country name (max. 15 characters)
        landx50 TYPE t005t-landx50, "country name (max. 50 characters)
      END OF ts_country_description .
    TYPES:
      tt_country_descriptions TYPE HASHED TABLE OF ts_country_description WITH UNIQUE KEY spras land1 .
    TYPES:
* Regions
      BEGIN OF ts_region,
        land1 TYPE t005s-land1, "country key
        bland TYPE t005s-bland, "region key (not ISO)
      END OF ts_region .
    TYPES:
      tt_regions TYPE STANDARD TABLE OF ts_region .
    TYPES:
      tr_region_keys TYPE RANGE OF t005s-bland .
    TYPES:
      BEGIN OF ts_region_description,
        spras TYPE t005u-spras, "language key
        land1 TYPE t005u-land1, "country key
        bland TYPE t005u-bland, "region key
        bezei TYPE t005u-bezei, "region name
      END OF ts_region_description .
    TYPES:
      tt_region_descriptions TYPE HASHED TABLE OF ts_region_description WITH UNIQUE KEY spras land1 bland .
    TYPES tv_impex_row TYPE string .
    TYPES:
      tt_impex_rows TYPE STANDARD TABLE OF tv_impex_row .
    TYPES:
* Conditions
      BEGIN OF ts_conditions,
        kschl TYPE t685a-kschl,
        koaid TYPE t685a-koaid,
        knega TYPE t685a-knega,
        krech TYPE t685a-krech,
        kzbzg TYPE t685a-kzbzg,
        stfkz TYPE t685a-stfkz,
        purp  TYPE t685a-purp,
      END OF ts_conditions .
    TYPES:
      tt_conditions TYPE STANDARD TABLE OF ts_conditions .
    TYPES:
      tr_condition_keys TYPE RANGE OF t685a-kschl .
    TYPES:
* Material Groups
      BEGIN OF ts_material_group,
        kondm TYPE t178-kondm,
      END OF ts_material_group .
    TYPES:
      tt_material_group TYPE STANDARD TABLE OF ts_material_group .
    TYPES:
      tr_material_grp_keys TYPE RANGE OF t178-kondm .
    TYPES:
      BEGIN OF ts_material_grp_description,
        spras TYPE t178t-spras, "language key
        kondm TYPE t178t-kondm, "material group
        vtext TYPE t178t-vtext, "material group text
      END OF ts_material_grp_description .
    TYPES:
      tt_material_grp_descriptions TYPE HASHED TABLE OF ts_material_grp_description WITH UNIQUE KEY spras kondm .
    TYPES:
* Titles
      BEGIN OF ts_title,
        title TYPE tsad3-title,
      END OF ts_title .
    TYPES:
      tt_titles TYPE STANDARD TABLE OF ts_title .
    TYPES:
      tr_title_keys TYPE RANGE OF tsad3-title .
    TYPES:
      BEGIN OF ts_title_description,
        langu      TYPE tsad3t-langu,
        title      TYPE tsad3t-title,
        title_medi TYPE tsad3t-title_medi,
      END OF ts_title_description .
    TYPES:
      tt_title_descriptions TYPE HASHED TABLE OF ts_title_description WITH UNIQUE KEY langu title .
    TYPES:
* Customer Groups
      BEGIN OF ts_customer_group,
        konda TYPE t188-konda,
      END OF ts_customer_group .
    TYPES:
      tt_customer_group TYPE STANDARD TABLE OF ts_customer_group .
    TYPES:
      tr_customer_grp_keys TYPE RANGE OF t188-konda .
    TYPES:
      BEGIN OF ts_customer_grp_description,
        spras TYPE t188t-spras, "language key
        konda TYPE t188t-konda, "customer group
        vtext TYPE t188t-vtext, "customer group text
      END OF ts_customer_grp_description .
    TYPES:
      tt_customer_grp_descriptions TYPE HASHED TABLE OF ts_customer_grp_description WITH UNIQUE KEY spras konda .

    CONSTANTS gc_cond_kappl_sd TYPE char1 VALUE 'V'.        "#EC NOTEXT
    CONSTANTS gc_cond_koaid_disc_surch TYPE char1 VALUE 'A'. "#EC NOTEXT
    CONSTANTS gc_cond_koaid_price TYPE char1 VALUE 'B'.     "#EC NOTEXT
    CONSTANTS gc_cond_koaid_tax TYPE char1 VALUE 'D'.       "#EC NOTEXT
    CONSTANTS gc_cond_krech_perc TYPE char1 VALUE 'A'.      "#EC NOTEXT
    CONSTANTS gc_cond_krech_fixamt TYPE char1 VALUE 'B'.    "#EC NOTEXT
    CONSTANTS gc_cond_krech_qty TYPE char1 VALUE 'C'.       "#EC NOTEXT

    METHODS add_names_to_impex_header
      IMPORTING
        !it_languages          TYPE tt_languages
      RETURNING
        VALUE(rv_header_names) TYPE string .
    METHODS append_conditions_to_impex
      IMPORTING
        !it_conditions TYPE tt_conditions
      CHANGING
        !ct_impex_rows TYPE tt_impex_rows .
    METHODS append_countries_to_impex
      IMPORTING
        !it_languages            TYPE tt_languages
        !it_countries            TYPE tt_countries
        !it_country_descriptions TYPE tt_country_descriptions
      CHANGING
        !ct_impex_rows           TYPE tt_impex_rows .
    METHODS append_currencies_to_impex
      IMPORTING
        !it_languages             TYPE tt_languages
        !it_currencies            TYPE tt_currencies
        !it_currency_descriptions TYPE tt_currency_descriptions
      CHANGING
        !ct_impex_rows            TYPE tt_impex_rows .
    METHODS append_customer_grp_to_impex
      IMPORTING
        !it_languages                 TYPE tt_languages
        !it_customer_groups           TYPE tt_customer_group
        !it_customer_grp_descriptions TYPE tt_customer_grp_descriptions
        !iv_type                      TYPE string
      CHANGING
        !ct_impex_rows                TYPE tt_impex_rows .
    METHODS append_languages_to_impex
      IMPORTING
        !it_languages             TYPE tt_languages
        !it_language_descriptions TYPE tt_language_descriptions
      CHANGING
        !ct_impex_rows            TYPE tt_impex_rows .
    METHODS append_material_grp_to_impex
      IMPORTING
        !it_languages                 TYPE tt_languages
        !it_material_groups           TYPE tt_material_group
        !it_material_grp_descriptions TYPE tt_material_grp_descriptions
        !iv_type                      TYPE string
      CHANGING
        !ct_impex_rows                TYPE tt_impex_rows .
    METHODS append_regions_to_impex
      IMPORTING
        !it_languages           TYPE tt_languages
        !it_regions             TYPE tt_regions
        !it_region_descriptions TYPE tt_region_descriptions
      CHANGING
        !ct_impex_rows          TYPE tt_impex_rows .
    METHODS append_titles_to_impex
      IMPORTING
        !it_titles             TYPE tt_titles
        !it_title_descriptions TYPE tt_title_descriptions
        !it_languages          TYPE tt_languages
      CHANGING
        !ct_impex_rows         TYPE tt_impex_rows .
    METHODS append_units_to_impex
      IMPORTING
        !it_units             TYPE tt_units
        !it_unit_descriptions TYPE tt_unit_descriptions
        !it_languages         TYPE tt_languages
      CHANGING
        !ct_impex_rows        TYPE tt_impex_rows .
    METHODS escape_text_as_impex
      IMPORTING
        !iv_text       TYPE c
      RETURNING
        VALUE(rv_text) TYPE string .
    METHODS extract_conditions
      IMPORTING
        !it_language_filter  TYPE tr_language_keys OPTIONAL
        !it_condition_filter TYPE tr_condition_keys OPTIONAL
      EXPORTING
        !et_conditions       TYPE tt_conditions .
    METHODS extract_countries
      IMPORTING
        !it_language_filter      TYPE tr_language_keys OPTIONAL
        !it_country_filter       TYPE tr_country_keys OPTIONAL
      EXPORTING
        !et_countries            TYPE tt_countries
        !et_country_descriptions TYPE tt_country_descriptions .
    METHODS extract_currencies
      IMPORTING
        !it_language_filter       TYPE tr_language_keys OPTIONAL
        !it_currency_filter       TYPE tr_currency_keys OPTIONAL
      EXPORTING
        !et_currencies            TYPE tt_currencies
        !et_currency_descriptions TYPE tt_currency_descriptions .
    METHODS extract_customer_groups
      IMPORTING
        !it_language_filter           TYPE tr_language_keys OPTIONAL
        !it_customer_grp_filter       TYPE tr_customer_grp_keys OPTIONAL
      EXPORTING
        !et_customer_groups           TYPE tt_customer_group
        !et_customer_grp_descriptions TYPE tt_customer_grp_descriptions .
    METHODS extract_languages
      IMPORTING
        !it_language_filter       TYPE tr_language_keys OPTIONAL
      EXPORTING
        !et_languages             TYPE tt_languages
        !et_language_descriptions TYPE tt_language_descriptions .
    METHODS extract_material_groups
      IMPORTING
        !it_language_filter           TYPE tr_language_keys OPTIONAL
        !it_material_grp_filter       TYPE tr_material_grp_keys OPTIONAL
      EXPORTING
        !et_material_groups           TYPE tt_material_group
        !et_material_grp_descriptions TYPE tt_material_grp_descriptions .
    METHODS extract_regions
      IMPORTING
        !it_language_filter     TYPE tr_language_keys OPTIONAL
        !it_country_filter      TYPE tr_country_keys OPTIONAL
        !it_region_filter       TYPE tr_region_keys OPTIONAL
      EXPORTING
        !et_regions             TYPE tt_regions
        !et_region_descriptions TYPE tt_region_descriptions .
    METHODS extract_titles
      IMPORTING
        !it_language_filter    TYPE tr_language_keys OPTIONAL
        !it_titles_filter      TYPE tr_title_keys OPTIONAL
      EXPORTING
        !et_titles             TYPE tt_titles
        !et_title_descriptions TYPE tt_title_descriptions .
    METHODS extract_units
      IMPORTING
        !it_language_filter   TYPE tr_language_keys OPTIONAL
        !it_unit_filter       TYPE tr_unit_keys OPTIONAL
      EXPORTING
        !et_units             TYPE tt_units
        !et_unit_descriptions TYPE tt_unit_descriptions .
    METHODS get_table_name
      IMPORTING
        !iv_table_name TYPE string
      RETURNING
        VALUE(rv_text) TYPE string .
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

DATA extractor TYPE REF TO lcl_customizing_extractor.

TABLES: t002, "languages
        tcurc, "currencies
        t006, "units of measurement
        t005, "countries
        t005s, "regions
        t685a, "condition types
        t178, "material groups
        t188, "customer groups
        tsad3, "address titles
        sscrfields. "for 'select all' and 'deselect' all buttons

DATA ls_toolbar_button   TYPE smp_dyntxt.

SELECTION-SCREEN FUNCTION KEY 1. "1st button in toolbar; we will configure it as 'Select All' button
SELECTION-SCREEN FUNCTION KEY 2. "2nd button in toolbar; we will configure it as 'Deselect All' button

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (50) tp_dir FOR FIELD p_dir.
PARAMETERS p_dir TYPE rlgrap-filename LOWER CASE OBLIGATORY. "input box to specify where to save impex file
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (50) ts_langu FOR FIELD s_langu.
SELECT-OPTIONS s_langu FOR t002-spras NO INTERVALS.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN SKIP.

* Currencies
SELECTION-SCREEN BEGIN OF BLOCK b_curr WITH FRAME TITLE tf_curr.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS c_curr AS CHECKBOX DEFAULT abap_true.
SELECTION-SCREEN COMMENT (50) tc_curr FOR FIELD c_curr.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (50) ts_curr FOR FIELD s_curr.
SELECT-OPTIONS s_curr FOR tcurc-waers.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b_curr.

* Units of Measurement
SELECTION-SCREEN BEGIN OF BLOCK b_unit WITH FRAME TITLE tf_unit.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS c_unit AS CHECKBOX DEFAULT abap_true.
SELECTION-SCREEN COMMENT (50) tc_unit FOR FIELD c_unit.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (50) ts_unit FOR FIELD s_unit.
SELECT-OPTIONS s_unit FOR t006-msehi.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b_unit.

* Countries
SELECTION-SCREEN BEGIN OF BLOCK b_ctry WITH FRAME TITLE tf_ctry.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS c_ctry AS CHECKBOX DEFAULT abap_true.
SELECTION-SCREEN COMMENT (50) tc_ctry FOR FIELD c_ctry.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (50) ts_ctry FOR FIELD s_ctry.
SELECT-OPTIONS s_ctry FOR t005-land1.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b_ctry.

* Regions
SELECTION-SCREEN BEGIN OF BLOCK b_regi WITH FRAME TITLE tf_regi.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS c_regi AS CHECKBOX DEFAULT abap_true.
SELECTION-SCREEN COMMENT (50) tc_regi FOR FIELD c_regi.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b_regi.

* Condition Types
SELECTION-SCREEN BEGIN OF BLOCK b_cond WITH FRAME TITLE tf_cond.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS: c_cond AS CHECKBOX DEFAULT abap_true.
SELECTION-SCREEN COMMENT (50) tc_cond FOR FIELD c_cond.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECT-OPTIONS s_kappl FOR t685a-kappl DEFAULT 'V' NO-DISPLAY.
SELECTION-SCREEN COMMENT (50) ts_cond FOR FIELD s_cond.
SELECT-OPTIONS s_cond FOR t685a-kschl.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b_cond.

* Material Groups
SELECTION-SCREEN BEGIN OF BLOCK b_mgrp WITH FRAME TITLE tf_mgrp.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS: c_mgrp AS CHECKBOX DEFAULT abap_true.
SELECTION-SCREEN COMMENT (50) tc_mgrp FOR FIELD c_mgrp.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (50) ts_mgrp FOR FIELD s_mgrp.
SELECT-OPTIONS: s_mgrp FOR t178-kondm.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b_mgrp.

* Customer Groups
SELECTION-SCREEN BEGIN OF BLOCK b_cgrp WITH FRAME TITLE tf_cgrp.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS: c_cgrp AS CHECKBOX DEFAULT abap_true.
SELECTION-SCREEN COMMENT (50) tc_cgrp FOR FIELD c_cgrp.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (50) ts_cgrp FOR FIELD s_cgrp.
SELECT-OPTIONS: s_cgrp FOR t188-konda.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b_cgrp.

* address titles
SELECTION-SCREEN BEGIN OF BLOCK b_titl WITH FRAME TITLE tf_titl.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS: c_titl AS CHECKBOX DEFAULT abap_true.
SELECTION-SCREEN COMMENT (50) tc_titl FOR FIELD c_titl.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (50) ts_titl FOR FIELD s_titl.
SELECT-OPTIONS: s_titl FOR tsad3-title.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK b_titl.

* Initialize the toolbar with the 'Select All' and 'Deselect All' buttons
INITIALIZATION.
* Select All
  ls_toolbar_button-icon_id = '@4B@'.
  sscrfields-functxt_01 = ls_toolbar_button.
* Deselect All
  ls_toolbar_button-icon_id = '@4D@'.
  sscrfields-functxt_02 = ls_toolbar_button.

* Select/deselect checkboxes when 'Select All'/'Deselect All' button is pressed
AT SELECTION-SCREEN.
  CASE sscrfields-ucomm.
    WHEN 'FC01'.
      c_curr = c_unit = c_ctry = c_regi = c_cond = c_mgrp = c_cgrp = c_titl = abap_true.
    WHEN 'FC02'.
      CLEAR: c_curr, c_unit, c_ctry, c_regi, c_cond, c_mgrp, c_cgrp, c_titl.
    WHEN OTHERS.
  ENDCASE.

AT SELECTION-SCREEN OUTPUT.
  CREATE OBJECT extractor.

  tp_dir = extractor->get_table_name( 'sofm' ).
  ts_langu = extractor->get_table_name( 't002' ).
  tf_curr = tc_curr = ts_curr = extractor->get_table_name( 'tcurc' ).
  tf_unit = tc_unit = ts_unit = extractor->get_table_name( 't006' ).
  tf_ctry = tc_ctry = ts_ctry = extractor->get_table_name( 't005' ).
  tf_regi = tc_regi           = extractor->get_table_name( 't005s' ).
  tf_cond = tc_cond = ts_cond = extractor->get_table_name( 't685a' ).
  tf_mgrp = tc_mgrp = ts_mgrp = extractor->get_table_name( 't178' ).
  tf_cgrp = tc_cgrp = ts_cgrp = extractor->get_table_name( 't188' ).
  tf_titl = tc_titl = ts_titl = extractor->get_table_name( 'tsad3' ).


* User selects a folder from the F4
AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_dir.
  DATA lv_selected_folder TYPE string.
  cl_gui_frontend_services=>directory_browse(
    EXPORTING window_title = space
              initial_folder = p_dir && ''
    CHANGING selected_folder = lv_selected_folder
    EXCEPTIONS cntl_error = 1
               error_no_gui = 2
               not_supported_by_gui = 3
               OTHERS = 4 ).
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
               WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
  p_dir = lv_selected_folder.

START-OF-SELECTION.
  DATA: lt_impex_rows                TYPE extractor->tt_impex_rows,
        lt_currencies                TYPE extractor->tt_currencies,
        lt_currency_descriptions     TYPE extractor->tt_currency_descriptions,
        lt_countries                 TYPE extractor->tt_countries,
        lt_country_descriptions      TYPE extractor->tt_country_descriptions,
        lt_languages                 TYPE extractor->tt_languages,
        lt_language_descriptions     TYPE extractor->tt_language_descriptions,
        lt_units                     TYPE extractor->tt_units,
        lt_unit_descriptions         TYPE extractor->tt_unit_descriptions,
        lt_regions                   TYPE extractor->tt_regions,
        lt_region_descriptions       TYPE extractor->tt_region_descriptions,
        lt_conditions                TYPE extractor->tt_conditions,
        lt_material_groups           TYPE extractor->tt_material_group,
        lt_material_grp_descriptions TYPE extractor->tt_material_grp_descriptions,
        lt_customer_groups           TYPE extractor->tt_customer_group,
        lt_customer_grp_descriptions TYPE extractor->tt_customer_grp_descriptions,
        lt_titles                    TYPE extractor->tt_titles,
        lt_title_descriptions        TYPE extractor->tt_title_descriptions.

* Extract languages
  extractor->extract_languages(
   EXPORTING it_language_filter = s_langu[]
   IMPORTING et_languages = lt_languages
             et_language_descriptions = lt_language_descriptions ).

  extractor->append_languages_to_impex(
    EXPORTING it_languages = lt_languages
              it_language_descriptions = lt_language_descriptions
    CHANGING  ct_impex_rows = lt_impex_rows ).

* Extract currencies
  IF NOT c_curr IS INITIAL.
    extractor->extract_currencies(
      EXPORTING
        it_language_filter       = s_langu[]
        it_currency_filter       = s_curr[]
      IMPORTING
        et_currencies            = lt_currencies
        et_currency_descriptions = lt_currency_descriptions ).
    extractor->append_currencies_to_impex(
      EXPORTING
        it_languages             = lt_languages
        it_currencies            = lt_currencies
        it_currency_descriptions = lt_currency_descriptions
      CHANGING
        ct_impex_rows            = lt_impex_rows ).
  ENDIF.

* Extract units of measurement
  IF NOT c_unit IS INITIAL.
    extractor->extract_units(
      EXPORTING it_language_filter = s_langu[]
                it_unit_filter = s_unit[]
      IMPORTING et_units = lt_units
                et_unit_descriptions = lt_unit_descriptions ).

    extractor->append_units_to_impex(
      EXPORTING it_languages = lt_languages
                it_units = lt_units
                it_unit_descriptions = lt_unit_descriptions
      CHANGING  ct_impex_rows = lt_impex_rows ).
  ENDIF.

  IF NOT c_ctry IS INITIAL.
    extractor->extract_countries(
      EXPORTING
        it_language_filter      = s_langu[]
        it_country_filter       = s_ctry[]
      IMPORTING
        et_countries            = lt_countries
        et_country_descriptions = lt_country_descriptions ).

    extractor->append_countries_to_impex(
      EXPORTING
        it_languages            = lt_languages
        it_countries            = lt_countries
        it_country_descriptions = lt_country_descriptions
      CHANGING
        ct_impex_rows           = lt_impex_rows ).
  ENDIF.

  IF NOT c_regi IS INITIAL.
    extractor->extract_regions(
      EXPORTING it_language_filter = s_langu[]
                it_country_filter = s_ctry[]
      IMPORTING et_regions = lt_regions
                et_region_descriptions = lt_region_descriptions ).

    extractor->append_regions_to_impex(
      EXPORTING it_languages = lt_languages
                it_regions = lt_regions
                it_region_descriptions = lt_region_descriptions
      CHANGING  ct_impex_rows = lt_impex_rows ).
  ENDIF.

  IF NOT c_cond IS INITIAL.
    extractor->extract_conditions(
      EXPORTING it_condition_filter = s_cond[]
      IMPORTING et_conditions = lt_conditions ).

    extractor->append_conditions_to_impex(
      EXPORTING it_conditions = lt_conditions
      CHANGING  ct_impex_rows = lt_impex_rows ).
  ENDIF.

* Extract Material Groups
  IF NOT c_mgrp IS INITIAL.
    extractor->extract_material_groups(
      EXPORTING it_language_filter = s_langu[]
                it_material_grp_filter = s_mgrp[]
      IMPORTING et_material_groups = lt_material_groups
                et_material_grp_descriptions = lt_material_grp_descriptions ).

    extractor->append_material_grp_to_impex(
      EXPORTING it_languages = lt_languages
                it_material_groups = lt_material_groups
                it_material_grp_descriptions = lt_material_grp_descriptions
                iv_type = 'ProductPriceGroup'
      CHANGING  ct_impex_rows = lt_impex_rows ).

    extractor->append_material_grp_to_impex(
      EXPORTING it_languages = lt_languages
                it_material_groups = lt_material_groups
                it_material_grp_descriptions = lt_material_grp_descriptions
                iv_type = 'ProductDiscountGroup'
      CHANGING  ct_impex_rows = lt_impex_rows ).
  ENDIF.

* Extract Customer Groups
  IF NOT c_cgrp IS INITIAL.
    extractor->extract_customer_groups(
      EXPORTING it_language_filter = s_langu[]
                it_customer_grp_filter = s_cgrp[]
      IMPORTING et_customer_groups = lt_customer_groups
                et_customer_grp_descriptions = lt_customer_grp_descriptions ).

    extractor->append_customer_grp_to_impex(
      EXPORTING it_languages = lt_languages
                it_customer_groups = lt_customer_groups
                it_customer_grp_descriptions = lt_customer_grp_descriptions
                iv_type = 'UserPriceGroup'
      CHANGING  ct_impex_rows = lt_impex_rows ).

    extractor->append_customer_grp_to_impex(
      EXPORTING it_languages = lt_languages
                it_customer_groups = lt_customer_groups
                it_customer_grp_descriptions = lt_customer_grp_descriptions
                iv_type = 'UserDiscountGroup'
      CHANGING  ct_impex_rows = lt_impex_rows ).
  ENDIF.

* Extract address titles
  IF NOT c_titl IS INITIAL.
    extractor->extract_titles(
      EXPORTING it_language_filter = s_langu[]
                it_titles_filter = s_titl[]
      IMPORTING et_titles = lt_titles
                et_title_descriptions = lt_title_descriptions ).

    extractor->append_titles_to_impex(
      EXPORTING it_languages = lt_languages
                it_titles = lt_titles
                it_title_descriptions = lt_title_descriptions
      CHANGING  ct_impex_rows = lt_impex_rows ).
  ENDIF.

  cl_gui_frontend_services=>gui_download(
    EXPORTING filename = p_dir && '\' && 'customizing.impex'
              codepage = '4110' "UTF-8
              write_bom = 'X'
    CHANGING data_tab = lt_impex_rows
    EXCEPTIONS file_write_error = 1
               no_batch = 2
               gui_refuse_filetransfer = 3
               invalid_type = 4
               no_authority = 5
               unknown_error = 6
               header_not_allowed = 7
               separator_not_allowed = 8
               filesize_not_allowed = 9
               header_too_long = 10
               dp_error_create = 11
               dp_error_send = 12
               dp_error_write = 13
               unknown_dp_error = 14
               access_denied = 15
               dp_out_of_memory = 16
               disk_full = 17
               dp_timeout = 18
               file_not_found = 19
               dataprovider_exception = 20
               control_flush_error = 21
               not_supported_by_gui = 22
               error_no_gui = 23
               OTHERS = 24 ).
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
               WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.




CLASS lcl_customizing_extractor IMPLEMENTATION.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->ADD_NAMES_TO_IMPEX_HEADER
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGES                   TYPE        TT_LANGUAGES
* | [<-()] RV_HEADER_NAMES                TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD add_names_to_impex_header.
    CLEAR rv_header_names.
    FIELD-SYMBOLS <fs_language> LIKE LINE OF it_languages.
    LOOP AT it_languages ASSIGNING <fs_language>.
      rv_header_names = rv_header_names && ';name[lang=' && <fs_language>-laiso && ']'.
    ENDLOOP.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->APPEND_CONDITIONS_TO_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_CONDITIONS                  TYPE        TT_CONDITIONS
* | [<-->] CT_IMPEX_ROWS                  TYPE        TT_IMPEX_ROWS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_conditions_to_impex.
    FIELD-SYMBOLS: <fs_impex>      LIKE LINE OF ct_impex_rows,
                   <fs_conditions> LIKE LINE OF it_conditions.

    APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
    <fs_impex> = 'INSERT_UPDATE SapConditionType;conditionType[unique=true];conditionClass;conditionSign;calculationType;scaleBasis;scaleType;conditionFunction'.

    LOOP AT it_conditions ASSIGNING <fs_conditions>.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      <fs_impex> = ';' && <fs_conditions>-kschl &&
                   ';' && <fs_conditions>-koaid &&
                   ';' && <fs_conditions>-knega &&
                   ';' && <fs_conditions>-krech &&
                   ';' && <fs_conditions>-kzbzg &&
                   ';' && <fs_conditions>-stfkz &&
                   ';' && <fs_conditions>-purp.
    ENDLOOP.

    APPEND INITIAL LINE TO ct_impex_rows.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->APPEND_COUNTRIES_TO_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGES                   TYPE        TT_LANGUAGES
* | [--->] IT_COUNTRIES                   TYPE        TT_COUNTRIES
* | [--->] IT_COUNTRY_DESCRIPTIONS        TYPE        TT_COUNTRY_DESCRIPTIONS
* | [<-->] CT_IMPEX_ROWS                  TYPE        TT_IMPEX_ROWS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_countries_to_impex.
    FIELD-SYMBOLS <fs_impex> LIKE LINE OF ct_impex_rows.
    FIELD-SYMBOLS <fs_language> LIKE LINE OF it_languages.
    FIELD-SYMBOLS <fs_country> LIKE LINE OF it_countries.
    FIELD-SYMBOLS <fs_country_desc> LIKE LINE OF it_country_descriptions.

    APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
    <fs_impex> = 'INSERT_UPDATE Country;isocode[unique=true];active[default=false]' && add_names_to_impex_header( it_languages ).

    LOOP AT it_countries ASSIGNING <fs_country>.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      <fs_impex> = ';' && <fs_country>-intca && ';<ignore>'.
      LOOP AT it_languages ASSIGNING <fs_language>.
        <fs_impex> = <fs_impex> && ';'.
        LOOP AT it_country_descriptions ASSIGNING <fs_country_desc> WHERE land1 = <fs_country>-land1 AND spras = <fs_language>-spras.
          IF <fs_country_desc>-landx50 IS NOT INITIAL.
            <fs_impex> = <fs_impex> && me->escape_text_as_impex( <fs_country_desc>-landx50 ).
          ELSE.
            <fs_impex> = <fs_impex> && me->escape_text_as_impex( <fs_country_desc>-landx ).
          ENDIF.
        ENDLOOP.
      ENDLOOP.
    ENDLOOP.

    APPEND INITIAL LINE TO ct_impex_rows.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->APPEND_CURRENCIES_TO_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGES                   TYPE        TT_LANGUAGES
* | [--->] IT_CURRENCIES                  TYPE        TT_CURRENCIES
* | [--->] IT_CURRENCY_DESCRIPTIONS       TYPE        TT_CURRENCY_DESCRIPTIONS
* | [<-->] CT_IMPEX_ROWS                  TYPE        TT_IMPEX_ROWS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_currencies_to_impex.
    FIELD-SYMBOLS <fs_impex> LIKE LINE OF ct_impex_rows.
    FIELD-SYMBOLS <fs_language> LIKE LINE OF it_languages.
    FIELD-SYMBOLS <fs_currency> LIKE LINE OF it_currencies.
    FIELD-SYMBOLS <fs_currency_desc> LIKE LINE OF it_currency_descriptions.

    LOOP AT it_currencies ASSIGNING <fs_currency>.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      <fs_impex> = 'INSERT_UPDATE Currency;isocode[unique=true];digits;symbol[default=' && <fs_currency>-isocd && '];active[default=false]' && add_names_to_impex_header( it_languages ).

      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      <fs_impex> = ';' && <fs_currency>-isocd && ';' && <fs_currency>-currdec && ';<ignore>;<ignore>'.
      LOOP AT it_languages ASSIGNING <fs_language>.
        <fs_impex> = <fs_impex> && ';'.
        LOOP AT it_currency_descriptions ASSIGNING <fs_currency_desc> WHERE waers = <fs_currency>-waers AND spras = <fs_language>-spras.
          <fs_impex> = <fs_impex> && me->escape_text_as_impex( <fs_currency_desc>-ltext ).
        ENDLOOP.
      ENDLOOP.
      APPEND INITIAL LINE TO ct_impex_rows.
    ENDLOOP.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->APPEND_CUSTOMER_GRP_TO_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGES                   TYPE        TT_LANGUAGES
* | [--->] IT_CUSTOMER_GROUPS             TYPE        TT_CUSTOMER_GROUP
* | [--->] IT_CUSTOMER_GRP_DESCRIPTIONS   TYPE        TT_CUSTOMER_GRP_DESCRIPTIONS
* | [--->] IV_TYPE                        TYPE        STRING
* | [<-->] CT_IMPEX_ROWS                  TYPE        TT_IMPEX_ROWS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_customer_grp_to_impex.
    FIELD-SYMBOLS <fs_impex> LIKE LINE OF ct_impex_rows.
    FIELD-SYMBOLS <fs_language> LIKE LINE OF it_languages.
    FIELD-SYMBOLS <fs_customer_group> LIKE LINE OF it_customer_groups.
    FIELD-SYMBOLS <fs_customer_grp_desc> LIKE LINE OF it_customer_grp_descriptions.

    APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
    CONCATENATE 'INSERT_UPDATE ' iv_type INTO <fs_impex> RESPECTING BLANKS.
    <fs_impex> = <fs_impex> && ';code[unique=true]' && add_names_to_impex_header( it_languages ).

    LOOP AT it_customer_groups ASSIGNING <fs_customer_group>.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      <fs_impex> = ';' && <fs_customer_group>-konda.

      LOOP AT it_languages ASSIGNING <fs_language>.
        <fs_impex> = <fs_impex> && ';'.
        READ TABLE it_customer_grp_descriptions ASSIGNING <fs_customer_grp_desc>
                                                WITH TABLE KEY spras = <fs_language>-spras
                                                               konda = <fs_customer_group>-konda.

        IF <fs_customer_grp_desc> IS ASSIGNED AND sy-subrc = 0.
          <fs_impex> = <fs_impex> && me->escape_text_as_impex( <fs_customer_grp_desc>-vtext ).
        ENDIF.
      ENDLOOP.
    ENDLOOP.

    APPEND INITIAL LINE TO ct_impex_rows.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->APPEND_LANGUAGES_TO_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGES                   TYPE        TT_LANGUAGES
* | [--->] IT_LANGUAGE_DESCRIPTIONS       TYPE        TT_LANGUAGE_DESCRIPTIONS
* | [<-->] CT_IMPEX_ROWS                  TYPE        TT_IMPEX_ROWS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_languages_to_impex.
    FIELD-SYMBOLS <fs_impex> LIKE LINE OF ct_impex_rows.
    FIELD-SYMBOLS <fs_language> LIKE LINE OF it_languages.
    FIELD-SYMBOLS <fs_language2> LIKE LINE OF it_languages.
    FIELD-SYMBOLS <fs_language_desc> LIKE LINE OF it_language_descriptions.

* Add all languages, new languages are active=false
    APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
    <fs_impex> = 'INSERT_UPDATE Language;isocode[unique=true];active[default=false]'.

    LOOP AT it_languages ASSIGNING <fs_language>.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      <fs_impex> = ';' && <fs_language>-laiso && ';<ignore>'.
    ENDLOOP.

    APPEND INITIAL LINE TO ct_impex_rows.

* Update language name in all languages
    APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
    <fs_impex> = 'UPDATE Language;isocode[unique=true]' && add_names_to_impex_header( it_languages ).

    LOOP AT it_languages ASSIGNING <fs_language>.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      <fs_impex> = ';' && <fs_language>-laiso.
      LOOP AT it_languages ASSIGNING <fs_language2>.
        <fs_impex> = <fs_impex> && ';'.
        LOOP AT it_language_descriptions ASSIGNING <fs_language_desc> WHERE spras = <fs_language2>-spras AND sprsl = <fs_language>-spras.
          <fs_impex> = <fs_impex> && me->escape_text_as_impex( <fs_language_desc>-sptxt ).
        ENDLOOP.
      ENDLOOP.
    ENDLOOP.

    APPEND INITIAL LINE TO ct_impex_rows.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->APPEND_MATERIAL_GRP_TO_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGES                   TYPE        TT_LANGUAGES
* | [--->] IT_MATERIAL_GROUPS             TYPE        TT_MATERIAL_GROUP
* | [--->] IT_MATERIAL_GRP_DESCRIPTIONS   TYPE        TT_MATERIAL_GRP_DESCRIPTIONS
* | [--->] IV_TYPE                        TYPE        STRING
* | [<-->] CT_IMPEX_ROWS                  TYPE        TT_IMPEX_ROWS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_material_grp_to_impex.
    FIELD-SYMBOLS <fs_impex> LIKE LINE OF ct_impex_rows.
    FIELD-SYMBOLS <fs_language> LIKE LINE OF it_languages.
    FIELD-SYMBOLS <fs_material_group> LIKE LINE OF it_material_groups.
    FIELD-SYMBOLS <fs_material_grp_desc> LIKE LINE OF it_material_grp_descriptions.

    APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
    CONCATENATE 'INSERT_UPDATE ' iv_type INTO <fs_impex> RESPECTING BLANKS.
    <fs_impex> = <fs_impex> && ';code[unique=true]' && add_names_to_impex_header( it_languages ).

    LOOP AT it_material_groups ASSIGNING <fs_material_group>.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      <fs_impex> = ';' && <fs_material_group>-kondm.

      LOOP AT it_languages ASSIGNING <fs_language>.
        <fs_impex> = <fs_impex> && ';'.
        READ TABLE it_material_grp_descriptions ASSIGNING <fs_material_grp_desc>
                                                WITH TABLE KEY spras = <fs_language>-spras
                                                               kondm = <fs_material_group>-kondm.

        IF <fs_material_grp_desc> IS ASSIGNED AND sy-subrc = 0.
          <fs_impex> = <fs_impex> && me->escape_text_as_impex( <fs_material_grp_desc>-vtext ).
        ENDIF.
      ENDLOOP.
    ENDLOOP.

    APPEND INITIAL LINE TO ct_impex_rows.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->APPEND_REGIONS_TO_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGES                   TYPE        TT_LANGUAGES
* | [--->] IT_REGIONS                     TYPE        TT_REGIONS
* | [--->] IT_REGION_DESCRIPTIONS         TYPE        TT_REGION_DESCRIPTIONS
* | [<-->] CT_IMPEX_ROWS                  TYPE        TT_IMPEX_ROWS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_regions_to_impex.
    FIELD-SYMBOLS: <fs_impex_row>          LIKE LINE OF ct_impex_rows,
                   <fs_language>           LIKE LINE OF it_languages,
                   <fs_region>             LIKE LINE OF it_regions,
                   <fs_region_description> LIKE LINE OF it_region_descriptions.

    APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex_row>.
    <fs_impex_row> = 'INSERT_UPDATE Region;country(isocode);isocode[unique=true];isocodeShort;active[default=false]' && add_names_to_impex_header( it_languages ).

    LOOP AT it_regions ASSIGNING <fs_region>.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex_row>.
      <fs_impex_row> = ';' && <fs_region>-land1 && ';' && <fs_region>-land1 && '-' && <fs_region>-bland && ';' && <fs_region>-bland && ';<ignore>'.
      LOOP AT it_languages ASSIGNING <fs_language>.
        <fs_impex_row> = <fs_impex_row> && ';'.
        READ TABLE it_region_descriptions ASSIGNING <fs_region_description> WITH KEY spras = <fs_language>-spras land1 = <fs_region>-land1 bland = <fs_region>-bland.
        IF <fs_region_description> IS ASSIGNED.
          <fs_impex_row> = <fs_impex_row> && escape_text_as_impex( <fs_region_description>-bezei ).
          UNASSIGN <fs_region_description>.
        ENDIF.
      ENDLOOP.
    ENDLOOP.

    APPEND INITIAL LINE TO ct_impex_rows.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->APPEND_TITLES_TO_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_TITLES                      TYPE        TT_TITLES
* | [--->] IT_TITLE_DESCRIPTIONS          TYPE        TT_TITLE_DESCRIPTIONS
* | [--->] IT_LANGUAGES                   TYPE        TT_LANGUAGES
* | [<-->] CT_IMPEX_ROWS                  TYPE        TT_IMPEX_ROWS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_titles_to_impex.
    FIELD-SYMBOLS <fs_impex> LIKE LINE OF ct_impex_rows.
    APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
    <fs_impex> = 'INSERT_UPDATE Title;code[unique=true]' && add_names_to_impex_header( it_languages ).

    FIELD-SYMBOLS <fs_title> LIKE LINE OF it_titles.
    FIELD-SYMBOLS <fs_language> LIKE LINE OF it_languages.
    FIELD-SYMBOLS <fs_title_desc> LIKE LINE OF it_title_descriptions.

    LOOP AT it_titles ASSIGNING <fs_title>.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      <fs_impex> = ';' && <fs_title>-title.
      LOOP AT it_languages ASSIGNING <fs_language>.
        <fs_impex> = <fs_impex> && ';'.
        LOOP AT it_title_descriptions ASSIGNING <fs_title_desc> WHERE langu = <fs_language>-spras
                                                                  AND title = <fs_title>-title.
          <fs_impex> = <fs_impex> && me->escape_text_as_impex( <fs_title_desc>-title_medi ).
        ENDLOOP.
      ENDLOOP.
    ENDLOOP.

    APPEND INITIAL LINE TO ct_impex_rows.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->APPEND_UNITS_TO_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_UNITS                       TYPE        TT_UNITS
* | [--->] IT_UNIT_DESCRIPTIONS           TYPE        TT_UNIT_DESCRIPTIONS
* | [--->] IT_LANGUAGES                   TYPE        TT_LANGUAGES
* | [<-->] CT_IMPEX_ROWS                  TYPE        TT_IMPEX_ROWS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_units_to_impex.
    FIELD-SYMBOLS <fs_impex> LIKE LINE OF ct_impex_rows.
    APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
    <fs_impex> = 'INSERT_UPDATE Unit;code[unique=true];unitType;conversion' && add_names_to_impex_header( it_languages ).

    FIELD-SYMBOLS <fs_unit> LIKE LINE OF it_units.
    FIELD-SYMBOLS <fs_language> LIKE LINE OF it_languages.
    FIELD-SYMBOLS <fs_unit_desc> LIKE LINE OF it_unit_descriptions.
    DATA lv_conversion TYPE decfloat34.
    DATA lv_zaehl      TYPE decfloat34.
    DATA lv_nennr      TYPE decfloat34.
    DATA lv_exp10      TYPE decfloat34.
    DATA lv_10         TYPE decfloat34 VALUE 10.

    LOOP AT it_units ASSIGNING <fs_unit> WHERE isocode IS NOT INITIAL.
      APPEND INITIAL LINE TO ct_impex_rows ASSIGNING <fs_impex>.
      lv_zaehl = <fs_unit>-zaehl.
      lv_nennr = <fs_unit>-nennr.
      lv_exp10 = <fs_unit>-exp10.

      lv_conversion = ( <fs_unit>-zaehl / <fs_unit>-nennr ) * ( lv_10 ** lv_exp10 ).

      <fs_impex> = ';' && <fs_unit>-isocode && ';SAP-' && <fs_unit>-dimid && ';' && lv_conversion.
      LOOP AT it_languages ASSIGNING <fs_language>.
        <fs_impex> = <fs_impex> && ';'.
        LOOP AT it_unit_descriptions ASSIGNING <fs_unit_desc> WHERE msehi = <fs_unit>-msehi
                                                                AND spras = <fs_language>-spras.
          IF <fs_unit_desc>-msehl IS NOT INITIAL.
            <fs_impex> = <fs_impex> && me->escape_text_as_impex( <fs_unit_desc>-msehl ).
          ELSE.
            <fs_impex> = <fs_impex> && me->escape_text_as_impex( <fs_unit_desc>-mseht ).
          ENDIF.
        ENDLOOP.
      ENDLOOP.
    ENDLOOP.

    APPEND INITIAL LINE TO ct_impex_rows.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->ESCAPE_TEXT_AS_IMPEX
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_TEXT                        TYPE        C
* | [<-()] RV_TEXT                        TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD escape_text_as_impex.
    rv_text = iv_text.
    REPLACE ALL OCCURRENCES OF '"' IN rv_text WITH '""'.
    rv_text = '"' && rv_text && '"'.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->EXTRACT_CONDITIONS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGE_FILTER             TYPE        TR_LANGUAGE_KEYS(optional)
* | [--->] IT_CONDITION_FILTER            TYPE        TR_CONDITION_KEYS(optional)
* | [<---] ET_CONDITIONS                  TYPE        TT_CONDITIONS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD extract_conditions.
    CLEAR et_conditions.

    SELECT kschl koaid knega krech kzbzg stfkz purp
      INTO TABLE et_conditions
      FROM t685a
      WHERE  kappl = gc_cond_kappl_sd "V = SD
       AND ( koaid = gc_cond_koaid_disc_surch OR
             koaid = gc_cond_koaid_price OR
             koaid = gc_cond_koaid_tax )
       AND ( krech = gc_cond_krech_fixamt OR
             krech = gc_cond_krech_perc OR
             krech = gc_cond_krech_qty )
       AND ( kkopf = abap_true OR
             kposi = abap_true )
       AND   kschl IN it_condition_filter
    ORDER BY kschl.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->EXTRACT_COUNTRIES
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGE_FILTER             TYPE        TR_LANGUAGE_KEYS(optional)
* | [--->] IT_COUNTRY_FILTER              TYPE        TR_COUNTRY_KEYS(optional)
* | [<---] ET_COUNTRIES                   TYPE        TT_COUNTRIES
* | [<---] ET_COUNTRY_DESCRIPTIONS        TYPE        TT_COUNTRY_DESCRIPTIONS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD extract_countries.
    CLEAR et_countries.
    CLEAR et_country_descriptions.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_countries
      FROM t005
      WHERE land1 IN it_country_filter
        AND intca <> ''
      ORDER BY intca.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_country_descriptions
      FROM t005t
      WHERE land1 IN it_country_filter
        AND spras IN it_language_filter
        AND ( landx50 <> '' OR landx <> '' ).
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->EXTRACT_CURRENCIES
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGE_FILTER             TYPE        TR_LANGUAGE_KEYS(optional)
* | [--->] IT_CURRENCY_FILTER             TYPE        TR_CURRENCY_KEYS(optional)
* | [<---] ET_CURRENCIES                  TYPE        TT_CURRENCIES
* | [<---] ET_CURRENCY_DESCRIPTIONS       TYPE        TT_CURRENCY_DESCRIPTIONS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD extract_currencies.
    CLEAR et_currencies.
    CLEAR et_currency_descriptions.

    SELECT tcurc~waers AS waers,
           tcurc~isocd AS isocd,
           COALESCE( tcurx~currdec, 2 ) AS currdec
      INTO CORRESPONDING FIELDS OF TABLE @et_currencies
      FROM tcurc AS tcurc LEFT OUTER JOIN tcurx AS tcurx ON tcurc~waers = tcurx~currkey
      WHERE tcurc~waers IN @it_currency_filter
        AND tcurc~isocd <> ''
      ORDER BY tcurc~isocd    ASCENDING,
               tcurc~xprimary DESCENDING .

    DELETE ADJACENT DUPLICATES FROM et_currencies COMPARING isocd.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_currency_descriptions
      FROM tcurt
      WHERE waers IN it_currency_filter
        AND spras IN it_language_filter
        AND ltext <> ''.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->EXTRACT_CUSTOMER_GROUPS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGE_FILTER             TYPE        TR_LANGUAGE_KEYS(optional)
* | [--->] IT_CUSTOMER_GRP_FILTER         TYPE        TR_CUSTOMER_GRP_KEYS(optional)
* | [<---] ET_CUSTOMER_GROUPS             TYPE        TT_CUSTOMER_GROUP
* | [<---] ET_CUSTOMER_GRP_DESCRIPTIONS   TYPE        TT_CUSTOMER_GRP_DESCRIPTIONS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD extract_customer_groups.
    CLEAR et_customer_groups.
    CLEAR et_customer_grp_descriptions.

    SELECT konda
      INTO TABLE et_customer_groups
      FROM t188
      WHERE konda IN it_customer_grp_filter
    ORDER BY konda.

    SELECT spras konda vtext
      INTO TABLE et_customer_grp_descriptions
      FROM t188t
      WHERE konda IN it_customer_grp_filter
        AND spras IN it_language_filter
        AND vtext <> ''.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->EXTRACT_LANGUAGES
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGE_FILTER             TYPE        TR_LANGUAGE_KEYS(optional)
* | [<---] ET_LANGUAGES                   TYPE        TT_LANGUAGES
* | [<---] ET_LANGUAGE_DESCRIPTIONS       TYPE        TT_LANGUAGE_DESCRIPTIONS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD extract_languages.
    CLEAR et_languages.
    CLEAR et_language_descriptions.

    SELECT spras laiso INTO CORRESPONDING FIELDS OF TABLE et_languages
      FROM t002 WHERE spras IN it_language_filter ORDER BY laiso.

    FIELD-SYMBOLS <fs_language> LIKE LINE OF et_languages.
    LOOP AT et_languages ASSIGNING <fs_language>.
      TRANSLATE <fs_language>-laiso TO LOWER CASE.
    ENDLOOP.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_language_descriptions
      FROM t002t WHERE spras IN it_language_filter AND sprsl IN it_language_filter.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->EXTRACT_MATERIAL_GROUPS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGE_FILTER             TYPE        TR_LANGUAGE_KEYS(optional)
* | [--->] IT_MATERIAL_GRP_FILTER         TYPE        TR_MATERIAL_GRP_KEYS(optional)
* | [<---] ET_MATERIAL_GROUPS             TYPE        TT_MATERIAL_GROUP
* | [<---] ET_MATERIAL_GRP_DESCRIPTIONS   TYPE        TT_MATERIAL_GRP_DESCRIPTIONS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD extract_material_groups.
    CLEAR et_material_groups.
    CLEAR et_material_grp_descriptions.

    SELECT kondm
      INTO TABLE et_material_groups
      FROM t178
      WHERE kondm IN it_material_grp_filter
    ORDER BY kondm.

    SELECT spras kondm vtext
      INTO TABLE et_material_grp_descriptions
      FROM t178t
      WHERE kondm IN it_material_grp_filter
        AND spras IN it_language_filter
        AND vtext <> ''.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->EXTRACT_REGIONS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGE_FILTER             TYPE        TR_LANGUAGE_KEYS(optional)
* | [--->] IT_COUNTRY_FILTER              TYPE        TR_COUNTRY_KEYS(optional)
* | [--->] IT_REGION_FILTER               TYPE        TR_REGION_KEYS(optional)
* | [<---] ET_REGIONS                     TYPE        TT_REGIONS
* | [<---] ET_REGION_DESCRIPTIONS         TYPE        TT_REGION_DESCRIPTIONS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD extract_regions.
    CLEAR et_regions.
    CLEAR et_region_descriptions.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_regions
      FROM t005s
      WHERE land1 IN it_country_filter AND
            bland IN it_region_filter AND
            land1 <> '' AND
            bland <> ''
      ORDER BY land1 bland.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_region_descriptions
      FROM t005u WHERE spras IN it_language_filter AND
                       land1 IN it_country_filter AND
                       bland IN it_region_filter AND
                       land1 <> '' AND
                       bland <> '' AND
                       bezei <> ''.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->EXTRACT_TITLES
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGE_FILTER             TYPE        TR_LANGUAGE_KEYS(optional)
* | [--->] IT_TITLES_FILTER               TYPE        TR_TITLE_KEYS(optional)
* | [<---] ET_TITLES                      TYPE        TT_TITLES
* | [<---] ET_TITLE_DESCRIPTIONS          TYPE        TT_TITLE_DESCRIPTIONS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD extract_titles.
    CLEAR et_titles.
    CLEAR et_title_descriptions.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_titles
      FROM tsad3
      WHERE title IN it_titles_filter.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_title_descriptions
      FROM tsad3t
      WHERE title IN it_titles_filter AND
            langu IN it_language_filter.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->EXTRACT_UNITS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_LANGUAGE_FILTER             TYPE        TR_LANGUAGE_KEYS(optional)
* | [--->] IT_UNIT_FILTER                 TYPE        TR_UNIT_KEYS(optional)
* | [<---] ET_UNITS                       TYPE        TT_UNITS
* | [<---] ET_UNIT_DESCRIPTIONS           TYPE        TT_UNIT_DESCRIPTIONS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD extract_units.
    CLEAR et_units.
    CLEAR et_unit_descriptions.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_units
      FROM t006
      WHERE msehi IN it_unit_filter
        AND isocode <> space AND kzkeh = 'X'
      ORDER BY isocode ASCENDING
               primary DESCENDING.

    DELETE ADJACENT DUPLICATES FROM et_units COMPARING isocode.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE et_unit_descriptions
      FROM t006a
      WHERE msehi IN it_unit_filter AND
            spras IN it_language_filter AND
          ( msehl <> '' OR mseht <> '' ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method Z_CL_CUSTOMIZING_EXTRACTOR->GET_TABLE_NAME
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_TABLE_NAME                  TYPE        STRING
* | [<-()] RV_TEXT                        TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_table_name.
    DATA lv_table_name TYPE string.

    CLEAR rv_text.

    lv_table_name = iv_table_name.
    TRANSLATE lv_table_name TO UPPER CASE.

    SELECT SINGLE ddtext FROM dd02t INTO rv_text
    WHERE tabname    = lv_table_name AND
          ddlanguage = sy-langu.

  ENDMETHOD.
ENDCLASS.
