*****           Implementation of object type ZCALLPAGE            *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      EMPLOYEENUMBER LIKE PSKEY-PERNR,
      TRIPNUMBER LIKE BAPITRIP-TRIPNO,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD DISPLAY CHANGING CONTAINER.
  data: pernr like BAPIEMPL-PERNR,
        TRIPNO like BAPITRVXXX-TRIPNO.

  move object-key-employeenumber to pernr.
  move object-key-tripnumber to tripno.

    CALL FUNCTION 'BAPI_TRIP_GET_FORM'
      EXPORTING
        EMPLOYEENUMBER             = pernr
        TRIPNUMBER                 = tripno
        DISPLAY_FORM               = 'X'.






exit.
data: URL(999) type c.
data: URL1(80) type c.
data: URL2(80) type c.
data: URL3(80) type c.
data: URL4(80) type c.
data: URL5(80) type c.
data: URL6(80) type c.
data: URL7 like BAPITRIP-tripno.
data: URL8(80) type c.


move 'http://www.sap.com' to URL.
url1 = 'http://iwdf8531.wdf.sap.corp:50300/webdynpro/dispatcher/sap.'.
url2 = 'com/ess~tra~tri/TripForm?sap.xss.sessiondata=1361f5ee10c1527'.
url3 = 'f%3A129ed01%3A100adbff2bf%3A-7949&sap.xss.menuhdr=SAPDEFAULT'.
url4 = '&sap.xss.menucrserst&sap.xss.menuargrp=SAPDEFAULTESS&sap.xss'.
url5 = '.menusrv=EMPLOYEE_TRAVEL_TRIPFORM&sap.xss.menuarea=EMPLOYEE_'.
url6 = 'TRAVEL&sap.xss.tra.TripNo='.
url7 = '0000000144'.
url8 = '&sap.xss.tra.TripComponent=P'.
concatenate url1 url2 url3 url4 url5 url6 url7 url8 into url.
*call transaction 'PR05'.
*exit.
url = 'http://www.sap.com'.
CALL FUNCTION 'CALL_BROWSER'
  EXPORTING
    URL                          = URL
    NEW_WINDOW                   = 'X'
EXCEPTIONS
    OTHERS                       = 1
          .









END_METHOD.



