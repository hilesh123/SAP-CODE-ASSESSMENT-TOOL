REPORT ZEVENT1.

data lv_vbak type vbak-vbeln.
SELECT-OPTIONS so_vbeln for lv_vbak.

types : begin of ty_vbak,
        vbeln type vbak-vbeln,
        erdat type vbak-erdat,
        erzet type vbak-erzet,
        ernam type vbak-ernam,
        end of ty_vbak.

        data : it_vbak TYPE TABLE OF ty_vbak,
              wa_vbak type ty_vbak.

START-OF-SELECTION.



call screen 100.

INCLUDE zevent1_status_0100o01.

MODULE USER_COMMAND_0100 INPUT.

  SELECT VBELN ERDAT ERZET ERNAM
    FROM VBAK
    INTO TABLE IT_VBAK
    WHERE VBELN IN SO_VBELN.

    CALL METHOD OB2->SET_TABLE_FOR_FIRST_DISPLAY
     EXPORTING
*        I_BUFFER_ACTIVE               =
*        I_BYPASSING_BUFFER            =
*        I_CONSISTENCY_CHECK           =
        I_STRUCTURE_NAME              = 'VBAK'
*        IS_VARIANT                    =
*        I_SAVE                        =
*        I_DEFAULT                     = 'X'
*        IS_LAYOUT                     =
*        IS_PRINT                      =
*        IT_SPECIAL_GROUPS             =
*        IT_TOOLBAR_EXCLUDING          =
*        IT_HYPERLINK                  =
*        IT_ALV_GRAPHICS               =
*        IT_EXCEPT_QINFO               =
*        IR_SALV_ADAPTER               =
      CHANGING
        IT_OUTTAB                     = IT_VBAK
*        IT_FIELDCATALOG               =
*        IT_SORT                       =
*        IT_FILTER                     =
*      EXCEPTIONS
*        INVALID_PARAMETER_COMBINATION = 1
*        PROGRAM_ERROR                 = 2
*        TOO_MANY_LINES                = 3
*        others                        = 4
            .
    IF SY-SUBRC <> 0.
*     Implement suitable error handling here
    ENDIF.

CASE SY-UCOMM.
  WHEN 'BACK'.
    LEAVE PROGRAM.
ENDCASE.
ENDMODULE.
