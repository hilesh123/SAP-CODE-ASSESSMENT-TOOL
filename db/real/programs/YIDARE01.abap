REPORT YIDARE01 NO STANDARD PAGE HEADING MESSAGE-ID YI
                LINE-SIZE 255.
* type definitions
TYPE-POOLS CXTAB.
* macros   IDA
INCLUDE YIDAMACR.                          " macros
* constans IDA
INCLUDE YIDACONS.                          " constants
* data     IDA
INCLUDE YIDADATA.                          " data
* tables   IDA
INCLUDE YIDAOTAB.                          "original,reference
TABLES: DOKHL, SFRELN,
        YIT_PROC,
        YIT_EXAM,
        YIT_TRAI.
TABLES: YIT_DATYP, YIT_DATYPL.
DATA    ACTUAL_UTYPE LIKE YIT_R1MAT-UTYPE VALUE SPACE.
DATA    RNG_IDENT LIKE CONST_RANGE_IDENT_INIT OCCURS 0 WITH HEADER LINE.
DATA:   TAB_DATYP  LIKE YIT_DATYP  OCCURS 0 WITH HEADER LINE.
DATA:   TAB_DATYPL LIKE YIT_DATYPL OCCURS 0 WITH HEADER LINE.
DATA:   TAB_REF    LIKE YIS_TABREF OCCURS 0 WITH HEADER LINE.
DATA:   BEGIN OF TAB_RELN OCCURS 0,
          OBJECT     LIKE DOKHL-OBJECT,
          DOKTITLE   LIKE DSYST-DOKTITLE,
          REL        LIKE SFRELN-REL,
        END   OF TAB_RELN.
DATA:   TAB_PROC   LIKE YIT_PROC   OCCURS 0 WITH HEADER LINE.
DATA:   TAB_TRAI   LIKE YIT_TRAI   OCCURS 0 WITH HEADER LINE.
DATA:   TAB_EXAM   LIKE YIT_EXAM   OCCURS 0 WITH HEADER LINE.
DATA:   TAB_DFIES  LIKE DFIES      OCCURS 0 WITH HEADER LINE.
* names
DATA: BEGIN OF NAME_FORM_SELREF,
        F(5)  TYPE C VALUE 'SREL_',
        DTYPE LIKE YIT_DATYP-DATYP,
      END   OF NAME_FORM_SELREF.
DATA: BEGIN OF NAME_TABREF,
        YIT_R1(6) TYPE C VALUE 'YIT_R1',
        DTYPE LIKE YIT_DATYP-DATYP,
      END   OF NAME_TABREF.
DATA: BEGIN OF NAME_TABSAV,
        TAB_SAV(6) TYPE C VALUE 'TAB_SAV',
        DTYPE LIKE YIT_DATYP-DATYP,
      END   OF NAME_TABSAV.
DATA: BEGIN OF NAME_FIELDYITPROC,
        TAB(8) TYPE C VALUE 'YIT_PROC',
        SEP    TYPE C VALUE '-',
        FLD    LIKE DFIES-FIELDNAME,
      END   OF NAME_FIELDYITPROC.
DATA: BEGIN OF NAME_FIELDYITEXAM,
        TAB(8) TYPE C VALUE 'YIT_EXAM',
        SEP    TYPE C VALUE '-',
        FLD    LIKE DFIES-FIELDNAME,
      END   OF NAME_FIELDYITEXAM.
DATA: BEGIN OF NAME_FIELDYITTRAI,
        TAB(8) TYPE C VALUE 'YIT_TRAI',
        SEP    TYPE C VALUE '-',
        FLD    LIKE DFIES-FIELDNAME,
      END   OF NAME_FIELDYITTRAI.
DATA: BEGIN OF NAME_FIELDYITRELN,
        TAB(8) TYPE C VALUE 'YIT_RELN',
        SEP    TYPE C VALUE '-',
        FLD    LIKE DFIES-FIELDNAME,
      END   OF NAME_FIELDYITRELN.
DATA: BEGIN OF NAME_FIELDTABREF,
        TAB(7) TYPE C VALUE 'TAB_REF',
        SEP    TYPE C VALUE '-',
        FLD    LIKE DFIES-FIELDNAME,
      END   OF NAME_FIELDTABREF.
DATA  DFIES_TABNAME LIKE DFIES-TABNAME.
DATA  LOC_OUTPUTLEN LIKE DFIES-OUTPUTLEN.
FIELD-SYMBOLS: <FIELD>, <IDENT>.




*
*----------------------------------------------------------------------*
* selection-screen
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK SEL_REPORT01 WITH FRAME TITLE TXT_BLCK.
  SELECT-OPTIONS: RNG_RELN FOR DOKHL-OBJECT
                           MATCHCODE OBJECT YIMP,
                  RNG_PROC FOR YIT_PROC-IDENT
                           MATCHCODE OBJECT YIMP,
                  RNG_TRAI FOR YIT_TRAI-IDENT
                           MATCHCODE OBJECT YIMT,
                  RNG_EXAM FOR YIT_EXAM-IDENT
                           MATCHCODE OBJECT YIME.
SELECTION-SCREEN END   OF BLOCK SEL_REPORT01.
*----------------------------------------------------------------------*
* event init
*----------------------------------------------------------------------*
INITIALIZATION.
  DATA LOCTAB_EXCLUDE OCCURS 0.
  TXT_BLCK = TEXT-USE.
  SET TITLEBAR 'TIT' WITH TEXT-USE.
* set pf-status 'YIDA_REPORT'.
  CALL FUNCTION 'RS_SET_SELSCREEN_STATUS'
       EXPORTING P_STATUS = 'REPORT'
       TABLES
              P_EXCLUDE = LOCTAB_EXCLUDE.
*----------------------------------------------------------------------*
* event select-screen output
*----------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.
*?  data: flg1 value 'X', flg2, utyp like yit_r1bom-utype.
*?  data: flg3, flg4, flg5.
*?  perform authority_check using    utyp
*?                          changing flg1 flg2 flg3 flg4 flg5.
*----------------------------------------------------------------------*
* event select-screen input
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
  CHECK NOT SY-UCOMM IS INITIAL.
  IF SY-UCOMM = CONST_FUNC-EXIT.
" or sy-ucomm = const_func-abbr.
    LEAVE PROGRAM.
  ENDIF.
  REFRESH RNG_IDENT.
  IF   RNG_PROC[] IS INITIAL
  AND  RNG_TRAI[] IS INITIAL
  AND  RNG_EXAM[] IS INITIAL
  AND  RNG_RELN[] IS INITIAL.
    LEAVE PROGRAM.
  ENDIF.
  REFRESH RNG_IDENT.
  RNG_IDENT = CONST_RANGE_IDENT_INIT.
*
* usage ides process
  IF NOT RNG_PROC[] IS INITIAL.
    SET TITLEBAR 'TIT' WITH TEXT-USE TEXT-UPR.
    SELECT IDENT TITEL FROM YIT_PROC INTO CORRESPONDING FIELDS
                                     OF TABLE TAB_PROC
                       WHERE IDENT IN RNG_PROC
                       AND   LANGU = SY-LANGU.
    APPEND LINES OF RNG_PROC TO RNG_IDENT.
    ACTUAL_UTYPE = CONST_UTYPE_PROCESS  .
* usage training course
  ELSEIF NOT RNG_TRAI[] IS INITIAL.
    SET TITLEBAR 'TIT' WITH TEXT-USE TEXT-UTR.
    SELECT IDENT TITEL FROM YIT_TRAI INTO CORRESPONDING FIELDS
                                     OF TABLE TAB_TRAI
                       WHERE IDENT IN RNG_TRAI
                       AND   LANGU = SY-LANGU.
    APPEND LINES OF RNG_TRAI TO RNG_IDENT.
    ACTUAL_UTYPE = CONST_UTYPE_TRAINING .
* usage demo example
  ELSEIF NOT RNG_EXAM[] IS INITIAL.
    SET TITLEBAR 'TIT' WITH TEXT-USE TEXT-UEX.
    SELECT IDENT TITEL FROM YIT_EXAM INTO CORRESPONDING FIELDS
                                     OF TABLE TAB_EXAM
                       WHERE IDENT IN RNG_EXAM
                       AND   LANGU = SY-LANGU.
    APPEND LINES OF RNG_EXAM TO RNG_IDENT.
    ACTUAL_UTYPE = CONST_UTYPE_EXAMPLE  .
* usage release note
  ELSEIF NOT RNG_RELN[] IS INITIAL.
    SET TITLEBAR 'TIT' WITH TEXT-USE TEXT-URE.
    SELECT OBJECT FROM DOKHL    INTO CORRESPONDING FIELDS
                                     OF TABLE TAB_RELN
                  WHERE OBJECT IN RNG_RELN
                    AND ID    = CONST_RELN-ID
                    AND TYP   = CONST_RELN-TYP
                    AND LANGU = SY-LANGU.
   APPEND LINES OF RNG_RELN TO RNG_IDENT.
   ACTUAL_UTYPE = CONST_UTYPE_RELINFO  .
   LOOP AT TAB_RELN INTO TAB_RELN-OBJECT.
     CALL FUNCTION 'DOKU_OBJECT_TITLE'
            EXPORTING
               DOKCLASS   = TAB_RELN-OBJECT+0(4)   "const_reln-dokclass
               DOKNAME    = TAB_RELN-OBJECT+4
            IMPORTING
               DOKTITLE   = TAB_RELN-DOKTITLE
         EXCEPTIONS
               OTHERS = 2.
      CLEAR SFRELN-REL.
      SELECT SINGLE * FROM SFRELN WHERE TXTKEY = TAB_RELN-OBJECT+4.
      TAB_RELN-REL = SFRELN-REL.
      MODIFY TAB_RELN TRANSPORTING DOKTITLE REL.
    ENDLOOP.
  ENDIF.
* build listing
  DATA FLAG.
  LEAVE TO LIST-PROCESSING.
  NEW-PAGE.
* header
  PERFORM DATA_BUFFER(YIDAPOOL) TABLES RNG_IDENT
                                USING  SPACE
                                       ACTUAL_UTYPE.
  LOOP AT TAB_PROC.
    PERFORM HEADER_LINE USING NAME_FIELDYITPROC-TAB
                              TAB_PROC-IDENT
                              TAB_PROC-TITEL.
    PERFORM DATA_OF_ONE_IDENT TABLES DUMMY_TABLE
                              USING  SPACE
                                     CONST_UTYPE_PROCESS
                                     TAB_PROC-IDENT.
  ENDLOOP.
  LOOP AT TAB_TRAI.
    PERFORM HEADER_LINE USING NAME_FIELDYITTRAI-TAB
                              TAB_TRAI-IDENT
                              TAB_TRAI-TITEL.
    PERFORM DATA_OF_ONE_IDENT TABLES DUMMY_TABLE
                              USING SPACE
                                    CONST_UTYPE_TRAINING
                                    TAB_TRAI-IDENT.
  ENDLOOP.
  LOOP AT TAB_EXAM.
    PERFORM HEADER_LINE USING NAME_FIELDYITEXAM-TAB
                              TAB_EXAM-IDENT
                              TAB_EXAM-TITEL.
    PERFORM DATA_OF_ONE_IDENT TABLES DUMMY_TABLE
                              USING SPACE
                                    CONST_UTYPE_EXAMPLE
                                    TAB_EXAM-IDENT.
  ENDLOOP.
  LOOP AT TAB_RELN.
    PERFORM HEADER_LINE USING SPACE
                              TAB_RELN-REL
                              TAB_RELN-DOKTITLE.
    PERFORM DATA_OF_ONE_IDENT TABLES DUMMY_TABLE
                              USING SPACE
                                    CONST_UTYPE_RELINFO
                                    TAB_RELN-OBJECT.
  ENDLOOP.
* header line
FORM HEADER_LINE USING TABNAME
                  IDENT
                  TITEL.
  DATA: LOC_HEADERLINE(255) TYPE C.
  DATA: LOC_INDEX           TYPE I.
  DFIES_TABNAME        = TABNAME.
  LOC_HEADERLINE    = IDENT.
  LOC_HEADERLINE+11 = TITEL.
" call function 'GET_FIELDTAB'
"          exporting
"            tabname  = dfies_tabname
"          tables
"            fieldtab = tab_dfies
"          exceptions
"            others   = 8.
" read table tab_dfies index 1.
""write tab_dfies-scrtext_l inverse color 1.
  NEW-LINE.
  SKIP 1.
  WRITE AT (255) LOC_HEADERLINE  COLOR 1.
  SKIP 1.
ENDFORM.
* Data list
FORM DATA_OF_ONE_IDENT TABLES PTAB_TREE_LIST
                       USING  P_TREEFLAG P_UTYPE P_IDENT.
  DATA LOCTAB_TXT   LIKE YIS_TABTXT    OCCURS 0 WITH HEADER LINE.
  DATA LOCRNG_IDENT LIKE CONST_RANGE_IDENT_INIT
                                       OCCURS 0 WITH HEADER LINE.
  DATA: BEGIN OF LOC_WA_TREE_LIST,
          NODE_FLAG,
          LINE       LIKE SY-LISEL,
          DATYP      LIKE YIT_DATYP-DATYP,
          OKEY       LIKE YIS_ORGKY1,
        END   OF LOC_WA_TREE_LIST.
  DATA LOC_TABIX_DETAIL LIKE SY-TABIX.
  DATA LOC_TABIX_CLIENT LIKE SY-TABIX.
  DATA LOC_TABIX_USER   LIKE SY-TABIX.
  DATA LOC_CLIENT       LIKE SY-MANDT.
  DATA LOC_USER         LIKE SY-UNAME.
  DATA LOC_MASK(10)                    VALUE '==        '.
  DATA LOC_FULLNAME(30) TYPE C.
  LOCRNG_IDENT = CONST_RANGE_IDENT_INIT.
  LOCRNG_IDENT-LOW = P_IDENT.
  APPEND LOCRNG_IDENT.
  PERFORM SELECT_DATYP.
  LOOP AT TAB_DATYPL.
    REFRESH TAB_REF.
    NAME_TABREF-DTYPE      = TAB_DATYPL-DATYP.
    NAME_TABSAV-DTYPE      = TAB_DATYPL-DATYP.
*del)  select * from (name_tabref) appending corresponding fields
*del)                              of table tab_ref
*del)                  where ident = p_ident
*del)                  and   utype = p_utype.
    NAME_FORM_SELREF-DTYPE = TAB_DATYPL-DATYP.
    PERFORM (NAME_FORM_SELREF) IN PROGRAM YIDAPOOL TABLES  TAB_REF
                                                           LOCTAB_TXT
                                                           LOCRNG_IDENT
                                                   USING   P_UTYPE
                                                           P_TREEFLAG.
    CHECK NOT TAB_REF[] IS INITIAL.
    DFIES_TABNAME = NAME_TABREF.
    CALL FUNCTION 'GET_FIELDTAB'
         EXPORTING
          TABNAME  = DFIES_TABNAME
        TABLES
          FIELDTAB = TAB_DFIES
        EXCEPTIONS
          OTHERS   = 8.
*   text 'kind of data' / modus intrnal report -----------------------
    IF P_TREEFLAG = SPACE.
      NEW-LINE.
      WRITE AT 3(253) TAB_DATYPL-STEXT COLOR 2.
      NEW-LINE.
      WRITE '   '.
      LOOP AT TAB_DFIES FROM 3.
        IF TAB_DFIES-FIELDNAME = 'REF_FLDKY'.
          LOC_TABIX_DETAIL = SY-TABIX.
        ELSEIF TAB_DFIES-FIELDNAME = 'DAT_UCLNT'.
          LOC_TABIX_CLIENT = SY-TABIX.
        ELSEIF TAB_DFIES-FIELDNAME = 'DAT_UNAME'.
          LOC_TABIX_USER   = SY-TABIX.
          DESCRIBE FIELD LOC_FULLNAME LENGTH TAB_DFIES-OUTPUTLEN
                      IN CHARACTER MODE.
          WRITE AT (TAB_DFIES-OUTPUTLEN)  TAB_DFIES-REPTEXT
                                          INVERSE COLOR 2.
        ELSE.
            WRITE AT (TAB_DFIES-OUTPUTLEN) TAB_DFIES-REPTEXT
                                           INVERSE COLOR 2.
        ENDIF.
      ENDLOOP.
      NEW-LINE.
      LOOP AT TAB_REF.
        WRITE '   '.
        LOOP AT TAB_DFIES FROM 3.
          CHECK LOC_TABIX_DETAIL <> SY-TABIX.
          NAME_FIELDTABREF-FLD = TAB_DFIES-FIELDNAME.
          ASSIGN (NAME_FIELDTABREF) TO <FIELD>.
          IF SY-TABIX = LOC_TABIX_CLIENT.
            CLEAR: LOC_CLIENT, LOC_USER, LOC_FULLNAME.
            LOC_CLIENT = <FIELD>.
          ELSEIF SY-TABIX = LOC_TABIX_USER.
            LOC_USER   = <FIELD>.
            PERFORM USER_FULLNAME_READ USING    LOC_CLIENT
                                                LOC_USER
                                       CHANGING LOC_FULLNAME.
            DESCRIBE FIELD LOC_FULLNAME LENGTH TAB_DFIES-OUTPUTLEN
                                     IN CHARACTER MODE.
            WRITE AT (TAB_DFIES-OUTPUTLEN) LOC_FULLNAME.
          ELSE.
            IF TAB_DFIES-CONVEXIT <> SPACE.
              LOC_MASK+2 = TAB_DFIES-CONVEXIT.
              WRITE AT (TAB_DFIES-OUTPUTLEN) <FIELD>
                        USING EDIT MASK LOC_MASK.
            ELSE.
              WRITE AT (TAB_DFIES-OUTPUTLEN) <FIELD>.
            ENDIF.
          ENDIF.
        ENDLOOP.
        NEW-LINE.
      ENDLOOP.
*   text 'kind of data' / tree display --------------------------------
    ELSE.
      DATA LOC_ENDE  LIKE SY-FLENG.
      DATA LOC_POSIT LIKE SY-FLENG.
      DATA  BEGIN OF LOC_KEY.
              INCLUDE STRUCTURE YIS_ORGKY1.
              INCLUDE STRUCTURE YIS_ORGKY2.
      DATA  END   OF LOC_KEY.
      LOC_WA_TREE_LIST-NODE_FLAG = CONST_ON.
      LOC_WA_TREE_LIST-LINE      = TAB_DATYPL-STEXT.
      APPEND LOC_WA_TREE_LIST TO PTAB_TREE_LIST.
      CLEAR LOC_WA_TREE_LIST.
      LOC_ENDE = 0.
      LOOP AT TAB_DFIES FROM 3.
*       key extern fields : must be one block, no other fields !!!!!
        IF TAB_DFIES-FIELDNAME+0(7) = 'KEY_EXT'.
          LOC_ENDE = SY-TABIX.
        ELSE.
          EXIT.
        ENDIF.
      ENDLOOP.
      LOOP AT TAB_REF.
        CLEAR LOC_POSIT.
        LOOP AT TAB_DFIES FROM 3 TO LOC_ENDE.
          NAME_FIELDTABREF-FLD = TAB_DFIES-FIELDNAME.
          ASSIGN (NAME_FIELDTABREF) TO <FIELD>.
          IF TAB_DFIES-CONVEXIT <> SPACE.
            LOC_MASK+2 = TAB_DFIES-CONVEXIT.
            WRITE <FIELD>
               TO LOC_WA_TREE_LIST-LINE+LOC_POSIT(TAB_DFIES-OUTPUTLEN)
               USING EDIT MASK LOC_MASK.
          ELSE.
            WRITE <FIELD>
               TO LOC_WA_TREE_LIST-LINE+LOC_POSIT(TAB_DFIES-OUTPUTLEN).
          ENDIF.
          LOC_POSIT = LOC_POSIT + TAB_DFIES-OUTPUTLEN + 1.
        ENDLOOP.
*       short text
        LOC_KEY = TAB_REF.
        READ TABLE LOCTAB_TXT WITH KEY LOC_KEY BINARY SEARCH
                              TRANSPORTING STEXT.
        IF SY-SUBRC IS INITIAL.
          WRITE LOCTAB_TXT-STEXT
             TO LOC_WA_TREE_LIST-LINE+LOC_POSIT.
        ENDIF.
        IF LOC_WA_TREE_LIST-NODE_FLAG IS INITIAL.
          LOC_WA_TREE_LIST-OKEY  = TAB_REF.       "orig.data key fields
          LOC_WA_TREE_LIST-DATYP = TAB_DATYPL-DATYP.
        ELSE.
          CLEAR: LOC_WA_TREE_LIST-DATYP, LOC_WA_TREE_LIST-OKEY.
        ENDIF.
        APPEND LOC_WA_TREE_LIST TO PTAB_TREE_LIST.
      ENDLOOP.

**
**      IF TAB_DATYPL-DATYP = CONST_DATYP_ORG
**      OR TAB_DATYPL-DATYP = CONST_DATYP_CUS.
***     umsortieren
**
**        BREAK STADEL.
**
**     ENDIF.




    ENDIF.
  ENDLOOP.
ENDFORM.
* Data Type List
FORM SELECT_DATYP.
  CHECK TAB_DATYPL[] IS INITIAL.
  SELECT * FROM YIT_DATYP  INTO TABLE TAB_DATYP.
  SELECT * FROM YIT_DATYPL INTO TABLE TAB_DATYPL WHERE LANGU = SY-LANGU.
  SORT TAB_DATYP  BY DATYP.
  SORT TAB_DATYPL BY DATYP.
  LOOP AT TAB_DATYP.
    READ TABLE TAB_DATYPL WITH KEY TAB_DATYP-DATYP.
    CHECK NOT SY-SUBRC IS INITIAL.
    MOVE-CORRESPONDING TAB_DATYP TO TAB_DATYPL.
    TAB_DATYPL-LANGU = SY-LANGU.
    TAB_DATYPL-STEXT = TEXT-XXX.
    REPLACE '&&1'  WITH TAB_DATYP-DATYP INTO TAB_DATYPL-STEXT.
    APPEND TAB_DATYPL.
  ENDLOOP.
  SORT TAB_DATYPL BY STEXT DESCENDING
                     DATYP DESCENDING.
  LOOP AT TAB_DATYPL WHERE DATYP = CONST_DATYP_ORG.
    DELETE TAB_DATYPL.
    APPEND TAB_DATYPL.
    EXIT.
  ENDLOOP. "AT TAB_DATYPL
  LOOP AT TAB_DATYPL WHERE DATYP = CONST_DATYP_CUS.
    DELETE TAB_DATYPL.
    INSERT TAB_DATYPL INDEX 1.
    EXIT.
  ENDLOOP. "AT TAB_DATYPL
ENDFORM.
*
* general forms
INCLUDE YIDAFORM.
