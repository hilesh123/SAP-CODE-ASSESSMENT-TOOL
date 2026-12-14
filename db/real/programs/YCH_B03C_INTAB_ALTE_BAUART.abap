REPORT  ych_b03c_intab_alte_bauart.
*       Interne Tabellen, alte Bauart
*       Folien: BC401= 3-32; TAW10-2= 3-31
*================================================================
TYPES:  BEGIN OF struk,
          key1(2)  TYPE n,
          feld1(3) TYPE c,
          feld2(2) TYPE n,
        END OF struk.

DATA    itab TYPE struk OCCURS 0 WITH HEADER LINE.
*----------------------------------------------------------------
START-OF-SELECTION.
  BREAK-POINT.
  CLEAR itab.

  itab-key1 = '55'. itab-feld1 = 'EEE'.
  APPEND itab.

  itab-key1 = '22'. itab-feld1 = 'BBB'.
  APPEND itab.

  itab-key1 = '44'. itab-feld1 = 'DDD'.
  APPEND itab.

  itab-key1 = '44'. itab-feld1 = '444'.
  APPEND itab.

  itab-key1 = '11'. itab-feld1 = 'AAA'.
  APPEND itab.

  itab-key1 = '33'. itab-feld1 = 'CCC'.
  APPEND itab.

  SORT itab BY key1.

  LOOP AT itab.
    WRITE:/ itab-key1, itab-feld1, itab-feld2.
  ENDLOOP.
  ULINE.

*-----------------------------------------------------------------
  LOOP AT itab.
    MOVE itab-key1 TO itab-feld2.
    MODIFY itab.
  ENDLOOP.

  LOOP AT itab.
    WRITE:/ itab-key1, itab-feld1, itab-feld2.
  ENDLOOP.
  ULINE.

*----------------------------------------------------------------
  READ TABLE itab WITH KEY key1 = '44'.
  IF sy-subrc NE 0.
    WRITE:/ 'Tabellenzeile nicht gefunden'.
  ELSE.
    itab-feld1 = 'XXX'.
    MODIFY itab INDEX sy-tabix.
  ENDIF.

  READ TABLE itab WITH KEY feld1 = 'CCC'.
  DELETE itab INDEX sy-tabix.

  LOOP AT itab WHERE feld1 > 'D  '.
    WRITE:/ itab-key1, itab-feld1, itab-feld2.
  ENDLOOP.
  ULINE.

  LOOP AT itab FROM 1 TO 3.
    WRITE:/ itab-key1, itab-feld1, itab-feld2.
  ENDLOOP.
