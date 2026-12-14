*&---------------------------------------------------------------------*
*& Report  ZEHS_RC1XCHANGEVATYPE
*&
*&---------------------------------------------------------------------*
*&
*& Change report for changing assignment types of a given assignment
*& category. Currently the assignment type will be changed from B to C.
*&
*& Changes will be conducted to table ESTVP
*&
*&---------------------------------------------------------------------*
*& Version: 2007-03-21
*&---------------------------------------------------------------------*
REPORT ZEHS_RC1XCHANGEVATYPE.

*
* Define selection screen
*
SELECTION-SCREEN BEGIN OF SCREEN 1010.
SELECTION-SCREEN BEGIN OF BLOCK block_1010_1 WITH FRAME TITLE text-101.

SELECTION-SCREEN SKIP.
SELECTION-SCREEN COMMENT 1(79) text-102.
SELECTION-SCREEN SKIP.
SELECTION-SCREEN COMMENT 1(79) text-103.
SELECTION-SCREEN SKIP.
SELECTION-SCREEN COMMENT 1(79) text-104.
SELECTION-SCREEN SKIP.
SELECTION-SCREEN COMMENT 1(79) text-105.
SELECTION-SCREEN SKIP.
SELECTION-SCREEN COMMENT 1(79) text-106.
SELECTION-SCREEN SKIP.
SELECTION-SCREEN COMMENT 1(79) text-107.
SELECTION-SCREEN SKIP.

PARAMETERS:
* assignment category to be changed
  p_assca  TYPE tcg11-estcat DEFAULT '*',

* Component category to be changed
  p_compca TYPE estvp-compcat DEFAULT 'ACT_AGENT',

* Switch for switching on/off the simulation of the conversion process
  p_sim TYPE c AS CHECKBOX DEFAULT 'X'.

SELECTION-SCREEN END OF BLOCK block_1010_1.
SELECTION-SCREEN END OF SCREEN 1010.


*
* Class includes
*
INCLUDE ZEHS_RC1XCHGVA_CL_CONTROLLER.
*  INCLUDE RC1XCHGVA_CL_CONTROLLER.

*
* Definition of local data
*
  DATA:
* Global return value for user command
    ok_code TYPE sy-ucomm.


*
* Main program
*
START-OF-SELECTION.
  DATA:
    lo_controller TYPE REF TO cl_changeva_controller.

* Call own selection screen
  CALL SELECTION-SCREEN 1010.

* Instantiate the controller
  CREATE OBJECT lo_controller
    EXPORTING
      dynpro = 100
      selection_screen = 1010
      selector_container_name = 'ZGRID_ASS_CAT'
      logger_container_name = 'ZGRID_LOG'
      assignment_category = p_assca
      component_category = p_compca
      is_simulation = p_sim.

* Call the dynpro
  CALL METHOD lo_controller->run( ).

*
* If user decides to end the program, do so.
*
AT SELECTION-SCREEN ON EXIT-COMMAND.
  LEAVE PROGRAM.



*&---------------------------------------------------------------------*
*&      Module  PBO_0100  OUTPUT
*&---------------------------------------------------------------------*
*       Called when entering the dynpro 100
*----------------------------------------------------------------------*
MODULE pbo_0100 OUTPUT.

  CALL METHOD lo_controller->set_assignment_category( p_assca ).
  CALL METHOD lo_controller->set_compontent_category( p_compca ).
  CALL METHOD lo_controller->set_simulation( p_sim ).
  CALL METHOD lo_controller->init_ui( ).

ENDMODULE."                PBO_0100  OUTPUT


*&---------------------------------------------------------------------*
*&      Module  PAI_0100  INPUT
*&---------------------------------------------------------------------*
*       Called when leaving the dynpro 100
*----------------------------------------------------------------------*
MODULE pai_0100 INPUT.

* Start the processing of the user input
  CALL METHOD lo_controller->process_user_input( ok_code ).

* Clear OK_CODE, to indicate that this one has already been processed
  CLEAR ok_code.

ENDMODULE."                PAI_0100  INPUT
