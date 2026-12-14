REPORT ZGIVU800 MESSAGE-ID GI.
**INCLUDE FGVALDVL.
TABLES: T856,
        BKPF,
        BSEG,
        ACCHD,
        ACCIT_GLX,
        CSKBV,
        COIOP,
        COEP,
        T001,
        ZZPROD,
        prps.

*----------------------------------------------------------------------*
*        E01_MVC  USING FROM_FIELD TO_FIELD
*----------------------------------------------------------------------*
*
*        Fuer Bilanzkonten wird die Bewegungsart ersetzt durch
*        eine Vortrags-Bewegungsart aus Tab.856. Voraussetzung
*        dafuer ist, dass die BEWAR nicht initial, sondern dass
*        sie auch belegt ist.
*
*----------------------------------------------------------------------*

FORM E01_MVC  USING FROM_FIELD TO_FIELD.
  DATA: WF-RC LIKE SY-SUBRC.

  IF FROM_FIELD NE SPACE.              "BEWAR ist belegt
    CLEAR T856.
    T856-TRTYP = FROM_FIELD.
    READ TABLE T856.
    IF SY-SUBRC   NE 0      OR
       T856-TTCFO =  SPACE.            "Vortrags-Bewar nicht angegeben
      PERFORM STORE_MESSAGE(SAPLGLIN)  USING 'P' 'E' '256'
                           FROM_FIELD '' '' '' WF-RC.
      IF WF-RC NE 0.
        MESSAGE E256 WITH FROM_FIELD.
      ENDIF.
    ENDIF.
    TO_FIELD = T856-TTCFO.
  ENDIF.
ENDFORM.

*----------------------------------------------------------------------*
*        E02_MVC  USING FROM_FIELD TO_FIELD
*----------------------------------------------------------------------*
*        For Joint Venture
*----------------------------------------------------------------------*
FORM E02_MVC  USING FROM_FIELD TO_FIELD.

  TABLES: CSKB,
          COBK,
          SKB1.

*.................. Read Cost Element master ......................... *

  SELECT * FROM CSKB WHERE KOKRS =  COIOP-KOKRS
                       AND KSTAR =  COEP-KSTAR
                       AND DATBI GE COBK-BLDAT.

*.................. If a secondary cost element, take ................ *
*.................. recovery indicator from cost element ............. *

    IF CSKB-KATYP NE '01' AND
       CSKB-KATYP NE '02' AND
       CSKB-KATYP NE '03' AND
       CSKB-KATYP NE '04' AND
       CSKB-KATYP NE '11' AND
       CSKB-KATYP NE '22' AND
       CSKB-KATYP NE '31'.
      IF CSKB-RECID NE SPACE.
        COIOP-RECID = CSKB-RECID.
      ENDIF.

*.................. Primary cost element, check G/L account .......... *
*.................. master for recovery indicator .................... *

    ELSE.
      SELECT * FROM SKB1 WHERE BUKRS =  COIOP-KOKRS
                           AND SAKNR =  COEP-KSTAR.
        IF SKB1-RECID NE SPACE.
          COIOP-RECID = SKB1-RECID.
        ENDIF.
        EXIT.
      ENDSELECT.
    ENDIF.
    EXIT.
  ENDSELECT.

  TO_FIELD = COIOP-RECID.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM E04_MVC                                                  *
*---------------------------------------------------------------------*
*       Umsetzung des Bezugdatums in Zugangsjahr                      *
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E04_MVC   USING FROM_FIELD TO_FIELD.
  DATA: H_FIELD TYPE D.
  MOVE FROM_FIELD TO H_FIELD.
  MOVE H_FIELD(4) TO TO_FIELD.
ENDFORM.


*---------------------------------------------------------------------*
*       FORM E05_MVC                                                  *
*---------------------------------------------------------------------*
*       Umsetzung des Bezugsdatums in Zugangsperiode                  *
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E05_MVC   USING FROM_FIELD TO_FIELD.
  DATA: H_FIELD TYPE D,
        H_PERID(3).
  MOVE FROM_FIELD      TO H_FIELD.
  MOVE H_FIELD+5(2)    TO H_PERID+1(2).
  MOVE '0'             TO H_PERID+0(1).
  MOVE H_PERID TO TO_FIELD.
ENDFORM.



*---------------------------------------------------------------------*
*       FORM E06_MVC                                                  *
*---------------------------------------------------------------------*
*       Kostenartenledger: F llen Objektart                           *
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E06_MVC   USING FROM_FIELD TO_FIELD.
ENDFORM.

*----------------------------------------------------------------------*
*        E10_MVC  USING FROM_FIELD TO_FIELD
*----------------------------------------------------------------------*
*
*        Fuer das F llen der Kostenstellen von RK-Belegen. Diese
*        Belege haben einen Kostensammler der die Kostenstelle
*        enth lt.
*
*----------------------------------------------------------------------*
* form e10_mvc  using from_field to_field.
* Zu Kostensammler die Kostenstelle/Auftrag besorgen
*  call function 'RK_COSTCOLL_READ'
*                 exporting cckey  = ccipe-cckey
*                           kokrs  = ccipe-kokrs
*                IMPORTING AUFNR  = RP-EAUFN
*                 importing kostl  = to_field
*                 exceptions cacc_not_found = 1.
* IF SY-SUBRC > 0.
*   BREAK-POINT.
*   MESSAGE A000.
* ENDIF.
* IF RP-EKOST NE SPACE.
*   MOVE RP-EKOST TO SAVE-EKOST.
* ENDIF.
* IF RP-EAUFN NE SPACE.
*    MOVE RP-EAUFN TO SAVE-EAUFN.
* ENDIF.
* endform.


*---------------------------------------------------------------------*
*       FORM E11_MVC                                                  *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E11_MVC  USING FROM_FIELD TO_FIELD.
*setze Wert f r to-feld (Zugangsjahr)
*REAK-POINT.
ENDFORM.


*---------------------------------------------------------------------*
*    E20_MVC  Exit f r Profit Center-Rechnung                         *
*---------------------------------------------------------------------*
FORM E20_MVC USING FROM_FIELD TO_FIELD.

  CLEAR CSKBV.

  CALL FUNCTION 'RK_KSTAR_CHECK'
       EXPORTING
            DATUM           = BKPF-BUDAT
            KOKRS           = BSEG-KOKRS
            KSTAR           = BSEG-HKONT
       IMPORTING
            V_CSKB          = CSKBV
       EXCEPTIONS
            KSTAR_NOT_FOUND = 01
            OTHERS          = 02.

*  Nur bei Erl sarten bleibt das Partner-Profit Center gef llt
  IF SY-SUBRC =  0   AND
     ( CSKBV-KATYP = '11' OR
       CSKBV-KATYP = '12' ).
    TO_FIELD = FROM_FIELD.
  ELSE.
    CLEAR TO_FIELD.
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*    E21_MVC  Exit f r Profit Center-Rechnung                         *
*---------------------------------------------------------------------*
FORM E21_MVC USING FROM_FIELD TO_FIELD.

  TO_FIELD = BSEG-PRCTR.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM E31_MVC   FI-LC: Austausch RCOMP & GSBER -> RCOMP        *
*       FORM E32_MVC   FI-LC: Austausch RASSC & PARGB -> RASSC        *
*       FORM E33_MVC   EC-MC: Austausch RCOMP & GSBER -> RBUNIT       *
*       FORM E34_MVC   EC-MC: Austausch RASSC & PARGB -> RBUPTR       *
*       FORM E35_MVC   EC-MC: Positionsplan setzten                   *
*       FORM E36_MVC   EC-MC: Unterpositionstyp setzten               *
*       FORM E37_MVC   Nachtr gliches Setzten des Konzernkontos ALTKT *
*---------------------------------------------------------------------*
 INCLUDE RGIVSLC0.

*---------------------------------------------------------------------*
*       FORM E40_MVC                                                  *
*---------------------------------------------------------------------*
*       FI-GLX: Auspr gung  ber RW-Schnittstelle nur  bernehmen, wenn *
*               prim r bebucht.                                       *
*               Das Flag kann folgende Werte annehmen:                *
*               0=nicht, 1=prim r, 2=statistisch bebucht              *
*               Ist das Feld statistisch bebucht, verhindert dieser   *
*               Exit, da  der Wert in das Ledger  bernommen wird.     *
*               F r Feld Kostenstelle (KOSTL)
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E40_MVC USING FROM_FIELD TO_FIELD.

  IF ACCIT_GLX-CO_KAKST = '2'.         "statistische Dimension
    CLEAR TO_FIELD.
  ELSE.
    TO_FIELD = FROM_FIELD.
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM E41_MVC                                                  *
*---------------------------------------------------------------------*
*       FI-GLX: Auspr gung  ber RW-Schnittstelle nur  bernehmen, wenn *
*               prim r bebucht.                                       *
*               Das Flag kann folgende Werte annehmen:                *
*               0=nicht, 1=prim r, 2=statistisch bebucht              *
*               Ist das Feld statistisch bebucht, verhindert dieser   *
*               Exit, da  der Wert in das Ledger  bernommen wird.     *
*               F r Feld Auftrag  (AUFNR)
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E41_MVC USING FROM_FIELD TO_FIELD.

  IF ACCIT_GLX-CO_KAAUF = '2'.         "statistische Dimension
    CLEAR TO_FIELD.
  ELSE.
    TO_FIELD = FROM_FIELD.
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM E42_MVC                                                  *
*---------------------------------------------------------------------*
*       FI-GLX: Auspr gung  ber RW-Schnittstelle nur  bernehmen, wenn *
*               prim r bebucht.                                       *
*               Das Flag kann folgende Werte annehmen:                *
*               0=nicht, 1=prim r, 2=statistisch bebucht              *
*               Ist das Feld statistisch bebucht, verhindert dieser   *
*               Exit, da  der Wert in das Ledger  bernommen wird.     *
*               F r Feld Projekt (PS_PSP_PNR)
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E42_MVC USING FROM_FIELD TO_FIELD.

  IF ACCIT_GLX-CO_KAPRO = '2'.         "statistische Dimension
    CLEAR TO_FIELD.
  ELSE.
    TO_FIELD = FROM_FIELD.
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM E43_MVC                                                  *
*---------------------------------------------------------------------*
*       FI-GLX: Auspr gung  ber RW-Schnittstelle nur  bernehmen, wenn *
*               prim r bebucht.                                       *
*               Das Flag kann folgende Werte annehmen:                *
*               0=nicht, 1=prim r, 2=statistisch bebucht              *
*               Ist das Feld statistisch bebucht, verhindert dieser   *
*               Exit, da  der Wert in das Ledger  bernommen wird.     *
*               F r Feld Kostentr ger (KSTRG)
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E43_MVC USING FROM_FIELD TO_FIELD.

  IF ACCIT_GLX-CO_KAKTR = '2'.         "statistische Dimension
    CLEAR TO_FIELD.
  ELSE.
    TO_FIELD = FROM_FIELD.
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM E44_MVC                                                  *
*---------------------------------------------------------------------*
*       FI-GLX: Auspr gung  ber RW-Schnittstelle nur  bernehmen, wenn *
*               prim r bebucht.                                       *
*               Das Flag kann folgende Werte annehmen:                *
*               0=nicht, 1=prim r, 2=statistisch bebucht              *
*               Ist das Feld statistisch bebucht, verhindert dieser   *
*               Exit, da  der Wert in das Ledger  bernommen wird.     *
*               F r Feld Netzplan (NPLNR)
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E44_MVC USING FROM_FIELD TO_FIELD.

  IF ACCIT_GLX-CO_KANPL = '2'.         "statistische Dimension
    CLEAR TO_FIELD.
  ELSE.
    TO_FIELD = FROM_FIELD.
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM E45_MVC                                                  *
*---------------------------------------------------------------------*
*       FI-GLX: Auspr gung  ber RW-Schnittstelle nur  bernehmen, wenn *
*               prim r bebucht.                                       *
*               Das Flag kann folgende Werte annehmen:                *
*               0=nicht, 1=prim r, 2=statistisch bebucht              *
*               Ist das Feld statistisch bebucht, verhindert dieser   *
*               Exit, da  der Wert in das Ledger  bernommen wird.     *
*               F r Feld Immmobilienojekt (IMKEY)
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E45_MVC USING FROM_FIELD TO_FIELD.

  IF ACCIT_GLX-CO_KAIMO = '2'.         "statistische Dimension
    CLEAR TO_FIELD.
  ELSE.
    TO_FIELD = FROM_FIELD.
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM E46_MVC                                                  *
*---------------------------------------------------------------------*
*       FI-GLX: Auspr gung  ber RW-Schnittstelle nur  bernehmen, wenn *
*               prim r bebucht.                                       *
*               Das Flag kann folgende Werte annehmen:                *
*               0=nicht, 1=prim r, 2=statistisch bebucht              *
*               Ist das Feld statistisch bebucht, verhindert dieser   *
*               Exit, da  der Wert in das Ledger  bernommen wird.     *
*               F r Feld Kundenauftrag (KDAUF)
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E46_MVC USING FROM_FIELD TO_FIELD.

  IF ACCIT_GLX-CO_KAKDA = '2'.         "statistische Dimension
    CLEAR TO_FIELD.
  ELSE.
    TO_FIELD = FROM_FIELD.
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM E47_MVC                                                  *
*---------------------------------------------------------------------*
*       FI-GLX: Auspr gung  ber RW-Schnittstelle nur  bernehmen, wenn *
*               prim r bebucht.                                       *
*               Das Flag kann folgende Werte annehmen:                *
*               0=nicht, 1=prim r, 2=statistisch bebucht              *
*               Ist das Feld statistisch bebucht, verhindert dieser   *
*               Exit, da  der Wert in das Ledger  bernommen wird.     *
*               F r Feld Ergebnisobjekt (PAOBJNR)
*---------------------------------------------------------------------*
*  -->  FROM_FIELD                                                    *
*  -->  TO_FIELD                                                      *
*---------------------------------------------------------------------*
FORM E47_MVC USING FROM_FIELD TO_FIELD.

  IF ACCIT_GLX-CO_KAERG = '2'.         "statistische Dimension
    CLEAR TO_FIELD.
  ELSE.
    TO_FIELD = FROM_FIELD.
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*     FORM E51_MVC                                                    *
*---------------------------------------------------------------------*
* lesen der atab-tabelle zzsubreg und r ckgabe vom globalem fber***   *
*---------------------------------------------------------------------*
* form e51_mvc using from_field to_field.
* clear to_field.
* select * from zzsubreg
*  where zzsprewg eq from_field.
*   move zzsubreg-subreg to to_field.
* endselect.
* endform.

*---------------------------------------------------------------------*
*     FORM E55_MVC                                                    *
*---------------------------------------------------------------------*
* lesen der atab-tabelle zzprod und r ckgabe vom globalem matnr**     *
*---------------------------------------------------------------------*
  FORM E55_MVC USING FROM_FIELD TO_FIELD.
  CLEAR TO_FIELD.
  SELECT * FROM ZZPROD
   WHERE ZZMAT EQ FROM_FIELD.
    MOVE ZZPROD-ZZSUBMAT TO TO_FIELD.
  ENDSELECT.
  ENDFORM.


*----------------------------------------------------------------------*
*        E56_MVC  USING FROM_FIELD TO_FIELD
*----------------------------------------------------------------------*
*        This exit is an example (commented out) that shows you how
*        to manipulate the account number while posting data
*
*----------------------------------------------------------------------*
* Convert WBS key into WBS Code
  FORM E56_MVC  USING FROM_FIELD TO_FIELD.
  TO_FIELD = ' '.

  SELECT SINGLE * FROM prps
     WHERE pspnr  = ACCIT_GLX-PS_PSP_PNR.

  IF SY-SUBRC = 0.
     move prps-posid to TO_FIELD.
  ENDIF.
ENDFORM.



*     FORM E99_MVC                                                    *
*---------------------------------------------------------------------*
*      *
*---------------------------------------------------------------------*
  FORM E99_MVC USING FROM_FIELD TO_FIELD.
  CLEAR TO_FIELD.

  check ACCIT_GLX-kostl <> ''.

  if ACCIT_GLX-kostl >= '0000001000' and ACCIT_GLX-kostl <= '0000002500'
.  to_field = 'BCH'.
  endif.

  if ACCIT_GLX-kostl >= '0000002501' and ACCIT_GLX-kostl <= '0000005000'
. to_field = 'BCZ'.
  endif.

  if ACCIT_GLX-kostl >= '0000005001' and ACCIT_GLX-kostl <= '0000007500'
.  to_field = 'BDR'.
  endif.

   if ACCIT_GLX-kostl >= '0000007501'  .
  to_field = 'BZC'.
  endif.



  ENDFORM.
