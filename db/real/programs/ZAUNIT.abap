REPORT zaunit.


*----------------------------------------------------------------------*
*       CLASS lcl_myclass DEFINITION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_myclass DEFINITION.  " Anwendungsklasse

  PUBLIC SECTION.

    CLASS-METHODS:

      add
        IMPORTING ie_int1 TYPE i
                  ie_int2 TYPE i
        RETURNING value(re_result) TYPE i ,

      multiply
        IMPORTING ie_int1 TYPE i
                  ie_int2 TYPE i
        RETURNING value(re_result) TYPE i .

ENDCLASS.                " LCL_MYCLASS DEFINITION


*----------------------------------------------------------------------*
*       CLASS lcl_myclass IMPLEMENTATION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_myclass IMPLEMENTATION.

  METHOD add.
    re_result = ie_int1 + ie_int2.
  ENDMETHOD.                    "ADD

  METHOD multiply.
    re_result = ie_int1 - ie_int2.
  ENDMETHOD.                    "MULTIPLY

ENDCLASS.                " LCL_MYCLASS IMPLEMENTATION




*----------------------------------------------------------------------*
*       CLASS lcl_test_myclass DEFINITION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_test_myclass DEFINITION   "#AU Duration Short
                       FOR TESTING. "#AU Risk_Level Harmless
  PUBLIC SECTION.
    METHODS:     " parameterlose Instanzmethoden
      test_add FOR TESTING,
      test_multiply FOR TESTING.

ENDCLASS.                 " LCL_TEST_MYCLASS DEFINITION


*----------------------------------------------------------------------*
*       CLASS lcl_test_myclass IMPLEMENTATION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_test_myclass IMPLEMENTATION.

  METHOD test_add.

    DATA  le_result TYPE i.

    le_result = lcl_myclass=>add( ie_int1 = 2  ie_int2 = 2 ).

    cl_aunit_assert=>assert_equals( exp   = 4
                                    act   = le_result
                                    msg   = 'Methode add hat falsches Ergebnis'
                                    level = cl_aunit_assert=>critical
                                    quit  = cl_aunit_assert=>no ).
  ENDMETHOD.       " TEST_ADD

  METHOD test_multiply.

    DATA  le_result TYPE i.

    le_result = lcl_myclass=>multiply( ie_int1 = 4  ie_int2 = 3 ).

    cl_aunit_assert=>assert_equals( exp   = '12'
                                    act   = le_result
                                    msg   = 'Methode multiply hat falsches Ergebnis'
                                    level = cl_aunit_assert=>fatal
                                    quit  = cl_aunit_assert=>no ).
  ENDMETHOD.      " TEST_MULTIPLY

ENDCLASS.                 " LCL_TEST_MYCLASS IMPLEMENTATION




* Main Program
...
