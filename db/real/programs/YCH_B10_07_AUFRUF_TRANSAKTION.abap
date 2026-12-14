REPORT  ych_b10_07_aufruf_transaktion MESSAGE-ID ychmsg.   .
*       Programmaufruf Dialogprogramm mittels Transaktion
*================================================================
DATA    progname(30) TYPE c.

PARAMETERS  flugges TYPE ychstruk-carrid OBLIGATORY.
PARAMETERS  flugnum TYPE ychstruk-connid OBLIGATORY.
PARAMETERS  flugdat TYPE ychstruk-fldate OBLIGATORY.

*================================================================
START-OF-SELECTION.
  BREAK-POINT.
  MESSAGE i000 WITH 'Aufruf'.
  progname = 'YCH_B10_DIALOG'.

  SET PARAMETER ID 'CAR' FIELD flugges.
  SET PARAMETER ID 'CON' FIELD flugnum.
  SET PARAMETER ID 'DAY' FIELD flugdat.

  CALL TRANSACTION progname.

  MESSAGE i000 WITH 'R ckkehr'.
