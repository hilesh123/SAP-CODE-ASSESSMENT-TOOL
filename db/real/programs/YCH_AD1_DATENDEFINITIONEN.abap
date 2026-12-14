REPORT  ych_ad1_datendefinitionen.
*       Grundwortschatz, Datendefinitionen
*DATENDEFINITIONEN===============================================
*global via Dictionary
*================================================================
*interne Tabellen
DATA    itab1  TYPE TABLE OF ychstruk.      "Strukturvorlage
DATA    itab2  TYPE TABLE OF sflight.       "DB-Tabelle/-View
DATA    itab3  LIKE itab1.                  "Interne Tabelle

*----------------------------------------------------------------
*Arbeitsbereiche
DATA    aber1  LIKE LINE OF itab1.          "Interne Tabelle
DATA    aber2  TYPE ychstruk.               "Strukturvorlage
DATA    aber3  TYPE sflight.                "DB-Tabelle/-View
DATA    aber4  LIKE aber1.                  "Arbeitsbereich

*----------------------------------------------------------------
*Arbeitsfelder
DATA    feld1  LIKE aber1-seatsmax.         "Arbeitsbereichsfeld
DATA    feld2  TYPE ychstruk-seatsmax.      "Strukturvorlagenfeld
DATA    feld3  TYPE sflight-seatsmax.       "DB-Tabellenfeld
DATA    feld4  TYPE s_seatsmax.             "Datenelement
DATA    feld5  LIKE feld1.                  "Feld

DATA    feld6  TYPE s_seatsmax VALUE 133.   "Vorbelegung

*----------------------------------------------------------------
*Selektionsfelder
PARAMETERS param1 LIKE aber1-carrid.        "Arbeitsbereichsfeld
PARAMETERS param2 TYPE ychstruk-carrid.     "Strukturfeld
PARAMETERS param3 TYPE sflight-carrid.      "DB-Tabellenfeld
PARAMETERS param4 TYPE s_carr_id.           "Datenelement
PARAMETERS param5 LIKE param1.              "Selektionsfeld

PARAMETERS param6 TYPE s_carr_id DEFAULT 'AZ'. "Vorbelegung

*----------------------------------------------------------------
*Konstanten / Literale
CONSTANTS  konst1 LIKE aber1-carrid    VALUE 'AA'.
CONSTANTS  konst2 TYPE ychstruk-carrid VALUE 'AB'.
CONSTANTS  konst3 TYPE sflight-carrid  VALUE 'AZ'.
CONSTANTS  konst4 TYPE s_carr_id       VALUE 'LH'.
CONSTANTS  konst5 LIKE konst1          VALUE 'UA'.

CONSTANTS  konst6 TYPE s_conn_id       VALUE 400.
CONSTANTS  konst7 TYPE s_date          VALUE '20031224'.
CONSTANTS  konst8 TYPE ychde_prozent   VALUE '-67.25'.

*----------------------------------------------------------------
*Schnittstellenbereiche f r Dynpro's
TABLES  ychstruk.                           "Strukturvorlage
TABLES  sflight.                            "DB-Tabelle/-View

*----------------------------------------------------------------
*LIKE auch bei Dictionary-Objekten (nicht mehr bei ABAP-Object)
DATA    feld9  LIKE sflight-seatsmax.
DATA    aber9  LIKE ychstruk.
DATA    itab9  LIKE TABLE OF spfli.

*----------------------------------------------------------------
*interne Tabelle alter Bauart
DATA    itab4  LIKE ychstruk OCCURS 100 WITH HEADER LINE.

*LIKE ychstruk:     definiert Feld-/Spalteneinteilung
*OCCURS 100:        erzeugt interne Tabelle
*                   (Die Angabe der Tabellengr sse ist heute
*                   nicht mehr relevant; deshalb h ufig auch
*                   die Schreibweise: OCCURS 0)
*WITH HEADER LINE:  erzeugt zugeh rigen Arbeitsbereich
*Problem:           interne Tabelle und Arbeitsbereich
*                   haben gleichen Namen


*DATENDEFINITIONEN===============================================
*lokal im Programm
*================================================================
* Arbeitsfelder
DATA    felda     TYPE i.            "Ganzzahlfeld, Z hler
DATA    feldb(7)  TYPE c.            "Characterfeld, alle Zeichen
DATA    feldc(5)  TYPE n.            "Characterfeld, nur Ziffern
DATA    feldd(4)  TYPE p DECIMALS 2. "Festkommafeld, L nge in Bytes
*                 Datenlange = Anz.Bytes * 2 - 1
DATA    felde     TYPE d.            "Datumsfeld jjjjmmtt
DATA    feldf     TYPE d VALUE '20001205'.

*----------------------------------------------------------------
*Konstanten
CONSTANTS konsta(3) TYPE c VALUE 'ABC'.

*----------------------------------------------------------------
*Strukturvorlagen programmlokal
TYPES:  BEGIN OF  struk1,
        carrid    TYPE scarr-carrid,
        connid    TYPE s_conn_id,
        fldate    TYPE d,
        planetype TYPE s_planetye,
        carrname  TYPE s_carrname,
        cityfrom  TYPE s_from_cit,
        cityto    TYPE s_to_city,
        seatsmax  TYPE s_seatsmax,
        seatsocc  TYPE s_seatsocc,
        producer  TYPE s_prod,
        seatsfree TYPE ychde_seatsfree,
        prozent   TYPE ychde_prozent,
        END OF    struk1.

TYPES:  BEGIN OF  struk2,
        carrid    TYPE scarr-carrid,
        connid    TYPE s_conn_id,
        carrname  TYPE s_carrname,
        cityfrom  TYPE s_from_cit,
        cityto    TYPE s_to_city,
        END OF    struk2.

*----------------------------------------------------------------
*Arbeitsbereiche
DATA    abera     TYPE struk1.             "lokale Strukturvorlage
DATA    aberb     TYPE struk2.

*----------------------------------------------------------------
*interne Tabellen
DATA    itaba     TYPE TABLE OF struk1.    "lokale Strukturvorlage
DATA    itabb     TYPE TABLE OF struk2.

*----------------------------------------------------------------
*Direkte Arbeitsbereichesdefinition (nicht mehr bei ABAB Objects)
DATA:   BEGIN OF aberc,                    "Arbeitsbereich
        carrid    LIKE scarr-carrid,
        connid    LIKE sflight-connid,
        carrname  LIKE scarr-carrname,
        cityfrom  LIKE spfli-cityfrom,
        cityto    LIKE spfli-cityto,
        END OF aberc.

*Verarbeitungsanweisungen========================================
BREAK-POINT.
