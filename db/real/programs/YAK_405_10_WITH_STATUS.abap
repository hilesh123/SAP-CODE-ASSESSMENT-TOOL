*&---------------------------------------------------------------------*
*& Report  YAK_405_10_WITH_STATUS                                      *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YAK_405_10_WITH_STATUS   LINE-SIZE 80     .


NODES: SPFLI, SFLIGHT.
TABLES: SCARR.

CONSTANTS: BLANK VALUE ' ',
           POS1 TYPE I VALUE 14, POS2 TYPE I VALUE 32,
           POS3 TYPE I VALUE 36.

DATA: FREE_SEATS LIKE SFLIGHT-SEATSMAX, CARRIER LIKE SPFLI-CARRID,
*     Variable for menu entry
      MENU_ENTRY(40).


GET SPFLI FIELDS CARRID CONNID CITYFROM CITYTO DEPTIME ARRTIME.
    FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
    WRITE: / SPFLI-CARRID COLOR COL_KEY, 6 SPFLI-CONNID COLOR COL_KEY,
           15 SPFLI-CITYFROM, SPFLI-CITYTO, SPFLI-DEPTIME,
           70 SPFLI-ARRTIME, AT SY-LINSZ BLANK.
    HIDE: SPFLI-CARRID, SPFLI-CONNID.


END-OF-SELECTION.
    MENU_ENTRY = 'Zusatzinfo''s zur Fluggesellschaft '(004).
*   Set status BASE
    SET PF-STATUS 'BASE'.
    SET TITLEBAR 'BAS'.
    CLEAR SPFLI-CARRID.


AT USER-COMMAND.
   CASE SY-UCOMM.
*       when 'FLIGHT'.
        WHEN 'FLIGHT'.
           CHECK NOT SPFLI-CARRID IS INITIAL.
           FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
           NEW-PAGE LINE-SIZE 55.
           CARRIER = SPFLI-CARRID.
*          Set status VL1
           SET  PF-STATUS 'VL1'.
           SET TITLEBAR 'VL1' WITH SPFLI-CARRID.
*          get flight data from DB
           SELECT FLDATE PRICE CURRENCY SEATSMAX SEATSOCC FROM SFLIGHT
                  INTO CORRESPONDING FIELDS OF SFLIGHT
                  WHERE CARRID = SPFLI-CARRID
                  AND   CONNID = SPFLI-CONNID.
                  FREE_SEATS = SFLIGHT-SEATSMAX - SFLIGHT-SEATSOCC.
                  WRITE: / SFLIGHT-FLDATE COLOR COL_KEY,
                    AT POS1(11) SFLIGHT-PRICE CURRENCY SFLIGHT-CURRENCY,
                        SFLIGHT-CURRENCY, AT POS2(8) FREE_SEATS,
                        AT SY-LINSZ BLANK.
           ENDSELECT.
*          Fill dynamic menu entry
           CONCATENATE 'Zusatzinfo''s zur Fluggesellschaft '(004)
                       SPFLI-CARRID INTO MENU_ENTRY SEPARATED BY BLANK.
           CLEAR SPFLI-CARRID.

*       when 'CARRIER'
        WHEN 'CARRIER'.
           FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
           NEW-PAGE LINE-SIZE 60.
*          Set status VL2
           SET  PF-STATUS 'VL2'.
           SET TITLEBAR 'VL2' WITH CARRIER.
           SELECT SINGLE CARRNAME CURRCODE FROM SCARR
                  INTO CORRESPONDING FIELDS OF SCARR
                  WHERE CARRID = CARRIER.
           WRITE:  'Id'(006),'der Fluggesellschaft:'(005),
                   AT POS3 CARRIER, AT SY-LINSZ BLANK,
                 /'Name'(007), 'der Fluggesellschaft:'(005),
                  AT POS3 SCARR-CARRNAME, AT SY-LINSZ BLANK,
                 /'Hausw hrung'(008), 'der Fluggesellschaft:'(005),
                  AT POS3 SCARR-CURRCODE, AT SY-LINSZ BLANK.

*       when 'BACK_TO_BASE'.
        WHEN 'BACK_TO_BASE'.
             SY-LSIND = SY-LSIND - 3.
             MENU_ENTRY = 'Zusatzinfo''s zur Fluggesellschaft '(004).
   ENDCASE.

TOP-OF-PAGE DURING LINE-SELECTION.
   CASE SY-PFKEY.
        WHEN 'VL1'.
            FORMAT COLOR COL_TOTAL.
            WRITE: SPFLI-CARRID, SPFLI-CONNID.
            FORMAT COLOR COL_HEADING.
            WRITE: / 'Flugdatum'(001),
                   AT POS1 ' Flugpreis'(002),
                   AT POS2 'freie Pl tze'(003), AT SY-LINSZ BLANK.
            ULINE AT (SY-LINSZ).
   ENDCASE.
