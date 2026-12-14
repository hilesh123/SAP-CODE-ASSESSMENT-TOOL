REPORT  ych_b03a_interne_tabellen.
*       Interne Tabellen (Kapitel 3)
*===========================================================
*Aufrufe
PARAMETERS definit  RADIOBUTTON GROUP a.
PARAMETERS arten    RADIOBUTTON GROUP a.
PARAMETERS pointer  RADIOBUTTON GROUP a.
PARAMETERS ein_les  RADIOBUTTON GROUP a.
PARAMETERS aendern  RADIOBUTTON GROUP a.
PARAMETERS loeschen RADIOBUTTON GROUP a.
PARAMETERS les_grup RADIOBUTTON GROUP a.

CASE 'X'.
  WHEN definit.  PERFORM itab_definition.
  WHEN arten.    PERFORM itab_arten.
  WHEN pointer.  PERFORM pointer_grundlagen.
  WHEN ein_les.  PERFORM itab_einfuegen_einzellesen.
  WHEN aendern.  PERFORM itab_aendern.
  WHEN loeschen. PERFORM itab_loeschen.
  WHEN les_grup. PERFORM itab_lesen_satzgruppe.
ENDCASE.

*================================================================
*Definitionsarten f r interne Tabellen
*Folien: BC401= 3-8 -> 3-12;  TAW10-2= 3-7 -> 3-12

FORM itab_definition.
BREAK-POINT.

*Datendefinitionen
*Zeilentyp lokal
  TYPES:   BEGIN OF zeilentyp_lokal.
  INCLUDE    TYPE sflight.
  TYPES:     seatsfree  TYPE i,
           END OF zeilentyp_lokal.

*Tabelleneigenschaften direkt
  DATA     itab1              TYPE SORTED TABLE OF zeilentyp_lokal
                              WITH UNIQUE KEY carrid connid fldate.
  DATA     aber1              LIKE LINE OF itab1.

*Tabelleneigenschaften mittels lokalem Tabelltyp im Programm
  TYPES:   tabellentyp_lokal  TYPE SORTED TABLE OF zeilentyp_lokal
                              WITH UNIQUE KEY carrid connid fldate.

  DATA     itab2              TYPE tabellentyp_lokal.
  DATA     aber2              LIKE LINE OF itab2.

*Tabelleneigenschaften mittels globalen Tabellentyp im Dictionary
  DATA     itab3              TYPE ychtabellentyp_global.
  DATA     aber3              LIKE LINE OF itab3.

*Verarbeitungsanweisungen
  SELECT * FROM sflight INTO CORRESPONDING FIELDS OF TABLE itab1
    WHERE carrid = 'LH' AND connid = '400'.

  LOOP AT itab1 INTO aber1.
    aber1-seatsfree = aber1-seatsmax - aber1-seatsocc.
    MODIFY itab1 FROM aber1.
  ENDLOOP.

  CLEAR itab2.
  FREE  itab3.
  MOVE itab1 TO itab2.
  MOVE itab2 TO itab3.

  LOOP AT itab3 INTO aber3.
    WRITE:/ aber3-carrid, aber3-connid, aber3-fldate,
            aber3-seatsmax, aber3-seatsocc, aber3-seatsfree.
  ENDLOOP.
ENDFORM.

*============================================================
*Tabellenarten
*Folien: BC401= 3-14 -> 3-16;  TAW10-2= 3-13 -> 3-15

FORM itab_arten.
  BREAK-POINT.
*----------------------------------------------------------------
* Grobe Regel:
*   STANDARD TABLE = kleine Tabellen
*   SORTED TABLE   = grosse Tabellen mit vorwiegend
*                    sequentiellem Zugriff (LOOP AT ... ENDLOOP)
*   HASHED TABLE   = grosse Tabellen mit vorwiegend
*                    direktem Zugriff (READ TABLE ...)
*----------------------------------------------------------------

*Datendefinitionen
  DATA       itab1 TYPE SORTED TABLE OF sflight
             WITH UNIQUE KEY carrid connid fldate.
  DATA       aber1 LIKE LINE OF itab1.

  DATA       itab2 TYPE HASHED TABLE OF spfli
             WITH UNIQUE KEY carrid connid.
  DATA       aber2 LIKE LINE OF itab2.

  DATA       itab3 TYPE HASHED TABLE OF saplane
             WITH UNIQUE KEY planetype.
  DATA       aber3 LIKE LINE OF itab3.

  DATA       itab4 TYPE STANDARD TABLE OF scarr.
  DATA       aber4 LIKE LINE OF itab4.

*Verarbeitungsanweisungen
*Eingabeteil
  SELECT * FROM sflight INTO TABLE itab1.
  SELECT * FROM spfli   INTO TABLE itab2.
  SELECT * FROM saplane INTO TABLE itab3.
  SELECT * FROM scarr   INTO TABLE itab4.

* Ausgabeteil
  LOOP AT itab1 INTO aber1 WHERE carrid = 'LH'.

    READ TABLE itab2 INTO aber2
    WITH TABLE KEY carrid = aber1-carrid connid = aber1-connid.

    READ TABLE itab3 INTO aber3
    WITH TABLE KEY planetype = aber1-planetype.

    READ TABLE itab4 INTO aber4
    WITH KEY carrid = aber1-carrid.

    WRITE:/ aber1-carrid, aber1-connid, aber1-fldate,
            aber1-seatsmax, aber1-seatsocc,
            aber2-cityfrom(15), aber2-cityto(15),
            aber4-carrname(15), aber3-planetype, aber3-producer.

  ENDLOOP.
ENDFORM.

*============================================================
*Grundlagen Feldsymbole
*Folien: BC401= 3-19 -> 3-20;  TAW10-2= 3-20 -> 3-21

FORM pointer_grundlagen.
  BREAK-POINT.

*Datendefinitionen
  DATA          feld  TYPE i VALUE 4.
  FIELD-SYMBOLS <fs>  TYPE ANY.

*Verarbeitungsanweisungen
  ASSIGN feld TO <fs>.
  <fs> = 77.
  WRITE:/ <fs>, feld.
ENDFORM.

*============================================================
*Einf gen und lesen Einzelsatz
*Folien: BC401= 3-22 -> 3-25;  TAW10-2= 3-21 -> 3-24

FORM itab_einfuegen_einzellesen.
  BREAK-POINT.

*Datendefintionen
  TYPES:        BEGIN OF struk,
                key(3)   TYPE n,
                feld1(4) TYPE c,
                feld2(3) TYPE p DECIMALS 2,
                END OF   struk.
  DATA          itab1    TYPE SORTED TABLE OF struk
                         WITH UNIQUE KEY KEY.
  DATA          aber1    LIKE LINE OF itab1.
  FIELD-SYMBOLS <point1> LIKE LINE OF itab1.

  DATA          itab2    LIKE itab1.
  DATA          aber2    LIKE LINE OF itab2.

*Verarbeitungsanweisungen
  REFRESH: itab1, itab2.
  aber1-key = 555. aber1-feld1 = 'EEEE'. aber1-feld2 = '567.89'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 111. aber1-feld1 = 'AAAA'. aber1-feld2 = '123.45'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 222. aber1-feld1 = 'BBBB'. aber1-feld2 = '234.56'.
  INSERT aber1 INTO itab1 INDEX 2.

  aber2-key = 333. aber2-feld1 = 'CCCC'. aber2-feld2 = '345.67'.
  INSERT aber2 INTO TABLE itab2.
  aber2-key = 444. aber2-feld1 = 'DDDD'. aber2-feld2 = '456.78'.
  INSERT aber2 INTO TABLE itab2.

  INSERT LINES OF itab2 INTO TABLE itab1.
  LOOP AT itab1 INTO aber1.
    WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
  ENDLOOP.

*
  ULINE.
  CLEAR aber1.
  READ TABLE itab1 INDEX 4 INTO aber1 TRANSPORTING key feld2.
  WRITE:/ aber1-key, aber1-feld1, aber1-feld2.

  CLEAR: aber1, aber2.
  aber2-key = 333.
  READ TABLE itab1 INTO aber1 FROM aber2.
  WRITE:/ aber1-key, aber1-feld1, aber1-feld2.

  CLEAR aber1.
  READ TABLE itab1 INTO aber1 WITH TABLE KEY key = 222.
  WRITE:/ aber1-key, aber1-feld1, aber1-feld2.

  CLEAR aber1.
  READ TABLE itab1 INTO aber1 WITH KEY feld1 = 'AAAA'.
  WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
*
  ULINE.
  READ TABLE itab1 INDEX 4 ASSIGNING <point1>.
  <point1>-feld1 = 'XXXX'.
  WRITE:/ <point1>-key, <point1>-feld1, <point1>-feld2.

  ULINE.
  LOOP AT itab1 ASSIGNING <point1>.
    WRITE:/ <point1>-key, <point1>-feld1, <point1>-feld2.
  ENDLOOP.
ENDFORM.

*============================================================
* ndern Einzelsatzes
*Folien: BC401= 3-26 -> 3-27;  TAW10-2= 3-25 -> 3-26

FORM itab_aendern.
  BREAK-POINT.

*Datendefinitionen
  TYPES:        BEGIN OF struk,
                key(3)   TYPE n,
                feld1(4) TYPE c,
                feld2(3) TYPE p DECIMALS 2,
                END OF   struk.
  DATA          itab1    TYPE SORTED TABLE OF struk
                         WITH UNIQUE KEY KEY.
  DATA          aber1    LIKE LINE OF itab1.
  FIELD-SYMBOLS <point1> LIKE LINE OF itab1.

*Verarbeitungsanweisungen
  aber1-key = 111. aber1-feld1 = 'AAAA'. aber1-feld2 = '123.45'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 222. aber1-feld1 = 'BBBB'. aber1-feld2 = '234.56'.
  INSERT aber1 INTO itab1 INDEX 2.
  aber1-key = 333. aber1-feld1 = 'CCCC'. aber1-feld2 = '345.67'.
  INSERT aber1 INTO TABLE itab1.
  LOOP AT itab1 INTO aber1.
    WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
  ENDLOOP.
*
  ULINE.
  CLEAR aber1.
  aber1-key = 222. aber1-feld1 = 'YYYY'. aber1-feld2 = '876.54'.
  MODIFY TABLE itab1 FROM aber1.

  CLEAR aber1.
  aber1-key = 333. aber1-feld1 = 'ZZZZ'. aber1-feld2 = '987.65'.
  MODIFY itab1 INDEX 3 FROM aber1.

  CLEAR aber1.
  aber1-key = 111. aber1-feld1 = 'XXXX'. aber1-feld2 = '765.43'.
  MODIFY itab1 FROM aber1 TRANSPORTING feld1 feld2 WHERE feld1 = 'AAAA'.
  LOOP AT itab1 INTO aber1.

    WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
  ENDLOOP.
*
  ULINE.
  READ TABLE itab1 INDEX 1 ASSIGNING <point1>.
  <point1>-feld1 = 'QQQQ'. <point1>-feld2 = '777.66'.

  READ TABLE itab1 INDEX 2 ASSIGNING <point1>.
  <point1>-feld1 = 'RRRR'. <point1>-feld2 = '888.77'.

  READ TABLE itab1 INDEX 3 ASSIGNING <point1>.
  <point1>-feld1 = 'SSSS'. <point1>-feld2 = '999.88'.

  LOOP AT itab1 INTO aber1.
    WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
  ENDLOOP.
ENDFORM.

*============================================================
*L schen
*Folien: BC401= 3-28;  TAW10-2= 3-27

FORM itab_loeschen.
  BREAK-POINT.

*Datendefinitionen
  TYPES:        BEGIN OF struk,
                key(3)   TYPE n,
                feld1(4) TYPE c,
                feld2(3) TYPE p DECIMALS 2,
                END OF   struk.
  DATA          itab1    TYPE SORTED TABLE OF struk
                         WITH UNIQUE KEY KEY.
  DATA          aber1    LIKE LINE OF itab1.
  FIELD-SYMBOLS <point1> LIKE LINE OF itab1.

*Verarbeitungsanweisungen
  aber1-key = 111. aber1-feld1 = 'AAAA'. aber1-feld2 = '123.45'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 222. aber1-feld1 = 'BBBB'. aber1-feld2 = '234.56'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 333. aber1-feld1 = 'CCCC'. aber1-feld2 = '345.67'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 444. aber1-feld1 = 'DDDD'. aber1-feld2 = '456.78'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 555. aber1-feld1 = 'EEEE'. aber1-feld2 = '567.89'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 666. aber1-feld1 = 'FFFF'. aber1-feld2 = '678.90'.
  INSERT aber1 INTO TABLE itab1.
  LOOP AT itab1 INTO aber1.
    WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
  ENDLOOP.

*
  ULINE.
  CLEAR aber1.
  aber1-key = 111.
  DELETE TABLE itab1 FROM aber1.

  DELETE TABLE itab1 WITH TABLE KEY key = 222.

  DELETE itab1 INDEX 1.

  DELETE itab1 WHERE feld2 >= '400.00' AND feld2 < '599.99'.

  LOOP AT itab1 INTO aber1.
    WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
  ENDLOOP.
ENDFORM.

*============================================================
*Lesen Satzgruppe in Schleifenverarbeitung
*Folien: BC401= 3-29;  TAW10-2= 3-28

FORM itab_lesen_satzgruppe.
  BREAK-POINT.

*Datendefinitionen
  TYPES:        BEGIN OF  struk,
                key(3)    TYPE n,
                feld1(4)  TYPE c,
                feld2(3)  TYPE p DECIMALS 2,
                END OF    struk.
  DATA          itab1     TYPE SORTED TABLE OF struk
                          WITH UNIQUE KEY KEY.
  DATA          aber1     LIKE LINE OF itab1.
  FIELD-SYMBOLS <point1>  LIKE LINE OF itab1.

*Verarbeitungsanweisungen
  aber1-key = 111. aber1-feld1 = 'AAAA'. aber1-feld2 = '123.45'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 222. aber1-feld1 = 'BBBB'. aber1-feld2 = '234.56'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 333. aber1-feld1 = 'CCCC'. aber1-feld2 = '345.67'.
  INSERT aber1 INTO TABLE itab1.
  aber1-key = 444. aber1-feld1 = 'DDDD'. aber1-feld2 = '456.78'.
  INSERT aber1 INTO TABLE itab1.
  LOOP AT itab1 INTO aber1.
    WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
  ENDLOOP.
*
  ULINE.
  LOOP AT itab1 INTO aber1 FROM 2 TO 3.
    WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
  ENDLOOP.
*
  ULINE.
  LOOP AT itab1 INTO aber1 WHERE feld2 > '300'.
    WRITE:/ aber1-key, aber1-feld1, aber1-feld2.
  ENDLOOP.
*
  ULINE.
  LOOP AT itab1 ASSIGNING <point1>.
    WRITE:/ <point1>-key, <point1>-feld1, <point1>-feld2.
  ENDLOOP.
ENDFORM.
