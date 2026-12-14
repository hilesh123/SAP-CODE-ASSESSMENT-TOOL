REPORT  ych_ad2_verarbeitungsanweis MESSAGE-ID ychmsg.
*       Grundwortschatz, Verarbeitungsanweisungen
*DATENDEFINITIONEN===============================================
*Interne Tabelle
DATA    itab1      TYPE TABLE OF sflight.

*Arbeitsbereiche
DATA    aber1      TYPE sflight.
DATA    aber2      LIKE aber1.
DATA    aber3      TYPE ychstruk.

TYPES:  BEGIN OF   struk4,
        flugges    TYPE s_carr_id,
        flugnum    TYPE s_conn_id,
        flugdat    TYPE s_date,
        kapazitaet TYPE s_seatsmax,
        belegung   TYPE s_seatsocc,
        END OF     struk4.
DATA    aber4      TYPE struk4.

*Arbeitsfelder
DATA:   feld1      TYPE s_carr_id,
        feld2(15)  TYPE c,
        feld3      TYPE i,
        feld4      TYPE land1.

*VERARBEITUNGSANWEISUNGEN========================================
BREAK-POINT.

*Datenbeschaffung
SELECT * FROM sflight INTO TABLE itab1 WHERE carrid = 'AA'..
*
SELECT SINGLE * FROM sflight INTO aber1 WHERE carrid = 'AA'.
IF sy-subrc NE 0.
  MESSAGE i008.           "Keine Daten gefunden
ENDIF.

*----------------------------------------------------------------
*Daten bertragung
MOVE aber1 TO aber2.                                          "ok

MOVE-CORRESPONDING aber1 TO aber3.
"Fehler!!!
CLEAR aber3.
MOVE-CORRESPONDING aber1 TO aber3.           "gleichnamige Felder

MOVE-CORRESPONDING aber1 TO aber4.
"Fehler!!!
CLEAR aber4.
MOVE-CORRESPONDING aber1 TO aber4.     "keine Namensgleichheit!!!
CLEAR aber4.
MOVE aber1-carrid   TO aber4-flugges.
MOVE aber1-connid   TO aber4-flugnum.
MOVE aber1-fldate   TO aber4-flugdat.
MOVE aber1-seatsmax TO aber4-kapazitaet.
MOVE aber1-seatsocc TO aber4-belegung.

MOVE aber1-carrid TO feld1.                                   "ok
MOVE feld1 TO feld2.                  "gem ss Konvertierungsregel
*MOVE feld2 TO feld3.                                   "Fehler!!!

CLEAR feld3.
BREAK-POINT.

*----------------------------------------------------------------
*Berechnen Formel (Algebra)
*
COMPUTE aber3-prozent = aber3-seatsocc * 100 / aber3-seatsmax.
aber3-seatsfree = aber3-seatsmax - aber3-seatsocc.
feld1 = aber1-carrid.

*----------------------------------------------------------------
*Fallunterscheidung
*
IF     feld1 = 'LH'.
  MOVE 'Lufthansa' TO feld2.
  MOVE 'DE' TO feld4.
ELSEIF feld1 = 'SR'.
  MOVE 'Swissair' TO feld2.
  MOVE 'CH' TO feld4.
ELSEIF feld1 = 'AZ'.
  MOVE 'Alitalia' TO feld2.
  MOVE 'IT' TO feld4.
ELSE.
  MOVE 'Andere' TO feld2.
  MOVE space TO feld4.
ENDIF.
*
CASE feld1.
  WHEN 'LH'.
    MOVE 'Lufthansa' TO feld2.
    MOVE 'DE' TO feld4.
  WHEN 'SR'.
    MOVE 'Swissair' TO feld2.
    MOVE 'CH' TO feld4.
  WHEN 'AZ'.
    MOVE 'Alitalia' TO feld2.
    MOVE 'IT' TO feld4.
  WHEN OTHERS.
    MOVE 'Andere' TO feld2.
    MOVE space TO feld4.
ENDCASE.
*
IF aber3-carrid = 'AA' AND  aber3-seatsocc > 200.
  WRITE 'Alles ok!'.
ENDIF.

*----------------------------------------------------------------
*Schleifen
BREAK-POINT.

DO 3 TIMES.
  WRITE:/ 'DO-Schleife1', sy-index.
ENDDO.

CLEAR feld3.
DO.
  IF feld3 = 3.
    EXIT.
  ENDIF.
  ADD 1 TO feld3.
  CHECK feld3 NE 2.
  WRITE:/ 'DO-Schleife2', sy-index, feld3.
ENDDO.

CLEAR feld3.
WHILE feld3 <= 3.
  WRITE:/ 'WHILE-Schleife', sy-index, feld3.
  ADD 1 TO feld3.
ENDWHILE.

ULINE.
WRITE:/ 'LOOP...ENDLOOP:'.
LOOP AT itab1 INTO aber1.
  WRITE:/ aber1-carrid, aber1-connid, aber1-fldate.
ENDLOOP.

ULINE.
WRITE:/ 'SELECT...ENDSELECT:'.
SELECT * FROM sflight INTO aber1 WHERE carrid = 'AA'..
  WRITE:/ aber1-carrid, aber1-connid, aber1-fldate.
ENDSELECT.
