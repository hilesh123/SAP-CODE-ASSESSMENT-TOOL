REPORT  ych_b13c_persistenzdienst.
*       Persistenzdienst: Lesen Satz von SCARR

*=======================================================================

DATA       rscarr      TYPE REF TO zcl_ch_b13c_scarr.  "Singleton
DATA       ragent      TYPE REF TO zca_ch_b13c_scarr.  "Agent

DATA       aber        TYPE scarr.

DATA       fehler      TYPE REF TO cx_root.
DATA       text        TYPE string.

*================================================================
START-OF-SELECTION.

* Der Agent instanziert sich mithilfe seiner Klassenkonstruktor-
* methode selbst. Mit dem nachfolgenden MOVE wird die seine
* Referenz in ein eigenes Referenzfeld  bertragen.

  MOVE zca_ch_b13c_scarr=>agent TO ragent.


  TRY.
      CLEAR aber.

*     Die Agentenmethode GET_PERSISTENT liest einen Satz von der
*     DB-Tabelle SCARR in den Singleton und  bergibt die Referenz
*     des Singleton in ein eigenes Referenzfeld.

      CALL METHOD ragent->get_persistent
        EXPORTING
          i_carrid = 'LH'
        RECEIVING
          result   = rscarr.

*     Die Singletonmethode GET_CARRID  bergibt den Inhalt des
*     Feldes CARRID aus dem Singleton in ein eigenes Datenfeld.
*     Jeder Feldinhalt muss analog einzeln geholt werden.

      CALL METHOD rscarr->get_carrid
        RECEIVING
          result = aber-carrid.
      CALL METHOD rscarr->get_carrname
        RECEIVING
          result = aber-carrname.
      CALL METHOD rscarr->get_currcode
        RECEIVING
          result = aber-currcode.

*   Falls der SCARR-Satz nicht vorhanden ist, wird im Agenten die
*   Ausnahmeklasse CX_OS_OBJECT_NOT_FOUND aktiviert. Diese muss
*   abgefangen und die zugeh rige Fehlermeldung muss ausgegeben
*   werden.

    CATCH cx_os_object_not_found INTO fehler.
      CALL METHOD fehler->get_text
        RECEIVING
          result = text.
      WRITE:/ text.
  ENDTRY.

* Jetzt k nnen die Daten angezeigt werden.

  WRITE: / aber-carrid, aber-carrname, aber-currcode.


*----------------------------------------------------------------
* Kurzschreibweise des gleichen Quelltexts wie oben
  TRY.
      CLEAR aber.
      rscarr        = ragent->get_persistent( i_carrid = 'AZ' ).
      aber-carrid   = rscarr->get_carrid( ).
      aber-carrname = rscarr->get_carrname( ).
      aber-currcode = rscarr->get_currcode( ).
    CATCH cx_os_object_not_found INTO fehler.
      text = fehler->get_text( ).
      WRITE:/ text.
  ENDTRY.
  WRITE: / aber-carrid, aber-carrname, aber-currcode.

*----------------------------------------------------------------
* Fehlerfall
  TRY.
      CLEAR aber.
      rscarr        = ragent->get_persistent( i_carrid = 'XYZ' ).
      aber-carrid   = rscarr->get_carrid( ).
      aber-carrname = rscarr->get_carrname( ).
      aber-currcode = rscarr->get_currcode( ).
    CATCH cx_os_object_not_found INTO fehler.
      text = fehler->get_text( ).
      WRITE:/ text.
  ENDTRY.
  WRITE: / aber-carrid, aber-carrname, aber-currcode.
