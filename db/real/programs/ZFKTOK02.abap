*&---------------------------------------------------------------------*
*& Report  ZFKTOK02                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZFKTOK01                      .

TABLES  LFA1.
PARAMETERS:  P_VON LIKE LFA1-KTOKK,
             P_AUF LIKE LFA1-KTOKK.
PARAMETERS: ECHTLAUF.
DATA  BEGIN OF ITAB OCCURS 1.
      INCLUDE STRUCTURE  LFA1.
DATA  END   OF ITAB.
DATA  LINES TYPE I.
*&---------------------------------------------------------------------*
*&   Event START-OF-SELECTION
*&---------------------------------------------------------------------*
START-OF-SELECTION.
 SELECT        * FROM  LFA1
        WHERE  KTOKK       = P_VON         .
     WRITE : 'zu  ndernde s tze'. SKIP.
     WRITE: / LFA1-LIFNR,
            LFA1-NAME1.
     MOVE LFA1 TO ITAB.
     MOVE P_AUF TO ITAB-KTOKK.
     APPEND ITAB.
 ENDSELECT.

  DESCRIBE TABLE ITAB LINES LINES.

  IF LINES > 0.
  IF ECHTLAUF NE SPACE.
   UPDATE LFA1 FROM  TABLE ITAB.
*   if sy-subrc ne 0.
     WRITE: / 'sy.dbcnt',SY-DBCNT, 'lines',LINES, 'sy-subrc', SY-SUBRC.

*   endif.
   ELSE.
     WRITE: / 'so w rden s tze ge ndert'.
     LOOP AT ITAB.
     WRITE: /  ITAB-LIFNR, ITAB-KTOKK .

     ENDLOOP.
   ENDIF.
  ELSE.
   WRITE : 'war nichts zu  ndern'.
  ENDIF.
