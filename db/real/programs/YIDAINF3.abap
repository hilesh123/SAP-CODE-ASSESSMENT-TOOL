REPORT YIDAINF3 NO STANDARD PAGE HEADING MESSAGE-ID YI.
* constants
INCLUDE YIDACONS.
* data
INCLUDE YIDADATA.
* general forms
INCLUDE YIDAFORM.
*
TABLES: YIT_PROC.
TABLES: YIT_EXAM.
TABLES: YIT_TRAI.
RANGES: RNG_PROC FOR YIT_PROC-IDENT.
RANGES: RNG_TRAI FOR YIT_TRAI-IDENT.
*
*----------------------------------------------------------------------*
* selection-screen
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK SEL_YIDAINF2 WITH FRAME TITLE TXT_BLCK.
  SELECT-OPTIONS: RNG_EXAM FOR YIT_EXAM-IDENT MATCHCODE OBJECT YIME.
SELECTION-SCREEN END   OF BLOCK SEL_YIDAINF2.
*----------------------------------------------------------------------*
* event select-screen output
*----------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.
  PERFORM SET_LANGUAGE_OF_USE.
  TXT_BLCK = TEXT-SEL.
*?  data: flg1 value 'X', flg2, utyp like yit_r1bom-utype.
*?  data: flg3, flg4, flg5.
*?  perform authority_check using    utyp
*?                          changing flg1 flg2 flg3 flg4 flg5.
*----------------------------------------------------------------------*
* event select-screen input
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
  CHECK NOT SY-UCOMM IS INITIAL.
  CHECK NOT (      RNG_PROC[] IS INITIAL
              AND  RNG_TRAI[] IS INITIAL
              AND  RNG_EXAM[] IS INITIAL ).
  SUBMIT YIDARE01 WITH RNG_PROC IN RNG_PROC
                  WITH RNG_TRAI IN RNG_TRAI
                  WITH RNG_EXAM IN RNG_EXAM
  AND RETURN.
