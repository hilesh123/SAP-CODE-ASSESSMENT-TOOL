PROGRAM ZDRBMENU.

TABLES: MARA, LFA1, MAKT, T001W, EQUI, EQKT, IFLO, CRHD, CRTX,
        *MARA, *MAKT, RMCP3, KNA1, KNVK.

DATA:
  IPARA(24),
  name like screen-name,
  TCODE LIKE SY-TCODE,
  RNAME(8),
  OK_CODE(4),
  FPROGRAM(8) VALUE 'ZDRBMENU'.

DATA:
BEGIN OF GET_FORM,
  FORM(4)  VALUE 'GET_',
  NAME(20),
END OF GET_FORM,
begin of VARIANT,
  TCODE(4),
  NAME(4),
end of VARIANT,
begin of PARA,
  LIFNR like LFA1-LIFNR,
  KUNNR like KNA1-KUNNR,
  MATNR like MARA-MATNR,
  WERKS like T001W-WERKS,
  SWERK like T001W-WERKS,
  EQUnR like EQUI-EQUNR,
  TPLNR like IFLO-TPLNR,
  ARBPL like CRHD-ARBPL,
  PRGRP like MARA-MATNR,
  PARNR like KNVK-PARNR,
end of PARA.

* Process before ouput

MODULE PBO OUTPUT.
  SET PF-STATUS SY-DYNNR.
  SET TITLEBAR SY-DYNNR.
  PERFORM UPDATE_PARAMETERS.
  PERFORM GET_DATA.
ENDMODULE.

* Process after input.

MODULE PAI INPUT.
  PERFORM UPDATE_PARAMETERS.
  PERFORM USER_COMMAND.
ENDMODULE.

*---------------------------------------------------------------------*
*       FORM USER_COMMAND                                             *
*---------------------------------------------------------------------*
FORM USER_COMMAND.
  CASE OK_CODE.
    WHEN 'EXIT'.
      CLEAR OK_CODE.
      LEAVE PROGRAM.
    WHEN 'BACK'.
      CLEAR OK_CODE.
      LEAVE PROGRAM.
    WHEN 'CANC'.
      CLEAR OK_CODE.
      LEAVE PROGRAM.
    WHEN '    '.
      CLEAR OK_CODE.
    WHEN OTHERS.
      PERFORM EVALUATE_FCODE.
  ENDCASE.
CLEAR OK_CODE.
ENDFORM.

*---------------------------------------------------------------------*
*       Evaluate Function Code (OK-CODE)                              *
*---------------------------------------------------------------------*
* A Transaction code is entered via the menu or via a push-button and *
* executed (optionally skipping the first screen).               .    *
* This routine finds the Screen-Painter screen field attributes for a *
* push-button. eg.To execute Transaction XXXX ....                    *
* 1. Field name = XXXX     and FctCode = XXXX         (normal case)   *
* 2. Field name = PBnnXXXX and FctCode = PBnn.        (special case)  *
* The Value X in Screen Group 2 is used to skip the first screen of   *
* the transaction. The special case option 2 is used to differentiate *
* between a transaction which is both on the menu and a push-button. *
*---------------------------------------------------------------------*
FORM EVALUATE_FCODE.
  CLEAR: NAME, TCODE, RNAME.
  loop at screen.
    check OK_CODE eq SCREEN-NAME(4).
    NAME = SCREEN-NAME.
    exit.
  endloop.
  if NAME eq SPACE.
    SCREEN-NAME = OK_CODE.
    SCREEN-GROUP1 = SPACE.
    SCREEN-GROUP2 = 'X'.
  endif.
  case SCREEN-GROUP1.
    when SPACE.
      perform CALL_TRANSACTION.
    when 'R'.
      PERFORM SUBMIT_REPORT.
  endcase.
endform.

*---------------------------------------------------------------------*
*       FORM CALL_TRANSACTION                                         *
*---------------------------------------------------------------------*
form CALL_TRANSACTION.
  IF SCREEN-NAME+4(4) NE SPACE.
    TCODE = SCREEN-NAME+4(4).
  ELSE.
    TCODE = SCREEN-NAME.
  ENDIF.
  IF SCREEN-GROUP2 = SPACE.
    CALL TRANSACTION TCODE AND SKIP FIRST SCREEN.
  ELSE.
    CALL TRANSACTION TCODE.
  ENDIF.
endform.

*---------------------------------------------------------------------*
*       FORM SUBMIT_REPORT                                            *
*---------------------------------------------------------------------*
FORM SUBMIT_REPORT.
  RNAME = SCREEN-NAME+4(8).
  VARIANT-TCODE = SY-TCODE.
  VARIANT-NAME = SCREEN-NAME(4).
  case SCREEN-GROUP3.
    when SPACE.
      IF SCREEN-GROUP2 eq SPACE.
        submit (RNAME) and return.
      else.
        submit (RNAME) via selection-screen and return.
      endif.
    when 'V'.
      IF SCREEN-GROUP2 eq SPACE.
        submit (RNAME)
          using selection-set VARIANT and return.
      else.
        submit (RNAME) via selection-screen
          using selection-set VARIANT and return.
      endif.
    when 'P'.
      SUBMIT (RNAME) using selection-set VARIANT
        with dy_matnr = para-matnr
        with dy_tplnr = para-tplnr
        with dy_equnr = para-Equnr
        with dy_arbpl = para-arbpl
        with dy_werks = para-werks
        with dy_swerk = para-swerk
        and return.
  endcase.
ENDFORM.

*---------------------------------------------------------------------*
*       Get Data Master Data                                          *
*---------------------------------------------------------------------*
*  General routine for reading master data for a screen-field.        *
*  If screen-group 1 contains the value D, then a routine is performed*
*  based on the name of the screen-field.                             *
*  e.g. For screen-field TTTT-NNNNN, form GET_TTTT-NNNNN is performed.*
*  This form must already exist and upper-case must be used.          *
*---------------------------------------------------------------------*
FORM GET_DATA.
  LOOP AT SCREEN.
    IF SCREEN-GROUP1 = 'D'.
      GET_FORM-NAME = SCREEN-NAME.
      PERFORM (GET_FORM) IN PROGRAM (FPROGRAM).
    ENDIF.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       Get Material Data                                             *
*---------------------------------------------------------------------*
FORM GET_MARA-MATNR.
  CLEAR MAKT.
  SELECT SINGLE * FROM MARA
    WHERE MATNR = PARA-MATNR.
  IF SY-SUBRC = 0.
    SELECT SINGLE * FROM MAKT
      WHERE MATNR = MARA-MATNR
        AND SPRAS = SY-LANGU.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       Get Supplier Data                                             *
*---------------------------------------------------------------------*
FORM GET_LFA1-LIFNR.
  CLEAR LFA1.
  SELECT SINGLE * FROM LFA1
    WHERE LIFNR = PARA-LIFNR.
ENDFORM.

*---------------------------------------------------------------------*
*       Get Customer Data                                             *
*---------------------------------------------------------------------*
FORM GET_KNA1-KUNNR.
  CLEAR KNA1.
  SELECT SINGLE * FROM KNA1
    WHERE KUNNR = PARA-KUNNR.
ENDFORM.

*---------------------------------------------------------------------*
*       Get Contact  Data                                             *
*---------------------------------------------------------------------*
FORM GET_KNVK-PARNR.
  CLEAR KNVK.
  SELECT SINGLE * FROM KNVK
    WHERE PARNR = PARA-PARNR.
ENDFORM.

*---------------------------------------------------------------------*
*       Get Plant Data                                                *
*---------------------------------------------------------------------*
FORM GET_T001W-WERKS.
  CLEAR T001W.
  SELECT SINGLE * FROM T001W
    WHERE WERKS = PARA-WERKS.
ENDFORM.

*---------------------------------------------------------------------*
*       Get Equipment Data                                            *
*---------------------------------------------------------------------*
Form GET_EQUI-EQUNR.
  SELECT SINGLE * FROM EQUI
    WHERE EQUNR = PARA-EQUNR.
  IF SY-SUBRC EQ 0.
    SELECT SINGLE * FROM EQKT
      WHERE  EQUNR = EQUI-EQUNR
      AND    SPRAS = SY-LANGU.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       Get Functional Location Data                                  *
*---------------------------------------------------------------------*
form GET_IFLO-TPLNR.
  SELECT SINGLE * FROM IFLO
    WHERE TPLNR = PARA-TPLNR
      AND SPRAS = SY-LANGU.
endform.

*---------------------------------------------------------------------*
*       Get work Centre Data                                          *
*---------------------------------------------------------------------*
form GET_CRHD-ARBPL.
  SELECT * FROM CRHD
    WHERE OBJTY = 'A'
      AND ARBPL = PARA-ARBPL.
    SELECT SINGLE * FROM CRTX
      WHERE OBJTY  = 'A'
        AND OBJID  = CRHD-OBJID
        AND SPRAS  = SY-LANGU.
  ENDSELECT.
endform.

*---------------------------------------------------------------------*
*       Get Product Group Data                                        *
*---------------------------------------------------------------------*
form GET_RMCP3-PRGRP.
  CLEAR *MAKT.
  SELECT SINGLE * FROM *MARA
    WHERE MATNR = PARA-PRGRP.
  IF SY-SUBRC = 0.
    SELECT SINGLE * FROM *MAKT
      WHERE MATNR = *MARA-MATNR
        AND SPRAS = SY-LANGU.
  ENDIF.
  RMCP3-PGKTX = *MAKT-MAKTX.
endform.

*---------------------------------------------------------------------*
*      Update User Default Parameters                                 *
*---------------------------------------------------------------------*
FORM UPDATE_PARAMETERS.
  GET PARAMETER ID 'MAT' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-MATNR = IPARA.
  ENDIF.
  GET PARAMETER ID 'LIF' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-LIFNR = IPARA.
  ENDIF.
  GET PARAMETER ID 'WRK' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-WERKS = IPARA.
  ENDIF.
  GET PARAMETER ID 'EQN' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-EQUNR = IPARA.
  ENDIF.
  GET PARAMETER ID 'IFL' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-TPLNR = IPARA.
  ENDIF.
  GET PARAMETER ID 'AGR' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-ARBPL = IPARA.
  ENDIF.
  GET PARAMETER ID 'PGP' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-PRGRP = IPARA.
  ENDIF.
  GET PARAMETER ID 'SWK' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-SWERK = IPARA.
  ENDIF.
  GET PARAMETER ID 'KUN' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-KUNNR = IPARA.
  ENDIF.
  GET PARAMETER ID 'VPA' FIELD IPARA.
  IF IPARA NE SPACE.
    PARA-PARNR = IPARA.
  ENDIF.
  SET PARAMETER ID 'HEL' FIELD 'X'.
ENDFORM.
