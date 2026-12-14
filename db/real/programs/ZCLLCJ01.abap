************************************************************************
*
*                         LIBRO DE CAJA
*
************************************************************************
REPORT ZCLLCJ01
  MESSAGE-ID ZC
  LINE-SIZE 132
  NO STANDARD PAGE HEADING.
*
TABLES: SKA1,
        SKB1,
        SKC1A,
        GLT0,
        BKPF,
        BSEG,
        SKAT,
        TGSB,
        TGSBT,
        T001.
*
DATA:
     V_UNIDAD(1) TYPE N VALUE 0,
     V_DIA(2) TYPE C,
     V_ANO_ANTERIOR LIKE SKC1A-GJAHR,
     V_DESCUNI(25) TYPE C,
     V_ACUM_DIA  LIKE GLT0-HSLVT,
     V_ULT_FEC  LIKE BSEG-AUGDT,
    V_SALDO_DEBITO LIKE GLT0-HSLVT,
     V_SALDO_CREDITO LIKE GLT0-HSLVT,
     V_SALDO   LIKE GLT0-HSLVT,
     V_DEBE    LIKE GLT0-HSLVT,
     V_HABER   LIKE GLT0-HSLVT,

     BEGIN OF TABLA OCCURS 100,
       T_BUDAT  LIKE BSIS-BUDAT,
       T_HKONT  LIKE BSIS-HKONT,
       T_SHKZG  LIKE BSIS-SHKZG,
       T_BELNR  LIKE BSIS-BELNR,
       T_DMBTR  LIKE GLT0-HSLVT,
       T_DEBE   LIKE GLT0-HSLVT,
       T_HABER  LIKE GLT0-HSLVT,
     END OF TABLA,

     FECHA-DIARIA LIKE BSIS-BUDAT,
     BEGIN OF NAMES OCCURS 12,
        MES(10),
     END OF NAMES,
* variable para obtener saldo anterior.
     v_tope like bsis-monat,
     V_ACUM_DEB LIKE GLT0-HSLVT,
     V_ACUM_CRE LIKE GLT0-HSLVT,
     v_suma-deb like glt0-hslvt,
     v_suma-cre like glt0-hslvt,
     V_SUMA     LIKE GLT0-HSLVT.
*  Cuenta a analizar
RANGES:  TB_HKONT FOR BSEG-HKONT.
DATA: BEGIN OF TB_SALDOS OCCURS 40,
      T_HKONT LIKE BSEG-HKONT,
      T_DEBE  LIKE GLT0-HSLVT,
      T_HABER LIKE GLT0-HSLVT,
      T_SALDO LIKE GLT0-HSLVT,
      T_NAME  LIKE SKAT-TXT20,
     END OF TB_SALDOS.

************************************************************************
* VALIDACIONES DE PANTALLA
************************************************************************
SELECTION-SCREEN BEGIN OF BLOCK ZC_1 WITH FRAME TITLE TEXT-B01.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(31) TEXT-MES.
PARAMETERS : P_MES LIKE BKPF-MONAT OBLIGATORY DEFAULT  SY-DATUM+4(2),
             P_EJERCI LIKE BKPF-GJAHR OBLIGATORY DEFAULT SY-DATUM(4).
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(31) TEXT-DIV.
PARAMETERS: P_GSBER LIKE BSEG-GSBER.   "division.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(31) TEXT-FEC.
PARAMETERS:  P_FECHA LIKE BKPF-BUDAT.  "Fecha contable.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(31) TEXT-DEF.
PARAMETERS:
      P_DEF(1).                        "Marca impr. Def.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(31) TEXT-CUI.
PARAMETERS:
      P_CUI TYPE I.                    "Correlativo Unico Interno
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK ZC_1.

AT SELECTION-SCREEN ON P_MES.
  PERFORM CHECK_MONAT USING P_MES P_EJERCI.

AT SELECTION-SCREEN.

*  if ( p_fecha is initial ) and not ( p_det is initial ).
*    message e050.
*  endif.

  IF NOT P_FECHA IS INITIAL.
    PERFORM CHECK_BUDAT USING P_MES P_EJERCI P_FECHA.

    PERFORM FILL_BUDAT_3 USING P_MES P_EJERCI P_FECHA.
  ELSE.
    PERFORM FILL_BUDAT USING P_MES P_EJERCI.
  ENDIF.

* PROGRAMA PRINCIPAL
START-OF-SELECTION.

  INCLUDE ZCLIDI01.
* obtener datos de sociedad.
  SELECT SINGLE * FROM T001 WHERE BUKRS = BR_BUKRS-LOW.

  PERFORM GET_HKONT.                   "Cuentas a analizar

* lectura de base de datos logica brf

GET BKPF.

GET BSEG.

* Chequer cuenta.
  IF NOT ( P_GSBER IS INITIAL ).
    CHECK BSEG-GSBER EQ P_GSBER.
  ENDIF.

  CHECK BSEG-HKONT IN TB_HKONT.

* actualizacion de tabla con datos para el reporte
  CLEAR TABLA.
  MOVE BKPF-BUDAT TO TABLA-T_BUDAT.
  MOVE BSEG-HKONT TO TABLA-T_HKONT.
  MOVE BKPF-BELNR TO TABLA-T_BELNR.
  MOVE BSEG-SHKZG TO TABLA-T_SHKZG.
  IF BSEG-SHKZG = 'S'.
    MOVE BSEG-DMBTR TO TABLA-T_DEBE.
  ELSE.
    MULTIPLY BSEG-DMBTR BY -1.
    MOVE BSEG-DMBTR TO TABLA-T_HABER.
  ENDIF.

  IF ( NOT P_FECHA IS INITIAL ) AND ( P_FECHA <> BKPF-BUDAT  ).
    ADD BSEG-DMBTR TO V_ACUM_DIA.
  ENDIF.

  MOVE BSEG-DMBTR TO TABLA-T_DMBTR.

  IF ( P_FECHA IS INITIAL ) OR ( P_FECHA = BKPF-BUDAT ).
    APPEND TABLA.
  ENDIF.

*----------------------------------------------------------------
END-OF-SELECTION.

  PERFORM GET_SALDOS_INIC.


  IF  NOT P_FECHA IS INITIAL.
    MOVE BR_BUDAT-LOW TO FECHA-DIARIA.
  ENDIF.

  SORT TABLA BY T_BUDAT T_HKONT T_BELNR.

  PERFORM IMPRIME_POR_MES.

*-----------------------------------------------------------------------
TOP-OF-PAGE.
  IF P_DEF NE 'X'.
    PERFORM HEADER_DRAFT.
    PERFORM WRITE_DATE.
    PERFORM WRITE_HEADER1.
  ELSE.
    PERFORM HEADER_FINAL.
    P_CUI = P_CUI + 1.
    PERFORM WRITE_DATE.
    PERFORM WRITE_HEADER1.
  ENDIF.

************************************************************************
* S U B R U T I N A S
************************************************************************
FORM ULTIMO-DIA-MES USING  MES_ACT ANO_ACT.
  DATA : FECHA_AUX_D LIKE BSEG-AUGDT,
         BEGIN OF FECHA_AUX,
           ANO_AUX(4) TYPE N,
           MES_AUX(2) TYPE N,
           DIA_AUX(2) TYPE N,
         END OF FECHA_AUX.
  IF MES_ACT NE 12.
    FECHA_AUX-MES_AUX = MES_ACT + 1.
    FECHA_AUX-ANO_AUX = ANO_ACT.
    FECHA_AUX-DIA_AUX = 01.
    MOVE FECHA_AUX TO FECHA_AUX_D.
    V_ULT_FEC = FECHA_AUX_D - 1.
  ELSE.
    FECHA_AUX-MES_AUX = 12.
    FECHA_AUX-ANO_AUX = ANO_ACT.
    FECHA_AUX-DIA_AUX = 31.
    MOVE FECHA_AUX TO FECHA_AUX_D.
    V_ULT_FEC = FECHA_AUX_D.
  ENDIF.
ENDFORM.
*
*

INCLUDE ZCLIBR01.
*&---------------------------------------------------------------------*
*&      Form  IMPRIME_POR_MES
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM IMPRIME_POR_MES.
  DATA: V_TOT_HKONT LIKE TABLA-T_DMBTR,
        CHAR_SALDO(17),
        CHAR_DEBI(17),
        CHAR_CREDI(17).

  LOOP AT TABLA.

    AT FIRST.
      PERFORM CONVERT_TO_CHAR USING V_SALDO CHANGING CHAR_SALDO.
      WRITE : /   TEXT-013 UNDER TEXT-015,
                  CHAR_SALDO UNDER TEXT-008.
      ULINE.
    ENDAT.

    AT NEW T_BUDAT.
      SKIP.
      ULINE.
      V_DIA = TABLA-T_BUDAT+6(2).
      IF NOT P_FECHA IS INITIAL.
         ADD V_ACUM_DIA TO V_SALDO.
      ENDIF.
      PERFORM CONVERT_TO_CHAR USING V_SALDO CHANGING CHAR_SALDO.
      WRITE: / V_DIA UNDER TEXT-004,
                 TEXT-016 UNDER TEXT-015,
                 CHAR_SALDO UNDER TEXT-008.
      ULINE.
    ENDAT.

    AT NEW T_HKONT.
      READ  TABLE TB_SALDOS WITH KEY T_HKONT = TABLA-T_HKONT.
*      uline.
*      write: /                         " v_dia under text-004,
*               tabla-t_hkont under text-015,
*               tb_saldos-t_name,
*               tb_saldos-t_saldo currency t001-waers under text-008.
    ENDAT.

    PERFORM CONVERT_TO_CHAR USING
                                  TABLA-T_DEBE CHANGING CHAR_DEBI.
    PERFORM CONVERT_TO_CHAR USING
                                  TABLA-T_HABER CHANGING CHAR_CREDI.
    WRITE: /
          TABLA-T_HKONT UNDER TEXT-015,
          TB_SALDOS-T_NAME,
          TABLA-T_BELNR UNDER TEXT-010,
          CHAR_DEBI UNDER TEXT-006 NO-ZERO,
          CHAR_CREDI UNDER TEXT-007 NO-ZERO.

    AT END OF T_HKONT.
      SUM.
*     actualiza saldos diarios por cuenta.
      READ  TABLE TB_SALDOS WITH KEY T_HKONT = TABLA-T_HKONT.
      TB_SALDOS-T_SALDO = TB_SALDOS-T_SALDO + TABLA-T_DMBTR.
      MODIFY TB_SALDOS TRANSPORTING T_SALDO
                                          WHERE T_HKONT = TABLA-T_HKONT.
*      uline.
*      write: /                         " v_dia under text-004,
*               tabla-t_hkont under text-015,
*               tb_saldos-t_name,
*               tabla-t_debe currency t001-waers under text-006,
*               tabla-t_haber currency t001-waers under text-007,
*               tb_saldos-t_saldo currency t001-waers under text-008.
      ADD:
            TABLA-T_DEBE TO V_SALDO_DEBITO,
            TABLA-T_HABER TO V_SALDO_CREDITO,
            TABLA-T_DMBTR TO V_SALDO.
    ENDAT.

    AT END OF T_BUDAT.
      ULINE.
      PERFORM CONVERT_TO_CHAR USING V_SALDO CHANGING CHAR_SALDO.
      WRITE: / V_DIA UNDER TEXT-004,
                 TEXT-019 UNDER TEXT-015,
*                 v_saldo_debito currency t001-waers under text-006,
*                 v_saldo_credito currency t001-waers under text-007,
                 CHAR_SALDO UNDER TEXT-008.
      ULINE.
    ENDAT.

    AT LAST.
      ULINE.
      PERFORM CONVERT_TO_CHAR USING V_SALDO CHANGING CHAR_SALDO.
      WRITE: /
                 TEXT-009 UNDER TEXT-015,
*                 v_saldo_debito currency t001-waers under text-006,
*                 v_saldo_credito currency t001-waers under text-007,
                 CHAR_SALDO UNDER TEXT-008.
      ULINE.
    ENDAT.

  ENDLOOP.
ENDFORM.                               " IMPRIME_POR_MES

INCLUDE ZCLISD01.
*&---------------------------------------------------------------------*
*&      Form  GET_HKONT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GET_HKONT.

  TB_HKONT-OPTION = 'EQ'.
  TB_HKONT-SIGN = 'I'.
  SELECT  * FROM SKB1 WHERE BUKRS = BR_BUKRS-LOW
                              AND XGKON = 'X'.
    TB_HKONT-LOW = SKB1-SAKNR.
    APPEND TB_HKONT.
  ENDSELECT.


ENDFORM.                               " GET_HKONT
*&---------------------------------------------------------------------*
*&      Form  GET_SALDOS_INIC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GET_SALDOS_INIC.
* para obtener saldos mensuales anteriores.
  LOOP AT TB_HKONT.
    TB_SALDOS = TB_HKONT-LOW.
    PERFORM SEARCH_SD_CTA USING P_MES P_EJERCI BR_BUKRS-LOW
                          TB_SALDOS-T_HKONT P_GSBER
                        CHANGING TB_SALDOS-T_HABER TB_SALDOS-T_DEBE.
    TB_SALDOS-T_SALDO = TB_SALDOS-T_DEBE + TB_SALDOS-T_HABER.
    ADD TB_SALDOS-T_DEBE TO V_SALDO_DEBITO.
    ADD TB_SALDOS-T_HABER TO V_SALDO_CREDITO.
    ADD TB_SALDOS-T_SALDO TO V_SALDO.
    SELECT SINGLE * FROM SKAT WHERE SPRAS = SY-LANGU
                                AND KTOPL = T001-KTOPL
                                AND SAKNR = TB_SALDOS-T_HKONT.
    MOVE SKAT-TXT20 TO TB_SALDOS-T_NAME.
    APPEND TB_SALDOS.
  ENDLOOP.

ENDFORM.                               " GET_SALDOS_INIC
*&---------------------------------------------------------------------*
*&      Form  HEADER_DRAFT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM HEADER_DRAFT.
* Titulo sociedad
  WRITE: / TEXT-024,
           19 T001-BUTXT,
           109 TEXT-028,
           122 SY-DATUM.
* Titulo Of_venta y general
  IF P_GSBER IS INITIAL.
    WRITE: /.
  ELSE.
    PERFORM READ_OF_GSBER USING P_GSBER.
    WRITE: / TEXT-DIV,
            19 TGSBT-GTEXT.
  ENDIF.
  WRITE: 55 TEXT-003,
         109 TEXT-031,
         129 SY-PAGNO.


ENDFORM.                               " HEADER_DRAFT

*&---------------------------------------------------------------------*
*&      Form  WRITE_DATE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM WRITE_DATE.
* Titulo de mes seleccionado.
  READ TABLE NAMES INDEX P_MES.
  WRITE: /   ' ',
          55 TEXT-029,
          62 NAMES-MES,
          73 TEXT-030,
          76 BR_GJAHR-LOW.



ENDFORM.                               " WRITE_DATE

*&---------------------------------------------------------------------*
*&      Form  WRITE_HEADER1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM WRITE_HEADER1.
  SKIP.
  IF NOT P_FECHA IS INITIAL.
    WRITE: / TEXT-014, 18 FECHA-DIARIA.
  ENDIF.

  ULINE.
  WRITE: TEXT-004, 5 TEXT-015, 40 TEXT-010,
                                60 TEXT-006, 80 TEXT-007, 100 TEXT-008.
  ULINE.

ENDFORM.                               " WRITE_HEADER1

*&---------------------------------------------------------------------*
*&      Form  HEADER_FINAL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM HEADER_FINAL.
* Cabecera de emisi n definitiva
  SKIP 5.
* Titulo Of_venta y general
  WRITE: / ' ',
        55 TEXT-003,
       103 'C.U.I.:',
       111 P_CUI.

ENDFORM.                               " HEADER_FINAL

*&---------------------------------------------------------------------*
*&      Form  READ_OF_GSBER
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_P_GSBER  text                                              *
*----------------------------------------------------------------------*
FORM READ_OF_GSBER USING    P_P_GSBER.
  IF NOT P_GSBER IS INITIAL.
    SELECT SINGLE * FROM TGSBT WHERE GSBER = P_GSBER AND
                                             SPRAS = SY-LANGU.
  ENDIF.

ENDFORM.                               " READ_OF_GSBER
*&---------------------------------------------------------------------*
*&      Form  CONVERT_TO_CHAR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_V_SALDO  text                                              *
*      <--P_CHAR_SALDO  text                                           *
*----------------------------------------------------------------------*
FORM CONVERT_TO_CHAR USING    P_AMOUNT
                     CHANGING P_CHAR_AMOUNT.
  CLEAR P_CHAR_AMOUNT.

  WRITE P_AMOUNT CURRENCY T001-WAERS TO P_CHAR_AMOUNT.

ENDFORM.                               " CONVERT_TO_CHAR
