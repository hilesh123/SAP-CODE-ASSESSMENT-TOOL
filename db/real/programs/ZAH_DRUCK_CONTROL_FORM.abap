REPORT zah_druck_demo.

TABLES: sbook, scustom.

DATA:
  it_sbook    TYPE TABLE OF sbook,
  it_scustom  TYPE TABLE OF scustom,
  wa_itcpo    TYPE itcpo,
  zeilen      TYPE i.

* Selektionsbild
SELECT-OPTIONS:
  so_kunde    FOR scustom-id DEFAULT 1 TO 4 OBLIGATORY,
  so_car      FOR sbook-carrid DEFAULT 'AA' TO 'LH'.

PARAMETERS:
  pa_form     TYPE thead-tdform DEFAULT 'ZAH_DRUCK' OBLIGATORY.


* Datenbeschaffung: Kundeninformationen
SELECT *
  FROM scustom
  INTO TABLE it_scustom
  WHERE id IN so_kunde.


* Wurde mindestens ein Kunde gefunden?
CHECK NOT sy-dbcnt = 0.


* Vorbelegung der Druckparameter
wa_itcpo-tdcopies = 2.

* Beginn des Formulardrucks
**************************************************************
CALL FUNCTION 'OPEN_FORM'
  EXPORTING
    OPTIONS = wa_itcpo
  EXCEPTIONS
    OTHERS  = 12.

IF sy-subrc <> 0.
  MESSAGE 'Error at OPEN_FORM'(OPE) TYPE 'E'.
ENDIF.

* Schleife  ber die Adressaten
LOOP AT it_scustom
  INTO scustom.
  SELECT *
    FROM sbook
    INTO TABLE it_sbook
    WHERE customid = scustom-id AND
          carrid IN so_car.
  IF sy-subrc <> 0.
    CONTINUE.
  ENDIF.

*  ffnen eines Formulars f r einen Adressaten
  CALL FUNCTION 'START_FORM'
    EXPORTING
      form   = pa_form
    EXCEPTIONS
      OTHERS = 8.
  IF sy-subrc <> 0.
    MESSAGE 'Error at START_FORM'(STA) TYPE 'E'.
  ENDIF.

* Ausgabe der benannten Textelemente und automatisches Andrucken aller
* Default-Textelemente
  CALL FUNCTION 'WRITE_FORM'
    EXPORTING
      element = 'INTRODUCTION'
      window  = 'MAIN'.

* Vormerkung der  berschrift f r Folgeseiten
  CALL FUNCTION 'WRITE_FORM'
    EXPORTING
      element = 'ITEM_HEADER'
      type    = 'TOP'.

* Setzen der  berschrift f r aktuelle Seite
  CALL FUNCTION 'WRITE_FORM'
    EXPORTING
      element = 'ITEM_HEADER'
      type    = 'BODY'.

* Verhindern von einzelnen Positionszeilen auf einer Seite
  DESCRIBE TABLE it_sbook LINES zeilen.
  zeilen = zeilen - 2.
  LOOP AT it_sbook
    INTO sbook.
    IF sy-tabix = zeilen.
      CALL FUNCTION 'CONTROL_FORM'
        EXPORTING
          command = 'PROTECT'.
    ENDIF.
    CALL FUNCTION 'WRITE_FORM'
      EXPORTING
        element = 'ITEM_LINE'.
  ENDLOOP.

  CALL FUNCTION 'WRITE_FORM'
    EXPORTING
      element = 'CLOSING_REMARK'.

  CALL FUNCTION 'CONTROL_FORM'
    EXPORTING
      command = 'ENDPROTECT'.

* L schen der  berschrift auf Folgeseiten
  CALL FUNCTION 'WRITE_FORM'
    EXPORTING
      element  = 'ITEM_HEADER'
      function = 'DELETE'
      type     = 'TOP'.

* Schlie en des aktuellen Formulars
  CALL FUNCTION 'END_FORM'.
ENDLOOP.

* Ende des Formulardrucks
CALL FUNCTION 'CLOSE_FORM'.
