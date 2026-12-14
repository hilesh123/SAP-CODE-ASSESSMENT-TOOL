*&---------------------------------------------------------------------*
*& Report  ZAFLAG_UNICODE_FOR_LCT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

report zzunicode_for_lct                     .

data: i_reposrc type table of reposrc with header line,
      i_trdir_row type trdir,
      begin of message_tab occurs 0,
      line(100),
      end of  message_tab.
data: obj_name type trobj_name.
data: i_unicode.
select-options: prog for i_reposrc-progname obligatory no intervals.

initialization.
  prog-sign   = 'I'.
  prog-option = 'EQ'.

  do 42 times.
    clear prog-low.
    case sy-index.
      when 1.
        prog-low    =  'ZZLANDSCAPE_CONVERSION'.
      when 2.
        prog-low    =  'ZUPDATE_ROLE'.
      when 3.
        prog-low    =  'ZCREATE_CONNECTION_TO_LCT'.
      when 4.
        prog-low    =  'ZZSHOW_LOCAL_LOG'.
      when 5.
        prog-low    =  'SAPLZLANDSCAPE_ACTIVATE'.
      when 6.
        prog-low    =  'SAPLZLANDSCAPE_CONVE'.
      when 7.
        prog-low    =  'SAPLZLANDSCAPE_CONVERSION'.
      when 8.
        prog-low    =  'ZSET_TRANSPORT_NUMBER_RANGE'.
      when 9.
        prog-low    =  'ZZEVENT_TRIGGER'.
      when 10.
        prog-low    =  'ZZMANIPULATE_DATASET'.
      when 11.
        prog-low    =  'ZZSAVE_TABLE'.
      when 12.
        prog-low    =  'ZZ_RFC_CLEAN_UP'.
      when 13.
        prog-low    =  'ZZ_RFC_TRUSTED_ALL'.
      when 14.
        prog-low    =  'ZQBUUPDT'.
      when 15.
        prog-low    =  'ZZCHANGE_PRINTER_DEFAULT'.
      when 16.
        prog-low    =  'ZZSEND_RELEASE_INFO_TO_LCT'.
      when 17.
        prog-low    =  'ZTMS_CONFIG_46C'.
      when 18.
        prog-low    =  'ZZLCT_START_CATT'.
      when 19.
        prog-low    =  'ZZREAD_MDMP_ASSIGNMENTS'.
      when 20.
        prog-low    =  'ZZMIGRATE_SECTORE'.
      when 21.
        prog-low    =  'SAPLZLC_FUNCTION_ROUTINES'.
      when 22.
        prog-low    =  'SAPLZLANDSCAPE_DISTRIBUTE'.
      when 23.
        prog-low    =  'ZTDC_CHECK_RFC'.
      when 24.
        prog-low    =  'ZZDISTRIBUTE_TO_SYSTEMS'.
      when 25.
        prog-low    =  'ZLANDSCAPE_SETUP'.
      when 26.
        prog-low    =  'SAPLZLANDSCAPE'.
      when 27.
        prog-low    =  'ZLAND_TAB'.
      when 28.
        prog-low    =  'ZLANDSCAPE_SETUP_TEST'.
      when 29.
        prog-low    =  'ZUPDATE_LANDSCAPE'.
      when 30.
        prog-low    =  'ZUPDATE_LOGS'.
      when 31.
        prog-low    =  'ZZGET_RELEASE_INFO_FROM_TARGET'.
      when 32.
        prog-low    =  'ZZSHOW_LOG_ALL'.
      when 33.
        prog-low    =  'ZZSTART_TABLE1'.
      when 34.
        prog-low    =  'ZZSTART_TABLE2'.
      when 35.
        prog-low    =  'ZZSTART_TABLE3'.
      when 36.
        prog-low    =  'ZZVALUE_LIST'.
      when 37.
        prog-low    =  'ZZVALUE_LIST1'.
      when 38.
        prog-low    =  'ZLANDSCAPE_INITIALIZATION_2'.
      when 39.
        prog-low    =  'SAPLZLAND_TAB'.
      when 40.
        prog-low    =  'SAPLZLANDSCAPE_A1S_BAPI'.
      when 41.
        prog-low    =  'ZDELETE_LOG_SCREEN_INFO'.
      when 42.
        prog-low    =  'SAPLZLCT_TRANSPORT_OWN'.

    endcase.
    append prog.
  enddo.

start-of-selection.
*  check sy-sysid <> 'DM8'.

*  call function 'SLDAG_CHECK_FOR_UNICODE'
*    importing
*      unicode = i_unicode.

  if sy-saprl ge '620'.
    loop at prog.
      select single * from trdir into i_trdir_row where name = prog-low.
      if sy-subrc = 0.
        i_trdir_row-uccheck = 'X'.
        obj_name = prog-low.

        call function 'REPS_OBJECT_ACTIVATE'
          exporting
            object_name  = obj_name
          exceptions
            not_executed = 1
            others       = 2.

        if sy-subrc <> 0.
          message id sy-msgid type sy-msgty number sy-msgno
           with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 into message_tab-line.
          append message_tab.
        else.
          call function 'RS_TRDIR_UPDATE'
            exporting
              trdir_row       = i_trdir_row
            exceptions
              internal_error  = 1
              parameter_error = 2
              not_found       = 3
              others          = 4.
          if sy-subrc <> 0.
            message id sy-msgid type sy-msgty number sy-msgno
                  with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 into
                  message_tab-line.
            append message_tab.
          else.
            call function 'REPS_OBJECT_ACTIVATE'
              exporting
                object_name  = obj_name
              exceptions
                not_executed = 1
                others       = 2.
            if sy-subrc <> 0.
              message id sy-msgid type sy-msgty number sy-msgno
                   with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 into
                   message_tab-line.
              append message_tab.
            else.
              concatenate prog-low 'successfully unicode enabled'
                      into message_tab-line separated by space.
              append message_tab.
            endif.
          endif.
        endif.
      endif.
    endloop.

    write: 'L O G'. uline.
    loop at message_tab.
      write /2 message_tab-line .
    endloop.
  endif.
