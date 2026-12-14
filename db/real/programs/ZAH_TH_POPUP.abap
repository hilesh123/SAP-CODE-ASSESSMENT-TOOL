*&---------------------------------------------------------------------*
*& Report  ZAH_TH_POPUP                                                *
*&                                                                     *
*&---------------------------------------------------------------------*
*& This report displays a message to users (on operating system level).*
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zah_th_popup.

TABLES: usr01.
DATA:
  t1 TYPE i,
  t2 TYPE i,
  t3 TYPE i.

SELECT-OPTIONS:
  so_user FOR usr01-bname MATCHCODE OBJECT user_addr OBLIGATORY.
PARAMETERS:
  pa_mess TYPE sm04dic-popupmsg OBLIGATORY,                 "max = 128
  pa_sec(2) TYPE p.

AT SELECTION-SCREEN ON pa_sec.
  CHECK pa_sec < 0 OR pa_sec > 600.
  MESSAGE 'Time must be between 0 and 600 seconds'(e03) TYPE 'E'.

START-OF-SELECTION.
  GET RUN TIME FIELD t1.
  DO.
    GET RUN TIME FIELD t2.
    t3 = ( t2 - t1 ) / 1000000.
    IF t3 >= pa_sec.
      EXIT.
    ENDIF.
  ENDDO.

  SELECT bname
    FROM usr01
    INTO usr01-bname
    WHERE bname IN so_user.
    CALL FUNCTION 'TH_POPUP'
      EXPORTING
        client               = sy-mandt
        user                 = usr01-bname
        MESSAGE              = pa_mess
*     MESSAGE_LEN          = 0
*     CUT_BLANKS           = ' '
     EXCEPTIONS
       user_not_found       = 1
       OTHERS               = 2
              .
    CASE sy-subrc.
      WHEN 0.
        FORMAT COLOR COL_POSITIVE.
        WRITE: / usr01-bname, 'was notified'(s01).
      WHEN 1.
        FORMAT COLOR COL_NEGATIVE.
        WRITE: / usr01-bname, 'not found'(e01).
      WHEN OTHERS.
    ENDCASE.
  ENDSELECT.

  IF sy-dbcnt = 0.
    FORMAT COLOR COL_NEGATIVE.
    WRITE: / 'No user found'(e02).
  ENDIF.
