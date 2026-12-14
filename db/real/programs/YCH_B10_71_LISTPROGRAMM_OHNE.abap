REPORT  ych_b10_71_listprogramm_ohne.
*       Listprogramm ohne Selektion
*Datendefinitionen===============================================
*GUI-Schnittstelle

*DB-Schnittstelle
DATA    aber    TYPE scarr.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
  SELECT * FROM scarr INTO aber.
    WRITE:/ aber-carrid, aber-carrname, aber-currcode.
  ENDSELECT.
