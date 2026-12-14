* REPORT ZDEBLAN .
* TABLES: KNA1, LFA1.
* IF SY-SYSID <> 'ID3'.
*   PARAMETERS: CLIENT(3),  LANGUAGE LIKE KNA1-SPRAS.
*   UPDATE  KNA1  CLIENT SPECIFIED
*      SET SPRAS = LANGUAGE
*         WHERE  MANDT       = CLIENT AND
*         SPRAS = 'DE'.
*   IF SY-SUBRC <> 0.
*     WRITE: / 'no debitors changed' .
*   ELSE.
*    WRITE: / 'debitors changed'.
*   ENDIF.
*   UPDATE  LFA1  CLIENT SPECIFIED
*     SET SPRAS = LANGUAGE
*         WHERE  MANDT       = CLIENT AND
*         SPRAS = 'DE'.
*   IF SY-SUBRC <> 0.
*     WRITE: / 'no  creditors changed' .
*   ELSE.
*      WRITE: / 'creditors changed'.
*   ENDIF.
* ELSE.
*   WRITE: / 'NEVER NEVER executed programs like this in ID3'.
* ENDIF.

REPORT ZDEBLAN .   "Changed by Georg Kirst
TABLES: ADRC, KNA1, LFA1.
IF SY-SYSID <> 'ID3'.
  PARAMETERS: CLIENT(3),  LANGUAGE LIKE KNA1-SPRAS.
  UPDATE  ADRC  CLIENT SPECIFIED
     SET LANGU = LANGUAGE
        WHERE  CLIENT       = CLIENT AND
        LANGU = 'DE'.
  IF SY-SUBRC <> 0.
    WRITE: / 'No languages changed' .
  ELSE.
   WRITE: / 'Languages of all addresses changed'.
  ENDIF.
   UPDATE  LFA1  CLIENT SPECIFIED
     SET SPRAS = LANGUAGE
         WHERE  MANDT       = CLIENT AND
         SPRAS = 'DE'.
   IF SY-SUBRC <> 0.
     WRITE: / 'no  creditors changed' .
   ELSE.
      WRITE: / 'creditors changed'.
   ENDIF.
ELSE.
  WRITE: / 'NEVER NEVER executed programs like this in ID3'.
ENDIF.
