REPORT zah_gut.
* Anzeigen einer Liste mit Verbindungen. Auf dem dazugeh rigen
* Dynpro werden Details der obersten angekreuzten Verbindung angezeigt.
* Nach Prozessierung des Dynpros wird wieder die Liste dargestellt, und
* die Markierung der angezeigten Verbindung ist entfernt und nicht
* mehr eingabebereit.
TABLES: spfli.
DATA:
  mark,
  carrier TYPE spfli-carrid,
  connection TYPE spfli-connid,
  ok_code TYPE sy-ucomm.


SELECT carrid connid
  FROM spfli
  INTO  (carrier, connection).
  WRITE: / mark AS CHECKBOX,
           carrier,
           connection.
  HIDE: carrier, connection.
ENDSELECT.

SET PF-STATUS 'GRUNDLISTE'.

AT USER-COMMAND.
  CASE sy-ucomm.
    WHEN 'SHOW_DETAILS'.
      DO.
        CLEAR mark.
        READ LINE sy-index FIELD VALUE mark.
        IF sy-subrc <> 0. EXIT. ENDIF.
        CHECK NOT mark IS INITIAL.
        SELECT SINGLE *
          FROM spfli
          WHERE carrid = carrier AND
                connid = connection.
        MODIFY CURRENT LINE FIELD FORMAT mark INPUT OFF
                            FIELD VALUE mark FROM space.
        CALL SCREEN 100.
        EXIT.
      ENDDO.
  ENDCASE.


* PBO-Module von Dynpro 100.
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'S_100'.
  SET TITLEBAR 'T_100'.
ENDMODULE.                 " STATUS_0100  OUTPUT


* PAI-Module von Dynpro 100.
MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      SET SCREEN 0.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_0100  INPUT
