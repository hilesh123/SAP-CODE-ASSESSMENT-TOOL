*&---------------------------------------------------------------------*
*& Report  ZCM_MTM_PERS03_NEW
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zcm_mtm_pers03_new.

PARAMETERS: p_edate TYPE sy-datum DEFAULT sy-datum.
PARAMETERS: p_hori  TYPE sy-datum DEFAULT sy-datum.
PARAMETERS: p_eval  TYPE jbreval_d DEFAULT '0001'.
PARAMETERS: p_curr  TYPE waers DEFAULT 'USD'.


CLASS lcl_mtm_persist_upd DEFINITION.
  PUBLIC SECTION.
    METHODS constructor.

    METHODS calculate IMPORTING
                        iv_edate     TYPE dats
                        iv_hori      TYPE dats
                        iv_eval_curr TYPE waers
                        iv_eval_type TYPE jbreval_d.

  PRIVATE SECTION.
    TYPES:
      tty_objtyp TYPE RANGE OF swo_objtyp.

    DATA:
      mo_keyf_manager TYPE REF TO zcl_keyf_manager,
      mt_keyf_method  TYPE        tvm_meth_tab,
      mt_mtm_objtyp   TYPE        lcl_mtm_persist_upd=>tty_objtyp.

ENDCLASS.

CLASS lcl_mtm_persist_upd IMPLEMENTATION.
  METHOD constructor.
    DATA:
      ls_method     TYPE         vtvfima,
      ls_mtm_objtyp LIKE LINE OF me->mt_mtm_objtyp.

    ls_method-methode = '100'.
    APPEND ls_method TO me->mt_keyf_method.
    ls_method-methode = '105'.
    APPEND ls_method TO me->mt_keyf_method.

    ls_mtm_objtyp-sign = 'I'.
    ls_mtm_objtyp-option = 'EQ'.
    ls_mtm_objtyp-low = 'BUS5800'.
    APPEND ls_mtm_objtyp TO me->mt_mtm_objtyp.
    ls_mtm_objtyp-low = 'BUS5700'.
    APPEND ls_mtm_objtyp TO me->mt_mtm_objtyp.
    ls_mtm_objtyp-low = 'IF5750'.
    APPEND ls_mtm_objtyp TO me->mt_mtm_objtyp.
    ls_mtm_objtyp-low = 'IF5761'.
    APPEND ls_mtm_objtyp TO me->mt_mtm_objtyp.
    ls_mtm_objtyp-low = 'BUS5810'.
    APPEND ls_mtm_objtyp TO me->mt_mtm_objtyp.
    ls_mtm_objtyp-low = 'BUS5600'.
    APPEND ls_mtm_objtyp TO me->mt_mtm_objtyp.


    CREATE OBJECT me->mo_keyf_manager.
  ENDMETHOD.

  METHOD calculate.
    DATA:
      lt_upd_mtm         TYPE TABLE OF zcmm_mtm_01,
      lt_tbp_mtm         TYPE TABLE OF zcmm_mtm_01,
      lt_objnr           TYPE TABLE OF jbrfob,
      lt_result_e        TYPE          zkeyf_result_t,
      lt_mtm_extr        TYPE TABLE OF zcmm_mtm_01_extr,

      ls_objnr           TYPE          jbrfob,
      ls_result_e        LIKE LINE OF  lt_result_e,
      ls_mtm_extr        TYPE          zcmm_mtm_01_extr,

      lv_rfha            TYPE          tb_rfha,
      lv_highest_version TYPE          ftr_cty_expos_version.


    FIELD-SYMBOLS:
      <fs_tbp_mtm> TYPE zcmm_mtm_01.

** Select financial object types
    SELECT * FROM zcmm_mtm_01 INTO CORRESPONDING FIELDS OF TABLE lt_tbp_mtm
                                    WHERE version = '0000000000'
                                    AND   objtyp IN me->mt_mtm_objtyp.

    LOOP AT lt_tbp_mtm ASSIGNING <fs_tbp_mtm>.
** Get Financial Object Number
      CLEAR ls_objnr.
      CLEAR lt_objnr.
      CLEAR lv_rfha.
      CLEAR lv_highest_version.

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = <fs_tbp_mtm>-objid
        IMPORTING
          output = lv_rfha.

      SELECT SINGLE objnr FROM vtbfha INTO ls_objnr-objnr
                                            WHERE bukrs = <fs_tbp_mtm>-bukrs
                                            AND   rfha = lv_rfha.
      APPEND ls_objnr TO lt_objnr.

** Perform Key Figure calculation
      me->mo_keyf_manager->get_keyfigure(
             EXPORTING
                 it_method   = me->mt_keyf_method
                 iv_evaldate = iv_edate
                 iv_horizon  = iv_hori
                 iv_evalcurr = iv_eval_curr
                 iv_evaltype = iv_eval_type
                 it_fob      = lt_objnr
             IMPORTING
                 et_result   = lt_result_e ).
      IF lines( lt_result_e ) = 0.
        CONTINUE.
      ENDIF.

** Append initial line with new version number to to be updated list
      SELECT version FROM zcmm_mtm_01 INTO lv_highest_version
                                      WHERE objtyp = <fs_tbp_mtm>-objtyp
                                      AND   objid = <fs_tbp_mtm>-objid
                                      ORDER BY version ASCENDING.
      ENDSELECT.
      <fs_tbp_mtm>-version = lv_highest_version + 1.
      <fs_tbp_mtm>-version_max = <fs_tbp_mtm>-version.
      APPEND <fs_tbp_mtm> TO lt_upd_mtm.

** Now build up the new dataset
      <fs_tbp_mtm>-version_max = <fs_tbp_mtm>-version.
      <fs_tbp_mtm>-version = '0000000000'.
      <fs_tbp_mtm>-erdat = iv_edate.
      <fs_tbp_mtm>-end_of_day = iv_edate.
      READ TABLE lt_result_e INTO ls_result_e WITH KEY method = '100'.
      IF sy-subrc = 0.
        <fs_tbp_mtm>-stwae = ls_result_e-curr.
        <fs_tbp_mtm>-waerk = ls_result_e-curr.
        <fs_tbp_mtm>-kwert_disc = ls_result_e-amount.
      ENDIF.
      READ TABLE lt_result_e INTO ls_result_e WITH KEY method = '105'.
      IF sy-subrc = 0.
        <fs_tbp_mtm>-stwae = ls_result_e-curr.
        <fs_tbp_mtm>-waerk = ls_result_e-curr.
        <fs_tbp_mtm>-kwert = ls_result_e-amount.
      ENDIF.

      APPEND <fs_tbp_mtm> TO lt_upd_mtm.

** Update extractor
      CLEAR lt_mtm_extr.
      CLEAR ls_mtm_extr.

      MOVE-CORRESPONDING <fs_tbp_mtm> TO ls_mtm_extr.
      APPEND ls_mtm_extr TO lt_mtm_extr.


      CALL FUNCTION 'CMM_MTM_BW_EXTRACTION_UPD'
        EXPORTING
          i_isource   = 'ZCMM_MTM_01'
          i_structure = 'ZCMM_MTM_01_EXTR'
        TABLES
          it_data     = lt_mtm_extr.
    ENDLOOP.

    MODIFY zcmm_mtm_01 FROM TABLE lt_upd_mtm.
    COMMIT WORK.
  ENDMETHOD.
ENDCLASS.



START-OF-SELECTION.

  DATA:
    lo_mtm_persist_upd TYPE REF TO lcl_mtm_persist_upd.

  CREATE OBJECT lo_mtm_persist_upd.
  lo_mtm_persist_upd->calculate(
                              iv_edate     = p_edate
                              iv_hori      = p_hori
                              iv_eval_curr = p_curr
                              iv_eval_type = p_eval ).
