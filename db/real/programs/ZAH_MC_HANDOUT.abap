*& Report  ZAH_MC_HANDOUT
*&
*& This report displays all questions and possible answers of
*& multiple choice table ZAH_MC in
*& - a printable Smart Form, or in
*& - a PDF document, or in
*& - a classical ABAP list
*&
*&---------------------------------------------------------------------*

REPORT  zah_mc_handout.
TYPE-POOLS: abap.
TABLES: sscrfields.

DATA:
  gt_zah_mc          TYPE TABLE OF zah_mc,
  gs_zah_mc          TYPE zah_mc,
  control_parameters TYPE ssfctrlop, " for Smart Forms
  output_options     TYPE ssfcompop,
  gs_pdf_params      TYPE sfpoutputparams,
  gv_form_func_mod   TYPE rs38l_fnam,
  gv_heading(70),
  gv_subheading(70),
  gv_host            TYPE string,
  gv_port            TYPE string,
  gv_prot            TYPE string,
  gv_show_more_options TYPE abap_bool,
  gv_button_text     TYPE text20.

CONSTANTS:
  gc_form_name       TYPE fpname VALUE 'ZAH_MC_HANDOUT',
  gc_quiz            TYPE string VALUE 'ZAH_MC',
  gc_bsp_alias       TYPE string VALUE '/quiz',  "#EC*
  gc_wd_alias        TYPE string VALUE '/multi'. "#EC*

* selection screen
SELECTION-SCREEN BEGIN OF BLOCK mc.
PARAMETERS:
pa_cours  TYPE zah_mc-course OBLIGATORY,
pa_lang   TYPE zah_mc-language DEFAULT sy-langu.
SELECT-OPTIONS:
so_num    FOR gs_zah_mc-nummer MODIF ID mor.
SELECTION-SCREEN END OF BLOCK mc.
SELECTION-SCREEN SKIP.

SELECTION-SCREEN BEGIN OF BLOCK start WITH FRAME TITLE text-s01.
PARAMETERS:
pa_ta  RADIOBUTTON GROUP rad MODIF ID mor,
pa_bsp RADIOBUTTON GROUP rad MODIF ID mor,
pa_wd  RADIOBUTTON GROUP rad MODIF ID mor DEFAULT 'X',
pa_rep RADIOBUTTON GROUP rad MODIF ID mor.
SELECTION-SCREEN END OF BLOCK start.
SELECTION-SCREEN SKIP.

SELECTION-SCREEN BEGIN OF BLOCK output WITH FRAME TITLE text-s02.
PARAMETERS:
pa_smfo RADIOBUTTON GROUP out DEFAULT 'X' USER-COMMAND form_type
 MODIF ID mor.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS
pa_pdf RADIOBUTTON GROUP out MODIF ID mor.
SELECTION-SCREEN COMMENT 3(3) text-s03 FOR FIELD pa_pdf MODIF ID mor.
SELECTION-SCREEN COMMENT pos_low(25) text-s04 FOR FIELD pa_ads
MODIF ID mor.
PARAMETERS:
pa_ads TYPE rfcdes-rfcdest MEMORY ID rfc
MATCHCODE OBJECT httpdestination
DEFAULT 'ADS'
MODIF ID mor.
SELECTION-SCREEN END OF LINE.
PARAMETERS: pa_list RADIOBUTTON GROUP out MODIF ID mor.
SELECTION-SCREEN END OF BLOCK output.
SELECTION-SCREEN SKIP.

PARAMETERS:
pa_key AS CHECKBOX DEFAULT abap_true MODIF ID mor.

SELECTION-SCREEN SKIP.

PARAMETERS:
pa_prnt  TYPE usr01-spld OBLIGATORY VALUE CHECK MEMORY ID spool_dev.

*&---------------------------------------------------------------------*
INITIALIZATION.
  GET PARAMETER ID 'SPOOL_DEV' FIELD pa_prnt.
  IF pa_prnt IS INITIAL.
    SELECT SINGLE spld
    FROM usr01
    INTO pa_prnt
    WHERE bname = sy-uname.

    IF pa_prnt IS INITIAL.
      pa_prnt = 'P280'.
    ENDIF.
  ENDIF.

  gv_button_text = 'More options'(mor).

AT SELECTION-SCREEN OUTPUT.
  GET PARAMETER ID 'MORE_OPTIONS' FIELD gv_show_more_options. "#EC*
  SET PF-STATUS 'SEL'.
  IF gv_show_more_options = abap_false.
    LOOP AT SCREEN.
      IF screen-group1 = 'MOR'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

AT SELECTION-SCREEN ON BLOCK mc.
  SELECT SINGLE * FROM zah_mc
  INTO gs_zah_mc
  WHERE course   = pa_cours AND
        language = pa_lang AND
        nummer   IN so_num.
  IF sy-subrc <> 0.
    MESSAGE e051(zah_nk). "course not available in logon language
  ENDIF.

*&---------------------------------------------------------------------*
AT SELECTION-SCREEN ON BLOCK output.
  IF pa_pdf = 'X'.
    IF pa_ads IS INITIAL.
      MESSAGE 'Bitte ADS eintragen'(e02) TYPE 'E'.
    ENDIF.

    SELECT SINGLE rfcdest
    FROM rfcdes
    INTO pa_ads
    WHERE rfcdest = pa_ads AND
    rfctype = 'G'. "http connection to external server
    IF sy-dbcnt <> 1.
      MESSAGE 'ADS-Eintrag existiert nicht'(e03) TYPE 'E'.
*   Enter valid RFC destination for Adobe document services
    ENDIF.
  ENDIF.

AT SELECTION-SCREEN.
  CASE sscrfields-ucomm.
    WHEN 'TOGGLE'.
      IF gv_show_more_options = abap_false.
        gv_button_text = 'Fewer options'(les).
        gv_show_more_options = abap_true.
      ELSE.
        gv_show_more_options = abap_false.
        gv_button_text = 'More options'(mor).
      ENDIF.
  ENDCASE.
  SET PARAMETER ID 'MORE_OPTIONS' FIELD gv_show_more_options. "#EC*

*&---------------------------------------------------------------------*
START-OF-SELECTION.
* determine headings to be used inside form
  CONCATENATE 'Multiple Choice zum Kurs'(h01) pa_cours
  INTO gv_heading SEPARATED BY space.

  IF pa_bsp IS NOT INITIAL.
    DATA:
          gv_url TYPE string,
          port TYPE string,
          dummy TYPE string,
          pagename TYPE o2pagename.
    pagename-applname = gc_quiz.
    pagename-pagename = 'START_HTM'.
    CALL METHOD cl_o2_helper=>generate_url_for_page
      EXPORTING
        p_page        = pagename
        p_secure_http = space
      IMPORTING
        p_url         = gv_url
      EXCEPTIONS
        OTHERS        = 1.
    SPLIT gv_url AT '/sap' INTO gv_url dummy.
    CONCATENATE gv_url gc_bsp_alias INTO gv_url.
  ENDIF.

  IF pa_wd IS NOT INITIAL.
    CALL METHOD cl_wd_utilities=>construct_wd_url
      EXPORTING
        application_name = gc_quiz
      IMPORTING
        out_host         = gv_host
        out_port         = gv_port
        out_protocol     = gv_prot.
    CONCATENATE gv_prot '://' gv_host ':' gv_port gc_wd_alias
      INTO gv_url.
  ENDIF.

  CASE 'X'.
    WHEN pa_ta.
      CONCATENATE 'Online-Transaktion zum Testen: ZAH_MC_'(h03) pa_cours
      INTO gv_subheading.
    WHEN pa_rep.
      gv_subheading = 'Report zum Testen: ZAH_MAC_ALV'(h04).
    WHEN pa_bsp OR pa_wd.
      CONCATENATE 'Homepage zum Testen:'(h02) gv_url
      INTO gv_subheading SEPARATED BY space.
  ENDCASE.

* data retrieval
  SELECT *
  FROM zah_mc
  INTO TABLE gt_zah_mc
  WHERE course = pa_cours AND
  language = pa_lang AND
  nummer IN so_num.
  IF sy-dbcnt = 0.
    WRITE: 'No entries found in table ZAH_MC'(e01).
  ELSE.

    SORT gt_zah_mc BY nummer.
*make sure the questions are numbered continuously
    LOOP AT gt_zah_mc INTO gs_zah_mc.
      gs_zah_mc-nummer = sy-tabix.
      MODIFY gt_zah_mc FROM gs_zah_mc TRANSPORTING nummer.
    ENDLOOP.



* Forms processing
    CASE 'X'.
      WHEN pa_smfo.
* Smart Form will be used
        CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
          EXPORTING
            formname = gc_form_name
          IMPORTING
            fm_name  = gv_form_func_mod.

        control_parameters-no_dialog = 'X'.
        control_parameters-preview = 'X'.
        output_options-tddest = pa_prnt.

      WHEN pa_pdf.
*     PDF-based form will be used
        gs_pdf_params-nodialog = 'X'.
        gs_pdf_params-preview = 'X'.
        gs_pdf_params-dest = pa_prnt.
        gs_pdf_params-connection = pa_ads.
        TRY.
            CALL FUNCTION 'FP_FUNCTION_MODULE_NAME'
              EXPORTING
                i_name     = gc_form_name
              IMPORTING
                e_funcname = gv_form_func_mod.

            CALL FUNCTION 'FP_JOB_OPEN'
              CHANGING
                ie_outputparams = gs_pdf_params
              EXCEPTIONS
                OTHERS          = 5.

            IF sy-subrc <> 0.
              MESSAGE 'Probleme mit dem ADS'(e04) TYPE 'E'.
            ENDIF.

          CATCH cx_fp_api_internal.
            MESSAGE 'Probleme mit dem ADS'(e04) TYPE 'E'.
          CATCH cx_fp_api_repository.
            MESSAGE e004(bc480) WITH gc_form_name.
*           Kein aktives Formular &1 vorhanden

          CATCH cx_root.
        ENDTRY.
      WHEN pa_list.
        WRITE: / gv_heading, / gv_subheading.
        SKIP 2.
        LOOP AT gt_zah_mc INTO gs_zah_mc.
          WRITE: /(2)  sy-tabix, gs_zah_mc-question.
          IF pa_key = 'X'.
            WRITE:
            / gs_zah_mc-key_1_to_4(1), gs_zah_mc-answer1,
            / gs_zah_mc-key_1_to_4+1(1), gs_zah_mc-answer2,
            / gs_zah_mc-key_1_to_4+2(1), gs_zah_mc-answer3,
            / gs_zah_mc-key_1_to_4+3(1), gs_zah_mc-answer4, /.
          ELSE.
            WRITE:
            / gs_zah_mc-answer1,
            / gs_zah_mc-answer2,
            / gs_zah_mc-answer3,
            / gs_zah_mc-answer4, /.
          ENDIF.
        ENDLOOP.
        EXIT.
    ENDCASE.

    IF gv_form_func_mod IS INITIAL.
      MESSAGE e004(bc480) WITH gc_form_name.
*     Kein aktives Formular &1 vorhanden
    ENDIF.


    CALL FUNCTION gv_form_func_mod
      EXPORTING
        user_settings      = space
        control_parameters = control_parameters
        output_options     = output_options
        it_zah_mc          = gt_zah_mc
        iv_heading         = gv_heading
        iv_subheading      = gv_subheading
        iv_with_solutions  = pa_key
        iv_url             = gv_url
      EXCEPTIONS
        OTHERS             = 1.
    IF sy-subrc <> 0.
      MESSAGE 'Probleme bei der Formularprozessierung'(e05) TYPE 'E'.
    ENDIF.

    IF pa_pdf = 'X'.
      CALL FUNCTION 'FP_JOB_CLOSE'
        EXCEPTIONS
          OTHERS = 1.
      IF sy-subrc <> 0.
        MESSAGE 'Probleme bei der Formularprozessierung'(e05) TYPE 'E'.
      ENDIF.
    ENDIF.
  ENDIF.  " data available in table ZAH_MC
