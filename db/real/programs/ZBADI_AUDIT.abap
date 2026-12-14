*&---------------------------------------------------------------------*
*& Report  ZBADI_AUDIT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBADI_AUDIT NO STANDARD PAGE HEADING.

TABLES: tadir, sxc_attrt.

DATA: itab LIKE tadir OCCURS 10 WITH HEADER LINE.
DATA field1(130) TYPE C.
SELECT-OPTIONS m_author FOR tadir-author.

INITIALIZATION.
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
         2 'BAdI',
         22 sy-vline,
         23 'Description',
         83 sy-vline,
         84 'Author',
         130 sy-vline.
  WRITE:/(130) sy-uline.

  SELECT * FROM tadir INTO TABLE itab
           WHERE object = 'SXCI'
             AND ( obj_name LIKE 'Z%'
                OR obj_name LIKE 'Y%'
                OR obj_name LIKE '/%' )
             AND author IN m_author.

  FORMAT COLOR col_normal INTENSIFIED OFF.

  SORT itab BY obj_name.

  LOOP AT itab.
    SELECT SINGLE * FROM sxc_attrt
                       WHERE imp_name = itab-obj_name
                         AND sprsl = sy-langu.
    WRITE: /1 sy-vline,
            2 itab-obj_name HOTSPOT ON,
            22 sy-vline,
            23 sxc_attrt-text,
            83 sy-vline,
            84 itab-author HOTSPOT ON,
            130 sy-vline.
  ENDLOOP.
  WRITE:/(130) sy-uline.
  SKIP.
  DESCRIBE TABLE itab.
  WRITE:/ 'Lines:' , sy-tfill.

  REFRESH itab.

AT LINE-SELECTION.
  GET CURSOR FIELD field1.
  CASE field1.
    WHEN 'ITAB-OBJ_NAME'.
      PERFORM show_exit USING sy-lisel+1(20).
    WHEN 'ITAB-AUTHOR'.
      PERFORM show_user USING sy-lisel+83(12).
  ENDCASE.


FORM show_exit USING e_name.

  DATA: bdcdata_wa  TYPE bdcdata,
      bdcdata_tab TYPE TABLE OF bdcdata.
  DATA opt TYPE ctu_params.

  CLEAR bdcdata_wa.
  bdcdata_wa-program  = 'SAPLSEXO'.
  bdcdata_wa-dynpro   = '0120'.
  bdcdata_wa-dynbegin = 'X'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_CURSOR'.
  bdcdata_wa-fval = 'RSEXSCRN-IMP_NAME'.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'RSEXSCRN-IMP_NAME'.
  bdcdata_wa-fval = e_name.
  APPEND bdcdata_wa TO bdcdata_tab.

  CLEAR bdcdata_wa.
  bdcdata_wa-fnam = 'BDC_OKCODE'.
  bdcdata_wa-fval = '=IMP_SHOW'.
  APPEND bdcdata_wa TO bdcdata_tab.

  opt-dismode = 'E'.
  CALL TRANSACTION 'SE19' USING bdcdata_tab OPTIONS FROM opt.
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
