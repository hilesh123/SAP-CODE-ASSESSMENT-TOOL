REPORT  ych_b03_82_uebung_zeichenkette MESSAGE-ID ychmsg.
*       Kapitel 03,  bung 2: Zeichenkettenverarbeitung

*Aufgabenstellung================================================
* Machen Sie sich mit dem Rumpfprogramm vertraut.
* Der Funktionsbaustein "BC402_CREATE_SEP_STRING" dient zur
* Erzeugung von Zeichenketten f r ABAP- bungen.
* In diesem Fall wird ein Satz aus der DB-Tabelle "SFLIGHT"
* gelesen und als Zeichenkette im Arbeitsbereich "kette1"
* bereitgestellt.
* L sen Sie die Einzelaufgaben a bis c (siehe unten).

*Definitionen====================================================
DATA    kette1  TYPE string.
DATA    kette2  TYPE string.

TYPES:  BEGIN OF struk1,
          mandt(3)       TYPE c,
          carrid(3)      TYPE c,
          connid(4)      TYPE c,
          fldate(8)      TYPE c,
          price(20)      TYPE c,
          currency(5)    TYPE c,
          planetype(10)  TYPE c,
          seatsmax(10)   TYPE c,
          seatsocc(10)   TYPE c,
          paymentsum(22) TYPE c,
        END OF struk1.
DATA    aber1            TYPE struk1.

DATA    aber2            TYPE sflight.

*Anweisungen=====================================================
START-OF-SELECTION.
  PERFORM erzeugen_zeichenkette.
  WRITE:/ 'KETTE1:', kette1.
*----------------------------------------------------------------
* Aufgabe a)
* Analysieren Sie die Zeichenkette im Arbeitsbereich "kette1".
* Der Datensatz wird vorne und hinten durch "##" abgegrenzt.
* Die einzelnen Felder sind durch "#" voneinander getrennt.
* Isolieren Sie den Datensatz und  bertragen Sie ihn komplett
* als zusammenh ngende Zeichenkette in den Arbeitsbereich "kette2".
* Geben Sie den Datensatz als zusammenh ngende Zeichenkette aus.
  SKIP.
  .
  .
  .
  WRITE:/ 'KETTE2:', kette2.
*----------------------------------------------------------------
* Aufgabe b)
* Isolieren Sie die Felder und  bertragen Sie sie in die
* entsprechenden Felder im Arbeitsbereich "aber1".
* Geben Sie die Felder des "aber1" einzeln aus.
  SKIP.
  .
  .
  .
  .
  .
  WRITE:/ 'ABER1: '...
  .
  .
  .
*----------------------------------------------------------------
* Aufgabe c)
* Die Felder des Arbeitsbereichs "aber1" sind alle vom Typ "c".
* Im Arbeitsbereich "aber2" sind die gleichen Felder mit ihrem
* richtigen Typ definiert.  bertragen Sie die Felder vom "aber1"
* in den "aber2" und nutzen Sie dabei die Typkonvertierung aus.
* Geben Sie die Felder aus dem "aber2" typgerecht aus.
* Vergleichen Sie das Ergebnis mit der Ausgabe aus "aber1".
  SKIP.
  .
  WRITE:/ 'ABER2: '...
  .
  .
  .
  .
  .
  .
  .
  .
  .

*Unterroutinen===================================================
FORM erzeugen_zeichenkette.
  CALL FUNCTION 'BC402_CREATE_SEP_STRING'
       EXPORTING
            im_number     = '1'
            im_table_name = 'SFLIGHT'
            im_seperator  = '#'
            im_unique     = 'X'
       IMPORTING
            ex_string     = kette1.
  IF sy-subrc NE 0. MESSAGE a000 WITH 'Fehler'. ENDIF.
ENDFORM.
