report zcexclude line-size 128.


include <icon>.
tables: dd02l,
        dd02t,
        dd03l.

selection-screen: begin of block btab with frame title text-c0t.

select-options:   tabname  for dd02l-tabname,
                  as4local for dd02l-as4local default 'A',
                  tabclass for dd02l-tabclass,
                  clidep   for dd02l-clidep default 'X',
                  contflag for dd02l-contflag.

selection-screen: end of block btab,
                  skip,
                  begin of block bfield with frame title text-c0f.

select-options:   fieldnam for dd03l-fieldname,
                  rollname for dd03l-rollname,
                  keyflag  for dd03l-keyflag,
                  checktab for dd03l-checktable,
                  datatype for dd03l-datatype,
                  domname  for dd03l-domname.

selection-screen: end of block bfield,
                  skip,
                  begin of block bexe with frame title text-c0e.

parameters:       fields as checkbox default 'X',
                  max_rows type i default 1.
selection-screen: end of block bexe.

data: begin of itabcount occurs 0,
        tabname   like dd02l-tabname,
        count     type i,
      end of itabcount,
      begin of ifields occurs 0,
        tabname   like dd02l-tabname,
        fieldname like dd03l-fieldname,
        keyflag   like dd03l-keyflag,
        position  like dd03l-position,
      end of ifields.

data: wtables type i,
      wfields type i,
      wtottables type i,
      wtotfields type i,
      wtabix  like sy-tabix.

initialization.
  clear tabclass.
  move 'I' to tabclass-sign.
  move 'EQ' to tabclass-option.
  move 'TRANSP' to tabclass-low.
  append tabclass.
  clear tabclass.
  move 'I' to tabclass-sign.
  move 'EQ' to tabclass-option.
  move 'POOL' to tabclass-low.
  append tabclass.
  clear tabclass.
  move 'I' to tabclass-sign.
  move 'EQ' to tabclass-option.
  move 'CLUSTER' to tabclass-low.
  append tabclass.


top-of-page.
  write: / '          Total    Filled'.
  write: / 'Tables',
           wtottables color col_total,
           wtables color col_total.
  if not wfields is initial.
    write: / 'Fields',
             wtotfields color col_total,
             wfields color col_total.
  endif.
  uline.

start-of-selection.
  format reset.

*Read all tables.
  select tabname
         into table itabcount
         from dd02l
         where tabname in tabname
           and as4local in as4local
           and tabclass in tabclass
           and clidep in clidep
           and contflag in contflag.
  if sy-subrc ne 0.
    write: text-e00 color col_negative.
    stop.
  endif.
  move sy-dbcnt to wtottables.

*read all fields.
  if not fields is initial.
    select tabname fieldname keyflag position
           into table ifields
           from dd03l
           for all entries in itabcount
               where tabname eq itabcount-tabname
                 and fieldname  in fieldnam
                 and rollname   in rollname
                 and keyflag    in keyflag
                 and checktable in checktab
                 and datatype   in datatype
                 and domname    in domname.
    if sy-subrc ne 0.
      write: / text-e02 color col_negative.
      stop.
    endif.
    move sy-dbcnt to wtotfields.
    sort ifields by tabname position.
    move ifields[] to itabcount[].
    delete adjacent duplicates from itabcount comparing tabname.
    describe table itabcount lines wtottables.
  endif.


*Reject empty tables.
  loop at itabcount.
    select count(*)
           into itabcount-count
           from (itabcount-tabname)
           up to max_rows rows.
    if itabcount-count ne 0.
      modify itabcount index sy-tabix.
    else.
      delete itabcount index sy-tabix.
      if not fields is initial.
        delete ifields where tabname eq itabcount-tabname.
      endif.
    endif.
  endloop.
  sort itabcount by count descending tabname.

  describe table itabcount lines wtables.
  if not fields is initial.
    describe table ifields lines wfields.
    if wfields is initial.
      write: / text-e01 color col_negative.
      stop.
    endif.
  endif.

  loop at itabcount.
    clear dd02t.
    select *
           from dd02t
           up to 1 rows
           where tabname    eq itabcount-tabname
             and ddlanguage eq sy-langu.
      exit.
    endselect.

    write: / itabcount-count color col_total,
            itabcount-tabname color col_group,
            dd02t-ddtext.
    if not fields is initial.
      loop at ifields where tabname eq itabcount-tabname.
        if ifields-keyflag is initial.
          write: / '      ', ifields-fieldname color col_normal.
        else.
          write: / '      ', ifields-fieldname color col_key.
        endif.
      endloop.
    endif.

  endloop.
