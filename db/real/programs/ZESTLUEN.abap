REPORT ZESTLUEN.

TABLES: DD09L, DD02L, DD02T, TADIR, TDEVCT, LANG_EXPT, LANGTR2.
DATA: ZTAB LIKE DD02L-TABNAME.

DATA: RELTABS LIKE DD09L OCCURS 0 WITH HEADER LINE.

DATA: BEGIN OF ZDD02L OCCURS 0,
        TABNAME LIKE DD02L-TABNAME,
        CONTFLAG LIKE DD02L-CONTFLAG,
      END OF ZDD02L.

DATA: BEGIN OF ZDD09L OCCURS 0,
        TABNAME LIKE DD09L-TABNAME,
        TABTEXT LIKE DD02T-DDTEXT,
        DEVCLASS LIKE TADIR-DEVCLASS,
        UEBERSETZ LIKE DD09L-UEBERSETZ,
        SPERRE TYPE C,
      END OF ZDD09L.

SELECT TABNAME CONTFLAG FROM DD02L INTO TABLE ZDD02L
 WHERE AS4LOCAL  = 'A' "Eintrag wurde in dieser Form aktiviert oder gen.
 AND  CONTFLAG NE  'L' "Tabelle f r Ablage tempor rer Daten (leer)
 AND  CONTFLAG  =  'A'." Anwendungstabellen
*                                    or  contflag = 'E'
*                                    or  contflag = 'C'
*                                    or  contflag = 'G'
*                                    or  contflag = 'S'.

SORT ZDD02L BY TABNAME.


SELECT TABNAME UEBERSETZ FROM DD09L INTO TABLE RELTABS WHERE
       AS4LOCAL =  'A'
 AND   UEBERSETZ = 'X'  "Standard  bersetzungsverfahren
 OR    UEBERSETZ = 'T'  " bersetzung  ber objektspezifische Tools
 OR    UEBERSETZ = 'N'. "Tabellesprachabh ngig, aber nicht  bersetzunsr.


LOOP AT ZDD02L.
  READ TABLE RELTABS WITH KEY ZDD02L-TABNAME BINARY SEARCH.
  IF SY-SUBRC = 0.

    ZDD09L-TABNAME = RELTABS-TABNAME.
    ZDD09L-UEBERSETZ = RELTABS-UEBERSETZ.
* Get Table text
        SELECT SINGLE * FROM DD02T WHERE TABNAME EQ ZDD02L-TABNAME
                                   AND DDLANGUAGE EQ SY-LANGU.
        ZDD09L-TABTEXT = DD02T-DDTEXT.

*    Get development class
          SELECT SINGLE * FROM TADIR WHERE PGMID EQ 'R3TR' AND
                                           OBJECT EQ 'TABL' AND
                                           OBJ_NAME EQ ZDD02L-TABNAME.
          ZDD09L-DEVCLASS = TADIR-DEVCLASS.
    APPEND ZDD09L.
  ENDIF.
ENDLOOP.


LOOP AT ZDD09L.
  WRITE: / ZDD09L-TABNAME,
           ZDD09L-TABTEXT,
           ZDD09L-DEVCLASS,
           ZDD09L-UEBERSETZ,
           ZDD09L-SPERRE.


ENDLOOP.

AT LINE-SELECTION.
  ZTAB = SY-LISEL(10).
  SET PARAMETER ID 'DOB' FIELD ZTAB.
  CALL TRANSACTION 'SE11'
  AND SKIP FIRST SCREEN.
