REPORT ZDS400_TOOLS_RFC .

parameter: dest     like  RFCDES-RFCDEST default 'NONE'.
parameter: no_rows  type  i              default  '100'.

data:
  gt_dd02l  like  dd02l  occurs 0,
  gt_dd03l  like  dd03l  occurs 0.


data:
  rfcsi     like rfcsi,
  text0(8)  type c value '  lines=',
  text1(27) type c value ' Local item  process:  t=',
  text2(27) type c value ' Local array process:  t=',
  text3(27) type c value ' sRFC  item  process:  t=',
  text4(27) type c value ' sRFC  array process:  t=',
  start type i,
  stop  type i,
  tt    type i,
  xx    type i.


translate dest to upper case.
*Inqueue behaves different if destination space or NONE is used.
if dest = 'NONE' or dest = space.
  CALL FUNCTION 'RFC_SYSTEM_INFO'
   IMPORTING
     RFCSI_EXPORT             = RFCSI
*       RFC_LOGIN_COMPLETE       =
*       DIALOG_USER_TYPE         =
*       CURRENT_RESOURCES        =
*       MAXIMAL_RESOURCES        =
*       RECOMMENDED_DELAY        =
            .
  dest = RFCSI-rfcdest.
endif.



define br.
  if break = 'X'.
    break-point.
  endif.
end-of-definition.
*---------------------------------
select *
       into table gt_dd02l
       from dd02l
       up to no_rows rows
       where tabname like 'A%'.


perform test1_local.
write:  / text1,tt,text0,xx.
perform test2_local.
write:  / text2,tt,text0,xx.
perform test1_srfc.
write:  / text3,tt,text0,xx.
perform test2_srfc.
write:  / text4,tt,text0,xx.

*-----------------------------------------------------------------------
* local execution
*-----------------------------------------------------------------------
form test1_local.

  data:
    lv_dd02l   like  dd02l,
    lt_dd03l   like  dd03l  occurs 0.


  refresh lt_dd03l.
  get run time field start.
  loop at gt_dd02l into lv_dd02l.


    CALL FUNCTION 'ZDS400_RFC_ITEM'
         EXPORTING
              WA      = lv_dd02l
         TABLES
              TAB_OUT = lt_dd03l.

    append lines of lt_dd03l to gt_dd03l.
    refresh lt_dd03l.

  endloop.
  get run time field stop.
  tt = stop - start.
  describe table gt_dd03l lines xx.
  refresh gt_dd03l.

endform.
*-----------------------------------------------------------------------
* sRFC
*-----------------------------------------------------------------------
form test1_srfc.

  data:
    lv_dd02l   like  dd02l,
    lt_dd03l   like  dd03l  occurs 0.

  refresh lt_dd03l.
  get run time field start.
  loop at gt_dd02l into lv_dd02l.

    call function 'ZDS400_RFC_ITEM'
        DESTINATION dest
        exporting
              wa       = lv_dd02l
         tables
              tab_out  = lt_dd03l.

    append lines of lt_dd03l to gt_dd03l.
    refresh lt_dd03l.

  endloop.
  get run time field stop.
  tt = stop - start.
  describe table gt_dd03l lines xx.
  refresh gt_dd03l.

*  call function 'RFC_CONNECTION_CLOSE'
*       EXPORTING
*            destination = dest.
endform.
*-----------------------------------------------------------------------
* local execution
*-----------------------------------------------------------------------
form test2_local.

  get run time field start.

  call function 'ZDS400_RFC_ARRAY'
       TABLES
            tab_in  = gt_dd02l
            tab_out = gt_dd03l.

  get run time field stop.
  tt = stop - start.
  describe table gt_dd03l lines xx.
  refresh gt_dd03l.

endform.
*-----------------------------------------------------------------------
*  sRFC execution
*-----------------------------------------------------------------------
form test2_srfc.

  get run time field start.

  call function 'ZDS400_RFC_ARRAY'
       DESTINATION dest
       tables
            tab_in             = gt_dd02l
            tab_out            = gt_dd03l.

  get run time field stop.
  tt = stop - start.
  describe table gt_dd03l lines xx.
  refresh gt_dd03l.

endform.



*-----------------------------------------------------------------------
