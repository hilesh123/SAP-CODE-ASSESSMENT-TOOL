REPORT  zch_ae4_intab_ohne_aber.
*       Interne Tabellen, ohne Arbeitsbereich
*================================================================
TYPES:        BEGIN OF   struk,
                key1(2)  TYPE n,
                feld1(3) TYPE c,
                feld2(2) TYPE n,
              END OF     struk.

DATA          itab       TYPE TABLE OF struk.
DATA          aber       LIKE LINE OF itab.
FIELD-SYMBOLS <zeile>    LIKE LINE OF itab.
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

  LOOP AT itab ASSIGNING <zeile>.
    WRITE:/ <zeile>-key1, <zeile>-feld1, <zeile>-feld2.
  ENDLOOP.
  ULINE.

  SORT itab BY key1.

*-----------------------------------------------------------------
  LOOP AT itab ASSIGNING <zeile>.
    MOVE <zeile>-key1 TO <zeile>-feld2.
*   kein MODIFY n tig
  ENDLOOP.

  LOOP AT itab ASSIGNING <zeile>.
    WRITE:/ <zeile>-key1, <zeile>-feld1, <zeile>-feld2.
  ENDLOOP.
  ULINE.

*----------------------------------------------------------------
  READ TABLE itab ASSIGNING <zeile> WITH KEY key1 = '44'.
  IF sy-subrc NE 0.
    WRITE:/ 'Tabellenzeile nicht gefunden'.
  ELSE.
    <zeile>-feld1 = 'XXX'.
*   kein MODIFY n tig
  ENDIF.

  READ TABLE itab WITH KEY feld1 = 'CCC'
                  TRANSPORTING NO FIELDS.
  DELETE itab INDEX sy-tabix.

  LOOP AT itab ASSIGNING <zeile> WHERE feld1 > 'D  '.
    WRITE:/ <zeile>-key1, <zeile>-feld1, <zeile>-feld2.
  ENDLOOP.
  ULINE.

  LOOP AT itab ASSIGNING <zeile> FROM 1 TO 3.
    WRITE:/ <zeile>-key1, <zeile>-feld1, <zeile>-feld2.
  ENDLOOP.
