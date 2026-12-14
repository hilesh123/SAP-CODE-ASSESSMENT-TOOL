REPORT  ych_b07g_syntax MESSAGE-ID ychmsg.               .
*       Syntax

*Definitionen====================================================
*Klasse global
DATA    instanz1   TYPE REF TO ychcl_b07g_syntax.
DATA    instanz2   TYPE REF TO ychcl_b07g_syntax.

*Klasse lokal
*INCLUDE ychincl_b07g_syntax.
*DATA    instanz1   TYPE REF TO ysyntax.
*DATA    instanz2   TYPE REF TO ysyntax.


DATA    uebergabe TYPE i.
DATA    ergebnis  TYPE i.
DATA    aenderung TYPE i.
DATA    funktion  TYPE i.

*Anweisungen=====================================================
START-OF-SELECTION.

* Aufruf einer  ffentlichen, statischen Methode ohne Parameter
* Dort wird eine private, statische Methode ausfgerufen
  CALL METHOD ychcl_b07g_syntax=>methode_stat_publ.

* Zugriff auf ein  ffentliches, statisches Attribut
  MOVE 999999 TO ychcl_b07g_syntax=>attribut_stat_publ.

* Aktivieren von Instanzen mit Aufruf der Constructor-Methode
  CREATE OBJECT instanz1 EXPORTING param_import = 111111.
  CREATE OBJECT instanz2 EXPORTING param_import = 222222.

* Zugriff auf ein  ffentliches Instanz-Attribut
  MOVE 888888 TO instanz1->attribut_inst_publ.

* Aufruf einer  ffentlichen Instanz-Methode ohne Parameter
* Dort wird eine private Instanz-Methode und eine private,
* statischen Methode aufgerufen.
  CALL METHOD instanz1->methode_inst_publ.

* Aufruf einer  ffentlichen Instanz-Methode mit Parameter
  MOVE 111111 TO uebergabe.
  MOVE 222222 TO aenderung.
  CALL METHOD instanz1->methode_mit_param
    EXPORTING
      param_import = uebergabe
    IMPORTING
      param_export = ergebnis
    CHANGING
      param_change = aenderung
    EXCEPTIONS
      ausnahme1    = 1.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Ausnahme Fall 1'. ENDIF.

* Kurzform des Aufrufs einer  ffentl. Instanz-Methode mit Parameter
  instanz1->methode_mit_param( EXPORTING  param_import = uebergabe
                               IMPORTING  param_export = ergebnis
                               CHANGING   param_change = aenderung
                               EXCEPTIONS ausnahme1    = 1 ).
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Ausnahme Fall 1'. ENDIF.

* Kurzform Aufruf  ffentl. Instanz-Methode nur mit Import-Parameter
  instanz1->methode_nur_import( param_import1 = uebergabe
                                param_import2 = 666666 ).

* Aufruf einer Funktionalen Methode mit nur einem Export-Parameter
  CALL METHOD instanz1->funktionale_methode
    RECEIVING
      param_return = funktion.
  ergebnis = 1 + funktion + 1.

* Kurzform des Aufrufs einer Funktionalen Methode
  ergebnis = 1 + instanz1->funktionale_methode( ) + 1.







  .
