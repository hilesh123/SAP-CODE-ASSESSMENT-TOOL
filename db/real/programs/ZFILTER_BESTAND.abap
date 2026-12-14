REPORT.
*
*!!!!!! attention !!!!!!!
* customer filter programs which were created in releases lower than 3.0
* have to be adapted. please see the 2 lines marked with "<<<<<<<<<<<<
*!!!!!!!!!!!!!!!!!!!!!!!!
*
* basic program used in programs with additional search criteria
* when selecting objects in classification system
*
* this program should be included, dissolved and adapted
* in user specific check programs directly after the definition of
* parameters and/or select-options
*
* please use memory id SY-UNAME to save the table OBJECTS in memory
*
*

PARAMETERS : SY_SUBTY TYPE C NO-DISPLAY.             "<<<<<<<<<< new

DATA: BEGIN OF OBJECTS OCCURS 0.
        INCLUDE STRUCTURE CLOBJ.DATA:
      END OF OBJECTS,
      MATNR LIKE MARD-MATNR,
      WERKLISTE LIKE WERK_LISTE OCCURS 0 WITH HEADER LINE.

PARAMETERS WERK LIKE WERK_LISTE-WERK.
PARAMETERS BESTAND LIKE WERK_LISTE-WERK_SUMME.

IF NOT SY_SUBTY IS INITIAL.
*   selection screen has not been displayed
      IMPORT BESTAND WERK FROM MEMORY ID SY-REPID.
      CHECK SY-SUBRC IS INITIAL.
      FREE MEMORY ID SY-REPID.
      IMPORT OBJECTS FROM MEMORY ID SY-UNAME.
*     continue with check program
ELSE.
*   selection screen has been displayed
      EXPORT BESTAND WERK TO MEMORY ID SY-REPID.
      LEAVE.
ENDIF.

LOOP AT OBJECTS.

  MATNR = OBJECTS-OBJ.
  CLEAR WERKLISTE.
  REFRESH WERKLISTE.
  WERKLISTE-WERK = WERK.
  APPEND WERKLISTE.

  CALL FUNCTION 'MB_ADD_FREE_STOCK_PER_PLANT'
       EXPORTING
            X_MATNR       = MATNR
*      IMPORTING
*           I_GRAND_TOTAL =
       TABLES
            X_PLANT_LIST  = WERKLISTE
       EXCEPTIONS
            OTHERS        = 1.

  IF WERKLISTE-WERK_SUMME < BESTAND.
    DELETE OBJECTS.
  ENDIF.
ENDLOOP.

* ! next line has to be moved at the end of the program !
EXPORT OBJECTS TO MEMORY ID SY-UNAME.
