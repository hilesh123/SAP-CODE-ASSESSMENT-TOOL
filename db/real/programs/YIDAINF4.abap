REPORT YIDAINF4 NO STANDARD PAGE HEADING MESSAGE-ID YI.
* macro
INCLUDE YIDAMACR.
* constants
INCLUDE YIDACONS.
* data
INCLUDE YIDADATA.
* general forms
INCLUDE YIDAFORM.
*
TABLES: DOKHL.
TABLES: YIT_PROC.
TABLES: YIT_EXAM.
TABLES: YIT_TRAI.

RANGES: RNG_PROC FOR YIT_PROC-IDENT.
RANGES: RNG_EXAM FOR YIT_EXAM-IDENT.
RANGES: RNG_TRAI FOR YIT_TRAI-IDENT.
DATA:   FLG1 VALUE 'X', FLG2, UTYP LIKE YIT_R1BOM-UTYPE.
DATA    FLAG_SEL_SCREEN.
*
*----------------------------------------------------------------------*
* selection-screen
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK SEL_YIDAINF1 WITH FRAME TITLE TXT_BLCK.
  SELECT-OPTIONS: RNG_RELN FOR DOKHL-OBJECT. "matchcode object yimp.
SELECTION-SCREEN END   OF BLOCK SEL_YIDAINF1.
*----------------------------------------------------------------------*
* event select-screen output
*----------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.
  SEMA_CHECK_SELECTION_SCREEN.
  PERFORM SET_LANGUAGE_OF_USE.
  TXT_BLCK = TEXT-SEL.
* perform authority_check changing flg1 flg2 utyp.
*----------------------------------------------------------------------*
* event select-screen input
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
  CHECK NOT SY-UCOMM IS INITIAL.
  CHECK NOT (      RNG_RELN[] IS INITIAL
              AND  RNG_PROC[] IS INITIAL
              AND  RNG_TRAI[] IS INITIAL
              AND  RNG_EXAM[] IS INITIAL ).
  SUBMIT YIDARE01 WITH RNG_RELN IN RNG_RELN
                  WITH RNG_PROC IN RNG_PROC
                  WITH RNG_TRAI IN RNG_TRAI
                  WITH RNG_EXAM IN RNG_EXAM
  AND RETURN.
*
