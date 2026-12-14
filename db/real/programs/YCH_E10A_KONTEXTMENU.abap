REPORT  ych_e10a_kontextmenu MESSAGE-ID ychmsg..
*       Kontextmen
*Hinweis=========================================================
*       F r dieses Programms m ssen vier GUI-Status vom Typ
*       Kontextmen  mit den Namen MENUE1, MENUE2, MENUE3 und
*       MENUE4 angelegt sein.
*       Die Struktur und der Inhalt ist frei w hlbar.
*
*       Im Dynpro 100 sind bei folgenden Objekten
*       Call-Back-Routinen eingetragen:
*       1, Dynpro (Eigenschaften):  ON_CTMENU_KONTEXT1
*       2. Rahmen "RAHMEN1":        ON_CTMENU_KONTEXT2
*       3. I/O-Feld "SPFLI-CARRID": ON_CTMENU_KONTEXT3
*       4. Textfeld "TEXT3":        ON_CTMENU_KONTEXT4
*
*       Diese Callback-Routinen sind als FORM-Routinen
*       ausprogrammiert.

*Datendefinitionen===============================================
TABLES  spfli.
DATA:   okcode TYPE sy-ucomm,
        fall   LIKE okcode.

*Ereignispool====================================================
START-OF-SELECTION.
  CALL SCREEN 100.

*Modulpool=======================================================
MODULE pai100 INPUT.
  CASE okcode.
    WHEN 'ENDE'. LEAVE TO SCREEN 0.
    WHEN 'YYYYY'.
      MESSAGE i000 WITH 'OKcode-Verarbeitung'.
      LEAVE TO SCREEN 100.
    WHEN OTHERS. fall = okcode. LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.

*FORM-Routinen===================================================
FORM on_ctmenu_kontext1 USING p_menu TYPE REF TO cl_ctmenu.
  CALL METHOD    p_menu->load_gui_status
    EXPORTING    program   = sy-cprog
                 status    = 'MENUE1'
                 menu      = p_menu.
ENDFORM.
*----------------------------------------------------------------
FORM on_ctmenu_kontext2 USING p_menu TYPE REF TO cl_ctmenu.
  CALL METHOD    p_menu->load_gui_status
    EXPORTING    program   = sy-cprog
                 status    = 'MENUE2'
                 menu      = p_menu.
ENDFORM.
*----------------------------------------------------------------
FORM on_ctmenu_kontext3 USING p_menu TYPE REF TO cl_ctmenu.
  CALL METHOD    p_menu->load_gui_status
    EXPORTING    program   = sy-cprog
                 status    = 'MENUE3'
                 menu      = p_menu.
ENDFORM.
*----------------------------------------------------------------
FORM on_ctmenu_kontext4 USING p_menu TYPE REF TO cl_ctmenu.
  DATA  itab     TYPE  ui_functions.

  CALL METHOD    p_menu->load_gui_status
    EXPORTING    program   = sy-cprog
                 status    = 'MENUE4'
                 menu      = p_menu.

  CALL METHOD    p_menu->add_function
    EXPORTING    fcode = 'FKT91'
                 text  = 'Zusatzfunktion'.

  CALL METHOD    p_menu->add_function
    EXPORTING    fcode = 'ENDE'
                 text  = 'Beenden Programm'.

  CLEAR itab.
  APPEND 'FKT91' TO itab.
  APPEND 'ENDE'  TO itab.
  CALL METHOD    p_menu->disable_functions
    EXPORTING    fcodes = itab.

  CLEAR itab.
  APPEND 'ENDE'  TO itab.
  CALL METHOD    p_menu->enable_functions
    EXPORTING    fcodes = itab.
ENDFORM.
*----------------------------------------------------------------
FORM on_ctmenu_otto USING p_menu TYPE REF TO cl_ctmenu.
  CALL METHOD    p_menu->load_gui_status
    EXPORTING    program   = sy-cprog
                 status    = 'MENUE5'
                 menu      = p_menu.
ENDFORM.
