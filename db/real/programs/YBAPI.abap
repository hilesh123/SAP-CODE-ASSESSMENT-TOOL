*&---------------------------------------------------------------------*
*& Report  YBAPI                                                       *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ybapi                                   .
* Type/data definition:
TYPES:
     typ_usr10 type standard table of usr10,
     typ_users TYPE STANDARD TABLE OF bapibname,
     typ_return TYPE STANDARD TABLE OF bapiret2,
     typ_profiles TYPE STANDARD TABLE OF bapiprof
.
DATA:
     it_return TYPE typ_return,
     it_profiles TYPE typ_profiles,
     it_usr10 type typ_usr10,
     wa_profiles LIKE bapiprof,
     wa_usr10 like usr10,
     wa_user LIKE bapibname,
     address LIKE bapiaddr3,
     logondata LIKE bapilogond,
     counter type n,
     count_char(2),
     len type i,
     nrun type i
.
* Input-fields:

parameters user like bapibname.
parameters lower(2) type n.
parameters upper(2) type n.
SELECT-OPTIONS profiles FOR wa_profiles-bapiprof.
PARAMETERS pw LIKE bapipwd.
parameters dat1 like logondata-gltgv default sy-datum.
parameters dat2 like logondata-gltgb default '99991231'.
parameters lgngrp like logondata-class default 'SUPER'.

nrun = upper - lower + 1.
if nrun < 0.
write: / 'Upper number must be larger than lower number'.
exit.
endif.

* Variable assignment:
logondata-gltgv = dat1.
logondata-gltgb = dat2.
logondata-ustyp = 'A'.
logondata-class = lgngrp.
len = strlen( user ).
counter = lower - 1.

select * from usr10 into table it_usr10 where profn in profiles.

LOOP AT it_usr10 INTO wa_usr10.
  wa_profiles-BAPIPROF = wa_usr10-profn.
  APPEND wa_profiles TO it_profiles.
ENDLOOP.

* Create users and assign roles:

do nrun times.
counter = counter + 1.
write counter to count_char right-justified.
replace ' ' with '0' into count_char.
user+len = count_char.
  CALL FUNCTION 'BAPI_USER_CREATE'
    EXPORTING
      username         = user
      logondata        = logondata
      password         = pw
*   DEFAULTS         =
      address          = address
*   COMPANY          =
*   SNC              =
*   REF_USER         =
*   ALIAS            =
*   EX_ADDRESS       =
    TABLES
*   PARAMETER        =
      return           = it_return
            .

  LOOP AT it_profiles INTO wa_profiles.
    CALL FUNCTION 'BAPI_USER_PROFILES_ASSIGN'
      EXPORTING
        username = user
      TABLES
        profiles = it_profiles
        return   = it_return.
    .
  ENDLOOP.
ENDdo.
