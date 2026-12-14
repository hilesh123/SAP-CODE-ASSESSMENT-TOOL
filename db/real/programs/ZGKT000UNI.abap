REPORT ZGKT000UNI .

*"-------------------------------------------------------------
*" Eintrag UNI in T000 da bei Lean Master aus Applikation nicht
*" ausw hlbar
*"--------------------------------------------------------------


tables: t000.

  select * from T000 where MANDT = 401.

    T000-MWAER = 'UNI'.
    Modify T000.

  Endselect.

  select * from T000 where MANDT = 402.

    T000-MWAER = 'UNI'.
    Modify T000.

  Endselect.

  select * from T000 where MANDT = 403.

    T000-MWAER = 'UNI'.
    Modify T000.

  Endselect.

  select * from T000 where MANDT = 404.

    T000-MWAER = 'UNI'.
    Modify T000.

  Endselect.

  select * from T000 where MANDT = 405.

    T000-MWAER = 'UNI'.
    Modify T000.

  Endselect.

  select * from T000 where MANDT = 406.

    T000-MWAER = 'UNI'.
    Modify T000.

  Endselect.
