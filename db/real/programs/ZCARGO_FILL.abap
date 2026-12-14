*&---------------------------------------------------------------------*
*& Report  ZCARGO_FILL                                                 *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZCARGO_FILL        .

TYPES: BEGIN OF CARGO_TYPE,
        CARGO_DESC LIKE ZCARGO-CARGO_DESC,
        CARGO_TYPE LIKE  ZCARGO-CARGO_TYPE,
        WEIGHT     LIKE  ZCARGO-WEIGHT,
        WUNIT  LIKE  ZCARGO-WUNIT,
       END OF  CARGO_TYPE.

DATA: ITAB LIKE STANDARD TABLE OF ZCARGO,
      WA   LIKE ZCARGO.
DATA: C_ID LIKE WA-CARGO_ID VALUE 1,
      DEL TYPE I.
DATA: ITAB_CARGO TYPE STANDARD TABLE OF CARGO_TYPE,
      WA_CARGO TYPE  CARGO_TYPE,
      N_ENTRIES TYPE I,
      N_IND TYPE I VALUE 1.

RANGES: RA_CAR FOR WA-CARRID.
PERFORM FILL_ITAB_CARGO
              USING ITAB_CARGO.
DESCRIBE TABLE  ITAB_CARGO LINES N_ENTRIES.

SELECT * FROM SBOOK INTO CORRESPONDING FIELDS OF TABLE ITAB.
IF SY-SUBRC <> 0. MESSAGE E115(BCTRAIN). ENDIF.

* itab has to many entries
LOOP AT ITAB INTO WA.
  DEL = DEL + 1.
  IF DEL = 2.
    DELETE TABLE ITAB FROM WA.
    DEL = 0.
  ENDIF.
ENDLOOP.

* Changing itab
LOOP AT ITAB INTO WA.
  ON CHANGE OF WA-FLDATE.
    C_ID = 0.
  ENDON.
  C_ID = C_ID + 1.

  IF N_IND LE N_ENTRIES.
    READ TABLE ITAB_CARGO INDEX N_IND INTO WA_CARGO.
    N_IND = N_IND + 1.
    IF N_IND GT N_ENTRIES. N_IND = 1. ENDIF.
  ENDIF.

  MOVE C_ID TO WA-CARGO_ID.
  MOVE WA_CARGO-CARGO_DESC TO WA-CARGO_DESC .
  MOVE WA_CARGO-CARGO_TYPE TO WA-CARGO_TYPE.
  MOVE WA_CARGO-WEIGHT      TO WA-WEIGHT.
  MOVE WA_CARGO-WUNIT   TO WA-WUNIT  .
  MODIFY ITAB FROM WA.

ENDLOOP.

SELECT  COUNT(*) FROM ZCARGO INTO (N_IND).
IF N_IND > 0.
  DELETE FROM ZCARGO WHERE CARRID IN RA_CAR.
ENDIF.
INSERT ZCARGO FROM TABLE ITAB.
IF SY-SUBRC = 0.
  WRITE: 'Die Datenbanktabelle ZCARGO wurde mit'(110), SY-DBCNT,
         'Eintr gen gef llt'.
ELSE.
  WRITE: 'Fehler beim F llen der Tabelle ZCARGO'(111).
ENDIF.

*&---------------------------------------------------------------------*
*&      Form  FILL_ITAB_CARGO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      Form  FILL_ITAB_CARGO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_ITAB_CARGO  text                                           *
*----------------------------------------------------------------------*
FORM FILL_ITAB_CARGO USING P_ITAB_CARGO LIKE ITAB_CARGO.

  DATA: L_WA TYPE CARGO_TYPE.

  MOVE 'SCHRAUBEN'(001) TO L_WA-CARGO_DESC.
  MOVE 'S'              TO L_WA-CARGO_TYPE.
  MOVE  '10.10'         TO L_WA-WEIGHT.
  MOVE  'KG'            TO L_WA-WUNIT.
  APPEND L_WA TO P_ITAB_CARGO.

  MOVE 'KARTON'(002) TO L_WA-CARGO_DESC.
  MOVE 'M'              TO L_WA-CARGO_TYPE.
  MOVE  '35.80'       TO L_WA-WEIGHT.
  MOVE  'KG'           TO L_WA-WUNIT.
  APPEND L_WA TO P_ITAB_CARGO.

  MOVE 'PAPIER'(003) TO L_WA-CARGO_DESC.
  MOVE  ' '          TO L_WA-CARGO_TYPE.
  MOVE  '39.15'       TO L_WA-WEIGHT.
  MOVE  'KG'           TO L_WA-WUNIT.
  APPEND L_WA TO P_ITAB_CARGO.

  MOVE 'KOSMETIK'(004) TO L_WA-CARGO_DESC.
  MOVE 'G'              TO L_WA-CARGO_TYPE.
  MOVE  '3.20'       TO L_WA-WEIGHT.
  MOVE  'KG'           TO L_WA-WUNIT.
  APPEND L_WA TO P_ITAB_CARGO.

  MOVE 'KALENDER'(005) TO L_WA-CARGO_DESC.
  MOVE 'S'              TO L_WA-CARGO_TYPE.
  MOVE  '49.60'        TO L_WA-WEIGHT.
  MOVE  'KG'           TO L_WA-WUNIT.
  APPEND L_WA TO P_ITAB_CARGO.

  MOVE 'SPIELE'(006) TO L_WA-CARGO_DESC.
  MOVE ' '           TO L_WA-CARGO_TYPE.
  MOVE  '21.23'      TO L_WA-WEIGHT.
  MOVE  'KG'         TO L_WA-WUNIT.
  APPEND L_WA TO P_ITAB_CARGO.

  MOVE 'PFLANZEN'(007) TO L_WA-CARGO_DESC.
  MOVE 'C'             TO L_WA-CARGO_TYPE.
  MOVE  '33.45'        TO L_WA-WEIGHT.
  MOVE  'KG'           TO L_WA-WUNIT.
  APPEND L_WA TO P_ITAB_CARGO.

  MOVE 'KLEIDUNG'(008) TO L_WA-CARGO_DESC.
  MOVE 'C'             TO L_WA-CARGO_TYPE.
  MOVE  '50.00'        TO L_WA-WEIGHT.
  MOVE  'KG'           TO L_WA-WUNIT.
  APPEND L_WA TO P_ITAB_CARGO.


ENDFORM.                               " FILL_ITAB_CARGO
