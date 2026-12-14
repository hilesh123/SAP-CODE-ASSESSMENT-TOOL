REPORT  ych_b10_06_aufruf_listprogramm MESSAGE-ID ychmsg.   .
*       Programmaufruf Listprogramme
*================================================================
DATA    progname(30)  TYPE c.
*================================================================
START-OF-SELECTION.


  MESSAGE i000 WITH 'Aufruf 1'.
  progname = 'Y06_B10_71_LISTPROGRAMM_OHNE'.

  SUBMIT (progname) AND RETURN.

  MESSAGE i000 WITH 'Aufruf 2'.
  progname = 'Y06_B10_72_LISTPROGRAMM_MIT'.

  SUBMIT (progname)
         WITH flugges EQ 'LH'
         WITH flugnum EQ '400'
         VIA SELECTION-SCREEN
         AND RETURN.

  MESSAGE i000 WITH 'R ckkehr'.
