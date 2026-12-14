*&---------------------------------------------------------------------*
*& Report  ZAH_PERFORM                                                 *
*&                                                                     *
* Diese Programm ist lediglich ein Container f r die Subroutine
* get_type.
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZAH_PERFORM.


FORM GET_TYPE
  TABLES IMPORT STRUCTURE ITCSY
         EXPORT STRUCTURE ITCSY.

DATA:
  GESELLSCHAFT LIKE SFLIGHT-CARRID,
  VERBINDUNG   LIKE SFLIGHT-CONNID,
  DATUM        LIKE SFLIGHT-FLDATE,
  FLUGZEUGTYP  LIKE SFLIGHT-PLANETYPE.

* Lesen der Werte der  bergebenen Parameter
  READ TABLE IMPORT WITH KEY NAME = 'SBOOK-CARRID'.
  CHECK SY-SUBRC = 0.
  GESELLSCHAFT = IMPORT-VALUE.

  READ TABLE IMPORT WITH KEY NAME = 'SBOOK-CONNID'.
  CHECK SY-SUBRC = 0.
  VERBINDUNG = IMPORT-VALUE.

  READ TABLE IMPORT WITH KEY NAME = 'SBOOK-FLDATE'.
  CHECK SY-SUBRC = 0.
  DATUM = IMPORT-VALUE.

* Lesen des Flugzeugtyps von der Tabelle sflight
  SELECT SINGLE PLANETYPE
    FROM SFLIGHT
    INTO FLUGZEUGTYP
    WHERE CARRID = GESELLSCHAFT AND
          CONNID = VERBINDUNG AND
          FLDATE = DATUM.

* Setzen des Exportparameters mit dem Flugzeugtyp
  READ TABLE EXPORT WITH KEY NAME = 'TYPE'.
  CHECK SY-SUBRC = 0.
  EXPORT-VALUE = FLUGZEUGTYP.
  MODIFY EXPORT INDEX SY-TABIX.

ENDFORM.
