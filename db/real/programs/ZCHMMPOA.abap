*****************************************************          -------*
*report  ZCHMMPOA.
*                                                                     *
*---------------------------------------------------------------------*
* analyse der Bestellentwicklung vor der Umsetzung.

* last change 09.03.2000



REPORT ZCHMMPOA   LINE-SIZE 200 .
NEW-PAGE NO-TITLE .
*************DATA DEFINITION *******************************************

*-----------------------------------------------------------------------
*  general conversion data
*----------------------------------------------------------------------

INCLUDE EWUSTDDD.
DATA: TESTRUN VALUE 'X'.
DATA: PAKET LIKE EWUFZ-PAKET,
      PROGNAME LIKE EWUPGSTAT-PROGRAMM,
      P_RESTART  LIKE EWUPGSTAT-AUFSETZARG,
      ACTTABLE LIKE DD02L-TABNAME VALUE 'EKKO',
      RESULT  TYPE      C   VALUE  SPACE    ,
      UPDA      TYPE      C VALUE 'X'.

DATA:
     LINEREAD_EKKO TYPE I, LINEUPD_EKKO TYPE I, NUMBER_EKKO TYPE I
     ,LINEREAD_EKBE TYPE I, LINEUPD_EKBE TYPE I, NUMBER_EKBE TYPE I
     ,LINEREAD_EKBEH TYPE I, LINEUPD_EKBEH TYPE I, NUMBER_EKBEH TYPE I
     ,LINEREAD_EKBZ TYPE I, LINEUPD_EKBZ TYPE I, NUMBER_EKBZ TYPE I
     ,LINEREAD_EKBZH TYPE I, LINEUPD_EKBZH TYPE I, NUMBER_EKBZH TYPE I
     .



*----------------------------------------------------------------------
* program specific data definitions
*----------------------------------------------------------------------

* ------------ Tabellen / Daten / Field-Symbol -----------------------

* ------------------  DB TABLES  --------------------------------------*

TABLES: EKKO,
        EKPO,
        EKBE,
        EKBZ,
        KONV,
        MBEW,
        T001,
        T001W,
        T001K,
        EWUMMFI,
        BSIS,
        BSAS.

DATA:   BSTYP-BEST VALUE 'F',
        BSTYP-LFPL VALUE 'L',
        HKONT LIKE BSEG-HKONT,
        H_BUKRS LIKE T001-BUKRS,       "Hilfsfeld
        H_WERKS LIKE T001W-WERKS,      "Hilfsfeld
        H_BWKEY LIKE T001K-BWKEY.      "Hilfsfeld

* -- ---------------  INTERNE TABELLEN   ----------------------------*

*... bukrs die umgesetzt werden mussen.
DATA: T_BUKRS LIKE EWUFIBUKRS OCCURS 10 WITH HEADER LINE.

*... Felder aus der EKKO
DATA: BEGIN OF T_EKKO OCCURS 10,
      EBELN LIKE EKKO-EBELN,
      BUKRS LIKE EKKO-BUKRS,
      BSTYP LIKE EKKO-BSTYP,
      EKORG LIKE EKKO-EKORG,
      WAERS LIKE EKKO-WAERS,
      WKURS LIKE EKKO-WKURS,
      LIFNR LIKE EKKO-LIFNR,
     END OF T_EKKO.

*... Felder aus der EKPO
DATA:  BEGIN OF T_EKPO OCCURS 10,
        EBELN LIKE EKPO-EBELN,
        EBELP LIKE EKPO-EBELP,
        WEBRE  LIKE EKPO-WEBRE,
        BUKRS LIKE EKPO-BUKRS,
        WERKS LIKE EKPO-WERKS,
        MATNR LIKE EKPO-MATNR,
        BWTAR LIKE EKPO-BWTAR,
        MEPRF LIKE EKPO-MEPRF,
       END OF T_EKPO.

*... Felder aus der EK08RN
DATA  BEGIN OF YEK08RN OCCURS 10.
        INCLUDE STRUCTURE EK08RN.
DATA  END   OF YEK08RN.

DATA BEGIN OF XEKKO OCCURS 1000.
        INCLUDE STRUCTURE EKKO.
DATA END OF XEKKO.

*... Felder aus der EK08BN
DATA  BEGIN OF YEK08BN OCCURS 10.
        INCLUDE STRUCTURE EK08BN.
DATA  END   OF YEK08BN.

*... Felder aus der EKBE
DATA  BEGIN OF XEKBE OCCURS 1.
        INCLUDE STRUCTURE EKBE.
DATA  END   OF XEKBE.

DATA  BEGIN OF XEKBE_2 OCCURS 1.
        INCLUDE STRUCTURE EKBE.
DATA  END   OF XEKBE_2.
DATA  BEGIN OF XEKBZ_2 OCCURS 1.
        INCLUDE STRUCTURE EKBZ.
DATA  END   OF XEKBZ_2.
*... Felder aus der EKBES
DATA  BEGIN OF XEKBES OCCURS 1.
        INCLUDE STRUCTURE EKBES.
DATA  END   OF XEKBES.
*... Felder aus der EKBEZ
DATA  BEGIN OF XEKBEZ OCCURS 1.
        INCLUDE STRUCTURE EKBEZ.
DATA  END   OF XEKBEZ.
*... Felder aus der EKBNK
DATA  BEGIN OF XEKBNK OCCURS 1.
        INCLUDE STRUCTURE EKBNK.
DATA  END   OF XEKBNK.
*... Felder aus der EKBZ
DATA  BEGIN OF XEKBZ OCCURS 1.
        INCLUDE STRUCTURE EKBZ.
DATA  END   OF XEKBZ.

DATA: BEGIN OF EKBE_SALDO OCCURS 10,
       BUKRS LIKE BSEG-BUKRS,
       HKONT LIKE BSEG-HKONT,
       HWERT LIKE EKBE-DMBTR,          "saldo aus bestellentwiclung
       SHKZG LIKE EKBE-SHKZG,
       MENGE LIKE EKBE-MENGE,
       ZUONR LIKE BSEG-ZUONR,
       EBELN LIKE EKPO-EBELN,
       EBELP LIKE EKPO-EBELP,
       WEBRE LIKE EKPO-WEBRE,
       DMBTR LIKE BSEG-DMBTR,          " saldo auf were_konto
       KTOSL LIKE BSEG-KTOSL,
     END OF EKBE_SALDO.

* Bezugsnebenkosten
DATA: BEGIN OF EKBZ_SALDO OCCURS 10,
       BUKRS LIKE BSEG-BUKRS,
       HKONT LIKE BSEG-HKONT,
       HWERT LIKE EKBZ-DMBTR,          "saldo aus bestellentwiclung
       SHKZG LIKE EKBZ-SHKZG,
       MENGE LIKE EKBZ-MENGE,
       ZUONR LIKE BSEG-ZUONR,
       EBELN LIKE EKPO-EBELN,
       EBELP LIKE EKPO-EBELP,
       WEBRE LIKE EKPO-WEBRE,
       DMBTR LIKE BSEG-DMBTR,          " saldo auf were_konto
       KTOSL LIKE BSEG-KTOSL,
*       KVSL2 LIKE BSEG-KTOSL,
     END OF EKBZ_SALDO.


DATA: BEGIN OF DIFF_SALDO OCCURS 100.
        INCLUDE STRUCTURE EWUMMFI.
DATA:       HWERT LIKE BSEG-DMBTR,
            DMBTR LIKE BSEG-DMBTR,
            MENGE LIKE EKBE-MENGE,
            EBELN LIKE EKBE-EBELN,
            EBELP LIKE EKBE-EBELP,
            KVSL2 LIKE BSEG-KTOSL,
       END OF DIFF_SALDO.

DATA:  BEGIN OF POS_KORR OCCURS 100,
         EBELN LIKE EKPO-EBELN,
         EBELP LIKE EKPO-EBELP,
         WEBRE LIKE EKPO-WEBRE.
DATA  END   OF POS_KORR.

DATA:  BEGIN OF EKBE_KORR OCCURS 100,
         EBELN LIKE EKPO-EBELN,
         EBELP LIKE EKPO-EBELP,
         WEBRE LIKE EKPO-WEBRE,
         DIFFE LIKE EKBE-DMBTR,        "saldo aus bestellentwiclung
         SHKZG LIKE BSEG-SHKZG,
         MENGE LIKE EKBE-MENGE,
         BUKRS LIKE BSEG-BUKRS,
         HKONT LIKE BSEG-HKONT.
DATA  END   OF EKBE_KORR.

* Bezugsnebenkosten
DATA:  BEGIN OF EKBZ_KORR OCCURS 100,
         EBELN LIKE EKPO-EBELN,
         EBELP LIKE EKPO-EBELP,
         WEBRE LIKE EKPO-WEBRE,
         DIFFE LIKE EKBE-DMBTR,        "saldo aus bestellentwiclung
         SHKZG LIKE BSEG-SHKZG,
         MENGE LIKE EKBE-MENGE,
         BUKRS LIKE BSEG-BUKRS,
         HKONT LIKE BSEG-HKONT.
DATA  END   OF EKBZ_KORR.

DATA:  BEGIN OF T_T001W OCCURS 100,
             WERKS LIKE T001W-WERKS,
             BWKEY LIKE T001W-BWKEY.
DATA  END   OF T_T001W.

DATA:  BEGIN OF T_T001K OCCURS 100,
            BWKEY LIKE T001K-BWKEY,
            BWMOD LIKE T001K-BWMOD.
DATA  END   OF T_T001K.


*------------  PARAMETERS  -------------------------------------------*
DATA:   ZEKKN LIKE EKBE-ZEKKN,
        STUNR LIKE EKBZ-STUNR,
        ZAEHK LIKE EKBZ-ZAEHK,
        VGABE LIKE EKBE-VGABE,
        BELNR LIKE EKBE-BELNR,
        BUZEI LIKE EKBE-BUZEI,
        JAHR LIKE EKBE-GJAHR,
        BETRAG LIKE EKBE-DMBTR,
        DMBTR LIKE EKBE-DMBTR.

DATA:
      P_COUNT_EKKO    LIKE SY-TFILL,
      P_COUNT_DIFF_SALDO_EKBE   LIKE SY-TFILL,
      P_COUNT_DIFF_SALDO_EKBZ   LIKE SY-TFILL.

DATA: BEGIN OF  WERE_SALDO OCCURS 100.
        INCLUDE STRUCTURE EWUFIWERE.
DATA: KTOSL LIKE BSEG-KTOSL,
      END OF WERE_SALDO.
DATA: BEGIN OF  WERE_SALDO_GESAMT OCCURS 100.               "as
        INCLUDE STRUCTURE EWUFIWERE.
DATA: KTOSL LIKE BSEG-KTOSL,
      END OF WERE_SALDO_GESAMT.



DATA: BEGIN OF BZK_SALDO OCCURS 100.
        INCLUDE STRUCTURE EWUFIWERE.
DATA: KTOSL LIKE BSEG-KTOSL,
      END OF BZK_SALDO.

DATA: ZUONR(30) TYPE C,
      VALUE(20) TYPE C,
      KOART-S TYPE C VALUE 'S',        "Sachkonto.
      WRX(3) TYPE C  VALUE 'WRX',
      FR1(3) TYPE C VALUE 'FR1',
      FR3(3) TYPE C VALUE 'FR3',
      FRX(3) TYPE C VALUE 'FRX'.    "allgemeine KTOSL f r Frachtkosten

DATA: WERE_AN LIKE SY-REPID VALUE 'EWUMMPOA'.


*--- Data for form saldo_bseg_pruefen       ---------------------------*

TABLES: BKPF,
        BSEG,
        T000.

DATA: NO_CHECK_BSEG TYPE C.
DATA: NO_FOUND_BSIS TYPE C.
DATA: NO_FOUND_BSAS TYPE C.
DATA: NO_FOUND_BSEG TYPE C.
DATA: BKPF_FOUND TYPE C.
DATA: BEGIN OF DIFF_SALDO_OLD OCCURS 100.
        INCLUDE STRUCTURE EWUMMFI.
DATA:   HWERT LIKE BSEG-DMBTR,
        DMBTR LIKE BSEG-DMBTR,
        MENGE LIKE EKBE-MENGE,
        EBELN LIKE EKBE-EBELN,
        EBELP LIKE EKBE-EBELP,
        KVSL2 LIKE BSEG-KTOSL,
      END OF DIFF_SALDO_OLD.

DATA: COUNT_EKBE TYPE  I, COUNT_EKBZ TYPE I, COUNT_BSEG TYPE I.

DATA:  BEGIN OF IT_BELEGE OCCURS 1,
       EBELN LIKE EKBE-EBELN,
       EBELP LIKE EKBE-EBELP,
       VGABE LIKE EKBE-VGABE,
       BUKRS LIKE BKPF-BUKRS,
       BELNR LIKE EKBE-BELNR,
       GJAHR LIKE EKBE-GJAHR,
       HKONT LIKE EWUMMFI-HKONT,
       KTOSL LIKE EWUMMFI-KTOSL,
       CPUDT LIKE BKPF-CPUDT,
       CPUTM LIKE BKPF-CPUTM,
       TCODE LIKE BKPF-TCODE,
       BELWE LIKE EKBE-BELNR.
DATA  END   OF IT_BELEGE.

DATA:  BEGIN OF IT_BELEGE2 OCCURS 1,
       EBELN LIKE EKBE-EBELN,
       EBELP LIKE EKBE-EBELP,
       VGABE LIKE EKBE-VGABE,
       BUKRS LIKE BKPF-BUKRS,
       BELNR LIKE EKBE-BELNR,
       GJAHR LIKE EKBE-GJAHR,
       HKONT LIKE EWUMMFI-HKONT,
       KTOSL LIKE EWUMMFI-KTOSL,
       CPUDT LIKE BKPF-CPUDT,
       CPUTM LIKE BKPF-CPUTM,
       TCODE LIKE BKPF-TCODE,
       BELWE LIKE EKBE-BELNR,
       DMBTR LIKE EKBE-DMBTR,
       AREWR LIKE EKBE-AREWR,
       DBSEG LIKE BSEG-DMBTR.
DATA  END   OF IT_BELEGE2.
DATA:  BEGIN OF WRXMOD OCCURS 100,
         EBELN LIKE EKPO-EBELN,
         EBELP LIKE EKPO-EBELP.
DATA:  END OF WRXMOD.

DATA  BEGIN OF XBSIS OCCURS 0.
        INCLUDE STRUCTURE BSIS.
DATA  END OF XBSIS.

DATA BEGIN OF XBSAS OCCURS 0.
        INCLUDE STRUCTURE BSAS.
DATA END OF XBSAS.
DATA: BEGIN OF DIFF_SALDO_GESAMT OCCURS 100.
        INCLUDE STRUCTURE EWUMMFI.
DATA:       HWERT LIKE BSEG-DMBTR,
            DMBTR LIKE BSEG-DMBTR,
            MENGE LIKE EKBE-MENGE,
            EBELN LIKE EKBE-EBELN,
            EBELP LIKE EKBE-EBELP.
DATA:       SEKBE LIKE BSEG-DMBTR,     "saldo ekbe/EKBZ
            SBSIS LIKE BSEG-DMBTR,     "saldo bsis
            DEBSI LIKE BSEG-DMBTR,     "difference ekbe/ekbz-bsis
            SHKZ1 LIKE BSEG-SHKZG,     "shkzg der diff ekbe-bsis
            SBSEO LIKE BSEG-DMBTR,     "saldo bseg (offene pos)
            DEBSO LIKE BSEG-DMBTR,     "differe ekbe/EKBZ-bseg (off)
            SBSEG LIKE BSEG-DMBTR,     "saldo bseg (alle pos)
            DEBSG LIKE BSEG-DMBTR,     "differe ekbe/EKBZ-bseg (all)
            KZAUS LIKE AM07M-XSELK,    "wenn gesetzt, => falsch ausgeg
            PRBSE LIKE AM07M-XSELK,    "wenn gesetzt => bseg gepr.
            ACCCH TYPE C,              "wenn gesetzt => konto ge ndert
            KTOSP TYPE C,              "wenn gesetzt => bseg-ktosl space
            WEREM TYPE C,              "wenn gesetzt=> we-re-menge = 0
       END OF DIFF_SALDO_GESAMT.


DATA: LINEDX1 LIKE SY-TABIX.                                "as

DATA: BEGIN OF IT_BSEG OCCURS   0 ,
        BUKRS LIKE BSEG-BUKRS,
        BELNR LIKE BSEG-BELNR,
        GJAHR LIKE BSEG-GJAHR,
        BUZEI LIKE BSEG-BUZEI,
        BUZID LIKE BSEG-BUZID,
        AUGDT LIKE BSEG-AUGDT,
        AUGCP LIKE BSEG-AUGCP,
        AUGBL LIKE BSEG-AUGBL,
        SHKZG LIKE BSEG-SHKZG,
        DMBTR LIKE BSEG-DMBTR,
        KTOSL LIKE BSEG-KTOSL,
        HKONT LIKE BSEG-HKONT,
        EBELN LIKE BSEG-EBELN,
        EBELP LIKE BSEG-EBELP,
        ZUONR LIKE BSEG-ZUONR,         "f r Korrektur
      END OF IT_BSEG.

DATA: BEGIN OF IT_BSEG_KORREKTUR OCCURS   0 ,
        BUKRS LIKE BSEG-BUKRS,
        BELNR LIKE BSEG-BELNR,
        GJAHR LIKE BSEG-GJAHR,
        BUZEI LIKE BSEG-BUZEI,
        BUZID LIKE BSEG-BUZID,
        AUGDT LIKE BSEG-AUGDT,
        AUGCP LIKE BSEG-AUGCP,
        AUGBL LIKE BSEG-AUGBL,
        SHKZG LIKE BSEG-SHKZG,
        DMBTR LIKE BSEG-DMBTR,
        KTOSL LIKE BSEG-KTOSL,
        HKONT LIKE BSEG-HKONT,
        EBELN LIKE BSEG-EBELN,
        EBELP LIKE BSEG-EBELP,
        ZUONR LIKE BSEG-ZUONR,
      END OF IT_BSEG_KORREKTUR.

DATA: BEGIN OF IT_BSEG_ERSATZ OCCURS   0 ,
        BUKRS LIKE BSEG-BUKRS,
        BELNR LIKE BSEG-BELNR,
        GJAHR LIKE BSEG-GJAHR,
        BUZEI LIKE BSEG-BUZEI,
        BUZID LIKE BSEG-BUZID,
        AUGDT LIKE BSEG-AUGDT,
        AUGCP LIKE BSEG-AUGCP,
        AUGBL LIKE BSEG-AUGBL,
        SHKZG LIKE BSEG-SHKZG,
        DMBTR LIKE BSEG-DMBTR,
        KTOSL LIKE BSEG-KTOSL,
        HKONT LIKE BSEG-HKONT,
        EBELN LIKE BSEG-EBELN,
        EBELP LIKE BSEG-EBELP,
      END OF IT_BSEG_ERSATZ.

* fuer FORM PRUEF_AUSGL_MANUELL.
DATA: BEGIN OF IT_BSEG_AUGBL OCCURS 0,
BUKRS LIKE BSEG-BUKRS,
AUGBL LIKE BSEG-AUGBL,
DMBTR LIKE BSEG-DMBTR,
END OF IT_BSEG_AUGBL.

DATA: BEGIN OF IT_FALSCH_AUGBL OCCURS 0,
      BUKRS LIKE BSEG-BUKRS,
      GJAHR LIKE BSEG-GJAHR,
      AUGBL LIKE BSEG-AUGBL,
      DMBTR LIKE BSEG-DMBTR,
      EBELN LIKE EKBE-EBELN,
      EBELP LIKE EKBE-EBELP,
      END OF IT_FALSCH_AUGBL.

DATA: BEGIN OF IT_WE_RE_MENGE OCCURS 0,
      BUKRS LIKE BSEG-BUKRS,
      EBELN LIKE EKBE-EBELN,
      EBELP LIKE EKBE-EBELP,
      SALDO LIKE EKBE-DMBTR,
      KTOSL LIKE BSEG-KTOSL,
      END OF IT_WE_RE_MENGE.


DATA: AWTYP LIKE BKPF-AWTYP,
      AWKEY LIKE BKPF-AWKEY,
      AWSYS LIKE BKPF-AWSYS.

DATA: ANZAHL LIKE SY-TFILL.
DATA: ZAEHLER LIKE SY-TFILL.
DATA:  KZ_USEREXIT_WRX TYPE C.

DATA: BEGIN OF IT_PROBLEM OCCURS 50,
  EBELN LIKE EKBE-EBELN,
  EBELP LIKE EKBE-EBELP,
  TEXT1(70) TYPE C,
  TEXT2(10) TYPE C,
  TEXT3(10) TYPE C,
END OF IT_PROBLEM.

DATA: BEGIN OF IT_MERKE_KVSL2_SPACE OCCURS 50,
 EBELN LIKE EKBE-EBELN,
 EBELP LIKE EKBE-EBELP,
 BUKRS LIKE T001-BUKRS,
 KNUMV LIKE EKKO-KNUMV,
 STUNR LIKE EKBNK-STUNR,
END OF IT_MERKE_KVSL2_SPACE.

*-------------------------------------------*
**** begin of ALE
*DATA: BEGIN OF t_ale_accounts OCCURS 50,   " Alle ALE-Konten
*        bukrs LIKE skb1-bukrs,
*        saknr LIKE skb1-saknr,
*      END OF t_ale_accounts.
*DATA: x_ale_aktiv LIKE boole.
*DATA: ale_account LIKE boole.
**** End of ALE

*---------------------------------------------------------------------*
*---------------------------------------------------------------------*
*---------------------------------------------------------------------*

************ Hauptprogram***********************************************

DATA: BEGIN OF IT_EWUMMFI OCCURS 10,
      BUKRS LIKE EWUMMFI-BUKRS,
      HKONT LIKE EWUMMFI-HKONT,
      ZUONR LIKE EWUMMFI-ZUONR,
      REPID LIKE EWUMMFI-REPID,
      EBELN LIKE EKKO-EBELN,
      EBELP LIKE EKPO-EBELP,
      BELNR LIKE EWUMMFI-BELNR,
      VALUE LIKE EWUMMFI-VALUE,
      KTOSL LIKE EWUMMFI-KTOSL,
    END OF IT_EWUMMFI.

DATA: T_EKBE(4) TYPE C  VALUE 'EKBE'.
DATA: T_EKBZ(4) TYPE C  VALUE 'EKBZ'.
DATA: T_BSEGOFFEN(18) TYPE C  VALUE 'BSEG (open items) '.
DATA: T_BSEGGESAMT(17) TYPE C  VALUE 'BSEG (all items) '.
DATA: INDEX_DIFF_SALDO_GESAMT TYPE I.
DATA: ACCOUNT_CHANGED TYPE C.          "falls konto ge ndert
DATA: EBELN_OUTPUT TYPE C.
DATA: KTOSL_SPACE TYPE C.            "falls beleg von r/2 ist bseg-ktosl
                                       " space => bseg nicht gefunden.
SELECT-OPTIONS:
SO_BUKRS FOR T001-BUKRS,               " obligatory
SO_EBELN FOR EKKO-EBELN,
SO_EBELP FOR EKBE-EBELP.

* wenn nur eintraege aus ewummfi gelesen werden sollen:
PARAMETERS: I_AUTO LIKE AM07M-XSELK.
PARAMETERS: I_REPID LIKE EWUMMFI-REPID.
PARAMETERS: I_PAKET LIKE EWUMMFI-PAKET.
PARAMETERS: I_BUKRS  LIKE EWUMMFI-BUKRS.

* DETAILSICHT:
*um alle belege anzuzeigen, wenn Diff. gefunden => detailsicht.
PARAMETERS: I_DETAIL LIKE AM07M-XSELK.                      "

* wenn aus perf.gruenden die bsis gar nicht gelesen werden soll,
* da kunde schon immer sortierschluessel ungleich 14 verwendet:
* oder: wenn alle belege angezeigt werden sollen, obwohl keine
* diff. gefunden.
PARAMETERS: ONLYBSEG LIKE AM07M-XSELK.


*wenn ewumfpst schon gelaufen, daher keine diff. zw. bsis und ekbe:
PARAMETERS: I_POST LIKE AM07M-XSELK.


*wenn die falsch ausgeglichenen Belege extra ausgegeben werden sollen.
PARAMETERS: I_AUGBL LIKE AM07M-XSELK.

* wenn keine diff. zwischen ekbe und bsis da ist, aber die bseg
* auch angezeigt werden soll.
PARAMETERS: I_DIFF LIKE AM07M-XSELK.

* wenn zuordnungsnummer korrigiert werden soll:
*PARAMETERS: I_BSISC  LIKE AM07M-XSELK.

*wenn ausnahmetabelle gef llt werden soll:
*parameters: p_except     like am07m-xselk.                 "note 159770
*parameters: p_exclea     like am07m-xselk.                 "note 159770
*parameters: p_notexc     like am07m-xselk.                 "note 159770
*tables: zausnekpo.                                         "note 159770
*data: begin of it_zausnekpo occurs 0.                      "note 159770
*        include structure zausnekpo.                       "note 159770
*data: end of it_zausnekpo.                                 "note 159770
*data: no_check_it_zausnekpo type c.                        "note 159770

AT SELECTION-SCREEN.

  PERFORM EINGABE_PRUEFEN.

START-OF-SELECTION.
  PERFORM ORG_TABELLEN_LESEN.
  PERFORM PRUEF_USEREXIT.
  PERFORM EKBE_EKBZ_SALDO_BERECHNEN.
  IF ONLYBSEG NE 'X'.
    PERFORM WERE_SALDO_BERECHNEN.
    PERFORM BZK_SALDO_BERECHNEN.
  ENDIF.
  PERFORM SALDO_VERGLEICHEN.
  PERFORM SALDO_BSEG_PRUEFEN.
  PERFORM GJAHR_AUGBL_HOLEN.
  PERFORM AUSGABE.


************************************************************************
********************** Formroutine *************************************

  INCLUDE EWUMMSTI.

*&      Form  CALCULATE_WERE_SALDO
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CALCULATE_EKBE_SALDO USING P_BUKRS.

  READ TABLE XEKBES WITH KEY ZEKKN = SPACE.
  LINEREAD_EKBE = LINEREAD_EKBE + 1.
  ZUONR = SPACE.
  PERFORM ZUORDNUNGSNUMMER_AUFBAUEN USING T_EKPO-EBELN
                                          T_EKPO-EBELP
                                    CHANGING ZUONR.

  EKBE_SALDO-ZUONR  = ZUONR.
  EKBE_SALDO-BUKRS  = P_BUKRS.
  EKBE_SALDO-HWERT  = XEKBES-AREWR - XEKBES-WEWRT.
  EKBE_SALDO-MENGE  = XEKBES-REMNG - XEKBES-WEMNG.
* soll/haben kennzeichnen
  IF EKBE_SALDO-HWERT > 0.
    EKBE_SALDO-SHKZG  = 'S'.
  ELSEIF EKBE_SALDO-HWERT < 0.
    EKBE_SALDO-SHKZG  = 'H'.
  ENDIF.

* WE/RE Konto ermitteln
  PERFORM HKONT_ERMITTELN USING  WRX
                                 T_EKPO-WERKS
                                 T_EKPO-MATNR
                                 T_EKPO-BWTAR
                                 P_BUKRS
                                 T_EKPO-EBELN
                                 T_EKPO-EBELP
                          CHANGING HKONT.
    EKBE_SALDO-HKONT = HKONT.
    EKBE_SALDO-KTOSL = WRX.
    EKBE_SALDO-EBELN = T_EKPO-EBELN.
    EKBE_SALDO-EBELP = T_EKPO-EBELP.
    EKBE_SALDO-WEBRE = T_EKPO-WEBRE.

* falls die wemng = remng MUSS  wewrt = rwwrt.
    IF ( EKBE_SALDO-MENGE = 0 ) AND ( EKBE_SALDO-HWERT NE 0 ).
      PERFORM PRUEF_MENGENSALDO USING 'EKBE'
                                       EKBE_SALDO-HWERT.
    ENDIF.

*ALE:  PERFORM check_ale_account USING p_bukrs hkont ale_account.
*ALE:  CHECK ale_account IS INITIAL.

    COLLECT EKBE_SALDO.

    WERE_SALDO-BUKRS = EKBE_SALDO-BUKRS.
    WERE_SALDO-HKONT = EKBE_SALDO-HKONT.
    WERE_SALDO-ZUONR = EKBE_SALDO-ZUONR.
*   were_saldo-ktosl = wrx.
    COLLECT WERE_SALDO.

ENDFORM.                               " CALCULATE_WERE_SALDO

*&---------------------------------------------------------------------*
*&      Form  HKONT_ERMITTELN
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM HKONT_ERMITTELN USING P_KTOSL
                           P_WERKS
                           P_MATNR
                           P_BWTAR
                           P_BUKRS
                           P_EBELN
                           P_EBELP
                      CHANGING HKONT.

*        PARAMETER F R MR_ACCOUNT_ASSIGMENT BESORGEN

*kontenplan
  IF P_BUKRS NE H_BUKRS.
    CALL FUNCTION 'FI_COMPANY_CODE_DATA'
         EXPORTING
              I_BUKRS = P_BUKRS
         IMPORTING
              E_T001  = T001.
    H_BUKRS = P_BUKRS.
  ENDIF.

*bewertung_modif : aus der t001k mit bwkey
  CLEAR T001W. CLEAR T001K.
  SELECT SINGLE  BWKEY INTO T001W-BWKEY
         FROM T001W
         WHERE WERKS = P_WERKS.
  SELECT SINGLE BWMOD INTO T001K-BWMOD
         FROM T001K
         WHERE BWKEY = T001W-BWKEY.


*bewertungsklasse: aus mbew
  CLEAR MBEW.
  IF P_MATNR NE SPACE.
    SELECT SINGLE BKLAS INTO MBEW-BKLAS
           FROM MBEW
           WHERE MATNR = P_MATNR
           AND   BWKEY = T001W-BWKEY
           AND   BWTAR = P_BWTAR.
  ENDIF.
*soll_haben_kennzeichen : unwichtig, immer s
  CLEAR WRXMOD.
  MOVE P_EBELN TO WRXMOD-EBELN.
  MOVE P_EBELP TO WRXMOD-EBELP.
  IF KZ_USEREXIT_WRX NE 'X'.
    CALL FUNCTION 'MR_ACCOUNT_ASSIGNMENT'
         EXPORTING
              KONTENPLAN             = T001-KTOPL
              VORGANGSSCHLUESSEL     = P_KTOSL
              BEWERTUNG_MODIF        = T001K-BWMOD
*                konto_modif            = ydm08r-komok
              BEWERTUNGSKLASSE       = MBEW-BKLAS
              SOLL_HABEN_KENNZEICHEN = 'S'
         IMPORTING
              KONTO                  = HKONT
         EXCEPTIONS
              NOT_FOUND_T030         = 1
              NOT_FOUND_T030R        = 2
              NOT_FOUND_T030B        = 3
              NOT_FOUND_T030S        = 4.

    IF SY-SUBRC NE 0.
    PERFORM IT_PROBLEM_FILL USING P_EBELN
                                  P_EBELP
                              'Account not found for ktosl/bklas:'
                                  P_KTOSL
                                  MBEW-BKLAS.

      RESULT = 'W'.
    ENDIF.
  ELSEIF KZ_USEREXIT_WRX EQ 'X'.
    CALL FUNCTION 'MR_ACCOUNT_ASSIGNMENT'
         EXPORTING
              KONTENPLAN             = T001-KTOPL
              VORGANGSSCHLUESSEL     = P_KTOSL
              BEWERTUNG_MODIF        = T001K-BWMOD
*                konto_modif            = ydm08r-komok
              BEWERTUNGSKLASSE       = MBEW-BKLAS
              SOLL_HABEN_KENNZEICHEN = 'S'
              I_WRXMOD               = WRXMOD
         IMPORTING
              KONTO                  = HKONT
         EXCEPTIONS
              NOT_FOUND_T030         = 1
              NOT_FOUND_T030R        = 2
              NOT_FOUND_T030B        = 3
              NOT_FOUND_T030S        = 4.

    IF SY-SUBRC NE 0.
    PERFORM IT_PROBLEM_FILL USING P_EBELN
                                  P_EBELP
                                  'Account not found for ktosl/bklas:'
                                  P_KTOSL
                                  MBEW-BKLAS.

      RESULT = 'W'.
    ENDIF.

  ENDIF.
ENDFORM.                               " HKONT_ERMITTELN
*&---------------------------------------------------------------------*
*&      Form  TABELLEN_LESEN
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM ORG_TABELLEN_LESEN.


* Bewertungskreise lesen
  LOOP AT T_BUKRS.
    SELECT * FROM  T001K INTO CORRESPONDING FIELDS OF T_T001K
          WHERE BUKRS = T_BUKRS-BUKRS.
      APPEND T_T001K.
    ENDSELECT.
  ENDLOOP.

*Werke lesen
  LOOP AT T_T001K.
    SELECT * FROM  T001W INTO CORRESPONDING FIELDS OF T_T001W
                         WHERE  BWKEY  = T_T001K-BWKEY.
      APPEND T_T001W.
    ENDSELECT.
  ENDLOOP.

ENDFORM.                               " TABELLEN_LESEN
*&---------------------------------------------------------------------*
*&      Form  INIT_DATA
*&---------------------------------------------------------------------*
*       text                                                           *

*&---------------------------------------------------------------------*
*&      Form  ekbe_ekbz_saldo_berechnen.
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EKBE_EKBZ_SALDO_BERECHNEN.


  CLEAR XEKBE_2. CLEAR XEKBZ_2. REFRESH XEKBE_2. REFRESH XEKBZ_2.
* Nur Eintr ge aus Tabelle EWUMMFI sollen gepr ft werden:
  IF NOT I_AUTO IS INITIAL.
    PERFORM XEKKO_AUS_EWUMMFI_FUELLEN.
  ELSE.
    SELECT  MANDT EBELN BUKRS STAKO KNUMV
              FROM EKKO
              INTO CORRESPONDING FIELDS OF TABLE XEKKO
              WHERE BUKRS IN SO_BUKRS
              AND EBELN IN SO_EBELN
              AND  BSTYP IN (BSTYP-LFPL, BSTYP-BEST)
              ORDER BY PRIMARY KEY.
  ENDIF.

  LOOP AT XEKKO.
    ADD 1  TO LINEREAD_EKKO.
*     Bestellpositionen
    IF NOT I_AUTO IS INITIAL.
      SELECT  EBELN EBELP WEBRE BUKRS WERKS MATNR BWTAR MEPRF
             FROM EKPO
             INTO CORRESPONDING FIELDS OF TABLE T_EKPO
             WHERE EBELN = XEKKO-EBELN
             AND WEPOS = 'X'
             AND REPOS = 'X'
             AND WEUNB = SPACE.
    ELSE.
      SELECT  EBELN EBELP WEBRE BUKRS WERKS MATNR BWTAR MEPRF
           FROM EKPO
           INTO CORRESPONDING FIELDS OF TABLE T_EKPO
           WHERE EBELN = XEKKO-EBELN
           AND EBELP IN SO_EBELP
           AND WEPOS = 'X'
           AND REPOS = 'X'
           AND WEUNB = SPACE.
    ENDIF.

    LOOP AT T_EKPO.
      PERFORM CLEAR_TABLES.
      PERFORM EKBE_EKBZ_EINLESEN.
      CALL FUNCTION 'ME_READ_HISTORY'
           EXPORTING
                EBELN  = T_EKPO-EBELN
                EBELP  = T_EKPO-EBELP
                WEBRE  = T_EKPO-WEBRE
           TABLES
                XEKBE  = XEKBE
                XEKBES = XEKBES
                XEKBEZ = XEKBEZ
                XEKBNK = XEKBNK
                XEKBZ  = XEKBZ
           EXCEPTIONS
                OTHERS = 1.
      IF SY-SUBRC EQ 0.
*       Bestellpositionen
        DESCRIBE TABLE XEKBES LINES SY-TFILL.
        IF SY-TFILL NE 0.
          PERFORM CALCULATE_EKBE_SALDO USING T_EKPO-BUKRS.
        ENDIF.
*       Bezugsnebenkosten
        DESCRIBE TABLE XEKBNK LINES SY-TFILL.
        IF SY-TFILL NE 0.
          PERFORM GET_KVSL2.
          PERFORM CALCULATE_EKBZ_SALDO USING T_EKPO-BUKRS.
        ENDIF.
      ELSE.
        PERFORM APPEND_MSG USING '2' '' SY-MSGTY SY-MSGID SY-MSGNO
                              SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
        RESULT = 'E'.
        PERFORM FINISH_PROGRAM USING RESULT UPDA.
*         leave program.
        PERFORM INFO_ZU_LEAVE_PROGRAM.                      "as
      ENDIF.
    ENDLOOP.


  ENDLOOP.
  IF LINEREAD_EKKO EQ 0.
    PERFORM APPEND_MSG USING '1' '' 'I' 'ME' '260' '' '' '' '' .
    RESULT = ' '.
    UPDA = 'X'.
    PERFORM FINISH_PROGRAM USING RESULT UPDA.
*    leave program.
    PERFORM INFO_ZU_LEAVE_PROGRAM.
  ENDIF.

  CLEAR XEKKO. REFRESH XEKKO.
  CLEAR T_EKPO. REFRESH T_EKPO.

ENDFORM.                               " SALDO_BERECHNEN

*&---------------------------------------------------------------------*
*&      Form  ADD_MSG_VARIABLES
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM ADD_MSG_VARIABLES USING
                   P_LEVEL  LIKE SPROT_U-LEVEL
                   P_NEWOBJ LIKE SPROT_U-NEWOBJ
                   P_MSGTY  LIKE SY-MSGTY
                   P_MSGID  LIKE SY-MSGID
                   P_MSGNO  LIKE SY-MSGNO
                   P_MSGV1
                   P_MSGV2
                   P_MSGV3
                   P_MSGV4 .

  DATA: L_MSGV1 LIKE SY-MSGV1,
        L_MSGV2 LIKE SY-MSGV2,
        L_MSGV3 LIKE SY-MSGV3,
        L_MSGV4 LIKE SY-MSGV4.

  L_MSGV1 = P_MSGV1.
  L_MSGV2 = P_MSGV2.
  L_MSGV3 = P_MSGV3.
  L_MSGV4 = P_MSGV4.

  CALL FUNCTION 'EWU_PROTOCOL_APPEND'
       EXPORTING
            LEVEL  = P_LEVEL
            MSGTY  = P_MSGTY
            LANGU  = SY-LANGU
            MSGID  = P_MSGID
            MSGNO  = P_MSGNO
            NEWOBJ = P_NEWOBJ
            MSGV1  = L_MSGV1
            MSGV2  = L_MSGV2
            MSGV3  = L_MSGV3
            MSGV4  = L_MSGV4
       EXCEPTIONS
            OTHERS = 1.

ENDFORM.                               " ADD_MSG_VARIABLES

*&---------------------------------------------------------------------*
*&      Form  WERE_SALDO_BERECHNEN
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM WERE_SALDO_BERECHNEN.

  CALL FUNCTION 'FI_EWU_WERE_BALANCE'
       TABLES
            I_BALANCE_WERE    = WERE_SALDO
       EXCEPTIONS
            ACCOUNT_NOT_FOUND = 1
            OTHERS            = 2.
  IF SY-SUBRC <> 0.
    PERFORM APPEND_MSG USING '2' '' SY-MSGTY SY-MSGID SY-MSGNO
                          SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    RESULT = 'E'.
    PERFORM FINISH_PROGRAM USING RESULT UPDA.
*    leave program.
    PERFORM INFO_ZU_LEAVE_PROGRAM.
  ENDIF.

ENDFORM.                               " WERE_SALDO_BERECHNEN

*&---------------------------------------------------------------------*
*&      Form  SALDO_VERGLEICHEN
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM SALDO_VERGLEICHEN.


*  select * from zausnekpo into corresponding fields        "note 159770
*         of table it_zausnekpo.                            "note 159770
*  if not sy-subrc is initial.                              "note 159770
*    no_check_it_zausnekpo = 'X'.                           "note 159770
*  endif.                                                   "note 159770

  CHECK RESULT NE 'E'.

  CLEAR P_COUNT_DIFF_SALDO_EKBE.
  CLEAR P_COUNT_DIFF_SALDO_EKBZ.

  SORT WERE_SALDO BY ZUONR HKONT BUKRS.
  SORT EKBE_SALDO BY BUKRS HKONT EBELN EBELP.
  SORT EKBZ_SALDO BY BUKRS HKONT EBELN EBELP.
  LOOP AT EKBE_SALDO.
    IF I_DIFF NE SPACE.
*     es wird die Differenz = 99999999 gesetzt, obwohl die Diff 0 ist.
*     dies bewirkt, da  die BSEG zus tzlich ausgegeben wird.
      CLEAR DIFF_SALDO.
      DIFF_SALDO-VALUE = 99999999.
    ELSEIF ONLYBSEG NE SPACE.
      CLEAR DIFF_SALDO.
      DIFF_SALDO-VALUE = 0 - EKBE_SALDO-HWERT.
    ELSE.
      CLEAR WERE_SALDO.
      CLEAR DIFF_SALDO.
      READ TABLE WERE_SALDO WITH KEY ZUONR = EKBE_SALDO-ZUONR
                             HKONT = EKBE_SALDO-HKONT
                             BUKRS = EKBE_SALDO-BUKRS
                             BINARY SEARCH.
      IF SY-SUBRC EQ 0.
        DIFF_SALDO-VALUE = WERE_SALDO-DMBTR - EKBE_SALDO-HWERT.
        IF NOT I_POST IS INITIAL.
          PERFORM NACH_EWUMFPST_LAUF USING T_EKBE.
        ENDIF.
      ELSE.
        IF EKBE_SALDO-HWERT NE 0.
          DIFF_SALDO-VALUE = 0 - EKBE_SALDO-HWERT.
        ENDIF.
      ENDIF.
    ENDIF.
    IF DIFF_SALDO-VALUE < 0.
      DIFF_SALDO-SHKZG = 'S'.
      DIFF_SALDO-BUKRS = EKBE_SALDO-BUKRS.
      DIFF_SALDO-CURTP = '10'.
*      DIFF_SALDO-WAERS = T_BUKRS-HWAER.
      DIFF_SALDO-HKONT = EKBE_SALDO-HKONT.
      DIFF_SALDO-KOART = KOART-S.
      DIFF_SALDO-KTOSL = EKBE_SALDO-KTOSL.
      DIFF_SALDO-EBELN = EKBE_SALDO-EBELN.
      DIFF_SALDO-EBELP = EKBE_SALDO-EBELP.
      DIFF_SALDO-ZUONR = EKBE_SALDO-ZUONR.
      DIFF_SALDO-MENGE = EKBE_SALDO-MENGE.
      DIFF_SALDO-HWERT = EKBE_SALDO-HWERT.
      DIFF_SALDO-DMBTR = WERE_SALDO-DMBTR.
      DIFF_SALDO-REPID = SY-REPID.
      DIFF_SALDO-PAKET = PAKET.
      PERFORM DIFF_SALDO_GESAMT_FUELLEN USING ' ' T_EKBE.
      APPEND DIFF_SALDO.
      ADD 1 TO P_COUNT_DIFF_SALDO_EKBE.
    ELSEIF DIFF_SALDO-VALUE > 0.
      DIFF_SALDO-SHKZG = 'H'.
*      READ TABLE T_BUKRS WITH KEY BUKRS = EKBE_SALDO-BUKRS.
      DIFF_SALDO-BUKRS = EKBE_SALDO-BUKRS.
      DIFF_SALDO-CURTP = '10'.
*      DIFF_SALDO-WAERS = T_BUKRS-HWAER.
      DIFF_SALDO-HKONT = EKBE_SALDO-HKONT.
      DIFF_SALDO-KOART = KOART-S.
      DIFF_SALDO-KTOSL = EKBE_SALDO-KTOSL.
      DIFF_SALDO-EBELN = EKBE_SALDO-EBELN.
      DIFF_SALDO-EBELP = EKBE_SALDO-EBELP.
      DIFF_SALDO-ZUONR = EKBE_SALDO-ZUONR.
      DIFF_SALDO-MENGE = EKBE_SALDO-MENGE.
      DIFF_SALDO-HWERT = EKBE_SALDO-HWERT.
      DIFF_SALDO-DMBTR = WERE_SALDO-DMBTR.
      DIFF_SALDO-REPID = SY-REPID.
      DIFF_SALDO-PAKET = PAKET.
      APPEND DIFF_SALDO.
      PERFORM DIFF_SALDO_GESAMT_FUELLEN USING ' ' T_EKBE.
      ADD 1 TO P_COUNT_DIFF_SALDO_EKBE.
    ENDIF.

  ENDLOOP.

  SORT BZK_SALDO BY ZUONR HKONT BUKRS.

  LOOP AT EKBZ_SALDO.
    IF I_DIFF NE SPACE.
*     es wird die Differenz = 99999999 gesetzt, obwohl die Diff 0 ist.
*     dies bewirkt, da  die BSEG zus tzlich ausgegeben wird.
      CLEAR DIFF_SALDO.
      DIFF_SALDO-VALUE = 99999999.
    ELSEIF ONLYBSEG NE SPACE.          "perf
      CLEAR DIFF_SALDO.                "perf
      DIFF_SALDO-VALUE = 0 - EKBZ_SALDO-HWERT.                    "perf
    ELSE.
      CLEAR BZK_SALDO.
      CLEAR DIFF_SALDO.
      READ TABLE BZK_SALDO WITH KEY ZUONR = EKBZ_SALDO-ZUONR
                             HKONT = EKBZ_SALDO-HKONT
                             BUKRS = EKBZ_SALDO-BUKRS
                             BINARY SEARCH.
      IF SY-SUBRC EQ 0.
        DIFF_SALDO-VALUE = BZK_SALDO-DMBTR - EKBZ_SALDO-HWERT.
*      DIFF_SALDO-KVSL2 = EKBZ_SALDO-KVSL2.
        IF NOT I_POST IS INITIAL.
          PERFORM NACH_EWUMFPST_LAUF USING T_EKBZ.
        ENDIF.
      ELSE.
        IF EKBZ_SALDO-HWERT NE 0.
          DIFF_SALDO-VALUE = 0 - EKBZ_SALDO-HWERT.
        ENDIF.
      ENDIF.


    ENDIF.
    IF DIFF_SALDO-VALUE < 0.
      DIFF_SALDO-SHKZG = 'S'.
      DIFF_SALDO-BUKRS = EKBZ_SALDO-BUKRS.
      DIFF_SALDO-CURTP = '10'.
      DIFF_SALDO-HKONT = EKBZ_SALDO-HKONT.
      DIFF_SALDO-KOART = KOART-S.
      DIFF_SALDO-KTOSL = EKBZ_SALDO-KTOSL.
      DIFF_SALDO-EBELN = EKBZ_SALDO-EBELN.
      DIFF_SALDO-EBELP = EKBZ_SALDO-EBELP.
      DIFF_SALDO-ZUONR = EKBZ_SALDO-ZUONR.
      DIFF_SALDO-MENGE = EKBZ_SALDO-MENGE.
      DIFF_SALDO-HWERT = EKBZ_SALDO-HWERT.
      DIFF_SALDO-DMBTR = BZK_SALDO-DMBTR.
      DIFF_SALDO-REPID = SY-REPID.
      DIFF_SALDO-PAKET = PAKET.
      PERFORM DIFF_SALDO_GESAMT_FUELLEN USING ' ' T_EKBZ.
      APPEND DIFF_SALDO.
      ADD 1 TO P_COUNT_DIFF_SALDO_EKBZ.
    ELSEIF DIFF_SALDO-VALUE > 0.
      DIFF_SALDO-SHKZG = 'H'.
      DIFF_SALDO-BUKRS = EKBZ_SALDO-BUKRS.
      DIFF_SALDO-CURTP = '10'.
      DIFF_SALDO-HKONT = EKBZ_SALDO-HKONT.
      DIFF_SALDO-KOART = KOART-S.
      DIFF_SALDO-KTOSL = EKBZ_SALDO-KTOSL.
      DIFF_SALDO-EBELN = EKBZ_SALDO-EBELN.
      DIFF_SALDO-EBELP = EKBZ_SALDO-EBELP.
      DIFF_SALDO-ZUONR = EKBZ_SALDO-ZUONR.
      DIFF_SALDO-MENGE = EKBZ_SALDO-MENGE.
      DIFF_SALDO-HWERT = EKBZ_SALDO-HWERT.
      DIFF_SALDO-DMBTR = BZK_SALDO-DMBTR.
      DIFF_SALDO-REPID = SY-REPID.
      DIFF_SALDO-PAKET = PAKET.
      PERFORM DIFF_SALDO_GESAMT_FUELLEN USING ' ' T_EKBZ.
      APPEND DIFF_SALDO.
      ADD 1 TO P_COUNT_DIFF_SALDO_EKBZ.
    ENDIF.
  ENDLOOP.

  SORT  DIFF_SALDO_GESAMT BY EBELN EBELP HKONT BUKRS KTOSL.

*  if p_notexc ne space.                                    "note 159770
*    loop at diff_saldo.                                    "note 159770
*      read table it_zausnekpo with key                     "note 159770
*          ebeln = diff_saldo-ebeln                         "note 159770
*          ebelp = diff_saldo-ebelp.                        "note 159770
*      if  sy-subrc is initial.                             "note 159770
*        message s010(ad) with                              "note 159770
*        'Entry in table ZAUSNEKPO => purchase order '      "note 159770
*         diff_saldo-ebeln  diff_saldo-ebelp                "note 159770
*         ' will not be checked.'.                          "note 159770
*        write: /                                           "note 159770
*        'Entry in table ZAUSNEKPO => purchase order ',     "note 159770
*         diff_saldo-ebeln,  diff_saldo-ebelp,              "note 159770
*         ' will not be checked.'.                          "note 159770
*        perform fill_line using '1' '' 'AD' '010' ''       "note 159770
*                  sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.     "note 159770
*        delete diff_saldo.                                 "note 159770
*        delete diff_saldo_gesamt                           "note 159770
*                  where ebeln = diff_saldo-ebeln           "note 159770
*                   and  ebelp = diff_saldo-ebelp           "note 159770
*                   and  hkont = diff_saldo-hkont.          "note 159770
*      endif.                                               "note 159770
*    endloop.                                               "note 159770
*  endif.                                                   "note 159770

ENDFORM.                               " SALDO_VERGLEICHEN
*&---------------------------------------------------------------------*
*&      Form  EKBE_KORREGIEREN
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EKBE_EKBZ_KORREGIEREN.

  CHECK RESULT NE 'E'.

  CLEAR: BUZEI, BETRAG.

  SORT EKBE_KORR BY EBELN EBELP.
  SORT EKBZ_KORR BY EBELN EBELP.

  LOOP AT POS_KORR.

*   Bestellentwicklung korrigieren
    READ TABLE EKBE_KORR WITH KEY EBELN = POS_KORR-EBELN
                              EBELP = POS_KORR-EBELP.
    IF SY-SUBRC EQ 0.
      CALL FUNCTION 'ME_READ_HISTORY'
           EXPORTING
                EBELN  = EKBE_KORR-EBELN
                EBELP  = EKBE_KORR-EBELP
                WEBRE  = EKBE_KORR-WEBRE
           TABLES
                XEKBE  = XEKBE
                XEKBES = XEKBES
                XEKBEZ = XEKBEZ
                XEKBNK = XEKBNK
                XEKBZ  = XEKBZ
           EXCEPTIONS
                OTHERS = 1.
      IF SY-SUBRC EQ 0.
        PERFORM EKBE_KORREGIEREN.
*     auch Bezugsnebenkosten korregieren.
        READ TABLE EKBZ_KORR WITH KEY EBELN = POS_KORR-EBELN
                                       EBELP = POS_KORR-EBELP.
        IF SY-SUBRC EQ 0.
          PERFORM EKBZ_KORREGIEREN.
        ENDIF.
      ELSE.
        PERFORM APPEND_MSG USING '2' '' SY-MSGTY SY-MSGID SY-MSGNO
                              SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
        RESULT = 'E'.
        PERFORM FINISH_PROGRAM USING RESULT UPDA.
*        leave program.
        PERFORM INFO_ZU_LEAVE_PROGRAM.
      ENDIF.
    ELSE.
*   nur Bezugsnebenkosten korregieren.
      READ TABLE EKBZ_KORR WITH KEY EBELN = POS_KORR-EBELN
                                EBELP = POS_KORR-EBELP.

      CALL FUNCTION 'ME_READ_HISTORY'
           EXPORTING
                EBELN  = POS_KORR-EBELN
                EBELP  = POS_KORR-EBELP
                WEBRE  = POS_KORR-WEBRE
           TABLES
                XEKBE  = XEKBE
                XEKBES = XEKBES
                XEKBEZ = XEKBEZ
                XEKBNK = XEKBNK
                XEKBZ  = XEKBZ
           EXCEPTIONS
                OTHERS = 1.
      IF SY-SUBRC EQ 0.
        PERFORM EKBZ_KORREGIEREN.
      ELSE.
        PERFORM APPEND_MSG USING '2' '' SY-MSGTY SY-MSGID SY-MSGNO
                              SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
        RESULT = 'E'.
        PERFORM FINISH_PROGRAM USING RESULT UPDA.
*        leave program.
        PERFORM INFO_ZU_LEAVE_PROGRAM.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDFORM.                               " EKBE_KORREGIEREN

*&---------------------------------------------------------------------*
*&      Form  CALCULATE_EKBZ_SALDO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CALCULATE_EKBZ_SALDO USING P_BUKRS.


  LOOP AT XEKBNK.
    LINEREAD_EKBZ = LINEREAD_EKBZ + 1.
    CHECK NOT XEKBNK-KVSL2 IS INITIAL.
    ZUONR = SPACE.
    PERFORM ZUORDNUNGSNUMMER_AUFBAUEN USING T_EKPO-EBELN
                                            T_EKPO-EBELP
                                            CHANGING ZUONR.
    EKBZ_SALDO-ZUONR  = ZUONR.
    EKBZ_SALDO-BUKRS  = P_BUKRS.
    EKBZ_SALDO-HWERT  = XEKBNK-FRAWE - XEKBNK-FRWWR.
    EKBZ_SALDO-MENGE  = XEKBNK-FRRMG - XEKBNK-FRWMG.

* FRX Konto ermitteln
    PERFORM HKONT_ERMITTELN  USING XEKBNK-KVSL2  "Kontoschl ssel/R ckst.
                             T_EKPO-WERKS
                             T_EKPO-MATNR
                             T_EKPO-BWTAR
                             T_EKPO-BUKRS
                             T_EKPO-EBELN
                             T_EKPO-EBELP
                             CHANGING HKONT.
    IF HKONT NE SPACE.
*ALE:  PERFORM check_ale_account USING p_bukrs hkont ale_account.
*ALE:  CHECK ale_account IS INITIAL.
      EKBZ_SALDO-HKONT = HKONT.
      EKBZ_SALDO-KTOSL = FRX.
      EKBZ_SALDO-EBELN = XEKBNK-EBELN.
      EKBZ_SALDO-EBELP = XEKBNK-EBELP.
* falls die wemng = remng MUSS  wewrt = rwwrt.
      IF ( EKBZ_SALDO-MENGE = 0 ) AND ( EKBZ_SALDO-HWERT NE 0 ).
        PERFORM PRUEF_MENGENSALDO USING 'EKBZ'
                                         EKBZ_SALDO-HWERT.
      ENDIF.
      COLLECT EKBZ_SALDO.
      BZK_SALDO-BUKRS = EKBZ_SALDO-BUKRS.
      BZK_SALDO-HKONT = EKBZ_SALDO-HKONT.
      BZK_SALDO-ZUONR = EKBZ_SALDO-ZUONR.
      BZK_SALDO-KTOSL = FRX.
      COLLECT BZK_SALDO.
    ENDIF.
  ENDLOOP.

* soll/haben kennzeichnen in der Tabelle ekbz_saldo eintragen.
  LOOP AT EKBZ_SALDO  WHERE EBELN = XEKBNK-EBELN
                       AND   EBELP = XEKBNK-EBELP.
    IF EKBZ_SALDO-HWERT >= 0.
      EKBZ_SALDO-SHKZG  = 'S'.
    ELSEIF EKBZ_SALDO-HWERT < 0.
      EKBZ_SALDO-SHKZG  = 'H'.
    ENDIF.
    MODIFY EKBZ_SALDO TRANSPORTING SHKZG.
  ENDLOOP.

ENDFORM.                               " CALCULATE_EKBZ_SALDO
*&---------------------------------------------------------------------*
*&      Form  bzk_saldo_BERECHNEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BZK_SALDO_BERECHNEN.

  CALL FUNCTION 'FI_EWU_WERE_BALANCE'
       TABLES
            I_BALANCE_WERE    = BZK_SALDO
       EXCEPTIONS
            ACCOUNT_NOT_FOUND = 1
            OTHERS            = 2.

  IF SY-SUBRC <> 0.
    PERFORM IT_PROBLEM_FILL USING ' '
                                  ' ' ' '
                        'ERROR in call function fi_ewu_were_balance'
                        'EWUMMPOA would stop here.'.
  ENDIF.

ENDFORM.                               " bzk_saldo_BERECHNEN
*&---------------------------------------------------------------------*
*&      Form  EKBE_KORREGIEREN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EKBE_KORREGIEREN.

  CLEAR:  BELNR, JAHR, BUZEI, VGABE, ZEKKN.

  BETRAG = 0.
*     Wareneingang korrigieren
  IF EKBE_KORR-SHKZG = 'S'.
    LOOP AT XEKBE WHERE EBELP = EKBE_KORR-EBELP
                  AND VGABE = '1'
                  AND BELNR NE SPACE.  "Keine Verdichtung selektieren
      DMBTR = ABS( XEKBE-DMBTR ).
      IF DMBTR >= BETRAG.
        ZEKKN = EKBE-ZEKKN.
        VGABE = XEKBE-VGABE.
        JAHR = XEKBE-GJAHR.
        BELNR = XEKBE-BELNR.
        BUZEI = XEKBE-BUZEI.
        BETRAG = DMBTR.
      ENDIF.
    ENDLOOP.
    IF SY-SUBRC EQ 0.
      SELECT SINGLE * FROM EKBE WHERE EBELN  = EKBE_KORR-EBELN
                                AND   EBELP  = EKBE_KORR-EBELP
                                AND   ZEKKN  = ZEKKN
                                AND   VGABE  = VGABE
                                AND   GJAHR  = JAHR
                                AND   BELNR  = BELNR
                                AND   BUZEI  = BUZEI.
      EKBE-DMBTR = EKBE-DMBTR + EKBE_KORR-DIFFE.
      IF TESTRUN EQ SPACE.
        MODIFY EKBE.
        ADD 1 TO LINEUPD_EKBE.
      ENDIF.
    ENDIF.
*     Rechnungen korregieren.
  ELSEIF EKBE_KORR-SHKZG = 'H'.
    LOOP AT XEKBE WHERE EBELP = EKBE_KORR-EBELP
                  AND    VGABE = '2'
                  AND BELNR NE SPACE.  "Keine Verdichtung selektieren
      DMBTR = ABS( XEKBE-DMBTR ).
      IF DMBTR >= BETRAG.
        ZEKKN = XEKBE-ZEKKN.
        VGABE = XEKBE-VGABE.
        JAHR = XEKBE-GJAHR.
        BELNR = XEKBE-BELNR.
        BUZEI = XEKBE-BUZEI.
        BETRAG = DMBTR.
      ENDIF.
    ENDLOOP.
    IF SY-SUBRC EQ 0.
      SELECT SINGLE * FROM EKBE WHERE EBELN  = EKBE_KORR-EBELN
                                AND   EBELP  = EKBE_KORR-EBELP
                                AND   ZEKKN  = ZEKKN
                                AND   VGABE  = VGABE
                                AND   GJAHR  = JAHR
                                AND   BELNR  = BELNR
                                AND   BUZEI  = BUZEI.
      EKBE-DMBTR = EKBE-DMBTR + EKBE_KORR-DIFFE.
      EKBE-AREWR = EKBE-AREWR + EKBE_KORR-DIFFE.
      IF TESTRUN EQ SPACE.
        MODIFY EKBE.
        ADD 1 TO LINEUPD_EKBE.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.                               " EKBE_KORREGIEREN

*&---------------------------------------------------------------------*
*&      Form  EKBZ_KORREGIEREN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EKBZ_KORREGIEREN.

  CLEAR:  BELNR, JAHR, BUZEI, VGABE, STUNR, ZAEHK.

  BETRAG = 0.
*     Wareneingang korrigieren
  IF EKBZ_KORR-SHKZG = 'S'.
    LOOP AT XEKBZ WHERE EBELP = POS_KORR-EBELP
                  AND VGABE = '1'.
      DMBTR = ABS( XEKBZ-DMBTR ).
      IF DMBTR >= BETRAG.
        STUNR = XEKBZ-STUNR.
        ZAEHK = XEKBZ-ZAEHK.
        VGABE = XEKBZ-VGABE.
        JAHR = XEKBZ-GJAHR.
        BELNR = XEKBZ-BELNR.
        BUZEI = XEKBZ-BUZEI.
        BETRAG = DMBTR.
      ENDIF.
    ENDLOOP.
    IF SY-SUBRC EQ 0.
      SELECT SINGLE * FROM EKBZ WHERE EBELN  = EKBZ_KORR-EBELN
                                AND   EBELP  = EKBZ_KORR-EBELP
                                AND   STUNR = STUNR
                                AND   STUNR = STUNR
                                AND   ZAEHK = ZAEHK
                                AND   ZAEHK = ZAEHK
                                AND   VGABE  = VGABE
                                AND   GJAHR  = JAHR
                                AND   BELNR  = BELNR
                                AND   BUZEI  = BUZEI.
      EKBZ-DMBTR = EKBZ-DMBTR + EKBZ_KORR-DIFFE.
      IF TESTRUN EQ SPACE.
        MODIFY EKBZ.
        ADD 1 TO LINEUPD_EKBZ.
      ENDIF.
    ENDIF.
*     Rechnungen korregieren.
  ELSEIF EKBZ_KORR-SHKZG = 'H'.
    LOOP AT XEKBZ WHERE EBELP = POS_KORR-EBELP
                  AND    VGABE = '2'.
      DMBTR = ABS( XEKBZ-DMBTR ).
      IF DMBTR >= BETRAG.
        STUNR = XEKBZ-STUNR.
        ZAEHK = XEKBZ-ZAEHK.
        VGABE = XEKBZ-VGABE.
        JAHR = XEKBZ-GJAHR.
        BELNR = XEKBZ-BELNR.
        BUZEI = XEKBZ-BUZEI.
        BETRAG = DMBTR.
      ENDIF.
    ENDLOOP.
    IF SY-SUBRC EQ 0.
      SELECT SINGLE * FROM EKBZ WHERE EBELN  = EKBZ_KORR-EBELN
                                AND   EBELP  = EKBZ_KORR-EBELP
                                AND   STUNR  = STUNR
                                AND   ZAEHK  = ZAEHK
                                AND   VGABE  = VGABE
                                AND   GJAHR  = JAHR
                                AND   BELNR  = BELNR
                                AND   BUZEI  = BUZEI.
      EKBZ-DMBTR = EKBZ-DMBTR + EKBZ_KORR-DIFFE.
      EKBZ-AREWR = EKBZ-AREWR + EKBZ_KORR-DIFFE.
      IF TESTRUN EQ SPACE.
        MODIFY EKBZ.
        ADD 1 TO LINEUPD_EKBZ.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.                               " EKBZ_KORREGIEREN
*&---------------------------------------------------------------------*
*&      Form  CLEAR_TABLES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CLEAR_TABLES.

  CLEAR XEKBE. REFRESH XEKBE.
  CLEAR XEKBES. REFRESH XEKBES.
  CLEAR XEKBEZ. REFRESH XEKBEZ.
  CLEAR XEKBNK. REFRESH XEKBNK.
  CLEAR XEKBZ. REFRESH XEKBZ.
  CLEAR XEKBE_2. CLEAR XEKBZ_2. REFRESH XEKBE_2. REFRESH XEKBZ_2.

  CLEAR COUNT_EKBE. CLEAR  COUNT_EKBZ. CLEAR COUNT_BSEG.
  CLEAR IT_BELEGE. REFRESH IT_BELEGE.
* fuer ZCHMMPOA :
  CLEAR EKBE_SALDO. CLEAR EKBE_KORR. CLEAR WERE_SALDO.
  CLEAR EBELN_OUTPUT.
  CLEAR EKBZ_SALDO. CLEAR EKBZ_KORR. CLEAR BZK_SALDO.
  CLEAR POS_KORR.



ENDFORM.                               " CLEAR_TABLES
*&---------------------------------------------------------------------*
*&      Form  GET_KVSL2
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GET_KVSL2.

  LOOP AT XEKBNK WHERE EBELN EQ T_EKPO-EBELN
                 AND   EBELP EQ T_EKPO-EBELP
                 AND   BEWTP NE 'C'.   "keine neutrale R ckstellungen

    IF XEKKO-STAKO NE SPACE OR T_EKPO-MEPRF EQ '5'.
* TKOMV f llen f r Lieferpl ne mit Stammkonditionen und
* auch bei neuer Preisfindung beim WE
      LOOP AT XEKBZ    WHERE EBELN EQ T_EKPO-EBELN
                  AND   EBELP EQ T_EKPO-EBELP
                  AND   STUNR EQ XEKBNK-STUNR
                  AND   ZAEHK EQ XEKBNK-ZAEHK
                  AND ( VGABE EQ '1' OR
                         VGABE EQ '6' ).
        READ TABLE XEKBE WITH KEY
                      EBELN       =  T_EKPO-EBELN
                      EBELP       =  T_EKPO-EBELP
                      VGABE       =  XEKBZ-VGABE
                      GJAHR       =  XEKBZ-GJAHR
                      BELNR       =  XEKBZ-BELNR
                      BUZEI       =  XEKBZ-BUZEI.
        CHECK SY-SUBRC EQ 0.
        CHECK XEKBE-KNUMV NE SPACE.
        SELECT SINGLE * FROM KONV WHERE KNUMV EQ XEKBE-KNUMV
                                  AND   KPOSN EQ XEKBE-BUZEI
                                  AND   STUNR EQ XEKBNK-STUNR
                                  AND   ZAEHK EQ XEKBNK-ZAEHK.
        IF SY-SUBRC EQ 0.
          XEKBNK-KVSL1 = KONV-KVSL1.
          XEKBNK-KVSL2 = KONV-KVSL2.
          MODIFY XEKBNK.
          EXIT.
        ENDIF.
      ENDLOOP.
    ELSE.
      IF XEKKO-KNUMV NE SPACE.
        SELECT SINGLE * FROM KONV WHERE KNUMV =  XEKKO-KNUMV
                                  AND      KPOSN =  T_EKPO-EBELP
                                  AND      STUNR =  XEKBNK-STUNR
                                  AND      ZAEHK =  XEKBNK-ZAEHK.
        IF SY-SUBRC NE 0.
          PERFORM FIND_KVSL2 USING  XEKKO-EBELN
                                    XEKBZ-KSCHL
                                    XEKBNK-STUNR
                                    XEKBNK-ZAEHK
                                    XEKBNK-KVSL1
                                    XEKBNK-KVSL2.
          MODIFY XEKBNK.
        ELSEIF SY-SUBRC EQ 0.
          XEKBNK-KVSL1 = KONV-KVSL1.   "89838 4.0B
          XEKBNK-KVSL2 = KONV-KVSL2.
          MODIFY XEKBNK.
          CONTINUE.
        ENDIF.
      ENDIF.
    ENDIF.
    IF XEKBNK-KVSL2 IS INITIAL.
*     EBELN und EBELP merken in Tabelle it_merke_kvsl2_space:
      IT_MERKE_KVSL2_SPACE-EBELN = XEKBNK-EBELN.
      IT_MERKE_KVSL2_SPACE-EBELP = XEKBNK-EBELP.
      IT_MERKE_KVSL2_SPACE-BUKRS = T_EKPO-BUKRS.
      IT_MERKE_KVSL2_SPACE-KNUMV = XEKKO-KNUMV.
      IT_MERKE_KVSL2_SPACE-STUNR = XEKBNK-STUNR.
      COLLECT IT_MERKE_KVSL2_SPACE.
    ENDIF.
  ENDLOOP.

ENDFORM.                               " GET_KVSL2
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*       form saldo_bseg_pruefen
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM SALDO_BSEG_PRUEFEN.

  IF NOT DIFF_SALDO[] IS INITIAL.
    DIFF_SALDO_OLD[] = DIFF_SALDO[].
    CLEAR DIFF_SALDO. REFRESH DIFF_SALDO.
    CLEAR WERE_SALDO.REFRESH WERE_SALDO.
    P_COUNT_DIFF_SALDO_EKBE = 0.
    P_COUNT_DIFF_SALDO_EKBZ = 0.
    PERFORM T000_LESEN.
    SORT EKBE_SALDO BY EBELN EBELP HKONT BUKRS KTOSL.
    SORT EKBZ_SALDO BY EBELN EBELP HKONT BUKRS KTOSL.
    LOOP AT DIFF_SALDO_OLD.
      PERFORM CLEAR_FIELDS.
      SELECT SINGLE * FROM EKPO WHERE EBELN =  DIFF_SALDO_OLD-EBELN
                                  AND EBELP = DIFF_SALDO_OLD-EBELP.
* Bestellentwicklung lesen
      PERFORM CLEAR_TABLES.
      CALL FUNCTION 'ME_READ_HISTORY'
           EXPORTING
                EBELN  = EKPO-EBELN
                EBELP  = EKPO-EBELP
                WEBRE  = EKPO-WEBRE
           TABLES
                XEKBE  = XEKBE
                XEKBES = XEKBES
                XEKBEZ = XEKBEZ
                XEKBNK = XEKBNK
                XEKBZ  = XEKBZ
           EXCEPTIONS
                OTHERS = 1.
      IF SY-SUBRC EQ 0.
        IF DIFF_SALDO_OLD-KTOSL = WRX.
* WE/RE Verrechnungskonto
          PERFORM EKBE_BELEGE_LESEN.
          PERFORM SALDO_BSEG_BERECHNEN.
          PERFORM EKBE_SALDO_VERGLEICHEN.
        ELSEIF DIFF_SALDO_OLD-KTOSL = FRX.
* Frachtverechnungskonto
          PERFORM EKBZ_BELEGE_LESEN.
          PERFORM SALDO_BSEG_BERECHNEN.
          PERFORM EKBZ_SALDO_VERGLEICHEN.
        ENDIF.
      ENDIF.
      PERFORM PRUEF_FALSCH_AUSGEGLICHEN.
      PERFORM IT_WE_RE_MENGE_EINFUEGEN USING DIFF_SALDO_OLD-EBELN
                                              DIFF_SALDO_OLD-EBELP
                                              DIFF_SALDO_OLD-KTOSL.
      IF NOT I_DETAIL IS INITIAL.
        PERFORM AUGABE_DETAIL.
      ENDIF.

    ENDLOOP.


* BSIS und BSEG korrigieren.
*    IF I_BSISC NE SPACE.
*      PERFORM BSIS_KORRIGIEREN.
*    ENDIF.
  ENDIF.


ENDFORM.                               " SALDO_BSEG_PRUEFEN

*&---------------------------------------------------------------------*
*&      Form  EKBE_BELEGE_LESEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EKBE_BELEGE_LESEN.

  DELETE XEKBE WHERE VGABE GE 4.
  DESCRIBE TABLE XEKBE LINES COUNT_EKBE.
  LOOP AT XEKBE.

    CLEAR BKPF_FOUND.
*   falls WE mit DMBTR = 0 wird kein FI-Beleg erzeugt => ueberspringen
    CHECK NOT ( XEKBE-VGABE = '1' AND XEKBE-DMBTR = 0 ).
*   Rechnungen.
    IF XEKBE-VGABE = '2' OR XEKBE-VGABE = '3'.
      SELECT SINGLE BUKRS BELNR GJAHR TCODE                 "IV
                    INTO CORRESPONDING FIELDS OF BKPF
                    FROM BKPF
                    WHERE BUKRS = DIFF_SALDO_OLD-BUKRS
                    AND BELNR = XEKBE-BELNR
                    AND GJAHR = XEKBE-GJAHR.
      IF SY-SUBRC EQ 0.
*       Belegkopf merken in Tabelle IT_BELEGE
        PERFORM BELEGKOPF_MERKEN USING XEKBE-EBELN
                                       XEKBE-EBELP
                                       XEKBE-VGABE
                                       XEKBE-BELNR.
      ELSE.
*     FI Beleg suchen
        CONCATENATE  XEKBE-BELNR XEKBE-GJAHR INTO AWKEY.    "LIV
        AWTYP = 'RMRP '.               "Rechnungen
        AWSYS = T000-LOGSYS.
        PERFORM BKPF_LESEN USING AWSYS
                                 XEKBE-EBELN
                                 XEKBE-EBELP
                                 XEKBE-VGABE
                                 XEKBE-BELNR.
*     falls noch kein Belegkopf gefunden wurde, mit awsys = space suchen
        IF BKPF_FOUND NE 'X' AND AWSYS NE SPACE.
          PERFORM BKPF_LESEN USING ' '
                                 XEKBE-EBELN
                                 XEKBE-EBELP
                                 XEKBE-VGABE
                                 XEKBE-BELNR.
        ENDIF.
*     falls immer noch kein Belegkopf gefunden wurde, ohne awsys suchen
        IF BKPF_FOUND NE 'X'.
          PERFORM BKPF_LESEN USING 'X'
                                 XEKBE-EBELN
                                 XEKBE-EBELP
                                 XEKBE-VGABE
                                 XEKBE-BELNR.
        ENDIF.
      ENDIF.
    ELSE.
*     Warenbewegungen
      CONCATENATE  XEKBE-BELNR XEKBE-GJAHR INTO AWKEY.
      AWTYP = 'MKPF'.
      AWSYS = T000-LOGSYS.
      PERFORM BKPF_LESEN USING AWSYS
                             XEKBE-EBELN
                             XEKBE-EBELP
                             XEKBE-VGABE
                             XEKBE-BELNR.
*     falls noch kein Belegkopf gefunden wurde, mit awsys = space suchen
      IF BKPF_FOUND NE 'X' AND AWSYS NE SPACE.
        PERFORM BKPF_LESEN USING ' '
                               XEKBE-EBELN
                               XEKBE-EBELP
                               XEKBE-VGABE
                               XEKBE-BELNR.
      ENDIF.
*     falls immer noch kein Belegkopf gefunden wurde, ohne awsys suchen
      IF BKPF_FOUND NE 'X'.
        PERFORM BKPF_LESEN USING 'X'
                               XEKBE-EBELN
                               XEKBE-EBELP
                               XEKBE-VGABE
                               XEKBE-BELNR.
      ENDIF.
    ENDIF.
* falls kein Belegkopf gefunden keine Pr fung, Belegkopf nicht vorhanden
    IF BKPF_FOUND NE 'X'.
      IF NO_CHECK_BSEG IS INITIAL.
        NO_CHECK_BSEG = 'X'.
        PERFORM IT_PROBLEM_FILL USING XEKBE-EBELN
                       XEKBE-EBELP
        'See note 0175253 : MQ206: BKPF-entry not found for document: '
                       XEKBE-BELNR
                       XEKBE-GJAHR.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDFORM.                               " EKBE_BELEGE_LESEN
*&---------------------------------------------------------------------*
*&      Form  SALDO_BSEG_BERECHNEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM SALDO_BSEG_BERECHNEN.


  DATA: BEGIN OF IT_BSEG_GESAMT OCCURS   0,
          BUKRS LIKE BSEG-BUKRS,
          BELNR LIKE BSEG-BELNR,
          GJAHR LIKE BSEG-GJAHR,
          BUZEI LIKE BSEG-BUZEI,
          BUZID LIKE BSEG-BUZID,
          AUGDT LIKE BSEG-AUGDT,
          AUGCP LIKE BSEG-AUGCP,
          AUGBL LIKE BSEG-AUGBL,
          SHKZG LIKE BSEG-SHKZG,
          DMBTR LIKE BSEG-DMBTR,
          KTOSL LIKE BSEG-KTOSL,
          HKONT LIKE BSEG-HKONT,
          EBELN LIKE BSEG-EBELN,
          EBELP LIKE BSEG-EBELP,
        END OF IT_BSEG_GESAMT.

  CLEAR WERE_SALDO. CLEAR WERE_SALDO_GESAMT.
  REFRESH WERE_SALDO. REFRESH WERE_SALDO_GESAMT.
  SORT IT_BELEGE BY BUKRS BELNR GJAHR.
  DELETE ADJACENT DUPLICATES FROM IT_BELEGE.
* alle Belege wurden gefunden.
*  if no_check_bseg = space.
  CLEAR IT_BSEG.  REFRESH IT_BSEG.
  LOOP AT IT_BELEGE.
    IF DIFF_SALDO_OLD-KTOSL = WRX.
      SELECT BUKRS BELNR GJAHR BUZEI BUZID
             AUGDT AUGCP AUGBL
             SHKZG DMBTR
             KTOSL HKONT
             EBELN EBELP
             APPENDING CORRESPONDING FIELDS OF TABLE IT_BSEG
      FROM BSEG WHERE BUKRS = IT_BELEGE-BUKRS
                  AND BELNR = IT_BELEGE-BELNR
                  AND GJAHR = IT_BELEGE-GJAHR
                  AND EBELN = IT_BELEGE-EBELN
                  AND EBELP = IT_BELEGE-EBELP.
*                  AND HKONT = IT_BELEGE-HKONT
*                  and ktosl = wrx.                 "falls ktosl = space
* Pruefen ob Konto ge ndert (select ohne hkont)
      PERFORM PRUEF_KONTOGEAENDERT.
    ELSEIF DIFF_SALDO_OLD-KTOSL = FRX.
      SELECT BUKRS BELNR GJAHR BUZEI BUZID
             AUGDT AUGCP AUGBL
             SHKZG DMBTR
             KTOSL HKONT
             EBELN EBELP
             APPENDING CORRESPONDING FIELDS OF TABLE IT_BSEG
      FROM BSEG WHERE BUKRS = IT_BELEGE-BUKRS
                  AND BELNR = IT_BELEGE-BELNR
                  AND GJAHR = IT_BELEGE-GJAHR
                  AND EBELN = IT_BELEGE-EBELN
                  AND EBELP = IT_BELEGE-EBELP
*                  and hkont = it_belege-hkont
                  AND KTOSL NE WRX.
* Pruefen ob Konto ge ndert (select ohne hkont)
      PERFORM PRUEF_KONTOGEAENDERT.
    ENDIF.
  ENDLOOP.
  READ TABLE IT_BSEG INDEX 1.
  IF SY-SUBRC EQ 0.
    SORT IT_BSEG .
    DELETE ADJACENT DUPLICATES FROM IT_BSEG.

* nur offene Posten ber cksichtigen.
    LOOP AT IT_BSEG WHERE AUGBL EQ SPACE.
* IT_BSEG_KORRKTUR f llen.
*      PERFORM IT_BSEG_KORREKTUR_FUELLEN.
      IF IT_BSEG-SHKZG = 'H'.
        IT_BSEG-DMBTR = 0 - IT_BSEG-DMBTR.
      ENDIF.

      MOVE-CORRESPONDING IT_BSEG TO WERE_SALDO.
      CLEAR WERE_SALDO-ZUONR.
      WERE_SALDO-KTOSL = DIFF_SALDO_OLD-KTOSL.
      COLLECT WERE_SALDO.
    ENDLOOP.
    IF SY-SUBRC NE 0.
*       alle Posten sind schon ausgeglichen
      WERE_SALDO-DMBTR = 0.
      WERE_SALDO-BUKRS = DIFF_SALDO_OLD-BUKRS.
      WERE_SALDO-HKONT = DIFF_SALDO_OLD-HKONT.
      WERE_SALDO-KTOSL = DIFF_SALDO_OLD-KTOSL.
      APPEND WERE_SALDO.
    ENDIF.
  ELSE.
*  Eintrag in der BSEG nicht vorhanden.
    IF NOT NO_CHECK_BSEG = 'X'.
      NO_CHECK_BSEG = 'X'.
      ZUONR = SPACE.
      PERFORM ZUORDNUNGSNUMMER_AUFBAUEN USING IT_BELEGE-EBELN
                                           IT_BELEGE-EBELP
                                           CHANGING ZUONR.
      PERFORM IT_PROBLEM_FILL USING DIFF_SALDO_OLD-EBELN
                       DIFF_SALDO_OLD-EBELP
      'See note 0175253 : MQ206: BSEG-entry not found for document:'
                       IT_BELEGE-BELNR
                       IT_BELEGE-GJAHR.
    ENDIF.
  ENDIF.

ENDFORM.                               " SALDO_BSEG_BERECHNEN

*&---------------------------------------------------------------------*
*&      Form  EKBE_SALDO_VERGLEICHEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EKBE_SALDO_VERGLEICHEN.

  CLEAR ANZAHL.

*  if no_check_bseg = space.
*  Ausgabe der Differenz BSEG (offene Posten) - EKBE
  DESCRIBE TABLE WERE_SALDO LINES ANZAHL.
  IF ANZAHL > 0 AND NO_CHECK_BSEG NE 'X'.
*    SORT EKBE_SALDO BY EBELN EBELP HKONT BUKRS KTOSL.
    LOOP AT WERE_SALDO.
      READ TABLE EKBE_SALDO WITH KEY EBELN = DIFF_SALDO_OLD-EBELN
                                 EBELP = DIFF_SALDO_OLD-EBELP
                                 HKONT = DIFF_SALDO_OLD-HKONT
                                 BUKRS = DIFF_SALDO_OLD-BUKRS
                                 KTOSL = DIFF_SALDO_OLD-KTOSL
                                 BINARY SEARCH.
      DIFF_SALDO-VALUE = WERE_SALDO-DMBTR - EKBE_SALDO-HWERT.

      IF NOT DIFF_SALDO-VALUE > 0.
        DIFF_SALDO-SHKZG = 'S'.
        DIFF_SALDO-BUKRS = EKBE_SALDO-BUKRS.
        DIFF_SALDO-CURTP = '10'.
        DIFF_SALDO-WAERS = DIFF_SALDO_OLD-WAERS.
        DIFF_SALDO-HKONT = EKBE_SALDO-HKONT.
        DIFF_SALDO-KOART = KOART-S.
        DIFF_SALDO-KTOSL = EKBE_SALDO-KTOSL.
        DIFF_SALDO-EBELN = EKBE_SALDO-EBELN.
        DIFF_SALDO-EBELP = EKBE_SALDO-EBELP.
        DIFF_SALDO-ZUONR = EKBE_SALDO-ZUONR.
        DIFF_SALDO-MENGE = EKBE_SALDO-MENGE.
        DIFF_SALDO-HWERT = EKBE_SALDO-HWERT.
        DIFF_SALDO-DMBTR = WERE_SALDO-DMBTR.
        DIFF_SALDO-REPID = SY-REPID.
        DIFF_SALDO-PAKET = PAKET.
        APPEND DIFF_SALDO.
        PERFORM DIFF_SALDO_GESAMT_FUELLEN USING T_BSEGOFFEN 'EKBE'.
        ADD 1 TO P_COUNT_DIFF_SALDO_EKBE.
      ELSEIF DIFF_SALDO-VALUE > 0.
        DIFF_SALDO-SHKZG = 'H'.
        DIFF_SALDO-BUKRS = EKBE_SALDO-BUKRS.
        DIFF_SALDO-CURTP = '10'.
        DIFF_SALDO-WAERS = DIFF_SALDO_OLD-WAERS.
        DIFF_SALDO-HKONT = EKBE_SALDO-HKONT.
        DIFF_SALDO-KOART = KOART-S.
        DIFF_SALDO-KTOSL = EKBE_SALDO-KTOSL.
        DIFF_SALDO-EBELN = EKBE_SALDO-EBELN.
        DIFF_SALDO-EBELP = EKBE_SALDO-EBELP.
        DIFF_SALDO-ZUONR = EKBE_SALDO-ZUONR.
        DIFF_SALDO-MENGE = EKBE_SALDO-MENGE.
        DIFF_SALDO-HWERT = EKBE_SALDO-HWERT.
        DIFF_SALDO-DMBTR = WERE_SALDO-DMBTR.
        DIFF_SALDO-REPID = SY-REPID.
        DIFF_SALDO-PAKET = PAKET.
        PERFORM DIFF_SALDO_GESAMT_FUELLEN USING T_BSEGOFFEN 'EKBE'.
        APPEND DIFF_SALDO.
        ADD 1 TO P_COUNT_DIFF_SALDO_EKBE.
      ENDIF.

    ENDLOOP.

  ELSE.
    DIFF_SALDO = DIFF_SALDO_OLD.
    APPEND DIFF_SALDO.
    PERFORM DIFF_SALDO_GESAMT_FUELLEN USING T_BSEGOFFEN 'EKBE'.
    CLEAR NO_CHECK_BSEG.
  ENDIF.
  CLEAR WERE_SALDO. REFRESH WERE_SALDO.

ENDFORM.                               " EKBE_SALDO_VERGLEICHEN

*&---------------------------------------------------------------------*
*&      Form  EKBZ_SALDO_VERGLEICHEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EKBZ_SALDO_VERGLEICHEN.

  CLEAR ANZAHL.
*  if no_check_bseg = space.
  DESCRIBE TABLE WERE_SALDO LINES ANZAHL.
  IF ANZAHL > 0 AND NO_CHECK_BSEG NE 'X'.
*SORT EKBZ_SALDO BY EBELN EBELP HKONT BUKRS KTOSL.
    LOOP AT WERE_SALDO.
      READ TABLE EKBZ_SALDO WITH KEY EBELN = DIFF_SALDO_OLD-EBELN
                                 EBELP = DIFF_SALDO_OLD-EBELP
                                 HKONT = DIFF_SALDO_OLD-HKONT
                                 BUKRS = DIFF_SALDO_OLD-BUKRS
                                 KTOSL = DIFF_SALDO_OLD-KTOSL
                                 BINARY SEARCH.
      DIFF_SALDO-VALUE = WERE_SALDO-DMBTR - EKBZ_SALDO-HWERT.

      IF NOT DIFF_SALDO-VALUE > 0.
        DIFF_SALDO-SHKZG = 'S'.
        DIFF_SALDO-BUKRS = EKBZ_SALDO-BUKRS.
        DIFF_SALDO-CURTP = '10'.
        DIFF_SALDO-WAERS = DIFF_SALDO_OLD-WAERS.
        DIFF_SALDO-HKONT = EKBZ_SALDO-HKONT.
        DIFF_SALDO-KOART = KOART-S.
        DIFF_SALDO-KTOSL = EKBZ_SALDO-KTOSL.
        DIFF_SALDO-EBELN = EKBZ_SALDO-EBELN.
        DIFF_SALDO-EBELP = EKBZ_SALDO-EBELP.
        DIFF_SALDO-ZUONR = EKBZ_SALDO-ZUONR.
        DIFF_SALDO-MENGE = EKBZ_SALDO-MENGE.
        DIFF_SALDO-HWERT = EKBZ_SALDO-HWERT.
        DIFF_SALDO-DMBTR = WERE_SALDO-DMBTR.
        DIFF_SALDO-REPID = SY-REPID.
        DIFF_SALDO-PAKET = PAKET.
        PERFORM DIFF_SALDO_GESAMT_FUELLEN USING T_BSEGOFFEN  'EKBZ'.
        APPEND DIFF_SALDO.
        ADD 1 TO P_COUNT_DIFF_SALDO_EKBZ.
      ELSEIF DIFF_SALDO-VALUE > 0.
        DIFF_SALDO-SHKZG = 'H'.
        DIFF_SALDO-BUKRS = EKBZ_SALDO-BUKRS.
        DIFF_SALDO-CURTP = '10'.
        DIFF_SALDO-WAERS = DIFF_SALDO_OLD-WAERS.
        DIFF_SALDO-HKONT = EKBZ_SALDO-HKONT.
        DIFF_SALDO-KOART = KOART-S.
        DIFF_SALDO-KTOSL = EKBZ_SALDO-KTOSL.
        DIFF_SALDO-EBELN = EKBZ_SALDO-EBELN.
        DIFF_SALDO-EBELP = EKBZ_SALDO-EBELP.
        DIFF_SALDO-ZUONR = EKBZ_SALDO-ZUONR.
        DIFF_SALDO-MENGE = EKBZ_SALDO-MENGE.
        DIFF_SALDO-HWERT = EKBZ_SALDO-HWERT.
        DIFF_SALDO-DMBTR = WERE_SALDO-DMBTR.
        DIFF_SALDO-REPID = SY-REPID.
        DIFF_SALDO-PAKET = PAKET.
        PERFORM DIFF_SALDO_GESAMT_FUELLEN USING T_BSEGOFFEN  'EKBZ'.
        APPEND DIFF_SALDO.
        ADD 1 TO P_COUNT_DIFF_SALDO_EKBZ.
      ENDIF.
    ENDLOOP.


  ELSE.
    DIFF_SALDO = DIFF_SALDO_OLD.
    APPEND DIFF_SALDO.
    PERFORM DIFF_SALDO_GESAMT_FUELLEN USING T_BSEGOFFEN 'EKBE'.
    CLEAR NO_CHECK_BSEG.
  ENDIF.
  CLEAR WERE_SALDO. REFRESH WERE_SALDO.
ENDFORM.                               " EKBE_SALDO_VERGLEICHEN
*&---------------------------------------------------------------------*
*&      Form  EKBZ_BELEGE_LESEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EKBZ_BELEGE_LESEN.

  DELETE XEKBZ WHERE VGABE GE 4 AND VGABE NE '6'.
  DESCRIBE TABLE XEKBZ LINES COUNT_EKBZ.
  LOOP AT XEKBZ.
    CLEAR BKPF_FOUND.
*   falls WE mit DMBTR = 0 wird kein FI-Beleg erzeugt => ueberspringen
    CHECK NOT ( XEKBZ-VGABE = '1' AND XEKBZ-DMBTR = 0 ).
*   Rechnungen
    IF XEKBZ-VGABE = '2' OR XEKBZ-VGABE = '3'.
      SELECT SINGLE BUKRS BELNR GJAHR TCODE                 "IV
                    INTO CORRESPONDING FIELDS OF BKPF
                    FROM BKPF
             WHERE BUKRS = DIFF_SALDO_OLD-BUKRS
             AND BELNR = XEKBZ-BELNR
             AND GJAHR = XEKBZ-GJAHR.
      IF SY-SUBRC EQ 0.
*       Belegkopf merken in Tabelle IT_BELEGE
        PERFORM BELEGKOPF_MERKEN USING XEKBZ-EBELN
                                       XEKBZ-EBELP
                                       XEKBZ-VGABE
                                       XEKBZ-BELNR.
      ELSE.                                                 "LIV
*       FI Beleg suchen
        CONCATENATE  XEKBZ-BELNR XEKBZ-GJAHR INTO AWKEY.
        AWTYP = 'RMRP '.               "Rechnungen
        AWSYS = T000-LOGSYS.
        PERFORM BKPF_LESEN USING AWSYS
                                 XEKBZ-EBELN
                                 XEKBZ-EBELP
                                 XEKBZ-VGABE
                                 XEKBZ-BELNR.
*     falls noch kein Belegkopf gefunden wurde, mit awsys = space suchen
        IF BKPF_FOUND NE 'X' AND AWSYS NE SPACE.
          PERFORM BKPF_LESEN USING ' '
                                 XEKBZ-EBELN
                                 XEKBZ-EBELP
                                 XEKBZ-VGABE
                                 XEKBZ-BELNR.
        ENDIF.
*     falls immer noch kein Belegkopf gefunden wurde, ohne awsys suchen
        IF BKPF_FOUND NE 'X'.
          PERFORM BKPF_LESEN USING 'X'
                                 XEKBZ-EBELN
                                 XEKBZ-EBELP
                                 XEKBZ-VGABE
                                 XEKBZ-BELNR.
        ENDIF.
      ENDIF.
    ELSE.
*     Warenbewegungen
      CONCATENATE  XEKBZ-BELNR XEKBZ-GJAHR INTO AWKEY.
      AWTYP = 'MKPF'.                  "Warenbewegungen
      AWSYS = T000-LOGSYS.

      PERFORM BKPF_LESEN USING AWSYS
                                 XEKBZ-EBELN
                                 XEKBZ-EBELP
                                 XEKBZ-VGABE
                                 XEKBZ-BELNR.
*     falls noch kein Belegkopf gefunden wurde, mit awsys = space suchen
      IF BKPF_FOUND NE 'X'.
        PERFORM BKPF_LESEN USING ' '
                                 XEKBZ-EBELN
                                 XEKBZ-EBELP
                                 XEKBZ-VGABE
                                 XEKBZ-BELNR.
      ENDIF.
*     falls immer noch kein Belegkopf gefunden wurde, ohne awsys suchen
      IF BKPF_FOUND NE 'X'.
        PERFORM BKPF_LESEN USING 'X'
                                  XEKBZ-EBELN
                                  XEKBZ-EBELP
                                  XEKBZ-VGABE
                                  XEKBZ-BELNR.
      ENDIF.
    ENDIF.
* falls kein Belegkopf gefunden keine Pr fung, Belegkopf nicht vorhanden
    IF BKPF_FOUND NE 'X'.
      IF NO_CHECK_BSEG IS INITIAL.
        NO_CHECK_BSEG = 'X'.
          PERFORM IT_PROBLEM_FILL USING XEKBZ-EBELN
                       XEKBZ-EBELP
        'See note 0175253 : MQ206: BKPF-entry not found for document: '
                       XEKBZ-BELNR
                       XEKBZ-GJAHR.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDFORM.                               " EKBE_BELEGE_LESEN
*&---------------------------------------------------------------------*
*&      Form  T000_LESEN
*&---------------------------------------------------------------------*

*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM T000_LESEN.

  SELECT SINGLE * FROM T000 INTO T000 WHERE MANDT = SY-MANDT.

ENDFORM.                               " T000_LESEN
*&---------------------------------------------------------------------*
*&      Form  zuordnungsnummer_aufbauen
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_T_EKPO_EBELN  text
*      -->P_T_EKPO_EBELP  text
*      <--P_ZUONR  text
*----------------------------------------------------------------------*
FORM ZUORDNUNGSNUMMER_AUFBAUEN USING    P_EBELN
                                        P_EBELP
                               CHANGING P_ZUONR.

* DATA: bseg LIKE bseg.
  DATA: H_ZUAWA LIKE DM08R-HZUAW.

  CLEAR BSEG.
  BSEG-EBELN = P_EBELN.
  BSEG-EBELP = P_EBELP.
  H_ZUAWA = '014'.
  PERFORM ZUORDNUNG_AUFBAUEN(RSZUN000) USING H_ZUAWA
                                        BSEG-ZUONR.
  IF  BSEG-ZUONR = SPACE.              "falls Fehler in RSZUN000
    BSEG-ZUONR+00(10) = BSEG-EBELN+00.
    BSEG-ZUONR+10(05) = BSEG-EBELP+00.
  ENDIF.
  ZUONR = BSEG-ZUONR.
  CLEAR BSEG.

ENDFORM.                               " zuordnungsnummer_aufbauen


**** BEGIN of ALE
**&---------------------------------
**------------------------------------*
**&      Form  get_ale_accounts
**&---------------------------------
**------------------------------------*
**       text
**----------------------------------
**------------------------------------*
**      -->P_T_BUKRS  text
**----------------------------------
**------------------------------------*
*FORM get_ale_accounts TABLES  p_t_bukrs STRUCTURE ewufibukrs.
*
*  LOOP AT p_t_bukrs.
*    CALL FUNCTION 'FI_MESTYP_ACTIVE_CHECK'
*         EXPORTING
*              i_mestyp      = 'FIDCMT'
*              i_bukrs       = p_t_bukrs-bukrs
*         IMPORTING
*              e_distribute  = x_ale_aktiv
*         EXCEPTIONS
*              no_info_found = 1
*              OTHERS        = 2.
*    IF sy-subrc <> 0.
*      PERFORM add_msg_variables USING '1' '' 'W' sy-msgid sy-msgno
*                                   sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*    ENDIF.
*
*    CHECK x_ale_aktiv = 'X'.
*    SELECT * FROM skb1
*      APPENDING CORRESPONDING FIELDS OF TABLE t_ale_accounts
*      WHERE bukrs = p_t_bukrs-bukrs
*        AND wmeth = 'X'.
*  ENDLOOP.                             " at p_t_bukrs
*
*ENDFORM.                               " get_ale_accounts
**&---------------------------------
**------------------------------------*
**&      Form  check_ale_konto
**&---------------------------------
**------------------------------------*
**       text
**----------------------------------
**------------------------------------*
**  -->  p1        text
**  <--  p2        text
**----------------------------------
**------------------------------------*
*FORM check_ale_account USING p_bukrs p_hkont CHANGING p_ale_account.
*
*  CHECK NOT x_ale_aktiv IS INITIAL.
*  CLEAR p_ale_account.
*  READ TABLE t_ale_accounts WITH KEY bukrs = p_bukrs
*                                     saknr = p_hkont.
*  IF sy-subrc = 0.
*    p_ale_account = 'X'.
*  ENDIF.
*
*ENDFORM.                               " check_ale_konto
*
**** End of ALE
*&---------------------------------------------------------------------*
*&      Form  AUSGABE_EKBE_BSIS_BSAS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_EKBE_EKBZ_BSIS_BSAS   USING  T_EKPO-EBELN
                                          T_EKPO-EBELP
                                          P_BUKRS
                                          HKONT
                                          ZUONR
                                          EKBE_EKBZ.

* EKBE Ausgeben, wenn ekbe_ekbz = EKBE und i_detail not initial.

  IF EKBE_EKBZ = 'EKBE'  .
    PERFORM AUSGABE_EKBE_KOPF  USING T_EKBE.
    PERFORM AUSGABE_EKBE.
  ENDIF.
* EKBZ ausgeben
  IF EKBE_EKBZ = 'EKBZ' AND NOT I_DETAIL IS INITIAL ..
    PERFORM AUSGABE_EKBE_KOPF USING T_EKBZ .
    PERFORM AUSGABE_EKBZ.
  ENDIF.

* BSIS und BSAS einlesen und ausgeben
  IF NOT I_DETAIL IS INITIAL.
    PERFORM BSIS_BSAS_EINLESEN.
    PERFORM AUSGABE_BSIS.
    PERFORM AUSGABE_BSAS.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  AUSGABE_BSEGKOPFZEILE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_BSEGKOPFZEILE.


  WRITE: /, 'Table BSEG: ' COLOR COL_TOTAL  .               "as
  WRITE: /(10) 'BELNR' COLOR COL_HEADING ,
           (5)'BUZEI' COLOR COL_HEADING ,
           (5)'GJAHR' COLOR COL_HEADING ,
           (5)'BUZID ' COLOR COL_HEADING ,
           (13)'DMBTR' COLOR COL_HEADING ,
           (5)'SHKZG' COLOR COL_HEADING ,
           (10)'HKONT' COLOR COL_HEADING ,
           (5)'KTOSL' COLOR COL_HEADING ,
           (10)'AUGBL' COLOR COL_HEADING  .
*  ENDIF.
ENDFORM.                               " AUSGABE_BSEGKOPFZEILE
*&---------------------------------------------------------------------*
*&      Form  AUSGABE_BSEG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_BSEG USING   IT_BSEG-BELNR
                          IT_BSEG-BUZEI
                          IT_BSEG-GJAHR
                          IT_BSEG-BUZID
                          IT_BSEG-DMBTR
                          IT_BSEG-SHKZG
                          IT_BSEG-HKONT
                          IT_BSEG-KTOSL
                          IT_BSEG-AUGBL .

  WRITE:  /(10) IT_BSEG-BELNR COLOR COL_NORMAL,
             (5)IT_BSEG-BUZEI COLOR COL_NORMAL,
             (5)IT_BSEG-GJAHR COLOR COL_NORMAL,
             (5)IT_BSEG-BUZID COLOR COL_NORMAL,
             (13)IT_BSEG-DMBTR COLOR COL_NORMAL,
             (5)IT_BSEG-SHKZG COLOR COL_NORMAL,
             (10)IT_BSEG-HKONT COLOR COL_NORMAL,
             (5)IT_BSEG-KTOSL COLOR COL_NORMAL,
             (10)IT_BSEG-AUGBL  COLOR COL_NORMAL.


ENDFORM.                               " AUSGABE_BSEG
*&---------------------------------------------------------------------*
*&      Form  EKBE_EKBZ_EINLESEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EKBE_EKBZ_EINLESEN.

* Hier werden die Daten aus EKBZ und EKBE in die internen Tabelle
* XEKBE_2 und XEKBZ_2 eingelesen.
  CLEAR XEKBE_2. CLEAR XEKBZ_2. REFRESH XEKBE_2. REFRESH XEKBZ_2.

  SELECT * FROM EKBE APPENDING TABLE XEKBE_2
         WHERE EBELN = DIFF_SALDO_OLD-EBELN
         AND   EBELP = DIFF_SALDO_OLD-EBELP
         ORDER BY PRIMARY KEY.
  SELECT * FROM EKBZ APPENDING TABLE XEKBZ_2
         WHERE EBELN = DIFF_SALDO_OLD-EBELN
         AND   EBELP = DIFF_SALDO_OLD-EBELP
         ORDER BY PRIMARY KEY.

ENDFORM.                               " EKBE_EKBZ_EINLESEN
*&---------------------------------------------------------------------*
*&      Form  INFO_ZU_LEAVE_PROGRAM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM INFO_ZU_LEAVE_PROGRAM.

 WRITE: / 'EWUMMPOA w rde hier wegen Befehl <leave program> abbrechen.'.

ENDFORM.                               " INFO_ZU_LEAVE_PROGRAM
*&---------------------------------------------------------------------*
*&      Form  GESAMT_BSEG_LESEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_IT_BSEG_BELNR  text                                        *
*      -->P_IT_BSEG_BUZEI  text                                        *
*      -->P_IT_BSEG_GJAHR  text                                        *
*      -->P_IT_BSEG_BUZID  text                                        *
*      -->P_IT_BSEG_DMBTR  text                                        *
*      -->P_IT_BSEG_SHKZG  text                                        *
*      -->P_IT_BSEG_HKONT  text                                        *
*      -->P_IT_BSEG_KTOSL  text                                        *
*      -->P_IT_BSEG_AUGBL  text                                        *
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  AUSGABE_GESAMT_BSEG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_IT_BSEG  text                                              *
*----------------------------------------------------------------------*
FORM AUSGABE_GESAMT_BSEG .

*  IF NOT I_DETAIL IS INITIAL.
  PERFORM AUSGABE_BSEGKOPFZEILE.
  READ TABLE IT_BSEG INDEX 1.
  IF SY-SUBRC EQ 0.
    LOOP AT IT_BSEG.
      IF IT_BSEG-SHKZG = 'H'.
        IT_BSEG-DMBTR = 0 - IT_BSEG-DMBTR.
      ENDIF.
      IF NOT I_DETAIL IS INITIAL.
        PERFORM AUSGABE_BSEG USING   IT_BSEG-BELNR
                        IT_BSEG-BUZEI
                        IT_BSEG-GJAHR
                        IT_BSEG-BUZID
                        IT_BSEG-DMBTR
                        IT_BSEG-SHKZG
                        IT_BSEG-HKONT
                        IT_BSEG-KTOSL
                        IT_BSEG-AUGBL .
      ENDIF.
    ENDLOOP.
  ELSE.
    WRITE: /'MQ214: no BSEG entries found.'.
  ENDIF.

ENDFORM.                               " AUSGABE_GESAMT_BSEG
*&---------------------------------------------------------------------*
*&      Form  PRUEF_FALSCH_AUSGEGLICHEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM PRUEF_FALSCH_AUSGEGLICHEN_EKBE.

  DESCRIBE TABLE WERE_SALDO_GESAMT LINES ANZAHL.
  IF ANZAHL > 0.
*    SORT ekbe_SALDO BY EBELN EBELP HKONT BUKRS KTOSL.
    LOOP AT WERE_SALDO_GESAMT.
      READ TABLE EKBE_SALDO WITH KEY EBELN = DIFF_SALDO_OLD-EBELN
                                 EBELP = DIFF_SALDO_OLD-EBELP
                                 HKONT = DIFF_SALDO_OLD-HKONT
                                 BUKRS = DIFF_SALDO_OLD-BUKRS
                                 KTOSL = DIFF_SALDO_OLD-KTOSL
                                 BINARY SEARCH.
      READ TABLE WERE_SALDO WITH KEY  BUKRS = DIFF_SALDO_OLD-BUKRS
                                      HKONT = DIFF_SALDO_OLD-HKONT.
*                                       zuonr = diff_saldo_old-zuonr.

      DIFF_SALDO-VALUE = WERE_SALDO_GESAMT-DMBTR - EKBE_SALDO-HWERT.
      PERFORM DIFF_SALDO_GESAMT_FUELLEN USING T_BSEGGESAMT '  ' .
    ENDLOOP.
  ENDIF.
ENDFORM.                               " PRUEF_FALSCH_AUSGEGLICHEN
*&---------------------------------------------------------------------*
*&      Form  PRUEF_FALSCH_AUSGEGLICHEN_EKBZ
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM PRUEF_FALSCH_AUSGEGLICHEN_EKBZ.

  DESCRIBE TABLE WERE_SALDO_GESAMT LINES ANZAHL.
  IF ANZAHL > 0.
    LOOP AT WERE_SALDO_GESAMT.
      READ TABLE EKBZ_SALDO WITH KEY EBELN = DIFF_SALDO_OLD-EBELN
                                 EBELP = DIFF_SALDO_OLD-EBELP
                                 HKONT = DIFF_SALDO_OLD-HKONT
                                 BUKRS = DIFF_SALDO_OLD-BUKRS
                                 KTOSL = DIFF_SALDO_OLD-KTOSL
                                 BINARY SEARCH.
      DIFF_SALDO-VALUE = WERE_SALDO_GESAMT-DMBTR - EKBZ_SALDO-HWERT.
      PERFORM DIFF_SALDO_GESAMT_FUELLEN USING T_BSEGGESAMT '  ' .
    ENDLOOP.
  ENDIF.

ENDFORM.                               " PRUEF_FALSCH_AUSGEGLICHEN_EKBZ
*&---------------------------------------------------------------------*
*&      Form  XEKPO_AUS_EWUMMFI_FUELLEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM XEKKO_AUS_EWUMMFI_FUELLEN.

  IF I_REPID = 'EWUMMPOH'.
    SELECT * FROM EWUMMFI INTO CORRESPONDING FIELDS OF IT_EWUMMFI
      WHERE PAKET = I_PAKET
      AND BUKRS = I_BUKRS
*      AND HKONT = I_HKONT
      AND REPID = 'EWUMMPOH'.

      IT_EWUMMFI-EBELN =  IT_EWUMMFI-ZUONR+00. "(10).
      IT_EWUMMFI-EBELP =  IT_EWUMMFI-ZUONR+10 . "(05).
      APPEND IT_EWUMMFI.
    ENDSELECT.
  ELSEIF I_REPID = 'EWUMMPOA'.
    SELECT * FROM EWUMMFI INTO CORRESPONDING FIELDS OF IT_EWUMMFI
      WHERE PAKET = I_PAKET
      AND BUKRS = I_BUKRS
*      AND HKONT = I_HKONT
      AND REPID = 'EWUMMPOA'.
      IT_EWUMMFI-EBELN =  IT_EWUMMFI-ZUONR+00. "(10).
      IT_EWUMMFI-EBELP =  IT_EWUMMFI-ZUONR+10 . "(05).
      APPEND IT_EWUMMFI.
    ENDSELECT.
  ELSE.
    LEAVE PROGRAM.
  ENDIF.

  READ TABLE IT_EWUMMFI INDEX 1.
  IF SY-SUBRC EQ 0.
    SELECT  MANDT EBELN STAKO KNUMV
         FROM EKKO
         INTO CORRESPONDING FIELDS OF TABLE XEKKO
         FOR ALL ENTRIES IN IT_EWUMMFI
         WHERE EBELN = IT_EWUMMFI-EBELN
         ORDER BY PRIMARY KEY.
  ENDIF.

ENDFORM.                               " XEKPO_AUS_EWUMMFI_FUELLEN
*&---------------------------------------------------------------------*
*&      Form  EINGABE_PRUEFEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM EINGABE_PRUEFEN.

*   if i_auto is initial.
*     if so_ebeln is initial or  so_ebelp is initial.
*     message e010(ad) with
*                'In die Felder so_ebeln und so_ebelp m ssen die '
*                'Bestellnummer und Bestellposition des Einkaufsbelegs '
*                'eingetragen werden, die gepr ft werden sollen '
*                '.'.
*     endif.
*   endif.
  IF  I_AUTO NE SPACE.
    IF I_PAKET  IS INITIAL OR I_BUKRS IS INITIAL
       OR I_REPID IS INITIAL.
      MESSAGE E010(AD) WITH
               'Fill fields i_repid, i_paket and i_bukrs  '
               'with repid, paket and company code'
               'of entries in table EWUMMFI ! '.
    ENDIF.
    IF NOT SO_EBELN IS INITIAL OR NOT SO_EBELP IS INITIAL.
      MESSAGE E010(AD) WITH
          'Do not fill fields so_ebeln and so_ebelp'
            'when you use i_auto.'.
    ENDIF.
  ENDIF.

* Pr fung f r Buchungskreis.
  IF NOT SO_BUKRS-LOW IS INITIAL OR NOT SO_BUKRS-HIGH IS INITIAL.
    SELECT * FROM T001 INTO CORRESPONDING FIELDS OF T_BUKRS
                       WHERE BUKRS IN SO_BUKRS.
      AUTHORITY-CHECK OBJECT 'F_BKPF_BUK'
                      ID 'BUKRS' FIELD T001-BUKRS
                      ID 'ACTVT' FIELD '03'.
      IF SY-SUBRC <> 0.
        SET CURSOR FIELD 'BR_BUKRS'.
        MESSAGE E812(FR) WITH T001-BUKRS ''.
      ENDIF.
    ENDSELECT.
    IF SY-SUBRC NE SPACE.
      SET CURSOR FIELD 'SO_BUKRS'.
      MESSAGE E101(FR) WITH SO_BUKRS-LOW.    "BUK nicht vorhanden
    ENDIF.
    SORT T_BUKRS.
  ENDIF.

ENDFORM.                               " EINGABE_PRUEFEN
*&---------------------------------------------------------------------*
*&      Form  diff_saldo_gesamt_fuellen
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM DIFF_SALDO_GESAMT_FUELLEN USING BSEG_OFFEN_GESAMT P_EKB .

  CLEAR DIFF_SALDO_GESAMT.
* Differenz EKBE/EKBZ - BSIS
  IF BSEG_OFFEN_GESAMT IS INITIAL.
    IF P_EKB = 'EKBE'.
      MOVE-CORRESPONDING  DIFF_SALDO  TO  DIFF_SALDO_GESAMT.
      DIFF_SALDO_GESAMT-SEKBE = EKBE_SALDO-HWERT.
      DIFF_SALDO_GESAMT-DEBSI = DIFF_SALDO-VALUE.
      DIFF_SALDO_GESAMT-SHKZ1 = DIFF_SALDO-SHKZG.
      IF SY-SUBRC = 0.
        DIFF_SALDO_GESAMT-SBSIS = WERE_SALDO-DMBTR.
      ENDIF.
      APPEND DIFF_SALDO_GESAMT.
    ELSE.
      MOVE-CORRESPONDING  DIFF_SALDO  TO  DIFF_SALDO_GESAMT.
      DIFF_SALDO_GESAMT-SEKBE = EKBZ_SALDO-HWERT.
      DIFF_SALDO_GESAMT-DEBSI = DIFF_SALDO-VALUE.
      DIFF_SALDO_GESAMT-SHKZ1 = DIFF_SALDO-SHKZG.
      IF SY-SUBRC EQ 0.
        DIFF_SALDO_GESAMT-SBSIS = BZK_SALDO-DMBTR.
      ENDIF.
      APPEND DIFF_SALDO_GESAMT.
    ENDIF.
  ENDIF.

************************************************************************
* Differenz EKBE/EKBZ - BSEG offene Posten
***********************************************************************
  IF  BSEG_OFFEN_GESAMT = 'BSEG (open items) '.
    READ TABLE DIFF_SALDO_GESAMT
               WITH KEY   EBELN = DIFF_SALDO_OLD-EBELN
                          EBELP = DIFF_SALDO_OLD-EBELP
                          HKONT = DIFF_SALDO_OLD-HKONT
                          BUKRS = DIFF_SALDO_OLD-BUKRS
                          KTOSL = DIFF_SALDO_OLD-KTOSL.
*                          BINARY SEARCH.
    IF SY-SUBRC = 0.
      IF NO_CHECK_BSEG = 'X'.
        DIFF_SALDO_GESAMT-KZAUS = 'B'.
      ENDIF.
      IF ACCOUNT_CHANGED = 'X'.
        DIFF_SALDO_GESAMT-ACCCH = 'X'.
      ENDIF.
      IF KTOSL_SPACE = 'X'.
        DIFF_SALDO_GESAMT-KTOSP = 'X'.
      ENDIF.
      DIFF_SALDO_GESAMT-PRBSE = 'X'.
*     Feld SBSEO enth lt Differenz ekbe/ekbz-saldo und bseg(off.)-saldo
      DIFF_SALDO_GESAMT-SBSEO = WERE_SALDO-DMBTR.
      DIFF_SALDO_GESAMT-DEBSO = DIFF_SALDO-VALUE.
      MODIFY DIFF_SALDO_GESAMT INDEX SY-TABIX FROM DIFF_SALDO_GESAMT.
    ENDIF.
  ENDIF.
ENDFORM.                               " AUSGABE_DIFF_SALDO
*&---------------------------------------------------------------------*
*&      Form  AUSGABE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE.

  READ TABLE DIFF_SALDO_GESAMT INDEX 1.
  IF SY-SUBRC NE 0.
    WRITE: /, 'No Differences found.'.
  ELSE.
    PERFORM AUSGABE_DIFF_KOPFZEILE.
*    perform it_we_re_menge_einfuegen.
    CLEAR DIFF_SALDO_GESAMT.
    LOOP AT DIFF_SALDO_GESAMT.
*      if not p_except is initial.                          "note 159770
*        if diff_saldo_gesamt-debso ne 0.                   "note 159770
*          perform ausnahmetabelle_fuellen.                 "note 159770
*        endif.                                             "note 159770
*      endif.                                               "note 159770
      PERFORM AUSGABE_DIFFERENZEN.
    ENDLOOP.
  ENDIF.
***********************************************************************
* Output of POs, where balance amount = 0, but balance value ne 0:
  PERFORM AUSGABE_IT_WE_RE_MENGE.

***********************************************************************
* Output of POs, where clearing error:
    IF I_AUGBL NE SPACE.
      PERFORM AUSGABE_IT_FALSCH_AUGBL.
    ENDIF.

***********************************************************************
* Output of POs, where kvsl2 is initial:
  READ TABLE IT_MERKE_KVSL2_SPACE INDEX 1.
    IF SY-SUBRC EQ 0.
      IT_MERKE_KVSL2_SPACE-EBELN = XEKBNK-EBELN.
      IT_MERKE_KVSL2_SPACE-EBELP = XEKBNK-EBELP.
      IT_MERKE_KVSL2_SPACE-BUKRS = T_EKPO-BUKRS.
      IT_MERKE_KVSL2_SPACE-KNUMV = XEKKO-KNUMV.
      IT_MERKE_KVSL2_SPACE-STUNR = XEKBNK-STUNR.
    SORT IT_MERKE_KVSL2_SPACE BY  EBELN EBELP.
    ULINE.
    WRITE: /, /, /'See note MQ215:' COLOR COL_TOTAL,
                  'kvsl2 is initial for these Purchase Orders:'
                   COLOR COL_TOTAL.
    WRITE: / , (10)'EBELN  ' COLOR COL_HEADING,
               (5)'EBELP' COLOR COL_HEADING,
               (4)'BUKRS' COLOR COL_HEADING,
               (10)'KNUMV' COLOR COL_HEADING,
               (10)'STUNR' COLOR COL_HEADING.

    LOOP AT IT_MERKE_KVSL2_SPACE.
      WRITE:  /(10) IT_MERKE_KVSL2_SPACE-EBELN COLOR COL_NORMAL,
               (5) IT_MERKE_KVSL2_SPACE-EBELP COLOR COL_NORMAL,
               (4)IT_MERKE_KVSL2_SPACE-BUKRS COLOR COL_NORMAL,
               (10)IT_MERKE_KVSL2_SPACE-KNUMV COLOR COL_NORMAL,
               (10)IT_MERKE_KVSL2_SPACE-STUNR COLOR COL_NORMAL.
    ENDLOOP.
  ENDIF.
ENDFORM.                               " AUSGABE
*&---------------------------------------------------------------------*
*&      Form  NACH_EWUMFPST_LAUF
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM NACH_EWUMFPST_LAUF USING EKBE_EKBZ.

  IF EKBE_EKBZ = 'EKBE'.
    IF DIFF_SALDO-VALUE IS INITIAL.
      SELECT * FROM EWUMMFI INTO CORRESPONDING FIELDS OF IT_EWUMMFI
                    WHERE  ZUONR = EKBE_SALDO-ZUONR
                    AND HKONT = EKBE_SALDO-HKONT
                    AND BUKRS = EKBE_SALDO-BUKRS
                    AND REPID = 'EWUMMPOH'
                    AND BELNR NE SPACE.
        IF SY-SUBRC =  0.
          DIFF_SALDO-VALUE =  IT_EWUMMFI-VALUE.
        ENDIF.
      ENDSELECT.
    ENDIF.
  ELSEIF EKBE_EKBZ = 'EKBZ'.
    IF DIFF_SALDO-VALUE IS INITIAL.
      SELECT * FROM EWUMMFI INTO CORRESPONDING FIELDS OF IT_EWUMMFI
                    WHERE  ZUONR = EKBZ_SALDO-ZUONR
                     AND HKONT = EKBZ_SALDO-HKONT
                    AND BUKRS = EKBZ_SALDO-BUKRS
                    AND REPID = 'EWUMMPOH'
                    AND BELNR NE SPACE.
        IF SY-SUBRC =  0.
          DIFF_SALDO-VALUE =  IT_EWUMMFI-VALUE.
        ENDIF.
      ENDSELECT.
    ENDIF.
  ENDIF.
ENDFORM.                               " NACH_EWUMFPST_LAUF
*&---------------------------------------------------------------------*
*&      Form  BELEGKOPF_MERKEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_XEKBE-EBELN  text                                          *
*      -->P_XEKBE-EBELP  text                                          *
*      -->P_XEKBE-VGABE  text                                          *
*----------------------------------------------------------------------*
FORM BELEGKOPF_MERKEN USING P_EBELN
                            P_EBELP
                            P_VGABE
                            P_BELNR.
  BKPF_FOUND = 'X'.
  CLEAR IT_BELEGE.
  IT_BELEGE-EBELN = P_EBELN.
  IT_BELEGE-EBELP = P_EBELP.
  IT_BELEGE-VGABE = P_VGABE.
  IT_BELEGE-BUKRS = DIFF_SALDO_OLD-BUKRS.
  IT_BELEGE-BELNR = BKPF-BELNR.
  IT_BELEGE-GJAHR = BKPF-GJAHR.
  IT_BELEGE-HKONT = DIFF_SALDO_OLD-HKONT.
  IT_BELEGE-KTOSL = DIFF_SALDO_OLD-KTOSL.
  IT_BELEGE-CPUDT = BKPF-CPUDT.                             "As
  IT_BELEGE-CPUTM = BKPF-CPUTM.                             "As
  IT_BELEGE-TCODE = BKPF-TCODE.                             "As
  IT_BELEGE-BELWE = P_BELNR.                                "As
  APPEND IT_BELEGE.






ENDFORM.                               " beleg_merken
*&---------------------------------------------------------------------*
*&      Form  ausnahmetabelle_fuellen
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSNAHMETABELLE_FUELLEN .


*  if not diff_saldo_gesamt-ebeln is initial.               "note 159770
*    if not diff_saldo_gesamt-ebelp is initial.             "note 159770
*      read table it_zausnekpo                              "note 159770
*         with key ebeln = diff_saldo_gesamt-ebeln          "note 159770
*                  ebelp = diff_saldo_gesamt-ebelp.         "note 159770
*      clear it_zausnekpo.                                  "note 159770
*      it_zausnekpo-ebeln = diff_saldo_gesamt-ebeln.        "note 159770
*      it_zausnekpo-ebelp = diff_saldo_gesamt-ebelp.        "note 159770
*      it_zausnekpo-repid = 'ZCHMMPOA'.                     "note 159770
*      if diff_saldo_gesamt-kzaus = 'X'.                    "note 159770
*        it_zausnekpo-reaso = 'CLEARING'.                   "note 159770
*      elseif diff_saldo_gesamt-kzaus = 'B'.                "note 159770
*        it_zausnekpo-reaso = 'BSEG not found'.             "note 159770
*      endif.                                               "note 159770
*      if diff_saldo_gesamt-accch = 'X'.                    "note 159770
*        it_zausnekpo-reaso = 'ACCOUNT CHANGED' .           "note 159770
*      endif.                                               "note 159770
*      if diff_saldo_gesamt-ktosp = 'X'.                    "note 159770
*       it_zausnekpo-reaso = 'R/2 ' .                      "note 159770
*      endif.                                               "note 159770
*      if diff_saldo_gesamt-werem = 'X'.                    "note 159770
*        it_zausnekpo-reaso = 'Balance amount = 0  ' .      "note 159770
*      endif.                                               "note 159770


*=======================================================================
* 1)   ONLY ENTRIES WITH CLEARING ERROR WILL BE WRITTEN IN ZAUSNEKPO:
*=======================================================================
*      if p_exclea ne space.                                "note 159770
*        if diff_saldo_gesamt-kzaus = 'X'.                  "note 159770
*          it_zausnekpo-reaso = 'CLEARING'.                 "note 159770
*          collect it_zausnekpo.                            "note 159770
*          modify zausnekpo from it_zausnekpo.              "note 159770
*        endif.                                             "note 159770
*=======================================================================
* 2)     ALL ENTRIES WITH BALANCE EKBE-BSEG (open) ne 0
*         will be written in zausnekpo:
*=======================================================================
*      elseif p_exclea is initial.                          "note 159770
*       collect it_zausnekpo.                              "note 159770
*        modify zausnekpo from it_zausnekpo.                "note 159770
*      endif.                                               "note 159770
*    endif.                                                 "note 159770
*  endif.                                                   "note 159770
ENDFORM.                               " ausnahmetabelle_fuellen
*&---------------------------------------------------------------------*
*&      Form  bsis_korrigieren
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM IT_BSEG_KORREKTUR_FUELLEN.

  PERFORM ZUORDNUNGSNUMMER_AUFBAUEN USING IT_BSEG-EBELN
                                           IT_BSEG-EBELP
                                           CHANGING ZUONR.
  IF SY-SUBRC = 0.
    CLEAR IT_BSEG_KORREKTUR.
    IT_BSEG_KORREKTUR = IT_BSEG.
    IT_BSEG_KORREKTUR-ZUONR = ZUONR.
    APPEND IT_BSEG_KORREKTUR.
  ENDIF.

ENDFORM.                               " bsis_korrigieren
*&---------------------------------------------------------------------*
*&      Form  BSIS_KORRIGIEREN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BSIS_KORRIGIEREN.
*Zurodnungsnummern in BSIS und BSEG korrigieren.

  LOOP AT IT_BSEG_KORREKTUR WHERE ZUONR NE SPACE.

    SELECT SINGLE * FROM BSEG
           WHERE BUKRS = IT_BSEG_KORREKTUR-BUKRS
           AND   BELNR = IT_BSEG_KORREKTUR-BELNR
           AND   GJAHR = IT_BSEG_KORREKTUR-GJAHR
           AND   BUZEI = IT_BSEG_KORREKTUR-BUZEI .
    IF SY-SUBRC = 0.
      IF BSEG-ZUONR NE IT_BSEG_KORREKTUR-ZUONR.
        BSEG-ZUONR = IT_BSEG_KORREKTUR-ZUONR.
        MODIFY BSEG.
      ENDIF.
* nur wenn bseg-Eintrag mit richtiger ZUONR gef llt,
*       soll bsis korrigiert werden.
      IF SY-SUBRC = 0.
        CLEAR XBSIS. REFRESH XBSIS.
        SELECT * FROM BSIS
         INTO CORRESPONDING FIELDS OF TABLE XBSIS
*       for all entries in it_bseg_korrektur
        WHERE BUKRS = IT_BSEG_KORREKTUR-BUKRS
        AND   HKONT = IT_BSEG_KORREKTUR-HKONT
        AND   GJAHR = IT_BSEG_KORREKTUR-GJAHR
        AND   BELNR = IT_BSEG_KORREKTUR-BELNR
        AND   BUZEI = IT_BSEG_KORREKTUR-BUZEI.
        IF SY-SUBRC = 0.
          READ TABLE XBSIS INDEX 1.
          IF XBSIS-ZUONR NE IT_BSEG_KORREKTUR-ZUONR.
            DELETE BSIS FROM XBSIS.
            IF SY-SUBRC = 0.
              XBSIS-ZUONR =  IT_BSEG_KORREKTUR-ZUONR.
              APPEND XBSIS.
              MODIFY BSIS FROM XBSIS.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDFORM.                               " BSIS_KORRIGIEREN
*&---------------------------------------------------------------------*
*&      Form  pruef_kontogeaendert
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM PRUEF_KONTOGEAENDERT.

  IF DIFF_SALDO_OLD-KTOSL = WRX.
    READ TABLE IT_BSEG WITH KEY
                                 BUKRS = IT_BELEGE-BUKRS
                                 BELNR = IT_BELEGE-BELNR
                                 GJAHR = IT_BELEGE-GJAHR
                                 EBELN = IT_BELEGE-EBELN
                                 EBELP = IT_BELEGE-EBELP
                                 HKONT = IT_BELEGE-HKONT
                                 KTOSL = WRX.
*   wenn kein Beleg zum richtigen Konto gefunden wurde:
    IF SY-SUBRC NE 0.
      LOOP AT IT_BSEG WHERE HKONT NE IT_BELEGE-HKONT.
        IF IT_BSEG-KTOSL = WRX.
          IF NOT I_DETAIL IS INITIAL.
            PERFORM IT_PROBLEM_FILL USING DIFF_SALDO_OLD-EBELN
                                          DIFF_SALDO_OLD-EBELP
                                          ' ' ' ' ' '.
            WRITE: / 'Document ', IT_BELEGE-BELNR, IT_BELEGE-GJAHR.
            WRITE: 'was not posted to account ', IT_BELEGE-HKONT.
            WRITE: 'but to another account:',  IT_BSEG-HKONT .
            IF IT_BSEG-AUGBL NE SPACE.
              WRITE: '(item already cleared).'.
            ENDIF.
          ENDIF.
          IF IT_BSEG-AUGBL = SPACE.
            ACCOUNT_CHANGED = 'X'.
          ENDIF.
        ENDIF.
      ENDLOOP.
    ENDIF.
*     loeschen der eintraege aus it_bseg wo ktosl = space oder
*     konto falsch:
    PERFORM KTOSL_SPACE_LOSCHEN.

  ELSEIF DIFF_SALDO_OLD-KTOSL = FRX.
    LOOP AT  IT_BSEG WHERE HKONT = IT_BELEGE-HKONT
                          AND      BUKRS = IT_BELEGE-BUKRS
                          AND      BELNR = IT_BELEGE-BELNR
                          AND      GJAHR = IT_BELEGE-GJAHR
                          AND      EBELN = IT_BELEGE-EBELN
                          AND      EBELP = IT_BELEGE-EBELP
                          AND      KTOSL  NE WRX.
    ENDLOOP.
    IF SY-SUBRC NE 0.
      LOOP AT IT_BSEG WHERE HKONT NE IT_BELEGE-HKONT
         AND KTOSL(2) EQ 'FR' AND AUGBL EQ SPACE.
        IF NOT I_DETAIL IS INITIAL.
          PERFORM EBELN_EBELP_AUSGEBEN USING DIFF_SALDO_OLD-EBELN
                                       DIFF_SALDO_OLD-EBELP.
          WRITE: / 'Document ', IT_BELEGE-BELNR, IT_BELEGE-GJAHR.
          WRITE: 'was not posted to account ', IT_BELEGE-HKONT.
          WRITE: 'but to another account:',  IT_BSEG-HKONT .
          WRITE: 'ktosl = ', IT_BSEG-KTOSL.
        ENDIF.
        ACCOUNT_CHANGED = 'X'.
      ENDLOOP.
    ENDIF.
    LOOP AT IT_BSEG WHERE HKONT NE IT_BELEGE-HKONT OR KTOSL = WRX.
      DELETE IT_BSEG .
    ENDLOOP.
  ENDIF.
ENDFORM.                               " pruef_kontogeaendert
*&---------------------------------------------------------------------*
*&      Form  bkpf_lesen
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_AWSYS  text
*      -->P_XEKBE_EBELN  text
*      -->P_XEKBE_EBELP  text
*      -->P_XEKBE_VGABE  text
*----------------------------------------------------------------------*
FORM BKPF_LESEN USING    P_AWSYS
                         P_EBELN
                         P_EBELP
                         P_VGABE
                         P_BELNR.

  IF P_AWSYS NE 'X'.
    SELECT BUKRS BELNR GJAHR TCODE
           INTO CORRESPONDING FIELDS OF BKPF
           FROM BKPF
           WHERE BUKRS = DIFF_SALDO_OLD-BUKRS
           AND AWTYP = AWTYP
           AND AWKEY = AWKEY
           AND AWSYS = P_AWSYS.
      IF SY-SUBRC = 0.
*         Belegkopf merken in Tabelle IT_BELEGE
        PERFORM BELEGKOPF_MERKEN USING P_EBELN
                                       P_EBELP
                                       P_VGABE
                                       P_BELNR.
      ENDIF.
    ENDSELECT.
  ELSE.
* ohne awsys suchen.
    SELECT BUKRS BELNR GJAHR TCODE
           INTO CORRESPONDING FIELDS OF BKPF
           FROM BKPF
           WHERE BUKRS = DIFF_SALDO_OLD-BUKRS
           AND AWTYP = AWTYP
           AND AWKEY = AWKEY.
      IF SY-SUBRC = 0.
*         Belegkopf merken in Tabelle IT_BELEGE
        PERFORM BELEGKOPF_MERKEN USING P_EBELN
                                       P_EBELP
                                       P_VGABE
                                       P_BELNR.
      ENDIF.
    ENDSELECT.
  ENDIF.
ENDFORM.                               " BKPF_LESEN
*&---------------------------------------------------------------------*
*&      Form  pruef_ausgl_manuell
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM PRUEF_AUSGL_MANUELL.

  CLEAR IT_BSEG_AUGBL. REFRESH IT_BSEG_AUGBL.

  LOOP AT IT_BSEG WHERE AUGBL NE SPACE.
    IF IT_BSEG-SHKZG = 'H'.
      IT_BSEG-DMBTR = 0 - IT_BSEG-DMBTR.
    ENDIF.
    MOVE-CORRESPONDING IT_BSEG TO IT_BSEG_AUGBL.
    COLLECT IT_BSEG_AUGBL.
  ENDLOOP.
  LOOP AT IT_BSEG_AUGBL.
    IF IT_BSEG_AUGBL-DMBTR NE 0.
      MOVE-CORRESPONDING IT_BSEG_AUGBL TO IT_FALSCH_AUGBL.
      IT_FALSCH_AUGBL-EBELN = DIFF_SALDO_OLD-EBELN.
      IT_FALSCH_AUGBL-EBELP = DIFF_SALDO_OLD-EBELP.
      APPEND IT_FALSCH_AUGBL.
*      WRITE: /,'Clearing error: document', IT_BSEG_AUGBL-AUGBL .

    ENDIF.
  ENDLOOP.
ENDFORM.                               " pruef_ausgl_manuell
*&---------------------------------------------------------------------*
*&      Form  ausgabe_it_falsch_augbl
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_IT_FALSCH_AUGBL.

  READ TABLE IT_FALSCH_AUGBL INDEX 1.

  IF SY-SUBRC = 0.
    PERFORM GJAHR_AUGBL_HOLEN.
    SORT IT_FALSCH_AUGBL BY GJAHR DESCENDING EBELN EBELP.
    ULINE.
    WRITE: /, /, /'CLEARING ERROR because of manual postings'
                   COLOR COL_TOTAL.
    WRITE:/'These documents caused the clearing error:' COLOR COL_TOTAL.
    WRITE: / , (10)'EBELN     ' COLOR COL_HEADING,
              (5)'EBELP' COLOR COL_HEADING,
              (10)'BELNR' COLOR COL_HEADING,
              (6)'GJAHR' COLOR COL_HEADING,
              (10)'DMBTR     ' COLOR COL_HEADING.
    LOOP AT IT_FALSCH_AUGBL.
      WRITE:  /(10) IT_FALSCH_AUGBL-EBELN COLOR COL_NORMAL,
               (5) IT_FALSCH_AUGBL-EBELP COLOR COL_NORMAL,
               (10)IT_FALSCH_AUGBL-AUGBL COLOR COL_NORMAL,
               (6)IT_FALSCH_AUGBL-GJAHR COLOR COL_NORMAL,
               (10)IT_FALSCH_AUGBL-DMBTR COLOR COL_NORMAL.
    ENDLOOP.
  ENDIF.

ENDFORM.                               " ausgabe_it_falsch_augbl
*&---------------------------------------------------------------------*
*&      Form  ausgabe_diff_kopfzeile
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_DIFF_KOPFZEILE.

*  READ TABLE DIFF_SALDO_GESAMT INDEX 1.
*  IF SY-SUBRC NE 0.
*    WRITE: /, 'No Differences found.'.
*  ELSE.
*    ULINE.
  WRITE: /, /, /'Differences between EKBE/EKBZ and BSIS, BSEG: '
         COLOR COL_TOTAL.
  WRITE: / , (10)'Purchase  '     COLOR COL_HEADING,
             (5) 'Item '          COLOR COL_HEADING,
             (5) 'Comp.'          COLOR COL_HEADING,
             (10)'Account   '     COLOR COL_HEADING,
             (5) 'KTOSL'          COLOR COL_HEADING,
             (13)'Balance in '    COLOR COL_HEADING,
             (13)'Balance in '    COLOR COL_HEADING,
             (13)'Difference  '   COLOR COL_HEADING,
             (5) 'SHKZG'          COLOR COL_HEADING,
             (13)'Balance in'     COLOR COL_HEADING,
             (13)'Difference   '  COLOR COL_HEADING,
             (13)'Balance in '  COLOR COL_HEADING,
             (13)'Difference   '  COLOR COL_HEADING,
             'Remarks '           COLOR COL_HEADING.


  WRITE:    /(10)'Order     '     COLOR COL_HEADING,
             (5) '     '          COLOR COL_HEADING,
             (5) 'Code '          COLOR COL_HEADING,
             (10)' '               COLOR COL_HEADING,
             (5) ' '               COLOR COL_HEADING,
             (13)'EKBE/EKBZ'      COLOR COL_HEADING,
             (13)'BSIS'        COLOR COL_HEADING,
             (13)'EKBE/Z-BSIS'    COLOR COL_HEADING,
             (5) ' '              COLOR COL_HEADING,
             (13)'BSEG (open)'    COLOR COL_HEADING,
             (13)'EKBE-BSEG(op)'  COLOR COL_HEADING,
             (13)'BSEG (all)'     COLOR COL_HEADING,
             (13)'EKBE-BSEG(al)'  COLOR COL_HEADING.



ENDFORM.                               " ausgabe_diff_kopfzeile
*&---------------------------------------------------------------------*
*&      Form  ausgabe_differenzen
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_DIFFERENZEN.

  WRITE:  /(10) DIFF_SALDO_GESAMT-EBELN COLOR COL_NORMAL,
           (5)DIFF_SALDO_GESAMT-EBELP COLOR COL_NORMAL,
           (5)DIFF_SALDO_GESAMT-BUKRS COLOR COL_NORMAL,
           (10)DIFF_SALDO_GESAMT-HKONT COLOR COL_NORMAL,
           (5)DIFF_SALDO_GESAMT-KTOSL COLOR COL_NORMAL,
           (13)DIFF_SALDO_GESAMT-SEKBE COLOR COL_NORMAL,
           (13)DIFF_SALDO_GESAMT-SBSIS COLOR COL_NORMAL,
           (13)DIFF_SALDO_GESAMT-DEBSI COLOR COL_NORMAL,
           (5)DIFF_SALDO_GESAMT-SHKZ1 COLOR COL_NORMAL.
  IF DIFF_SALDO_GESAMT-PRBSE = 'X'.

    WRITE: (13)DIFF_SALDO_GESAMT-SBSEO COLOR COL_NORMAL.
    IF DIFF_SALDO_GESAMT-DEBSO NE 0.
      WRITE:  (13)DIFF_SALDO_GESAMT-DEBSO COLOR COL_NEGATIVE.
    ELSE.
      WRITE:  (13)DIFF_SALDO_GESAMT-DEBSO COLOR COL_NORMAL.
    ENDIF.
    WRITE:  (13)DIFF_SALDO_GESAMT-SBSEG COLOR COL_NORMAL,
         (13)DIFF_SALDO_GESAMT-DEBSG COLOR COL_NORMAL.
    IF DIFF_SALDO_GESAMT-KZAUS = 'X'.
      WRITE: 'ERROR IN CLEARING' COLOR COL_NEGATIVE.
    ELSEIF DIFF_SALDO_GESAMT-KZAUS = 'B'.
      WRITE: 'BSEG not found' COLOR COL_NEGATIVE.
    ENDIF.
    IF DIFF_SALDO_GESAMT-ACCCH = 'X'.
      WRITE: 'ACCOUNT ChANGED' COLOR COL_NEGATIVE.
    ENDIF.
    IF DIFF_SALDO_GESAMT-KTOSP = 'X'.
      WRITE: 'R/2 ' COLOR COL_NEGATIVE.
    ENDIF.
    IF DIFF_SALDO_GESAMT-WEREM = 'X'.
      WRITE: 'Balance amount = 0  ' COLOR COL_NEGATIVE.
    ENDIF.



  ENDIF.

ENDFORM.                               " ausgabe_differenzen
*&---------------------------------------------------------------------*
*&      Form  AUGABE_DETAIL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUGABE_DETAIL.

  PERFORM EKBE_EKBZ_EINLESEN.
  IF DIFF_SALDO_OLD-KTOSL = 'WRX'.
    PERFORM AUSGABE_EKBE_EKBZ_BSIS_BSAS
                       USING DIFF_SALDO_OLD-EBELN
                             DIFF_SALDO_OLD-EBELP
                             DIFF_SALDO_OLD-BUKRS
                             DIFF_SALDO_OLD-HKONT
                             DIFF_SALDO_OLD-ZUONR
                             T_EKBE.
  ELSE.
    PERFORM AUSGABE_EKBE_EKBZ_BSIS_BSAS
                       USING DIFF_SALDO_OLD-EBELN
                             DIFF_SALDO_OLD-EBELP
                             DIFF_SALDO_OLD-BUKRS
                             DIFF_SALDO_OLD-HKONT
                             DIFF_SALDO_OLD-ZUONR
                            T_EKBZ.
  ENDIF.
  PERFORM AUSGABE_GESAMT_BSEG .
  IF DIFF_SALDO_OLD-EBELN = DIFF_SALDO_GESAMT-EBELN
   AND DIFF_SALDO_OLD-EBELP = DIFF_SALDO_GESAMT-EBELP.
    PERFORM AUSGABE_DIFF_KOPFZEILE.
    PERFORM AUSGABE_DIFFERENZEN.
  ENDIF.
  WRITE: /,/.
  ULINE.
  WRITE: /,/.


ENDFORM.                               " AUGABE_DETAIL
*&---------------------------------------------------------------------*
*&      Form  ausgabe_ekbe_kopf
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_EKBE_KOPF USING EKBE_EKBZ.

  READ TABLE XEKBE_2 INDEX 1.
  IF SY-SUBRC EQ 0.
    SORT XEKBE_2 BY BUDAT BELNR BUZEI.
    IF NOT I_DETAIL IS INITIAL.
      WRITE: /, / 'Purchase order: ' COLOR COL_NEGATIVE.
      WRITE: DIFF_SALDO_OLD-EBELN COLOR COL_NEGATIVE.
      WRITE: 'Item: 'COLOR COL_NEGATIVE .
      WRITE: DIFF_SALDO_OLD-EBELP COLOR COL_NEGATIVE , / .
      WRITE: 'company code:', DIFF_SALDO_OLD-BUKRS COLOR COL_NEGATIVE.
      WRITE: /, /,  'Table' COLOR COL_TOTAL ,
                          EKBE_EKBZ COLOR COL_TOTAL ,
                      'sorted by budat:' COLOR COL_TOTAL .
      WRITE: /(10) 'BELNR      ' COLOR COL_HEADING,
                 (5)'BUZEI ' COLOR COL_HEADING,
                 (5)'VGABE ' COLOR COL_HEADING,
                 (13)'DMBTR/AREWR ' COLOR COL_HEADING,
                 (5)'SHKZG' COLOR COL_HEADING,
                 (8)'BUDAT ' COLOR COL_HEADING,
                 (5)'GJAHR            ' COLOR COL_HEADING,
                 (13)'MENGE  ' COLOR COL_HEADING,
                 (10)'CPUDT      ' COLOR COL_HEADING,
                 (8)'CPUTM' COLOR COL_HEADING.
    ENDIF.
  ENDIF.
ENDFORM.                               " ausgabe_ekbe_kopf

*&---------------------------------------------------------------------*
*&      Form  ausgabe_ekbe
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_EKBE.

  LOOP AT XEKBE_2 WHERE VGABE = '1' OR VGABE = '2' OR VGABE = '3'
                  OR VGABE = '6'.
    WRITE: /(10) XEKBE_2-BELNR COLOR COL_NORMAL,
              (5)XEKBE_2-BUZEI COLOR COL_NORMAL,
              (5)XEKBE_2-VGABE COLOR COL_NORMAL.
    IF XEKBE_2-VGABE = '1' OR XEKBE_2-VGABE = '6' .
      WRITE: (13)XEKBE_2-DMBTR COLOR COL_NORMAL.
    ELSE.
      WRITE: (13)XEKBE_2-AREWR COLOR COL_NORMAL.
    ENDIF.
    WRITE: (5)XEKBE_2-SHKZG COLOR COL_NORMAL,
      (8)XEKBE_2-BUDAT COLOR COL_NORMAL,
      (5)XEKBE_2-GJAHR COLOR COL_NORMAL,
      (13)XEKBE_2-MENGE COLOR COL_NORMAL,
      (10)XEKBE_2-CPUDT COLOR COL_NORMAL,
      (8)XEKBE_2-CPUTM COLOR COL_NORMAL.

  ENDLOOP.
ENDFORM.                               " ausgabe_ekbe
*&---------------------------------------------------------------------*
*&      Form  ausgabe_ekbz_kopf
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_EKBZ_KOPF USING EKBE_EKBZ.

  READ TABLE XEKBZ_2 INDEX 1.
  IF SY-SUBRC EQ 0.
    SORT XEKBZ_2 BY BUDAT BELNR BUZEI.
*      write: /, /, '*************************************************'.
    WRITE: /, /,  'Table' COLOR COL_TOTAL ,
                        EKBE_EKBZ COLOR COL_TOTAL ,
                    'sorted by budat:' COLOR COL_TOTAL .

    WRITE: /,  (10)'BELNR      ' COLOR COL_HEADING,
               (5)'BUZEI ' COLOR COL_HEADING,
               (5)'VGABE ' COLOR COL_HEADING,
               (13)'DMBTR/AREWR ' COLOR COL_HEADING,
               (5)'SHKZG' COLOR COL_HEADING,
               (8)'BUDAT ' COLOR COL_HEADING,
               (5)'GJAHR            ' COLOR COL_HEADING,
               (13)'MENGE  ' COLOR COL_HEADING,
               (8)'CPUDT      ' COLOR COL_HEADING,
               (6)'CPUTM' COLOR COL_HEADING.
  ENDIF.

ENDFORM.                               " ausgabe_ekbz_kopf

*&---------------------------------------------------------------------*
*&      Form  ausgabe_ekbz
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_EKBZ.

  LOOP AT XEKBZ_2 WHERE VGABE = '1' OR VGABE = '2' OR VGABE = '3'
          OR VGABE = '6'.
    WRITE: /(10) XEKBZ_2-BELNR COLOR COL_NORMAL,
              (5)XEKBZ_2-BUZEI COLOR COL_NORMAL,
              (5)XEKBZ_2-VGABE COLOR COL_NORMAL.
    IF XEKBZ_2-VGABE = '1' OR XEKBZ_2-VGABE = '6' .
      WRITE: (13)XEKBZ_2-DMBTR COLOR COL_NORMAL.
    ELSE.
      WRITE: (13)XEKBZ_2-AREWR COLOR COL_NORMAL.
    ENDIF.
    WRITE: (5)XEKBZ_2-SHKZG COLOR COL_NORMAL,
      (8)XEKBZ_2-BUDAT COLOR COL_NORMAL,
      (5)XEKBZ_2-GJAHR COLOR COL_NORMAL,
      (13)XEKBZ_2-MENGE COLOR COL_NORMAL,
      (8)XEKBZ_2-CPUDT COLOR COL_NORMAL,
      (6)XEKBZ_2-CPUTM COLOR COL_NORMAL.
  ENDLOOP.

ENDFORM.                               " ausgabe_ekbz
*&---------------------------------------------------------------------*
*&      Form  BSIS_BSAS_EINLESEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BSIS_BSAS_EINLESEN.

  CLEAR XBSIS. CLEAR XBSAS. REFRESH XBSIS. REFRESH XBSAS.
  SELECT * FROM BSIS APPENDING TABLE XBSIS
         WHERE  BUKRS = DIFF_SALDO_OLD-BUKRS
         AND  HKONT = DIFF_SALDO_OLD-HKONT
         AND  ZUONR = DIFF_SALDO_OLD-ZUONR.

  SELECT * FROM BSAS APPENDING TABLE XBSAS
         WHERE  BUKRS = DIFF_SALDO_OLD-BUKRS
         AND  HKONT = DIFF_SALDO_OLD-HKONT
         AND  ZUONR = DIFF_SALDO_OLD-ZUONR.

  SORT XBSIS BY BUDAT BELNR.
  SORT XBSAS BY BUDAT BELNR.

ENDFORM.                               " BSIS_BSAS_EINLESEN

*&---------------------------------------------------------------------*
*&      Form  AUSGABE_BSIS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_BSIS.



  SORT XBSIS BY BUDAT BELNR BUZEI.
  WRITE: /, / 'Table BSIS:  ' COLOR COL_TOTAL.
  WRITE: /(10) 'BELNR' COLOR COL_HEADING,
           (5)'BUZEI' COLOR COL_HEADING,
           (5)'BLART' COLOR COL_HEADING,
           (13)'DMBTR' COLOR COL_HEADING,
           (5)'SHKZG' COLOR COL_HEADING,
           (8)'BUDAT' COLOR COL_HEADING,
           (10)'HKONT' COLOR COL_HEADING,
           (5)'bschl' COLOR COL_HEADING.

  READ TABLE XBSIS INDEX 1.
  IF SY-SUBRC EQ 0.
    LOOP AT XBSIS.
      WRITE: /(10) XBSIS-BELNR COLOR COL_NORMAL,
            (5)XBSIS-BUZEI COLOR COL_NORMAL,
            (5)XBSIS-BLART COLOR COL_NORMAL,
            (13)XBSIS-DMBTR COLOR COL_NORMAL,
            (5)XBSIS-SHKZG COLOR COL_NORMAL,
            (8)XBSIS-BUDAT COLOR COL_NORMAL,
            (10)XBSIS-HKONT COLOR COL_NORMAL,
            (5)XBSIS-BSCHL COLOR COL_NORMAL.
*        PERFORM BKPF_SUCHEN TABLES XBSIS
*                        USING diff_saldo_old-BUKRS.
    ENDLOOP.
  ELSE.
    NO_FOUND_BSIS =  'x'.
    WRITE: /  'No BSIS-entries found for account' ,
               DIFF_SALDO_OLD-HKONT,   'and allocation', ZUONR.
  ENDIF.
ENDFORM.                               " AUSGABE_BSIS

*&---------------------------------------------------------------------*
*&      Form  AUSGABE_BSAS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_BSAS.



  SORT XBSAS BY BUDAT BELNR BUZEI.
  WRITE: /, / 'Table BSAS:  ' COLOR COL_TOTAL.
  WRITE: /(10) 'BELNR' COLOR COL_HEADING,
           (5)'BUZEI' COLOR COL_HEADING,
           (5)'BLART' COLOR COL_HEADING,
           (13)'DMBTR' COLOR COL_HEADING,
           (5)'SHKZG' COLOR COL_HEADING,
           (8)'BUDAT' COLOR COL_HEADING,
           (10)'HKONT' COLOR COL_HEADING,
           (5)'bschl' COLOR COL_HEADING.

  READ TABLE XBSAS INDEX 1.
  IF SY-SUBRC EQ 0.
    LOOP AT XBSAS.
      WRITE: /(10) XBSAS-BELNR COLOR COL_NORMAL,
           (5)XBSAS-BUZEI COLOR COL_NORMAL,
           (5)XBSAS-BLART COLOR COL_NORMAL,
           (13)XBSAS-DMBTR COLOR COL_NORMAL,
           (5)XBSAS-SHKZG COLOR COL_NORMAL,
           (8)XBSAS-BUDAT COLOR COL_NORMAL,
           (10)XBSAS-HKONT COLOR COL_NORMAL,
           (5)XBSAS-BSCHL COLOR COL_NORMAL.
*        PERFORM BKPF_SUCHEN TABLES XBSAS
*                        USING diff_saldo_old-BUKRS.
    ENDLOOP.
  ELSE.
    NO_FOUND_BSAS =  'x'.
    WRITE: /  'No BSAS-entries found for account' ,
               DIFF_SALDO_OLD-HKONT, 'and allocation', ZUONR.
  ENDIF.

ENDFORM.                               " AUSGABE_BSAS
*&---------------------------------------------------------------------*
*&      Form  pruef_falsch_ausgeglichen
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM PRUEF_FALSCH_AUSGEGLICHEN.

  READ TABLE DIFF_SALDO_GESAMT
            WITH KEY EBELN = DIFF_SALDO_OLD-EBELN
                     EBELP = DIFF_SALDO_OLD-EBELP
                     HKONT = DIFF_SALDO_OLD-HKONT
                     BUKRS = DIFF_SALDO_OLD-BUKRS
                     KTOSL = DIFF_SALDO_OLD-KTOSL
                     BINARY SEARCH.
  IF SY-SUBRC = 0.
    INDEX_DIFF_SALDO_GESAMT = SY-TABIX.
* Diff_saldo_gesamt fuellen
    LOOP AT IT_BSEG.
      IF IT_BSEG-SHKZG = 'H'.
        IT_BSEG-DMBTR = 0 - IT_BSEG-DMBTR.
      ENDIF.
      MOVE-CORRESPONDING IT_BSEG TO WERE_SALDO_GESAMT.
      CLEAR WERE_SALDO_GESAMT-ZUONR.
      WERE_SALDO_GESAMT-KTOSL = DIFF_SALDO_OLD-KTOSL.
      COLLECT WERE_SALDO_GESAMT.
*  PERFORM PRUEF_FALSCH_AUSGEGLICHEN_EKBE.
    ENDLOOP.
    READ TABLE WERE_SALDO_GESAMT INDEX 1.
    DIFF_SALDO_GESAMT-PRBSE = 'X'.
    DIFF_SALDO_GESAMT-SBSEG = WERE_SALDO_GESAMT-DMBTR.
    DIFF_SALDO_GESAMT-DEBSG = DIFF_SALDO_GESAMT-SEKBE -
                                DIFF_SALDO_GESAMT-SBSEG.
    IF   DIFF_SALDO_GESAMT-DEBSG = 0
    AND DIFF_SALDO_GESAMT-DEBSO NE 0.
      IF DIFF_SALDO_GESAMT-KZAUS IS INITIAL.
*     nur fuellen, wenn kzaus ungleich 'B', d.h. wenn alle Belege da
        DIFF_SALDO_GESAMT-KZAUS = 'X'.
      ENDIF.
    ENDIF.
    MODIFY DIFF_SALDO_GESAMT INDEX INDEX_DIFF_SALDO_GESAMT
                             FROM DIFF_SALDO_GESAMT.

  ENDIF.
  IF SY-SUBRC EQ 0.
    IF I_AUGBL NE SPACE.
      PERFORM PRUEF_AUSGL_MANUELL.
    ENDIF.
  ENDIF.
*    ELSEIF SY-SUBRC NE 0.
**       kein Bseg-Eintrag existiert
*      WERE_SALDO_GESAMT-DMBTR = 0.
*      WERE_SALDO_GESAMT-BUKRS = DIFF_SALDO_OLD-BUKRS.
*      WERE_SALDO_GESAMT-HKONT = DIFF_SALDO_OLD-HKONT.
*      WERE_SALDO_GESAMT-KTOSL = DIFF_SALDO_OLD-KTOSL.
*      APPEND WERE_SALDO_GESAMT.
*    ENDIF.                             "asneu
*      ENDIF.
*    ELSEIF SY-SUBRC NE 0.
**       kein Bseg-Eintrag existiert
*      WERE_SALDO_GESAMT-DMBTR = 0.
*      WERE_SALDO_GESAMT-BUKRS = DIFF_SALDO_OLD-BUKRS.
*      WERE_SALDO_GESAMT-HKONT = DIFF_SALDO_OLD-HKONT.
*      WERE_SALDO_GESAMT-KTOSL = DIFF_SALDO_OLD-KTOSL.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  GJAHR_AUGBL_HOLEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GJAHR_AUGBL_HOLEN.

  CLEAR IT_BELEGE.
  IF I_AUGBL NE SPACE.
    LOOP AT IT_FALSCH_AUGBL.
      SELECT GJAHR FROM BKPF
             INTO CORRESPONDING FIELDS OF IT_BELEGE
             WHERE BUKRS = IT_FALSCH_AUGBL-BUKRS
             AND BELNR = IT_FALSCH_AUGBL-AUGBL.
        IT_FALSCH_AUGBL-GJAHR = IT_BELEGE-GJAHR.
        IF SY-SUBRC = 0.
          MODIFY IT_FALSCH_AUGBL FROM IT_FALSCH_AUGBL.
        ENDIF.
      ENDSELECT.
    ENDLOOP.
  ENDIF.

ENDFORM.                               " GJAHR_AUGBL_HOLEN
*&---------------------------------------------------------------------*
*&      Form  EBELN_EBELP_AUSGEBEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
* Purchase order und Item soll nur einmal pro Bestellposition
* ausgegeben werden => daher Abfrage of ebeln_output noch space.

FORM EBELN_EBELP_AUSGEBEN USING P_EBELN P_EBELP.

  IF EBELN_OUTPUT = SPACE.
    WRITE: /,'Purchase order:', P_EBELN,
           'Item: ', P_EBELP.
    EBELN_OUTPUT = 'X'.
  ENDIF.


ENDFORM.                               " EBELN_EBELP_AUSGEBEN

*&---------------------------------------------------------------------*
*&      Form  clear_fields
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CLEAR_FIELDS.

  CLEAR NO_CHECK_BSEG.
  CLEAR ACCOUNT_CHANGED.
  CLEAR EBELN_OUTPUT.
  CLEAR KTOSL_SPACE.

ENDFORM.                               " clear_fields
*&---------------------------------------------------------------------*
*&      Form  KTOSL_SPACE_LOSCHEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM KTOSL_SPACE_LOSCHEN.

* die eintraege in it_bseg mit ktosl = space und anderem konto
* muessen wieder geloescht werden.

  LOOP AT IT_BSEG WHERE KTOSL NE 'WRX' OR HKONT NE IT_BELEGE-HKONT .
    IF KTOSL_SPACE = SPACE AND it_BSEG-ktosl = space.
      IF NOT I_DETAIL IS INITIAL.
*           falls bseg-ktosl = space soll meldung ausgegeben werden
        PERFORM EBELN_EBELP_AUSGEBEN USING DIFF_SALDO_OLD-EBELN
                                      DIFF_SALDO_OLD-EBELP.
        WRITE: / 'Document ', IT_BELEGE-BELNR, IT_BELEGE-GJAHR.
        WRITE: 'account: ', IT_BSEG-HKONT.
        WRITE: 'KTOSL is space => posted in R/2 ?'.
      ENDIF.
      KTOSL_SPACE = 'X'.
    ENDIF.
    delete it_bseg.
  ENDLOOP.

ENDFORM.                               " KTOSL_SPACE_LOSCHEN
*&---------------------------------------------------------------------*
*&      Form  PRUEF_WE_RE_MENGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_P_EKB  text                                                *
*      -->P_EKBE_SALDO-BUKRS  text                                     *
*      -->P_EKBE_SALDO-EBELN  text                                     *
*      -->P_EKBE_SALDO-EBELP  text                                     *
*      -->P_EKBE_SALDO-HWERT  text                                     *
*----------------------------------------------------------------------*
FORM MERKE_WE_RE_MENGE USING    P_EKB
                                P_BUKRS
                                P_EBELN
                                P_EBELP
                                P_HWERT
                                P_KTOSL.
  IT_WE_RE_MENGE-BUKRS = P_BUKRS.
  IT_WE_RE_MENGE-EBELN = P_EBELN.
  IT_WE_RE_MENGE-EBELP = P_EBELP.
  IT_WE_RE_MENGE-SALDO = P_HWERT.
  IT_WE_RE_MENGE-KTOSL = P_KTOSL.
  APPEND IT_WE_RE_MENGE.
ENDFORM.                               " PRUEF_WE_RE_MENGE
*&---------------------------------------------------------------------*
*&      Form  AUSGABE_IT_WE_RE_MENGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM AUSGABE_IT_WE_RE_MENGE.

  READ TABLE IT_WE_RE_MENGE INDEX 1.
  IF SY-SUBRC = 0.
    SORT IT_WE_RE_MENGE BY  EBELN EBELP.
    ULINE.
    WRITE: /, /, /'See note 175815: Balance in EKBE/EKBZ is not 0'
                   COLOR COL_TOTAL,
                  'but the balance of the amount is 0:' COLOR COL_TOTAL.
    WRITE: / , (10)'EBELN     ' COLOR COL_HEADING,
               (5)'EBELP' COLOR COL_HEADING,
               (4)'BUKRS' COLOR COL_HEADING,
               (10)'Balance    ' COLOR COL_HEADING.
    LOOP AT IT_WE_RE_MENGE.
      WRITE:  /(10) IT_WE_RE_MENGE-EBELN COLOR COL_NORMAL,
               (5) IT_WE_RE_MENGE-EBELP COLOR COL_NORMAL,
               (4)IT_WE_RE_MENGE-BUKRS COLOR COL_NORMAL,
               (10)IT_WE_RE_MENGE-SALDO COLOR COL_NORMAL.
    ENDLOOP.
  ENDIF.

ENDFORM.                               " AUSGABE_IT_WE_RE_MENGE
*&---------------------------------------------------------------------*
*&      Form  IT_WE_RE_MENGE_EINFUEGEN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM IT_WE_RE_MENGE_EINFUEGEN USING P_EBELN
                                    P_EBELP
                                    P_KTOSL.

  READ TABLE IT_WE_RE_MENGE WITH KEY  EBELN = P_EBELN
                                      EBELP = P_EBELP
                                      KTOSL = P_KTOSL.
  IF SY-SUBRC = 0.
    READ TABLE DIFF_SALDO_GESAMT WITH KEY
                         EBELN = IT_WE_RE_MENGE-EBELN
                         EBELP = IT_WE_RE_MENGE-EBELP
                         KTOSL = IT_WE_RE_MENGE-KTOSL.
    IF SY-SUBRC = 0.
      DIFF_SALDO_GESAMT-WEREM = 'X'.
      MODIFY DIFF_SALDO_GESAMT INDEX SY-TABIX.
    ENDIF.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  PRUEF_MENGENSALDO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_1706   text                                                *
*      -->P_EKBE_SALDO_HWERT  text                                     *
*----------------------------------------------------------------------*
FORM PRUEF_MENGENSALDO USING    P_EKB
                                P_SALDO_HWERT.
  DATA: HWERT LIKE EKBE_SALDO-HWERT.
  DATA: MENGE LIKE EKBE_SALDO-MENGE.

* EKBE:
  IF P_EKB = 'EKBE'.
    READ TABLE XEKBEZ INDEX 1.

    IF SY-SUBRC = 0 AND T_EKPO-WEBRE NE SPACE.
      LOOP AT XEKBEZ WHERE ZEKKN = SPACE.
        CLEAR HWERT. CLEAR MENGE.
        HWERT  = XEKBEZ-AREWR - XEKBEZ-WEWRT.
        MENGE  = XEKBEZ-REMNG - XEKBEZ-WEMNG.
        IF ( MENGE = 0 ) AND ( HWERT NE 0 ).
          PERFORM MERKE_WE_RE_MENGE USING 'EKBE'
                                    EKBE_SALDO-BUKRS
                                    EKBE_SALDO-EBELN
                                    EKBE_SALDO-EBELP
                                    HWERT
                                    EKBE_SALDO-KTOSL.
          RESULT = 'W'.
          P_SALDO_HWERT  = P_SALDO_HWERT - HWERT.
          POS_KORR-EBELN = T_EKPO-EBELN.
          POS_KORR-EBELP = T_EKPO-EBELP.
          APPEND POS_KORR.
        ENDIF.
      ENDLOOP.
    ELSE.
      PERFORM MERKE_WE_RE_MENGE USING 'EKBE'
                                      EKBE_SALDO-BUKRS
                                      EKBE_SALDO-EBELN
                                      EKBE_SALDO-EBELP
                                      EKBE_SALDO-HWERT
                                      EKBE_SALDO-KTOSL.
      P_SALDO_HWERT = 0.
      POS_KORR-EBELN = T_EKPO-EBELN.
      POS_KORR-EBELP = T_EKPO-EBELP.
      APPEND POS_KORR.
    ENDIF.
  ENDIF.

* EKBZ:
  IF P_EKB = 'EKBZ'.
    PERFORM MERKE_WE_RE_MENGE USING 'EKBZ'
                                    EKBE_SALDO-BUKRS
                                    EKBE_SALDO-EBELN
                                    EKBE_SALDO-EBELP
                                    EKBE_SALDO-HWERT
                                    EKBE_SALDO-KTOSL.
    RESULT = 'W'.
    P_SALDO_HWERT = 0.
    POS_KORR-EBELN = T_EKPO-EBELN.
    POS_KORR-EBELP = T_EKPO-EBELP.
    READ TABLE YEK08RN WITH KEY EBELN = EKBZ_SALDO-EBELN
                                EBELP = EKBZ_SALDO-EBELP.
    POS_KORR-WEBRE  =  YEK08RN-WEBRE.
    COLLECT POS_KORR.
  ENDIF.

ENDFORM.                               " PRUEF_MENGENSALDO
*&---------------------------------------------------------------------*
*&      Form  FIND_KVSL2
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_XEKKO_EBELN  text
*      -->P_XEKBZ_KSCHL  text
*      -->P_XEKBNK_STUNR  text
*      -->P_XEKBNK_ZAEHK  text
*----------------------------------------------------------------------*
FORM FIND_KVSL2 USING    P_XEKKO_EBELN
                         P_XEKBZ_KSCHL
                         P_XEKBNK_STUNR
                         P_XEKBNK_ZAEHK
                         P_XEKBNK-KVSL1
                         P_XEKBNK-KVSL2.

  TABLES: T683S.


  CLEAR   P_XEKBNK-KVSL1. CLEAR P_XEKBNK-KVSL2.
  SELECT  * FROM EKKO WHERE EBELN =   P_XEKKO_EBELN.
    SELECT * FROM T683S WHERE KVEWE = 'A'
                          AND KAPPL = 'M'
                          AND KALSM = EKKO-KALSM
                          AND STUNR = P_XEKBNK_STUNR
*                          and zaehk = p_xekbnk_zaehk
                          AND KSCHL = P_XEKBZ_KSCHL.
      IF SY-SUBRC = 0.
        P_XEKBNK-KVSL1 = T683S-KVSL1.
        P_XEKBNK-KVSL2 = T683S-KVSL2.
      ENDIF.
    ENDSELECT.
  ENDSELECT.

ENDFORM.                               " FIND_KVSL2
*&---------------------------------------------------------------------*
*&      Form  PRUEF_USEREXIT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM PRUEF_USEREXIT.

*     Importing Parameters
  DATA: BEGIN OF IF_IMPORT OCCURS 15.
          INCLUDE STRUCTURE RSIMP.
  DATA: END OF IF_IMPORT.
*     Changing Parameters
  DATA: BEGIN OF IF_CHANGE OCCURS 15.
          INCLUDE STRUCTURE RSCHA.
  DATA: END OF IF_CHANGE.
*     Exporting parameters
  DATA: BEGIN OF IF_EXPORT OCCURS 15.
          INCLUDE STRUCTURE RSEXP.
  DATA: END OF IF_EXPORT.
*     tables parameters
  DATA: BEGIN OF IF_TABLES OCCURS 15.
          INCLUDE STRUCTURE RSTBL.
  DATA: END OF IF_TABLES.
*     Exception
  DATA: BEGIN OF IF_EXCEPT OCCURS 15.
          INCLUDE STRUCTURE RSEXC.
  DATA: END OF IF_EXCEPT.



  CALL FUNCTION 'FUNCTION_IMPORT_INTERFACE'


       EXPORTING
            FUNCNAME           = 'MR_ACCOUNT_ASSIGNMENT'
*      IMPORTING
*           GLOBAL_FLAG        =
*           REMOTE_CALL        =
*           UPDATE_TASK        =
       TABLES
            EXCEPTION_LIST     = IF_EXCEPT
            EXPORT_PARAMETER   = IF_EXPORT
            IMPORT_PARAMETER   = IF_IMPORT
            CHANGING_PARAMETER = IF_CHANGE
            TABLES_PARAMETER   = IF_TABLES
*           P_DOCU             =
       EXCEPTIONS
             ERROR_MESSAGE      = 1
             FUNCTION_NOT_FOUND = 2
             INVALID_NAME       = 3
             OTHERS             = 4.

  IF SY-SUBRC = 0.
    READ TABLE IF_IMPORT WITH KEY PARAMETER = 'I_WRXMOD'.
    IF SY-SUBRC = 0.
      KZ_USEREXIT_WRX = 'X'.
    ENDIF.
  ENDIF.

ENDFORM.                               " PRUEF_USEREXIT
*&---------------------------------------------------------------------*
*&      Form  IT_PROBLEM_FILL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_T_EKPO_EBELN  text
*      -->P_T_EKPO_EBELP  text
*      -->P_8975   text
*      -->P_P_EKB  text
*      -->P_HWERT  text
*----------------------------------------------------------------------*
FORM IT_PROBLEM_FILL USING    P_EBELN
                              P_EBELP
                              VALUE_TEXT1
                              VALUE_TEXT2
                              VALUE_NUMBER.
  DATA: LEN1 TYPE I.


*  len1 = length(value_text1)
  IT_PROBLEM-EBELN = P_EBELN.
  IT_PROBLEM-EBELP = P_EBELP.
  IT_PROBLEM-TEXT1 = VALUE_TEXT1.
  IT_PROBLEM-TEXT2 = VALUE_TEXT2.
  IT_PROBLEM-TEXT3 = VALUE_NUMBER.
  APPEND IT_PROBLEM.

  IF NOT I_DETAIL IS INITIAL.
    PERFORM EBELN_EBELP_AUSGEBEN USING IT_PROBLEM-EBELN
                                       IT_PROBLEM-EBELP.
    WRITE: /   IT_PROBLEM-TEXT1,   IT_PROBLEM-TEXT2, IT_PROBLEM-TEXT3.
  ENDIF.

ENDFORM.                               " IT_PROBLEM_FILL

