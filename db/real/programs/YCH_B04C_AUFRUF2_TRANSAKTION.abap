REPORT  ych_b04c_aufruf2_transaktion MESSAGE-ID ychmsg.
*       Programmaufruf Transaktion mit ABAP-Memory
*================================================================
DATA    progname(30) TYPE c.

PARAMETERS  flugges   TYPE ychstruk_spfli-carrid MEMORY ID car.
PARAMETERS  flugnum   TYPE ychstruk_spfli-connid MEMORY ID con.
PARAMETERS  callmit   RADIOBUTTON GROUP a.
PARAMETERS  callskip  RADIOBUTTON GROUP a.

*================================================================
START-OF-SELECTION.
  MESSAGE i000 WITH 'Aufruf Transaktion, Daten bergabe ABAP-Memory'.
  progname = 'YCHTRAN_B04O'.             "YCH_B04O_DIALOGPROGRAMM2

  EXPORT ychmem_carrid FROM flugges
         ychmem_connid FROM flugnum
      TO MEMORY ID 'YCHMEM'.

  CASE 'X'.
    WHEN callmit.  CALL TRANSACTION progname.
    WHEN callskip. CALL TRANSACTION progname AND SKIP FIRST SCREEN.
  ENDCASE.

  MESSAGE i000 WITH 'R ckkehr'.
