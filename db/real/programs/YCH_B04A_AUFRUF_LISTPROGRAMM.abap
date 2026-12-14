REPORT  ych_b04a_aufruf_listprogramm MESSAGE-ID ychmsg.
*       Programmaufruf Listprogramme
*================================================================
DATA    progname(30)  TYPE c.
*================================================================
START-OF-SELECTION.

  MESSAGE i000 WITH 'Aufruf Listprogramm ohne Selektionsbild'.
  progname = 'YCH_B04L_LISTPROGRAMM_OHNE'.

  SUBMIT (progname) AND RETURN.

  MESSAGE i000 WITH 'Aufruf Listprogramm mit Selektionsbild'.
  progname = 'YCH_B04M_LISTPROGRAMM_MIT'.

  SUBMIT (progname)
         WITH flugges eq 'LH'
         WITH flugnum eq '400'
*         VIA SELECTION-SCREEN
         AND RETURN.

  MESSAGE i000 WITH 'R ckkehr'.
