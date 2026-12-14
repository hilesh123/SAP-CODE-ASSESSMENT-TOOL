*&---------------------------------------------------------------------*
*& Report  ZCH_AUDIT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zch_audit NO STANDARD PAGE HEADING.
TABLES: vrsd, tadir, tfdir, trdir.

SELECT-OPTIONS m_type FOR tadir-object.
SELECT-OPTIONS m_name FOR vrsd-objname.
SELECT-OPTIONS m_date FOR vrsd-datum.
SELECT-OPTIONS m_author FOR tadir-author.

DATA: BEGIN OF itab OCCURS 0,
        objtype LIKE vrsd-objtype,
        objname LIKE vrsd-objname,
        versno LIKE vrsd-versno,
        datum LIKE vrsd-datum,
        zeit LIKE vrsd-zeit,
        author LIKE vrsd-author,
        korrnum LIKE vrsd-korrnum,
        lastversno LIKE vrsd-lastversno,
      END OF itab.

DATA: BEGIN OF itab2 OCCURS 0,
        objtype LIKE vrsd-objtype,
        objname LIKE vrsd-objname,
        versno LIKE vrsd-versno,
        datum LIKE vrsd-datum,
        zeit LIKE vrsd-zeit,
        author LIKE vrsd-author,
        korrnum LIKE vrsd-korrnum,
        lastversno LIKE vrsd-lastversno,
      END OF itab2.

DATA: BEGIN OF jtab OCCURS 0,
        author LIKE vrsd-author,
        l_cnt TYPE I,
      END OF jtab.

DATA: dt_created(20) TYPE C,
      field1(130) TYPE C,
      t_objtype LIKE vrsd-objtype,
      t_objname LIKE vrsd-objname,
      incl_name(40) TYPE C,
      l_counter TYPE I.
PARAMETERS: t_fonly TYPE C AS CHECKBOX DEFAULT 'X',
            le_lines TYPE I DEFAULT 25,
            t_lonly TYPE C AS CHECKBOX DEFAULT 'X'.

RANGES m_versno FOR vrsd-versno.

INITIALIZATION.
  m_type-sign   = 'I'.
  m_type-option = 'EQ'.
  m_type-low    = 'FUNC'.
  APPEND m_type.
  m_type-sign   = 'I'.
  m_type-option = 'EQ'.
  m_type-low    = 'REPS'.
  APPEND m_type.
  m_name-sign   = 'E'.
  m_name-option = 'CP'.
  m_name-low    = 'Z*'.
  APPEND m_name.
  m_name-sign   = 'E'.
  m_name-option = 'CP'.
  m_name-low    = 'Y*'.
  APPEND m_name.
  m_name-sign   = 'E'.
  m_name-option = 'CP'.
  m_name-low    = '/*'.
  APPEND m_name.
  m_author-sign   = 'E'.
  m_author-option = 'CP'.
  m_author-low    = 'SAP*'.
  APPEND m_author.
  m_author-sign   = 'E'.
  m_author-option = 'EQ'.
  m_author-low    = 'SAP'.
  APPEND m_author.
  m_author-sign   = 'E'.
  m_author-option = 'EQ'.
  m_author-low    = 'DDIC'.
  APPEND m_author.
  m_author-sign   = 'E'.
  m_author-option = 'EQ'.
  m_author-low    = ''.
  APPEND m_author.


START-OF-SELECTION.

  WRITE:/(130) sy-uline.
  FORMAT COLOR col_heading INTENSIFIED ON.
  WRITE:/1 sy-vline,
         2 'Type',
         10 sy-vline ,
         11 'Name',
         51 sy-vline,
         52 'Vers',
         57 sy-vline,
         58 'Created',
         79 sy-vline,
         80 'Created by',
         97 sy-vline,
         98 'Transport req',
         130 sy-vline.
  WRITE:/(130) sy-uline.
  IF t_lonly = 'X'.
    m_versno-sign ='I'.
    m_versno-option = 'EQ'.
    m_versno-low = '00000'.
    APPEND m_versno.
  ENDIF.
SELECT objtype objname versno datum zeit author korrnum
       lastversno
      INTO TABLE itab
      FROM vrsd WHERE objtype IN m_type
                  AND objname IN m_name
                  AND datum IN m_date
                  AND author IN m_author
                  AND versno IN m_versno.
 IF le_lines > 0.
   PERFORM get_author_stat.
   LOOP AT jtab WHERE l_cnt >= le_lines.
     m_author-sign   = 'E'.
     m_author-option = 'EQ'.
     m_author-low    = jtab-author.
     APPEND m_author.
   ENDLOOP.
 ENDIF.
 REFRESH itab[].
 SELECT objtype objname versno datum zeit author korrnum
        lastversno
      INTO TABLE itab
      FROM vrsd WHERE objtype IN m_type
                  AND objname IN m_name
                  AND datum IN m_date
                  AND author IN m_author
                  AND versno IN m_versno.
 SORT itab BY objtype objname versno.

 IF t_lonly = 'X'.
   LOOP AT itab.
     itab-lastversno = itab-lastversno + 1.
     SELECT SINGLE objtype objname versno datum zeit author korrnum
            lastversno
     INTO CORRESPONDING FIELDS OF itab2
     FROM vrsd WHERE objtype = itab-objtype
                 AND objname = itab-objname
                 AND versno = itab-lastversno.
     IF sy-subrc <> 0.
       itab2 = itab.
       CLEAR itab2-korrnum.
     ENDIF.
     CASE itab-objtype.
       WHEN 'FUNC'.
         SELECT SINGLE * FROM tfdir
                         WHERE funcname = itab-objname.

         CALL FUNCTION 'FUNCTION_INCLUDE_CONCATENATE'
           EXPORTING
             include_number = tfdir-include
           IMPORTING
             include            = incl_name
           CHANGING
             program        = tfdir-pname
           EXCEPTIONS
             other = 4.

         SELECT SINGLE cnam cdat INTO (itab2-author, itab2-datum)
                FROM trdir
                WHERE name = incl_name.
       WHEN 'REPT' OR 'REPS'.
         SELECT SINGLE cnam cdat INTO (itab2-author, itab2-datum)
                FROM trdir
                WHERE name = itab-objname.
       WHEN OTHERS.
         SELECT SINGLE author INTO itab2-author
                FROM tadir
                WHERE object = itab-objtype
                  AND obj_name = itab-objname.
     ENDCASE.
     APPEND itab2.
   ENDLOOP.
   REFRESH itab[].
   LOOP AT itab2 WHERE author IN m_author.
     itab = itab2.
     APPEND itab.
   ENDLOOP.
 ENDIF.


 SORT itab BY objtype objname versno.
 FORMAT COLOR col_normal INTENSIFIED OFF.

 CLEAR: t_objtype, t_objname, l_counter.

 LOOP AT itab.
   IF t_fonly = 'X'.
     IF ( t_objtype IS INITIAL
       OR t_objname IS INITIAL ).
       t_objtype = itab-objtype.
       t_objname = itab-objname.
       DELETE itab.
       CONTINUE.
     ENDIF.
     IF ( itab-objtype = t_objtype
      AND itab-objname = t_objname ).
       t_objtype = itab-objtype.
       t_objname = itab-objname.
       DELETE itab.
       CONTINUE.
     ELSE.
       t_objtype = itab-objtype.
       t_objname = itab-objname.
     ENDIF.
   ENDIF.

   WRITE:/1 sy-vline,
           2 itab-objtype,
           10 sy-vline ,
           11 itab-objname HOTSPOT ON,
           51 sy-vline,
           52 itab-versno,
           57 sy-vline,
           58 itab-datum,
           79 sy-vline,
           80 itab-author HOTSPOT ON,
           97 sy-vline,
           98 itab-korrnum HOTSPOT ON,
           130 sy-vline.
  ENDLOOP.
WRITE:/(130) sy-uline.
SKIP.
DESCRIBE TABLE itab.
WRITE:/ 'Lines:' , sy-tfill.

*REFRESH itab.
AT USER-COMMAND.
  CASE sy-ucomm.
    WHEN 'GSTAT'.
      PERFORM get_author_stat.
      SORT jtab DESCENDING BY l_cnt.
      LOOP AT jtab.
        WRITE: / jtab-author HOTSPOT ON, jtab-l_cnt.
      ENDLOOP.
  ENDCASE.
AT LINE-SELECTION.
  GET CURSOR FIELD field1.
  CASE field1.
    WHEN 'ITAB-KORRNUM'.
      PERFORM show_request USING sy-lisel+97(20).
    WHEN 'ITAB-OBJNAME'.
      CASE sy-lisel+1(4).
        WHEN 'CLSD' OR 'CPRI' OR 'CPRO' OR 'CPUB' OR 'METH'.
          PERFORM show_class USING sy-lisel+10(40).
        WHEN 'FUNC'.
          PERFORM show_function USING sy-lisel+10(40).
        WHEN 'REPS' OR 'REPT'.
          PERFORM show_program USING sy-lisel+10(40).
        WHEN 'DYNP'.
          PERFORM show_screen USING sy-lisel+10(40).
        WHEN 'CUAD'.
          PERFORM show_interface USING sy-lisel+10(40).
        WHEN 'TABD' OR 'TABT' OR 'SHLP' OR 'DTED' OR 'DOMD'.
          PERFORM show_ddic USING sy-lisel+10(40)
                                  sy-lisel+1(4).
      ENDCASE.
    WHEN 'ITAB-AUTHOR'.
      PERFORM show_user USING sy-lisel+79(12).
    WHEN 'JTAB-AUTHOR'.
      PERFORM show_user USING sy-lisel(12).
  ENDCASE.

FORM get_author_stat.
  CLEAR jtab[].
  SORT itab BY author.
  LOOP AT itab.
    jtab-author = itab-author.
    jtab-l_cnt = 1.
    COLLECT jtab.
  ENDLOOP.
ENDFORM.


FORM show_function USING f_name.

  DATA: bdcdata_wa  TYPE bdcdata,
      bdcdata_tab TYPE TABLE OF bdcdata.
  DATA opt TYPE ctu_params.

  CLEAR bdcdata_wa.
  bdcdata_wa-program  = 'SAPLSFUNCTION_BUILDER'.
  bdcdata_wa-dynpro   = '1008'.
  bdcdata_wa-dynbegin = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_CURSOR'.
  bdcdata_wa-fval = 'RS38L-NAME'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'RS38L-NAME'.
  bdcdata_wa-fval = f_name.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=WB_DISPLAY'.
  APPEND bdcdata_wa TO bdcdata_tab.

  opt-dismode = 'E'.
  CALL TRANSACTION 'SE37' USING bdcdata_tab OPTIONS FROM opt.
ENDFORM.

FORM show_program USING p_name.

  DATA: bdcdata_wa  TYPE bdcdata,
      bdcdata_tab TYPE TABLE OF bdcdata.
  DATA opt TYPE ctu_params.

  CLEAR bdcdata_wa.
  bdcdata_wa-program  = 'SAPLWBABAP'.
  bdcdata_wa-dynpro   = '0100'.
  bdcdata_wa-dynbegin = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_CURSOR'.
  bdcdata_wa-fval = 'RS38M-PROGRAMM'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'RS38M-PROGRAMM'.
  bdcdata_wa-fval = p_name.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=SHOP'.
  APPEND bdcdata_wa TO bdcdata_tab.

  opt-dismode = 'E'.
  CALL TRANSACTION 'SE38' USING bdcdata_tab OPTIONS FROM opt.
ENDFORM.


FORM show_request USING r_name.

  DATA: bdcdata_wa  TYPE bdcdata,
      bdcdata_tab TYPE TABLE OF bdcdata.
  DATA opt TYPE ctu_params.

  CLEAR bdcdata_wa.
  bdcdata_wa-program  = 'RDDM0001'.
  bdcdata_wa-dynpro   = '0200'.
  bdcdata_wa-dynbegin = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=TSSN'.
  APPEND bdcdata_wa TO bdcdata_tab.

  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=SINGLE_REQUEST'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_SUBSCR'.
  bdcdata_wa-fval =
'RDDM0001                                0210COMMONSUBSCREEN'.
  APPEND bdcdata_wa TO bdcdata_tab.


  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'TRDYSE01SN-TR_TRKORR'.
  bdcdata_wa-fval = r_name.
  APPEND bdcdata_wa TO bdcdata_tab.
  CLEAR bdcdata_wa.

  bdcdata_wa-fnam = 'BDC_CURSOR'.
  bdcdata_wa-fval = 'TRDYSE01SN-TR_TRKORR'.
  APPEND bdcdata_wa TO bdcdata_tab.
  CLEAR bdcdata_wa.


  opt-dismode = 'E'.
  CALL TRANSACTION 'SE01' USING bdcdata_tab OPTIONS FROM opt.
ENDFORM.


FORM show_user USING u_name.

  DATA: bdcdata_wa  TYPE bdcdata,
      bdcdata_tab TYPE TABLE OF bdcdata.
  DATA opt TYPE ctu_params.

  CLEAR bdcdata_wa.
  bdcdata_wa-program  = 'SAPLSUU5'.
  bdcdata_wa-dynpro   = '0050'.
  bdcdata_wa-dynbegin = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_CURSOR'.
  bdcdata_wa-fval = 'USR02-BNAME'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'USR02-BNAME'.
  bdcdata_wa-fval = u_name.
  APPEND bdcdata_wa TO bdcdata_tab.

  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=SHOW'.
  APPEND bdcdata_wa TO bdcdata_tab.

  opt-dismode = 'E'.
  opt-NOBINPT = 'X'.
  CALL TRANSACTION 'SU01' USING bdcdata_tab OPTIONS FROM opt.
ENDFORM.


FORM show_screen USING s_name.
  DATA: bdcdata_wa  TYPE bdcdata,
        bdcdata_tab TYPE TABLE OF bdcdata.
  DATA opt TYPE ctu_params.
  DATA: p_name(40) TYPE C,
        s_num(4) TYPE C,
        n_len TYPE I.

  n_len = STRLEN( s_name ).
  n_len = n_len - 4.
  s_num = s_name+n_len(4).
  p_name = s_name(n_len).

  CLEAR bdcdata_wa.
  bdcdata_wa-program  = 'SAPLWBSCREEN'.
  bdcdata_wa-dynpro   = '0010'.
  bdcdata_wa-dynbegin = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_CURSOR'.
  bdcdata_wa-fval = 'RS37A-DYNPROG'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'RS37A-DYNPROG'.
  bdcdata_wa-fval = p_name.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'FELD-DYNNR'.
  bdcdata_wa-fval = s_num.
  APPEND bdcdata_wa TO bdcdata_tab.


  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=SHOW'.
  APPEND bdcdata_wa TO bdcdata_tab.

  opt-dismode = 'E'.
  CALL TRANSACTION 'SE51' USING bdcdata_tab OPTIONS FROM opt.
ENDFORM.


FORM show_class USING c_name.
  DATA: bdcdata_wa  TYPE bdcdata,
        bdcdata_tab TYPE TABLE OF bdcdata.
  DATA opt TYPE ctu_params.

  CLEAR bdcdata_wa.
  bdcdata_wa-program  = 'SAPLSEOD'.
  bdcdata_wa-dynpro   = '1000'.
  bdcdata_wa-dynbegin = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_CURSOR'.
  bdcdata_wa-fval = 'SEOCLASS-CLSNAME'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'SEOCLASS-CLSNAME'.
  bdcdata_wa-fval = c_name.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=WB_DISPLAY'.
  APPEND bdcdata_wa TO bdcdata_tab.

  opt-dismode = 'E'.
  CALL TRANSACTION 'SE24' USING bdcdata_tab OPTIONS FROM opt.
ENDFORM.


FORM show_interface USING i_name.
  DATA: bdcdata_wa  TYPE bdcdata,
        bdcdata_tab TYPE TABLE OF bdcdata.
  DATA opt TYPE ctu_params.

  CONDENSE i_name.

  CLEAR bdcdata_wa.
  bdcdata_wa-program  = 'SAPMSMPE'.
  bdcdata_wa-dynpro   = '0100'.
  bdcdata_wa-dynbegin = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=SHOW'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_CURSOR'.
  bdcdata_wa-fval = 'RSMPE-B_OBJECTS'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'RSMPE-B_OBJECTS'.
  bdcdata_wa-fval = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_CURSOR'.
  bdcdata_wa-fval = 'RSMPE-PROGRAM'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'RSMPE-PROGRAM'.
  bdcdata_wa-fval = i_name.
  APPEND bdcdata_wa TO bdcdata_tab.


  opt-dismode = 'E'.
  CALL TRANSACTION 'SE41' USING bdcdata_tab OPTIONS FROM opt.
ENDFORM.




FORM show_ddic USING dd_name
                     dd_type.
  DATA: bdcdata_wa  TYPE bdcdata,
        bdcdata_tab TYPE TABLE OF bdcdata.
  DATA opt TYPE ctu_params.


  CLEAR bdcdata_wa.
  bdcdata_wa-program  = 'SAPMSRD0'.
  bdcdata_wa-dynpro   = '0102'.
  bdcdata_wa-dynbegin = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=SHOW'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CASE dd_type.
    WHEN 'TABT' OR 'TABD'.
      CLEAR bdcdata_wa.
      bdcdata_wa-fnam = 'RSRD1-TBMA'.
      bdcdata_wa-fval = 'X'.
      APPEND bdcdata_wa TO bdcdata_tab.

      CLEAR bdcdata_wa.
      bdcdata_wa-fnam = 'RSRD1-TBMA_VAL'.
      bdcdata_wa-fval = dd_name.
      APPEND bdcdata_wa TO bdcdata_tab.
    WHEN 'SHLD'.
      CLEAR bdcdata_wa.
      bdcdata_wa-fnam = 'RSRD1-SHMA'.
      bdcdata_wa-fval = 'X'.
      APPEND bdcdata_wa TO bdcdata_tab.

      CLEAR bdcdata_wa.
      bdcdata_wa-fnam = 'RSRD1-SHMA_VAL'.
      bdcdata_wa-fval = dd_name.
      APPEND bdcdata_wa TO bdcdata_tab.

    WHEN 'DTED'.

      CLEAR bdcdata_wa.
      bdcdata_wa-fnam = 'RSRD1-DDTYPE'.
      bdcdata_wa-fval = 'X'.
      APPEND bdcdata_wa TO bdcdata_tab.

      CLEAR bdcdata_wa.
      bdcdata_wa-fnam = 'RSRD1-DDTYPE_VAL'.
      bdcdata_wa-fval = dd_name.
      APPEND bdcdata_wa TO bdcdata_tab.

    WHEN 'DOMD'.
      CLEAR bdcdata_wa.
      bdcdata_wa-fnam = 'RSRD1-DOMA'.
      bdcdata_wa-fval = 'X'.
      APPEND bdcdata_wa TO bdcdata_tab.

      CLEAR bdcdata_wa.
      bdcdata_wa-fnam = 'RSRD1-DOMA_VAL'.
      bdcdata_wa-fval = dd_name.
      APPEND bdcdata_wa TO bdcdata_tab.

  ENDCASE.

  opt-dismode = 'E'.
  CALL TRANSACTION 'SE11' USING bdcdata_tab OPTIONS FROM opt.
ENDFORM.
