REPORT      ych_e09b_table_control MESSAGE-ID ychmsg.
*           Table Control
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
TYPES       BEGIN OF     struk.
INCLUDE     STRUCTURE    ychstruk_sbook.
TYPES       mark(1)      TYPE c.
TYPES       END OF       struk.
DATA        it_sbook     TYPE TABLE OF struk.
DATA        wa_sbook     LIKE LINE OF it_sbook..

DATA        it_sbookupd  TYPE TABLE OF sbook.
DATA        wa_sbookupd  LIKE LINE OF it_sbookupd..

*GUI-Schnittstelle
PARAMETERS: pa_carr      LIKE wa_sbook-carrid DEFAULT 'LH',
            pa_conn      LIKE wa_sbook-connid DEFAULT '400',
            pa_date      LIKE wa_sbook-fldate MEMORY ID dat.

DATA:       okcode       TYPE sy-ucomm,
            oksave       LIKE okcode.

CONTROLS    tabelle      TYPE TABLEVIEW USING SCREEN '0130'.
DATA        wa_cols      LIKE LINE OF tabelle-cols.
DATA        tabzeilen    TYPE sy-loopc.

TABLES      ychstruk_sbook.
DATA        mark(1)      TYPE c.

*Arbeitsfelder
DATA        feldname(30) TYPE c.

*TESTRAHMEN======================================================
AT SELECTION-SCREEN.
  PERFORM lesen_sbook.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

END-OF-SELECTION.
  CALL SCREEN 130.
  MESSAGE s000 WITH 'Zur ck aus Dialogverarbeitung'.

*MODULPOOL=======================================================
MODULE pbo130_attributmodif_spalten OUTPUT.
  CHECK oksave = 'H/D'.
  PERFORM attributmodif_spalten.
ENDMODULE.

*----------------------------------------------------------------
MODULE pbo130_attributmodif_felder OUTPUT.
  CHECK oksave = 'EINGABE'.
  PERFORM attributmodif_felder.
ENDMODULE.

*----------------------------------------------------------------
MODULE pbo130_tabellensteuerung OUTPUT.
  DESCRIBE TABLE it_sbook LINES tabelle-lines.
ENDMODULE.

*----------------------------------------------------------------
MODULE pbo130_daten_geben OUTPUT.
  MOVE wa_sbook-mark TO mark.
  MOVE-CORRESPONDING wa_sbook TO ychstruk_sbook.
  tabzeilen = sy-loopc.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai130_daten_holen INPUT.
  MOVE mark TO wa_sbook-mark.
  MOVE-CORRESPONDING ychstruk_sbook TO wa_sbook.
  MODIFY it_sbook FROM wa_sbook INDEX tabelle-current_line.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai130_verarbeitung INPUT.
  oksave = okcode. CLEAR okcode.   "Achtung, hier unerl sslich
*                                  "wegen vertik. Scrollen
  CASE oksave.
    WHEN 'SELECT'.
      PERFORM select_all.
    WHEN 'DESELECT'.
      PERFORM deselect_all.
    WHEN 'SRTU'.
      PERFORM sort_up.
    WHEN 'SRTD'.
      PERFORM sort_down.
    WHEN 'P++' OR 'P+' OR 'P-' OR 'P--'.
      PERFORM blaettern.
    WHEN 'RUECK'.
      PERFORM initialisieren_tabelle.
      LEAVE TO SCREEN 0.
    WHEN 'UPDATE'.
      PERFORM update_sbook.
      PERFORM lesen_sbook.
  ENDCASE.
ENDMODULE.

*FORM-ROUTINEN===================================================
FORM lesen_sbook.
  FREE it_sbook.
  SELECT * FROM sbook
         INTO CORRESPONDING FIELDS OF TABLE it_sbook
         WHERE carrid    = pa_carr
           AND connid    = pa_conn
           AND fldate    = pa_date
           AND cancelled = ' '.
ENDFORM.

*----------------------------------------------------------------
FORM attributmodif_spalten.
  LOOP AT tabelle-cols INTO wa_cols.
    CHECK wa_cols-selected = 'X'.
    IF wa_cols-screen-intensified = 0.
      wa_cols-screen-intensified = 1.
    ELSE.
      wa_cols-screen-intensified = 0.
    ENDIF.
    wa_cols-selected = ' '.
    MODIFY tabelle-cols FROM wa_cols.
  ENDLOOP.
ENDFORM.

*----------------------------------------------------------------
FORM attributmodif_felder.
  CHECK wa_sbook-mark = 'X'.
  LOOP AT SCREEN.
    IF screen-group1 = 'EIN'.
      screen-input = 1.
    ENDIF.
    MODIFY SCREEN.
  ENDLOOP.
ENDFORM.

*----------------------------------------------------------------
FORM select_all.
  LOOP AT it_sbook INTO wa_sbook.
    wa_sbook-mark = 'X'.
    MODIFY it_sbook FROM wa_sbook.
  ENDLOOP.
ENDFORM.

*----------------------------------------------------------------
FORM deselect_all.
  LOOP AT it_sbook INTO wa_sbook.
    wa_sbook-mark = ' '.
    MODIFY it_sbook FROM wa_sbook.
  ENDLOOP.
ENDFORM.

*----------------------------------------------------------------
FORM sort_up.
  READ TABLE tabelle-cols INTO wa_cols WITH KEY selected = 'X'.
  IF sy-subrc = 0.
    feldname = wa_cols-screen-name.
    SHIFT feldname UP TO '-'. SHIFT feldname.
    SORT it_sbook BY (feldname) ASCENDING
                     carrid connid fldate bookid.
    wa_cols-selected = ' '.
    MODIFY tabelle-cols FROM wa_cols INDEX sy-tabix.
  ENDIF.
ENDFORM.

*----------------------------------------------------------------
FORM sort_down.
  READ TABLE tabelle-cols INTO wa_cols WITH KEY selected = 'X'.
  IF sy-subrc = 0.
    feldname = wa_cols-screen-name.
    SHIFT feldname UP TO '-'. SHIFT feldname.
    SORT it_sbook BY (feldname) DESCENDING
                     carrid connid fldate bookid.
    wa_cols-selected = ' '.
    MODIFY tabelle-cols FROM wa_cols INDEX sy-tabix.
  ENDIF.
ENDFORM.

*----------------------------------------------------------------
FORM blaettern.
  CALL FUNCTION 'SCROLLING_IN_TABLE'
       EXPORTING
            entry_act = tabelle-top_line
            entry_to  = tabelle-lines
            loops     = tabzeilen
            ok_code   = oksave
       IMPORTING
            entry_new = tabelle-top_line.
ENDFORM.

*----------------------------------------------------------------
FORM initialisieren_tabelle.
  REFRESH CONTROL 'TABELLE' FROM SCREEN '0130'.
ENDFORM.

*----------------------------------------------------------------
FORM update_sbook.
  FREE it_sbookupd.
  LOOP AT it_sbook INTO wa_sbook WHERE mark = 'X'.
    MOVE-CORRESPONDING wa_sbook TO wa_sbookupd.
    APPEND wa_sbookupd TO it_sbookupd.
  ENDLOOP.
  IF it_sbookupd IS INITIAL.
    MESSAGE e000 WITH 'Keine  nderungen gefunden'.
  ELSE.
    UPDATE sbook FROM TABLE it_sbookupd.
    IF sy-subrc NE 0.
      MESSAGE a000 WITH 'Fehler beim Update SBOOK'.
    ELSE.
      MESSAGE s000 WITH 'Update SBOOK erfolgreich'.
    ENDIF.
  ENDIF.
ENDFORM.
