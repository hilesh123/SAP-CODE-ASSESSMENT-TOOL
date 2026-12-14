*&---------------------------------------------------------------------*
*& Report  RSLANWRK                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  RSLANWRK  MESSAGE-ID TL       .
TABLES: LANG_CONTR, TRACOLH, TRACOLR.
DATA: BEGIN OF OLD_TRACUS OCCURS 1,
        TRACUSKORR LIKE TRACOLR-TRACUSKORR,
        OBJECT     LIKE LCOLOBJ-OBJECT.
DATA: END   OF OLD_TRACUS.
DATA LAST_DATE LIKE SY-DATUM.
DATA LAST_TIME LIKE SY-UZEIT.
DATA LAST_TRAKORR LIKE TRACOLR-TRACUSKORR.
DATA REL LIKE TRACOLSYST-RELEASED.
DATA: BEGIN OF SYS_VEC OCCURS 1.
        INCLUDE STRUCTURE TRCOLSYS.
DATA: END   OF SYS_VEC.

PARAMETER LANGUAGE LIKE T002-SPRAS.
PARAMETER TRAKORR LIKE TRACOLR-TRACUSKORR.
PARAMETER OBJECT LIKE LWRKOBJ-OBJTYPE.
PARAMETER DOKU DEFAULT 'A'.
PARAMETER DEVCLASS LIKE LCOLOBJ-DEVCLASS.
SELECT SINGLE * FROM LANG_CONTR WHERE LANGU = LANGUAGE.
IF SY-SUBRC <> 0.
  WRITE:'Quellsprache in Tabelle LANG_CONTR ist nicht definiert.'(009).
  STOP.
ENDIF.


CALL FUNCTION 'SLCT_BUILD_WORKLIST_TRANSL_SGL'
     EXPORTING
          TARGETLANG        = LANGUAGE
          TRACUSKORR        = TRAKORR
          FB_TM_COMPARE     = 'READ_OLD_TM'
*         FB_TM_COMPARE     = ' '
          FB_WORKLIST_WRITE = 'SLCT_WRITE_LWRKOBJ_TAB'
          START_OBJECT      = OBJECT
          SOURCELANG        = LANG_CONTR-SOURCELANG
          WORKLISTID        = '0001'
          DOKU_CHECK        = DOKU
          DEVCLASS          = DEVCLASS
     EXCEPTIONS
          OTHERS            = 1.
*&---------------------------------------------------------------------*
*&      Form  CHECK_RESTART
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CHECK_RESTART TABLES OLD_TRACUS STRUCTURE OLD_TRACUS
                   USING LANGU.
  FIELD-SYMBOLS: <HELP>.
  DATA: BEGIN OF IT_TRACOLH OCCURS 1.
          INCLUDE STRUCTURE TRACOLH.
  DATA: END   OF IT_TRACOLH.

  ASSIGN IT_TRACOLH+4(1) TO <HELP>.
  SELECT * FROM TRACOLH INTO TABLE IT_TRACOLH
                        WHERE PURPOSE = 'INIT' OR PURPOSE = 'LCOL'.
* Job f r diese Sprache finished?
  LOOP AT IT_TRACOLH.
    MOVE LANGU TO <HELP>.
  SELECT SINGLE * FROM TRACOLR WHERE TRACUSKORR = IT_TRACOLH-TRACUSKORR
                                     AND   PHASE = 'XX'.
    IF SY-SUBRC = 0.
      DELETE IT_TRACOLH.
    ENDIF.
  ENDLOOP.
* Restjobs: letztes Objekt bearbeiten
  LOOP AT IT_TRACOLH.
    OLD_TRACUS-TRACUSKORR = IT_TRACOLH-TRACUSKORR.
    CLEAR: OLD_TRACUS-OBJECT.
    SELECT * FROM TRACOLR WHERE TRACUSKORR = IT_TRACOLH-TRACUSKORR
                                 AND   PHASE  ='TX'.
      IF TRACOLR-OBJECT > OLD_TRACUS-OBJECT.
        OLD_TRACUS-OBJECT = TRACOLR-OBJECT.
      ENDIF.
    ENDSELECT.
    APPEND OLD_TRACUS.
  ENDLOOP.

ENDFORM.                               " CHECK_RESTART
