REPORT YKRTEST2.
TABLES: DOKIL, LWRKOBJ, LANG_CONTR,NOTRA.
DATA  BEGIN OF INOTRA OCCURS 1.
        INCLUDE STRUCTURE NOTRA.
DATA  END   OF INOTRA.
DATA TOTAL LIKE SY-DBCNT.
PARAMETER TEST.
SELECT * FROM NOTRA INTO TABLE INOTRA.
SORT INOTRA.
SELECT * FROM LANG_CONTR.

  WRITE: / 'language:',LANG_CONTR-LANGU.
  SELECT * FROM LWRKOBJ WHERE TARGETLANG = LANG_CONTR-LANGU
    AND OBJTYPE = 'TABL'.
*    WRITE: /'tabname',LWRKOBJ-OBJNAME.
    READ TABLE INOTRA WITH KEY LWRKOBJ-OBJNAME(10).
    IF SY-SUBRC = 0.
      CASE INOTRA-REASON.
        WHEN 'T'.
          IF INOTRA-LANGVECTOR = ' ' OR
             INOTRA-LANGVECTOR CA LANG_CONTR-LANGU.
            WRITE: /'delete table', LWRKOBJ-OBJNAME.
            IF TEST = ' '.
              DELETE LWRKOBJ.
            ENDIF.
          ENDIF.
        WHEN 'U'.
          IF INOTRA-LANGVECTOR = ' ' OR
             INOTRA-LANGVECTOR CA LANG_CONTR-LANGU.
            WRITE: /'delete table', LWRKOBJ-OBJNAME.
            IF TEST = ' '.
              DELETE LWRKOBJ.
            ENDIF.
          ENDIF.
        WHEN 'A'.
          IF INOTRA-LANGVECTOR = ' ' OR
             INOTRA-LANGVECTOR CA LANG_CONTR-LANGU.
            WRITE: /'delete table', LWRKOBJ-OBJNAME.
            IF TEST = ' '.
              DELETE LWRKOBJ.
            ENDIF.
          ENDIF.
        WHEN 'Z'.
          WRITE: /'delete table', LWRKOBJ-OBJNAME.
            IF TEST = ' '.
              DELETE LWRKOBJ.
            ENDIF.
        WHEN 'B'.
          WRITE: /'delete table', LWRKOBJ-OBJNAME.
            IF TEST = ' '.
              DELETE LWRKOBJ.
            ENDIF.
        WHEN 'C'.
          WRITE: /'delete table', LWRKOBJ-OBJNAME.
            IF TEST = ' '.
              DELETE LWRKOBJ.
            ENDIF.
      ENDCASE.
    ENDIF.
  ENDSELECT.
ENDSELECT.
