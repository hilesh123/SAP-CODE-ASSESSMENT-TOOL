REPORT  ych_b06_91_loesung_itab MESSAGE-ID z99msg LINE-SIZE 500.
*       Kapitel 6, L sung 1: Interne Tabellen
*Aufgabenstellung================================================
* Machen Sie sich mit dem Rumpfprogramm vertraut.
* Der Funktionsbaustein "BC402_CREATE_SEP_STRING" dient zur
* Erzeugung von Zeichenketten f r ABAP- bungen.
* In diesem Fall werden 15 S tze aus der DB-Tabelle "SCARR"
* gelesen und als eine lange Zeichenkette im Arbeitsbereich
* "kette1" bereitgestellt.
* Achtung: Einige S tze sind doppelt vorhanden.
* Das nachfolgende Coding enth lt bereits die Zerlegung der
* Zeichenkette in die Datens tze (kette2) und die Datenfelder
* (aber2).
* L sen Sie die Einzelaufgabe a (siehe unten).

*Definitionen====================================================
DATA    kette1           TYPE string.
DATA    kette2           TYPE string.

TYPES:  BEGIN OF struk,
          mandt(3)       TYPE c,
          carrid(3)      TYPE c,
          carrname(20)   TYPE c,
          currcode(5)    TYPE c,
          url(20)        TYPE c,
        END OF struk.
DATA    aber1            TYPE struk.

DATA    aber2            TYPE scarr.

DATA    itab1            TYPE SORTED TABLE OF scarr
                         WITH UNIQUE KEY mandt carrid.

DATA    itab2            TYPE SORTED TABLE OF scarr
                         WITH NON-UNIQUE KEY mandt carrid.

*Anweisungen=====================================================
START-OF-SELECTION.
  PERFORM erzeugen_zeichenkette.
  WRITE:/ kette1.
*----------------------------------------------------------------
*  Aufgabe a)
*  Erweitern Sie das Coding um folgende Funktionen:
*  Legen Sie zwei interne Tabellen mit folgenden Eigenschaften an:
*    Tabellennamen = ITAB1 und ITAB2
*    Tabellenart   = SORTED TABLE
*    Strukturtyp   = SCARR
*    mit Schl ssel = CARRID (ITAB1: eindeutig, ITAB2: mehrdeutig)
*  Speichern Sie die Datens tze in der ITAB1.
*  Da die ITAB1 nur einen Datensatz pro Schl ssel zul sst, werden
*  die doppelten abgelehnt.
*  Speichern Sie die doppelten Datens tze in der ITAB2 ab.
*  Erstellen Sie anschliessend eine Liste der doppelten Datens tze
*  aus der ITAB2.
*
  ULINE.
  WHILE NOT kette1 IS INITIAL.

    SHIFT kette1 BY 2 PLACES.
    SEARCH kette1 FOR '##'.
    IF sy-subrc = 0.
      kette2 = kette1(sy-fdpos).
      SHIFT kette1 BY sy-fdpos PLACES.

      SPLIT kette2 AT '#'
      INTO aber1-mandt
           aber1-carrid
           aber1-carrname
           aber1-currcode
           aber1-url.

      MOVE-CORRESPONDING  aber1 TO aber2.

      INSERT aber2 INTO TABLE itab1.
      IF sy-subrc NE 0.
        INSERT aber2 INTO TABLE itab2.
      ENDIF.

    ENDIF.
  ENDWHILE.

  LOOP AT itab2 INTO aber2.
    WRITE:/ aber2-mandt,
            aber2-carrid,
            aber2-carrname,
            aber2-currcode,
            aber2-url.
  ENDLOOP.

*Unterroutinen===================================================
FORM erzeugen_zeichenkette.
  CALL FUNCTION 'BC402_CREATE_SEP_STRING'
       EXPORTING
            im_number     = '15'
            im_table_name = 'SCARR'
            im_seperator  = '#'
            im_unique     = ' '
       IMPORTING
            ex_string     = kette1.
  IF sy-subrc NE 0. MESSAGE a000 WITH 'Fehler'. ENDIF.
ENDFORM.
