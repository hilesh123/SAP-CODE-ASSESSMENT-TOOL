*&---------------------------------------------------------------------*
*& Report  ZAH_ZAH_DANGER_FILL
*&                                                                     *
*&---------------------------------------------------------------------*
*& F llen der beiden Tabellen ZAH_DANGER und ZAH_DANGERT zur Demo      *
*& zur F4-Hilfe                                                        *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zah_zah_danger_fill.
SELECTION-SCREEN BEGIN OF BLOCK main.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS:
  pa_main AS CHECKBOX.
SELECTION-SCREEN COMMENT 3(20) text-s01 FOR FIELD pa_main.
PARAMETERS:
  pa_tab TYPE tabname16 DEFAULT 'ZAH_DANGER'.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK main.

SELECTION-SCREEN BEGIN OF BLOCK text.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS:
  pa_text AS CHECKBOX.
SELECTION-SCREEN COMMENT 3(20) text-s02 FOR FIELD pa_tabt.
PARAMETERS:
  pa_tabt TYPE tabname16 DEFAULT 'ZAH_DANGERT'.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK text.

DATA:
  BEGIN OF wa_danger,
    client      TYPE zah_danger-client,
    danger_no   TYPE zah_danger-danger_no,
    danger_kat  TYPE zah_danger-danger_kat,
    sprache     TYPE langu,
    text(100),
  END OF wa_danger,
  it_danger     LIKE TABLE OF wa_danger,

  BEGIN OF wa_dangert,
    client      TYPE zah_danger-client,
    danger_no   TYPE zah_danger-danger_no,
    sprache     TYPE langu,
    text(100),
  END OF wa_dangert,
  it_dangert     LIKE TABLE OF wa_dangert.

AT SELECTION-SCREEN ON BLOCK main.
  CHECK NOT pa_main IS INITIAL.
  PERFORM check_for_table_existence USING pa_tab.

AT SELECTION-SCREEN ON BLOCK text.
  CHECK NOT pa_text IS INITIAL.
  PERFORM check_for_table_existence USING pa_tabt.


START-OF-SELECTION.
* Delete any existing entries from both DB tables
  IF NOT pa_main IS INITIAL.
    DELETE FROM (pa_tab) WHERE danger_no LIKE '%'.
  ENDIF.

  IF NOT pa_text IS INITIAL.
    DELETE FROM (pa_tabt) WHERE danger_no LIKE '%'.
  ENDIF.

* Fill internal table it_danger
  PERFORM new_entry USING '1' '28'    'D' 'Benzin'.
  PERFORM new_entry USING '2' '34'    'D' 'Nitro-Glycerin'.
  PERFORM new_entry USING '3' '32'    'D' 'Bild-Zeitung'.
  PERFORM new_entry USING '4' '45'    'D' 'Uran'.
  PERFORM new_entry USING '5' '22'    'D' 'Sauerkraut'.
  PERFORM new_entry USING '6' '12'    'D' 'Grippeviren'.
  PERFORM new_entry USING '7' '2'     'D' 'Lebende Tiere'.
  PERFORM new_entry USING '8' '13'    'D' 'Alte Socken'.
  PERFORM new_entry USING '9' '46'    'D' 'Berliner Luft'.

  PERFORM new_entry USING '1' '28'     'E' 'Petrol'.
  PERFORM new_entry USING '2' '34'     'E' 'Explosives'.
  PERFORM new_entry USING '3' '32'     'E' 'Phosphate'.
  PERFORM new_entry USING '4' '45'     'E' 'Uranium'.
  PERFORM new_entry USING '5' '22'     'E' 'Sauerkraut'.
  PERFORM new_entry USING '6' '12'     'E' 'Viruses'.
  PERFORM new_entry USING '7' '2'      'E' 'Livestock'.
  PERFORM new_entry USING '8' '13'     'E' 'Old socks'.
  PERFORM new_entry USING '9' '46'     'E' 'LA smog'.

* Fill internal table it_danger_not
  LOOP AT it_danger
    INTO wa_danger.
    MOVE-CORRESPONDING wa_danger TO wa_dangert.
    APPEND wa_dangert TO it_dangert.
  ENDLOOP.

* Fill DB table ZDANGER
  IF NOT pa_main IS INITIAL.
    INSERT (pa_tab) FROM TABLE it_danger ACCEPTING DUPLICATE KEYS.
    IF sy-dbcnt > 0.
      WRITE: / 'Table has been filled:'(l01), pa_tab.
    ELSE.
      WRITE: / 'Table could not be filled:'(e01), pa_tab.
    ENDIF.
  ENDIF.

* Fill text table ZDANGERT
  IF NOT pa_text IS INITIAL.
    INSERT (pa_tabt) FROM TABLE it_dangert.
    IF sy-dbcnt > 0.
      WRITE: / 'Table has been filled:'(l01), pa_tabt.
    ELSE.
      WRITE: / 'Table could not be filled:'(e01), pa_tabt.
    ENDIF.
  ENDIF.


*---------------------------------------------------------------------*
FORM new_entry
  USING p_danger_no      TYPE zah_danger-danger_no
        p_danger_kat     TYPE zah_danger-danger_kat
        p_danger_sprache TYPE langu
        p_danger_text    TYPE char20.

  wa_danger-danger_no    = p_danger_no.
  wa_danger-danger_kat   = p_danger_kat.
  wa_danger-sprache      = p_danger_sprache.
  wa_danger-text         = p_danger_text.

  APPEND wa_danger TO it_danger.

ENDFORM.                    "new_entry

*---------------------------------------------------------------------*
FORM check_for_table_existence
  USING p_table TYPE tabname16.
  DATA:
    tabname TYPE dd02l-tabname,
    tabclass TYPE dd02l-tabclass.

  SELECT SINGLE tabname tabclass
    INTO (tabname, tabclass)
    FROM dd02l
    WHERE tabname = p_table.
  IF sy-dbcnt = 0.
    MESSAGE e000(zah_nk) WITH 'Table does not exist'(e02) p_table .
  ENDIF.

  CASE tabclass.
    WHEN 'INTTAB' OR 'APPEND'.
      MESSAGE e000(zah_nk) WITH p_table 'is no database table'(e03).
  ENDCASE.
ENDFORM.                    "check_for_table_existence
