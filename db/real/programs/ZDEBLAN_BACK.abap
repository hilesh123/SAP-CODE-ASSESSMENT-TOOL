REPORT ZDEBLAN .
TABLES: KNA1, LFA1.
*{   REPLACE        ID3K908926                                        1
*\IF SY-SYSID <> 'TI4'.
IF SY-SYSID <> 'ID3'.

*}   REPLACE
  PARAMETERS: CLIENT(3),  LANGUAGE LIKE KNA1-SPRAS.
  UPDATE  KNA1  CLIENT SPECIFIED
     SET SPRAS = LANGUAGE
        WHERE  MANDT       = CLIENT AND
        SPRAS = 'EN' OR
        SPRAS = 'FR' OR
        SPRAS = 'ES' OR
        SPRAS = 'PT' OR
        SPRAS = 'JA'.
  IF SY-SUBRC <> 0.
    WRITE: / 'no debitors changed' .
  ELSE.
   WRITE: / 'debitors changed'.
  ENDIF.
  UPDATE  LFA1  CLIENT SPECIFIED
     SET SPRAS = LANGUAGE
        WHERE  MANDT       = CLIENT AND
        SPRAS = 'EN' OR
        SPRAS = 'FR' OR
        SPRAS = 'ES' OR
        SPRAS = 'PT' OR
        SPRAS = 'JA'.
  IF SY-SUBRC <> 0.
    WRITE: / 'no  creditors changed' .
  ELSE.
     WRITE: / 'creditors changed'.
  ENDIF.
ELSE.
  WRITE: / 'NEVER NEVER executed programs like this in ID3'.
ENDIF.
