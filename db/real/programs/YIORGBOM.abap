report yiorgBOM message-id YI.  "> IDA:Generated Report . 19981020 <
*--------------------------------------------------*
* IDA: Fill Admin Table Original Data Type BOM     *
*--------------------------------------------------*
include yidacons.
include yidadata.
include yidamacr.
include yidaotab.
* data definition BOM ------------------------------
  parameters: s_rese, "resetswitch: deletes all data
              s_1cln no-display default space,
              s_prot no-display.
  data tab1_key like yis_keyBOM.
  data tab1_dat like yis_orgflg.
  data tab1 like yit_o1BOM occurs 0
                                  with header line.
  data tabdet like yit_o2BOM occurs 0
                                  with header line.
  data tablan like yit_o3BOM occurs 0
                                  with header line.
  data tabref like yit_r1BOM1 occurs 0
                                  with header line.
  data tab2  like tab1  occurs 0  with header line.
  data tab2i like tab1  occurs 0 with header line.
  data tab2u like tab1  occurs 0 with header line.
  ranges: r_client    for t000-mandt,
          r_langu     for sy-langu,
          r_ext2_all  for yit_o1BOM-key_ext2.
* main programm start >>>===========================
perform extern_actualize      using s_1cln s_prot.
perform extern_actualize_text using s_1cln s_prot.
leave program.
* main programm end   <<<===========================
* Form extern_actualize ----------------------------
Form extern_actualize  using   p_1clnt  type c
                               p_prot  type c.
* specific: read data table
  perform read_original_data using p_1clnt.
  check not r_client[] is initial.  "<========(EXIT)
* read admin table
  if p_1clnt = space.
    select * from yit_o1BOM client specified
      into table tab2  where key_ext2 in r_ext2_all.
  else.
    select * from yit_o1BOM
      into table tab2  where key_ext2 in r_ext2_all.
  endif.
* new original data of type BOM ?
  sort: tab1, tab2.
  loop at tab1.
    tab1_key = tab1.
    read table tab2 with key tab1_key binary search.
    if sy-subrc <> 0.
      clear tab2i.
      move-corresponding tab1 to tab2i.
      tab2i-flgnus = const_on.
      append tab2i.
    else.
      if not tab2-flgnex is initial.
        clear tab2-flgnex.
        tab2u = tab2.
        append tab2u.
      endif.
    endif.
  endloop.
* deleted original data of type BOM ?
  data: loc_tabix like sy-tabix.
  loop at tab2 into tab2u.
    tab1_key = tab2u.
    read table tab1 with key tab1_key binary search.
    if sy-subrc <> 0.
      tab2u-flgnex = const_on.
      append tab2u.
    else.
      if tab2u-flgnex <> space.
        tab2u-flgnex = space.
        append tab2u.
      endif.
    endif.
  endloop.
* insert new entries in admin table
  if not tab2i[] is initial.
    insert yit_o1BOM client specified
                    from table tab2i.
    if sy-subrc = 0.
      perform pli using const_yit_o1BOM
                        const_modif-insert
                        sy-dbcnt
                        p_prot.
    else.
      perform pli using const_yit_o1BOM
                        const_modif-insert
                        const_failed
                        p_prot.
    endif.
  else.
    perform pli using const_yit_o1BOM
            const_modif-insert const_noread p_prot.
    perform pli using const_yit_o2BOM
            const_modif-insert const_noread p_prot.
  endif.
* modify changed entries in admin table
  if not tab2u[] is initial.
    update yit_o1BOM client specified
                    from table tab2u.
    if sy-subrc = 0.
      perform pli using const_yit_o1BOM
             const_modif-change sy-dbcnt p_prot.
    else.
      perform pli using const_yit_o1BOM
             const_modif-change const_failed p_prot.
    endif.
  else.
    perform pli using const_yit_o1BOM
             const_modif-change const_noread p_prot.
  endif.
  free: tab2i, tab2u, tab2.
  perform export_tprot_to_memory using p_prot.
* delete not used (referenced) data objects
  if p_1clnt = space.
    select * from yit_r1BOM1 client specified
     into table tabref where key_ext2 in r_ext2_all.
    select * from yit_o1BOM  client specified
     into table tab2   where flgnex <> space.
  else.
    select * from yit_r1BOM1  into table tabref
     where key_ext2 in r_ext2_all.
    select * from yit_o1BOM  into table tab2
     where flgnex <> space and flglck = space.
  endif.
  loop at tabref.
    read table tab2 with key tabref.
    check sy-subrc is initial.
    delete tab2 index sy-tabix.
  endloop.
  check not tab2[] is initial.
  delete yit_o1BOM client specified from table tab2.
  delete yit_o2BOM client specified from table tab2.
  delete yit_o3BOM client specified from table tab2.
endForm. "extern_actualize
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
Form range_client using p_1clnt type c.
  tables: yit_omdt.
  clear r_client. refresh r_client.
  r_client-sign   = const_range_init-sign.
  r_client-option = const_range_init-option.
  if p_1clnt = space.
    select clnt from yit_omdt into r_client-low
                        where clnt <> space.
      append r_client.
    endselect.
  else.
    select clnt from yit_omdt into r_client-low
                        where clnt = sy-mandt.
      append r_client.
    endselect.
  endif.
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
form pli using p_tab p_modif p_count p_prot.
  if p_prot = CONST_W.
    new-line.
    write 2     p_tab.
    write 13    p_modif.
    write 15(6) p_count.
  elseif p_prot = CONST_T.
    clear            tprot-line.
    tprot-line+0      = p_tab.
    tprot-line+15     = p_modif.
    tprot-line+17(6)  = p_count.
    append           tprot.
  endif.
endform.
form export_tprot_to_memory using p_prot type c.
  check p_prot = CONST_T.
  export tprot to memory.
  refresh tprot. clear tprot.
endform. "export_tprot_to_memory
* Form actualize_text ------------------------------
Form extern_actualize_text using p_1clnt type c
                                 p_prot  type c.
  perform read_original_text using p_1clnt.
  check not r_client[] is initial.  "<========(EXIT)
  if p_1clnt = space.
    delete from yit_o3BOM client specified
                where  key_ext2 in r_ext2_all.
  else.
    delete from yit_o3BOM
                where  key_ext2 in r_ext2_all.
  endif.
  insert yit_o3BOM client specified
                   from table tablan.
  perform pli using const_yit_o3BOM
         const_modif-insert sy-dbcnt p_prot.
  perform export_tprot_to_memory using p_prot.
endForm. "extern_actualize_text
* Form extern_actualize_text_noprot ----------------
Form extern_actualize_text_noprot.
 perform extern_actualize_text using const_on space.
endForm. "extern_actualize_text_noprot.
*
include yidagen2_BOM.
include yidaform.
*
