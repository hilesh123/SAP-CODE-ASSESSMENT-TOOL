REPORT ZDYNFELD.
PARAMETER: DYNAME LIKE D020S-PROG,
           DYNUMB LIKE D020S-DNUM.
DATA:      HEADER LIKE D020S.
DATA:      BEGIN OF FTAB OCCURS 20.
           INCLUDE STRUCTURE D021S.
DATA:      END OF FTAB.
DATA:      ENTRIES LIKE SY-TABIX.

CALL FUNCTION 'IMPORT_DYNPRO'
     EXPORTING
        DYNAME                 = DYNAME
        DYNUMB                 = DYNUMB
     IMPORTING
        HEADER                 = HEADER
     TABLES
        FTAB                   = FTAB
     EXCEPTIONS
        OTHERS                 = 01.

WRITE: AT / 'Programm ', DYNAME, 'dynpro ', 'Dynpro-Nr = ', DYNUMB.

DESCRIBE TABLE FTAB LINES ENTRIES.
IF ENTRIES = 0.
   WRITE 'keine Eintr ge gefunden'.
   EXIT.
ENDIF.

WRITE AT :/ 'feld' , 40 'L nge', 50 'Bezeichner'.

LOOP AT FTAB.
WRITE AT :/ FTAB-FNAM, 40 FTAB-LENG, 50 FTAB-STXT.
ENDLOOP.
