*&---------------------------------------------------------------------
*& Report  ZZFILL_TCSUB
*&
*&---------------------------------------------------------------------
*&
*&
*&---------------------------------------------------------------------

report  zzfill_tcsub.
tables: tcsub, t001.

data: itab_tcsub like tcsub occurs 0 with header line.
data: itab_t000 like t001 occurs 0 with header line.
* Interne Tabelle f r tcsub f llen
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '002'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '1210'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '004'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '1406'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '005'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '1410'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '007'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '1451'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '008'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '1460'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '009'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '1470'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '010'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '1480'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '012'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '1495'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '014'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '3500'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '015'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '1491'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '017'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '0620'.
append itab_tcsub.
itab_tcsub-appl = '0001'.
itab_tcsub-dpid = '018'.
itab_tcsub-repid = 'SAPLCJWB'.
itab_tcsub-dynnr = '0621'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '001'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1310'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '002'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1313'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '003'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1314'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '004'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1315'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '005'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1316'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '006'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1320'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '007'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1330'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '008'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1335'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '009'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1340'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '010'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1345'.
append itab_tcsub.
 itab_tcsub-appl = '0002'.
 itab_tcsub-dpid = '011'.
 itab_tcsub-repid = 'SAPLCONW'.
 itab_tcsub-dynnr = '1380'.
 append itab_tcsub.
 itab_tcsub-appl = '0002'.
 itab_tcsub-dpid = '012'.
 itab_tcsub-repid = 'SAPLCONW'.
 itab_tcsub-dynnr = '1385'.
 append itab_tcsub.
 itab_tcsub-appl = '0002'.
 itab_tcsub-dpid = '013'.
 itab_tcsub-repid = 'SAPLCONW'.
 itab_tcsub-dynnr = '1510'.
 append itab_tcsub.
 itab_tcsub-appl = '0002'.
 itab_tcsub-dpid = '014'.
 itab_tcsub-repid = 'SAPLCONW'.
 itab_tcsub-dynnr = '1550'.
 append itab_tcsub.
 itab_tcsub-appl = '0002'.
 itab_tcsub-dpid = '015'.
 itab_tcsub-repid = 'SAPLCONW'.
 itab_tcsub-dynnr = '1600'.
 append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '016'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1610'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '017'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1700'.
append itab_tcsub.
itab_tcsub-appl = '0002'.
itab_tcsub-dpid = '018'.
itab_tcsub-repid = 'SAPLCONW'.
itab_tcsub-dynnr = '1601'.
append itab_tcsub.

select * from t000  into table itab_t000.
loop at itab_t000.
  loop at itab_tcsub.
    itab_tcsub-mandt = itab_t000-mandt.
    insert into tcsub client specified values itab_tcsub.
  endloop.
endloop.
