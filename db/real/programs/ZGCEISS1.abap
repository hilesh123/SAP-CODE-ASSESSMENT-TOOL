REPORT RGCEISS1 MESSAGE-ID GC LINE-SIZE 80.
*----------------------------------------------------------------------*
* Selektionsreport f r EIS Tabelle CFnnn ( Aspekt nnn )                *
* Sender-DB: FILCT (FI-LC)  --> RGCSEL00  --> MCDX                     *
*            MCDX           --> RGCEISS1  --> CFnnn Empf nger-DB       *
*
* Es wird nicht direkt in den Aspekt verbucht, sondern die 'Toolbox'
* liest die Zuordnungen in den T242n-Tabellen und verbucht dann in
* den gefundenen Aspekt.
*
* Achtung: FI-LC speichert HBI/ANP/KON auf der MCDX
*          Hier wird dann aber zum Schluss HB1/HB2/HB3  bertragen
*
* Die Stammdaten werden in generierte Tabellen  bertragen.
* Es werden Views generiert
* o T852P - FSCAT Abschlusskategorie ohne Text
* o T850A - KRIT1, KRIT2, KRIT3 : 3 Sortierkriterien mit Texten
* Z.B. T2718 FSCAT  T2818 Texte FSCAT
*      T2736 KRIT1  T2836 Texte KRIT1
*      T2737 KRIT2  T2837 Texte KRIT2
*      T2738 KRIT3  T2838 Texte KRIT3
*----------------------------------------------------------------------*
* Korrekturen:
*
* 3.0B
* ykr26202  071195 Ersetzung Summen-BWA durch Gruppen
* QBE24284  261095 Umstellungen der MCDX-Schnittstelle im Bereich
*                  der Gesellschafts- und Partneranteile
*                  --> Globaler Import statt pro Position/Gesellschaft
*                  --> Performanceverbesserungen in RGCSEL00/-10
*
* zu 3.0A
* QBE109714   Behandlung Fehlermeldungen MCDX wie im IAR
*             --> S-Meldungen und Submit
* wisK115021  Modifikation EIS-Selektionsreport: MCDX, neue Kopftabellen
*    transform_values: Berechnung Konzernwert
*
*-------------- Daten Deklarationen und Includes ----------------------*
 INCLUDE RGCEISMD.
*------------------------- Parameter und Select-Options ---------------*
PARAMETERS:
  P_RSUBD  LIKE KONSPARAM-RSUBD MEMORY ID GSG OBLIGATORY,
  P_RYEAR  LIKE KONSPARAM-RYEAR MEMORY ID GFY OBLIGATORY,
  P_PERID  LIKE KONSPARAM-POPER MEMORY ID GFP OBLIGATORY,
  P_FSCAT  LIKE KONSPARAM-FSCAT MEMORY ID GFF OBLIGATORY,
  P_RVERS  LIKE KONSPARAM-RVERS MEMORY ID GVS OBLIGATORY.

SELECTION-SCREEN SKIP 1.
PARAMETERS :
  P_AUFRIS LIKE KONSPARAM-EIS_AUFRIS DEFAULT ' ', "Aufriss RMVCT,RASSC
  P_HRCHY  LIKE KONSPARAM-EIS_HRCHY  DEFAULT 'X', "Andruck Hierarchie
  P_DELET  LIKE KONSPARAM-EIS_DELET  DEFAULT 'X'. "L schen EIS Daten

SELECTION-SCREEN SKIP 1.
PARAMETERS :
  P_TEST   LIKE KONSPARAM-TEST       DEFAULT 'X'. "Testlauf

SELECTION-SCREEN SKIP 1.
PARAMETERS :
  P_VERSO  LIKE KONSPARAM-EIS_VERSO  DEFAULT '01', " EIS-Version
  P_VALTY  LIKE KONSPARAM-EIS_VALTY  DEFAULT '0'.  " EIS-Wertetyp

*eject
*----------------------------------------------------------------------*
*--------------------------- Hauptprogramm ----------------------------*
*----------------------------------------------------------------------*

 PERFORM SET_PARAMETERS.

* Parametrisierung EIS-Daten bertragungstoolbox
 PERFORM CUSTOMIZE_DATA_TRANSFER USING GRPID SUBRC.
 PERFORM CUSTOMIZE_DATA_TRANSFER_ERR USING SUBRC.

 PERFORM CHECK_ASPECT_ENVIROMENT.

 PERFORM CHECK_PARAMETERS.

 PERFORM CHECK_T863X.

 PERFORM PRINT_PARAMETERS.

*include rgceistr.  " Senderstruktur  bergeben

 PERFORM GET_SORT_CRITERIA.

 PERFORM SUBMIT_MASTER_RECORDS.

*Alle Summenpositionen aus T854
 PERFORM GET_TOTAL_ITEMS.

*EIS Summenpositionen aus T854 und Hierarchie aufbauen
 PERFORM GET_TOTAL_EIS_ITEMS.

 IF P_AUFRIS NE SPACE.
    PERFORM GET_RMVCT_ITEMS.
    PERFORM GET_RMVCT_NO_TOTALS.
 ENDIF.

*Er ffnen EIS POOL f r Update
 PERFORM OPEN_EIS_POOL USING GRPID.

*L schen EIS Datens tze vor Selektion
 PERFORM DELETE_EIS_DATA.

* Globaler Import von G_IMPTAB und G_GESVBUND
* --> Die einzelnen IMPTAB- und GESVBUND-Bl cke werden aus den
*     globalen Tabellen pro Posittion bzw. Gesellschaft/Position
*     bereitgestellt
 A_PREFIX = T863X.                                         "QBE24284
 CLEAR G_IMPTAB.                                           "QBE24284
 REFRESH G_IMPTAB.                                         "QBE24284
 PERFORM IMPORT USING CON_EXPORT_IMPTAB                    "QBE24284
                      A_PREFIX                             "QBE24284
                      DUMMY_RCOMP.                         "QBE24284
 CLEAR G_GESVBUND.                                         "QBE24284
 REFRESH G_GESVBUND.                                       "QBE24284
 PERFORM IMPORT USING CON_EXPORT_GESVBUND                  "QBE24284
                      A_PREFIX                             "QBE24284
                      DUMMY_RCOMP.                         "QBE24284

 LOOP AT TK.
      PERFORM GET_INTERFACE_TO_FI.
      PERFORM GET_MCDX_GESPOS.
      PERFORM REDUCE_GESPOS.
      PERFORM FILL_STRUCTURE_EIS.

      IF P_AUFRIS NE SPACE.
*        perform modify_structure_eis_aufriss.
         PERFORM SPLIT_FOR_TTGRP.
      ENDIF.

      PERFORM TRANSFORM_VALUES.
      PERFORM POSTING.
      PERFORM DISPLAY_NUMBER_OF_RECORDS.
      PERFORM INIT_INTERNAL_TABLES.
 ENDLOOP.

*Schlie en EIS POOL f r Update
    PERFORM CLOSE_EIS_POOL.

*eject
*---------------------------------------------------------------------*
*       FORM SET_PARAMETERS                                           *
*---------------------------------------------------------------------*
FORM SET_PARAMETERS.
  SET PARAMETER:
                 ID 'GSG' FIELD P_RSUBD,
                 ID 'GFY' FIELD P_RYEAR,
                 ID 'GFP' FIELD P_PERID,
                 ID 'GVS' FIELD P_RVERS,
                 ID 'GFF' FIELD P_FSCAT.
ENDFORM.

*eject
*---------------------------------------------------------------------*
*       FORM CHECK_ASPECT_ENVIROMENT.                                 *
*---------------------------------------------------------------------*
*       Pr ft, ob zum Selektionsreport RGCEISS1 ein Aspekt definiert  *
*       wurde.                                                        *
*---------------------------------------------------------------------*
FORM CHECK_ASPECT_ENVIROMENT.
  DATA : BEGIN OF IT_INFO OCCURS 20.
           INCLUDE STRUCTURE CDIFIE.
  DATA : END OF IT_INFO.
  DATA: LD_SUBRC LIKE SY-SUBRC,
        LD_ASPET LIKE CFPAR-CFNNN VALUE 'CFxxx',
        LD_T1(10), LD_T2(10), LD_T3(10), LD_TT(30).

* Zuordnung Selektionsreport - Aspekt
 SELECT SINGLE * FROM T242I WHERE REPID = 'RGCEISS1'.
 IF SY-SUBRC = 0.
    GD_ASPET = T242I-ASPET.
 ELSE.
    MESSAGE E423.
 ENDIF.

* Zuordnung Selektionsreport - Herkunftsparameter
* M  te eigentlich  ber SUBRC in 'OPEN'-Routinen abgefangen werden.

* Report f r Selektion Bewegungsdaten
 SELECT SINGLE * FROM T242X
                 WHERE REPID = 'RGCEISS1'
*                and   grpid = 'SELEC'.
                 AND   GRPID = 'LOCAL'.
 IF SY-SUBRC <> 0.
    MESSAGE E424 WITH 'RGCEISS1'.
 ENDIF.

* Es mu  gew hrleistet sein, da  der Aspekt die Felder
*   FELD                    FELDNAME  ROLLNAME  DOMNAME
* - Teilkonzern             SUBGRP    RSUBD     RSUBD
* - Konsolidierungsversion  LCVERS    RVERS_GC  RVERS_GC
* - Abschlu kategorie       CLSCAT    FSCAT     FSCAT
* im Aspekt enthalten sind (vgl. MKCI1F00, Form get_ddic_infos):

 LD_ASPET+2 = GD_ASPET.
 PERFORM SET_FTAB_1(SAPFKCDI) USING 'KC' LD_ASPET 'A' LD_SUBRC.
 IF LD_SUBRC NE 0.                   "error fill field catalogue
   MESSAGE E427 WITH GD_ASPET.
*   Fehler im EIS-Feldkatalog zum Konsolidierungsaspekt &
 ENDIF.

 PERFORM GET_FTAB_FIELDS(SAPFKCDI) TABLES IT_INFO
                                       USING  '*' 'D' '*' LD_SUBRC.
 DESCRIBE TABLE IT_INFO LINES SY-TFILL.
 IF SY-TFILL EQ 0.                    "no crit-infos found
   MESSAGE E428 WITH GD_ASPET.
*   Im EIS-Feldkatalog fehlen Informationen zum Konsolidierungsaspekt &
 ENDIF.

 READ TABLE IT_INFO WITH KEY ROLNM = 'RSUBD'.
 IF SY-SUBRC NE 0.
   LD_T1 = 'SUBGRP'.
 ENDIF.

 READ TABLE IT_INFO WITH KEY ROLNM = 'RVERS_GC'.
 IF SY-SUBRC NE 0.
*  ld_t2 = 'LCVERS'.
 ENDIF.

 READ TABLE IT_INFO WITH KEY ROLNM = 'FSCAT'.
 IF SY-SUBRC NE 0.
   LD_T3 = 'CLSCAT'.
 ENDIF.

 CONCATENATE LD_T1 LD_T2 LD_T3 INTO LD_TT SEPARATED BY SPACE.
 IF NOT ( LD_T1 IS INITIAL AND LD_T2 IS INITIAL AND LD_T3 IS INITIAL ).
   MESSAGE E429 WITH GD_ASPET LD_TT.
*   Im Konsolidierungsaspekt & fehlt das Feld &.
 ENDIF.

* Die Stammdatenroutinen RGCKRITx sollen nur aufgerufen werden, wenn
* die entsprechenden Felder im Aspekt enthalten sind.

 READ TABLE IT_INFO WITH KEY ROLNM = 'LC_SORTK1'.
 IF SY-SUBRC EQ 0.
   A_KFLG-KRIT1 = 'X'.
 ENDIF.

 READ TABLE IT_INFO WITH KEY ROLNM = 'LC_SORTK2'.
 IF SY-SUBRC EQ 0.
   A_KFLG-KRIT2 = 'X'.
 ENDIF.

 READ TABLE IT_INFO WITH KEY ROLNM = 'LC_SORTK3'.
 IF SY-SUBRC EQ 0.
   A_KFLG-KRIT3 = 'X'.
 ENDIF.


* Report f r Selektion Stammdaten      nicht mehr ben tigt!
*select single * from t242x
*                where repid = 'RGCFSCAT'
*                and   grpid = 'SELEC'.
*if sy-subrc <> 0.
*   message e424 with 'RGCFSCAT'.
*endif.

* Report f r Selektion Stammdaten
 IF A_KFLG-KRIT1 = 'X'.
   SELECT SINGLE * FROM T242X
                   WHERE REPID = 'RGCKRIT1'
*                  and   grpid = 'SELEC'.
                   AND   GRPID = 'LOCAL'.
   IF SY-SUBRC <> 0.
      MESSAGE E424 WITH 'RGCKRIT1'.
   ENDIF.
 ENDIF.

* Report f r Selektion Stammdaten
 IF A_KFLG-KRIT2 = 'X'.
   SELECT SINGLE * FROM T242X
                   WHERE REPID = 'RGCKRIT2'
*                  and   grpid = 'SELEC'.
                   AND   GRPID = 'LOCAL'.
   IF SY-SUBRC <> 0.
      MESSAGE E424 WITH 'RGCKRIT2'.
   ENDIF.
 ENDIF.

* Report f r Selektion Stammdaten
 IF A_KFLG-KRIT3 = 'X'.
   SELECT SINGLE * FROM T242X
                   WHERE REPID = 'RGCKRIT3'
*                  and   grpid = 'SELEC'.
                   AND   GRPID = 'LOCAL'.
   IF SY-SUBRC <> 0.
      MESSAGE E424 WITH 'RGCKRIT3'.
   ENDIF.
 ENDIF.

ENDFORM.
*eject
*---------------------------------------------------------------------*
*       FORM CHECK_PARAMETERS                                         *
*---------------------------------------------------------------------*
*       Pr ft eingegebene Parameter                                   *
*       Bestimmt globale Steuerungs-Felder GD_...                     *
*---------------------------------------------------------------------*
FORM CHECK_PARAMETERS.

* Version
  IF P_RVERS CO ' 0123456789' AND
     P_RVERS CA SPACE AND
     P_RVERS NE SPACE.
    SHIFT P_RVERS UP TO SPACE CIRCULAR.
    TRANSLATE P_RVERS USING ' 0'.
  ENDIF.

*-------- UMR-Version bestimmen: T858-TVUMR --------------------------*
  PERFORM VERSION(SAPFF10C) USING P_RVERS.
  MOVE T858-TVUMR TO GD_VERSION.       " T880B
  MOVE T858-TVCUR TO GD_VERSION_RATE.  " TCURR
  MOVE T858-TVBTG TO GD_VERSION_851.
  MOVE T858-TVKPP TO GD_VERSION_871.
  MOVE T858-TVFIX TO GD_VERSION_854S.

* gd_verso = '01'.

* Bemerkung Version Kapital:
*                           T858-TVKAP : T869
*                           T858-TVKPP : T871

*---------------------- TK vorhanden ? -------------------------------*
  PERFORM SUBGROUP_VER(SAPFF10C) USING P_RSUBD P_RVERS.
  MOVE T852V-RLDNR TO GD_RLDNR.

*--------------- Pr ft ob eingegebenes Ledger bei diesem TK erlaubt ---*
  PERFORM SUBGROUP_LED(SAPFF10C) USING P_RSUBD
                                       GD_RLDNR
                                       P_RVERS.

*--------------- Teilkonzernberechtigung pruefen ---------------------*
  PERFORM TKO_BERECHT_PRUEFEN(SAPFF10C) USING P_RSUBD
                                             '1' SY-SUBRC.

*-------- G ltiges Ledger ? -----------------------------------------*
  PERFORM LEDGER(SAPFF10C) USING GD_RLDNR T881-GCURR.
  MOVE T881-GCURR TO GD_GCURR.

*--------- Prueft Jahresangabe numerisch -----------------------------*
  PERFORM FYEAR(SAPFF10C) USING P_RYEAR.

*------------- Tabelle TK fuellen ------------------------------------*

*-------------------- Gesamter Teilkonzern ---------------------------*
*
*          T852G muss mit der Beteiligungsversion gelesen werden !!
  SELECT * FROM T852G WHERE RVERS = GD_VERSION_851
                        AND RSUBD = P_RSUBD
                        AND RYEAR = P_RYEAR.

    PERFORM COMPANY(SAPFF10C) USING T852G-RCOMP.
    MOVE: T850-SORT1 TO TK-KRIT1,
          T850-SORT2 TO TK-KRIT2,
          T850-SORT3 TO TK-KRIT3.

    PERFORM COMPANY_LED(SAPFF10C) USING T852G-RCOMP
                                        GD_RLDNR
                                        TK-LCURR.
    MOVE T852G-RCOMP TO TK-RCOMP.
    MOVE  T880-NAME1 TO TK-NAME1.

    APPEND TK.
  ENDSELECT.

*---------------- Abschlu art und Periodenintervalle        ----------*

  SELECT SINGLE * FROM T852P
                  WHERE FSCAT = P_FSCAT
                  AND   PERID = P_PERID.

  IF SY-SUBRC NE 0.
    MESSAGE E419 WITH P_PERID P_FSCAT P_RSUBD.
*   Periode & bei Abschlu art & in Tk & nicht vorgesehen
  ELSE.
    GD_F_PERIOD = T852P-VPERID.
    IF GD_F_PERIOD = 1.
      GD_F_PERIOD = 0.
    ENDIF.

    GD_T_PERIOD = P_PERID.
  ENDIF.

*----------------- EIS Satztyp und Wertetyp ---------------------------*
  GD_RRCTY = 0.  " In FI-LC keine Unterscheidung zwischen Plan/Ist
* gd_valty = 0.                        " Wertetyp aus T242W
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM CHECK_T863X.                                              *
*----------------------------------------------------------------------*
*       Pr fen, ob f r gew hlte Parametrisierung eine Selektion        *
*               durchgef hrt wurde.                                    *
*----------------------------------------------------------------------*
FORM CHECK_T863X.
  DATA: LD_PTEXT(7) VALUE '000-000'.

  SELECT SINGLE * FROM  T863X
         WHERE  RSUBD       = P_RSUBD
         AND    RYEAR       = P_RYEAR
         AND    PEVON       = GD_F_PERIOD
         AND    PEBIS       = GD_T_PERIOD
         AND    RVERS       = P_RVERS.

  IF SY-SUBRC NE 0.
    MOVE: P_RSUBD      TO T863X-RSUBD,
          P_RYEAR      TO T863X-RYEAR,
          GD_F_PERIOD  TO T863X-PEVON,
          GD_T_PERIOD  TO T863X-PEBIS,
          P_RVERS      TO T863X-RVERS.
*   MESSAGE E611 WITH T863X.                               "QBE109714
    MESSAGE S601 WITH T863X.                               "QBE109714
    SUBMIT RGCEISS1 VIA SELECTION-SCREEN.                  "QBE109714
*   F r & keine vorverdichteten Daten gefunden
  ENDIF.

* if t863x-gesant = space.
*   message s630 with p_rsubd p_ryear.                     "QBE109714
*   submit rgceiss1 via selection-screen.                  "QBE109714
*   Gesellschaftsanteile des Teilk. & im Jahr & sind neu zu selektieren
* endif.

* Partneraufri  ab 3.0 abgeklemmt
* if p_aufris      ne space and
*    t863x-partant eq space.
*   message s631 with p_rsubd p_ryear.                     "QBE109714
*   submit rgceiss1 via selection-screen.                  "QBE109714
*   Partneranteile des Teilk. & im Jahr & sind neu zu selektieren
* endif.

* f r BWA-Gruppen-Aufri  sind Ges.- oder Partneranteile n tig
* Gesellschaftsanteile: Aufri  in Konzernw hrung m glich
* Partneranteile:       Aufri  in Konzern- und Hausw hrung m glich
  IF P_AUFRIS      NE SPACE AND
     T863X-GESANT EQ SPACE.
*   message s631 with p_rsubd p_ryear.
*   Partneranteile des Teilk. & im Jahr & sind neu zu selektieren
    LD_PTEXT(3)   = GD_F_PERIOD.
    LD_PTEXT+4(3) = GD_T_PERIOD.
    MESSAGE E634 WITH P_RSUBD P_RYEAR LD_PTEXT P_RVERS.
*   Gesellschafts- oder Partneranteile sind neu zu selektieren
    SUBMIT RGCEISS1 VIA SELECTION-SCREEN.
  ENDIF.
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM GET_TOTAL_ITEMS.                                          *
*----------------------------------------------------------------------*
*       Lesen Summenpositionen aus T854                                *
*----------------------------------------------------------------------*
FORM GET_TOTAL_ITEMS.
  SELECT * FROM T854 INTO TABLE I_SUM_ITEM
                     WHERE ITSUM NE SPACE
                     ORDER BY PRIMARY KEY.
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM GET_RMVCT_RASSC_ITEMS.                                    *
*----------------------------------------------------------------------*
*       Lesen Positionen mit RMVCT oder RASSC aus T854                 *
*----------------------------------------------------------------------*
FORM GET_RMVCT_RASSC_ITEMS.
  SELECT * FROM T854 INTO TABLE I_RMVCT_RASSC_ITEM
                     WHERE TTYIN NE SPACE         " KZ RMVCT
                     OR    ASCIN NE SPACE         " KZ RASSC
                     ORDER BY PRIMARY KEY.

* Summenpositionen raus
  LOOP AT I_RMVCT_RASSC_ITEM.
    IF I_RMVCT_RASSC_ITEM-ITSUM NE SPACE.
      DELETE I_RMVCT_RASSC_ITEM.
    ENDIF.
  ENDLOOP.

* select * from t854 into table i_rmvct_rassc_item
*                    where
*                  (       ttyin ne space         " KZ RMVCT
*                    or    ascin ne space )       " KZ RASSC
*                    and not itsum ne space
*                    order by primary key.

ENDFORM.
*----------------------------------------------------------------------*
*       FORM GET_RMVCT_ITEMS.                                          *
*----------------------------------------------------------------------*
*       Lesen Positionen mit RMVCT aus T854                            *
*----------------------------------------------------------------------*
FORM GET_RMVCT_ITEMS.

  SELECT * FROM T854 INTO TABLE I_RMVCT_RASSC_ITEM
                     WHERE TTYIN NE SPACE         " KZ RMVCT
                       AND ITSUM EQ SPACE
                     ORDER BY PRIMARY KEY.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM GET_RMVCT_NO_TOTALS.                                      *
*----------------------------------------------------------------------*
*       Lesen BWA aus T856 ohne Summen-BWA                             *
*----------------------------------------------------------------------*
FORM GET_RMVCT_NO_TOTALS.
  SELECT * FROM T856                                          "wis115021
           WHERE TTGRP NE SPACE.       " BWA Gruppe           "wis115021
* T856-toind und sumru werden nicht mehr benutzt              "ykr026202
*          and   toind eq space        " Statistik KZ         "wis115021
*          and   sumru eq space.       " Summenformel         "wis115021
                                                              "wis115021
    MOVE T856-TTGRP TO I_RMVCT_NO_TOTALS-TTGRP.               "wis115021
**  append i_rmvct_no_totals.                                 "wis115021
    COLLECT I_RMVCT_NO_TOTALS.                                "wis115021
  ENDSELECT.                                                  "wis115021

* select * from t856x.
*   move t856x-rwgrp to i_rmvct_no_totals-ttgrp.
*   append i_rmvct_no_totals.
* endselect.

  SORT I_RMVCT_NO_TOTALS.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM GET_INTERFACE_TO_FI                                       *
*----------------------------------------------------------------------*
*       Bestimmung der Parameter, die die Verbindung zu den            *
*       FI-Daten herstellen.                                           *
*----------------------------------------------------------------------*
FORM GET_INTERFACE_TO_FI.
* FI-Planversion: nur  bertragung von Ist-Daten
  GD_FIPVER = '001'. " space. " '000'.
* Ergebnisversion:
  CLEAR: T850, GD_BSVERS.
  SELECT SINGLE * FROM T850 WHERE RCOMP = TK-RCOMP.
  IF T850-TRANS = 'P'.
    GD_BSVERS = T850-ACSET.
  ENDIF.
ENDFORM.

*eject
*----------------------------------------------------------------------*
*       FORM GET_MCDX_GESPOS.                                          *
*----------------------------------------------------------------------*
*       Lesen Dataset von MCDX :                                       *
*       GESPOS: Alle Positionen einer GS ohne Aufri                    *
*       GD_MCDXNAME CHAR 60                                            *
*----------------------------------------------------------------------*
FORM GET_MCDX_GESPOS.

* A_PREFIX = T863X.                                        "QBE24284
  PERFORM IMPORT USING CON_EXPORT_GESPOS
                       A_PREFIX
                       TK-RCOMP.
*                      GD_DUMMY.     "item                 "QBE24284

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM REDUCE_GESPOS.                                            *
*----------------------------------------------------------------------*
*       Reduzieren GESPOS um Summenpositionen                          *
*----------------------------------------------------------------------*
FORM REDUCE_GESPOS.
  MOVE SY-MANDT TO A_KEY-MANDT.
  LOOP AT GESPOS.
    MOVE GESPOS-ITEM TO A_KEY-ITEM.
    READ TABLE I_SUM_ITEM WITH KEY A_KEY BINARY SEARCH.
    IF SY-SUBRC = 0.
      DELETE GESPOS.
    ENDIF.
  ENDLOOP.

ENDFORM.

*eject
* QBE24284: Umstellung auf globale G_GESVBUND
*           --> Lesen der lokalen GESVBUND pro Position aus G_GESVBUND
*           --> Bereitstellung der globalen G_GESVBUND zu Beginn
*----------------------------------------------------------------------*
*       FORM GET_MCDX_GESVBUND.                                        *
*----------------------------------------------------------------------*
*       Lesen Dataset von MCDX :                                       *
*       GESVBUND: Eine Position einer GS mit Aufri
*       GD_MCDXNAME CHAR 60                                            *
*----------------------------------------------------------------------*
FORM GET_MCDX_GESVBUND USING ITEM.

*  A_PREFIX = T863X.                                        "QBE24284
*  PERFORM IMPORT USING CON_EXPORT_GESVBUND                 "QBE24284
*                       A_PREFIX                            "QBE24284
*                       TK-RCOMP                            "QBE24284
*                       ITEM.                               "QBE24284
   PERFORM GET_LOCAL_TAB USING CON_EXPORT_GESVBUND          "QBE24284
                               TK-RCOMP                     "QBE24284
                               ITEM.                        "QBE24284

ENDFORM.

*eject
* QBE24284: Umstellung auf globale G_IMPTAB
*           --> Lesen der lokalen IMPTAB pro Position aus G_IMPTAB
*           --> Bereitstellung der globalen G_IMPTAB zu Beginn
*----------------------------------------------------------------------*
*       FORM GET_MCDX_IMPTAB.                                          *
*----------------------------------------------------------------------*
*       Lesen Dataset von MCDX :                                       *
*       IMPTAB: Aufri  einer Position nach Gesellschaft und BWA-Gruppe *
*       GD_MCDXNAME CHAR 60                                            *
*----------------------------------------------------------------------*
FORM GET_MCDX_IMPTAB USING ITEM.

*  A_PREFIX = T863X.
*  PERFORM IMPORT USING CON_EXPORT_IMPTAB                   "QBE24284
*                       A_PREFIX                            "QBE24284
*                       TK-RCOMP                            "QBE24284
*                       ITEM.                               "QBE24284
   PERFORM GET_LOCAL_TAB USING CON_EXPORT_IMPTAB            "QBE24284
                               DUMMY_RCOMP                  "QBE24284
                               ITEM.                        "QBE24284

ENDFORM.

*eject
*----------------------------------------------------------------------*
*         FORM FILL_STRUCTURE_EIS.                                     *
*----------------------------------------------------------------------*
*         Erzeugen neues Format durch Verdichtung der GESPOS           *
*----------------------------------------------------------------------*
FORM FILL_STRUCTURE_EIS.
DATA: LD_SITEM LIKE T854-ITEM.

  LOOP AT GESPOS.

*   Summenposition bestimmen
    PERFORM GET_SUMITEM USING GESPOS-ITEM LD_SITEM.
*   move ld_sitem to i_filceis-suitem.

* Key aufbauen
    CLEAR I_FILCEIS.
    MOVE: SY-MANDT     TO I_FILCEIS-MANDT,
*         gd_rrcty     to i_filceis-recty,
*         gd_verso     to i_filceis-verso,
          P_RYEAR      TO I_FILCEIS-YEARB,
          GD_T_PERIOD  TO I_FILCEIS-PERDE,
          P_RVERS      TO I_FILCEIS-LCVERS,
          P_RSUBD      TO I_FILCEIS-SUBGRP,      "Teilkonzern
          TK-RCOMP     TO I_FILCEIS-COMPNY,      "Gesellschaft
*         space        to i_filceis-rassc,       "Partner
          GESPOS-ITEM  TO I_FILCEIS-LCITEM,      "Position
          LD_SITEM     TO I_FILCEIS-SUITEM,      "Summenposition
          SPACE        TO I_FILCEIS-MVCTGP,      "Bewegungsartengruppe
          P_FSCAT      TO I_FILCEIS-CLSCAT,      "Abschlu kategorie
          TK-KRIT1     TO I_FILCEIS-SORTK1,      "Auspr gung 1.S-Krit.
*         gd_valty     to i_filceis-valty,
*         space        to i_filceis-recnr,       "Recordnumber
* Datenteil
*         space        to i_filceis-aedtm,       " nderungsdatum
*         space        to i_filceis-uname,       "Benutzer
*         space        to i_filceis-pintr,       "Pointer
          TK-KRIT2     TO I_FILCEIS-SORTK2,      "Auspr gung 2.S-Krit.
          TK-KRIT3     TO I_FILCEIS-SORTK3,      "Auspr gung 3.S-Krit.
* Schnittstelle zum FI
          GD_FIPVER    TO I_FILCEIS-FIPVER,      "FI-Planversion
          GD_BSVERS    TO I_FILCEIS-BSVERS,      "FI-Ergebnisversion
** Hausw hrung
          GESPOS-VLHBI TO I_FILCEIS-HB1_LC,
          TK-LCURR     TO I_FILCEIS-HB1_LC_CUK,

          GESPOS-VLANP TO I_FILCEIS-HB2_LC,
          TK-LCURR     TO I_FILCEIS-HB2_LC_CUK,

** Konzernw hrung
          GESPOS-VGHBI TO I_FILCEIS-HB1_GC,
          GD_GCURR     TO I_FILCEIS-HB1_GC_CUK,

          GESPOS-VGANP TO I_FILCEIS-HB2_GC,
          GD_GCURR     TO I_FILCEIS-HB2_GC_CUK,

          GESPOS-VAKON TO I_FILCEIS-HB3_GC,
          GD_GCURR     TO I_FILCEIS-HB3_GC_CUK,
** Mengen
          GESPOS-MENGE TO I_FILCEIS-MITAB.
*                      TO I_FILCEIS-qmitab.

    APPEND I_FILCEIS.

  ENDLOOP.                             "GESPOS

* Ausgabe Debugging Hilfe --> Anfang <-- *****************$TEST ********
* WRITE: / '*-------------------------- FILL_STRUCTURE_EIS ----------*'.
* LOOP AT I_FILCEIS.
*   WRITE: / I_FILCEIS-RCOMP,
*            I_FILCEIS-RACCT,
*            I_FILCEIS-SUITM,
*            I_FILCEIS-RMVCT,
*            I_FILCEIS-RASSC,
*            I_FILCEIS-HB1GC,
*            I_FILCEIS-HB2GC,
*            I_FILCEIS-HB3GC.
* ENDLOOP.
* Ausgabe Debugging Hilfe --> Ende   <-- *****************$TEST ********
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM GET_SUMITEM                                               *
*----------------------------------------------------------------------*
*       Liest Summenposition aus SINGLES (sortiert)                    *
*----------------------------------------------------------------------*
FORM GET_SUMITEM USING VALUE(V_ITEM)
                       R_ITEM.
  READ TABLE SINGLES WITH KEY V_ITEM BINARY SEARCH.

  IF SY-SUBRC = 0.
     R_ITEM = SINGLES-SITEM.
  ELSE.
     R_ITEM = V_ITEM.
  ENDIF.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM SPLIT_FOR_TTGRP                                           *
*----------------------------------------------------------------------*
*       Aufriss nach BWA-Gruppen(TTGRP) in I_FILCEIS einf gen          *
*----------------------------------------------------------------------*
FORM SPLIT_FOR_TTGRP.
  IF T863X-PARTANT IS INITIAL.
*   Aufri  nur in Konzernw hrung m glich
    PERFORM SPLIT_FOR_TTGRP_GC.
ELSE.
*   Aufri  auch in Hausw hrung m glich
    PERFORM SPLIT_FOR_TTGRP_GC_LC.
  ENDIF.
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM SPLIT_FOR_TTGRP_GC_LC.                                    *
*----------------------------------------------------------------------*
*       Aufriss nach BWA-Gruppen(TTGRP) in Haus- und Konzernw hrung    *
*----------------------------------------------------------------------*
FORM SPLIT_FOR_TTGRP_GC_LC.
  DATA: LD_FOUND,
        LD_HB1GC LIKE FILCEIS-HB1_GC,
        LD_HB2GC LIKE FILCEIS-HB2_GC,
        LD_HB3GC LIKE FILCEIS-HB3_GC,
        LD_HB1LC LIKE FILCEIS-HB1_LC,
        LD_HB2LC LIKE FILCEIS-HB2_LC.

  LOOP AT I_FILCEIS.

*   Pr fen, ob Position einen Aufriss erlaubt.
    MOVE: SY-MANDT      TO A_KEY-MANDT,
          I_FILCEIS-LCITEM TO A_KEY-ITEM.
    READ TABLE I_RMVCT_RASSC_ITEM WITH KEY A_KEY BINARY SEARCH.
    CHECK: SY-SUBRC = 0.

*   GESVBUND aus MCDX lesen, I_FILCEIS l schen, J_FILCEIS setzen
    PERFORM GET_MCDX_GESVBUND USING I_FILCEIS-LCITEM.
    CLEAR: LD_FOUND,
           LD_HB1GC,
           LD_HB2GC,
           LD_HB3GC,
           LD_HB1LC,
           LD_HB2LC.

    LOOP AT GESVBUND.
*     Keine summierten Werte bzgl BWA-Gruppen, aber Summen bzgl. Partner
      CHECK: GESVBUND-VBUND EQ '######'.   "<<<<<<<<<<<<<<<<<<< ne -> eq
      CHECK: GESVBUND-RMVCT NE '###'.

*     Keine Summen-BWA.   In GESVBUND sind BWA-Gruppen !
      READ TABLE I_RMVCT_NO_TOTALS WITH KEY GESVBUND-RMVCT
                                   BINARY SEARCH.
      CHECK: SY-SUBRC = 0.
      MOVE I_FILCEIS TO: J_FILCEIS,
                         A_FILCEIS.
      MOVE: """"""""""""gesvbund-vbund to j_filceis-rassc,
            GESVBUND-RMVCT TO J_FILCEIS-MVCTGP,
            GESVBUND-VGHBI TO J_FILCEIS-HB1_GC,
            GESVBUND-VGANP TO J_FILCEIS-HB2_GC,
            GESVBUND-VAKON TO J_FILCEIS-HB3_GC,
            GESVBUND-VLHBI TO J_FILCEIS-HB1_LC,
            GESVBUND-VLANP TO J_FILCEIS-HB2_LC.
      APPEND J_FILCEIS.
      LD_FOUND = 'X'.

      ADD:  GESVBUND-VGHBI TO LD_HB1GC,
            GESVBUND-VGANP TO LD_HB2GC,
            GESVBUND-VAKON TO LD_HB3GC,
            GESVBUND-VLHBI TO LD_HB1LC,
            GESVBUND-VLANP TO LD_HB2LC.
    ENDLOOP.


    IF LD_FOUND = 'X'.
      DELETE I_FILCEIS.
      CLEAR  I_FILCEIS.
*     Pr fung, ob Originalwerte vollst ndig aufgerissen.
      PERFORM CHECK_AMOUNTS_GC_LC USING LD_HB1GC LD_HB2GC LD_HB3GC
                                        LD_HB1LC LD_HB2LC.
    ENDIF.

ENDLOOP.

*  bertragung des Aufriss auf I_FILCEIS
  LOOP AT J_FILCEIS.
    MOVE   J_FILCEIS TO I_FILCEIS.
    APPEND I_FILCEIS.
  ENDLOOP.

ENDFORM.
*eject
*---------------------------------------------------------------------*
*       FORM CHECK_AMOUNTS_GC_LC                                      *
*---------------------------------------------------------------------*
*       Pr fung, ob Originalwerte vollst ndig aufgerissen.            *
*       Falls Differenz, dann wird ein Dummy-Satz ausgewiesen         *
*---------------------------------------------------------------------*
FORM CHECK_AMOUNTS_GC_LC USING CA_HB1GC CA_HB2GC CA_HB3GC
                               CA_HB1LC CA_HB2LC.

  IF A_FILCEIS-HB1_GC  NE CA_HB1GC OR
     A_FILCEIS-HB2_GC  NE CA_HB2GC OR
     A_FILCEIS-HB3_GC  NE CA_HB3GC OR
     A_FILCEIS-HB1_LC  NE CA_HB1LC OR
     A_FILCEIS-HB2_LC  NE CA_HB2LC.

     J_FILCEIS           = A_FILCEIS.
*    j_filceis-mvctgp    = '999'.
     J_FILCEIS-MVCTGP    = SPACE.
     J_FILCEIS-HB1_GC     = A_FILCEIS-HB1_GC - CA_HB1GC.
     J_FILCEIS-HB2_GC     = A_FILCEIS-HB2_GC - CA_HB2GC.
     J_FILCEIS-HB3_GC     = A_FILCEIS-HB3_GC - CA_HB3GC.
     J_FILCEIS-HB1_LC     = A_FILCEIS-HB1_LC - CA_HB1LC.
     J_FILCEIS-HB2_LC     = A_FILCEIS-HB2_LC - CA_HB2LC.

     APPEND J_FILCEIS.

  ENDIF.
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM SPLIT_FOR_TTGRP_GC                                        *
*----------------------------------------------------------------------*
*       Aufriss nach BWA-Gruppen(TTGRP) nur in Konzernw hrung          *
*----------------------------------------------------------------------*
FORM SPLIT_FOR_TTGRP_GC.
  DATA: LD_FOUND,
        LD_HB1GC LIKE FILCEIS-HB1_GC,
        LD_HB2GC LIKE FILCEIS-HB2_GC,
        LD_HB3GC LIKE FILCEIS-HB3_GC,
        NULL     LIKE FILCEIS-HB1_LC.

  LOOP AT I_FILCEIS.

*   Pr fen, ob Position einen Aufriss erlaubt.
    MOVE: SY-MANDT      TO A_KEY-MANDT,
          I_FILCEIS-LCITEM TO A_KEY-ITEM.
    READ TABLE I_RMVCT_RASSC_ITEM WITH KEY A_KEY BINARY SEARCH.
    CHECK: SY-SUBRC = 0.

*   IMPTAB aus MCDX lesen, I_FILCEIS l schen, J_FILCEIS setzen
    PERFORM GET_MCDX_IMPTAB USING I_FILCEIS-LCITEM.
    CLEAR: LD_FOUND,
           LD_HB1GC,
           LD_HB2GC,
           LD_HB3GC.

    LOOP AT IMPTAB WHERE RCOMP = TK-RCOMP.
*     Keine summierten Werte bzgl. BWA-Gruppen
      CHECK: IMPTAB-RMVCT NE '###'.

*     Keine Summen-BWA.   In IMPTAB sind BWA-Gruppen !
      READ TABLE I_RMVCT_NO_TOTALS WITH KEY IMPTAB-RMVCT
                                   BINARY SEARCH.
      CHECK: SY-SUBRC = 0.
      MOVE I_FILCEIS TO: J_FILCEIS,
                         A_FILCEIS.
      MOVE: IMPTAB-RMVCT TO J_FILCEIS-MVCTGP,
            IMPTAB-VAHBI TO J_FILCEIS-HB1_GC,
            IMPTAB-VAANP TO J_FILCEIS-HB2_GC,
            IMPTAB-VAKON TO J_FILCEIS-HB3_GC.
      CLEAR: J_FILCEIS-HB1_LC,
             J_FILCEIS-HB2_LC.
      APPEND J_FILCEIS.
      LD_FOUND = 'X'.

      ADD:  IMPTAB-VAHBI TO LD_HB1GC,
            IMPTAB-VAANP TO LD_HB2GC,
            IMPTAB-VAKON TO LD_HB3GC.
    ENDLOOP.


    IF LD_FOUND = 'X'.
      DELETE I_FILCEIS.
      CLEAR  I_FILCEIS.
*     Pr fung, ob Originalwerte vollst ndig aufgerissen.
      PERFORM CHECK_AMOUNTS_GC_LC USING LD_HB1GC LD_HB2GC LD_HB3GC
                                        NULL NULL.
    ENDIF.

ENDLOOP.

*  bertragung des Aufriss auf I_FILCEIS
  LOOP AT J_FILCEIS.
    MOVE   J_FILCEIS TO I_FILCEIS.
    APPEND I_FILCEIS.
  ENDLOOP.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM MODIFY_STRUCTURE_EIS_AUFRISS                              *
*----------------------------------------------------------------------*
*     Aufriss nach RMVCT und RASSC in I_FILCEIS einf gen               *
*----------------------------------------------------------------------*
FORM MODIFY_STRUCTURE_EIS_AUFRISS.
  DATA: LD_FOUND,
        LD_HB1GC LIKE FILCEIS-HB1_GC,
        LD_HB2GC LIKE FILCEIS-HB2_GC,
        LD_HB3GC LIKE FILCEIS-HB3_GC.

  LOOP AT I_FILCEIS.

*   Pr fen, ob Position einen Aufriss erlaubt.
    MOVE: SY-MANDT      TO A_KEY-MANDT,
          I_FILCEIS-LCITEM TO A_KEY-ITEM.
    READ TABLE I_RMVCT_RASSC_ITEM WITH KEY A_KEY BINARY SEARCH.
    CHECK: SY-SUBRC = 0.

*   GESVBUND aus MCDX lesen, I_FILCEIS l schen, J_FILCEIS setzen
    PERFORM GET_MCDX_GESVBUND USING I_FILCEIS-LCITEM.
    CLEAR: LD_FOUND,
           LD_HB1GC,
           LD_HB2GC,
           LD_HB3GC.

    LOOP AT GESVBUND.
*     Keine summierten Werte
      CHECK: GESVBUND-VBUND NE '######'.
      CHECK: GESVBUND-RMVCT NE '###'.

*     Keine Summen-BWA.   In GESVBUND sind BWA-Gruppen !
      READ TABLE I_RMVCT_NO_TOTALS WITH KEY GESVBUND-RMVCT
                                   BINARY SEARCH.
      CHECK: SY-SUBRC = 0.
      MOVE I_FILCEIS TO: J_FILCEIS,
                         A_FILCEIS.
      MOVE: """"""""""""gesvbund-vbund to j_filceis-rassc,
            GESVBUND-RMVCT TO J_FILCEIS-MVCTGP,
            GESVBUND-VGHBI TO J_FILCEIS-HB1_GC,
            GESVBUND-VGANP TO J_FILCEIS-HB2_GC,
            GESVBUND-VAKON TO J_FILCEIS-HB3_GC.
      APPEND J_FILCEIS.
      LD_FOUND = 'X'.

      ADD:  GESVBUND-VGHBI TO LD_HB1GC,
            GESVBUND-VGANP TO LD_HB2GC,
            GESVBUND-VAKON TO LD_HB3GC.
    ENDLOOP.


    IF LD_FOUND = 'X'.
      DELETE I_FILCEIS.
      CLEAR  I_FILCEIS.
*     Pr fung, ob Originalwerte vollst ndig aufgerissen.
      PERFORM CHECK_AMOUNTS USING LD_HB1GC LD_HB2GC LD_HB3GC.
    ENDIF.

ENDLOOP.

*  bertragung des Aufriss auf I_FILCEIS
  LOOP AT J_FILCEIS.
    MOVE   J_FILCEIS TO I_FILCEIS.
    APPEND I_FILCEIS.
  ENDLOOP.

* Ausgabe Debugging Hilfe --> Anfang <-- *****************$TEST ********
*WRITE: / '*-------------------- FILCEIS
* after modification ------------'.
*LOOP AT I_FILCEIS.

* ON CHANGE OF I_FILCEIS-RACCT.
*  CLEAR: LD_FOUND,
*         LD_HBI,
*         LD_AB,
*         LD_KB.
*   IF I_FILCEIS-RASSC NE SPACE AND
*      I_FILCEIS-RMVCT NE SPACE.
*     SKIP 1.
*   ENDIF.
* ENDON.
*
* ADD:  I_FILCEIS-HBI    TO LD_HBI,
*       I_FILCEIS-AB     TO LD_AB,
*       I_FILCEIS-KB     TO LD_KB.
*
* WRITE: / SY-TABIX COLOR 3,
*          I_FILCEIS-RCOMP COLOR 4,
*          I_FILCEIS-RASSC COLOR 5,
*          I_FILCEIS-RACCT,
*          I_FILCEIS-RMVCT,
*          I_FILCEIS-HB1GC,
*          I_FILCEIS-HB2GC,
*          I_FILCEIS-HB3GC.
*
* AT END OF RACCT.
*   IF I_FILCEIS-RASSC = '999999' OR
*      I_FILCEIS-RMVCT =  '999'.
*    WRITE: / '*---------------- Summe: ' COLOR 3,
*             LD_HBI UNDER I_FILCEIS-HBI COLOR 3,
*             LD_AB  UNDER I_FILCEIS-AB  COLOR 3,
*             LD_KB  UNDER I_FILCEIS-KB  COLOR 3.
*    ENDIF.
* ENDAT.
*ENDLOOP.
* Ausgabe Debugging Hilfe --> Ende <--  ******************$TEST ********

ENDFORM.
*eject
*---------------------------------------------------------------------*
*       FORM CHECK_AMOUNTS.                                           *
*---------------------------------------------------------------------*
*       Pr fung, ob Originalwerte vollst ndig aufgerissen.            *
*       Falls Differenz, dann wird ein Dummy-Satz ausgewiesen         *
*---------------------------------------------------------------------*
FORM CHECK_AMOUNTS USING CA_HB1GC CA_HB2GC CA_HB3GC.

  IF A_FILCEIS-HB1_GC  NE CA_HB1GC OR
     A_FILCEIS-HB2_GC  NE CA_HB2GC OR
     A_FILCEIS-HB3_GC  NE CA_HB3GC.

     J_FILCEIS           = A_FILCEIS.
*    j_filceis-rassc     = '999999'.
     J_FILCEIS-MVCTGP    = '999'.
     J_FILCEIS-HB1_GC     = A_FILCEIS-HB1_GC - CA_HB1GC.
     J_FILCEIS-HB2_GC     = A_FILCEIS-HB2_GC - CA_HB2GC.
     J_FILCEIS-HB3_GC     = A_FILCEIS-HB3_GC - CA_HB3GC.

     APPEND J_FILCEIS.

  ENDIF.
ENDFORM.
*eject
*---------------------------------------------------------------------*
*       FORM POSTING                                                  *
*---------------------------------------------------------------------*
*   Verbuchen I_FILCEIS auf Tabelle FILCEIS                           *
*---------------------------------------------------------------------*
FORM POSTING.
  DATA: LD_SUBRC LIKE SY-SUBRC.

*---------------------------------------------------------------------*
  CHECK P_TEST = SPACE.
*---------------------------------------------------------------------*

  LOOP AT I_FILCEIS.

    PERFORM TRANSFER_EIS_SENDER(SAPFKCIM) USING I_FILCEIS.

*   PERFORM E10_CHECK_UPDATE_POOL(SAPFKCIU) USING '970'     "Aspekt
*                                                 I_FILCEIS "Satz
*                                                 'INSE'    "Einf gen
*                                                 'D'       "Dialog
*                                                 LD_SUBRC. "Returncode
  ENDLOOP.
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM DISPLAY_NUMBER_OF_RECORDS.                                *
*----------------------------------------------------------------------*
*       Anzeige der S tze pro Gesellschaft                             *
*----------------------------------------------------------------------*
FORM DISPLAY_NUMBER_OF_RECORDS.
    DESCRIBE TABLE I_FILCEIS LINES SY-TABIX.
    SKIP 1.
    ULINE.
    WRITE: / SY-VLINE, TEXT-001, TK-RCOMP, TK-NAME1,
                  50   TEXT-002, SY-TABIX,
          80 SY-VLINE.
    ULINE.
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM INIT_INTERNAL_TABLES.                                     *
*----------------------------------------------------------------------*
*       Initialisierung f r n chste Gesellschaft
*----------------------------------------------------------------------*
FORM INIT_INTERNAL_TABLES.
  CLEAR   I_FILCEIS.
  REFRESH I_FILCEIS.

  CLEAR   J_FILCEIS.
  REFRESH J_FILCEIS.

  CLEAR   GESPOS.
  REFRESH GESPOS.

  CLEAR   GESVBUND.
  REFRESH GESVBUND.

ENDFORM.
*eject
*---------------------------------------------------------------------*
*       FORM DELETE_EIS_DATA.                                         *
*---------------------------------------------------------------------*
*       L schen Daten der EIS-DB  f r angeforderte Parametrisierung   *
*       im Update Fall                                                *
*---------------------------------------------------------------------*
FORM DELETE_EIS_DATA.
  DATA: LD_REPID LIKE SY-REPID,
        LD_MODE.

*---------------------------------------------------------------------*
  CHECK P_TEST  =  SPACE.
  CHECK P_DELET <> SPACE.
*---------------------------------------------------------------------*
  LD_REPID = 'RKCSENNN'.
  LD_MODE  = 'D'.
  REPLACE 'NNN' WITH GD_ASPET INTO LD_REPID.
  SUBMIT (LD_REPID) AND RETURN
                    WITH MODE  INCL LD_MODE

                    WITH RECTY INCL GD_RRCTY
*                   with verso incl gd_verso
                    WITH VERSO INCL P_VERSO
                    WITH YEARB INCL P_RYEAR
                    WITH PERDE INCL GD_T_PERIOD

                    WITH RVERS INCL  P_RVERS
                    WITH RSUBD INCL  P_RSUBD
                    WITH FSCAT INCL  P_FSCAT
*                   with valty incl  gd_valty.
                    WITH VALTY INCL  P_VALTY

                    WITH NODISP = 'X'. " Unterdr ckt die Liste der
                                       " gel schten S tze
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM PRINT_PARAMETERS                                          *
*----------------------------------------------------------------------*
*       Ausgabe der Parameter und einiger weiterer Steuerungen         *
*----------------------------------------------------------------------*
FORM PRINT_PARAMETERS.
  WRITE: / SY-VLINE,
           TEXT-010, 25       P_RSUBD,
        80 SY-VLINE,

         / SY-VLINE,
           TEXT-011, 25       P_RYEAR,
        80 SY-VLINE,

         / SY-VLINE,
           TEXT-012, 25       P_PERID,
        80 SY-VLINE,

         / SY-VLINE,
           TEXT-013, 25       P_FSCAT,
        80 SY-VLINE,

         / SY-VLINE,
           TEXT-014, 25       P_RVERS,
        80 SY-VLINE,

         / SY-VLINE,
           TEXT-015, 25       P_AUFRIS,
        80 SY-VLINE,

         / SY-VLINE,
           TEXT-017, 25       P_HRCHY,
        80 SY-VLINE,

         / SY-VLINE,
           TEXT-016, 25       P_TEST,
        80 SY-VLINE,

         / SY-VLINE,
        80 SY-VLINE,

         / SY-VLINE,
           TEXT-018, 25       P_VERSO,
        80 SY-VLINE,

         / SY-VLINE,
           TEXT-019, 25       P_VALTY,
        80 SY-VLINE.
  ULINE.
  SKIP 1.

* Selektionsdatum
  ULINE.
  WRITE: / SY-VLINE,
           TEXT-003,
           T863X-SELDATE,
           T863X-SELTIME,
        80 SY-VLINE.
  ULINE.
  SKIP 1.

* Warnung bei BWA-Aufri  ohne Partneranteile
  CHECK NOT P_AUFRIS IS INITIAL AND T863X-PARTANT IS INITIAL.
  ULINE.
  WRITE: / SY-VLINE, TEXT-031, 80 SY-VLINE,
         / SY-VLINE, TEXT-032, 80 SY-VLINE,
         / SY-VLINE, TEXT-033, 80 SY-VLINE.
  ULINE.
  SKIP 1.
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM TRANSFORM_VALUES.                                         *
*----------------------------------------------------------------------*
*    -  GESPOS und GESVBUND beinhaltet HBI / Anp.Buch. / Kon.Buch /    *
*       Hier Berechnung von HB2 und HB3                                *
*                                                                      *
*    -  GESPOS und GESVBUND speichern Zahlen ohne Nachkommastellen     *
*       Hier Division durch 100                                        *
*                                                                      *
* -> Behandlung von Mengen ?                                           *
*                                                                      *
*----------------------------------------------------------------------*
FORM TRANSFORM_VALUES.

  LOOP AT I_FILCEIS.
      I_FILCEIS-HB2_LC  = I_FILCEIS-HB1_LC + I_FILCEIS-HB2_LC.
      I_FILCEIS-HB2_GC  = I_FILCEIS-HB1_GC + I_FILCEIS-HB2_GC.
*     i_filceis-hb3gc  = i_filceis-hb1gc + i_filceis-hb2gc +
*                                          i_filceis-hb3gc.
      I_FILCEIS-HB3_GC  = I_FILCEIS-HB2_GC + I_FILCEIS-HB3_GC."wis115021
      I_FILCEIS-HB1_LC  = I_FILCEIS-HB1_LC  / 100.
      I_FILCEIS-HB2_LC  = I_FILCEIS-HB2_LC  / 100.
      I_FILCEIS-HB1_GC  = I_FILCEIS-HB1_GC  / 100.
      I_FILCEIS-HB2_GC  = I_FILCEIS-HB2_GC  / 100.
      I_FILCEIS-HB3_GC  = I_FILCEIS-HB3_GC  / 100.
      MODIFY I_FILCEIS.
  ENDLOOP.
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM GET_TOTAL_EIS_ITEMS.                                      *
*----------------------------------------------------------------------*
*       analog RGCEISP0 Routine MAIN                                   *
*----------------------------------------------------------------------*
*       Bestimmung zugeh riger EIS-Summenposition zu Wertposition.     *
*----------------------------------------------------------------------*
FORM GET_TOTAL_EIS_ITEMS.

* Aufgel ste Summenpositionen von der MCDX lesen
* IMPORT SUMPOS KENPOS TAB854 FROM DATABASE MCDX(RC) ID 'SEL-SUMPOS'.
  IMPORT SUMPOS FROM DATABASE MCDX(LC) ID 'SEL-SUMPOS'.

* EIS-Summenpositionen bestimmen
* select * from t854 where kzeis ne space
*                    and   itsum ne space.
*
*   Aufgel ste Summen-Pos in TOTALS  bernehmen
*   loop at sumpos
*           where item = t854-item.
*
*           move sumpos to totals.
*           append totals.
*           exit.
*   endloop.
* endselect.

* EIS-Summenpositionen bestimmen
  LOOP AT I_SUM_ITEM WHERE KZEIS NE SPACE.
*   Aufgel ste Summen-Pos in TOTALS  bernehmen
    READ TABLE SUMPOS WITH KEY ITEM = I_SUM_ITEM-ITEM BINARY SEARCH.
    IF SY-SUBRC EQ 0.
      APPEND SUMPOS TO TOTALS.
    ELSE.
      MESSAGE E426.
    ENDIF.
  ENDLOOP.

* TOTALS in SINGLE zerlegen  ber T854
  LOOP AT TOTALS.
     SELECT * FROM T854
              WHERE ITEM BETWEEN TOTALS-VON AND TOTALS-BIS
              AND   ITSUM = SPACE.

              MOVE: TOTALS-ITEM TO SINGLES-SITEM,
                    T854-ITEM   TO SINGLES-ITEM.
              APPEND SINGLES.

     ENDSELECT.
  ENDLOOP.

  IF P_HRCHY NE SPACE.
*    Positionshierarchie anzeigen
     PERFORM DISPLAY_STRUCTURE.

*    SINGLES gegen T854 auf Vollst ndigkeit verproben
     PERFORM DISPLAY_MISSING_ITEMS.
  ENDIF.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM DISPLAY_STRUCTURE.                                        *
*----------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
FORM DISPLAY_STRUCTURE.
DATA: LD_SITEM LIKE T854-ITEM.

 SKIP 1.
 ULINE.
 WRITE: / SY-VLINE, TEXT-020, 80 SY-VLINE.
 ULINE.

  LOOP AT SINGLES.
       IF SINGLES-SITEM NE LD_SITEM.
          LD_SITEM = SINGLES-SITEM.

          SELECT SINGLE * FROM  T854T
                 WHERE  LANGU       = SY-LANGU
                 AND    TXTYP       = '2'
                 AND    ITEM        = SINGLES-SITEM
                 AND    SEQNO       = SPACE.
          IF SY-SUBRC NE 0.
             CLEAR T854T.
          ENDIF.

          WRITE: / SY-VLINE, 5  SINGLES-SITEM, T854T-TXT, 80 SY-VLINE.
       ENDIF.

          SELECT SINGLE * FROM  T854T
                 WHERE  LANGU       = SY-LANGU
                 AND    TXTYP       = '2'
                 AND    ITEM        = SINGLES-ITEM
                 AND    SEQNO       = SPACE.
          IF SY-SUBRC NE 0.
             CLEAR T854T.
          ENDIF.
          WRITE: / SY-VLINE, 10 SINGLES-ITEM,  T854T-TXT, 80 SY-VLINE.

  ENDLOOP.
  ULINE.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM DISPLAY_MISSING_ITEMS.                                    *
*----------------------------------------------------------------------*
*       SINGLES gegen T854 auf Vollst ndigkeit verproben
*----------------------------------------------------------------------*
FORM DISPLAY_MISSING_ITEMS.
 SORT SINGLES.
 SKIP 1.
 ULINE.
 WRITE: / SY-VLINE, TEXT-021, 80 SY-VLINE.
 ULINE.

 SELECT * FROM T854
               WHERE ITTYP NE 'S'
               AND   ITSUM EQ SPACE.

    READ TABLE SINGLES WITH KEY T854-ITEM BINARY SEARCH.
    IF SY-SUBRC NE 0.
          SELECT SINGLE * FROM  T854T
                 WHERE  LANGU       = SY-LANGU
                 AND    TXTYP       = '2'
                 AND    ITEM        = T854-ITEM
                 AND    SEQNO       = SPACE.
          IF SY-SUBRC NE 0.
             CLEAR T854T.
          ENDIF.

          WRITE: / SY-VLINE, 5  T854-ITEM, T854T-TXT, 80 SY-VLINE.
    ENDIF.


 ENDSELECT.
 ULINE.
ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM CUSTOMIZE_DATA_TRANSFER                                   *
*----------------------------------------------------------------------*
*       Einrichten  bertragungstoolbox                                 *
*----------------------------------------------------------------------*
*       <-- CDT_SUBRC 12 = Senderstruktur wurde nicht generiert        *
*                      4 = keine Daten bertragung erw nscht.           *
*                      2 = keine Ver nderung der Senderstruktur        *
*----------------------------------------------------------------------*
FORM CUSTOMIZE_DATA_TRANSFER USING CDT_GRPID CDT_SUBRC.
  TABLES: CFSEND_TAB, T242D.

  DATA: BEGIN OF CONST_RULES OCCURS 1,
         RFELD LIKE T242D-RFELD,
         KEYID LIKE T242D-KEYID,
        END OF CONST_RULES.

  DATA: BEGIN OF SENDER_STRUCTURE OCCURS 30.
          INCLUDE STRUCTURE CFSEND_TAB.
  DATA: END OF SENDER_STRUCTURE.

  DATA: RNAME LIKE SY-REPID,
        ASPET LIKE TKCA-ASPET,
        TABNAME LIKE T242I-TNAME VALUE 'FILCEIS',
        RULE_MAINTA_REQUIRED(1),
        ANSWER(1),
        MTC_SUBRC LIKE SY-SUBRC.

  CHECK P_TEST  =  SPACE.

  RNAME = SY-REPID.
  CALL FUNCTION 'EIS_TR_SENDER_STRUCTURE_MAINTA'
       EXPORTING
            REPID       = RNAME
            INITIALISE  = 'X'
            RULE_MAINTENANCE = ' '
            DDIC_STRUCTURE = TABNAME
       IMPORTING
            CHANGED_STRUCTURE = RULE_MAINTA_REQUIRED
            ASPET = ASPET
            GRPID = CDT_GRPID
       TABLES
            SEND_STRUCT = SENDER_STRUCTURE
       EXCEPTIONS
            EXIT_WANTED = 01.

 IF SY-SUBRC GT 0.
    CDT_SUBRC = 12.
    EXIT.
 ENDIF.

 SET PARAMETER ID 'HRK' FIELD CDT_GRPID.




 IF NOT ( P_VERSO IS INITIAL )
  AND NOT ( P_VALTY IS INITIAL ) .

    CONST_RULES-RFELD = 'VERSO'.
    CONST_RULES-KEYID = P_VERSO.
    APPEND CONST_RULES.
    CONST_RULES-RFELD = 'VALTY'.
    CONST_RULES-KEYID = P_VALTY.
    APPEND CONST_RULES.

 ENDIF.
 SELECT * FROM T242D
  WHERE REPID = RNAME.
  EXIT.
 ENDSELECT.

 IF SY-SUBRC GT 0  OR
   RULE_MAINTA_REQUIRED = 'X'
   AND NOT ( ASPET IS INITIAL ) .

* Erzeugen Regelvorschlag f r Daten bertragung
    PERFORM UPDATE_T242D(RKCCOPR1)
             TABLES CONST_RULES
             USING SPACE
                   SPACE
                   ASPET
                   RNAME.

    MESSAGE ID 'KX' TYPE 'S' NUMBER '831'.
    CALL TRANSACTION 'OKCG'.
  ELSEIF RULE_MAINTA_REQUIRED NE 'X'.
*   AND NOT ( ASPET IS INITIAL ).
    IF P_VERSO IS INITIAL
     AND P_VALTY IS INITIAL.
       CDT_SUBRC = 2.
     ELSE.
      PERFORM MAINTAIN_T242D_CONST
        USING RNAME 'VERSO' P_VERSO MTC_SUBRC.
        IF MTC_SUBRC GT 0.
           CDT_SUBRC = 2 .
        ENDIF.

      PERFORM MAINTAIN_T242D_CONST
        USING RNAME 'VALTY' P_VALTY MTC_SUBRC.
        IF MTC_SUBRC = 0
          AND CDT_SUBRC = 2.
           CLEAR: CDT_SUBRC .
        ENDIF.

    ENDIF.
 ENDIF.

  IF SY-TCODE NE 'OKCE'                         "kein Customizing
   AND RULE_MAINTA_REQUIRED = 'X'.
    CALL FUNCTION 'POPUP_TO_CONFIRM_STEP'
         EXPORTING
              DEFAULTOPTION = 'Y'
              TEXTLINE1     = TEXT-111
              TEXTLINE2     = TEXT-112
              TITEL         = TEXT-110
              START_COLUMN  = 25
              START_ROW     = 6
         IMPORTING
              ANSWER        = ANSWER.

    IF ANSWER NE 'J'.
       CDT_SUBRC = 4.
    ENDIF.
  ENDIF.


ENDFORM.
*----------------------------------------------------------------------*
*       FORM CUSTOMIZE_DATA_TRANSFER_ERR                               *
*----------------------------------------------------------------------*
*       tr gt Konstantenwerte in  bertragungstoolbox ein               *
*----------------------------------------------------------------------*
*       <--  Subrc  4 = Transfer-Rule already there                    *
*----------------------------------------------------------------------*
FORM CUSTOMIZE_DATA_TRANSFER_ERR USING SUBRC.

 CASE SUBRC.
 WHEN 12.
    MESSAGE ID 'KX' TYPE 'S' NUMBER '813'.
    STOP. "exit.
 WHEN 4 .
    MESSAGE ID 'KX' TYPE 'S' NUMBER '809'.
    STOP. "exit.
 WHEN OTHERS.
    COMMIT WORK.
 ENDCASE.

ENDFORM.
*----------------------------------------------------------------------*
*       FORM MAINTAIN_T242D_CONST                                      *
*----------------------------------------------------------------------*
*       tr gt Konstantenwerte in  bertragungstoolbox ein               *
*----------------------------------------------------------------------*
*       <--  Subrc  4 = Transfer-Rule already there                    *
*----------------------------------------------------------------------*
FORM MAINTAIN_T242D_CONST USING RNAM FNAM FWERT SUBRC.

 DATA: COUNT TYPE I.
 CLEAR SUBRC.
 SELECT * FROM T242D
  WHERE REPID = RNAM
   AND RFELD = FNAM
   AND SEQNO = 1 .
   IF T242D-RULID NE 'SET' .
      SUBRC = 4 .
      EXIT.
   ENDIF.
   IF T242D-KEYID EQ FWERT.
      SUBRC = 2 .
     ELSE.
      DELETE T242D.
   ENDIF.
 ENDSELECT.

 IF SUBRC GT 0.
    SUBRC = 4 .
    EXIT.
  ELSE.
    CLEAR T242D.
    T242D-REPID = RNAM.
    T242D-RFELD = FNAM.
    T242D-KEYID = FWERT.
    T242D-SEQNO = 1 .
    T242D-RULID = 'SET'.
    MODIFY T242D.
 ENDIF.
ENDFORM.

*----------------------------------------------------------------------*
*       FORM OPEN_EIS_POOL.                                            *
*----------------------------------------------------------------------*
*       Er ffnen Daten bertragung                                      *
*----------------------------------------------------------------------*
FORM OPEN_EIS_POOL USING OEP_GRPID.
DATA: LD_SUBRC LIKE SY-SUBRC.

 CHECK P_TEST = SPACE.

    PERFORM OPEN_EIS_POOL(SAPFKCIM) USING 'RGCEISS1' OEP_GRPID LD_SUBRC.

    IF LD_SUBRC <> 0.
      WRITE : / TEXT-OPF.  "Fehler in  bertragungsstruktur /  bertragung
      EXIT.
    ENDIF.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM CLOSE_EIS_POOL.                                           *
*----------------------------------------------------------------------*
*       Schlie en Daten bertragung                                     *
*----------------------------------------------------------------------*
FORM CLOSE_EIS_POOL.
DATA: LD_SUBRC LIKE SY-SUBRC.
 CHECK P_TEST = SPACE.

*-close-EIS-pool-:-data-mapping-and-update-----------------------------*
   PERFORM CLOSE_EIS_POOL(SAPFKCIM) USING LD_SUBRC.
   IF LD_SUBRC = 0.
       MESSAGE ID 'KX' TYPE 'S' NUMBER '832'.
     ELSE.
       MESSAGE ID 'KX' TYPE 'S' NUMBER '819'.
   ENDIF.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM GET_SORT_CRITERIA.                                        *
*----------------------------------------------------------------------*
*       Besorgen Sortierkriterien in interne Tabellen                  *
*----------------------------------------------------------------------*
FORM GET_SORT_CRITERIA.

* Kriterium 1
 SELECT        * FROM T850A
                 WHERE SPRAS = SY-LANGU
                 AND   SORTK = '1'.

                 IF T850A-AUSPR = SPACE.
                    KRIT-SORTK = T850A-SORTK.
                    KRIT-TXT   = T850A-TXT.
                    APPEND KRIT.
                 ELSE.
                    KRIT1-AUSPR = T850A-AUSPR.
                    KRIT1-TXT   = T850A-TXT.
                    APPEND KRIT1.
                 ENDIF.
 ENDSELECT.

* Kriterium 2
 SELECT        * FROM T850A
                 WHERE SPRAS = SY-LANGU
                 AND   SORTK = '2'.

                 IF T850A-AUSPR = SPACE.
                    KRIT-SORTK = T850A-SORTK.
                    KRIT-TXT   = T850A-TXT.
                    APPEND KRIT.
                 ELSE.
                    KRIT2-AUSPR = T850A-AUSPR.
                    KRIT2-TXT   = T850A-TXT.
                    APPEND KRIT2.
                 ENDIF.
 ENDSELECT.

* Kriterium 3
 SELECT        * FROM T850A
                 WHERE SPRAS = SY-LANGU
                 AND   SORTK = '3'.

                 IF T850A-AUSPR = SPACE.
                    KRIT-SORTK = T850A-SORTK.
                    KRIT-TXT   = T850A-TXT.
                    APPEND KRIT.
                 ELSE.
                    KRIT3-AUSPR = T850A-AUSPR.
                    KRIT3-TXT   = T850A-TXT.
                    APPEND KRIT3.
                 ENDIF.
 ENDSELECT.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM SUBMIT_MASTER_RECORDS                                     *
*----------------------------------------------------------------------*
*        bertragen Stamms tze in EIS-POOL per SUBMIT                   *
*----------------------------------------------------------------------*
FORM SUBMIT_MASTER_RECORDS.
 CHECK P_TEST = SPACE.

* submit rgcfscat and return.     obsolet
  IF A_KFLG-KRIT1 EQ 'X'.  SUBMIT RGCKRIT1 AND RETURN.  ENDIF.
  IF A_KFLG-KRIT2 EQ 'X'.  SUBMIT RGCKRIT2 AND RETURN.  ENDIF.
  IF A_KFLG-KRIT3 EQ 'X'.  SUBMIT RGCKRIT3 AND RETURN.  ENDIF.

ENDFORM.

*eject
*----------------------------------------------------------------------*
*       FORM BUILD_MCDXNAME                                            *
*----------------------------------------------------------------------*
*       Zusammenstellen MCDXNAME f r Export oder Import                *
*       --> sollte identisch mit RGCSEL00 sein.
*----------------------------------------------------------------------*
*       Andere Logik ab QBE24284:                                      *
*       ------------------------                                       *
*       Folgende Tabellen werden global exportiert:                    *
*       - IMPTAB                                                       *
*       - GESVBUND                                                     *
*       --> Export erfolgt f r alle Gesellschaften und Positionen,     *
*           d.h. die Parameter BM_RCOMP und BM_ITEM gehen nicht        *
*           mehr in den MCDX-Namen ein                                 *
*       --> Wegfall von BM_ITEM als USING-Parameter                    *
*----------------------------------------------------------------------*
*  -->  BM_KZ            : P,G,V,E,F                                   *
*  -->  BM_PREFIX        : Key der T863X                               *
*  -->  BM_RCOMP         : Gesellschaft (f r E,F)                      *
*  <--  BM_MCDXNAME      : MCDX-SRTFD = Teil des Key's                 *
*----------------------------------------------------------------------*
*ORM BUILD_MCDXNAME USING BM_KZ BM_PREFIX BM_RCOMP BM_ITEM BM_MCDXNAME.
FORM BUILD_MCDXNAME USING BM_KZ BM_PREFIX                  "QBE24284
                          BM_RCOMP BM_MCDXNAME.            "QBE24284

  DATA: LD_MCDXNAME LIKE MCDX-SRTFD. "wegen OFFSET auf Formalparameter

  CASE BM_KZ.

    WHEN CON_EXPORT_POSDATEN.                    "P
     LD_MCDXNAME+00(00) = CON_EXPORT_POSDATEN.
     LD_MCDXNAME+01(19) = BM_PREFIX.

    WHEN CON_EXPORT_IMPTAB.                      "G
     LD_MCDXNAME+00(00) = CON_EXPORT_IMPTAB.
     LD_MCDXNAME+01(19) = BM_PREFIX.
*    LD_MCDXNAME+20(10) = BM_ITEM.                          "QBE24284

    WHEN CON_EXPORT_VBUND.                       "V
     LD_MCDXNAME+00(00) = CON_EXPORT_VBUND.
     LD_MCDXNAME+01(19) = BM_PREFIX.
*    LD_MCDXNAME+20(10) = BM_ITEM.                          "QBE24284

    WHEN CON_EXPORT_GESPOS.                      "E
     LD_MCDXNAME+00(00) = CON_EXPORT_GESPOS.
     LD_MCDXNAME+01(19) = BM_PREFIX.
     LD_MCDXNAME+20(06) = BM_RCOMP.

    WHEN CON_EXPORT_GESVBUND.                    "F
     LD_MCDXNAME+00(00) = CON_EXPORT_GESVBUND.
     LD_MCDXNAME+01(19) = BM_PREFIX.
*    LD_MCDXNAME+20(06) = BM_RCOMP.                         "QBE24284
*    LD_MCDXNAME+26(10) = BM_ITEM.                          "QBE24284

  ENDCASE.

  CLEAR BM_MCDXNAME.
  MOVE LD_MCDXNAME TO BM_MCDXNAME.

ENDFORM.

*eject
*----------------------------------------------------------------------*
*       FORM IMPORT                                                    *
*----------------------------------------------------------------------*
*       Import einer internen Tabelle von MCDX                         *
*----------------------------------------------------------------------*
*ORM IMPORT USING E_KZ E_PREFIX E_RCOMP E_ITEM.            "QBE24284
FORM IMPORT USING E_KZ E_PREFIX E_RCOMP.                   "QBE24284

  DATA: E_MCDXNAME LIKE MCDX-SRTFD.

* QBE24284: Aufbau des MCDX-Namens nicht mehr pro Position
*           --> Import erfolgt f r alle Positionen, d.h. der Parameter
*               E_ITEM nicht mehr n tig
  PERFORM BUILD_MCDXNAME USING E_KZ E_PREFIX
                               E_RCOMP
*                              E_ITEM                      "QBE24284
                               E_MCDXNAME.

  CASE E_KZ.

    WHEN CON_EXPORT_POSDATEN.                    "P
      IMPORT POSDATEN FROM DATABASE MCDX(LC) ID E_MCDXNAME.

    WHEN CON_EXPORT_IMPTAB.                      "G
*     IMPORT IMPTAB   FROM DATABASE MCDX(LC) ID E_MCDXNAME. "QBE24284
      IMPORT G_IMPTAB FROM DATABASE MCDX(LC) ID E_MCDXNAME. "QBE24284

    WHEN CON_EXPORT_VBUND.                       "V
*     IMPORT IMPTAB   FROM DATABASE MCDX(LC) ID E_MCDXNAME. "QBE24284
      IMPORT G_IMPTAB FROM DATABASE MCDX(LC) ID E_MCDXNAME. "QBE24284

    WHEN CON_EXPORT_GESPOS.                      "E
      IMPORT GESPOS   FROM DATABASE MCDX(LC) ID E_MCDXNAME.

    WHEN CON_EXPORT_GESVBUND.                    "F
*     IMPORT GESVBUND FROM DATABASE MCDX(LC) ID E_MCDXNAME.   "QBE24284
      IMPORT G_GESVBUND FROM DATABASE MCDX(LC) ID E_MCDXNAME. "QBE24284

  ENDCASE.

ENDFORM.

*eject
* neu zu QBE24284
*----------------------------------------------------------------------*
*       FORM GET_LOCAL_TAB                                             *
*----------------------------------------------------------------------*
*       Bereitstellung der lokalen IMPTAB oder GESVBUND aus            *
*       zuvor global importierter Tabelle                             *
*----------------------------------------------------------------------*
FORM GET_LOCAL_TAB USING GLT_KZ GLT_RCOMP GLT_ITEM.

  CASE GLT_KZ.

    WHEN CON_EXPORT_IMPTAB.                      "G

*     Lokale IMPTAB f r die entsprechende Position f llen
      CLEAR IMPTAB.
      REFRESH IMPTAB.
      LOOP AT G_IMPTAB WHERE ITEM EQ GLT_ITEM.
        MOVE-CORRESPONDING G_IMPTAB TO IMPTAB.
        APPEND IMPTAB.
      ENDLOOP.

    WHEN CON_EXPORT_GESVBUND.                    "F

*     Lokale GESVBUND f r die entsprechende Ges. und Position f llen
      CLEAR GESVBUND.
      REFRESH GESVBUND.
      LOOP AT G_GESVBUND WHERE RCOMP EQ GLT_RCOMP
                         AND   ITEM  EQ GLT_ITEM.
        MOVE-CORRESPONDING G_GESVBUND TO GESVBUND.
        APPEND GESVBUND.
      ENDLOOP.

  ENDCASE.


ENDFORM.
