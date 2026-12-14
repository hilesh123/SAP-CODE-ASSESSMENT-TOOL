REPORT ZDSPLCUR .


CONSTANTS:

  C_FL(72)

    VALUE '(LT_WTPI-WTPK1,LT_WTPI-WTPK2,LT_WTPI-WTPK3,LT_WTPI-WAERS)',

  C_EWUWAERTP LIKE DNTAB-TABNAME VALUE 'EWUWAERTP',

  C_EWUWAERTPT LIKE DNTAB-TABNAME VALUE 'EWUWAERTPT',

  C_DUMMY VALUE IS INITIAL.





DATA:

  BEGIN OF GT_WTP OCCURS   0,

    WAERTYP    LIKE T001A-CURTP,

    WTYPTAB    LIKE DNTAB-TABNAME,

    WAERSFELD  LIKE DNTAB-FIELDNAME,

    WTYPKEY1   LIKE DNTAB-FIELDNAME,

    WTYPKEY2   LIKE DNTAB-FIELDNAME,

    WTYPKEY3   LIKE DNTAB-FIELDNAME,

    WTYPTEXT(80),

    TAB_FOUND  LIKE BOOLE-BOOLE,

    WFLD_FOUND LIKE BOOLE-BOOLE,

    DISP_MOD(1),

  END OF GT_WTP,

  BEGIN OF GT_WTPI OCCURS 0,

    WAERTYP LIKE T001A-CURTP,

    WTPK1(20),

    WTPK2(20),

    WTPK3(20),

    WAERS LIKE TCURC-WAERS,

  END   OF GT_WTPI,

  GT_WTPI2 LIKE GT_WTPI OCCURS 0 WITH HEADER LINE,

  BEGIN OF GT_P OCCURS 0,

      LINE(72),

  END OF GT_P,

  G_SUBP LIKE SY-REPID,

  G_FL(72),

  G_TXT(200),

  G_DUMMY.



TABLES:

  TCURC,

  DD02L, DD03L.





*********************************************************************

SELECT-OPTIONS:

  RG_WAERS FOR TCURC-WAERS.



*********************************************************************

INITIALIZATION.

  PERFORM INITIALIZE.



*********************************************************************

START-OF-SELECTION.
* Selektionsroutinen generieren
  PERFORM GENERATE_SUBP.

* W hrungen selektieren
  LOOP AT GT_WTP WHERE TAB_FOUND = 'X' AND WFLD_FOUND = 'X'.
    CLEAR: GT_WTPI2, GT_WTPI2[].
    PERFORM (GT_WTP-WAERTYP) IN PROGRAM (G_SUBP)
      TABLES GT_WTPI2 RG_WAERS.
    APPEND LINES OF GT_WTPI2 TO GT_WTPI.
  ENDLOOP.


*********************************************************************

END-OF-SELECTION.



* Ausgabe

  PERFORM LIST.







*                                                                     *

*       FORM INITIALIZE                                               *

*                                                                     *

FORM INITIALIZE.

  SELECT SINGLE * FROM DD02L WHERE TABNAME = 'EWUWAERTP'.

  IF SY-SUBRC = 0.

    SELECT * FROM (C_EWUWAERTP) INTO TABLE GT_WTP.

  ENDIF.

  IF SY-SUBRC <> 0.

    DEFINE FLWTP.

    GT_WTP-WAERTYP = &1.

    GT_WTP-WTYPTAB = &2.

    GT_WTP-WAERSFELD = &3.

    GT_WTP-WTYPKEY1 = &4.

    GT_WTP-WTYPKEY2 = &5.

    GT_WTP-WTYPKEY3 = &6.
    GT_WTP-WTYPTEXT = &7.
    APPEND GT_WTP.
    END-OF-DEFINITION.
    FLWTP: '10' 'T001' 'WAERS' 'BUKRS' '' ''
              'Buchungskreisw hrung',
           '11' 'T014'  'WAERS' 'KKBER' '' ''
              'Kreditkontrollbereichswaehrung',
           '12' 'FM01'  'WAERS' 'FIKRS' '' ''
              'Finanzkreiswaehrung',
           '15' 'T093B' 'WAERS' 'BUKRS' 'AFABE' ''
              'Bewertungsbereichswaehrung',
           '20' 'TKA01' 'WAERS' 'KOKRS' '' ''
              'Kostenrechnungskreiswaehrung',
           '25' 'TKEBL' 'WAERS' 'ERKRS' '' ''
              'Ergebnisbereichsw hrung',
           '30' 'T000'  'WAERS' 'MANDT' '' ''
              'Konzernwaehrung',
           '40' 'T005'  'CURHA' 'LAND1' '' ''
             'Hartwaehrung',
          '50' 'T005'  'CURIN' 'LAND1' '' ''
             'Indexwaehrung',
          '55' 'TVKO'  'WAERS' 'VKORG' '' ''
             'Verkaufsorganisationswaehrung',
          '60' 'T880'  'CURR'  'RCOMP' '' ''
             'Gesellschaftswaehrung',
          '70' '' '' 'OBJNR' 'GJAHR' ''
             'W hrung eines CO-Objekts',
          '80' 'T881'  'GCURR' 'RLDNR' '' ''
             'Ledgerwaehrung',
          '90' 'TKA01' 'PCACUR' 'KOKRS' '' ''
             'Berichtsw hrung der PC-Rechng.',
          'A0' 'T242A' 'ACUKY0' 'ASPET' '' ''
             'Aspektwaehrung (EIS)',
          'C0' 'TF164' 'CURR' 'DIMEN' 'BUNIT' 'RYEAR'
             'Waehrung der Konsolidierungsxeinheit',
          'D0' 'T852V' 'RCURR' 'RVERS' 'RSUBD' ''
             'Teilkonzernwaehrung (FI-LC)',
          'I0' 'IMTP'  'WAERS' 'PRNAM' 'GJAHR' ''
             'Investitionsprogrammwaehrung',
          'KZ' 'TKCF'  'CUKY0' 'FIENM' '' ''
             'Kennzahlw hrung (EIS)',
          'LW' 'T005'  'WAERS' 'LAND1' '' ''
             'Landeswaehrung',
          'PM' 'T399J' 'STWAE' 'MANDT' '' ''
             'Waehrung Instandhaltung (PM)',
          'S0' 'T445A' 'STWAE' 'GSTRU' '' ''
             'Statistikwaehrung (Tab. T445A, TMCUS, MCYA, MCRSV) ',
          'SK' 'SKB1'  'WAERS' 'BUKRS' 'SAKNR' ''
             'Sachkontenwaehrung',
          'VW' 'T242V' 'WAERS' 'VERSO' '' ''
             'Versionsw hrung (EIS)'.
 ENDIF.
 LOOP AT GT_WTP.

      GT_WTP-TAB_FOUND = GT_WTP-WFLD_FOUND = 'X'.
     SELECT SINGLE * FROM (C_EWUWAERTPT)
       INTO CORRESPONDING FIELDS OF GT_WTP
       WHERE WAERTYP = GT_WTP-WAERTYP

       AND SPRAS = SY-LANGU.
    SELECT SINGLE * FROM DD02L
      WHERE TABNAME = GT_WTP-WTYPTAB
      AND AS4LOCAL = 'A'.
    IF SY-SUBRC = 0.
      SELECT SINGLE * FROM DD03L
        WHERE TABNAME = GT_WTP-WTYPTAB
        AND FIELDNAME = GT_WTP-WAERSFELD.
      IF SY-SUBRC <> 0. CLEAR GT_WTP-WFLD_FOUND. ENDIF.
    ELSE.
      CLEAR GT_WTP-TAB_FOUND.
    ENDIF.
    MODIFY GT_WTP.
  ENDLOOP.
ENDFORM.
*                                                                     *

*       FORM GENERATE_SUBP                                            *

*                                                                     *

FORM GENERATE_SUBP.

  DATA:

    BEGIN OF LT_T OCCURS 0,

      TABN LIKE DD02L-TABNAME,

    END OF LT_T,

    F1(132), F2 TYPE I, F3(72), F4 TYPE I,

    L_TXT(72).

*

  DEFINE CNS.

  CONCATENATE &1 &2 &3 INTO &4.

  END-OF-DEFINITION.

*

  DEFINE CCL.

  CONCATENATE &1 &2 &3 &4 &5 INTO G_TXT SEPARATED BY SPACE.

*  CONDENSE G_TXT.

  CONCATENATE G_TXT '' INTO GT_P-LINE.

  IF SY-SUBRC <> 0. MESSAGE X010(AD). ENDIF.

  APPEND GT_P.

  END-OF-DEFINITION.



* Kopf zum Subroutinenpool

  LOOP AT GT_WTP WHERE TAB_FOUND = 'X' AND WFLD_FOUND = 'X'.

    LT_T-TABN = GT_WTP-WTYPTAB.

    COLLECT LT_T.

  ENDLOOP.

  CCL: 'PROGRAM DUMMY.' '' '' '' '',

       'DATA: BEGIN OF GT_WTPI OCCURS 0,' '' '' '' '',

       '        WAERTYP LIKE T001A-CURTP,' '' '' '' '',

       '        WTPK1(20),' '' '' '' '',

       '        WTPK2(20),' '' '' '' '',

       '        WTPK3(20),' '' '' '' '',

       '        WAERS LIKE TCURC-WAERS,' '' '' '' '',
     '      END   OF GT_WTPI.' '' '' '' '',
     '' '' '' '' '',
     'TABLES TCURC.' '' '' '' ''.
LOOP AT LT_T.
  CCL 'TABLES' LT_T-TABN '.' '' ''.
ENDLOOP.
CCL: '' '' '' '' '',
       'RANGES RG_WAERS FOR TCURC-WAERS.' '' '' '' '',

       '' '' '' '' ''.



* einzelne Leseroutinen definieren

  LOOP AT GT_WTP WHERE TAB_FOUND = 'X' AND WFLD_FOUND = 'X'.

    G_FL = C_FL.

    IF GT_WTP-WTYPKEY2 IS INITIAL OR GT_WTP-WTYPKEY2 CO SPACE.

      REPLACE ',LT_WTPI-WTPK2' WITH '' INTO G_FL.

    ENDIF.

    IF GT_WTP-WTYPKEY3 IS INITIAL OR GT_WTP-WTYPKEY3 CO SPACE.

      REPLACE ',LT_WTPI-WTPK3' WITH '' INTO G_FL.

    ENDIF.

    CONDENSE G_FL NO-GAPS.

    CCL: 'FORM' GT_WTP-WAERTYP '' '' '',

         '  TABLES LT_WTPI STRUCTURE GT_WTPI' '' '' '' '',

         '         LRG_WAERS STRUCTURE RG_WAERS.' '' '' '' '',

         '  SELECT' GT_WTP-WTYPKEY1 GT_WTP-WTYPKEY2 GT_WTP-WTYPKEY3

            GT_WTP-WAERSFELD,

         '    FROM' GT_WTP-WTYPTAB 'INTO' '' '',

              G_FL '' '' '' '',

         '    WHERE' GT_WTP-WAERSFELD 'IN LRG_WAERS.' '' '',

         '    APPEND LT_WTPI.' '' '' '' '',

         '  ENDSELECT.' '' '' '' ''.

    CNS  '''' GT_WTP-WAERTYP '''' L_TXT.

    CCL: '  LT_WTPI-WAERTYP =' L_TXT '.' '' '',

         '  MODIFY LT_WTPI TRANSPORTING WAERTYP WHERE WAERTYP <>'

            L_TXT '.' '' '',

         'ENDFORM.' '' '' '' '',

         '' '' '' '' ''.

  ENDLOOP.



* Generieren

  GENERATE SUBROUTINE POOL GT_P NAME G_SUBP

    MESSAGE F1 LINE F2 WORD F3 OFFSET F4.

  IF SY-SUBRC <> 0.

    WRITE:/ F1,/ 'LINE: ', F2,/ 'WORD: ', F3,/ 'OFFS: ', F4,/ SPACE.

    LOOP AT GT_P.

      WRITE:/ GT_P-LINE.

      IF SY-TABIX = F2. EXIT. ENDIF.

    ENDLOOP.

    LEAVE PROGRAM.

  ENDIF.



ENDFORM.
*                                                                     *

*       FORM LIST                                                     *

*                                                                     *

FORM LIST.

  DATA:

    BEGIN OF LT_W OCCURS 0,

      WAERS LIKE TCURC-WAERS,

    END OF LT_W,

    LT_W2 LIKE LT_W OCCURS 0 WITH HEADER LINE.

* erst mal einfach nur W hrungen pro Wtyp rausschreiben

* sp ter vielleicht mal eine aufwendige Liste mit der M glichkeit

* weiter aufzul sen (welcher BUKRS, welches SAKNR hat welche W hrung?)

  LOOP AT GT_WTP WHERE TAB_FOUND = 'X' AND WFLD_FOUND = 'X'.

    CLEAR LT_W[].

    LOOP AT GT_WTPI WHERE WAERTYP = GT_WTP-WAERTYP.

      LT_W-WAERS = LT_W2-WAERS = GT_WTPI-WAERS.

      COLLECT: LT_W, LT_W2.

    ENDLOOP.

    SORT LT_W.

    WRITE:/,/ GT_WTP-WTYPTAB, GT_WTP-WTYPTEXT.

    SKIP.

    LOOP AT LT_W.

      WRITE LT_W-WAERS.

    ENDLOOP.

  ENDLOOP.



  SORT LT_W2.

  WRITE:/,/ 'List of all currencies that are used as local ones:',/.

  LOOP AT LT_W2.

    WRITE LT_W2-WAERS.

  ENDLOOP.

ENDFORM.





















































