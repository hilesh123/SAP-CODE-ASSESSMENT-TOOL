*&---------------------------------------------------------------------*
*& Report  Z_CLONE_PERNR
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT Y_CLONE_PERNR.

tables: t582a,                         "Infotypen
        t000,                          "Mandanten
        t52b5,                         "Cluster PCLx
        pcl1,                                               "PCL1
        pcl2,                                               "PCL2
        pa0003,
        pa0002,
        pa0105.                        "Pernr-Check

parameters: "p_mndt like t000-mandt default sy-mandt obligatory,
            p_src  like pernr-pernr matchcode object prem obligatory,
            p_dest like pernr-pernr matchcode object prem obligatory,
            p_vor  like p0002-vorna,                      "CHB 31/05/02
            p_name like p0002-nachn,                      "CHB 31/05/02
            p_perid like p0002-perid,
            rad1 RADIOBUTTON GROUP r1,
            rad2 RADIOBUTTON GROUP r1 DEFAULT 'X',
            P_user TYPE p0105-USRID,
            p_pcl1 as checkbox default space,
            p_pcl2 as checkbox default space,
            p_bav  as checkbox default space,
            p_deuv as checkbox default space,
            p_info as checkbox default space,
            p_pfd  as checkbox default space.             "CHB 31/05/02

data:p_mndt TYPE t000-mandt.
p_mndt = sy-mandt.

data: begin of infotype occurs 5.
data: mandt like t000-mandt.
        include structure pakey.
        include structure pshd1.
data: data1 like prelp-data1,
      data2 like prelp-data2,
      data3 like prelp-data3,
      data4 like prelp-data4,
      data5 like prelp-data5,
      data6 like prelp-data6.
data: end of infotype.

data: begin of infty occurs 10,
        dbname(6) type c,
      end of infty.

data: inft_cnt type i value 0,
      clst_cnt type i value 0.

data:lv_plans TYPE objid,
     lt_1001 TYPE TABLE OF p1001,
     ls_1001 TYPE p1001.

  DATA: BEGIN OF output_tab OCCURS 0.
        INCLUDE STRUCTURE wplog.
DATA:   remrk(50),
      END OF output_tab.
*----------------------------------------------------------------------*
* initialization                                                       *
*----------------------------------------------------------------------*
initialization.
  get parameter id 'PER' field p_src.

*----------------------------------------------------------------------*
* at selection-screen                                                  *
*----------------------------------------------------------------------*
*at selection-screen on p_mndt.
*  select single * from t000 where mandt eq p_mndt.
*  if sy-subrc ne 0.
*    message e016(rp) with 'Client' p_mndt 'does not exist'. "#EC NOTEXT
*    stop.
*  endif.

at selection-screen on p_dest.
  select * from pa0003 where pernr eq p_dest.
    exit.
  endselect.
  if sy-subrc eq 0.
    message e016(rp) with 'Dest. employee'                  "#EC NOTEXT
                     p_dest 'already exists'.               "#EC NOTEXT
    stop.
  endif.




at selection-screen on p_src.
  if p_mndt is initial.
    p_mndt = sy-mandt.
  endif.
  select * from pa0003 client specified where mandt eq p_mndt
                                          and pernr eq p_src.
    exit.
  endselect.
  if sy-subrc ne 0.
    message e016(rp) with 'Source employee' p_src
                          'does not exist on' p_mndt.
    stop.
  endif.


at selection-screen on p_perid.
  select * from pa0002 where perid eq p_perid.
    exit.
  endselect.
  if sy-subrc eq 0.
    message e001(5U).

     stop.
  endif.


at selection-screen on p_user.
  select * from pa0105 where subty = '0001' AND endda = '99991231'
     and USRID = p_user.
     exit.
  endselect.
  if sy-subrc eq 0.
    message e900(RP) with  p_user 'Person' PA0105-PERNR.                  "#EC NOTEXT

     stop.
  endif.

*----------------------------------------------------------------------*
* start of selection                                                   *
*----------------------------------------------------------------------*
start-of-selection.
  perform get_inftys.
  perform copy_inftys.
  PERFORM copy_position.
  PERFORM create_rel.
  PERFORM create_cats.
  if p_pcl1 ne space.
    perform copy_pcl1.
  endif.
  if p_pcl2 ne space.
    perform copy_pcl2.
    perform copy_ldb_tabs.
  endif.
  if p_bav ne space.
    perform copy_bav.
  endif.
  if p_deuv ne space.
    perform copy_deuv.
  endif.
  if not p_pfd is initial.                                "CHB 31/05/02
    perform copy_pfd.                                     "CHB 31/05/02
  endif.                                                  "CHB 31/05/02

* Create new central person                               "CHB 12/05/03
  submit rpu46cx_central_person_online                                "
*         WITH as_xpra  EQ ' '                                         "
         with mandt    eq p_mndt                                    "
         with plow     eq p_dest                                      "
*         WITH phigh    EQ '83000120'                                  "
         and return.


perform change_p0003.
*----------------------------------------------------------------------*
* end of selection                                                   *
*----------------------------------------------------------------------*
end-of-selection.
*  MESSAGE i016(rp) WITH inft_cnt 'Infotype records and'     "#EC NOTEXT
*                        clst_cnt 'cluster entries copied'.  "#EC NOTEXT


*&---------------------------------------------------------------------*
*&      Form  GET_INFTYS
*&---------------------------------------------------------------------*
*       creates lists of local infotypes to be filled
*----------------------------------------------------------------------*
*  <--  INFTY
*----------------------------------------------------------------------*
form get_inftys.
  data: dbname(6) type c.

  if not p_info is initial.
    call function 'SAPGUI_PROGRESS_INDICATOR'
      exporting
        text = 'Getting list of infotypes'.                 "#EC NOTEXT
  endif.
  select * from t582a.
    dbname = 'Pynnnn'.                                      "#EC NOTEXT
    if t582a-dbidn = 'A' or t582a-dbidn = 'B'.
      dbname+1(1) = t582a-dbidn.
      dbname+2 = t582a-infty.
    elseif t582a-dbidn = 'AB'.
      dbname+1(1) = 'A'.
      dbname+2 = t582a-infty.
    elseif t582a-dbidn is initial.
      dbname+1(1) = 'A'.
      dbname+2 = t582a-infty.
    endif.
    check dbname ne 'Pynnnn'.
    call function 'INTERN_DD_CHECK_EXIST'
      exporting
        objname            = dbname
        objtype            = 'T'
        err_message        = ' '
        objstate           = 'A'
        exists             = 'X'
      exceptions
        object_not_found   = 01
        other_object_class = 02.
    if sy-subrc eq 0.
*---- nur physisch existierende Infotypen
      clear infty.
      infty-dbname = dbname.
      append infty.
    endif.
  endselect.
endform.                    "get_inftys


*&---------------------------------------------------------------------*
*&      Form  COPY_INFTYS
*&---------------------------------------------------------------------*
*       gets infotypes from src and copies to dest
*----------------------------------------------------------------------*
*  -->  INFTY
*----------------------------------------------------------------------*
form copy_inftys.
  data: txt(80).

  loop at infty.
    if not p_info is initial.
      clear txt.
      concatenate 'Trying infotype' infty-dbname+2          "#EC NOTEXT
                  into txt separated by space.              "#EC NOTEXT
      call function 'SAPGUI_PROGRESS_INDICATOR'
        exporting
          text = txt.
    endif.
    refresh infotype. clear infotype.
    data:                                                         "CHBUC
      infotype type ref to data.                                  "CHBUC
    field-symbols:                                                "CHBUC
      <infotype> type any,                                        "CHBUC
      <value>    type any.                                        "CHBUC
    create data infotype type (infty-dbname).                     "CHBUC
    assign infotype->* to <infotype>.                             "CHBUC
*   SELECT * INTO infotype FROM (infty-dbname) CLIENT SPECIFIED   "CHBUC
    select * into <infotype> from (infty-dbname) client specified
                             where mandt eq p_mndt
                               and pernr eq p_src.
*     infotype-pernr = p_dest.                                    "CHBUC
*     infotype-aedtm = sy-datum.                                 "CHBUC
*     infotype-uname = sy-uname.                                  "CHBUC
      assign component 'PERNR' of structure <infotype> to <value>."CHBUC
      <value> = p_dest.                                           "CHBUC
      assign component 'AEDTM' of structure <infotype> to <value>."CHBUC
      <value> = sy-datum.                                         "CHBUC
      assign component 'UNAME' of structure <infotype> to <value>."CHBUC
      <value> = sy-uname.                                         "CHBUC
*---- clear 'accounted to' date if PCLx not copied
      if infty-dbname eq 'PA0003'.
        perform set_init_calc_state changing <infotype>.
      endif.
*---- add '-Klon' to lastname
      if infty-dbname eq 'PA0001'.                        "CHB 31/05/02
        perform set_extended_name changing <infotype>.    "CHB 31/05/02
*        PERFORM copy_Position changing <infotype>.
      endif.                                              "CHB 31/05/02
      if infty-dbname eq 'PA0002'.
        perform set_name changing <infotype>.
      endif.

       if infty-dbname eq 'PA0105'." and <infotype>-subty = '0001'.
        perform set_userid changing <infotype>.
      endif.

      insert into (infty-dbname) values <infotype>.
      add 1 to inft_cnt.
      if not p_info is initial.
        clear txt.
        concatenate 'Copying infotype'                      "#EC NOTEXT
                    infty-dbname+2 'from' p_src 'to' p_dest "#EC NOTEXT
                    into txt separated by space.            "#EC NOTEXT
        do 9 times.
          call function 'SAPGUI_PROGRESS_INDICATOR'
            exporting
              text = txt.
        enddo.
      endif.
    endselect.
  endloop.
endform.                               " COPY_INFTYS

*&---------------------------------------------------------------------*
*&      Form  COPY_PCL1
*&---------------------------------------------------------------------*
*       copy payroll data (PCL 1)
*----------------------------------------------------------------------*
form copy_pcl1.
  data: txt(80).
  data: srtf like pcl2-srtfd.
  data: rlid like pcl2-relid.

  select * from t52b5 where potyp = 'CLST'
                        and pattr = 'PDP'
                        and pwert = '1'.
    check t52b5-ponam+0(2) eq 'C1'.

    rlid = t52b5-ponam+2(2).
    if not p_info is initial.
      clear txt.
      concatenate 'Trying Cluster' rlid                     "#EC NOTEXT
                  into txt separated by space.              "#EC NOTEXT
      call function 'SAPGUI_PROGRESS_INDICATOR'
        exporting
          text = txt.
    endif.
    concatenate p_src '%' into srtf.
    select * from pcl1 client specified
                       where client eq p_mndt
                       and   relid eq rlid
                       and   srtfd like srtf
                       order by primary key.
      if pcl1-srtfd(8) gt p_src.                          "#EC PORTABLE
        exit.
      endif.
      check pcl1-srtfd(8) eq p_src.
      if not p_info is initial.
        clear txt.
        concatenate 'Copying Cluster' rlid                  "#EC NOTEXT
                    into txt separated by space.            "#EC NOTEXT
        do 9 times.
          call function 'SAPGUI_PROGRESS_INDICATOR'
            exporting
              text = txt.
        enddo.
      endif.
      pcl1-client = sy-mandt.
      pcl1-srtfd(8) = p_dest.
      pcl1-aedtm = sy-datum.
      pcl1-uname = sy-uname.
      pcl1-pgmid = sy-repid.
      insert pcl1.
      add 1 to clst_cnt.
    endselect.
  endselect.


endform.                                                    " COPY_PCL1

*&---------------------------------------------------------------------*
*&      Form  COPY_PCL2
*&---------------------------------------------------------------------*
*       copy payroll data (PCL 2)
*----------------------------------------------------------------------*
form copy_pcl2.
  data: txt(80).
  data: srtf like pcl2-srtfd.
  data: rlid like pcl2-relid.

  select * from t52b5 where potyp = 'CLST'
                        and pattr = 'PDP'
                        and pwert = '1'.
    check t52b5-ponam+0(2) eq 'C2'.
    rlid = t52b5-ponam+2(2).
    if not p_info is initial.
      clear txt.
      concatenate 'Trying Cluster' rlid into txt separated by space.
      call function 'SAPGUI_PROGRESS_INDICATOR'
        exporting
          text = txt.
    endif.
    concatenate p_src '%' into srtf.
    select * from pcl2 client specified
                       where client eq p_mndt
                       and   relid eq rlid
                       and   srtfd like srtf
                       order by primary key.
      if pcl2-srtfd(8) gt p_src.                          "#EC PORTABLE
        exit.
      endif.
      check pcl2-srtfd(8) eq p_src.
      if not p_info is initial.
        clear txt.
        concatenate 'Copying Cluster' rlid into txt separated by space.
        do 9 times.
          call function 'SAPGUI_PROGRESS_INDICATOR'
            exporting
              text = txt.
        enddo.
      endif.
      pcl2-client = sy-mandt.
      pcl2-srtfd(8) = p_dest.
      pcl2-aedtm = sy-datum.
      pcl2-uname = sy-uname.
      pcl2-pgmid = sy-repid.
      insert pcl2.
      add 1 to clst_cnt.
    endselect.
  endselect.
endform.                                                    " COPY_PCL2

*&---------------------------------------------------------------------*
*&      Form  SET_NAME
*&---------------------------------------------------------------------*
*       add '-Klon' to lastname
*----------------------------------------------------------------------*
form set_name changing it type pa0002.                            "CHBUC
  data: dfies type dfies occurs 10 with header line.
  data: name like p0002-nachn.
  data: ofs type i, len type i.

  call function 'DDIF_NAMETAB_GET'
    exporting
      tabname   = 'PS0002'
    tables
      dfies_tab = dfies
    exceptions
      not_found = 1
      others    = 2.
  check sy-subrc eq 0.
  loop at dfies where fieldname eq 'NACHN'. exit. endloop.
  check sy-subrc eq 0.
  ofs = dfies-offset.
  len = dfies-leng.
  if p_name is initial.                                   "CHB 31/05/02
*    name = it-data1+ofs(len).                                    "CHBUC
*    CONCATENATE name '-Klon' INTO name.               "EC_NOTEXT "CHBUC
*    it-data1+ofs(len) = name.                                    "CHBUC
    name = it-nachn.                                              "CHBUC
    concatenate name '-Klon' into it-nachn.                       "CHBUC
  else.                                                   "CHB 31/05/02
*    it-data1+ofs(len) = p_name.                                " "CHBUC
*    LOOP AT dfies WHERE fieldname EQ 'VORNA'. EXIT. ENDLOOP.   " "CHBUC
*    CHECK sy-subrc EQ 0.                                       " "CHBUC
*    ofs = dfies-offset.                                        " "CHBUC
*    len = dfies-leng.                                          " "CHBUC
*    it-data1+ofs(len) = p_vor.                                 " "CHBUC
    it-nachn = p_name.                                            "CHBUC
    it-vorna = p_vor.
    it-PERID = p_perid.
    it-NCHMC = p_name.
    it-VNAMC = p_vor.
                                       "CHBUC
   IF rad1 IS NOT INITIAL.
     it-anred = '4'.
     it-gesch = '2'.

    ELSE.

     it-anred = '1'.
     it-gesch = '1'.

   ENDIF.
  endif.                                                  "CHB 31/05/02
endform.                               " SET_NAME

*&---------------------------------------------------------------------*
*&      Form  SET_EXTENDED_NAME
*&---------------------------------------------------------------------*
*       Move new name to p0001-ename
*       New with CHB 31/05/02
*----------------------------------------------------------------------*
form set_extended_name changing it type pa0001.                   "CHBUC
  data: dfies type dfies occurs 10 with header line.
  data: name like p0001-ename.
  data: ofs type i, len type i.

  call function 'DDIF_NAMETAB_GET'
    exporting
      tabname   = 'PS0001'
    tables
      dfies_tab = dfies
    exceptions
      not_found = 1
      others    = 2.
  check sy-subrc eq 0.
  loop at dfies where fieldname eq 'ENAME'. exit. endloop.
  check sy-subrc eq 0.
  ofs = dfies-offset.
  len = dfies-leng.
  if not p_name is initial.
    concatenate p_name p_vor into name separated by space.
*   it-data1+ofs(len) = name.                                     "CHBUC
    it-ename = name.                                              "CHBUC
  endif.








if it-endda = '99991231'.

 lv_plans = it-plans.
*DATA:wa_res_tab TYPE output_tab.

*



ENDIF.
IF sy-subrc = 0.

ENDIF.


endform.                             "SET_EXTENDED_NAME

*&---------------------------------------------------------------------*
*&      Form  SET_INIT_CALC_STATE
*&---------------------------------------------------------------------*
*       clears 'accounted to' date in IT0003 if never accounted
*----------------------------------------------------------------------*
form set_init_calc_state changing it type pa0003.                 "CHBUC
  data: dfies type dfies occurs 10 with header line.
  data: datum like pa0003-abrdt.
  data: ofs type i, len type i.

  check p_pcl1 is initial and p_pcl2 is initial.
  call function 'DDIF_NAMETAB_GET'
    exporting
      tabname   = 'PS0003'
    tables
      dfies_tab = dfies
    exceptions
      not_found = 1
      others    = 2.
  check sy-subrc eq 0.
  loop at dfies where fieldname eq 'ABRDT'. exit. endloop.
  check sy-subrc eq 0.
  ofs = dfies-offset.
  len = dfies-leng.
  clear datum.
* it-data1+ofs(len) = datum.

 CLEAR: it-RRDAT, it-RCBON.
                                       "CHBUC
  it-abrdt = datum.                                               "CHBUC
  call function 'HR_DELETE_MATCHCODE_W'
    exporting
      imp_pernr = p_dest.
endform.                               " SET_INIT_CALC_STATE

*&---------------------------------------------------------------------*
*&      Form  COPY_BAV
*&---------------------------------------------------------------------*
*       copies BAV tables (corp. pension plans germany)
*----------------------------------------------------------------------*
form copy_bav.
  tables: p01cabr, p01cad, p01cbe, p01cbf, p01cbt, p01ccv, p01cee,
          p01cef,  p01cgp, p01cix, p01cka, p01crp, p01csl, p01cso,
          p01cst,  p01cua, p01cvd, p01cvh.
  perform copy_tab using 'P01CABR' changing clst_cnt.
  perform copy_tab using 'P01CAD'  changing clst_cnt.
  perform copy_tab using 'P01CBE'  changing clst_cnt.
  perform copy_tab using 'P01CBF'  changing clst_cnt.
  perform copy_tab using 'P01CBT'  changing clst_cnt.
  perform copy_tab using 'P01CCV'  changing clst_cnt.
  perform copy_tab using 'P01CEE'  changing clst_cnt.
  perform copy_tab using 'P01CEF'  changing clst_cnt.
  perform copy_tab using 'P01CGP'  changing clst_cnt.
  perform copy_tab using 'P01CIX'  changing clst_cnt.
  perform copy_tab using 'P01CKA'  changing clst_cnt.
  perform copy_tab using 'P01CRP'  changing clst_cnt.
  perform copy_tab using 'P01CSL'  changing clst_cnt.
  perform copy_tab using 'P01CSO'  changing clst_cnt.
  perform copy_tab using 'P01CST'  changing clst_cnt.
  perform copy_tab using 'P01CUA'  changing clst_cnt.
  perform copy_tab using 'P01CVD'  changing clst_cnt.
  perform copy_tab using 'P01CVH'  changing clst_cnt.
endform.                    " COPY_BAV

*&---------------------------------------------------------------------*
*&      Form  COPY_DEUV
*&---------------------------------------------------------------------*
*       copies DE V tables (social insurance germany)
*----------------------------------------------------------------------*
form copy_deuv.
  tables: pd3dban, pd3dbeu, pd3dbgb, pd3dbks, pd3dbme, pd3dbna, pd3dbso,
          pd3dbsv, pd3dsap, pd3dsme, pd3flag.
  perform copy_tab using 'PD3DBAN' changing clst_cnt.
  perform copy_tab using 'PD3DBEU' changing clst_cnt.
  perform copy_tab using 'PD3DBGB' changing clst_cnt.
  perform copy_tab using 'PD3DBKS' changing clst_cnt.
  perform copy_tab using 'PD3DBME' changing clst_cnt.
  perform copy_tab using 'PD3DBNA' changing clst_cnt.
  perform copy_tab using 'PD3DBSO' changing clst_cnt.
  perform copy_tab using 'PD3DBSV' changing clst_cnt.
  perform copy_tab using 'PD3DSAP' changing clst_cnt.
  perform copy_tab using 'PD3DSME' changing clst_cnt.
  perform copy_tab using 'PD3FLAG' changing clst_cnt.
endform.                    " COPY_DEUV

*&---------------------------------------------------------------------*
*&      Form  copy_ldb_tabs
*&---------------------------------------------------------------------*
*       copies tables of ldb for payresults
*----------------------------------------------------------------------*
form copy_ldb_tabs.
  tables: hrpy_rgdir, hrpy_wpbp.
  perform copy_tab using 'HRPY_RGDIR' changing clst_cnt.
  perform copy_tab using 'HRPY_WPBP'  changing clst_cnt.
endform.                    " copy_ldb_tabs

*&---------------------------------------------------------------------*
*&      Form  COPY_TAB
*&---------------------------------------------------------------------*
*       copies table with key fields mandt and pernr
*----------------------------------------------------------------------*
form copy_tab using value(tab) like dfies-tabname changing cnt type i.
  field-symbols: <wa>, <pernr>.
  data txt(80).

  concatenate 'Trying' tab into txt separated by space.
  if not p_info is initial.
    call function 'SAPGUI_PROGRESS_INDICATOR'
      exporting
        text = txt.
  endif.
  assign (tab) to <wa>.
  select * into <wa> from (tab) client specified
           where mandt eq p_mndt and pernr eq p_src.
    if not p_info is initial.
      clear txt.
      concatenate 'Copying' tab into txt separated by space.
      do 9 times.
        call function 'SAPGUI_PROGRESS_INDICATOR'
          exporting
            text = txt.
      enddo.
    endif.
    assign component 'PERNR' of structure <wa> to <pernr>.
    <pernr> = p_dest.
    insert into (tab) values <wa>.
    add 1 to cnt.
  endselect.
endform.                    " COPY_TAB

*&---------------------------------------------------------------------*
*&      Form  copy_pfd
*&---------------------------------------------------------------------*
*       Copy pension fund data
*       New with CHB 31/05/02
*----------------------------------------------------------------------*
form copy_pfd.
  data:
    i5cpz type table of t5cpz,
    w5cpz type          t5cpz,
    w5cpk type          t5cpk,
    i5cpb type table of t5cpb,
    w5cpb type          t5cpb,
    quant like          inri-quantity,
    rcode like          inri-returncode,
    konnr type          t5cpk-konnr.

  select * from t5cpz client specified
                      into table i5cpz
                      where mandt eq p_mndt
                        and pernr eq p_src.
  loop at i5cpz into w5cpz.
    select single * from t5cpk client specified
                               into w5cpk
                               where mandt eq p_mndt
                                 and konnr eq w5cpz-konnr.
    check sy-subrc eq 0.

    call function 'NUMBER_GET_NEXT'
      exporting
        nr_range_nr             = '01'
        object                  = 'HRCHPKONTO'
        quantity                = '1'
      importing
        number                  = konnr
        quantity                = quant
        returncode              = rcode
      exceptions
        interval_not_found      = 1
        number_range_not_intern = 2
        object_not_found        = 3
        quantity_is_0           = 4
        quantity_is_not_1       = 5
        interval_overflow       = 6
        others                  = 7.
    check sy-subrc eq 0.

    select * from t5cpb client specified
                        into table i5cpb
                        where mandt eq p_mndt
                          and konnr eq w5cpz-konnr.
    loop at i5cpb into w5cpb.
      w5cpb-mandt = sy-mandt.
      w5cpb-konnr = konnr.
      modify i5cpb from w5cpb.
    endloop.
    if sy-subrc eq 0.
      insert t5cpb from table i5cpb accepting duplicate keys.
    endif.
    w5cpz-mandt = sy-mandt.
    w5cpz-konnr = konnr.
    w5cpz-pernr = p_dest.
    w5cpk-mandt = sy-mandt.
    w5cpk-konnr = konnr.
    insert into t5cpk values w5cpk.
    insert into t5cpz values w5cpz.

    modify i5cpz from w5cpz.
  endloop.

endform.                    " copy_pfd
*&---------------------------------------------------------------------*
*&      Form  SET_USERID
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_<INFOTYPE>  text
*----------------------------------------------------------------------*
FORM SET_USERID  CHANGING it type pa0105.

 data: dfies type dfies occurs 10 with header line.
  data: name like p0001-ename.
  data: ofs type i, len type i.

  call function 'DDIF_NAMETAB_GET'
    exporting
      tabname   = 'PS0105'
    tables
      dfies_tab = dfies
    exceptions
      not_found = 1
      others    = 2.
  check sy-subrc eq 0.
  loop at dfies where fieldname eq 'USRID'. exit. endloop.
  check sy-subrc eq 0.
  ofs = dfies-offset.
  len = dfies-leng.
  if not p_user is initial and it-subty = '0001'.
                                       "CHBUC
    it-usrid = P_user.                                              "CHBUC
  endif.

ENDFORM.                    " SET_USERID
*&---------------------------------------------------------------------*
*&      Form  COPY_POSITION
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_<INFOTYPE>  text
*----------------------------------------------------------------------*
*FORM COPY_POSITION  CHANGING it type pa0001.



*DATA: BEGIN OF output_tab OCCURS 0.
*        INCLUDE STRUCTURE wplog.
*DATA:   remrk(50),
*      END OF output_tab.
*
**DATA:wa_res_tab TYPE output_tab.
*
*  SUBMIT RHCOPY00 WITH pchplvar = '01'
*                    WITH pchotype = 'S'
*                    WITH pchobjid = it-plans
***                     WITH pchobeg  EQ pc-obeg                          "R3YCL
**          WITH pchoend  EQ pc-oend                          "R3YCL
**          WITH pchostat EQ pchostat                         "R3YCL
**          WITH pchbegda EQ pc-begda                         "R3YCL
**          WITH pchendda EQ pc-endda                         "R3YCL
**          WITH pchistat EQ pchistat.
*                    EXPORTING LIST TO MEMORY AND RETURN.
*
* IMPORT output_tab-objid FROM MEMORY ID 'MEM'.
*
*IF sy-subrc = 0.
*
*ENDIF.


*ENDFORM.                    " COPY_POSITION
                 " RETRIEVE_LIST_FROM_MEMORY
*&---------------------------------------------------------------------*
*&      Form  COPY_POSITION
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM COPY_POSITION .

SUBMIT ZRHCOPY00 WITH pchplvar = '01'
                    WITH pchotype = 'S'
                    WITH pchobjid = '50012014'"lv_plans
                     WITH relco = ' '
                    WITH anzeige = 'X'
                    WITH test = ' '
                    EXPORTING LIST TO MEMORY AND RETURN.


IMPORT output_tab FROM MEMORY ID 'MEM'.


READ TABLE output_tab WITH KEY otype = 'S'.

*LOOP AT output_tab.
move output_tab-objid to lv_plans.

*ENDLOOP.



ENDFORM.                    " COPY_POSITION
*&---------------------------------------------------------------------*
*&      Form  CREATE_REL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CREATE_REL .

DATA: lv_object TYPE PPENQ-OBJID,
      lv_lock_user TYPE syuname.

  select * from hrp1001 INTO CORRESPONDING FIELDS OF TABLE lt_1001 WHERE otype = 'S'
                             AND objid = '50012014'
                             AND plvar = '01'
                             AND endda = '99991231'.

     lv_object = lv_plans.



LOOP AT lt_1001 INTO ls_1001.

  WAIT UP TO 5 SECONDS.

IF ls_1001-relat EQ '008'.
  ls_1001-VARYF+2(8) = p_dest.
 ls_1001-sobid = p_dest.

ENDIF.


CALL FUNCTION 'HR_ENQUEUE_OBJECT'
  EXPORTING
    PLVAR                  = '01'
    OTYPE                  = 'S'
    OBJID                  = lv_object
*   ENQUEUE_ONCE           = ' '
*   ENQ_SCOPE              = '2'
*   ENQ_WAIT               = ' '
*   ENQ_COLLECT            = ' '
 IMPORTING
   LOCK_USER              = lv_lock_user
 EXCEPTIONS
   ENQUEUE_FAILED         = 1
   OBJID_IS_INITIAL       = 2
   ILLEGAL_OTYPE          = 3
   INTERNAL_ERROR         = 4
   OTHERS                 = 5
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.


CALL FUNCTION 'RH_RELATION_MAINTAIN'
    EXPORTING
      ACT_FCODE                 = 'INSE'
      ACT_PLVAR                 = '01'
      ACT_OTYPE                 = 'S'
      ACT_OBJID                 = lv_plans
*     ACT_ISTAT                 = 1
      ACT_RSIGN                 = ls_1001-rsign
      ACT_RELAT                 = ls_1001-relat
      ACT_SCLAS                 = ls_1001-sclas
      ACT_SOBID                 = ls_1001-sobid
     ACT_BEGDA                 = ls_1001-begda
     ACT_ENDDA                 = ls_1001-endda

   EXCEPTIONS
     MAINTAINANCE_FAILED       = 1
     OTHERS                    = 2
            .
  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.

CALL FUNCTION 'HR_DEQUEUE_OBJECT'
  EXPORTING
    PLVAR                  = '01'
    OTYPE                  = 'S'
    OBJID                  = lv_object
*   DEQUEUE_ONCE           = ' '
 EXCEPTIONS
   ILLEGAL_OTYPE          = 1
   OBJID_IS_INITIAL       = 2
   INTERNAL_ERROR         = 3
   OTHERS                 = 4
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.



ENDLOOP.



ENDFORM.                    " CREATE_REL
*&---------------------------------------------------------------------*
*&      Form  CHANGE_P0003
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CHANGE_P0003 .

data:it TYPE TABLE OF p0003,
      wa LIKE LINE OF it,
      ls_record TYPE BAPIRETURN1,
      ls_key TYPE BAPIPAKEY.


CALL FUNCTION 'HR_READ_INFOTYPE'
  EXPORTING
*   TCLAS                 = 'A'
    PERNR                 = p_dest
    INFTY                 = '0003'
   BEGDA                 = sy-datum "'18000101'
   ENDDA                 = sy-datum "'99991231'
*   BYPASS_BUFFER         = ' '
*   LEGACY_MODE           = ' '
* IMPORTING
*   SUBRC                 =
  TABLES
    INFTY_TAB             = it
 EXCEPTIONS
   INFTY_NOT_FOUND       = 1
   OTHERS                = 2
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.



READ TABLE it into wa INDEX 1.

CALL FUNCTION 'BAPI_EMPLOYEE_ENQUEUE'
  EXPORTING
    NUMBER        = wa-pernr
* IMPORTING
*   RETURN        =
          .

wa-RRDAT = ' '.
wa-RCBON = ' '.

CALL FUNCTION 'HR_CONTROL_INFTY_OPERATION'
  EXPORTING
    INFTY                  = '0003'
    NUMBER                 = wa-pernr
*   SUBTYPE                =
*   OBJECTID               =
*   LOCKINDICATOR          =
   VALIDITYEND            = wa-endda
   VALIDITYBEGIN          = wa-begda
*   RECORDNUMBER           =
    RECORD                 = wa
    OPERATION              = 'MOD'
   TCLAS                  = 'A'
*   DIALOG_MODE            = '0'
*   NOCOMMIT               =
*   VIEW_IDENTIFIER        =
*   SECONDARY_RECORD       =
 IMPORTING
   RETURN                 = ls_record
   KEY                    = ls_key
*   MASTERDATA_BL          =
          .



CALL FUNCTION 'BAPI_EMPLOYEE_DEQUEUE'
  EXPORTING
    NUMBER        = wa-pernr
* IMPORTING
*   RETURN        =
          .





ENDFORM.                    " CHANGE_P0003
*&---------------------------------------------------------------------*
*&      Form  CREATE_CATS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CREATE_CATS .

 DATA: tl_recin TYPE STANDARD TABLE OF bapicats1,
      wl_recin TYPE bapicats1,
      wl_bapicats1 TYPE bapicats1,
      lv_date TYPE catsdb-WORKDATE,
      lv_edate TYPE SY-DATUM,
      tl_message TYPE STANDARD TABLE OF bapiret2,
       count TYPE I.


   DATA : gt_pernr TYPE TABLE OF pdpnr,
         wa_pernr TYPE pdpnr,
         gt_pdpsp TYPE TABLE OF pdpsp,
         wa_pdpsp TYPE pdpsp,
         gt_psp TYPE TABLE OF pdsppsp.

             MOVE p_dest TO wa_pernr-pernr.
            MOVE space TO wa_pernr-error.
            APPEND wa_pernr TO gt_pernr.

lv_edate = ( sy-datum - 7 ).
  lv_date = sy-datum - 1.
CALL FUNCTION 'HR_PERSON_READ_WORK_SCHEDULE'
              EXPORTING
                begin_date = lv_edate
                end_date   = lv_date
              TABLES
                pernr_tab  = gt_pernr
                psp        = gt_pdpsp
                day_psp    = gt_psp.




SORT gt_pdpsp descending by datum.
count = 0.

LOOP AT gt_pdpsp INTO wa_pdpsp.

IF wa_pdpsp-tprog EQ 'FREE' or wa_pdpsp-ftkla eq 1.

 ELSE.
  wl_bapicats1-employeenumber = p_dest.
  wl_bapicats1-workdate = wa_pdpsp-datum.
  wl_bapicats1-catshours = '8.00'.
  wl_bapicats1-abs_att_type = '0800'.
  APPEND wl_bapicats1 TO tl_recin.
  count = count + 1.
IF count = 3.
  EXIT.
ENDIF.

ENDIF.

clear wa_pdpsp.

ENDLOOP.





CALL FUNCTION 'BAPI_CATIMESHEETMGR_INSERT'
 EXPORTING
   PROFILE                = 'FIORI'
*   TESTRUN                =
*   RELEASE_DATA           =
*   AGENT                  =
*   TEXT_FORMAT_IMP        = 'ITF'
  TABLES
    CATSRECORDS_IN         = tl_recin
*   EXTENSIONIN            =
*   CATSRECORDS_OUT        =
*   EXTENSIONOUT           =
*   WORKFLOW_TEXT          =
    RETURN                 = tl_message
*   LONGTEXT               =
*   SA_EXTENSION_IN        =
*   SA_EXTENSION_OUT       =
          .






ENDFORM.                    " CREATE_CATS
