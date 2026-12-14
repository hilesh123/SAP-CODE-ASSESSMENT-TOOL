*&---------------------------------------------------------------------*
*& Report  ZAH_ALV_VORLAGE                                             *
*&                                                                     *
*&---------------------------------------------------------------------*
*&
**&
*
*&---------------------------------------------------------------------*

REPORT  zah_alv_vorlage.
DATA:
  wa_spfli TYPE spfli,
  it_spfli LIKE TABLE OF wa_spfli,

  ok_code LIKE sy-ucomm.

SELECT-OPTIONS: so_car FOR wa_spfli-carrid.
PARAMETERS:
  pa_list RADIOBUTTON GROUP alv,
  pa_alv  RADIOBUTTON GROUP alv.

SELECT * FROM spfli
  INTO TABLE it_spfli
  WHERE carrid IN so_car.

CASE 'X'.
  WHEN pa_alv.
    CALL SCREEN 100.
  WHEN pa_list.
    LOOP AT it_spfli INTO wa_spfli.
      WRITE: / wa_spfli-carrid,
               wa_spfli-connid,
               wa_spfli-cityfrom,
               wa_spfli-airpfrom,
               wa_spfli-cityto,
               wa_spfli-airpto.
    ENDLOOP.
ENDCASE.


*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'S_0100'.
  CLEAR ok_code.
  SET TITLEBAR 'T_0100'.

ENDMODULE.                             " STATUS_0100  OUTPUT


*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
  ENDCASE.
ENDMODULE.                             " USER_COMMAND_0100  INPUT


*&---------------------------------------------------------------------*
*&      Module  EXIT_0100  INPUT
*&---------------------------------------------------------------------*
MODULE exit_0100 INPUT.
  CASE ok_code.
    WHEN 'EXIT'.
      LEAVE PROGRAM.
    WHEN 'CANCEL'.
      LEAVE TO SCREEN 0.
  ENDCASE.
ENDMODULE.                             " EXIT_0100  INPUT



