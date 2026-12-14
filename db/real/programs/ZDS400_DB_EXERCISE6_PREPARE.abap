REPORT ZDS400_EXERCISE6_PREPARE .

parameters: test(1) default 'X'.

************************************************************************
************************************************************************
********PREPARATION REPORT FOR EXERCISE 6 and EXERCISE 7****************
************************************************************************
************************************************************************
********Tables ZDS400_BKPF and ZDS400_T001 are filled*******************
********Execution of report takes about 5-10 minutes********************
************************************************************************
************************************************************************
************************************************************************
************************************************************************
************************************************************************
************************************************************************






tables: zds400_BKPF, zds400_t001.

data: bkpf_tab like zds400_bkpf occurs 0 with header line,
      time1 like sy-uzeit.


get time. time1 = sy-uzeit. "measure total execution time.
*fill table bkpf with nonsense data

data: numc_val(10) type n.
delete from ZDS400_BKPF where gjahr = '2002'.
do 60000 times.
  bkpf_tab-gjahr = '2002'.
  bkpf_tab-bukrs = '9999'.
  numc_val = sy-index.
  bkpf_tab-belnr = numc_val.
  bkpf_tab-mandt = sy-mandt.
  append bkpf_tab.
enddo.

*insert two entries with other company code
numc_val = numc_val + 1.
bkpf_tab-gjahr = '2002'.
bkpf_tab-bukrs = '1111'.
numc_val = sy-index.
bkpf_tab-belnr = numc_val.
append bkpf_tab.

numc_val = numc_val + 1.
bkpf_tab-gjahr = '2002'.
bkpf_tab-bukrs = '2222'.
numc_val = sy-index.
bkpf_tab-belnr = numc_val.
append bkpf_tab.


if test = 'X'.
  write: / 'Following rows would be inserted into ZDS400_BKPF:'.
  write: / '*********************************'.
  write: / 'TABIX,      BUKRS,BELNR, GJAHR'.


  loop at bkpf_tab.
    write: / sy-tabix, bkpf_tab-bukrs, bkpf_tab-belnr,
                bkpf_tab-gjahr.
  endloop.


write: / 'Following rows would be inserted into ZDS400_T001:'.
  write: / '*********************************'.
  write: / 'BUKRS'.


  write: / '1111'.


  write: / '2222'.


  write: / '3333'.



else.

  insert zds400_bkpf from table bkpf_tab.




  zds400_t001-bukrs = '1111'.
  zds400_t001-butxt = 'EXERCISE'.
  zds400_t001-ort01 = 'HERE'.
  insert zds400_t001 from zds400_t001.

  zds400_t001-bukrs = '2222'.
  zds400_t001-butxt = 'EXERCISE'.
  zds400_t001-ort01 = 'HERE'.
  insert zds400_t001 from zds400_t001.

  zds400_t001-bukrs = '9999'.
  zds400_t001-butxt = 'EXERCISE'.
  zds400_t001-ort01 = 'HERE'.
  insert zds400_t001 from zds400_t001.

  commit work.
  if sy-dbsys(3) = 'ORA'.
    exec sql.
      analyze table ZDS400_bkpf compute statistics
    endexec.
    exec sql.
      analyze table ZDS400_t001 compute statistics
    endexec.
  endif.

endif.


get time. time1 = sy-uzeit - time1. "measure total execution time.
"write: / 'time to prepare table ZDS400_BKPF and ZDS400_T001', time1.
