REPORT ZDS400_PARA_LOCK_DEMO .

parameters: nobuffer like EDIGENERAL-DO_COMMIT DEFAULT 'X'.
parameters: retries type i default 3.
parameters: waittime type i default 5.

data: i_number like nriv-fromnumber.
data: begin_ngn type i, end_ngn type i, diff_ngn type i.
data: begin_wait type i, end_wait type i, diff_wait type i.



do retries times.
  get run time field begin_ngn.

  CALL FUNCTION 'NUMBER_GET_NEXT'
    EXPORTING
*      NR_RANGE_NR                   = '45'
*      OBJECT                        = 'EINKBELEG'
*     QUANTITY                      = '1'
*      SUBOBJECT                     = ' '
*     TOYEAR                        = '0000'

      NR_RANGE_NR                   = '01'
      OBJECT                        = 'SWW_WIID'
*     QUANTITY                      = '1'
      SUBOBJECT                     = ' '
      TOYEAR                        = '0000'

*      NR_RANGE_NR                   = '02'
*      OBJECT                        = 'MATBELEG'
**     QUANTITY                      = '1'
*      SUBOBJECT                     = ' '
*      TOYEAR                        = '2000'
      IGNORE_BUFFER                 = nobuffer
    IMPORTING
      NUMBER                        = i_number
*     QUANTITY                      =
*     RETURNCODE                    =
    EXCEPTIONS
      INTERVAL_NOT_FOUND            = 1
      NUMBER_RANGE_NOT_INTERN       = 2
      OBJECT_NOT_FOUND              = 3
      QUANTITY_IS_0                 = 4
      QUANTITY_IS_NOT_1             = 5
      INTERVAL_OVERFLOW             = 6
      OTHERS                        = 7
            .

  IF SY-SUBRC <> 0.

    write: / 'Fehler in NUMBER_GET_NEXT'.
    rollback work.
    exit.
  ENDIF.


  get run time field end_ngn.

* This is a typical place for a customer function called after the
* document number is available

  get run time field begin_wait.
  perform do_something.
  get run time field end_wait.


  rollback work.


  diff_ngn = end_ngn - begin_ngn.

  diff_wait = end_wait - begin_wait.
  diff_wait = diff_Wait / 1000.

  write: / 'Number: ', i_number, '.'.                        "#EC NOTEXT
  write: 'Time for >NUMBER_GET_NEXT<', diff_ngn, ' s.'.      "#EC NOTEXT
  write: 'Wait time: ', diff_wait, 'ms.'.                    "#EC NOTEXT

enddo.

*---------------------------------------------------------------------

form do_something.

do 1 times.
  CALL FUNCTION 'RZL_SLEEP'
       EXPORTING
            SECONDS        = waittime
       EXCEPTIONS
            ARGUMENT_ERROR = 1
            OTHERS         = 2.
enddo.

  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
* WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

endform.
