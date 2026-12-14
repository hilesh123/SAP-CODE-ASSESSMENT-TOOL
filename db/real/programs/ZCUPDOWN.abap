REPORT zcupdown .

TABLES: dd02l.


SELECT-OPTIONS: stabname FOR dd02l-tabname DEFAULT 'zc*' OPTION cp.
SELECTION-SCREEN SKIP.
PARAMETERS: pfile LIKE rlgrap-filename
                  DEFAULT 'C:\windows\bureau\*.txt'.

SELECTION-SCREEN SKIP.
PARAMETERS: list     RADIOBUTTON GROUP sens DEFAULT 'X',
            download RADIOBUTTON GROUP sens,
            upload   RADIOBUTTON GROUP sens,
            delete   RADIOBUTTON GROUP sens,
            see_code RADIOBUTTON GROUP sens.

DATA: icode(72) OCCURS 0 WITH HEADER LINE,
      BEGIN OF itabname OCCURS 0,
        tabname LIKE dd02l-tabname,
        ddtext  LIKE dd02t-ddtext,
      END OF itabname,
      wfile LIKE rlgrap-filename,
      wprog(8),
      wmsg(120),
      wlin(3),
      wwrd(10),
      woff(3).



INITIALIZATION.
  CHECK sy-uname EQ 'I015895'.

START-OF-SELECTION.
  CHECK sy-uname EQ 'I015895'.

  SELECT dd02l~tabname dd02t~ddtext
         INTO TABLE itabname
         FROM dd02l LEFT JOIN dd02t
              ON dd02t~tabname    EQ dd02l~tabname AND
                 dd02t~ddlanguage EQ sy-langu      AND
                 dd02t~as4local   EQ 'A'
         WHERE dd02l~tabname  IN stabname
*           AND dd02l~tabname  LIKE 'Z%'
           AND dd02l~as4local EQ 'A'
           AND dd02l~tabclass IN ('TRANSP', 'CLUSTER', 'POOL').
*           AND dd02l~as4user  EQ sy-uname.
  CHECK sy-subrc EQ 0.


  SORT itabname BY tabname.
  DELETE ADJACENT DUPLICATES FROM itabname COMPARING tabname.



*Code generation
  APPEND 'program subpool.' TO icode.

  APPEND '  DATA: wcount TYPE I,' TO icode.
  APPEND '        wlength type i.' TO icode.
*Tables declaration.

  APPEND space TO icode.
  LOOP AT itabname.
    CONCATENATE itabname-tabname 'LIKE' itabname-tabname
                INTO icode SEPARATED BY ' '.
    CONCATENATE '      i' icode ' OCCURS 0 WITH HEADER LINE,'
                INTO icode.
    AT FIRST.
      MOVE 'DATA:' TO icode(6).
    ENDAT.
    AT LAST.
      REPLACE ',' WITH '.' INTO icode.
    ENDAT.
    APPEND icode.
  ENDLOOP.

  APPEND space TO icode.
  APPEND 'FORM LIST.' TO icode.
  LOOP AT itabname.
    APPEND space TO icode.
    APPEND '  SELECT COUNT(*)' TO icode.
    CONCATENATE '         FROM' itabname-tabname
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    APPEND '         INTO wcount.' TO icode.
    CONCATENATE '  WRITE: / ''' itabname-tabname  ''' COLOR COL_GROUP,'
                INTO icode.
    APPEND icode.
    APPEND '           wcount COLOR COL_TOTAL,' TO icode.
    CONCATENATE '           ''' itabname-ddtext  '''.'
                INTO icode.
    APPEND icode.
  ENDLOOP.


  APPEND space TO icode.
  APPEND 'ENDFORM.' TO icode.

*Download
  APPEND space TO icode.
  APPEND 'FORM DOWNLOAD.' TO icode.
  LOOP AT itabname.
    APPEND space TO icode.
    APPEND '  SELECT *' TO icode.
    CONCATENATE '         FROM' itabname-tabname
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    CONCATENATE '         INTO TABLE i' itabname-tabname '.' INTO icode.
    APPEND icode.

    MOVE pfile TO wfile.
    REPLACE '*' WITH itabname-tabname INTO wfile.
    CONDENSE wfile NO-GAPS.
    APPEND '  CALL FUNCTION ''WS_DOWNLOAD'''  TO icode.
    APPEND '       EXPORTING'              TO icode.
    CONCATENATE '           FILENAME = ''' wfile ''''
                INTO icode.
    APPEND icode.
    APPEND '           filetype = ''DAT''' TO icode.
    APPEND '       IMPORTING'              TO icode.
    APPEND '           FILELENGTH = wlength' TO icode.
  APPEND '       TABLES'                 TO icode.  CONCATENATE '
    data_tab = i' itabname-tabname '.'
              INTO icode.
    APPEND icode.
    CONCATENATE '  WRITE: / ''' itabname-tabname  ''' COLOR COL_GROUP,'
                INTO icode.
    APPEND icode.
    APPEND '           wlength COLOR COL_TOTAL,' TO icode.
    CONCATENATE '           ''' itabname-ddtext  '''.'
                INTO icode.
    APPEND icode.
  ENDLOOP.
  APPEND 'ENDFORM.' TO icode.

*Upload

  APPEND space TO icode.
  APPEND 'FORM UPLOAD.' TO icode.
  LOOP AT itabname.
    APPEND space TO icode.
    MOVE pfile TO wfile.
    REPLACE '*' WITH itabname-tabname INTO wfile.
    CONDENSE wfile NO-GAPS.
    APPEND '  CALL FUNCTION ''WS_UPLOAD'''  TO icode.
    APPEND '       EXPORTING'              TO icode.
    CONCATENATE '           FILENAME = ''' wfile ''''
                INTO icode.
    APPEND icode.
    APPEND '           filetype = ''DAT''' TO icode.
    APPEND '       IMPORTING'              TO icode.
    APPEND '           FILELENGTH = wlength' TO icode.
    APPEND '       TABLES'                 TO icode.
    CONCATENATE '           data_tab = i' itabname-tabname
                INTO icode.
    APPEND icode.
    APPEND '       EXCEPTIONS' TO icode.
    APPEND '           CONVERSION_ERROR        = 1' TO icode.
    APPEND '           FILE_OPEN_ERROR         = 2' TO icode.
    APPEND '           FILE_READ_ERROR         = 3' TO icode.
    APPEND '           INVALID_TYPE            = 4' TO icode.
    APPEND '           NO_BATCH                = 5' TO icode.
    APPEND '           UNKNOWN_ERROR           = 6' TO icode.
    APPEND '           INVALID_TABLE_WIDTH     = 7' TO icode.
    APPEND '           GUI_REFUSE_FILETRANSFER = 8' TO icode.
    APPEND '           CUSTOMER_ERROR          = 9' TO icode.
    APPEND '           OTHERS                  = 10.' TO icode.
    APPEND '  IF sy-subrc NE 0.' TO icode.
    CONCATENATE '    WRITE: / ''' itabname-tabname
                ''' COLOR COL_GROUP,'
                INTO icode.
    APPEND icode.
    APPEND '           sy-subrc COLOR COL_NEGATIVE,' TO icode.
    CONCATENATE '           ''' itabname-ddtext  '''.'
                INTO icode.
    APPEND icode.
    APPEND '  ELSE.' TO icode.
    CONCATENATE '    MODIFY' itabname-tabname
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    CONCATENATE '         FROM TABLE i' itabname-tabname '.' INTO icode.
    APPEND icode.
    CONCATENATE '  WRITE: / ''' itabname-tabname  ''' COLOR COL_GROUP,'
                INTO icode.
    APPEND icode.
    APPEND '           sy-dbcnt COLOR COL_TOTAL,' TO icode.
    CONCATENATE '           ''' itabname-ddtext  '''.'
                INTO icode.
    APPEND icode.
    APPEND '  ENDIF.' TO icode.
  ENDLOOP.

  APPEND 'ENDFORM.' TO icode.



*DELETE
  APPEND space TO icode.
  APPEND 'FORM DELETE.' TO icode.
  LOOP AT itabname.
    APPEND space TO icode.
    APPEND '  SELECT *' TO icode.
    CONCATENATE '         FROM' itabname-tabname
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    CONCATENATE '         INTO TABLE i' itabname-tabname '.' INTO icode.
    APPEND icode.
    CONCATENATE ' DELETE' itabname-tabname
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    CONCATENATE '         FROM TABLE i' itabname-tabname '.' INTO icode.
    APPEND icode.
    CONCATENATE '  WRITE: / ''' itabname-tabname  ''' COLOR COL_GROUP,'
                INTO icode.
    APPEND icode.
    APPEND '           sy-dbcnt COLOR COL_TOTAL,' TO icode.
    CONCATENATE '           ''' itabname-ddtext  '''.'
                INTO icode.
    APPEND icode.
  ENDLOOP.
  APPEND 'ENDFORM.' TO icode.



  IF NOT see_code IS INITIAL.
    APPEND 'Error to see generated icode.' TO icode.
  ENDIF.
  GENERATE SUBROUTINE POOL icode NAME wprog
  MESSAGE wmsg
  LINE wlin
  WORD wwrd
  OFFSET woff.


  IF sy-subrc NE 0.
    WRITE: / 'Error during generation in line', wlin,
    / wmsg,
    / 'Word:', wwrd, 'at offset', woff.
    ULINE.
    LOOP AT icode.
      IF sy-tabix NE wlin.
        WRITE : / sy-tabix COLOR COL_KEY, icode.
      ELSE.
        WRITE: / sy-uline(85).
        WRITE : / sy-tabix COLOR COL_GROUP,
                  icode COLOR COL_NEGATIVE INVERSE.
        ADD 13 TO woff.
        POSITION woff.
        woff = strlen( wwrd ).
        WRITE wwrd(woff) COLOR COL_NEGATIVE.
        WRITE: / wmsg COLOR COL_NEGATIVE INVERSE,
               / sy-uline(85).
      ENDIF.
    ENDLOOP.
    EXIT.
  ENDIF.


  CASE 'X'.
    WHEN list.
      PERFORM list     IN PROGRAM (wprog).
    WHEN download.
      PERFORM download IN PROGRAM (wprog).
    WHEN upload.
      PERFORM upload   IN PROGRAM (wprog).
    WHEN delete.
      PERFORM delete   IN PROGRAM (wprog).

  ENDCASE.


