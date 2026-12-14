*&---------------------------------------------------------------------*
*& Report  ZCPCOPY                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT ZCPCOPY NO STANDARD PAGE HEADING.


PARAMETERS:
  P_CLNT TYPE MANDT   DEFAULT '000',
  P_TAB  TYPE TABNAME DEFAULT '*'.


END-OF-SELECTION.

  IF P_TAB = '*'.

*   alle Customizing-Tabellen zur RE-Korrespoondenz
    PERFORM TABCOPY USING P_CLNT 'TTXSA'.
    PERFORM TABCOPY USING P_CLNT 'TTXST'.
    PERFORM TABCOPY USING P_CLNT 'TTXBF'.
    PERFORM TABCOPY USING P_CLNT 'TTXBFT'.
    PERFORM TABCOPY USING P_CLNT 'TTXBS'.
    PERFORM TABCOPY USING P_CLNT 'TZKV'.
    PERFORM TABCOPY USING P_CLNT 'TZKVT'.
    PERFORM TABCOPY USING P_CLNT 'TZZKD'.
    PERFORM TABCOPY USING P_CLNT 'TIVB2'.
    PERFORM TABCOPY USING P_CLNT 'TIVCORRGRP'.
    PERFORM TABCOPY USING P_CLNT 'TIVCORRGRPT'.
    PERFORM TABCOPY USING P_CLNT 'TIVRCTYPCORRGRP'.
    PERFORM TABCOPY USING P_CLNT 'TIVCORRGRPDTLS'.
    PERFORM TABCOPY USING P_CLNT 'TIVA7_CUST_FUNC'.
    PERFORM TABCOPY USING P_CLNT 'TIVA7_HELP_INFO'.

  ELSE.

*   nur die spezifizierte Tabelle
    PERFORM TABCOPY USING P_CLNT P_TAB.

  ENDIF.

  COMMIT WORK.


TOP-OF-PAGE.

  WRITE: /(30) 'TABELLE',
          (11) 'DEL Ziel' RIGHT-JUSTIFIED,
          (11) 'SEL Quelle' RIGHT-JUSTIFIED,
          (11) 'INS Ziel' RIGHT-JUSTIFIED.
  ULINE.


*---------------------------------------------------------------------*
*       FORM tabcopy                                                  *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ic_mandt                                                      *
*  -->  ic_tabname                                                    *
*---------------------------------------------------------------------*
FORM TABCOPY USING IC_MANDT   TYPE MANDT
                   IC_TABNAME TYPE TABNAME.

  DATA:
    LR_DATA  TYPE REF TO DATA,
    LI_COUNT TYPE I.

  FIELD-SYMBOLS:
    <FS> TYPE ANY.

* Protokoll
  WRITE: / IC_TABNAME.

* ALLE Eintr ge aus der Tabelle im Zielmandant entfernen
  DELETE
    FROM     (IC_TABNAME) CLIENT SPECIFIED
    WHERE    MANDT = SY-MANDT.

* Protokoll
  IF SY-SUBRC <> 0 AND SY-SUBRC <> 4.
    WRITE: 'FEHLER', SY-SUBRC.
    EXIT.
  ENDIF.

  WRITE: SY-DBCNT.

* Anzahl der Eintr ge im Quellmandant ermitteln
  SELECT     COUNT( * )
    INTO     LI_COUNT
    FROM     (IC_TABNAME) CLIENT SPECIFIED
    WHERE    MANDT = IC_MANDT.

* Protokoll
  WRITE: LI_COUNT.

* ALLE Eintr ge aus dem Quellmandant lesen
  CREATE DATA LR_DATA TYPE (IC_TABNAME).
  ASSIGN LR_DATA->* TO <FS>.

  LI_COUNT = 0.

  SELECT     *
    INTO     <FS>
    FROM     (IC_TABNAME) CLIENT SPECIFIED
    WHERE    MANDT = IC_MANDT.

    ADD 1 TO LI_COUNT.

*   Eintrag in Zielmandant  bernehmen
    INSERT
      INTO   (IC_TABNAME)
      VALUES <FS>.

    IF SY-SUBRC <> 0.
      WRITE: LI_COUNT, 'FEHLER', SY-SUBRC.
      EXIT.
    ENDIF.

  ENDSELECT.

* Protokoll
  IF SY-SUBRC = 0.
    WRITE: LI_COUNT.
  ENDIF.

ENDFORM.











