report zcsyncaddress message-id zctb01.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
selection-screen: begin of block bsel with frame title text-c0s.
parameters:       company  as checkbox default 'X',
                  debitor as checkbox default 'X',
                  creditor as checkbox default 'X'.
selection-screen: end of block bsel,
                  skip,
                  begin of block bexe with frame title text-c0e.
parameters:       test_run as checkbox default 'X'.
selection-screen  end of block bexe.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
tables: adrc,
        sadr.

data: t_kna1 like kna1 occurs 0 with header line,
      t_lfa1 like lfa1 occurs 0 with header line,
      t_t001 like t001 occurs 0 with header line .

data: backup_adrc like adrc,
      backup_sadr like sadr,
      wrecords type i.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
top-of-page.
  if not test_run is initial.
    write : 'TEST RUN!' color col_negative.
    uline.
  endif.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
INITIALIZATION.
  CALL FUNCTION 'Z_GET_CONVERSION_SET'
       EXPORTING
            message_type = 'W'.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
start-of-selection.
  CALL FUNCTION 'Z_GET_CONVERSION_SET'
       EXPORTING
            message_type = 'E'.

  if not company is initial.
    perform synchro_company.
  endif.


  if not debitor is initial.
    perform synchro_debitor.
  endif.

  if not creditor is initial.
    perform synchro_creditor.
  endif.


*---------------------------------------------------------------------*
*       FORM synchro_company                                          *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form synchro_company.

  clear wrecords.
  select *
         into table t_t001
         from t001.
  loop at t_t001.
    select single *
           from sadr
           where adrnr eq t_t001-adrnr.
    check sy-subrc eq 0.
    move sadr to backup_sadr.
    move t_t001-butxt to sadr-name1.
    move t_t001-ort01 to sadr-ort01.
    move t_t001-land1 to sadr-land1.
    move t_t001-spras to sadr-spras.
    if backup_sadr ne sadr.
      add 1 to wrecords.
      if test_run is initial.
        modify sadr.
      endif.
    endif.

  endloop.
  write: 'Company : ', wrecords.


endform.


*---------------------------------------------------------------------*
*       FORM synchro_debitor                                          *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form synchro_debitor.
  clear wrecords.
  select *
         into table t_kna1
         from kna1.

  loop at t_kna1.
    select single *
           from adrc
           where addrnumber eq t_kna1-adrnr.
    check sy-subrc eq 0.
    move adrc to backup_adrc.
    move t_kna1-land1 to adrc-country.
    move t_kna1-name1 to adrc-name1.
    move t_kna1-name2 to adrc-name2.
    move t_kna1-ort01 to adrc-city1.
    move t_kna1-pstlz to adrc-post_code1.
    move t_kna1-regio to adrc-region.
    move t_kna1-sortl to adrc-sort1.
    move t_kna1-stras to adrc-street.
    move t_kna1-telf1 to adrc-tel_number.
    move t_kna1-telfx to adrc-fax_number.
    move t_kna1-mcod1 to adrc-mc_name1.
    move t_kna1-mcod2 to adrc-mc_street.
    move t_kna1-mcod3 to adrc-mc_city1.
    move t_kna1-spras to adrc-langu.
    move t_kna1-lzone to adrc-transpzone.
    if backup_adrc ne adrc.

      add 1 to wrecords.
      if test_run is initial.
        modify adrc.
      endif.
    endif.

  endloop.
  write: / 'Debitor : ', wrecords.

endform.




*---------------------------------------------------------------------*
*       FORM synchro_creditor                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form synchro_creditor.
  clear wrecords.
  select *
         into table t_lfa1
         from lfa1.

  loop at t_lfa1.
    select single *
           from adrc
           where addrnumber eq t_lfa1-adrnr.
    check sy-subrc eq 0.
    move adrc to backup_adrc.
    move t_lfa1-land1 to adrc-country.
    move t_lfa1-name1 to adrc-name1.
    move t_lfa1-name2 to adrc-name2.
    move t_lfa1-ort01 to adrc-city1.
    move t_lfa1-pstlz to adrc-post_code1.
    move t_lfa1-regio to adrc-region.
    move t_lfa1-sortl to adrc-sort1.
    move t_lfa1-stras to adrc-street.
    move t_lfa1-telf1 to adrc-tel_number.
    move t_lfa1-telfx to adrc-fax_number.
    move t_lfa1-mcod1 to adrc-mc_name1.
    move t_lfa1-mcod2 to adrc-mc_street.
    move t_lfa1-mcod3 to adrc-mc_city1.
    move t_lfa1-spras to adrc-langu.
    move t_lfa1-lzone to adrc-transpzone.
    if backup_adrc ne adrc.

      add 1 to wrecords.
      if test_run is initial.
        modify adrc.
      endif.
    endif.

  endloop.
  write: / 'Creditor : ', wrecords.

endform.



