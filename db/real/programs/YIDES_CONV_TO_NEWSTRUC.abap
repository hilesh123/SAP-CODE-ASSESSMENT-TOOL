REPORT YIDES_CONV_TO_NEWSTRUC .
include yidaotab.
tables: yit_infobase_a.
tables: yit_infobase_l.
tables: yit_infobase_k.
tables: yit_infobase_r.
tables: yit_infobase_t.
tables: yit_infobase_xc.
tables: yit_infobase_xd.
tables: yit_proc.
tables: yit_trai.
tables: yit_exam.
tables: yit_datatypes.

data: begin of t_trans occurs 0,
        ident like yit_proc-ident,
        inum  like yit_infobase_a-inum,
      end of t_trans.
data: start like yit_infobase_a-inum value '0000000000'.
data loc_ident like YIT_R1ACC-ident.

select * from yit_infobase_a where inum <> 0.
  exit.
endselect.
if sy-subrc is initial.
  message i900(yi) with 'Data exist'. "<====================(EXIT)
*  exit.
endif.
*
delete from yit_infobase_a   where inum <> 0 or inum = 0.
delete from yit_infobase_l   where inum <> 0 or inum = 0.
delete from yit_infobase_k   where inum <> 0 or inum = 0.
delete from yit_infobase_r   where inum <> 0 or inum = 0.
delete from yit_infobase_t   where inum <> 0 or inum = 0.
delete from yit_infobase_xb  where inum <> 0 or inum = 0.
delete from yit_infobase_xc  where inum <> 0 or inum = 0.
delete from yit_infobase_xd  where inum <> 0 or inum = 0.
*
*-----PROCESS-----------------------------------------------------------
*
select * from yit_proc into corresponding fields of table t_trans
where ident <> space.
sort t_trans.
delete adjacent duplicates from t_trans.
loop at t_trans.
  t_trans-inum = sy-tabix.
  modify t_trans.
endloop.
*
select * from yit_proc where ident <> space.
* prozess
  read table t_trans with key yit_proc-ident.
  if yit_proc-langu = 'D'.
    yit_infobase_a-utyp  = '01'.
    yit_infobase_a-inum  = t_trans-inum.
    yit_infobase_a-ident = yit_proc-ident.
    clear yit_infobase_a-link_utyp.
    clear yit_infobase_a-link_inum.
    if yit_proc-link <> space.
      read table t_trans with key yit_proc-link.
      check sy-subrc is initial.
      yit_infobase_a-link_utyp = '01'.
      yit_infobase_a-link_inum = t_trans-inum.
    endif.
    insert yit_infobase_a.
    yit_infobase_k-UTYP    = '01'.
    yit_infobase_k-INUM    = t_trans-inum.
    yit_infobase_k-PROP08  = yit_proc-prop08.
    yit_infobase_k-LOIO_ID = yit_proc-loio_id.
    insert yit_infobase_k.
    if yit_proc-ouser <> space and yit_proc-oclnt <> space.
      clear yit_infobase_r-oname.
      perform user_fullname_read(SAPLYIUS) using    yit_proc-oclnt
                                                    yit_proc-ouser
                                           changing yit_infobase_r-oname
.     if sy-subrc is initial.
        yit_infobase_r-UTYP   = '01'.
        yit_infobase_r-INUM   = t_trans-inum.
        yit_infobase_r-rnum   = '001'.
        yit_infobase_r-ONAME  = yit_infobase_r-oname.
        yit_infobase_r-OUSER  = yit_proc-ouser.
        yit_infobase_r-OCLNT  = yit_proc-oclnt.
        insert yit_infobase_r.
      endif.
    endif.
   endif.
  yit_infobase_l-langu   = yit_proc-langu.
  yit_infobase_l-UTYP    = '01'.
  yit_infobase_l-INUM    = t_trans-inum.
  yit_infobase_l-titel   = yit_proc-titel.
  insert yit_infobase_l.
* A.daten
  loc_ident = yit_infobase_a-ident.
  perform adaten using '01'
                       yit_infobase_a-inum
                       'P'
                       loc_ident.
endselect.

*-----TRAINING----------------------------------------------------------
*
refresh t_trans. clear t_trans.
select * from yit_trai into corresponding fields of table t_trans
where ident <> space.
sort t_trans.
delete adjacent duplicates from t_trans.
loop at t_trans.
  t_trans-inum = sy-tabix.
  modify t_trans.
endloop.
*
select * from yit_trai where ident <> space.
* course
  read table t_trans with key yit_trai-ident.
  if yit_trai-langu = 'D'.
    yit_infobase_a-utyp  = '02'.
    yit_infobase_a-inum  = t_trans-inum.
    yit_infobase_a-ident = yit_trai-ident.
    clear yit_infobase_a-link_utyp.
    clear yit_infobase_a-link_inum.
    if yit_trai-link <> space.
      read table t_trans with key yit_trai-link.
      check sy-subrc is initial.
      yit_infobase_a-link_utyp = '01'.
      yit_infobase_a-link_inum = t_trans-inum.
    endif.
    insert yit_infobase_a.
    if yit_trai-ouser <> space and yit_trai-oclnt <> space.
      clear yit_infobase_r-oname.
      perform user_fullname_read(SAPLYIUS) using    yit_trai-oclnt
                                                    yit_trai-ouser
                                           changing yit_infobase_r-oname
.     if sy-subrc is initial.
        yit_infobase_r-UTYP   = '02'.
        yit_infobase_r-INUM   = t_trans-inum.
        yit_infobase_r-rnum   = '001'.
        yit_infobase_r-ONAME  = yit_infobase_r-oname.
        yit_infobase_r-OUSER  = yit_trai-ouser.
        yit_infobase_r-OCLNT  = yit_trai-oclnt.
        insert yit_infobase_r.
      endif.
    endif.
   endif.
  yit_infobase_l-langu   = yit_trai-langu.
  yit_infobase_l-UTYP    = '02'.
  yit_infobase_l-INUM    = t_trans-inum.
  yit_infobase_l-titel   = yit_trai-titel.
  insert yit_infobase_l.
* A.daten

  loc_ident = yit_infobase_a-ident.
  perform adaten using '02'
                       yit_infobase_a-inum
                       'T'
                       loc_ident.
endselect.

*
*
form adaten using p_utyp  like yit_infobase_a-utyp
                  p_inum  like yit_infobase_a-inum
                  p_utype like yit_r1acc-utype
                  p_ident like YIT_R1ACC-ident.

data: begin of tname,
                 p1(06) value 'YIT_R1',
                 p2(03),
      end   of tname.
  select * from yit_datatypes   where datyp <> ' '.
    clear YIT_INFOBASE_xD.
    yit_infobase_xd-utyp   = p_utyp.
    YIT_INFOBASE_xD-inum   = p_inum.
    YIT_INFOBASE_xD-datyp  = yit_datatypes-datyp.
    tname-p2 = yit_datatypes-datyp.
    select * from (tname)
      into corresponding fields of yit_infobase_xd
      where utype = p_utype
      and   ident = p_ident.
      if YIT_INFOBASE_xD-datyp = 'PRO'
      or YIT_INFOBASE_xD-datyp = 'STP'.
        YIT_INFOBASE_xD-KEY_ADD2 = YIT_INFOBASE_xD-key_ext2.
        clear YIT_INFOBASE_xD-key_ext2.
      endif.
      if YIT_INFOBASE_xD-datyp <> 'BOM'.
        insert yit_infobase_xd.
      else.
        data loc_mast like mast.
        select * from mast client specified into loc_mast
                           where mandt = YIT_INFOBASE_xD-key_ext1
                           and  werks =  YIT_INFOBASE_xD-key_ext2
                           and  matnr =   YIT_INFOBASE_xD-key_ext3.
          yit_infobase_xd-KEY_EXT4 = loc_mast-stlnr.
          yit_infobase_xd-KEY_int1 = loc_mast-STLAN.
          yit_infobase_xd-KEY_int3 = loc_mast-STLAL.
          yit_infobase_xd-KEY_add2 = loc_mast-STLAL.
          insert yit_infobase_xd.
        endselect.
      endif.
    endselect.
  endselect.
  clear YIT_INFOBASE_xc.
  yit_infobase_xc-utyp   = p_utyp.
  YIT_INFOBASE_xc-inum   = p_inum.
  tname-p2 = 'CAT'.
  select * from (tname)
    into corresponding fields of yit_infobase_xc
                        where utype = p_utype
                        and   ident = p_ident.
     insert yit_infobase_xc.
  endselect.

endform.
