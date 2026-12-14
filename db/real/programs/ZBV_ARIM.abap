REPORT ZBV_ARIM .
*
* zum Archivcustomizing ohne Druckerverteilung diesen Report
* im Batch einplanen
*
* Bertram Vielsack 27.07.98
* upload von: ZBV_AR00
* bei sy-batch = 'X'
* upload von: ZBV_AR00,_AR01,_AR02,_AR03,_AR21,_AR30,_AR40,_AR45,_AR46
* bei sy-batch = ' '
*
* Bertram Vielsack 29.07.98
* neu ZBV_AR31
*
*
*
IF SY-BATCH = 'X'.
  SUBMIT ZVUJREPR TO SAP-SPOOL
         WITHOUT SPOOL DYNPRO
         WITH REPNA0   = 'ZBV_AR00'
         WITH MAIL     = 'N'
         COVER TEXT
  '@2U@  (4) ZBV_AR00'
         DATASET EXPIRATION 5
         DEPARTMENT 'Basis BPT'
         DESTINATION 'WD01'
         IMMEDIATELY ' '
         LAYOUT 'X_65_80'
         LINE-COUNT 65
         LINE-SIZE 80
         NEW LIST IDENTIFICATION 'X'
         RECEIVER 'Bertram Vielsack'
         SAP COVER PAGE 'X'
         AND RETURN.
ELSE.
  SUBMIT ZVUJREPR TO SAP-SPOOL
         WITHOUT SPOOL DYNPRO
         WITH REPNA0   = 'ZBV_AR00'
         WITH REPNA1   = 'ZBV_AR01'
         WITH REPNA2   = 'ZBV_AR02'
         WITH REPNA3   = 'ZBV_AR03'
         WITH REPNA4   = 'ZBV_AR21'
         WITH REPNA5   = 'ZBV_AR30'
         WITH REPNA6   = 'ZBV_AR31'
         WITH REPNA7   = 'ZBV_AR40'
         WITH REPNA8   = 'ZBV_AR45'
         WITH REPNA9   = 'ZBV_AR46'
         WITH MAIL     = 'N'
         COVER TEXT
  '@2U@  (4) ZBV_AR00,_AR01,_AR02,_AR03,_AR21,_AR30,_AR40,_AR45,_AR46'
         DATASET EXPIRATION 5
         DEPARTMENT 'Basis BPT'
         DESTINATION 'WD01'
         IMMEDIATELY ' '
         LAYOUT 'X_65_80'
         LINE-COUNT 65
         LINE-SIZE 80
         NEW LIST IDENTIFICATION 'X'
         RECEIVER 'Bertram Vielsack'
         SAP COVER PAGE 'X'
         AND RETURN.
ENDIF.
SUBMIT ZBV_AR00 TO SAP-SPOOL
       WITHOUT SPOOL DYNPRO
       WITH BATCH = 'X'
       WITH TEST  = ' '
       COVER TEXT '@7Q@ (14) Archive'
       DATASET EXPIRATION 5
       DEPARTMENT 'Basis BPT'
       DESTINATION 'WD01'
       IMMEDIATELY ' '
       KEEP IN SPOOL 'X'
       LAYOUT 'X_65_80'
       LINE-COUNT 59
       LINE-SIZE 80
       NEW LIST IDENTIFICATION 'X'
       RECEIVER 'Bertram Vielsack'
       SAP COVER PAGE 'X'
       AND RETURN.
