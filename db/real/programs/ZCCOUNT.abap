REPORT zccount LINE-SIZE 255 NO STANDARD PAGE HEADING.

*----------------------------------------------------------------------*
* Tables                                                               *
*----------------------------------------------------------------------*
TABLES: dd02l,
        t001.


*----------------------------------------------------------------------*
* SELECTION                                                            *
*----------------------------------------------------------------------*
SELECTION-SCREEN: BEGIN OF BLOCK bsele WITH FRAME TITLE text-t00.
PARAMETERS : tabname LIKE dd02l-tabname OBLIGATORY,
             field1 LIKE dd03l-fieldname OBLIGATORY,
             field2 LIKE dd03l-fieldname.
SELECTION-SCREEN: END OF BLOCK bsele,

                  BEGIN OF BLOCK bcond WITH FRAME TITLE text-t01.
PARAMETERS : cond1(72),
             cond2(72),
             cond3(72),
             cond4(72).
SELECTION-SCREEN: END OF BLOCK bcond,

                  BEGIN OF BLOCK bexec WITH FRAME TITLE text-t01.
PARAMETERS: cwidth(2) DEFAULT '8'.
SELECTION-SCREEN: END OF BLOCK bexec.


*----------------------------------------------------------------------*
* Constants                                                            *
*----------------------------------------------------------------------*
CONSTANTS: BEGIN OF cline,
             left(36) VALUE '*-----------------------------------',
             rigth(36) VALUE '-----------------------------------*',
           END OF cline.

*----------------------------------------------------------------------*
* Internal tables                                                      *
*----------------------------------------------------------------------*
*Generated code
DATA: icode(72) OCCURS 0 WITH HEADER LINE.


*----------------------------------------------------------------------*
* Various data                                                         *
*----------------------------------------------------------------------*
DATA: wrepid LIKE sy-repid,
      wlength TYPE i.
FIELD-SYMBOLS: <0>, <1>, <2>, <3>, <4>, <5>, <6>, <7>, <8>, <9>.


*----------------------------------------------------------------------*
* TOP-OF-PAGE                                                          *
*----------------------------------------------------------------------*
TOP-OF-PAGE.
  IF NOT wrepid IS INITIAL.
    PERFORM top_of_page IN PROGRAM (wrepid).
  ENDIF.


TOP-OF-PAGE DURING LINE-SELECTION.
  IF NOT wrepid IS INITIAL.
    PERFORM top_of_page IN PROGRAM (wrepid).
  ENDIF.

*----------------------------------------------------------------------*
* AT LINE-SELECTION                                                    *
*----------------------------------------------------------------------*
AT LINE-SELECTION.
  PERFORM sort IN PROGRAM (wrepid).
  PERFORM display IN PROGRAM (wrepid).
  CLEAR sy-lsind.

*----------------------------------------------------------------------*
* START-OF-SELECTION.
*----------------------------------------------------------------------*
START-OF-SELECTION.
  IF NOT tabname IS INITIAL.
    wlength = strlen( tabname ).
    ASSIGN tabname(wlength) TO <0>.
  ENDIF.

  IF NOT field1 IS INITIAL.
    wlength = strlen( field1 ).
    ASSIGN field1(wlength) TO <1>.
  ENDIF.

  IF NOT field2 IS INITIAL.
    wlength = strlen( field2 ).
    ASSIGN field2(wlength) TO <2>.
  ENDIF.

  IF NOT cond1 IS INITIAL OR
     NOT cond2 IS INITIAL OR
     NOT cond3 IS INITIAL OR
     NOT cond4 IS INITIAL.
    ASSIGN 'WHERE' TO <3>.
  ENDIF.

  IF NOT cond1 IS INITIAL.
    wlength = strlen( cond1 ).
    ASSIGN cond1(wlength) TO <4>.
  ENDIF.

  IF NOT cond2 IS INITIAL.
    wlength = strlen( cond2 ).
    ASSIGN cond2(wlength) TO <5>.
  ENDIF.

  IF NOT cond3 IS INITIAL.
    wlength = strlen( cond3 ).
    ASSIGN cond3(wlength) TO <6>.
  ENDIF.

  IF NOT cond4 IS INITIAL.
    wlength = strlen( cond4 ).
    ASSIGN cond4(wlength) TO <7>.
  ENDIF.

  IF NOT cwidth IS INITIAL.
    wlength = strlen( cwidth ).
    ASSIGN cwidth(wlength) TO <8>.
  ENDIF.


  IF field2 IS INITIAL.
    PERFORM code_write USING 'SINGLE'.
  ELSE.
    PERFORM code_write USING 'DOUBLE'.
  ENDIF.
  PERFORM code_generate.
  IF NOT wrepid IS INITIAL.
    PERFORM collect IN PROGRAM (wrepid).
    PERFORM sort IN PROGRAM (wrepid).
    PERFORM display IN PROGRAM (wrepid).
  ENDIF.

*---------------------------------------------------------------------*
*       FORM code_generate                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM code_generate.
  DATA: lmsg(120),
        llin TYPE i,
        lwrd(72),
        loff TYPE i.

  APPEND space TO icode.

  GENERATE SUBROUTINE POOL icode NAME wrepid
  MESSAGE lmsg
  LINE llin
  WORD lwrd
  OFFSET loff.

  IF sy-subrc NE 0.
    IF sy-subrc NE 0.
      WRITE: / 'Error during generation in line',
               llin COLOR COL_NEGATIVE,
             / lmsg.
      ULINE.
    ENDIF.
    LOOP AT icode.
      IF sy-tabix NE llin.
        WRITE : / sy-tabix COLOR COL_KEY.
        IF icode(1) EQ '*'.
          WRITE icode COLOR COL_HEADING INVERSE.
        ELSE.
          WRITE icode INTENSIFIED OFF.
        ENDIF.
      ELSE.
*        WRITE: / sy-uline(85).
        WRITE : / sy-tabix COLOR COL_GROUP,
                  icode COLOR COL_NEGATIVE INVERSE.
        NEW-LINE.
        ADD 13 TO loff.
        POSITION loff.
        loff = strlen( lwrd ).
        WRITE lwrd(loff) COLOR COL_NEGATIVE.
        WRITE: / lmsg COLOR COL_NEGATIVE INVERSE.
*               / sy-uline(85).
      ENDIF.
    ENDLOOP.
    EXIT.
  ENDIF.

ENDFORM.


*---------------------------------------------------------------------*
*       FORM code_write                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  apart                                                         *
*---------------------------------------------------------------------*
FORM code_write USING apart.
  DATA: lopen.
  READ REPORT sy-repid INTO icode.

  LOOP AT icode.

*check begin of template
    IF icode(17) EQ '**TEMPLATE BEGIN ' AND
       icode+17 EQ apart.
      MOVE 'X' TO lopen.
    ENDIF.

*check end of template
    IF icode(15) EQ '**TEMPLATE END ' AND
       icode+15 EQ apart.
      CLEAR lopen.
    ENDIF.

*delete or change line
    IF lopen IS INITIAL.
      DELETE icode.
    ELSE.
      SHIFT icode.
      WHILE icode CS '&0'.
        REPLACE '&0' WITH <0> INTO icode.
      ENDWHILE.
      WHILE icode CS '&1'.
        REPLACE '&1' WITH <1> INTO icode.
      ENDWHILE.
      WHILE icode CS '&2'.
        REPLACE '&2' WITH <2> INTO icode.
      ENDWHILE.
      WHILE icode CS '&3'.
        REPLACE '&3' WITH <3> INTO icode.
      ENDWHILE.
      WHILE icode CS '&4'.
        REPLACE '&4' WITH <4> INTO icode.
      ENDWHILE.
      WHILE icode CS '&5'.
        REPLACE '&5' WITH <5> INTO icode.
      ENDWHILE.
      WHILE icode CS '&6'.
        REPLACE '&6' WITH <6> INTO icode.
      ENDWHILE.
      WHILE icode CS '&7'.
        REPLACE '&7' WITH <7> INTO icode.
      ENDWHILE.
      WHILE icode CS '&8'.
        REPLACE '&8' WITH <8> INTO icode.
      ENDWHILE.
      WHILE icode CS '&9'.
        REPLACE '&9' WITH <9> INTO icode.
      ENDWHILE.
      MODIFY icode.
    ENDIF.
  ENDLOOP.

ENDFORM.

**TEMPLATE BEGIN SINGLE
**REPLACE '&0' with table name
**replace '&1' with first field
**replace '&2' with second field
**replace '&4' with first condition line
**replace '&5' with second condition line
**replace '&6' with third condition line
**replace '&7' with fourth condition line
**replace '&8' with counter length.
*REPORT subpool.
*
*DATA: BEGIN OF i&0 OCCURS 0,
*        &1 LIKE &0-&1,
*      END OF i&0,
*      BEGIN OF icount OCCURS 0,
*        &1 LIKE &0-&1,
*        first LIKE sy-tabix,
*        last  LIKE sy-tabix,
*        count TYPE I,
*      END OF icount,
*      llast  TYPE i,
*      l&0 type i,
*      l&1 type i,
*      lsort_&1,
*      lwidth type i,
*      lleft type i,
*      lpos_vl type i,
*      lpos_vr type i,
*      lpos_cl type i,
*      lpos_cr type i.


*form top_of_page.
*  set left scroll-boundary column lleft.
*  NEW-LINE NO-SCROLLING.
*  WRITE: l&0, 'entries in table'.
*  NEW-LINE NO-SCROLLING.
*  WRITE: l&1, 'entries for', '&1'.
*  write: / sy-uline(lwidth).
*endform.

*FORM collect.
*
*  SELECT &1
*         FROM &0
*         INTO TABLE i&0
*&3
*&4
*&5
*&6
*&7         .

*  SORT i&0 BY &1.
*  DESCRIBE TABLE i&0 LINES llast.
*
*  WHILE llast GT 0.
*    READ TABLE i&0 INDEX llast.
*    READ TABLE i&0
*         WITH KEY &1 = i&0-&1
*         BINARY SEARCH.
*    CLEAR icount.
*    MOVE i&0-&1 TO icount-&1.
*    MOVE sy-tabix TO icount-first.
*    MOVE llast TO icount-last.
*    icount-count = icount-last - icount-first + 1.
*    llast = sy-tabix - 1.
*    APPEND icount.
*  ENDWHILE.
*
*  DESCRIBE TABLE i&0 LINES l&0.
*  DESCRIBE TABLE icount LINES l&1.
*
*  describe field i&0-&1 output-length lwidth.
*  lpos_vl = 3.
*  lpos_vr = 2 + lwidth.
*  lpos_cl = 6 + lwidth.
*  lpos_cr = 5 + lwidth + &8.
*  lwidth = 7 + lwidth + &8.
*  lleft = lwidth + 1.
*endform.

*form sort.
*  if lsort_&1 na '1234'.
*    move '1' to lsort_&1.
*  elseif sy-curow ge 3.
*    if sy-cucol between lpos_vl and lpos_vr.
*      if lsort_&1 eq '3'.
*        move '4' to lsort_&1.
*      else.
*        move '3' to lsort_&1.
*      endif.
*    elseif sy-cucol between lpos_cl and lpos_cr.
*      if lsort_&1 eq '1'.
*        move '2' to lsort_&1.
*      else.
*        move '1' to lsort_&1.
*      endif.
*    endif.
*  endif.

*  case lsort_&1.
*  when '1'. sort icount by count descending &1.
*  when '2'. sort icount by count &1.
*  when '3'. sort icount by &1.
*  when '4'. sort icount by &1 descending.
*  endcase.

*endform.

*form display.
*  loop at icount.
*    write: / sy-vline,
*             icount-&1 color col_normal hotspot,
*             sy-vline,
*             (&8) icount-count color col_total hotspot,
*             sy-vline.
*    write: / sy-uline+0(lwidth).
*  endloop.
*
*ENDFORM.
*
**TEMPLATE END SINGLE








**TEMPLATE BEGIN DOUBLE
**REPLACE '&0' with table name
**replace '&1' with first field
**replace '&2' with second field
**replace '&4' with first condition line
**replace '&5' with second condition line
**replace '&6' with third condition line
**replace '&7' with fourth condition line
**replace '&8' with counter width
*REPORT subpool line-size 255.
*
*DATA: BEGIN OF i&0 OCCURS 0,
*        &1 LIKE &0-&1,
*        &2 LIKE &0-&2,
*      END OF i&0,
*
*      BEGIN OF icount OCCURS 0,
*        &1 LIKE &0-&1,
*        &2 LIKE &0-&2,
*        first LIKE sy-tabix,
*        last  LIKE sy-tabix,
*        count TYPE I,
*      END OF icount,
*
*      BEGIN OF i&1 OCCURS 0,
*        &1 LIKE &0-&1,
*        count TYPE I,
*      END OF i&1,
*
*      BEGIN OF i&2 OCCURS 0,
*        &2 LIKE &0-&2,
*        count TYPE I,
*      END OF i&2,
*
*      wspace(255),
*
*      l&0 type i,
*      l&1 type i,
*      l&2 type i,
*      lcount TYPE i,
*      llast  TYPE i,
*
*      lmarge type i,
*      lleft  type i,
*      lhead  type i,
*      lwidth type i,
*      lfield type i,
*      lplush type i,
*      lplusf type i,
*
*      lsort_&1,
*      lsort_&2,
*      lpos_vl type i,
*      lpos_vr type i,
*      lpos_cl type i,
*      lpos_cr type i.
*
*form top_of_page.
*  set left scroll-boundary column lleft.
*  NEW-LINE NO-SCROLLING.
*  WRITE: l&0, 'entries in table'.
*  NEW-LINE NO-SCROLLING.
*  WRITE: l&1, 'entries for', '&1'.
*  NEW-LINE NO-SCROLLING.
*  WRITE: l&2, 'entries for', '&2'.
**topline.
*  write: / wspace(lmarge) no-gap,
*           sy-uline(lhead).
*
**first header
*  write: / wspace(lmarge) no-gap.
*  loop at i&2.
*    write: sy-vline,
*           i&2-&2 color col_heading hotspot.
*    if lplush gt 0.
*      write wspace(lplush) no-gap.
*  endif.
*  endloop.
*  write sy-vline.

**second header
*  write: / wspace(lmarge) no-gap.
*  loop at i&2.
*    write: sy-vline,
*           (&8) i&2-count color col_total hotspot.
*    if lplusf gt 0.
*      write wspace(lplusf) no-gap.
*  endif.
*  endloop.
*  write sy-vline.
*    write: / sy-uline(lwidth).
*endform.
*
*FORM collect.
*
*  SELECT &1 &2
*         FROM &0
*         INTO TABLE i&0
*&3
*&4
*&5
*&6
*&7         .

*  SORT i&0 BY &1 &2.
*  DESCRIBE TABLE i&0 LINES llast.
*
*  WHILE llast GT 0.
*    READ TABLE i&0 INDEX llast.
*    READ TABLE i&0
*         WITH KEY &1 = i&0-&1
*                  &2 = i&0-&2
*         BINARY SEARCH.
*    CLEAR icount.
*    MOVE i&0-&1 TO icount-&1.
*    MOVE i&0-&2 TO icount-&2.
*    MOVE sy-tabix TO icount-first.
*    MOVE llast TO icount-last.
*    icount-count = icount-last - icount-first + 1.
*    llast = sy-tabix - 1.
*    APPEND icount.
*    CLEAR i&1.
*    MOVE icount-&1 to i&1-&1.
*    move icount-count to i&1-count.
*    collect i&1.
*    MOVE icount-&2 to i&2-&2.
*    move icount-count to i&2-count.
*    collect i&2.
*  ENDWHILE.
*  sort icount by &1 &2.

*  DESCRIBE TABLE i&0 LINES l&0.
*  DESCRIBE TABLE i&1 LINES l&1.
*  DESCRIBE TABLE i&2 LINES l&2.
*
*  describe field i&0-&1 output-length lwidth.
*  lpos_vl = 3.
*  lpos_vr = 2 + lwidth.
*  lpos_cl = 6 + lwidth.
*  lpos_cr = 5 + lwidth + &8.
*  lwidth = 7 + lwidth + &8.

*  describe field i&0-&1 output-length lmarge.
*  describe field i&0-&2 output-length lfield.
*  lmarge = lmarge + 6 + &8.
*  lleft = lmarge + 2.
*  if lfield lt &8.
*    lplush = &8 - lfield.
*    lfield = &8.
*  else.
*    lplusf = lfield - &8.
*  endif.
*  lhead = ( lfield + 3 ) * l&2 + 1.
*  lwidth = lmarge + lhead.
*
*endform.

*form sort.
*  if lsort_&1 na '1234'.
*    move '1' to lsort_&1.
*  elseif sy-curow ge 7.
*    if sy-cucol between lpos_vl and lpos_vr.
*      if lsort_&1 eq '3'.
*        move '4' to lsort_&1.
*      else.
*        move '3' to lsort_&1.
*      endif.
*    elseif sy-cucol between lpos_cl and lpos_cr.
*      if lsort_&1 eq '1'.
*        move '2' to lsort_&1.
*      else.
*        move '1' to lsort_&1.
*      endif.
*    endif.
*  endif.

*  case lsort_&1.
*  when '1'. sort i&1 by count descending &1.
*  when '2'. sort i&1 by count &1.
*  when '3'. sort i&1 by &1.
*  when '4'. sort i&1 by &1 descending.
*  endcase.

*  if lsort_&2 na '1234'.
*    move '1' to lsort_&2.
*  elseif sy-curow eq 5.
*    if lsort_&2 eq '3'.
*      move '4' to lsort_&2.
*    else.
*      move '3' to lsort_&2.
*    endif.
*  elseif sy-curow eq 6.
*    if lsort_&2 eq '1'.
*      move '2' to lsort_&2.
*    else.
*      move '1' to lsort_&2.
*    endif.
*  endif.

*  case lsort_&2.
*  when '1'. sort i&2 by count descending &2.
*  when '2'. sort i&2 by count &2.
*  when '3'. sort i&2 by &2.
*  when '4'. sort i&2 by &2 descending.
*  endcase.


*endform.

*form display.
**LOOP.
*  loop at i&1.
*    write: / sy-vline,
*              i&1-&1 color col_heading hotspot,
*              sy-vline,
*              (&8) i&1-count color col_total hotspot.
*
*    loop at i&2.
*      write:  sy-vline.
*      read table icount
*           with key &1 = i&1-&1
*                    &2 = i&2-&2
*           binary search.
*      if sy-subrc eq 0.
*        write: (&8) icount-count color col_positive.
*        if lplusf gt 0.
*          write: wspace(lplusf) no-gap.
*        endif.
*      else.
*        write: wspace(lfield).
*      endif.

*    endloop.
*    write:  sy-vline.
*  write: / sy-uline(lwidth).
*  endloop.





*
*ENDFORM.
*
**TEMPLATE END DOUBLE



