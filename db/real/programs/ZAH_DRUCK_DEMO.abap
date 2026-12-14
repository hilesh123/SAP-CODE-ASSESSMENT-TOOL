REPORT zah_druck_demo.

TABLES: sbook, scustom.

DATA:
  it_sbook    TYPE TABLE OF sbook,
  it_scustom  TYPE TABLE OF scustom.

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



* Beginn des Formulardrucks
**************************************************************
