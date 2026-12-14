REPORT  ych_b04b_aufruf1_transaktion MESSAGE-ID ychmsg.   .
*       Programmaufruf Transaktion mit SAP-Memory
*================================================================
DATA    progname(30) TYPE c.

PARAMETERS  flugges   TYPE ychstruk_spfli-carrid MEMORY ID car.
PARAMETERS  flugnum   TYPE ychstruk_spfli-connid MEMORY ID con.
PARAMETERS  callmit   RADIOBUTTON GROUP a.
PARAMETERS  callskip  RADIOBUTTON GROUP a.
PARAMETERS  leavmit   RADIOBUTTON GROUP a.
PARAMETERS  leavskip  RADIOBUTTON GROUP a.

*================================================================
START-OF-SELECTION.
  MESSAGE i000 WITH 'Aufruf Transaktion, Daten bergabe SAP-Memory'.
  progname = 'YCHTRAN_B04N'.    "YCH_B04N_DIALOGPROGRAMM1

  SET PARAMETER ID 'CAR' FIELD flugges.
  SET PARAMETER ID 'CON' FIELD flugnum.

  CASE 'X'.
    WHEN callmit.  CALL TRANSACTION progname.
    WHEN callskip. CALL TRANSACTION progname AND SKIP FIRST SCREEN.
    WHEN leavmit.  LEAVE TO TRANSACTION progname.
    WHEN leavskip. LEAVE TO TRANSACTION progname AND SKIP FIRST SCREEN.
  ENDCASE.

  MESSAGE i000 WITH 'R ckkehr'.
