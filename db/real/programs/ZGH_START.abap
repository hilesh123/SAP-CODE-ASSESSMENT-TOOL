*&---------------------------------------------------------------------*
*& Report  ZGH_START                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZGH_START.

data: ok_code like sy-ucomm.

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0100 INPUT.

  case ok_code.
    when 'KOPF'.
      submit ZGH_P0001 using selection-set 'DEFAULT' and return.
    when 'KOSEL'.
      submit ZGH_P0001 via selection-screen and return.
    when 'TEST'.
      submit ZZZ_GH_TEST and return.
    when 'EXIT'.
      leave program.
  endcase.

ENDMODULE.                 " USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE STATUS_0100 OUTPUT.
  SET PF-STATUS 'X0100'.
  SET TITLEBAR 'X0100'.

ENDMODULE.                 " STATUS_0100  OUTPUT
