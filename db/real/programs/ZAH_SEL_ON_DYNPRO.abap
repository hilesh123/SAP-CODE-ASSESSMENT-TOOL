*&---------------------------------------------------------------------*
*& Report  ZAH_SEL_ON_DYNPRO                                          *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zah_sel_on_dynpro.
DATA:
  cont       TYPE REF TO cl_gui_custom_container,
  alv        TYPE REF TO cl_gui_alv_grid,
  layout     TYPE lvc_s_layo,

  it_sflight TYPE TABLE OF sflight,
  wa_sflight TYPE sflight,

  dynnr      TYPE sy-dynnr,
  ok_code    TYPE sy-ucomm.

SELECTION-SCREEN BEGIN OF SCREEN 101 AS SUBSCREEN.
SELECT-OPTIONS: so_car FOR wa_sflight-carrid.
SELECTION-SCREEN END OF SCREEN 101.

*----------------------------------------------------------------------*
START-OF-SELECTION.
  dynnr = '102'.  " empty subscreen dynpro
  layout-zebra = 'X'.
  CALL SCREEN 100.


*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'STATUS'.
  SET TITLEBAR 'TITLE'.

ENDMODULE.                 " STATUS_0100  OUTPUT



*----------------------------------------------------------------------*
MODULE create_objects OUTPUT.
  CHECK cont IS INITIAL.
  CREATE OBJECT cont
    EXPORTING
      container_name              = 'AREA'
    EXCEPTIONS
      others                      = 6.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
               WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  CREATE OBJECT alv
    EXPORTING
      i_parent          = cont
    EXCEPTIONS
      others            = 5.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
               WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDMODULE.                 " create_objects  OUTPUT



*----------------------------------------------------------------------*
MODULE fill_alv INPUT.
  SELECT *
    FROM sflight
    INTO TABLE it_sflight
    WHERE carrid IN so_car.
  IF sy-dbcnt > 0.
    dynnr = '103'. " subscreen dynpro for ALV
    CALL METHOD alv->set_table_for_first_display
      EXPORTING
        i_structure_name              = 'SFLIGHT'
        is_layout                     = layout
      CHANGING
        it_outtab                     = it_sflight
      EXCEPTIONS
        OTHERS                        = 4.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                 WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ELSE.
    dynnr = '102'. " empty subscreen dynpro
  ENDIF.

ENDMODULE.                 " fill_alv  INPUT


*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_0100  INPUT


*----------------------------------------------------------------------*
MODULE exit INPUT.
  CASE ok_code.
    WHEN 'CANC'.
      LEAVE TO SCREEN 0.
    WHEN 'EXIT'.
      LEAVE PROGRAM.
  ENDCASE.
ENDMODULE.                 " exit  INPUT
