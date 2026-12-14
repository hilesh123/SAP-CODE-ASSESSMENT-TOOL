REPORT ZGCFIX00 MESSAGE-ID GC.

TABLES: T854.

TYPES: BEGIN OF S_ITEM,
         ITEM  LIKE T854-ITEM,
         TTYIN LIKE T854-TTYIN,
         YOAIN LIKE T854-YOAIN,
         ASCIN LIKE T854-ASCIN,
         CURIN LIKE T854-CURIN,
         ADFIN LIKE T854-ADFIN,
       END   OF S_ITEM,
       T_ITEM TYPE S_ITEM OCCURS 0,

       BEGIN OF S_COMP,
         RCOMP LIKE T850-RCOMP,
       END   OF S_COMP,
       T_COMP TYPE S_COMP OCCURS 0,

       BEGIN OF S_FILCA_WORK.
        INCLUDE STRUCTURE FILCA.
TYPES: END   OF S_FILCA_WORK,
       T_FILCA_WORK TYPE S_FILCA_WORK OCCURS 0,

       BEGIN OF S_FILCT.
        INCLUDE STRUCTURE FILCT.
TYPES:  TTY TYPE C,
        ASC TYPE C,
        YOA TYPE C,
        AD1 TYPE C,
        AD2 TYPE C,
        AD3 TYPE C,
       END   OF S_FILCT,
       T_FILCT TYPE S_FILCT OCCURS 0.

DATA: LD_FLG  TYPE C,
      A_ITEM  TYPE S_ITEM,
      IT_ITEM TYPE T_ITEM,
      A_COMP  TYPE S_COMP,
      IT_COMP TYPE T_COMP,
      A_FILCA_WORK TYPE S_FILCA_WORK,
      IT_FILCA_WORK TYPE T_FILCA_WORK,
      A_FILCT TYPE S_FILCT,
      IT_FILCT TYPE T_FILCT,
      T_SUM LIKE FILCA-TSL,
      K_SUM LIKE FILCA-HSL,
      H_SUM LIKE FILCA-KSL,
      M_SUM LIKE FILCA-MSL.


* Datendeklarationen f r Verbuchung
INCLUDE FF10ID00.
INCLUDE RGPOST00.

SELECT-OPTIONS  SO_RCOMP    FOR FILCA-RCOMP.
PARAMETERS:     PA_RLDNR    LIKE FILCA-RLDNR,
                PA_RVERS    LIKE FILCA-RVERS,
                PA_RYEAR    LIKE FILCA-RYEAR,
                PA_PERID    LIKE FILCA-POPER,
                PA_TEST     DEFAULT 'X'.

* Positionen
SELECT ITEM TTYIN YOAIN ASCIN CURIN ADFIN FROM T854
       INTO CORRESPONDING FIELDS OF TABLE IT_ITEM
       ORDER BY ITEM.

* Gesellschaften
SELECT RCOMP FROM T850 INTO TABLE IT_COMP
             WHERE RCOMP IN SO_RCOMP.
CHECK SY-SUBRC EQ 0.

* Datenbankselektion
SELECT * FROM FILCT INTO TABLE I_FILCT
                    FOR ALL ENTRIES IN IT_COMP
                    WHERE RLDNR = PA_RLDNR
                    AND   RRCTY = '0'
                    AND   RLEVL = '0'
                    AND   RVERS = PA_RVERS
                    AND   RYEAR = PA_RYEAR
                    AND   RCOMP = IT_COMP-RCOMP.

SORT I_FILCT BY RACCT.
LOOP AT I_FILCT.

*   Aufri infos lesen
  IF A_ITEM-ITEM NE I_FILCT-RACCT.
    READ TABLE IT_ITEM INTO A_ITEM
                       WITH KEY ITEM = I_FILCT-RACCT
                       BINARY SEARCH.
  ENDIF.

*   Aufri check: Sechs Flags:
*   initial: OK
*   0      : Aufri  fehlt
*   1      : Aufri  zuviel
*    1.  2.   3.    4.   5.   6.
*   BWA Prtnr ZJhr  ZF1  ZF2  ZF3
*    1    0              0
*         1    0         0     0
*    ....
  CLEAR: LD_FLG, A_FILCA_WORK, A_FILCT.
  MOVE-CORRESPONDING I_FILCT TO: A_FILCA_WORK, A_FILCT.
*   BWA
  IF A_ITEM-TTYIN IS INITIAL.
    IF NOT A_FILCA_WORK-RMVCT IS INITIAL.
      A_FILCT-TTY = '1'.
      LD_FLG = 'X'.
      CLEAR A_FILCA_WORK-RMVCT.
    ENDIF.
  ELSE.
    IF A_FILCA_WORK-RMVCT IS INITIAL.
      A_FILCT-TTY = '0'.
      LD_FLG = 'X'.
    ENDIF.
  ENDIF.
*   Partner
  IF A_ITEM-ASCIN IS INITIAL.
    IF NOT A_FILCA_WORK-RASSC IS INITIAL.
      A_FILCT-ASC = '1'.
      LD_FLG = 'X'.
      CLEAR A_FILCA_WORK-RASSC.
    ENDIF.
  ELSE.
    IF A_FILCA_WORK-RASSC IS INITIAL.
      A_FILCT-ASC = '0'.
      LD_FLG = 'X'.
    ENDIF.
  ENDIF.
*   Zugangsjahr
  IF A_ITEM-YOAIN IS INITIAL.
    IF NOT A_FILCA_WORK-RYACQ IS INITIAL.
      A_FILCT-YOA = '1'.
      LD_FLG = 'X'.
      CLEAR A_FILCA_WORK-RYACQ.
    ENDIF.
  ELSE.
    IF A_FILCA_WORK-RYACQ IS INITIAL.
      A_FILCT-YOA = '0'.
      LD_FLG = 'X'.
    ENDIF.
  ENDIF.
*   Zusatzfelder
  CASE A_ITEM-ADFIN.
    WHEN SPACE.
      IF NOT A_FILCA_WORK-ADFLD1 IS INITIAL.
        A_FILCT-AD1 = '1'.
        LD_FLG = 'X'.
        CLEAR A_FILCA_WORK-ADFLD1.
      ENDIF.
      IF NOT A_FILCA_WORK-ADFLD2 IS INITIAL.
        A_FILCT-AD2 = '1'.
        LD_FLG = 'X'.
        CLEAR A_FILCA_WORK-ADFLD2.
      ENDIF.
      IF NOT A_FILCA_WORK-ADFLD3 IS INITIAL.
        A_FILCT-AD3 = '1'.
        LD_FLG = 'X'.
        CLEAR A_FILCA_WORK-ADFLD3.
      ENDIF.
    WHEN '1'.
      IF A_FILCA_WORK-ADFLD1 IS INITIAL.
        A_FILCT-AD1 = '0'.
        LD_FLG = 'X'.
      ENDIF.
      IF NOT A_FILCA_WORK-ADFLD2 IS INITIAL.
        A_FILCT-AD2 = '1'.
        LD_FLG = 'X'.
        CLEAR A_FILCA_WORK-ADFLD2.
      ENDIF.
      IF NOT A_FILCA_WORK-ADFLD3 IS INITIAL.
        A_FILCT-AD3 = '1'.
        LD_FLG = 'X'.
        CLEAR A_FILCA_WORK-ADFLD3.
      ENDIF.
    WHEN '2'.
      IF A_FILCA_WORK-ADFLD1 IS INITIAL.
        A_FILCT-AD1 = '0'.
        LD_FLG = 'X'.
      ENDIF.
      IF A_FILCA_WORK-ADFLD2 IS INITIAL.
        A_FILCT-AD2 = '0'.
        LD_FLG = 'X'.
      ENDIF.
      IF NOT A_FILCA_WORK-ADFLD3 IS INITIAL.
        A_FILCT-AD3 = '1'.
        LD_FLG = 'X'.
        CLEAR A_FILCA_WORK-ADFLD3.
      ENDIF.
    WHEN '3'.
      IF A_FILCA_WORK-ADFLD1 IS INITIAL.
        A_FILCT-AD1 = '0'.
        LD_FLG = 'X'.
      ENDIF.
      IF A_FILCA_WORK-ADFLD2 IS INITIAL.
        A_FILCT-AD2 = '0'.
        LD_FLG = 'X'.
      ENDIF.
      IF A_FILCA_WORK-ADFLD3 IS INITIAL.
        A_FILCT-AD3 = '0'.
        LD_FLG = 'X'.
      ENDIF.
  ENDCASE.

  IF NOT LD_FLG IS INITIAL.

    ADD FILCT-TSL01 FROM PA_PERID TO PA_PERID GIVING T_SUM.
    ADD FILCT-HSL01 FROM PA_PERID TO PA_PERID GIVING H_SUM.
    ADD FILCT-KSL01 FROM PA_PERID TO PA_PERID GIVING K_SUM.
    ADD FILCT-MSL01 FROM PA_PERID TO PA_PERID GIVING M_SUM.
    A_FILCA_WORK-TSL = T_SUM.
    A_FILCA_WORK-HSL = H_SUM.
    A_FILCA_WORK-KSL = K_SUM.
    A_FILCA_WORK-MSL = M_SUM.
    A_FILCA_WORK-POPER = PA_PERID.
    COLLECT A_FILCA_WORK INTO IT_FILCA_WORK.

    APPEND A_FILCT TO IT_FILCT.

  ELSE.
    DELETE I_FILCT.
  ENDIF.

ENDLOOP.

CHECK NOT IT_FILCT IS INITIAL.
SORT IT_FILCT BY RCOMP RACCT.

* Listausgabe
* Fehlende Aufrisse
WRITE: / 'Fehlende Aufrisse:'. ULINE.
PERFORM WRITE_LIST USING '0'.

* Zuviele Aufrisse
ULINE.
WRITE: / 'Zuviele Aufrisse:'. ULINE.
PERFORM WRITE_LIST USING '1'.

* Verbuchung
IF PA_TEST IS INITIAL.
  DELETE FILCT FROM I_FILCT.
  COMMIT WORK AND WAIT.
  LOOP AT IT_COMP INTO A_COMP.
    PERFORM REFRESH_IT.
    LOOP AT IT_FILCA_WORK INTO A_FILCA_WORK
                          WHERE RCOMP = A_COMP-RCOMP.
      MOVE-CORRESPONDING A_FILCA_WORK TO TAB_FILCA.
      COLLECT TAB_FILCA.
    ENDLOOP.
    PERFORM INIT_UPDA USING PA_PERID A_COMP-RCOMP.
    PERFORM UPDATE_DB.
    COMMIT WORK.
  ENDLOOP.
ENDIF.

*&---------------------------------------------------------------------*
*&      Form  WRITE_FILCT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_A_FILCT  text                                              *
*----------------------------------------------------------------------*
FORM WRITE_FILCT USING P_FILCT TYPE S_FILCT.

  WRITE: /4 A_FILCT-RACCT, 15 A_FILCT-RMVCT,  19 A_FILCT-RASSC,
         26 A_FILCT-RYACQ, 31 A_FILCT-ADFLD1, 42 A_FILCT-ADFLD2,
         53 A_FILCT-ADFLD3.

ENDFORM.                               " WRITE_FILCT


*&---------------------------------------------------------------------*
*&      Form  WRITE_LIST
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_0740   text                                                *
*----------------------------------------------------------------------*
FORM WRITE_LIST USING VALUE(V_FLG) TYPE C.
  DATA FLG_FIRST TYPE C.
  LOOP AT IT_COMP INTO A_COMP.
    ULINE. WRITE: /2 'Gesellschaft:', A_COMP-RCOMP. ULINE.
** BWA
    FLG_FIRST = 'X'.
    LOOP AT IT_FILCT INTO A_FILCT WHERE RCOMP = A_COMP-RCOMP
                                  AND   TTY EQ V_FLG.
      IF FLG_FIRST = 'X'.
        ULINE.
        WRITE: /4 'BWA:'. ULINE.
        PERFORM WRITE_HEADER.
        CLEAR FLG_FIRST.
      ENDIF.
      PERFORM WRITE_FILCT USING A_FILCT.
    ENDLOOP.
** Partner
    FLG_FIRST = 'X'.
    LOOP AT IT_FILCT INTO A_FILCT WHERE RCOMP = A_COMP-RCOMP
                                  AND   ASC EQ V_FLG.
      IF FLG_FIRST = 'X'.
        ULINE.
        WRITE: /4 'Partner:'. ULINE.
        PERFORM WRITE_HEADER.
        CLEAR FLG_FIRST.
      ENDIF.
      PERFORM WRITE_FILCT USING A_FILCT.
    ENDLOOP.
** Zugangsjahr
    FLG_FIRST = 'X'.
    LOOP AT IT_FILCT INTO A_FILCT WHERE RCOMP = A_COMP-RCOMP
                                  AND   YOA EQ V_FLG.
      IF FLG_FIRST = 'X'.
        ULINE.
        WRITE: /4 'Zugangsjahr:'. ULINE.
        PERFORM WRITE_HEADER.
        CLEAR FLG_FIRST.
      ENDIF.
      PERFORM WRITE_FILCT USING A_FILCT.
    ENDLOOP.
** Zusatzfeld 1
    FLG_FIRST = 'X'.
    LOOP AT IT_FILCT INTO A_FILCT WHERE RCOMP = A_COMP-RCOMP
                                  AND   AD1 EQ V_FLG.
      IF FLG_FIRST = 'X'.
        ULINE.
        WRITE: /4 'Zusatzfeld 1:'. ULINE.
        PERFORM WRITE_HEADER.
        CLEAR FLG_FIRST.
      ENDIF.
      PERFORM WRITE_FILCT USING A_FILCT.
    ENDLOOP.
** Zusatzfeld 2
    FLG_FIRST = 'X'.
    LOOP AT IT_FILCT INTO A_FILCT WHERE RCOMP = A_COMP-RCOMP
                                  AND   AD2 EQ V_FLG.
      IF FLG_FIRST = 'X'.
        ULINE.
        WRITE: /4 'Zusatzfeld 2:'. ULINE.
        PERFORM WRITE_HEADER.
        CLEAR FLG_FIRST.
      ENDIF.
      PERFORM WRITE_FILCT USING A_FILCT.
    ENDLOOP.
** Zusatzfeld 3
    FLG_FIRST = 'X'.
    LOOP AT IT_FILCT INTO A_FILCT WHERE RCOMP = A_COMP-RCOMP
                                  AND   AD3 EQ V_FLG.
      IF FLG_FIRST = 'X'.
        ULINE.
        WRITE: /4 'Zusatzfeld 3:'. ULINE.
        PERFORM WRITE_HEADER.
        CLEAR FLG_FIRST.
      ENDIF.
      PERFORM WRITE_FILCT USING A_FILCT.
    ENDLOOP.
  ENDLOOP.
ENDFORM.                               " WRITE_LIST

*&---------------------------------------------------------------------*
*&      Form  WRITE_HEADER
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM WRITE_HEADER.
  WRITE: /4 'Position', 15 'BWA', 19 'Partnr', 26 'ZJhr',
         31 'ZFeld 1', 42 'ZFeld 2', 53 'ZFeld 3'.
  ULINE.
ENDFORM.                               " WRITE_HEADER

INCLUDE: FF10IE00, FF10IE01, FF10IE99.
