*&---------------------------------------------------------------------*
*& Report  ZAPETER1                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
REPORT  ZAPETER1. "Mi primer comentario
TABLES T001.

*data text(30) type c.
*move 'Hello world!' to text.
*write / text color col_key .

SELECT-OPTIONS IDIOMA FOR T001-SPRAS.

SELECT * FROM T001 WHERE SPRAS IN IDIOMA.
WRITE: T001-MANDT,
       T001-BUKRS,
       T001-BUTXT,
       T001-LAND1,
       T001-WAERS,
       T001-SPRAS.
NEW-LINE.





ENDSELECT.
ULINE.
