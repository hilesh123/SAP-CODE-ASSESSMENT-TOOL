REPORT   ych_b03_05_datenobjekte.
*        Datenobjekte,  berblick
*================================================================
* Felder

DATA     feld1      TYPE i.                      "ABAP-Datentyp
DATA     feld2(5)   TYPE p DECIMALS 2.           "ABAP-Datentyp
DATA     feld3      LIKE feld2.                "Weitervererbung

DATA     feld4      TYPE ychde_prozent.           "Datenelement
DATA     feld5      TYPE scarr-carrname.       "DB-Tabellenfeld
DATA     feld6      TYPE ychstruk-seatsfree.      "Strukturfeld

TYPES    ftyp1(5)   TYPE p DECIMALS 2.           "Feldtyp lokal
DATA     feld7      TYPE ftyp1.                     "Feld lokal

* Bereiche

DATA     aber1      TYPE ychview.                      "DB-View
DATA     aber2      TYPE spfli.                     "DB-Tabelle
DATA     aber3      TYPE ychstruk.             "Struktur global

TYPES    BEGIN OF   struk4.                  "Strukturtyp lokal
INCLUDE  STRUCTURE  sflight.
TYPES    seatsfree  TYPE ychde_seatsfree.
TYPES    prozent    TYPE ftyp1.
TYPES    END OF     struk4.                     "Struktur lokal

DATA     aber4      TYPE struk4.

* interne Tabellen

DATA     itab5      TYPE TABLE OF ychview.             "DB-View
DATA     aber5      LIKE LINE OF itab5.

DATA     itab6      TYPE TABLE OF spfli.            "DB-Tabelle
DATA     aber6      LIKE LINE OF itab6.

DATA     itab7      TYPE TABLE OF ychstruk.    "Struktur global
DATA     aber7      LIKE LINE OF itab7.

DATA     itab8      TYPE TABLE OF struk4.       "Struktur lokal
DATA     aber8      LIKE LINE OF itab8.
