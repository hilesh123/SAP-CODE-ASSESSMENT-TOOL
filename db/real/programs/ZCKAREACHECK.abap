report zcchartcheck line-size 255.
tables : t001,
         dd02l,
         dd04l.

select-options: stabname for dd02l-tabname.
parameters: pbukrs like t001-bukrs obligatory default '1000'.

data: begin of idd03l occurs 0,
        tabname like dd03l-tabname,
        fieldname like dd03l-fieldname,
      end of idd03l,

      ikstar like cska-kstar occurs 0 with header line,

      begin of idetail occurs 0,
        kstar like cska-kstar,
        tabname like dd03l-tabname,
        fieldname like dd03l-fieldname,
      end of idetail,

      begin of iresult occurs 0,
        kstar like cska-kstar,
        begin of zerror,
          zcska,
          zcsku,
          zcskb,
          zothers,
        end of zerror,
      end of iresult.

data: ifieldname like dd03l-fieldname occurs 0 with header line,
      icond(72) occurs 0 with header line,
      begin of iselection occurs 0,
        fieldname like dd03l-fieldname,
        position like dd03l-position,
      end of iselection.

data: wzone(65),
      wok,
      wlength type i,
      wtabix like sy-tabix.

ranges: rrollname for dd04l-rollname.

start-of-selection.
  select single *
         from t001
         where bukrs eq pbukrs.
  if sy-subrc ne 0.
    write : / text-e00 color col_negative.
    stop.
  endif.



*  APPEND 'ECPALTKT*' TO rrollname.
*  APPEND 'ECPBILKT*' TO rrollname.

*get list of field.
  select tabname fieldname
         from dd03l
         into table idd03l
         where tabname in ( select tabname
                                   from dd02l
                                   where tabname in stabname
                                     and tabclass in ('TRANSP',
                                                      'CLUSTER',
                                                      'POOL')
                                     and clidep ne space
                                     and as4local eq 'A' )
           and domname eq 'KSTAR'
           and as4local eq 'A'
           and rollname in rrollname.


  sort idd03l.


  loop at idd03l.
    refresh icond.
    select fieldname position
           from dd03l
           into table iselection
           where tabname eq idd03l
             and domname eq 'BUKRS'.
    if sy-subrc eq 0.
      sort iselection by position.
      read table iselection index 1.
      concatenate iselection-fieldname ' EQ ''' pbukrs '''' into icond.
      append icond.
    else.
      select fieldname position
             from dd03l
             into table iselection
             where tabname eq idd03l
               and domname eq 'KTOPL'.
      if sy-subrc eq 0.
        sort iselection by position.
        read table iselection index 1.
        concatenate iselection-fieldname ' EQ ''' t001-ktopl ''''
                    into icond.
        append icond.
      else.
        select fieldname position
               from dd03l
               into table iselection
               where tabname eq idd03l
                 and domname eq 'KOKRS'.
        if sy-subrc eq 0.
          sort iselection by position.
          read table iselection index 1.
          concatenate iselection-fieldname ' EQ ''' t001-bukrs ''''
                      into icond.
          append icond.
        endif.
      endif.
    endif.

    refresh ifieldname.
    append idd03l-fieldname to ifieldname.
    select (ifieldname)
           from (idd03l-tabname)
           into table ikstar
           where (icond).
    sort ikstar.
    delete adjacent duplicates from ikstar.

    loop at ikstar.
      check not ikstar is initial.
      read table iresult with key kstar = ikstar
           binary search.
      move sy-tabix to wtabix.
      if sy-subrc ne 0.
        clear iresult.
        move ikstar to iresult-kstar.
        insert iresult index wtabix.
      endif.

      case idd03l-tabname.
        when 'CSKA'. move 'X' to iresult-zerror-zcska.
        when 'CSKU'. move 'X' to iresult-zerror-zcsku.
        when 'CSKB'. move 'X' to iresult-zerror-zcskb.
        when others.
          move 'X' to iresult-zerror-zothers.
          clear idetail.
          move ikstar to idetail-kstar.
          move idd03l-tabname to idetail-tabname.
          move idd03l-fieldname to idetail-fieldname.
          append idetail.
      endcase.

      modify iresult index wtabix.
    endloop.

  endloop.


  sort idetail.
  loop at iresult.
    clear wok.
    if iresult-zerror eq  'XX  ' or
       iresult-zerror eq  'XXX '.
*       iresult-zerror EQ  'XXXXX ' OR
*       iresult-zerror EQ  'XXXXXX'.
      move 'X' to wok.
    endif.

    if wok is initial.
      write: / iresult-kstar color col_negative.
    else.
      write: / iresult-kstar color col_positive.
    endif.
    write iresult-zerror color col_normal.
    loop at idetail where kstar eq iresult-kstar.
      concatenate idetail-tabname '-' idetail-fieldname into wzone.
      wlength = strlen( wzone ).
      write wzone+0(wlength) color col_key.
    endloop.

  endloop.





