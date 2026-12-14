REPORT Z00VBKAREAD .

*&---------------------------------------------------------------------*
*&  archive read program for sales activites                           *
*&                                                                     *
*&---------------------------------------------------------------------*

TABLES: VBKA, VBFA, VBPA.

DATA: "XVBKA LIKE VBKA OCCURS 0 WITH HEADER LINE,
      YVBKA LIKE VBKA OCCURS 0 WITH HEADER LINE,

      XVBFA LIKE VBFA OCCURS 0 WITH HEADER LINE,
      YVBFA LIKE VBFA OCCURS 0 WITH HEADER LINE,

      XVBPA LIKE VBPA OCCURS 0 WITH HEADER LINE,

BEGIN OF XVBKA.
        INCLUDE STRUCTURE VBKA.
DATA: END OF XVBKA.

DATA: AR_HANDLE TYPE SY-TABIX.
*  ffnen Archivdatei














  IF SY-SUBRC <> 0.
    WRITE: / 'error open file'.
    STOP.
  ENDIF.

 WRITE /.
 DO.












    IF SY-SUBRC <> 0.
      EXIT.
    ENDIF.

* Table VBKA has only one record for each sales activity. In the data
* structure you find VBKA AFTER VBUK. Therefore you must read several
* records, im you use function module 'ARCHIVE_GET_NEXT_RECORD'.
* The program performance will be better, if you use function module
* ARCHIVE_GET_TABLE to find and read the VBKA record.


* Read records of VBKA












  READ TABLE YVBKA INDEX 1 INTO XVBKA.


* Read records of VBFA















* Read records of VBPA

















  PERFORM OUTPUT_DOC_INFO.

 ENDDO.


* Schlie en der Archivdatei(en)










  FORM OUTPUT_DOC_INFO.

* Write data of VBKA




* Write data of VBPA




* Write data of VBFA

ENDFORM.
