REPORT zcr550_fill_kna1 .
*----------------------------------------------------------------------*
* Report  ZCR550_FILL_KNA1
* Author: Peter Kulka
*----------------------------------------------------------------------*
* This Report is to fill in append fields in KNA1 for course CR550
*
*----------------------------------------------------------------------*

* Data declaration
* tables
TABLES: kna1.


* selection-screen
SELECTION-SCREEN BEGIN OF BLOCK m1.
SELECTION-SCREEN COMMENT  /1(80) text-100 .
PARAMETERS:
  p_kunnr LIKE kna1-kunnr,
*  p_ort01 like kna1-ort01.
 p_zzcoun LIKE kna1-zzcountry,
 p_zzcont LIKE kna1-zzcont.
SELECTION-SCREEN END   OF BLOCK m1.


* main program
START-OF-SELECTION.

  IF NOT p_kunnr IS INITIAL.
    SELECT * FROM kna1 WHERE kunnr = p_kunnr.
*  if not p_ort01 is initial.
*    kna1-ort01 = p_ort01.
*    modify kna1.
*  endif.
      IF NOT p_zzcoun IS INITIAL.
        kna1-zzcountry = p_zzcoun.
        MODIFY kna1.
      ENDIF.
      IF NOT p_zzcont IS INITIAL.
        kna1-zzcont = p_zzcont.
        MODIFY kna1.
      ENDIF.
    ENDSELECT.

    IF sy-subrc = 0.
      WRITE: / 'Customer ', p_kunnr, ' has been updated!'.
    ELSE.
      WRITE: / 'Error occured during updating process!', sy-subrc.
    ENDIF.
  ENDIF.
