REPORT  ych_b02a_datenobjekte.
*       Datentypen
*===========================================================
*Aufrufe
PARAMETERS feldtyp  RADIOBUTTON GROUP a.
PARAMETERS zahlen   RADIOBUTTON GROUP a.
PARAMETERS ausdruck RADIOBUTTON GROUP a.
PARAMETERS zeichen  RADIOBUTTON GROUP a.
PARAMETERS struktur RADIOBUTTON GROUP a.

CASE 'X'.
  WHEN feldtyp.  PERFORM feldtypen.
  WHEN zahlen.   PERFORM zahlen.
  WHEN ausdruck. PERFORM ausdruecke.
  WHEN zeichen.  PERFORM zeichenketten.
  WHEN struktur. PERFORM strukturtypen.
ENDCASE.

*===========================================================
*Feldtypen
*Folien: BC401= 2-5 -> 2-7;  TAW10-2= 2-3 -> 2-7

FORM feldtypen.
  BREAK-POINT.

*Datendefinitionen
  DATA   datum1    TYPE d.

  TYPES  feldtyp2  TYPE d.
  DATA   datum2    TYPE feldtyp2.

  DATA   datum3    TYPE s_date.
  DATA   datum4    TYPE sflight-fldate.

  DATA   datum5    LIKE datum4.

  TYPE-POOLS ychtg.

  DATA   datum6    TYPE ychtg_typ1.

*Verarbeitungsanweisungen
  MOVE ychtg_konst1 TO datum6.
ENDFORM.

*=================================================================
*Zahlen
*Folien: BC401= 2-9 -> 2-12;  TAW10-2= 2-7 -> 2-11

FORM zahlen.
  BREAK-POINT.

*................................................................
*Ganzzahlen
*Datendefinitionen
  DATA    int1  TYPE i.
  DATA    int2  TYPE i  VALUE 4.
  DATA    int3  TYPE i  VALUE 3.
  DATA    int4  TYPE i  VALUE 2.

*Verarbeitungsanweisungen
  WRITE:/ 'Ganzzahlen:'.

  int1 = int2 / int3 + int4.
  WRITE:/ int1, ' =', int2, ' /', int3, ' +', int4.
  SKIP.

  int1 = 4 / 10.
  WRITE:/ int1, ' = 4 / 10'.

  int1 = 5 / 10.
  WRITE:/ int1, ' = 5 / 10'.
  ULINE.

*-----------------------------------------------------------------
*Festkommazahlen
*Datendefinitionen
  DATA    wert1(4)    TYPE p DECIMALS 2  VALUE '1234.56'.
  DATA    wert2(2)    TYPE p DECIMALS 1  VALUE '78.5'.
  DATA    ergebnis(4) TYPE p DECIMALS 2.

*Verarbeitungsanweisungen
  WRITE:/ 'Festkommazahlen:'.

  ergebnis = wert1 + wert2.
  WRITE:/ ergebnis, ' =', wert1, ' +', wert2.
  ULINE.

*----------------------------------------------------------------
*Gleitkommazahlen
*Datendefinitionen
  DATA    float   TYPE f.
  DATA    pack(5) TYPE p DECIMALS 3.

*Verarbeitungsanweisungen
  WRITE:/ 'Gleitkommazahlen:'.

  float = 73050 * '0.0727'.
  pack  = float.

  WRITE:/ 'float =', float,
        / 'pack  =', pack.
ENDFORM.

*================================================================
*Arithmetische Ausdr cke
*Folien: BC401= 2-13;  TAW10-2= 2-12

FORM ausdruecke.
  BREAK-POINT.

*Datendefinitionen
  DATA    r1(3) TYPE p DECIMALS 2.
  DATA    r2(4) TYPE p DECIMALS 4.
  DATA    r3    TYPE f.
  DATA    a     TYPE i             VALUE 201.
  DATA    b     TYPE i             VALUE 200.
  DATA    p(3)  TYPE p DECIMALS 3  VALUE 0.
  DATA    f     TYPE f             VALUE 0.

*Verarbeitungsanweisungen
  r2 = a / b.
  WRITE:/ r2, 26 '=', a, '/', b..
  r3 = a / b.
  WRITE:/ r3, 26 '=', a, '/', b.
  SKIP.
  r1 = a / b + p.
  WRITE:/ r1, 26 '=', a, '/', b, '+', p.
  r1 = a / b + f.
  WRITE:/ r1, 26 '=', a, '/', b, '+', f.
ENDFORM.

*=================================================================
*Zeichenkettenverarbeitung
*Folien: BC401= 2-14 -> 2-16;  TAW10-2= 2-13 -> 2-15

FORM zeichenketten.
  BREAK-POINT.

*Datendefinitionen
  DATA:       feld1(4)   TYPE c,
              feld2(2)   TYPE c,
              feld3(2)   TYPE c.
  DATA        termin     TYPE d.

*Verarbeitungsanweisungen
  feld1 =     'ABAP'.
  SEARCH      feld1 FOR 'B'.            "Ergebnis in SY-FDPOS
  feld1 =     'ABAP'.
  REPLACE     'AB' WITH 'BB' INTO feld1.
  feld1 =     'ABAP'.
  TRANSLATE   feld1 TO LOWER CASE.
  feld1 =     'ABAP'.
  SHIFT       feld1.
  feld1 =     'A  P'.
  CONDENSE    feld1 NO-GAPS.
  feld1 =     'AB P'.
  OVERLAY     feld1 WITH 'AAAA'.
  CLEAR feld1.
  CONCATENATE 'AB' 'AP' INTO feld1.
  CLEAR: feld2, feld3.
  SPLIT       'AB,AP' AT ',' INTO feld2 feld3.

  MOVE sy-datum TO termin.
  WRITE:/ termin+6(2), '.', termin+4(2), '.', termin(4).
ENDFORM.

*============================================================
*Strukturtypen
*Folien: BC401= 2-17 -> 2-20;  TAW10-2= 2-16 -> 2-19

FORM strukturtypen.
  BREAK-POINT.
  PERFORM strukturen_flach.
  PERFORM strukturen_tief.
  PERFORM strukturen_includes.
ENDFORM.

*------------------------------------------------------------
*Flache Strukturen mit lokalen Typen
FORM strukturen_flach.

*Datendefinitionen
  TYPES:
    BEGIN OF name1type,
      vorname(20)  TYPE c,
      nachname(20) TYPE c,
      titel(5)     TYPE c,
    END OF name1type.

  DATA name1 TYPE name1type.

  DATA:
    BEGIN OF name2,
      vorname(20)  TYPE c,
      nachname(20) TYPE c,
    END OF name2.

*Verarbeitungsanweisungen
  name1-vorname  = 'Liesel'.
  name1-nachname = 'M ller'.
  name1-titel    = 'Dr.'.

  name2-vorname  = 'Karlheiz'.
  name2-nachname = 'Meier'.

  WRITE:/ name1.
  WRITE:/ name2.
  ULINE.
ENDFORM.

*------------------------------------------------------------
*Geschachtelte Strukturen mit lokalen Typen
FORM strukturen_tief.

*Datendefinitionen
  TYPES:
    BEGIN OF nametyp,
      vorname(20)  TYPE c,
      nachname(20) TYPE c,
    END OF nametyp.

  DATA:
    BEGIN OF adresse,
      name        TYPE nametyp,
      strasse(20) TYPE c,
      ort(20)     TYPE c,
    END OF adresse.

*Verarbeitungsanweisungen
  adresse-name-vorname  = 'Liesel'.
  adresse-name-nachname = 'M ller'.
  adresse-strasse       = 'Hauptstr. 2'.
  adresse-ort           = 'Weinheim'.

  WRITE:/ adresse.
  ULINE.
ENDFORM.

*--------------------------------------------------------------
*Strukturen mit benannten Includes
FORM strukturen_includes.

*Datendefinitionen
  DATA     BEGIN OF name1.
  DATA     vorname(20)  TYPE c.
  DATA     nachname(20) TYPE c.
  DATA     END OF name1.

  DATA     BEGIN OF adresse1.
  INCLUDE  STRUCTURE name1.
  DATA     strasse(20) TYPE c.
  DATA     ort(20)     TYPE c.
  DATA     END OF adresse1.

  TYPES    BEGIN OF name2.
  TYPES    vorname(20)  TYPE c.
  TYPES    nachname(20) TYPE c.
  TYPES    END OF name2.

  TYPES    BEGIN OF anschrift2.
  INCLUDE  TYPE name2.
  TYPES    strasse(20) TYPE c.
  TYPES    ort(20)     TYPE c.
  TYPES    END OF anschrift2.

  DATA     adresse2 TYPE anschrift2.

*Verarbeitungsanweisungen
  adresse1-vorname  = 'Liesel'.
  adresse1-nachname = 'M ller'.
  adresse1-strasse  = 'Hauptstr. 2'.
  adresse1-ort      = 'Weinheim'.
  WRITE:/ adresse1.

  adresse2-vorname  = 'Karlheiz'.
  adresse2-nachname = 'Meier'.
  adresse2-strasse  = 'Langasse. 4'.
  adresse2-ort      = 'Heidelberg'.
  WRITE:/ adresse2.
ENDFORM.
