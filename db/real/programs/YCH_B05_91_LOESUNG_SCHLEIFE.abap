REPORT  ych_b05_91_loesung_schleife MESSAGE-ID ychmsg LINE-SIZE 500.
*       Kapitel 5, L sung 1: Schleife
*Aufgabenstellung================================================
* Machen Sie sich mit dem Rumpfprogramm vertraut.
* Der Funktionsbaustein "BC402_CREATE_SEP_STRING" dient zur
* Erzeugung von Zeichenketten f r ABAP- bungen.
* In diesem Fall werden 15 S tze aus der DB-Tabelle "SCARR"
* gelesen und als eine lange Zeichenkette im Arbeitsbereich
* "kette1" bereitgestellt.
* L sen Sie die Einzelaufgabe a (siehe unten).

*Definitionen====================================================
DATA    kette1  TYPE string.
DATA    kette2  TYPE string.

TYPES:  BEGIN OF struk,
          mandt(3)       TYPE c,
          carrid(3)      TYPE c,
          carrname(20)   TYPE c,
          currcode(5)    TYPE c,
          url(20)        TYPE c,
        END OF struk.
DATA    aber1            TYPE struk.

DATA    aber2            TYPE scarr.

*Anweisungen=====================================================
START-OF-SELECTION.
  PERFORM erzeugen_zeichenkette.
  WRITE:/ kette1.
*----------------------------------------------------------------
* Aufgabe a)
* Analysieren Sie die Zeichenkette im Arbeitsbereich "kette1".
* Die Zeichenkette enth lt 15 Datens tze mit SCARR-Feldern.
* Die Datens tze sind durch '##' und die Datenfelder durch "#"
* voneinander getrennt.
* Zerlegen Sie die Zeichenkette in die einzelnen Datens tze und
* jeden Datensatz in die einzelnen Datenfelder.
* Geben Sie pro Datensatz die Datenfelder typgerecht aus.
* Programmieren Sie das Ganze mithilfe einer Verarbeitungsschleife.
  ULINE.
  WHILE NOT kette1 IS INITIAL.

*break-point.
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

      WRITE:/ aber2-mandt,
              aber2-carrid,
              aber2-carrname,
              aber2-currcode,
              aber2-url.
    ENDIF.
  ENDWHILE.

*Unterroutinen===================================================
FORM erzeugen_zeichenkette.
  CALL FUNCTION 'BC402_CREATE_SEP_STRING'
       EXPORTING
            im_number     = '15'
            im_table_name = 'SCARR'
            im_seperator  = '#'
            im_unique     = 'X'
       IMPORTING
            ex_string     = kette1.
  IF sy-subrc NE 0. MESSAGE a000 WITH 'Fehler'. ENDIF.
ENDFORM.
