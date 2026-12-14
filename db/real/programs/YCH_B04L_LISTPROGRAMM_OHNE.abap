REPORT  ych_b04l_listprogramm_ohne.
*       Listprogramm ohne Selektion
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    aber    TYPE spfli.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
  SELECT * FROM spfli INTO aber.
    WRITE:/ aber-carrid, aber-connid,
            aber-cityfrom, aber-cityto.
  ENDSELECT.
