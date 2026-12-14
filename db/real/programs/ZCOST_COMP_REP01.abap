*&---------------------------------------------------------------------*
*& Report  ZCOST_COMP_REP01
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zcost_comp_rep01.

INCLUDE zcost_comp_rep01_selc.
INCLUDE zcost_comp_rep01_top.

TYPES: BEGIN OF ty_data,
         desc(50)         TYPE c,
         poski(24)        TYPE c,
         stufe            TYPE ps_stufe,
         wrttp            TYPE co_wrttp,
         kstar            TYPE kstar,
         objnr            TYPE j_objnr,
         gjahr            TYPE gjahr,
         unit             TYPE co_meinh,
         actual_period    TYPE bp_wpl,
         actual_to_date   TYPE bp_wpl,
         open_commitment  TYPE bp_wpl,
         total_commitment TYPE bp_wpl,
         etc              TYPE bp_wpl,
         eac              TYPE bp_wpl,
         eac_previous     TYPE bp_wpl,
         color            TYPE  c,
         t_color          TYPE lvc_t_scol,

       END OF ty_data,
       tt_data TYPE STANDARD TABLE OF ty_data.



IF p_wbs IS NOT INITIAL.



  TYPES: BEGIN OF ty_prps_temp,
           pspnr    TYPE  ps_posnr,
           posid(8) TYPE  n,
           post1    TYPE  ps_post1,
           objnr    TYPE  j_objnr,
           psphi    TYPE  ps_psphi,
           poski    TYPE  ps_poski,
           vernr    TYPE  ps_vernr,
           stufe    TYPE  ps_stufe,
         END OF ty_prps_temp.

  TYPES: BEGIN OF ty_conv_posid,
           posid TYPE ps_psp_ele,
         END OF ty_conv_posid.

  TYPES: BEGIN OF ty_objnr,
           objnr     TYPE  bp_objekt,
           projn(24) TYPE c,
         END OF ty_objnr,
         tt_objnr TYPE STANDARD TABLE OF ty_objnr.



  DATA: lt_prps_wbs        TYPE STANDARD TABLE OF prps,
        ls_prps_wbs        TYPE prps,
        lv_psphi_wbs       TYPE string,
        lv_proj_wbs(8)     TYPE n,
        lv_posid_wbs       TYPE ps_posid,
        lt_proj_wbs        TYPE STANDARD TABLE OF proj,
        ls_proj_wbs        TYPE proj,
        lv_psphi           TYPE string,
        lv_proj1(8)        TYPE n,
        lt_bapi_hier       TYPE STANDARD TABLE OF bapi_wbs_hierarchie,
        ls_bapi_hier       TYPE bapi_wbs_hierarchie,
        lt_bapi_msg        TYPE STANDARD TABLE OF bapi_meth_message,
        lt_prps_wbs01      TYPE STANDARD TABLE OF ty_prps_temp,
        ls_conv_posid      TYPE ty_conv_posid,
        lt_conv_posid      TYPE STANDARD TABLE OF ty_conv_posid,
        ls_prps_wbs01      TYPE ty_prps_temp,
        lt_afvc_proj       TYPE STANDARD TABLE OF afvc,
        ls_afvc_proj       TYPE afvc,
        lv_projn(24)       TYPE c,
        lt_objnr_proj      TYPE STANDARD TABLE OF ty_objnr,
        ls_objnr_proj      TYPE ty_objnr,
        lv_year1(4)        TYPE c,
        lv_year2(4)        TYPE c,
        lt_rpsco_wbs       TYPE STANDARD TABLE OF rpsco,
        ls_rpsco_wbs       TYPE rpsco,
        lt_cosp_wbs        TYPE STANDARD TABLE OF cosp,
        ls_cosp_wbs        TYPE cosp,
        lt_data_proj       TYPE STANDARD TABLE OF ty_data,
        ls_data_proj       TYPE ty_data,
        lt_data_proj_fin   TYPE STANDARD TABLE OF ty_data,
        ls_data_proj_fin   TYPE ty_data,
        ls_data_proj_child TYPE ty_data,
        lt_csku            TYPE STANDARD TABLE OF csku,
        ls_csku            TYPE csku,
        lt_cosp_temp       TYPE STANDARD TABLE OF cosp.

*  CALL FUNCTION 'CONVERSION_EXIT_ABPSN_INPUT'
*    EXPORTING
*      input  = p_wbs
*    IMPORTING
*      output = lv_posid_wbs.

  CALL FUNCTION 'CONVERSION_EXIT_KONPD_INPUT'
    EXPORTING
      input  = p_wbs
    IMPORTING
      output = lv_posid_wbs.

  SELECT * FROM prps INTO TABLE lt_prps_wbs WHERE psphi EQ lv_posid_wbs. "AND
  "stufe = 2.
  IF sy-subrc EQ 0.
*    READ TABLE lt_prps_wbs INTO ls_prps_wbs INDEX 1.
*    IF sy-subrc EQ 0.
*      CLEAR lv_psphi.
*      CALL FUNCTION 'CONVERSION_EXIT_KONPD_OUTPUT'
*        EXPORTING
*          input  = ls_prps_wbs-psphi
*        IMPORTING
*          output = lv_psphi_wbs.

*      CLEAR lv_proj1.
*      CALL FUNCTION 'CONVERSION_EXIT_KONPD_INPUT'
*        EXPORTING
*          input  = lv_psphi_wbs
*        IMPORTING
*          output = lv_proj_wbs.
*      IF lv_proj_wbs IS NOT INITIAL.
*        CLEAR lt_prps_wbs.
*        SELECT * FROM prps INTO TABLE lt_prps_wbs WHERE psphi = lv_proj_wbs.
*        IF sy-subrc EQ 0.
*          SORT lt_prps_wbs BY pspnr poski stufe.
    READ TABLE lt_prps_wbs INTO ls_prps_wbs WITH KEY stufe = 1.
    IF sy-subrc EQ 0.
* Get the WBS elements using BAPI
      CALL FUNCTION 'BAPI_PROJECT_GETINFO'
        EXPORTING
          project_definition     = ls_prps_wbs-posid
        TABLES
          e_wbs_hierarchie_table = lt_bapi_hier
          e_message_table        = lt_bapi_msg.

      SELECT * FROM proj INTO TABLE lt_proj_wbs WHERE pspid EQ ls_prps_wbs-posid.
      IF sy-subrc EQ 0.
        SORT lt_proj_wbs BY pspnr.
      ENDIF.

      LOOP AT lt_prps_wbs INTO ls_prps_wbs.
        MOVE ls_prps_wbs-pspnr TO ls_prps_wbs01-pspnr.
        MOVE ls_prps_wbs-posid TO ls_prps_wbs01-posid.
        MOVE ls_prps_wbs-post1 TO ls_prps_wbs01-post1.
        MOVE ls_prps_wbs-objnr TO ls_prps_wbs01-objnr.
        MOVE ls_prps_wbs-psphi TO ls_prps_wbs01-psphi.
        MOVE ls_prps_wbs-vernr TO ls_prps_wbs01-vernr.
        MOVE ls_prps_wbs-stufe TO ls_prps_wbs01-stufe.
        MOVE ls_prps_wbs-poski TO ls_prps_wbs01-poski.
        APPEND ls_prps_wbs01 TO lt_prps_wbs01.
        CLEAR ls_prps_wbs01.
      ENDLOOP.

    ENDIF.
*        ENDIF.
*      ENDIF.
*    ENDIF.
  ENDIF.
ENDIF.

IF lt_prps_wbs01 IS NOT INITIAL.
  SORT lt_prps_wbs01 BY stufe.

* Convert Posid from PRPS to pass in AFVC
  LOOP AT lt_prps_wbs01 INTO ls_prps_wbs01.

    CALL FUNCTION 'CONVERSION_EXIT_ABPSP_INPUT'
      EXPORTING
        input  = ls_prps_wbs01-poski
      IMPORTING
        output = ls_conv_posid-posid.

    IF sy-subrc EQ 0.
      APPEND ls_conv_posid TO lt_conv_posid.
    ENDIF.
  ENDLOOP.
ENDIF.
IF lt_conv_posid IS NOT INITIAL.
* Get OBJNR from AFVC
  SELECT * FROM afvc INTO TABLE lt_afvc_proj FOR ALL ENTRIES IN lt_conv_posid WHERE
                                            projn = lt_conv_posid-posid.
  IF sy-subrc EQ 0.
    SORT lt_afvc_proj BY aufpl aplzl.
  ENDIF.
ENDIF.
* Collect OBJNR from PRPS and AFVC
IF lt_afvc_proj IS NOT INITIAL.

  LOOP AT lt_afvc_proj INTO ls_afvc_proj.

* Get WBS element based on projn in AFVC
    CLEAR: lv_projn.
    CALL FUNCTION 'CONVERSION_EXIT_ABPSP_OUTPUT'
      EXPORTING
        input  = ls_afvc_proj-projn
      IMPORTING
        output = lv_projn.

    ls_objnr_proj-objnr = ls_afvc_proj-objnr.
    ls_objnr_proj-projn = lv_projn.
    APPEND ls_objnr_proj TO lt_objnr_proj.
    CLEAR ls_objnr_proj.
  ENDLOOP.
ENDIF.
IF lt_prps_wbs01 IS NOT INITIAL.
  LOOP AT lt_prps_wbs01 INTO ls_prps_wbs01.
    ls_objnr_proj-objnr = ls_prps_wbs01-objnr.
    ls_objnr_proj-projn = ls_prps_wbs01-poski.
    APPEND ls_objnr_proj TO lt_objnr_proj.
    CLEAR ls_objnr_proj.
  ENDLOOP.
ENDIF.

IF lt_objnr_proj IS NOT INITIAL.
  READ TABLE lt_proj_wbs INTO ls_proj_wbs INDEX 1.
  IF sy-subrc EQ 0.
    MOVE ls_proj_wbs-plfaz(4) TO lv_year1.
    MOVE ls_proj_wbs-plsez(4) TO lv_year2.
    RANGES: year FOR rpsco-gjahr.
    year-sign = 'I'.
    year-option = 'BT'.
    year-low = lv_year1.
    year-high = lv_year2.
    APPEND year.
  ENDIF.
  SELECT * FROM rpsco INTO TABLE lt_rpsco_wbs FOR ALL ENTRIES IN lt_objnr_proj
                                          WHERE objnr = lt_objnr_proj-objnr AND
                                                gjahr IN year.

  SELECT * FROM cosp INTO TABLE lt_cosp_wbs FOR ALL ENTRIES IN lt_objnr_proj
                                            WHERE objnr = lt_objnr_proj-objnr AND
                                                gjahr IN year.

  FIELD-SYMBOLS: <ls_cosp> TYPE cosp.
  lt_cosp_temp = lt_cosp_wbs.
  CLEAR lt_cosp_wbs.

  LOOP AT lt_cosp_temp INTO ls_cosp_wbs.
    UNASSIGN <ls_cosp>.
    READ TABLE lt_cosp_wbs ASSIGNING <ls_cosp> WITH KEY objnr = ls_cosp_wbs-objnr
                                                        kstar = ls_cosp_wbs-kstar.
    IF <ls_cosp> IS ASSIGNED.
      <ls_cosp>-wtg001 = <ls_cosp>-wtg001 + ls_cosp_wbs-wtg001.
      <ls_cosp>-wtg002 = <ls_cosp>-wtg002 + ls_cosp_wbs-wtg002.
      <ls_cosp>-wtg003 = <ls_cosp>-wtg003 + ls_cosp_wbs-wtg003.
      <ls_cosp>-wtg004 = <ls_cosp>-wtg004 + ls_cosp_wbs-wtg004.
      <ls_cosp>-wtg005 = <ls_cosp>-wtg005 + ls_cosp_wbs-wtg005.
      <ls_cosp>-wtg006 = <ls_cosp>-wtg006 + ls_cosp_wbs-wtg006.
      <ls_cosp>-wtg007 = <ls_cosp>-wtg007 + ls_cosp_wbs-wtg007.
      <ls_cosp>-wtg008 = <ls_cosp>-wtg008 + ls_cosp_wbs-wtg008.
      <ls_cosp>-wtg009 = <ls_cosp>-wtg009 + ls_cosp_wbs-wtg009.
      <ls_cosp>-wtg010 = <ls_cosp>-wtg010 + ls_cosp_wbs-wtg010.
      <ls_cosp>-wtg011 = <ls_cosp>-wtg011 + ls_cosp_wbs-wtg011.
      <ls_cosp>-wtg012 = <ls_cosp>-wtg012 + ls_cosp_wbs-wtg012.

    ELSE.
      APPEND INITIAL LINE TO lt_cosp_wbs ASSIGNING <ls_cosp>.
      <ls_cosp> = ls_cosp_wbs.
    ENDIF.
  ENDLOOP.

  SELECT * FROM csku INTO TABLE lt_csku FOR ALL ENTRIES IN lt_cosp_wbs
                                            WHERE kstar = lt_cosp_wbs-kstar AND
                                                  spras = 'EN' AND
                                                  ktopl = 'CAUS'.

  PERFORM get_values USING  ls_prps_wbs01-poski
                            lt_prps_wbs
                            lt_bapi_hier
                            lt_proj_wbs
                            lt_rpsco_wbs
                            lt_cosp_wbs
                            lt_objnr_proj
                   CHANGING lt_data_proj.

  DATA: lt_data_seg   TYPE STANDARD TABLE OF ty_data,
        ls_data_seg   TYPE ty_data,
        lt_data_seg01 TYPE STANDARD TABLE OF ty_data,
        ls_data_seg01 TYPE ty_data.

  lt_data_seg = lt_data_proj.
****************************************************************************
  FIELD-SYMBOLS: <ls_cosp1> TYPE ty_data.
  lt_data_seg = lt_data_proj.
  CLEAR lt_data_proj.

  LOOP AT lt_data_seg INTO ls_data_seg.
    UNASSIGN <ls_cosp1>.
    READ TABLE lt_data_proj ASSIGNING <ls_cosp1> WITH KEY poski = ls_data_seg-poski
                                                         kstar = ls_data_seg-kstar.
    IF <ls_cosp1> IS ASSIGNED.
      <ls_cosp1>-actual_period  = <ls_cosp1>-actual_period  + ls_data_seg-actual_period .
      <ls_cosp1>-actual_to_date = <ls_cosp1>-actual_to_date + ls_data_seg-actual_to_date.
      <ls_cosp1>-open_commitment = <ls_cosp1>-open_commitment + ls_data_seg-open_commitment.
      <ls_cosp1>-total_commitment = <ls_cosp1>-total_commitment + ls_data_seg-total_commitment.
      <ls_cosp1>-etc = <ls_cosp1>-etc + ls_data_seg-etc.
      <ls_cosp1>-eac = <ls_cosp1>-eac + ls_data_seg-eac.
      <ls_cosp1>-eac_previous = <ls_cosp1>-eac_previous + ls_data_seg-eac_previous.

    ELSE.
      APPEND INITIAL LINE TO lt_data_proj ASSIGNING <ls_cosp1>.
      <ls_cosp1> = ls_data_seg.
    ENDIF.
  ENDLOOP.

****************************************************************************


  DATA: lv_root               TYPE ps_posid.
  CLEAR ls_bapi_hier.
  READ TABLE lt_bapi_hier INTO ls_bapi_hier WITH KEY up = space.
  IF sy-subrc = 0.
    lv_root = ls_bapi_hier-wbs_element.
  ENDIF.
  PERFORM calc_child_total USING lt_bapi_hier lv_root CHANGING lt_data_proj.

  LOOP AT lt_data_proj INTO ls_data_proj WHERE stufe = 2.

    CLEAR ls_data_proj_fin.
    ls_data_proj_fin-desc = ls_data_proj-desc.
    APPEND ls_data_proj_fin TO lt_data_proj_fin.

    "loop 3rd level
    CLEAR ls_bapi_hier.
    LOOP AT lt_bapi_hier INTO ls_bapi_hier WHERE up = ls_data_proj-poski.
      CLEAR ls_data_proj_child.
      READ TABLE lt_data_proj INTO ls_data_proj_child WITH KEY poski = ls_bapi_hier-wbs_element.
      IF sy-subrc = 0.
        CLEAR ls_data_proj_fin.
        ls_data_proj_fin-desc = ls_data_proj_child-desc.
        APPEND ls_data_proj_fin TO lt_data_proj_fin.
**        CLEAR ls_data_proj_child-desc.
**        APPEND ls_data_proj_child TO lt_data_proj_fin.
      ENDIF.
      LOOP AT lt_data_proj INTO ls_data_proj_child WHERE poski = ls_bapi_hier-wbs_element AND kstar IS NOT INITIAL.
        READ TABLE lt_csku INTO ls_csku WITH KEY kstar = ls_data_proj_child-kstar.
        ls_data_proj_child-desc = ls_csku-ktext.
        APPEND ls_data_proj_child TO lt_data_proj_fin.
      ENDLOOP.
    ENDLOOP.

    "add parent data in ALV
    CLEAR ls_data_proj_fin.
    ls_data_proj_fin-desc = ls_data_proj-desc.
    ls_data_proj_fin-color = 'X'.
    APPEND ls_data_proj_fin TO lt_data_proj_fin.
    ls_data_proj-color = 'X'.
    CLEAR ls_data_proj-desc.
    APPEND ls_data_proj TO lt_data_proj_fin.
  ENDLOOP.
  IF lt_data_proj_fin IS NOT INITIAL.
    PERFORM show_alv USING lt_data_proj_fin.
  ENDIF.
ENDIF.


INCLUDE zcost_comp_rep01_f01.
