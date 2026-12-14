*&---------------------------------------------------------------------*
*& Report  ZAH_FREITAG_VORLAGE                                         *
*& Wiederholung zu Dynpros. Unvollst ndige Kopiervorlage!
*&---------------------------------------------------------------------*

REPORT  zah_freitag_vorlage.
DATA:
  it_spfli TYPE TABLE OF spfli,
  wa_spfli TYPE spfli,
  ok_code  TYPE sy-ucomm.
SELECT-OPTIONS:
  so_car   FOR wa_spfli-carrid DEFAULT 'AA' TO 'SQ'.

SELECT *
  FROM spfli
  INTO TABLE it_spfli
  WHERE carrid IN so_car.

LOOP AT it_spfli
  INTO wa_spfli.
  WRITE:
    / wa_spfli-carrid,
      wa_spfli-connid,
      wa_spfli-cityfrom,
      wa_spfli-airpfrom,
      wa_spfli-cityto,
      wa_spfli-airpto,
      wa_spfli-fltime,
      wa_spfli-deptime.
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
    INTO CORRESPONDING FIELDS OF wa_spfli.


  CALL SCREEN 100.


*---------------------------------------------------------------------*
*  MODULE user_command_0100 INPUT
*---------------------------------------------------------------------*
*
*---------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'back'.
      SET SCREEN 0.
    WHEN 'save'.
      MESSAGE i555(bc_global) WITH 'Simulation der Sicherung'.
  ENDCASE.
ENDMODULE.                    "user_command_0100 INPUT
