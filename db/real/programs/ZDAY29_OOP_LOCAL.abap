REPORT ZDAY29_OOP_LOCAL.

* Step 1: Define the class
CLASS lcl_demo DEFINITION.
  PUBLIC SECTION.
    METHODS display.
ENDCLASS.

* Step 2: Implement the method
CLASS lcl_demo IMPLEMENTATION.
  METHOD display.
    WRITE: / 'Welcome to Object Oriented ABAP'.
    WRITE: / 'Day 29 Task Completed'.
  ENDMETHOD.
ENDCLASS.

* Step 3: Create an object and call the method
START-OF-SELECTION.

  DATA: obj1 TYPE REF TO lcl_demo.

  CREATE OBJECT obj1.

  CALL METHOD obj1->display.
