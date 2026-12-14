*&---------------------------------------------------------------------*
*& Report  ZBC425_HOTPACKAGE_PREP                                      *
*&                                                                     *
*&---------------------------------------------------------------------*
*& Prepares System for training purposes:                              *
*& Option 1: Simulate that there is HP #94 already in the system       *
*& Option 2: Reset table PAT03 to old state                            *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZBC425_HOTPACKAGE_PREP MESSAGE-ID ZKAURA.


TABLES PAT03.
CONSTANTS:  TRUE VALUE 'X'.

DATA:  DUMMY_P1 LIKE PAT03-SHORT_TEXT VALUE 'Dummy Package',
       DUMMY_P2 LIKE PAT03-SHORT_TEXT VALUE
                    'Demo Objects 00-20 Hotpackage Exercise',
       DUMMY_P3 LIKE PAT03-SHORT_TEXT VALUE
                    'Demo Objects 21-40 Hotpackage Exercise',
       PATCH_1 LIKE  PAT03-PATCH VALUE 'SAPKH40B01',
       PATCH_93 LIKE PAT03-PATCH VALUE 'SAPKH40B93',
       PATCH_94 LIKE PAT03-PATCH VALUE 'SAPKH40B94',
       PATCH_95 LIKE PAT03-PATCH VALUE 'SAPKH40B95',
       PATCH_96 LIKE PAT03-PATCH VALUE 'SAPKH40B96'.

SELECTION-SCREEN BEGIN OF BLOCK BL1 WITH FRAME TITLE TEXT-002.

PARAMETERS: PREPARE RADIOBUTTON GROUP MODE,
            UNDO    RADIOBUTTON GROUP MODE.
* data: patch_1 like  pat03-patch value 'SAPKH40B01',
*       patch_93 like pat03-patch value 'SAPKH40B93'.

SELECTION-SCREEN END OF BLOCK BL1.

SELECTION-SCREEN COMMENT 3(75) TEXT-004.


AT SELECTION-SCREEN.
  SELECT SINGLE * FROM PAT03
  WHERE PATCH = PATCH_95.

  IF SY-SUBRC = 0 AND
  ( PAT03-SHORT_TEXT <> DUMMY_P1 ) AND
  ( PAT03-SHORT_TEXT <> DUMMY_P2 ) AND
  ( PAT03-SHORT_TEXT <> DUMMY_P3 ).
    MESSAGE E003(ZKAURA) WITH PATCH_95.
*   Productive Hotpackage & already applied.
  ENDIF.

START-OF-SELECTION.
  IF PREPARE = TRUE.

    SELECT SINGLE * FROM PAT03
    WHERE PATCH = PATCH_1.
    IF SY-SUBRC NE 0.
      PAT03-PATCH      = PATCH_1.
      PAT03-SHORT_TEXT = DUMMY_P1.
      PAT03-STATUS     = 'I'.
      PAT03-CONFIRMED  = TRUE.
      PAT03-PATCH_TYPE  = 'HOT'.
      INSERT PAT03.
    ENDIF.

    SELECT SINGLE * FROM PAT03
    WHERE PATCH = PATCH_94.
    IF SY-SUBRC NE 0.
      PAT03-PATCH = PATCH_94.
      PAT03-SHORT_TEXT = DUMMY_P1.
      PAT03-STATUS     = 'I'.
      PAT03-CONFIRMED  = TRUE.
      PAT03-PATCH_TYPE  = 'HOT'.
      PAT03-ANCESTOR    = PATCH_93.
      INSERT PAT03.
    ENDIF.

    MESSAGE S001(ZKAURA).

  ELSEIF UNDO = TRUE.

    DELETE FROM PAT03
    WHERE ( ( PATCH = PATCH_1 ) AND ( SHORT_TEXT = DUMMY_P1 ) )
       OR ( ( PATCH = PATCH_94 OR PATCH = PATCH_95 OR PATCH = PATCH_96 )
            AND ( SHORT_TEXT = DUMMY_P1 OR SHORT_TEXT = DUMMY_P2
                OR SHORT_TEXT = DUMMY_P3 ) ).

    IF SY-SUBRC EQ 0.
      DELETE FROM TEPSIN
      WHERE ( EPSSUBJECT = PATCH_95 OR EPSSUBJECT = PATCH_96 )
        AND ( EPSCOMMENT = DUMMY_P1 OR EPSCOMMENT = DUMMY_P2
              OR EPSCOMMENT = DUMMY_P3 ).

    ENDIF.
    MESSAGE S002(ZKAURA).
  ENDIF.
