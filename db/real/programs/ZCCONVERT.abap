report zcconvert line-size 255 message-id zctb01.

*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
selection-screen: begin of block bexe with frame title text-c0e.
parameters:       p_undo as checkbox,
                  see_code as checkbox,
                  test_run as checkbox default 'X'.
selection-screen end of block bexe.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
tables: dd03l,
        zc001,
        zc003,
        zc005,
        zc013,
        zc014.
data: begin of t_zc014 occurs 0.
        include structure zc014.
data:   position like dd03l-position,
      end of t_zc014.

data: t_code(72) occurs 0 with header line,
      t_include(72) occurs 0 with header line.

data: w_prog like sy-repid,
      wzccnvset like zc003-zccnvset.

data: wnumber(10) value '1234567890',
      wnext,
      wdummy(72),
      begin of wfield,
        wname(13) value 't_zc014-param',
        wchar,
      end of wfield.

field-symbols: <param>,
               <dummy>.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
top-of-page.
  if not test_run is initial.
    write 'TEST RUN!' color col_negative.
    uline.
  endif.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
initialization.
  call function 'Z_GET_CONVERSION_SET'
       exporting
            message_type = 'W'.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
start-of-selection.
  format reset.
  call function 'Z_GET_CONVERSION_SET'
       exporting
            message_type = 'E'
       importing
            zccnvset     = wzccnvset.
  perform check_parameters.
  if p_undo is initial.
    perform header.
    perform main.
    select * from zc013.
      perform single.
    endselect.

    perform footer.
   call function 'Z_CODE_GENERATE'
        exporting
             see_code = see_code
        importing
             repid    = w_prog
         tables
              icode    = t_code.

    if not w_prog is initial.
      perform main in program (w_prog).
    endif.
  else.
    perform undo.
  endif.



*---------------------------------------------------------------------*
*       FORM header                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form header.
  data: itabname like dd02l-tabname occurs 0 with header line.

  append 'PROGRAM subpool.'                    to t_code.
  append space                                 to t_code.
  append 'INCLUDE <icon>.'                     to t_code.
  append space                                 to t_code.
  append 'TABLES: zc003,'                      to t_code.
  append '        zc005.'                      to t_code.
  append space                                 to t_code.
  append 'DATA: w_counter LIKE zc005-counter,' to t_code.
  append '      wrecords TYPE I,             ' to t_code.
  append '      w_tabix   LIKE sy-tabix.     ' to t_code.
  append space to t_code.

  select distinct tabname
         into table itabname
         from zc013.
  sort itabname.
  loop at itabname.
    concatenate '      t_' itabname into t_code.
    concatenate t_code 'LIKE' itabname 'OCCURS 0 WITH HEADER LINE,'
                into t_code separated by ' '.
    at first.
      move 'DATA:' to t_code(5).
    endat.
    at last.
      replace ',' with '.' into t_code.
    endat.
    append t_code.
  endloop.
  append space to t_code.
endform.

*---------------------------------------------------------------------*
*       FORM main                                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form main.
  append space to t_code:,,.
  concatenate '*=================================='
              '===================================*'
              into t_code.
  append t_code.
  append 'FORM main.' to t_code.

*update ZC003
  append space to t_code.
  if test_run is initial.
    append '  UPDATE zc003' to t_code.
    append '         SET zcflag = ''X''' to t_code.
    concatenate '         WHERE zccnvset eq ''' wzccnvset '''.'
                into t_code.
    append t_code.
  else.
    append '* UPDATE zc003' to t_code.
    append '*        SET zcflag = ''X''' to t_code.
    concatenate '*        WHERE zccnvset eq ''' wzccnvset '''.'
                into t_code.
    append t_code.
  endif.

  append space to t_code.
  select *
         from zc013
         where zcflag ne space
           and zcpartab eq space.
    concatenate '  PERFORM read_' zc013-tabname '.' into t_code.
    append t_code.
  endselect.

  append space to t_code.
  append 'ENDFORM.' to t_code.
endform.

*---------------------------------------------------------------------*
*       FORM FOOTER                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form footer.
  append space to t_code:,,.
  concatenate '*----------------------------------'
              '-----------------------------------*'
              into t_code.
  append t_code.
  read report 'ZCCONVERTFORM' into t_include.
  append lines of t_include to t_code.
endform.


*---------------------------------------------------------------------*
*       FORM single                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form single.
  data: l_inttab(72),
        l_intpar(72),
        l_field(72).

  data: lt_tabname like zc013-tabname occurs 0 with header line.


  concatenate 'T_' zc013-tabname into l_inttab.
  concatenate 'T_' zc013-zcpartab into l_intpar.


  append space to t_code:,,.
  concatenate '*' zc013-tabname into t_code.
  append t_code.
  concatenate '*----------------------------------'
              '-----------------------------------*'
              into t_code.
  append t_code.

  check not zc013-zcflag is initial.

*FORM
  if not zc013-zcpartab is initial.
    concatenate 'FORM read_' zc013-tabname '_from_' zc013-zcpartab '.'
                into t_code.
    append t_code.
*    CONCATENATE '     TABLES' l_intpar 'STRUCTURE' zc013-zcpartab '.'
*                INTO t_code SEPARATED BY ' '.
*    APPEND t_code.
  else.
    concatenate 'FORM read_' zc013-tabname '.' into t_code.
    append t_code.
  endif.

*Declaration
  append space to t_code.
  append '*Declaration' to t_code.
  concatenate '  DATA: l_backup LIKE' zc013-tabname '.'
              into t_code separated by ' '.
  append t_code.

*select.
  append space to t_code.
  append '*Read all values' to t_code.
  append '  SELECT DISTINCT *' to t_code.
  concatenate '         INTO TABLE T_' zc013-tabname into t_code.
  append t_code.
  concatenate '         FROM' zc013-tabname
              into t_code separated by ' '.
  append t_code.
  if zc013-zcpartab is initial.
    case zc013-tabname.
      when 'T001'.
*        concatenate '         WHERE bukrs in (''' zc003-bukrs1
*                                           ''', ''' zc003-bukrs2 ''').'
        concatenate '         where bukrs eq ''' zc003-bukrs1 '''.'
                    into t_code.
        append t_code.
*      WHEN 'T005'.
*        CONCATENATE '         WHERE land1 in (''' zc003-land1
*                                            ''', ''' zc003-land2 ''').'
*                    INTO t_code.
*        APPEND t_code.
    endcase.
  else.
    concatenate '         FOR ALL ENTRIES IN T_' zc013-zcpartab
                into t_code.
    append t_code.

    if zc013-zcparfld1(1) eq '='.
      move zc013-zcparfld1+1 to l_field.
    else.
      if zc013-zcparfld1 ca '-'.
        concatenate 't_' zc013-zcparfld1 into l_field.
      else.
       concatenate 't_' zc013-zcpartab '-' zc013-zcparfld1 into l_field.
      endif.
    endif.
    concatenate '             WHERE' zc013-zcchlfld1 'EQ' l_field
                into t_code separated by space.
    append t_code.

    if not zc013-zcchlfld2 is initial.
      if zc013-zcparfld2(1) eq '='.
        move zc013-zcparfld2+1 to l_field.
      else.
        if zc013-zcparfld2 ca '-'.
          concatenate 't_' zc013-zcparfld2 into l_field.
        else.
       concatenate 't_' zc013-zcpartab '-' zc013-zcparfld2 into l_field.
        endif.
      endif.
      concatenate '               AND' zc013-zcchlfld2 'EQ'
l_field
            into t_code separated by space.
      append t_code.
    endif.

*For text tables read only good languages.
    select fieldname
           into dd03l-fieldname
           from dd03l
           up to 1 rows
           where tabname eq zc013-tabname
             and as4local eq 'A'
             and keyflag  ne space
             and domname  eq 'SPRAS'.
    endselect.
    if sy-subrc eq 0.
      concatenate '               AND' dd03l-fieldname
                   'IN (''D'', ''E'', ''F'')'
                   into t_code separated by ' '.
      append t_code.
    endif.
  endif.
  append '         .' to t_code.

*Dependant tables.
  select tabname
         into table lt_tabname
         from zc013
         where zcpartab eq zc013-tabname
           and zcflag   eq 'X'.
  if sy-subrc eq 0.
    append space to t_code.
    append '*Dependant tables' to t_code.
    loop at lt_tabname.
      concatenate '  PERFORM read_' lt_tabname
                  '_from_' zc013-tabname '.'
                  into t_code.
      append t_code.
*      CONCATENATE '          TABLES' l_inttab '.'
*                  INTO t_code SEPARATED BY ' '.
*      APPEND t_code.
    endloop.
  else.
    append space to t_code.
    append '*No Dependant tables' to t_code.
  endif.

*fields.
  perform fields.


*Endform
  append space to t_code.
  append 'ENDFORM.' to t_code.

endform.


*---------------------------------------------------------------------*
*       FORM fields                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form fields.

  data: l_inttab(72),
        l_keyflag.
  concatenate 'T_' zc013-tabname into l_inttab.
  data: begin of lt_fields occurs 0,
          position  like dd03l-position,
          fieldname like dd03l-fieldname,
          keyflag   like dd03l-keyflag,
        end of lt_fields.

  select *
         into table t_zc014
         from zc014
         where tabname eq zc013-tabname.
  if sy-subrc ne 0.
    append space to t_code.
    append '*No fields' to t_code.
    exit.
  endif.
  loop at t_zc014.
    select position
           up to 1 rows
           into t_zc014-position
           from dd03l
           where tabname   eq zc013-tabname
             and fieldname eq t_zc014-fieldname
             and as4local  eq 'A'.
    endselect.
    modify t_zc014 index sy-tabix.
  endloop.
  sort t_zc014.

*Log
  append space to t_code.
  append '*Fields.' to t_code.
  append 'NEW-PAGE.' to t_code.
  concatenate '  WRITE: / ''' zc013-tabname ''' COLOR COL_NORMAL.'
              into t_code.
  append t_code.

  append space to t_code.
  append '  CLEAR wrecords.' to t_code.

  clear l_keyflag.
  select keyflag
         up to 1 rows
         into l_keyflag
         from dd03l
         for all entries in t_zc014
             where fieldname eq t_zc014-fieldname
               and tabname  eq zc013-tabname
               and as4local eq 'A'
               and keyflag  eq 'X'.
  endselect.

*DELETE DATABASE if key is changed.
  if not l_keyflag is initial.
    concatenate '  DELETE' zc013-tabname 'FROM TABLE' l_inttab '.'
                into t_code separated by ' '.
    if not test_run is initial.
      move '*' to t_code(1).
    endif.
    append t_code.
  endif.

*LOOP
  append space to t_code.
  append '*LOOP' to t_code.
  concatenate '  LOOP AT' l_inttab '.'
              into t_code separated by ' '.
  append t_code.
  append '    MOVE sy-tabix TO w_tabix.' to t_code.


*UNDO Record.
  append space to t_code.
  append '*Undo record'                         to t_code.
  concatenate '    MOVE' l_inttab ' TO l_backup.'
              into t_code separated by space.
  append t_code.

*all forms.
  loop at t_zc014.
    append space to t_code.
    move '*Routine ''&2'' - field &3' to t_code.
    replace '&2' with t_zc014-seqnum into t_code.
    replace '&3' with t_zc014-fieldname into t_code.
    append t_code.
    check not t_zc014-formname is initial.
    concatenate '    PERFORM' t_zc014-formname
                into t_code separated by ' '.
    append t_code.

*all parameters.
    clear wnext.
    do 10 times varying wfield-wchar from wnumber(1) next wnumber+1(1).
      assign (wfield) to <param>.
      check sy-subrc eq 0.
      check not <param> is initial.
      if <param>(1) eq '='.
        move <param>+1 to t_code.
      else.
        if <param> ca '-'.
          concatenate 't_' <param> into t_code.
        else.
          concatenate 't_' zc013-tabname '-' <param>
                      into t_code.
        endif.
      endif.
      shift t_code by 18 places right.
      if wnext is initial.
        move 'USING' to t_code+12(5).
        move 'X' to wnext.
      endif.
      append t_code.
    enddo.

    clear t_code.
    concatenate '            CHANGING t_' zc013-tabname '-'
                t_zc014-fieldname '.'
                         into t_code.
    append t_code.

  endloop.

*CHECK if record has been changed.
  append space to t_code.
  append '*Check if record has been changed.' to t_code.
  concatenate '    IF' l_inttab 'NE l_backup.'
              into t_code separated by ' '.
  append t_code.

  append '      ADD 1 TO wrecords.' to t_code.

  concatenate '      MODIFY' l_inttab 'INDEX w_tabix.'
              into t_code separated by ' '.
  append t_code.

  if l_keyflag is initial.

*UNDO Record if key is not changed.
    append '*Undo record'                         to t_code.

    append '      ADD 1 TO w_counter.'              to t_code.
    append '      CLEAR zc005.'                     to t_code.
    append '      MOVE ''U'' TO zc005-type.'        to t_code.
    append '      MOVE w_counter TO zc005-counter.' to t_code.
    concatenate '      MOVE ''' zc013-tabname ''' TO zc005-tabname.'
                into t_code.
    append t_code.
    append '      MOVE ''M'' TO zc005-zcaction.'    to t_code.
    concatenate '      DESCRIBE FIELD' l_inttab 'LENGTH zc005-length.'
                into t_code separated by space.
    append t_code.
    append '      MOVE l_backup to zc005-content.' to t_code.
    if test_run is initial.
      append '      INSERT zc005.'                    to t_code.
    else.
      append '*     INSERT zc005.'                    to t_code.
    endif.
    append space to t_code.
    append '    ELSE.' to t_code.
    concatenate '      MODIFY' l_inttab 'INDEX w_tabix.'
                into t_code separated by ' '.
    append t_code.

  else.

*UNDO Record if key fields.
    append space to t_code.
    append '*Undo record'                         to t_code.
    append '    ADD 1 TO w_counter.'              to t_code.
    append '    CLEAR zc005.'                     to t_code.
    append '    MOVE ''U'' TO zc005-type.'        to t_code.
    append '    MOVE w_counter TO zc005-counter.' to t_code.
    concatenate '    MOVE ''' zc013-tabname ''' TO zc005-tabname.'
                into t_code.
    append t_code.
    append '    MOVE ''D'' TO zc005-zcaction.'    to t_code.
    concatenate '    DESCRIBE FIELD' l_inttab 'LENGTH zc005-length.'
                into t_code separated by space.
    append t_code.
    append '    MOVE l_backup TO zc005-content.' to t_code.
    if test_run is initial.
      append '      INSERT zc005.'                    to t_code.
    else.
      append '*     INSERT zc005.'                    to t_code.
    endif.

    append space to t_code.
    append '*Undo record'                         to t_code.
    append '    ADD 1 TO w_counter.'              to t_code.
    append '    CLEAR zc005.'                     to t_code.
    append '    MOVE ''U'' TO zc005-type.'        to t_code.
    append '    MOVE w_counter TO zc005-counter.' to t_code.
    concatenate '    MOVE ''' zc013-tabname ''' TO zc005-tabname.'
                into t_code.
    append t_code.
    append '    MOVE ''C'' TO zc005-zcaction.'    to t_code.
    concatenate '    DESCRIBE FIELD' l_inttab 'LENGTH zc005-length.'
                into t_code separated by space.
    append t_code.
    concatenate '    MOVE' l_inttab ' TO zc005-content.'
                into t_code separated by space.
    append t_code.
    if test_run is initial.
      append '      INSERT zc005.'                    to t_code.
    else.
      append '*     INSERT zc005.'                    to t_code.
    endif.

  endif.
  append space to t_code.
  append '    ENDIF.' to t_code.

*Detail log.
  append '*Detail_log' to t_code.

  select position fieldname keyflag
         from dd03l
         into table lt_fields
         for all entries in t_zc014
                 where tabname  eq zc013-tabname
                   and as4local eq 'A'
                   and datatype ne 'CLNT'
                   and comptype ne 'S'
                   and ( keyflag eq 'X' or
                         fieldname eq t_zc014-fieldname ).
  sort lt_fields.
  delete adjacent duplicates from lt_fields.

  do 2 times.
    clear wnext.
    loop at lt_fields.
      clear t_code.

*key icon
      if not lt_fields-keyflag is initial.
        move '             ICON_FIX_COLUMN NO-GAP AS ICON,' to t_code.
        if wnext is initial.
          move 'WRITE: /' to t_code+4(8).
          move 'X' to wnext.
        endif.
        append t_code.
      endif.
*field.
      if sy-index eq 1.
        move '             l_backup' to t_code.
      else.
        concatenate '             t_' zc013-tabname into t_code.
      endif.
      concatenate t_code '-' lt_fields-fieldname into t_code.

*color.
      if lt_fields-keyflag is initial.
        if sy-index eq 1.
          concatenate t_code ' COLOR COL_NEGATIVE,' into t_code.
        else.
          concatenate t_code ' COLOR COL_POSITIVE,' into t_code.
        endif.
      else.
        concatenate t_code ' COLOR COL_KEY,' into t_code.
      endif.

*Write.
      if wnext is initial.
        move 'WRITE: /' to t_code+4(8).
        move 'X' to wnext.
      endif.
      at last.
        replace ',' with '.' into t_code.
      endat.
      append t_code.
    endloop.
  enddo.

  append 'SKIP.' to t_code.

*endloop.
  append space to t_code.
  append '*ENDLOOP' to  t_code.
  append '  ENDLOOP.'
                      to t_code.
*Display.
  concatenate '  WRITE: / ''' zc013-tabname ''' COLOR COL_NORMAL,'
              into t_code.
  append t_code.
  append '            wrecords COLOR COL_TOTAL.' to t_code.


*UPdate the database.
  append space to t_code.
  append '*Update the database.' to t_code.
  if l_keyflag is initial.
    concatenate '  UPDATE' zc013-tabname 'FROM TABLE' l_inttab '.'
                into t_code separated by ' '.
    if not test_run is initial.
      move '*' to t_code(1).
    endif.
    append t_code.
  else.
    concatenate '  INSERT' zc013-tabname 'FROM TABLE' l_inttab '.'
                into t_code separated by ' '.
    if not test_run is initial.
      move '*' to t_code(1).
    endif.
    append t_code.
  endif.

*Commit work
  append space to t_code.
  append '*Commit work' to t_code.
  if test_run is initial.
    append '  COMMIT WORK.' to t_code.
  else.
    append '* COMMIT WORK.' to t_code.
  endif.

endform.



*---------------------------------------------------------------------*
*       FORM check_parameters                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form check_parameters.
  clear zc003.
  select single *
         from zc003
         where zccnvset eq wzccnvset.
  if sy-subrc ne 0.
    message e007.
  endif.

*UNdo is incompatible with see code.
  if not p_undo is initial and not see_code is initial.
    message e011.
  endif.

*no test if display code or test run.
  if not see_code is initial or not test_run is initial.
    exit.
  endif.

*check undo vs status
  if p_undo is initial.
    if not zc003-zcflag is initial.
      message e009.
    endif.
  else.
    if zc003-zcflag is initial.
      message e008.
    endif.
  endif.

endform.


*---------------------------------------------------------------------*
*       FORM undo                                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form undo.
  data: wcount_u type i,
        wcount_i type i,
        wcount_d type i.
  select * from zc005 where type eq 'U'
         order by zcaction.
    case zc005-zcaction.
      when 'M'.
        if test_run is initial.
          update (zc005-tabname) from zc005-content.
        endif.
        add 1 to wcount_u.
      when 'D'.
        if test_run is initial.
          insert (zc005-tabname) from zc005-content.
        endif.
        add 1 to wcount_i.
      when 'C'.
        if test_run is initial.
          delete (zc005-tabname) from zc005-content.
        endif.
        add 1 to wcount_d.
    endcase.
    write: zc005-tabname color col_key,
           zc005-zcaction,
           zc005-content(zc005-length).
  endselect.

  uline.
  write: / 'UPDATE', wcount_u color col_total.
  write: / 'DELETE', wcount_i color col_total.
  write: / 'INSERT', wcount_d color col_total.

  if test_run is initial.
    delete from zc005 where type eq 'U'.
    update zc003 set zcflag = ' '.
  endif.

endform.
