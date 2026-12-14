REPORT ZKPLNC16 .

PARAMETERS: KOKRS LIKE TKA07-KOKRS DEFAULT '0001'
                                   MEMORY ID CAC,
            VERSN LIKE TKA07-VERSN DEFAULT '000'
                                   MEMORY ID KVS,
            GJAHR LIKE TKA07-GJAHR DEFAULT '1997'
                                   MEMORY ID GJR,
            TEST(1) TYPE C         DEFAULT 'X'.


TABLES: COKS,
        COSS.

DATA: ANZ_COKS      LIKE SY-TFILL,
      OBJNR_LIKE_KS LIKE CSKS-OBJNR,
      OBJNR_LIKE_KL LIKE CSKS-OBJNR,
      OBJNR_LIKE_OR LIKE CSKS-OBJNR.

*----------------------------------------------------------------------
* Programmstart
*----------------------------------------------------------------------

* Initialisierungen
  OBJNR_LIKE_KS = 'KS'.
  OBJNR_LIKE_KL = 'KL'.
  OBJNR_LIKE_OR = 'OR'.
  OBJNR_LIKE_KS+2 = KOKRS.
  OBJNR_LIKE_KL+2 = KOKRS.
  OBJNR_LIKE_OR+2 = '%'.
  OBJNR_LIKE_KS+6 = '%'.
  OBJNR_LIKE_KL+6 = '%'.
*
  CLEAR ANZ_COKS.

* Lesen Belastungssummens tze
  SELECT * FROM COSS WHERE LEDNR = '00'
                     AND ( OBJNR LIKE OBJNR_LIKE_KS OR
                           OBJNR LIKE OBJNR_LIKE_KL OR
                           OBJNR LIKE OBJNR_LIKE_OR )
                     AND   GJAHR = GJAHR
                     AND ( WRTTP = '01' OR
                           WRTTP = '10' )
                     AND   VERSN = VERSN
                     AND ( VRGNG = 'RKP3' OR
                           VRGNG = 'RKP7' OR
                           VRGNG = 'RKPW' OR
                           VRGNG = 'RKPX' )
                     AND   BEKNZ = 'S'.
*   Lesen zugeh. COKS-Satz
    SELECT SINGLE * FROM  COKS
       WHERE  LEDNR       = COSS-LEDNR
       AND    OBJNR       = COSS-OBJNR
       AND    GJAHR       = COSS-GJAHR
       AND    WRTTP       = COSS-WRTTP
       AND    VERSN       = COSS-VERSN
       AND    KSTAR       = COSS-KSTAR
       AND    HRKFT       = COSS-HRKFT
       AND    VRGNG       = COSS-VRGNG
       AND    PAROB       = COSS-PAROB
       AND    USPOB       = COSS-USPOB
       AND    BEKNZ       = COSS-BEKNZ
       AND    TWAER       = COSS-TWAER          .
*   COKS-Satz zum COSS-Satz vorhanden?
    IF SY-SUBRC > 0.
*     nein
      CLEAR COKS.
*     Schl ssel f llen
      MOVE-CORRESPONDING COSS TO COKS.
*     Datenteil f llen
      COKS-WSMEG = '1'.
      COKS-WSMEF = '1'.
      COKS-FCMEG = '2'.
      COKS-FCMEF = '2'.
*     Hinzuf gen
      IF TEST IS INITIAL.
        INSERT COKS.
        IF SY-SUBRC > 0.
          RAISE INSERT_ERROR_BY_COKS.
        ENDIF.
      ENDIF.
*
      ADD 1 TO ANZ_COKS.
      WRITE: / COKS(72).
    ENDIF.
  ENDSELECT.
* COSS-S tze gefunden?
  IF SY-SUBRC = 0.
*   ja
    WRITE: / TEXT-002, ANZ_COKS.
  ELSE.
*   nein
    WRITE: / TEXT-001.
  ENDIF.
