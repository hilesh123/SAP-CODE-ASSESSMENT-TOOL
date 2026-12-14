REPORT ZDS400_PARA_DEMO .

parameters: p_pack  type i default 20.

parameters: p_buf   like MTCOM-KZRFB DEFAULT 'X'.
parameters: p_ret   type i default 3.

parameters: p_rfcgr like bdfields-rfcgr.
parameters: p_num   type i default 10.

" current number of started processes
DATA STARTED type i value 0.
" current number of returned processes
DATA RETURNED type i value 0.
" number of currently running processes
DATA RUNNING type i value 0.
" current limit for running processes
DATA PROC_NUM_LIMIT type i.

" Identifier for each job
DATA TASKNAME(20).

DATA: MSG(80) type c.
data: counter type i.

data: START LIKE SY-UZEIT.
data: END LIKE SY-UZEIT.

DATA BEGIN OF PROTO OCCURS 50.
DATA: index  type i,
      sp1(1) type c,
      start like sy-uzeit,
      sp2(1) type c,
      number like sy-uzeit,
      sp3(1) type c,
      end like sy-uzeit,
      sp4(1) type c,
      error like mtcom-kzrfb.
DATA END OF PROTO.

DATA: WA_PROTO LIKE PROTO.

if p_rfcgr is initial.
  write 'You must define a server group for parallel processing'.
  exit.
else.
  CALL FUNCTION 'SPBT_INITIALIZE'
   EXPORTING
     GROUP_NAME                           = p_rfcgr
*   IMPORTING
*     MAX_PBT_WPS                          =
*     FREE_PBT_WPS                         =
   EXCEPTIONS
     INVALID_GROUP_NAME                   = 1
     INTERNAL_ERROR                       = 2
     PBT_ENV_ALREADY_INITIALIZED          = 3
     CURRENTLY_NO_RESOURCES_AVAIL         = 4
     NO_PBT_RESOURCES_FOUND               = 5
     CANT_INIT_DIFFERENT_PBT_GROUPS       = 6
     OTHERS                               = 7
            .
  IF SY-SUBRC <> 0.
    write 'Initialization of server group failed'.
    exit.
  ENDIF.
ENDIF.

* Initialization
CLEAR STARTED.
CLEAR RETURNED.
CLEAR RUNNING.
counter = 1.

PROC_NUM_LIMIT = p_num.

GET TIME FIELD START.

while counter le p_pack.

  RUNNING = STARTED - RETURNED.
  IF RUNNING >= PROC_NUM_LIMIT.
    " maximale Anzahl l uft => warten, bis einer fertig wird
    WAIT UNTIL RUNNING < PROC_NUM_LIMIT.
  ENDIF.

* Jetzt kann ein neuer Proze  gestartet werden
* => versuche wieder maximale Anzahl
* zu erreichen
  PROC_NUM_LIMIT = p_num.

  TASKNAME = counter.

  CALL FUNCTION 'ZDS400_PARA_RFC'
              STARTING NEW TASK TASKNAME
*              STARTING NEW TASK '1'
              DESTINATION IN GROUP p_rfcgr
              PERFORMING FEEDBACK ON END OF TASK
       EXPORTING
            BUFFER  = p_buf
            RETRIES = p_ret
       EXCEPTIONS
            RESOURCE_FAILURE          = 1
            system_failure            = 2 message msg
            communication_failure     = 3 message msg
            OTHERS                    = 4.

    CASE SY-SUBRC.
      WHEN 0.
        " Es hat geklappt => weiter geht's
        STARTED = STARTED + 1.
        RUNNING = RUNNING + 1.
        counter = counter + 1.
      WHEN 1.
        " Resource Problem; darf nur tempor r sein!
        " => verschiebe Verarbeitung des Items auf sp ter
        " reduziere tempor r Grenze f r Anzahl der Prozesse
        " warte, bis der n chste Proze  zur ckkommt und
        " versuche es dann wieder
        if STARTED = RETURNED.
          " da kommt keiner mehr zur ck =>
          " prinzipieller Fehler; da l uft was ganz schief
          " Programm beenden; da macht jemand das System zu
          " nicht weiter verz gern, weil sonst Gefahr einer
          " Endlosschleife !
          write: / 'RESOURCE_FAILURE and no running process!'.
          write: / 'last attempted work item had index', counter.
          exit.
        endif.
        PROC_NUM_LIMIT = STARTED - RETURNED.

      WHEN OTHERS.
        " groesseres Problem; Irgendwie reagieren, z.B.
        " Gesamtverarbeitung abbrechen oder
        " Parallelisierung nur auf lokaler Instanz
        " oder sequentielle Verarbeitung in diesem Proze
        write: / 'unexpected problem - execption', SY-SUBRC.
        write: / 'attempted work item had index',  counter.
        write: / 'Message', msg.
        uline.
        exit.

    ENDCASE.

endwhile.

WAIT UNTIL RUNNING = 0.

GET TIME FIELD END.

write: / 'START AT: ', START.
write: / 'END   AT: ', END.
end = end - start.
write: / 'DURATION: ', END.
uline.
write: '     Number     RFC Start  RECEIVED NUMBER   RFC END   DURATION'
.
LOOP AT PROTO.
   write: / PROTO-INDEX.
   if PROTO-ERROR IS INITIAL.
      END = PROTO-END - PROTO-START.
      WRITE: '    ', PROTO-START, '    ', PROTO-NUMBER,'   ',
PROTO-END, ' ', END.
   ELSE.
      WRITE: ' ERROR AT NUMBER REQUEST'.
   ENDIF.
ENDLOOP.


FORM FEEDBACK USING TASKNAME.
  DATA: Error  like MTCOM-KZRFB.
  DATA: START  LIKE SY-UZEIT.
  DATA: NUMBER LIKE SY-UZEIT.
  DATA: END    LIKE SY-UZEIT.

  RETURNED = RETURNED + 1.
  RUNNING = RUNNING - 1.

  RECEIVE RESULTS FROM FUNCTION 'ZDS400_PARA_RFC'
           IMPORTING
                 ERROR     = Error
                 Start     = Start
                 Number    = Number
                 End       = End
           EXCEPTIONS
               RESOURCE_FAILURE          = 1
               SYSTEM_FAILURE            = 2
               COMMUNICATION_FAILURE     = 3 .

  WA_PROTO-Index = TASKNAME.
  if Error is initial.
     WA_PROTO-START = START.
     WA_PROTO-NUMBER = NUMBER.
     WA_PROTO-END = END.
  else.
     WA_PROTO-ERROR = 'X'.
  endif.

  APPEND WA_PROTO TO PROTO.
ENDFORM.                                                    " FEEDBACK
