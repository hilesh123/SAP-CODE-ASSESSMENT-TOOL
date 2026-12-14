*&---------------------------------------------------------------------*
*& Report  ZBUTEST02                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zbutest02                               .

DATA: ls_vicaprocessid TYPE vicaprocessid,
      ld_counter       TYPE i.

SELECT * FROM vicaprocessid INTO ls_vicaprocessid
                            WHERE processid = '000000252002REPP'.
ADD 1 TO ld_counter.
CLEAR ls_vicaprocessid-flg_reversal.
UPDATE vicaprocessid FROM ls_vicaprocessid.
ENDSELECT.

WRITE: / ld_counter.
