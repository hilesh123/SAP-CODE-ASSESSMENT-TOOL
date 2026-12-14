REPORT ZDS400_INTERFACE_PROGRAMMING .

parameter: sync as checkbox default space.
parameter: luw type i default 10.
parameter: dest like RFCDES-RFCDEST default 'NONE'.
parameter: local as checkbox default 'X'.
parameter: srfc as checkbox default 'X'.
parameter: trfc as checkbox default space.
parameter: qrfc as checkbox default 'X'.
parameter: qin as checkbox default 'X'.

parameter: qoutname LIKE TRFCQOUT-QNAME default sy-uname.
parameter: qinname LIKE TRFCQOUT-QNAME default sy-uname.
parameter: r_sample type RS38L_FNAM default sy-uname.

parameter: run_s as checkbox default space.
parameter: break as checkbox default space.
parameter: checksum as checkbox default space.

data: date like sy-datum.
data: before type i, after type i.
data: time1 type i, time2 type i, total type i.
data: first(1).
data: RFCSI like RFCSI.
data: name_queue like trfcqin occurs 0 with header line.
data: begin of it_tid occurs 0.
DATA:   TID LIKE ARFCTID.
data: end of it_tid.
data: it_sdata like arfcsdata occurs 0.
data: it_sstate like arfcsstate occurs 0.
tables: trfcqout, arfcsstate.
data: datum like sy-datum.
data: start like sy-uzeit, end like sy-uzeit.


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


if luw < 1.
  luw = 1.
endif.


define br.
 if break = 'X'.
   break-point.
 endif.
end-of-definition.

**************************************
* local execution
**************************************

if local = 'X'.

br.  "execute local calls

get time. start = sy-uzeit.
get run time field time1.
do luw times.

call function 'ZDS400_INTERFACE_TEST'
   exporting
    run_s = run_s
    recognition_sample = r_sample.
enddo.
get run time field time2.
get time. end = sy-uzeit.
time2 = time2 - time1.
write: / '# local calls: ', 20 luw, 'Exec-Time: ',
          50 time2 ,' s '.
time2 = time2 / luw.
write: 'Exec-Time per call ', 95 time2,' s ',
        'Total per call ', 130 time2,' s '.
endif.
if checksum = 'X'.
  time1 = end - start.
  write: 145 ' check ', time1,'s'.
endif.

**************************************
* sRFC
**************************************

if srfc = 'X'.
br. "execute synchronous RFC

get time. start = sy-uzeit.
get run time field time1.
do luw times.

call function 'ZDS400_INTERFACE_TEST'
    DESTINATION dest
    exporting
    run_s = run_s
    recognition_sample = r_sample.

enddo.
get run time field time2.
get time. end = sy-uzeit.
time2 = time2 - time1.
write: / '# sRFC calls: ', 20 luw,
        'Exec-Time: ', 50 time2,' s '.
time2 = time2 / luw.
write: 'Exec-Time per call ', 95 time2,' s ',
       'Total per call ', 130 time2,' s '.

if checksum = 'X'.
  time1 = end - start.
  write: 145 ' check ', time1,'s'.
endif.


call function 'RFC_CONNECTION_CLOSE'
 exporting
   destination = dest.

endif.



**************************************
* tRFC
**************************************

if trfc = 'X'.
 get time.
 date = sy-datum + 365.
 first = 'X'.

do 2 times.
total = 0.
refresh it_tid.
br.  "execute tRFC's

get time. start = sy-uzeit.
get run time field time1.
do luw times.
  CALL FUNCTION 'ZDS400_INTERFACE_TEST'
    in background task
    DESTINATION dest
    exporting
    run_s = run_s
    recognition_sample = r_sample.

 if first = 'X'.
  if sync = 'X'.
   call function 'ID_OF_BACKGROUNDTASK'
    exporting
      dest   = dest
    importing
         tid = it_tid-tid.
    append it_tid.

  CALL FUNCTION 'START_OF_BACKGROUNDTASK'
     EXPORTING
          STARTDATE = date
          STARTTIME = SY-UZEIT
          nosend    = 'X'
     EXCEPTIONS
          OTHERS    = 1.
   endif.
   commit work.
 endif.
enddo.
if first = space.
  if sync = 'X'.
   call function 'ID_OF_BACKGROUNDTASK'
    exporting
      dest   = dest
    importing
         tid = it_tid-tid.
    append it_tid.

  CALL FUNCTION 'START_OF_BACKGROUNDTASK'
     EXPORTING
          STARTDATE = date
          STARTTIME = SY-UZEIT
          nosend    = 'X'
     EXCEPTIONS
          OTHERS    = 1.
  endif.
  commit work.
endif.
get run time field time2.
get time. end = sy-uzeit.
time2 = time2 - time1.

if sync = 'X'.
if first = 'X'.
 write: / '# tRFC Luw ', 20 luw,
        'tRFC Filltime: ', 50 time2,' s '.
 time2 = time2 / luw.
 write: 'tRFC-Filltime per Call ', 95 time2,' s '.
else.
 time1 = 1.
 write: / '# tRFC Luw ', 20 time1,
        'tRFC Filltime: ', 50 time2,' s '.
 time2 = time2 / luw.
 write: 'tRFC-Filltime per Call ', 95 time2,' s '.
endif.
if checksum = 'X'.
  time1 = end - start.
  write: 145 ' check ', time1,'s'.
endif.

total = time2.
br.
get time. start = sy-uzeit.
get run time field time1.
loop at it_tid.
   refresh it_sdata.
   refresh it_sstate.
   call function 'ARFC_RUN_NOWAIT'
        exporting
             tid      = it_tid-tid
             with_enq = space
        tables
             data     = it_sdata
             states   = it_sstate.
endloop.
get run time field time2.
get time. end = sy-uzeit.
time2 = time2 - time1.
endif.

if first = 'X'.
 write: / '# tRFC Luw ', 20 luw,
        'tRFC Exec-time: ', 50 time2,' s '.
 time2 = time2 / luw.
 total = total + time2.
 write: 'tRFC Exec-time per Call ', 95 time2,' s ',
         'Total per call ', 130 total,' s '.
else.
 time1 = 1.
 write: / '# tRFC Luw ', 20 time1,
          'tRFC Exec-time: ', 50 time2,' s '.
 time2 = time2 / luw.
 total = total + time2.
 write: 'tRFC Exec-time per Call ', 95 time2,' s ',
         'Total per call ', 130 total,' s '.
endif.
if checksum = 'X'.
  time1 = end - start.
  write: 145 ' check ', time1,'s'.
endif.

first = space.
enddo.

*the following coding would measure the time needed for execution
*in parallel, but not the time each process consumes system resources
*first = 'X'.
*do 2 times.
*select count(*) from arfcsstate into before where arfcuser = sy-uname.
*
*get run time field time1.
*do luw times.
*  CALL FUNCTION 'ZHWI_IF_TEST'
*    in background task
*    DESTINATION dest.
**  CALL FUNCTION 'START_OF_BACKGROUNDTASK'
**     EXPORTING
**          STARTDATE = SY-DATUM
**          STARTTIME = TIME
**          nosend    = nosend
**     EXCEPTIONS
**          OTHERS    = 1.
* if first = 'X'.
*   commit work.
* endif.
*enddo.
*if first = space.
*  commit work.
*endif.
*
*do.
* select count(*) from arfcsstate into after where arfcuser = sy-uname.
* if after <= before.
*   exit.
* else.
*  wait until 1 = 2 up to '0.1' seconds.
* endif.
*enddo.
*
*get run time field time2.
*time2 = time2 - time1.
*
*if first = 'X'.
* write: / 'Executing ', luw, ' tRFC asynchronously needs ', time2.
* time2 = time2 / luw.
* write: ' Time per Call ', time2.
*else.
* write: / 'Executing one tRFC with ', luw,
*       ' functions synchronously needs ', time2.
* time2 = time2 / luw.
* write: ' Time per Call ', time2.
*endif.
*
*first = space.
*enddo.
endif.



**************************************
* qRFC (will be executed twice)
* first execution is one qRFC/ luw
* second execution is all qRFC within one luw
**************************************


if qrfc = 'X'.
first = 'X'.
do 2 times.
total = 0.
if sync = 'X'.
   CALL FUNCTION 'TRFC_QOUT_STOP'
     EXPORTING
       QNAME                   = qoutname
       DEST                    = dest
       FORCE                   = 'X'
*      NO_COMMIT               = ' '
*    IMPORTING
*      LOCK_KEY                =
*    EXCEPTIONS
*      INVALID_PARAMETER       = 1
*      OTHERS                  = 2
             .
   IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
   ENDIF.
endif.

br.
*******************************************
* measure Queue filling (time to write LUW to database)
*******************************************
get time. start = sy-uzeit.
get run time field time1.
do luw times.
  CALL FUNCTION 'TRFC_SET_QUEUE_NAME'
          EXPORTING
                  QNAME = QoutNAME.
*                  nosend = 'X'.      "nosend.

  CALL FUNCTION 'ZDS400_INTERFACE_TEST'
    in background task
    DESTINATION dest
    exporting
    run_s = run_s
    recognition_sample = r_sample.

if first = 'X'.
 commit work.
endif.
enddo.
if first = space.
  commit work.
endif.
get run time field time2.
get time. end = sy-uzeit.
time2 = time2 - time1.

if sync = 'X'.
if first = 'X'.
 write: / '# qRFC Luw ', 20 luw,
         'Queue Filltime: ', 50 time2,' s '.
 time2 = time2 / luw.
 write: 'Queue-Filltime per Call ', 95 time2,' s '.
else.
 time1 = 1.
 write: / '# qRFC Luw ', 20 time1,
         'Queue Filltime: ', 50 time2,' s '.
 time2 = time2 / luw.
 write: 'Queue-Filltime per Call ', 95 time2,' s '.
endif.
if checksum = 'X'.
  time1 = end - start.
  write: 145 ' check ', time1,'s'.
endif.

total = time2.

*******************************************
* measure Queue execution
*******************************************
br.
*new handling causes (starting new task though queue is stopped)
*causes problems
*workaround: instead calling trfc_qout_restart, I delete the lock
*without commit work and then I call trfc_qout_activate directly
*delete from trfcqout where
*        arfcipid = 'QLOCKSIN'
*   and  arfcpid = '1111'
*   and  arfctime = '11111111'
*   and  arfctidcnt = '1111'
*   and  qname = qoutname
*   and  dest = dest.

*update to arfcsstate seems to be the only possibility (except waiting
*for some time) to prevent the queue to be catched by other processes
*(they are executed without force)
*to force execution a timeout must be over
datum = sy-datum - 2.
select * from trfcqout where
  qname = qoutname and
  arfcipid <> 'QLOCKSIN'.
   update arfcsstate
     set arfcstate = 'SENDED'
         arfcdatum = datum
     where
     arfcipid   = trfcqout-arfcipid and
     arfcpid    = trfcqout-arfcpid and
     arfctime   = trfcqout-arfctime and
     arfctidcnt = trfcqout-arfctidcnt and
     arfcdest   = trfcqout-dest.
endselect.
commit work.

get time. start = sy-uzeit.
get run time field time1.
*    call function 'TRFC_QOUT_ACTIVATE'
*         exporting
*              qname                = qoutname
*              dest                 = dest
*              force                = 'X'
**         importing
**              exeluw               = exeluw
**              astate               = astate
*         exceptions
*              system_failed        = 1
*              communication_failed = 2.

   CALL FUNCTION 'TRFC_QOUT_RESTART'
*    destination dest
     EXPORTING
       QNAME                      = qoutname
       DEST                       = dest
       FORCE                      = 'X'
*      NO_ACTIVATE                = ' '
*      NO_COMMIT                  = ' '
*      LOCK_KEY                   = 0
*      TILL_LOCK_KEY              = ' '
*    IMPORTING
*      EXELUW                     =
*      ASTATE                     =
    EXCEPTIONS
      INVALID_PARAMETER          = 1
      SYSTEM_FAILED              = 2
      COMMUNICATION_FAILED       = 3
      OTHERS                     = 4
             .
   IF SY-SUBRC <> 0.
 MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
   ENDIF.

get run time field time2.
get time. end = sy-uzeit.
time2 = time2 - time1.

endif. "sync

if first = 'X'.
 write: / '# qRFC Luw ', 20 luw,
        'Queue Exec-time: ', 50 time2,' s '.
 time2 = time2 / luw.
 total = total + time2.
 write: 'Queue Exec-time per Call ', 95 time2,' s ',
        'Total per call ', 130 total,' s '.
else.
 time1 = 1.
 write: / '# qRFC Luw ', 20 time1,
          'Queue Exec-time: ', 50 time2,' s '.
 time2 = time2 / luw.
 total = total + time2.
 write: 'Queue Exec-time per Call ', 95 time2,' s ',
        'Total per call ', 130 total,' s '.
endif.
if checksum = 'X'.
  time1 = end - start.
  write: 145 ' check ', time1,'s'.
endif.

 first = space.
enddo.
endif.   "qRFC



if qin = 'X'.
 name_queue-qname = qinname.
 append name_queue.

if sync = 'X'.
 CALL FUNCTION 'QIWK_UNREGISTER'
   destination dest
   EXPORTING
     QNAME                    = qinname
*    NO_COMMIT                = ' '
*    LIMITED                  = ' '
*    BATCH_RUN                = ' '
*  EXCEPTIONS
*    INVALID_QUEUE_NAME       = 1
*    OTHERS                   = 2
           .
 IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
 ENDIF.

 else.
  CALL FUNCTION 'QIWK_REGISTER'
   destination dest
    EXPORTING
      QNAME                    = qinname
*     EXEMODE                  = 'D'
     MAXTIME                  = 0
*     NO_ACTIVATE              = 'X'
*     NO_COMMIT                = ' '
*     USERDEST                 = ' '
*     NRETRY                   = 30
*     TDELAY                   = 300
*   EXCEPTIONS
*     INVALID_QUEUE_NAME       = 1
*     INVALID_EXE_MODE         = 2
*     OTHERS                   = 3
            .
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

*   call function 'TRFC_QIN_ACTIVATE'
**      starting new task taskname
*      destination dest      "in group rfcgroup
**      performing activate_queue_return on end of task
*         exporting
*              qname                 = qinname  "qwork-qname
*              maxtime               = 0        "l_maxtime
*              no_exception          = 'X'
*              scheduler             = space    "'X'
*              userdest              = space    "qwork-userdest
*              nretry                = 0        "qwork-nretry
*              tdelay                = 0        "qwork-tdelay
*         exceptions
*              system_failure        = 1     "message rfcmess
*              communication_failure = 2.     "message rfcmess
**              resource_failure      = 3.
*

 endif.

 call function 'RFC_CONNECTION_CLOSE'
  exporting
    destination = dest.

first = 'X'.
do 2 times.
total = 0.
if sync = 'X'.
 CALL FUNCTION 'TRFC_QOUT_STOP'
     EXPORTING
       QNAME                   = qinname
       DEST                    = dest
       FORCE                   = 'X'
*      NO_COMMIT               = ' '
*    IMPORTING
*      LOCK_KEY                =
*    EXCEPTIONS
*      INVALID_PARAMETER       = 1
*      OTHERS                  = 2
             .
   IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
   ENDIF.


endif. "sync
*******************************************
* measure Queue filling
*******************************************
br.
get time. start = sy-uzeit.
get run time field time1.
do luw times.
call function 'TRFC_SET_QIN_PROPERTIES'
         exporting
              qout_name = qinname
              qin_name  = qinname.

  CALL FUNCTION 'ZDS400_INTERFACE_TEST'
    in background task
    DESTINATION dest
    exporting
    run_s = run_s
    recognition_sample = r_sample.

if first = 'X'.
 commit work.
endif.
enddo.

if first = space.
  commit work.
endif.
get run time field time2.
get time. end = sy-uzeit.
time2 = time2 - time1.

if sync = 'X'.
if first = 'X'.
 write: / '# QIN Luw ', 20 luw,
        'QIN Filltime: ', 50 time2,' s '.
 time2 = time2 / luw.
 write: 'QIN Filltime per Call ', 95 time2,' s '.
else.
 time1 = 1.
 write: / '# QIN Luw ', 20 time1,
         'QIN Filltime: ', 50 time2,' s '.
 time2 = time2 / luw.
 write: 'QIN Filltime per Call ', 95 time2,' s '.
endif.
if checksum = 'X'.
  time1 = end - start.
  write: 145 ' check ', time1,'s'.
endif.

total = time2.

* have to stop and execute outqueue first, otherwise
* TRFC_QIN_RUN will overtake the Queue-filling

*********************************
* measure transfer of data to Inqueue
*********************************
br.
*new handling causes (starting new task though queue is stopped)
*causes problems
*workaround: instead calling trfc_qout_restart, I delete the lock
*without commit work and then I call trfc_qout_activate directly
*delete from trfcqout where
*        arfcipid = 'QLOCKSIN'
*   and  arfcpid = '1111'
*   and  arfctime = '11111111'
*   and  arfctidcnt = '1111'
*   and  qname = qoutname
*   and  dest = dest.

*update to arfcsstate seems to be the only possibility (except waiting
*for some time) to prevent the queue to be catched by other processes
*(they are executed without force)
*to force execution a timeout must be over
datum = sy-datum - 2.
select * from trfcqout where
  qname = qoutname and
  arfcipid <> 'QLOCKSIN'.
   update arfcsstate
     set arfcstate = 'SENDED'
         arfcdatum = datum
     where
     arfcipid   = trfcqout-arfcipid and
     arfcpid    = trfcqout-arfcpid and
     arfctime   = trfcqout-arfctime and
     arfctidcnt = trfcqout-arfctidcnt and
     arfcdest   = trfcqout-dest.
endselect.
commit work.

get time. start = sy-uzeit.
get run time field time1.
*    call function 'TRFC_QOUT_ACTIVATE'
*         exporting
*              qname                = qoutname
*              dest                 = dest
*              force                = 'X'
**         importing
**              exeluw               = exeluw
**              astate               = astate
*         exceptions
*              system_failed        = 1
*              communication_failed = 2.

   CALL FUNCTION 'TRFC_QOUT_RESTART'
     EXPORTING
       QNAME                      = qinname
       DEST                       = dest
       FORCE                      = 'X'
*      NO_ACTIVATE                = ' '
*      NO_COMMIT                  = ' '
*      LOCK_KEY                   = 0
*      TILL_LOCK_KEY              = ' '
*    IMPORTING
*      EXELUW                     =
*      ASTATE                     =
    EXCEPTIONS
      INVALID_PARAMETER          = 1
      SYSTEM_FAILED              = 2
      COMMUNICATION_FAILED       = 3
      OTHERS                     = 4
             .
   IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
   ENDIF.

get run time field time2.
get time. end = sy-uzeit.
time2 = time2 - time1.

if first = 'X'.
 write: / '# QIN Luw ', 20 luw,
          'QIN transfer: ', 50 time2,' s '.
 time2 = time2 / luw.
 total = total + time2.
 write: 'QIN transfer per Call ', 95 time2,' s '.
else.
 time1 = 1.
 write: / '# QIN Luw ', 20 time1,
          'QIN transfer: ', 50 time2,' s '.
 time2 = time2 / luw.
 total = total + time2.
 write: 'QIN transfer per Call ', 95 time2,' s '.
endif.
if checksum = 'X'.
  time1 = end - start.
  write: 145 ' check ', time1,'s'.
endif.

*******************************************
* measure Queue execution
*******************************************
*bloddy queue does execute every time in debugger but not every
*time when started directly,
*I'll try a commit work
*commit work.

br.

get time. start = sy-uzeit.
get run time field time1.
*call out of QIWK_RUN (QIN-Scheduler)
   call function 'TRFC_QIN_ACTIVATE'
*      starting new task taskname
      destination dest      "in group rfcgroup
*      performing activate_queue_return on end of task
         exporting
              qname                 = qinname  "qwork-qname
              maxtime               = 0        "l_maxtime
              no_exception          = 'X'
              scheduler             = space    "'X'
              userdest              = space    "qwork-userdest
              nretry                = 0        "qwork-nretry
              tdelay                = 0        "qwork-tdelay
         exceptions
              system_failure        = 1     "message rfcmess
              communication_failure = 2.     "message rfcmess
*              resource_failure      = 3.

*
*CALL FUNCTION 'TRFC_QIN_RUN'
* destination dest
* EXPORTING
**   TID                        =
**   MAXLUW                     = 0
*   MODE                       = 'L'
**   MAXTIME                    = 0
**   SCHEDULER                  = ' '
**   USERDEST                   = ' '
**   NRETRY                     = 30
**   TDELAY                     = 300
** IMPORTING
**   EXELUW                     =
**   ASTATE                     =
* TABLES
*   NAME_QUEUE                 = name_queue
** EXCEPTIONS
**   INVALID_PARAMETER          = 1
**   SYSTEM_FAILED              = 2
**   COMMUNICATION_FAILED       = 3
**   OTHERS                     = 4
*          .
IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

get run time field time2.
get time. end = sy-uzeit.
time2 = time2 - time1.

 call function 'RFC_CONNECTION_CLOSE'
   exporting
    destination  = dest.

endif. "sync

if first = 'X'.
 write: / '# QIN Luw ', 20 luw,
          'QIN Exec-time: ', 50 time2,' s '.
 time2 = time2 / luw.
 total = total + time2.
 write: 'QIN Exec-time per Call ', 95 time2,' s ',
        'Total per call ', 130 total,' s '.
else.
 time1 = 1.
 write: / '# QIN Luw ', 20 time1,
          'QIN Exec-time: ', 50 time2,' s '.
 time2 = time2 / luw.
 total = total + time2.
 write: 'QIN Exec-time per Call ', 95 time2,' s ',
        'Total per call ', 130 total,' s '.
endif.
if checksum = 'X'.
  time1 = end - start.
  write: 145 ' check ', time1, 's'.
endif.

 first = space.
enddo.
endif.   " qin
