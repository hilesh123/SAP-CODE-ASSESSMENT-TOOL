*&---------------------------------------------------------------------*
*& Report  ZAP_MTM_PERS03
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZAP_MTM_PERS03.

PARAMETERS: P_EDATE TYPE SY-DATUM DEFAULT SY-DATUM.
PARAMETERS: P_HORI TYPE SY-DATUM DEFAULT SY-DATUM.
PARAMETERS: P_EVAL TYPE JBREVAL_D DEFAULT 'ES01'.

DATA:   KEYF_ENGINE TYPE REF TO IF_EX_FTBB_KEYF_ENGINE,
L_EXIT_NAME     TYPE EXIT_DEF VALUE 'FTBB_KEYF_ENGINE',
LS_VTBFHA TYPE VTBFHA,
LS_VTBFHAZU TYPE VTBFHAZU.

DATA: LT_FHAPO TYPE FTR_FHAPO.
DATA: LT_RESULT TYPE FTBB_KF_VALUE_RESULT_T.
DATA: LT_METHOD TYPE TVM_METH_TAB.
DATA:LS_METHOD TYPE  VTVFIMA.   "LIKE LINE OF lt_method.

DATA: LT_MEO TYPE TVM_MEO_TAB.
DATA: LT_ERROR TYPE BAPIERR_T.

DATA: LT_FINKO TYPE TBFINKO.


LS_METHOD-METHODE = '100'.
APPEND LS_METHOD TO LT_METHOD.
LS_METHOD-METHODE = '105'.
APPEND LS_METHOD TO LT_METHOD.


DATA: LT_FOB TYPE TABLE OF JBRFOB.
DATA: LS_FOB TYPE JBRFOB.


DATA: LO_KEYF_MANAGER TYPE REF TO ZCL_KEYF_MANAGER.
DATA: LT_RESULT_E TYPE ZKEYF_RESULT_T.

DATA: LT_COEX TYPE TABLE OF TEXT_CTY_EXPOS.
FIELD-SYMBOLS: <FS_COEX> TYPE TEXT_CTY_EXPOS.

SELECT * FROM TEXT_CTY_EXPOS INTO TABLE LT_COEX WHERE EXP_GRP_IND = 'F'.

SORT LT_COEX BY COMPANY_CODE
EXPOSURE_ID.
DELETE ADJACENT DUPLICATES FROM LT_COEX COMPARING COMPANY_CODE
EXPOSURE_ID.




CREATE OBJECT LO_KEYF_MANAGER.

DATA: LS_ZMTMPERS TYPE ZMTMPERS.

DATA: LS_MTM TYPE ZCMM_MTM_01.


FIELD-SYMBOLS: <FS_RSULT_E> LIKE LINE OF LT_RESULT_E.

LOOP AT LT_COEX ASSIGNING <FS_COEX>.   " WHERE product_type = '70D'.

* <fs_coex>-exposure_id = '0000000002557'.

  SELECT SINGLE * FROM VTBFHA INTO LS_VTBFHA
                              WHERE BUKRS = <FS_COEX>-COMPANY_CODE
                                AND RFHA = <FS_COEX>-EXPOSURE_ID.
  IF SY-SUBRC = 0.
    CASE  LS_VTBFHA-SANLF.
      WHEN '700'.

        DATA: LR_BUKRS TYPE TRGR_COMPANY_CODE,
              LR_CLASS TYPE TRGR_SECURITY_ID,
              LR_PT TYPE TRGR_PRODUCT_TYPE,
              LR_PA TYPE TRGR_POSITION_ACCOUNT,
              LR_OBJ TYPE TRGR_OBJECT_NUMBER,
              LR_POS TYPE TRFY_CLASS_POS_T.


        DATA: LS_BUKRS LIKE LINE OF LR_BUKRS.
        LS_BUKRS-SIGN = 'I'.
        LS_BUKRS-OPTION = 'EQ'.
        LS_BUKRS-LOW = LS_VTBFHA-BUKRS.
        APPEND LS_BUKRS TO LR_BUKRS.

        DATA: LS_CLASS LIKE LINE OF LR_CLASS.
        LS_CLASS-SIGN = 'I'.
        LS_CLASS-OPTION = 'EQ'.
        LS_CLASS-LOW = LS_VTBFHA-RANL.
        APPEND LS_CLASS TO LR_CLASS.

        DATA: LS_PT LIKE LINE OF LR_PT.
        LS_PT-SIGN = 'I'.
        LS_PT-OPTION = 'EQ'.
        LS_PT-LOW = LS_VTBFHA-SGSART.
        APPEND LS_PT TO LR_PT.

        DATA: LS_PA LIKE LINE OF LR_PA.
        LS_PA-SIGN = 'I'.
        LS_PA-OPTION = 'EQ'.
        LS_PA-LOW = LS_VTBFHA-POSACC.
        APPEND LS_PA TO LR_PA.



        TRY.
            CA_CLASS_POSITION_TRF=>AGENT->READ_MULTIPLE_BY_RANGES(
                 EXPORTING  IM_RAN_COMPANY_CODE      =  LR_BUKRS
                            IM_RAN_CLASS_ID          =  LR_CLASS
                            IM_RAN_PRODUCT_TYPE      =  LR_PT
                            IM_RAN_POSITION_ACCOUNT  =  LR_PA
                 RECEIVING  RE_TAB_POSITIONS         =  LR_POS
                 EXCEPTIONS OTHERS = 0 ).

          CATCH CX_ROOT.

        ENDTRY.
*break-point.




        DATA: LS_POS LIKE LINE OF LR_POS.

        DATA: LT_POS_DISP TYPE  TRFY_CLASS_POS_W_VALUES.
        DATA:LS_POS_DISP LIKE LINE OF LT_POS_DISP.

        DATA:
            LT_CALC_POSITIONS   TYPE  TRFY_CALC_POS.

        FIELD-SYMBOLS:

            <LO_CALC_POSITION>  TYPE  REF TO CL_CALCULATION_POSITION_TRF .

        DATA:  LV_LOT_ID           TYPE  TPM_LOT_ID,
               LS_LOT_DETAILS      TYPE  TRQS_LOT_ATTR ,
              LS_CALC_POS_LIST    TYPE  TRFS_CALC_POS_LIST.

        LOOP AT LR_POS INTO LS_POS.

          LT_POS_DISP  =  CL_MANAGER_TRF=>CLS_GET_MANAGER_TRF( )->READ_CLASS_POSITIONS_W_VALUES(
                                      IM_TAB_CLASS_POSITIONS  =  LR_POS    " it_class_positions
                                      IM_DATE                 =  SY-DATUM ).   "iv_date


          LOOP AT LT_POS_DISP INTO LS_POS_DISP.

            LT_CALC_POSITIONS = LS_POS_DISP-CLASS_POSITION->GETU_TAB_CALC_POSITIONS_OBJ( ).

            LOOP AT LT_CALC_POSITIONS ASSIGNING <LO_CALC_POSITION>.
              CLEAR LS_CALC_POS_LIST.
              LS_CALC_POS_LIST-CALC_POSITION = <LO_CALC_POSITION>.
*__________________________________________________________
*   get deal number
              LV_LOT_ID = <LO_CALC_POSITION>->GETU_LOT( ).
              IF LV_LOT_ID IS NOT INITIAL.
*     Get the LOT details
                CALL FUNCTION 'TPM_TRQ_GET_LOT_ATTR_ALL'
                  EXPORTING
                    IM_LOT_ID     = LV_LOT_ID
                  IMPORTING
                    EX_LOT_ATTR   = LS_LOT_DETAILS
                  EXCEPTIONS
                    NO_DATA_FOUND = 1
                    OTHERS        = 2.

*          break-point.

                IF LS_LOT_DETAILS-LOTGENERATION_DEALNR = LS_VTBFHA-RFHA.
                  LS_FOB-OBJNR  =  <LO_CALC_POSITION>->GETU_OBJNR( ).
                  APPEND LS_FOB TO LT_FOB.

                ENDIF.

              ENDIF.

            ENDLOOP.

          ENDLOOP.
        ENDLOOP.






      WHEN OTHERS.

        LS_FOB-OBJNR = LS_VTBFHA-OBJNR.
        APPEND LS_FOB TO LT_FOB.
    ENDCASE.





    LO_KEYF_MANAGER->GET_KEYFIGURE(
      EXPORTING
        IT_METHOD   = LT_METHOD
        IV_EVALDATE = P_EDATE   "'20130101'   "sy-datum  "  '20110215'
        IV_HORIZON  = P_HORI    "'20130101'   "sy-datum   " '20110215'
        IV_EVALCURR = 'USD'
        IV_EVALTYPE = P_EVAL  " 'DTAG'
        IT_FOB      = LT_FOB
      IMPORTING
        ET_RESULT   = LT_RESULT_E
           ).

    IF NOT LT_RESULT_E[] IS INITIAL.

      DELETE FROM ZMTMPERS WHERE OBJNR = LS_FOB-OBJNR
                             AND EVALDATE = P_EDATE
                             AND HORIZON = P_HORI
                             AND EVALTYPE = P_EVAL.

      LOOP AT LT_RESULT_E ASSIGNING <FS_RSULT_E>.

        MOVE-CORRESPONDING <FS_RSULT_E> TO LS_ZMTMPERS.
        MOVE-CORRESPONDING <FS_COEX> TO LS_ZMTMPERS.
        LS_ZMTMPERS-EVALTYPE = P_EVAL.
        LS_ZMTMPERS-EVALDATE = P_EDATE.
        LS_ZMTMPERS-HORIZON = P_HORI.
        INSERT ZMTMPERS FROM LS_ZMTMPERS.

        COMMIT WORK.

      ENDLOOP.



      CLEAR LS_MTM.



*GC_OBJTYP_COMM_EXPOSURE_POS  Constant  Public  Type  SWO_OBJTYP  Object Type 'BUS5115'




*GC_OBJTYP_COMM_SWAP  Constant  Public  Type  SWO_OBJTYP  Object Type 'BUS5810'


      CASE  LS_VTBFHA-SANLF.
        WHEN '800'.
*GC_OBJTYP_COMM_FWD Constant  Public  Type  SWO_OBJTYP  Object Type 'BUS5800'
          LS_MTM-OBJTYP = 'BUS5800'.
        WHEN '700'.
*GC_OBJTYP_COMM_FUTURE  Constant  Public  Type  SWO_OBJTYP  Object Type 'BUS5700'
          LS_MTM-OBJTYP = 'BUS5700'.
          MOVE-CORRESPONDING LS_VTBFHA TO LS_MTM.

          DATA: LV_BUPRC TYPE  WERTV9,
               LV_BBBETR TYPE  WERTV9.
          DATA: LS_FTR_FHAPO TYPE VTBFHAPO.
*VALUE(EV_EXT_REFERENCE) TYPE  TEXT30
          DATA: LV_QUANTITY TYPE  MENGE_D,
          LV_QUANTITY_UOM TYPE  MEINS.

          CALL FUNCTION 'ZVB_GET_FUTURE_DETAILS'
            EXPORTING
              IV_TRANSACTION   = LS_VTBFHA-RFHA
              IV_BUKRS         = LS_VTBFHA-BUKRS
            IMPORTING
              EV_EXT_REFERENCE = LS_MTM-TKONN_EX
              EV_QUANTITY      = LV_QUANTITY   "ls_mtm-COMMODITY_QUAN
              EV_QUANTITY_UOM  = LV_QUANTITY_UOM   "ls_mtm-COMMODITY_UOM
              ES_FIRST_FLOW    = LS_FTR_FHAPO
              EV_BUPRC         = LV_BUPRC "ls_mtm-KBETR_AMNT
              EV_BBBETR        = LV_BBBETR. " ls_mtm-BBBETR.

          LS_MTM-KBETR_AMNT = LV_BUPRC.
          LS_MTM-BBBETR = LV_BBBETR.
*  ls_mtm-COMMODITY_QUAN = lv_QUANTITY.
          LS_MTM-COMMODITY_ADJ = LV_QUANTITY.

          LS_MTM-COMMODITY_UOM = LV_QUANTITY_UOM .
          LS_MTM-DBESTAND =   LS_FTR_FHAPO-DBESTAND.
          LS_MTM-SFHAZBA  = LS_FTR_FHAPO-SFHAZBA.

        WHEN '750'.
*GC_OBJTYP_COMM_LISTED_OPTION Constant  Public  Type  SWO_OBJTYP  Object Type 'IF5750'
          LS_MTM-OBJTYP = 'IF5750'.

        WHEN '760'.
*GC_OBJTYP_COMM_OTC_OPTION  Constant  Public  Type  SWO_OBJTYP  Object Type 'IF5761'
          LS_MTM-OBJTYP = 'IF5761'.

        WHEN '810'.
*GC_OBJTYP_COMM_SWAP  Constant  Public  Type  SWO_OBJTYP  Object Type 'BUS5810'
          LS_MTM-OBJTYP = 'BUS5810'.

      ENDCASE.

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          INPUT  = <FS_COEX>-EXPOSURE_ID
        IMPORTING
          OUTPUT = LS_MTM-OBJID.


      READ TABLE LT_RESULT_E ASSIGNING <FS_RSULT_E> WITH KEY METHOD = '100'.
      IF SY-SUBRC = 0.
        LS_MTM-STWAE = <FS_RSULT_E>-CURR.
        LS_MTM-KWERT_DISC = <FS_RSULT_E>-AMOUNT.
      ENDIF.
      READ TABLE LT_RESULT_E ASSIGNING <FS_RSULT_E> WITH KEY METHOD = '105'.
      IF SY-SUBRC = 0.
        LS_MTM-STWAE = <FS_RSULT_E>-CURR.
        LS_MTM-KWERT = <FS_RSULT_E>-AMOUNT.
      ENDIF.

      DELETE FROM ZCMM_MTM_01 WHERE OBJTYP = LS_MTM-OBJTYP
                              AND OBJID = LS_MTM-OBJID.

      INSERT ZCMM_MTM_01 FROM LS_MTM.

      COMMIT WORK.


*****

* update_persistency( EXPORTING it_pricing_comm    = it_pricing_comm
*                                  it_komv            = it_komv
*                                  iv_tabname         = 'ZCMM_MTM_01'
*                                  iv_tabname_key     = 'ZCMM_MTM_01_K'
*                                  iv_extractor_struc = 'ZCMM_MTM_01_EXTR'
*                                  iv_datasource      = 'ZCMM_MTM_01'
*                        CHANGING  ct_mtm_value       = ct_mtm_value     ).
      DATA: LS_MTM_EXTR TYPE ZCMM_MTM_01_EXTR.
      DATA: LT_MTM_EXTR TYPE TABLE OF ZCMM_MTM_01_EXTR.


      CLEAR LT_MTM_EXTR.

      MOVE-CORRESPONDING LS_MTM TO LS_MTM_EXTR.
      APPEND LS_MTM_EXTR TO LT_MTM_EXTR.


      CALL FUNCTION 'CMM_MTM_BW_EXTRACTION_UPD'
        EXPORTING
          I_ISOURCE   = 'ZCMM_MTM_01'
          I_STRUCTURE = 'ZCMM_MTM_01_EXTR'
        TABLES
          IT_DATA     = LT_MTM_EXTR.



*****

    ENDIF.
  ENDIF.
  REFRESH LT_FOB.
*exit.

ENDLOOP.
