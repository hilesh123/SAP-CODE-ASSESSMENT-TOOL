report yiorg__2 message-id YI.  "> IDA:Generated Report . 19980605 <
*--------------------------------------------------*
* IDA: Fill Admin Table Original Data Type __2     *
*--------------------------------------------------*
include yidacons.
include yidadata.
include yidamacr.
include yidaotab.
* data definition __2 ------------------------------
  parameters: s_reset,"reset switch : deletes data !
              s_call no-display.  "because of writes
  data: tab1_key like yis_key__2.
  data: tab1_dat like yis_dat__2.
  data: tab1 like yit_o1__2    occurs 0
                                  with header line.
  data: tabdet like yit_o2__2  occurs 0
                                  with header line.
  data: tablan like yit_o3__2  occurs 0
                                  with header line.
  data tab2  like tab1  occurs 0
                              with header line.
  data tab2i like tab1  occurs 0
                              with header line.
  data tab2u like tab1  occurs 0
                              with header line.
  ranges: r_client for t000-mandt,
          r_langu  for sy-langu.
* main programm ------------------------------------
* delete admin table YIT_O1__2
  if not s_reset eq space.
    delete from yit_o1__2 client specified
                         where key_ext2 <> space
                            or key_ext2 = space.
    delete from yit_o2__2 client specified
                         where key_ext2 <> space
                            or key_ext2 = space.
    delete from yit_r1__2 client specified
                         where key_ext2 <> space
                            or key_ext2 = space.
   endif.
* specific: read data table
  perform read_original_data.
* read admin table
  select * from yit_o1__2 client specified
                         into table tab2
                         where key_ext2 <> space
                            or key_ext2 =  space.
* new original data of type __2 ?
  sort tab1.
  sort tab2.
  loop at tab1.
    tab1_key = tab1.
    read table tab2 with key tab1_key.
    if sy-subrc <> 0.
      clear tab2i.
      move-corresponding tab1 to tab2i.
      tab2i-dat_flgnus = const_on.
      append tab2i.
    else.
      if not tab2-dat_flgnex is initial.
        clear tab2-dat_flgnex.
        tab2u = tab2.
        append tab2u.
      endif.
    endif.
  endloop.
* deleted original data of type __2 ?
  loop at tab2.
    tab1_key = tab2.
    read table tab1 with key tab1_key.
    check sy-subrc <> 0.
    tab2-dat_flgnex = const_on.
    tab2u = tab2.
    append tab2u.
  endloop.
* insert new entries in admin table
  if not tab2i[] is initial.
    insert yit_o1__2 client specified
                    from table tab2i.
    if sy-subrc = 0.
      perform pli using const_yit_o1__2
                        const_modif-insert
                        sy-dbcnt.
    else.
      perform pli using const_yit_o1__2
                        const_modif-insert
                        const_failed.
    endif.
"   detail info init
    refresh tabdet.
    loop at tab2i.
      move-corresponding tab2i to tabdet.
      append tabdet. "initial user detail fields
    endloop.
    insert yit_o2__2 client specified
                     from table tabdet.
    if sy-subrc = 0.
      perform pli using const_yit_o2__2
                    const_modif-insert sy-dbcnt.
    else.
      perform pli using const_yit_o2__2
                    const_modif-insert const_failed.
    endif.
  else.
    perform pli using const_yit_o1__2
                  const_modif-insert const_noread.
    perform pli using const_yit_o2__2
                  const_modif-insert const_noread.
  endif.
* modify changed entries in admin table
  if not tab2u[] is initial.
    update yit_o1__2 client specified
                    from table tab2u.
    if sy-subrc = 0.
      perform pli using const_yit_o1__2
                    const_modif-change sy-dbcnt.
    else.
      perform pli using const_yit_o1__2
                    const_modif-change const_failed.
    endif.
  else.
    perform pli using const_yit_o1__2
                    const_modif-change const_noread.
  endif.
* text/description of originl data
  delete from yit_o3__2 client specified where
              key_ext2 <> space or key_ext2 = space.
  perform read_original_text.
  insert yit_o3__2 client specified
                   from table tablan.
  perform pli using const_yit_o3__2
                const_modif-insert sy-dbcnt.
*
  perform export_tprot_to_memory.



* Form build_Up_Admin ------------------------------
Form Build_Up_Admin.
  sort tab1.
  delete adjacent duplicates from tab1.
  loop at tab1.
    move-corresponding tab1_dat to tab1.
    modify tab1.
  endloop.
endform. "build_Up_Admin
* Form range_client ------------------------------
Form range_client.
  tables: yit_omdt.
  clear r_client.
  r_client-sign   = const_range_init-sign.
  r_client-option = const_range_init-option.
  select clnt from yit_omdt
  into r_client-low
  where clnt <> space.
    append r_client.
  endselect.
endform. "range_client
* Form range_langu  ------------------------------
Form range_langu.
  perform system_languages_read.
  clear r_langu.
  r_langu-sign   = const_range_init-sign.
  r_langu-option = const_range_init-option.
  loop at ides_languages into r_langu-low.
    append r_langu.
  endloop.
endform. "range_langu
* Form pli  --------------------------------------
data: begin of tprot occurs 0,
        line(80) type c,
      end   of tprot.
form pli using p_tab p_modif p_count.
  if s_call = space.
    new-line.
    write 2     p_tab.
    write 13    p_modif.
    write 15(6) p_count.
  else.
    clear            tprot-line.
    tprot-line+0      = p_tab.
    tprot-line+15     = p_modif.
    tprot-line+17(6)  = p_count.
    append           tprot.
  endif.
endform.
form export_tprot_to_memory.
  check s_call <> space.
  export tprot to memory.
endform. "export_tprot_to_memory
*                                ^
include yidagen2___2.
include yidaform.
*
