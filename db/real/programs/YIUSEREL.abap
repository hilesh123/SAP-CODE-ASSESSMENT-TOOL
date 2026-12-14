*---------------------------------------------------------------------*
REPORT YIUSEREL  LINE-SIZE 255.
*---------------------------------------------------------------------*
TABLES: TNODE01R, TNODE01T, DOKIL, DOKTL, T002.
TABLES: YIT_RELN, *YIT_RELN, YIT_RELN_TITEL.
SELECTION-SCREEN BEGIN OF BLOCK BL1 WITH FRAME TITLE TEXT-BL1
                                    NO INTERVALS.
  PARAMETERS: PRELN   LIKE YIT_RELN-SAPRL.
* parameters     par1 like spfli-carrid.
* selection-screen comment /10(20) text-com.
SELECTION-SCREEN END OF BLOCK BL1.
SELECTION-SCREEN BEGIN OF BLOCK BL2 WITH FRAME TITLE TEXT-BL2
                                    NO INTERVALS.
  PARAMETERS: PREAD   AS CHECKBOX DEFAULT SPACE.
  PARAMETERS: PUPDA   AS CHECKBOX DEFAULT SPACE.
  PARAMETERS: PWORK   AS CHECKBOX DEFAULT 'X'.
  PARAMETERS: PMCOD   AS CHECKBOX DEFAULT ' '.
SELECTION-SCREEN END OF BLOCK BL2.


DATA           RELEASE(3)  TYPE C.
DATA           RELEASE2(3) TYPE C.
DATA           TAB_TNODE LIKE TNODE01R OCCURS 0 WITH HEADER LINE.
DATA           TAB_RELN  LIKE YIT_RELN OCCURS 0 WITH HEADER LINE.
DATA  BEGIN OF TAB_TRELN OCCURS 0.
        INCLUDE STRUCTURE YIT_RELN_TITEL.
DATA  END   OF TAB_TRELN.
DATA           ACT_TABIX LIKE SY-TABIX.
DATA           LOC_TITEL LIKE DSYST-DOKTITLE.
DATA           LOC_LILLI LIKE SY-LILLI.
DATA           FLAG_CHANGE.
FIELD-SYMBOLS: <ACT_LINE>.
FIELD-SYMBOLS: <SAPRL>.
FIELD-SYMBOLS: <APPLI>.
FIELD-SYMBOLS: <NODE_ID>.
FIELD-SYMBOLS: <REF_OBJECT>.
*
CONSTANTS: CONST_REFTYP_NOTE LIKE TNODE01R-REF_TYPE VALUE 'DOKU',
           CONST_REFOBJ_NOTE(4) TYPE C              VALUE 'RELN',
           CONST_APPLIC_XX   LIKE YIT_RELN-APPLI    VALUE 'XX'.
*
  PERFORM CHECK_RELEASE CHANGING PRELN.
  IF  NOT SY-SUBRC IS INITIAL.
    MESSAGE I900(YI) WITH TEXT-900.
    EXIT.
  ENDIF.
  IF NOT PMCOD IS INITIAL.
    IF NOT ( PWORK IS INITIAL
         AND PREAD IS INITIAL
         AND PUPDA IS INITIAL ).
      MESSAGE I900(YI) WITH TEXT-903 TEXT-904.
      EXIT.
    ENDIF.
  ENDIF.
*
  RELEASE  = PRELN.
  RELEASE2 = PRELN.
  IF PRELN+2(1) = 'A'.
    RELEASE2+2(1) = '_'.
  ENDIF.
*---------------------------------------------------------------------*
* release notes read into admin tables of IDA
*---------------------------------------------------------------------*
  IF NOT PREAD IS INITIAL.
    DELETE FROM YIT_RELN WHERE SAPRL = PRELN.
    PERFORM A_RELEASE_NOTE_READ.
    INSERT YIT_RELN FROM TABLE TAB_RELN.
    FREE TAB_RELN.
*---------------------------------------------------------------------*
* read missing/new release notes into admin tables of IDA
*---------------------------------------------------------------------*
  ELSEIF NOT PUPDA IS INITIAL.
    PERFORM A_RELEASE_NOTE_READ.
    SELECT * FROM YIT_RELN INTO CORRESPONDING FIELDS OF TABLE TAB_TRELN
                           WHERE SAPRL = PRELN.
    LOOP AT TAB_RELN.
      LOOP AT TAB_TRELN TRANSPORTING NO FIELDS
                        WHERE NODE_ID    = TAB_RELN-NODE_ID
                        AND   REF_OBJECT = TAB_RELN-REF_OBJECT.
        EXIT.
      ENDLOOP.
      CHECK SY-SUBRC IS INITIAL.
      DELETE TAB_RELN.
    ENDLOOP.
    IF NOT TAB_RELN[] IS INITIAL.
      INSERT YIT_RELN FROM TABLE TAB_RELN.
    ENDIF.
    FREE    TAB_RELN.
    REFRESH TAB_TRELN.
  ENDIF.

*---------------------------------------------------------------------*
* release notes mantain
*---------------------------------------------------------------------*
  IF NOT PWORK IS INITIAL.
    SELECT * FROM YIT_RELN INTO TABLE TAB_TRELN
                           WHERE SAPRL = PRELN.
*   prepare list output
    ASSIGN SY-LISEL+0(*)       TO <ACT_LINE>.
    ASSIGN SY-LISEL+0(4)    TO <SAPRL>.
    ASSIGN SY-LISEL+4(2)    TO <APPLI>.
    ASSIGN SY-LISEL+72(32)  TO <NODE_ID>.
    ASSIGN SY-LISEL+106(60) TO <REF_OBJECT>.
    LOOP AT TAB_TRELN.
      PERFORM TRELN_TITEL.
      MODIFY TAB_TRELN TRANSPORTING DOKTITLE.
    ENDLOOP.
*   list output
    PERFORM A_LIST_OUTPUT.
  ENDIF.

*---------------------------------------------------------------------*
* matchcode build up
*---------------------------------------------------------------------*
  IF NOT PMCOD IS INITIAL.
    SELECT * FROM YIT_RELN INTO CORRESPONDING FIELDS OF TABLE TAB_TRELN
                           WHERE SAPRL = PRELN.
    DELETE FROM YIT_RELN_TITEL WHERE SAPRL = PRELN.
    IF TAB_TRELN[] IS INITIAL.
      NEW-LINE.
      WRITE: 'Number of entries'(NUM).
      WRITE: ': ', 0.
      EXIT.                                      "<==============(EXIT)
    ENDIF. "
    SELECT * FROM T002 WHERE LAHQ = 1. "only full transl.: or lahq = 2.
      CLEAR FLAG_CHANGE.
      LOOP AT TAB_TRELN.
        TAB_TRELN-DOKLANGU = T002-SPRAS.
        PERFORM TRELN_TITEL.
        IF FLAG_CHANGE IS INITIAL.
          IF SY-SUBRC IS INITIAL.
            FLAG_CHANGE = 'X'.
          ENDIF.
        ENDIF.
        MODIFY TAB_TRELN TRANSPORTING DOKLANGU DOKTITLE.
      ENDLOOP.
*     at least one titel found ?
      CHECK NOT FLAG_CHANGE IS INITIAL.
*     at least one titel found ?
      INSERT YIT_RELN_TITEL FROM TABLE TAB_TRELN.
      NEW-LINE.
      WRITE: 'Number of entries'(NUM).
      WRITE: 'Language'(LAN), T002-SPRAS.
      DESCRIBE TABLE TAB_TRELN LINES SY-DBCNT.
      WRITE: ': ', SY-DBCNT.
    ENDSELECT.
  ENDIF.

*---------------------------------------------------------------------*
  TOP-OF-PAGE.
*---------------------------------------------------------------------*
  WRITE: 1 'Rel'(CO1), 5 'App'(CO2), 10 'Titel'(CO3).
  WRITE: 73 'Node_Id'(CO4), 107 'Ref_Object'(CO5).
  ULINE.
*---------------------------------------------------------------------*
  AT LINE-SELECTION.
*---------------------------------------------------------------------*
"   SY-LISEL   Inhalt der ausgew hlten Zeile
"   SY-LILLI   Absolute Nummer dieser Zeile in der angezeigten Liste
"   SY-LISTI   Index dieser Liste - in der Regel SY-LSIND - 1
    IF SY-UCOMM = 'PICK'.
      PERFORM DISPLAY_TEXT USING <NODE_ID>.
      CLEAR SY-UCOMM.
    ENDIF.
*---------------------------------------------------------------------*
  AT USER-COMMAND.
*---------------------------------------------------------------------*
"   SY-LISEL   Inhalt der ausgew hlten Zeile
"   SY-LILLI   Absolute Nummer dieser Zeile in der angezeigten Liste
"   SY-LISTI   Index dieser Liste - in der Regel SY-LSIND - 1
  CASE SY-UCOMM.
    WHEN 'PICK'.
      PERFORM DISPLAY_TEXT USING <NODE_ID>.
    WHEN 'CHAN_REL'.
      PERFORM POPUP_FOR_CHANGE USING 9001.
    WHEN 'CHAN_APP'.
      PERFORM POPUP_FOR_CHANGE USING 9002.
    WHEN 'DELETE'.
      PERFORM DELETE_ENTRY.
    WHEN OTHERS.
      WRITE 'Unknown functioncode'.
  ENDCASE.
  CLEAR SY-UCOMM.


*---------------------------------------------------------------------*
" a_list_output
*---------------------------------------------------------------------*
FORM A_LIST_OUTPUT.
  LEAVE TO LIST-PROCESSING.
  SET PF-STATUS 'LIST'.
  LOOP AT TAB_TRELN.
    NEW-LINE.
    WRITE   TAB_TRELN-SAPRL      UNDER 'Rel'(CO1).
    WRITE   TAB_TRELN-APPLI      UNDER 'App'(CO2).
    WRITE   TAB_TRELN-DOKTITLE   UNDER 'Titel'(CO3).
    WRITE   TAB_TRELN-NODE_ID    UNDER 'Node_Id'(CO4).
    WRITE:  TAB_TRELN-REF_OBJECT UNDER 'Ref_Object'(CO5).
  ENDLOOP. "at tab_treln.
ENDFORM. "a_list_output.


*---------------------------------------------------------------------*
" a_release_note_read
*---------------------------------------------------------------------*
FORM A_RELEASE_NOTE_READ.
  SELECT * FROM TNODE01R INTO TABLE TAB_TNODE
  WHERE REF_TYPE = CONST_REFTYP_NOTE
  AND   REF_OBJECT LIKE 'RELN%'.
*
  LOOP AT TAB_TNODE TRANSPORTING NO FIELDS
                    WHERE NOT ( REF_OBJECT CS RELEASE  OR
                                REF_OBJECT CS RELEASE2     ).
    DELETE TAB_TNODE.
  ENDLOOP.
*
  TAB_RELN-SAPRL = PRELN.
  LOOP AT TAB_TNODE.
    MOVE-CORRESPONDING TAB_TNODE TO TAB_RELN.
    SHIFT TAB_TNODE-REF_OBJECT LEFT BY 4 PLACES.
    WHILE NOT (     (     TAB_TNODE-REF_OBJECT+0(1) >= 'A'
                      AND TAB_TNODE-REF_OBJECT+0(1) <= 'Z' )
                AND (     TAB_TNODE-REF_OBJECT+1(1) >= 'A'
                      AND TAB_TNODE-REF_OBJECT+1(1) <= 'Z' )  ).
      SHIFT TAB_TNODE-REF_OBJECT LEFT BY 1 PLACES.
      IF TAB_TNODE-REF_OBJECT IS INITIAL.
        EXIT.
      ENDIF.
    ENDWHILE.
    TAB_RELN-APPLI = TAB_TNODE-REF_OBJECT+0(2).
    APPEND TAB_RELN.
  ENDLOOP.
  SORT TAB_RELN.
  DELETE ADJACENT DUPLICATES FROM TAB_RELN.
ENDFORM. "a_release_note_read
*---------------------------------------------------------------------*
" check_pick
*---------------------------------------------------------------------*
FORM CHECK_PICK.
  CLEAR ACT_TABIX.
  LOOP AT TAB_TRELN WHERE NODE_ID = <NODE_ID>
                    AND   REF_OBJECT = <REF_OBJECT>.
    ACT_TABIX = SY-TABIX.
    EXIT.
  ENDLOOP.
  CHECK NOT SY-SUBRC IS INITIAL.
  MESSAGE I900(YI) WITH TEXT-902.
ENDFORM. "check_pick.
*---------------------------------------------------------------------*
" check_release
*---------------------------------------------------------------------*
FORM CHECK_RELEASE CHANGING P_REL LIKE YIT_RELN-SAPRL.
  DATA LOC_REL LIKE YIT_RELN-SAPRL.
  CLEAR SY-SUBRC.
  CONDENSE P_REL NO-GAPS.
  LOC_REL = P_REL.
  CHECK  NOT ( LOC_REL+0(2) >= '31' AND LOC_REL+0(2) <= '99' )
     OR  NOT ( LOC_REL+2(1) >= 'A'  AND LOC_REL+2(1) <= 'Z'  )
     OR  NOT ( LOC_REL+3(1)  = ' '                        ).
  SY-SUBRC = 8.
ENDFORM.
*---------------------------------------------------------------------*
" delete_entry
*---------------------------------------------------------------------*
FORM DELETE_ENTRY.
  DATA LOC_ANSWER.
  DATA LOC_LINE(120).
  PERFORM CHECK_PICK.
  CHECK SY-SUBRC IS INITIAL.
  CONCATENATE TAB_TRELN-SAPRL TAB_TRELN-APPLI TAB_TRELN-DOKTITLE
              INTO LOC_LINE SEPARATED BY SPACE.
  CALL FUNCTION 'DD_POPUP_TO_CONFIRM_CANCEL'
             EXPORTING
               TEXTLINE1 = LOC_LINE
               TEXTLINE2 = TEXT-CC2
               TITLE     = TEXT-DEL
           IMPORTING
               ANSWER    = LOC_ANSWER.
  CHECK LOC_ANSWER = 'C'.
* delete in itab und dbtab !
  YIT_RELN = TAB_TRELN.
  DELETE TAB_TRELN INDEX ACT_TABIX.
  DELETE YIT_RELN.
  CLEAR <ACT_LINE>.
  MODIFY CURRENT LINE.
ENDFORM. "delete_entry.
*---------------------------------------------------------------------*
" popup_for_change
*---------------------------------------------------------------------*
FORM POPUP_FOR_CHANGE USING P_SCREEN.
  PERFORM CHECK_PICK.
  CHECK SY-SUBRC IS INITIAL.
  CLEAR FLAG_CHANGE.
  IF SY-LILLI > 3.
    LOC_LILLI = SY-LILLI - 3.
  ELSE.
    LOC_LILLI = 1.
  ENDIF.
  SET PF-STATUS 'POPUP'.
  CALL SCREEN P_SCREEN STARTING AT 4 LOC_LILLI.
  SET PF-STATUS 'LISTE'.
* update list
  CHECK NOT FLAG_CHANGE IS INITIAL.
  CLEAR FLAG_CHANGE.
  <SAPRL> = TAB_TRELN-SAPRL.
  <APPLI> = TAB_TRELN-APPLI.
  MODIFY CURRENT LINE.
ENDFORM.
*---------------------------------------------------------------------*
" display_text
*---------------------------------------------------------------------*
FORM DISPLAY_TEXT USING P_NODE_ID.
  DATA LOC_NODE_ID LIKE TNODE01R-NODE_ID.
    PERFORM CHECK_PICK.
    CHECK SY-SUBRC IS INITIAL.
    LOC_NODE_ID = P_NODE_ID.
    LOOP AT TAB_TRELN WHERE NODE_ID = LOC_NODE_ID.
      CALL FUNCTION 'DSYS_SHOW'
           EXPORTING
               DOKCLASS  = TAB_TRELN-REF_OBJECT+0(4)
               DOKLANGU  = SY-LANGU
               DOKNAME   = TAB_TRELN-REF_OBJECT+4
          EXCEPTIONS
               OTHERS = 4.
      EXIT.
    ENDLOOP. "at tab_treln where node_id = loc_node_id.
ENDFORM.
*---------------------------------------------------------------------*
" treln_titel
*---------------------------------------------------------------------*
FORM TRELN_TITEL.
  CLEAR TAB_TRELN-DOKTITLE.
  CALL FUNCTION 'DOKU_OBJECT_TITLE'
         EXPORTING
               DOKCLASS  = TAB_TRELN-REF_OBJECT+0(4)
               DOKLANGU  = SY-LANGU
               DOKNAME   = TAB_TRELN-REF_OBJECT+4
         IMPORTING
               DOKTITLE  = TAB_TRELN-DOKTITLE
         EXCEPTIONS
               NO_TITLE = 4.
  CLEAR SY-SUBRC.
  CHECK TAB_TRELN-DOKTITLE IS INITIAL.
  CONCATENATE  '<' TAB_TRELN-REF_OBJECT+4 '>' INTO TAB_TRELN-DOKTITLE.
  SY-SUBRC = 4.
ENDFORM.
*---------------------------------------------------------------------*
" return to liste
*---------------------------------------------------------------------*
FORM RETURN_TO_LISTE.
  SET PF-STATUS 'LISTE' IMMEDIATELY.
  SET SCREEN 0.
  LEAVE SCREEN.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Module  check_application INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE CHECK_APPLICATION INPUT.
  IF TAB_TRELN-APPLI+0(1) < 'A'
  OR TAB_TRELN-APPLI+0(1) > 'Z'
  OR TAB_TRELN-APPLI+1(1) < 'A'
  OR TAB_TRELN-APPLI+1(1) > 'Z'.
    MESSAGE E900(YI) WITH TEXT-901.
  ENDIF.
ENDMODULE. "check_application input.
*&---------------------------------------------------------------------*
*&      Module  check_release   INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE CHECK_RELEASE INPUT.
  PERFORM CHECK_RELEASE CHANGING TAB_TRELN-SAPRL.
  IF  NOT SY-SUBRC IS INITIAL.
    MESSAGE E900(YI) WITH TEXT-900.
  ENDIF.
ENDMODULE. "check_release input.
*&---------------------------------------------------------------------*
*&      Module  user_command_escape  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_ESCAPE INPUT.
  IF SY-UCOMM = 'ESCA'.
    PERFORM RETURN_TO_LISTE.
  ENDIF.
ENDMODULE.                 " user_command_escape input.
*&---------------------------------------------------------------------*
*&      Module  user_command_PopUp   INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_POPUP INPUT.
  IF SY-UCOMM = 'BACK'.
    *YIT_RELN = TAB_TRELN.
    READ TABLE TAB_TRELN WITH KEY *YIT_RELN.
    IF NOT SY-SUBRC IS INITIAL.
      SELECT SINGLE * FROM YIT_RELN
      WHERE SAPRL       = *YIT_RELN-SAPRL
      AND   APPLI       = *YIT_RELN-APPLI
      AND   NODE_ID     = *YIT_RELN-NODE_ID
      AND   NAMESPACE   = *YIT_RELN-NAMESPACE
      AND   REF_OBJECT  = *YIT_RELN-REF_OBJECT.
    ENDIF.
*   gibt's schon
    IF SY-SUBRC IS INITIAL.
      READ TABLE TAB_TRELN INDEX ACT_TABIX.
*     ueberhaupt Aenderung ?
      IF *YIT_RELN <> TAB_TRELN.
        MESSAGE I002(YI) WITH *YIT_RELN-SAPRL *YIT_RELN-APPLI
                              *YIT_RELN-NODE_ID *YIT_RELN-REF_OBJECT.
      ENDIF.
*   gibt's noch nicht : update
    ELSE.
      READ TABLE TAB_TRELN INDEX ACT_TABIX.
      IF NOT SY-SUBRC IS INITIAL.
        BREAK-POINT. "Program Problem
      ENDIF.
*     sofortiger update in itab und dbtab
      LOC_TITEL = TAB_TRELN-DOKTITLE.
      YIT_RELN = TAB_TRELN.
      DELETE YIT_RELN.
      DELETE TAB_TRELN INDEX ACT_TABIX.
      INSERT *YIT_RELN INTO TAB_TRELN INDEX ACT_TABIX.
      INSERT *YIT_RELN.
      READ TABLE TAB_TRELN INDEX ACT_TABIX.
      TAB_TRELN-DOKTITLE = LOC_TITEL.
      MODIFY TAB_TRELN INDEX ACT_TABIX TRANSPORTING DOKTITLE.
      FLAG_CHANGE = 'X'.
    ENDIF.
  ENDIF.
  PERFORM RETURN_TO_LISTE.
ENDMODULE.                 " user_command_PopUp   INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_POPUP  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_POPUP OUTPUT.
  SET PF-STATUS 'POPUP'.
  SET TITLEBAR SY-DYNNR.
ENDMODULE.                 " USER_COMMAND_POPUP  OUTPUT
