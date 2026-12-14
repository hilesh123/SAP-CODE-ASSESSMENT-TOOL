*&---------------------------------------------------------------------*
*& Report  ZAH_FREITAG_LSG
*
*& Wiederholung zu Dynpros - korrektes Programm
*&---------------------------------------------------------------------*

REPORT  zah_freitag_lsg.
DATA:
  it_spfli TYPE TABLE OF spfli,
  wa_spfli TYPE spfli,
  ok_code TYPE sy-ucomm.
TABLES: zah_view.
SELECT-OPTIONS:
  so_car FOR wa_spfli-carrid DEFAULT 'AA' TO 'SQ'.

SELECT *
  FROM spfli
  INTO TABLE it_spfli
  WHERE carrid IN so_car.

LOOP AT it_spfli
  INTO wa_spfli.
  WRITE: / wa_spfli-carrid,
           wa_spfli-connid,
           wa_spfli-cityfrom,
           wa_spfli-airpfrom,
           wa_spfli-cityto,
           wa_spfli-airpto,
           wa_spfli-fltime,
           wa_spfli-deptime.
  HIDE: wa_spfli-carrid,
        wa_spfli-connid.


ENDLOOP.



AT LINE-SELECTION.
* Der Select erfolgt mit Hilfe eines Views (zah_view).
* (Kleine Erinnerung: Ein View ist eine Verkn pfung von
* zwei oder mehr DB-Tabellen. Er wird im DDIC angelegt,
* und man kann im Programm mit einem einzigen Select-Befehl
* auf die dahinterliegenden Tabellen zugreifen.
* Genau wie bei DB-Tabellen k nnen Sie auch den Zeilentyp
* eines Views zur Typisierung einer flachen Struktur verwenden.)
  SELECT SINGLE *
    FROM zah_view
    INTO zah_view
    WHERE carrid = wa_spfli-carrid AND
          connid = wa_spfli-connid.

  CALL SCREEN 100.



*---------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      SET SCREEN 0.
    WHEN 'SAVE'.
      MESSAGE i555(bc_global) WITH 'Simulation der Sicherung'.
  ENDCASE.
ENDMODULE.


*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'S100'.
*  SET TITLEBAR 'xxx'.
ENDMODULE.                 " STATUS_0100  OUTPUT


*&---------------------------------------------------------------------*
MODULE clear_ok OUTPUT.
  CLEAR ok_code.
ENDMODULE.                 " clear_ok  OUTPUT
