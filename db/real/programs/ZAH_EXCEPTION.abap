REPORT  zah_exception.

*
CLASS lcl DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS: meth1, meth2.
ENDCLASS.                    "lcl DEFINITION

*
CLASS lcl IMPLEMENTATION.
  METHOD meth1.
    CALL METHOD meth2.
  ENDMETHOD.                                                "meth1

  METHOD meth2.
    DATA:
      int TYPE i VALUE 10.
    int = int / 0.
  ENDMETHOD.                                                "meth2
ENDCLASS.                    "lcl IMPLEMENTATION

*
START-OF-SELECTION.
  lcl=>meth1( ).
