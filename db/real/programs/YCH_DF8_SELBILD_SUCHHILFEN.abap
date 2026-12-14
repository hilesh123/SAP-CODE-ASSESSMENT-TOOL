REPORT  ych_df8_selbild_suchhilfen MESSAGE-ID ychmsg.
*       Selektionsbild, Suchhilfen
*Hinweis=========================================================
* Der beste Ort, um Suchhilfen in ein Programm einzubringen, ist
* die Dictionary-Struktur, mit der die zentrale interne Tabelle
* definiert wird.
* Im Pflegedialog f r einje Dictionary-Struktur kann im Tabstrip
* "Eingabehilfe/-pr fung" zu jedem Feld eine Suchhilfe angeh ngt
* werden.
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab  TYPE TABLE OF ychstruk_suchhilfe.
DATA    aber  LIKE LINE OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS so_carr FOR aber-carrid NO-EXTENSION NO INTERVALS.
SELECT-OPTIONS so_conn FOR aber-connid NO INTERVALS.
SELECT-OPTIONS so_date FOR aber-fldate.

*Verarbeitungsanweisungen========================================
*Eingabeteil
AT SELECTION-SCREEN.
  SELECT *
         FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF  TABLE itab
         WHERE carrid IN so_carr
           AND connid IN so_conn
           AND fldate IN so_date.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

*Ausgabeteil
END-OF-SELECTION.
  LOOP AT itab INTO aber.
    NEW-LINE.
    WRITE: aber-carrid, aber-connid, aber-fldate,
           aber-seatsmax, aber-seatsocc,
           aber-cityfrom, aber-cityto, aber-carrname.
  ENDLOOP.
