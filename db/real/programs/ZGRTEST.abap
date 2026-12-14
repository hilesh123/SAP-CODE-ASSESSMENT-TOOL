REPORT ZGRTEST .
tables: hrp1000, hrp1001, hrp1500, hrp1518, hrp1519.

delete from hrp1000
  where ( plvar = '.:' or plvar = '01' )
  and   otype = 'BU'.

delete from hrp1500
  where ( plvar = '.:' or plvar = '01' ).

delete from hrp1519
  where ( plvar = '.:' or plvar = '01' ).

delete from hrp1518
  where ( plvar = '.:' or plvar = '01' ).

delete from hrp1001
  where ( plvar = '.:' or plvar = '01' )
  and   otype = 'BU'.

commit work.
