REPORT  ych_ae3_intab_weitere_befehle.
*       Interne Tabellen, weitere Befehle
*================================================================
TYPES:  BEGIN OF struk,
          key1(2)  TYPE n,
          feld1(3) TYPE c,
          feld2(2) TYPE n,
        END OF struk.

DATA    itab TYPE TABLE OF struk.
DATA    aber LIKE LINE OF itab.
*----------------------------------------------------------------
START-OF-SELECTION.
  BREAK-POINT.
  CLEAR itab.

  aber-key1 = '55'. aber-feld1 = 'EEE'.
  APPEND aber TO itab.

  aber-key1 = '22'. aber-feld1 = 'BBB'.
  APPEND aber TO itab.

  aber-key1 = '44'. aber-feld1 = 'DDD'.
  APPEND aber TO itab.

  aber-key1 = '44'. aber-feld1 = '444'.
  APPEND aber TO itab.

  aber-key1 = '11'. aber-feld1 = 'AAA'.
  APPEND aber TO itab.

  aber-key1 = '33'. aber-feld1 = 'CCC'.
  APPEND aber TO itab.

  SORT itab BY key1.

  LOOP AT itab INTO aber.
    WRITE:/ aber-key1, aber-feld1, aber-feld2.
  ENDLOOP.
  ULINE.

*-----------------------------------------------------------------
  LOOP AT itab INTO aber.
    MOVE aber-key1 TO aber-feld2.
    MODIFY itab FROM aber.
  ENDLOOP.

  LOOP AT itab INTO aber.
    WRITE:/ aber-key1, aber-feld1, aber-feld2.
  ENDLOOP.
  ULINE.

*----------------------------------------------------------------
  READ TABLE itab INTO aber WITH KEY key1 = '44' BINARY SEARCH.
  IF sy-subrc NE 0.
    WRITE:/ 'Tabellenzeile nicht gefunden'.
  ELSE.
    aber-feld1 = 'XXX'.
    MODIFY itab FROM aber INDEX sy-tabix.
  ENDIF.

  READ TABLE itab INTO aber WITH KEY feld1 = 'CCC'.
  DELETE itab INDEX sy-tabix.

  LOOP AT itab INTO aber WHERE feld1 > 'D  '.
    WRITE:/ aber-key1, aber-feld1, aber-feld2.
  ENDLOOP.
  ULINE.

  LOOP AT itab INTO aber FROM 1 TO 3.
    WRITE:/ aber-key1, aber-feld1, aber-feld2.
  ENDLOOP.
