report zbv_ar05 .
*
* Archivcustomizing SAP Walldorf (Anzeige 4.6 - )
* Bertram Vielsack 16.07.98
*
* Bertram Vielsack 27.07.98
* dbhost in Pfad f r Logdatei
*
* Bertram Vielsack 28.07.98
* Erweiterung f r 4.6
*
* Bertram Vielsack 18.12.98
* include scms_def nicht verwenden
*
* Bertram Vielsack 03.01.99
* check ob RFC-Destination <> SPACE
*
* Bertram Vielsack 12.05.99
* HTTP-Version pr fen
*
* Bertram Vielsack 01.08.00
* Neue Variante f r Unicode
*
*
constants:
  scmst_crtyp_ftp   type scms_crtyp value '01',
* scmst_crtyp_cdrom type scms_crtyp value '02',    " no longer used
  scmst_crtyp_r3db  type scms_crtyp value '03',
  scmst_crtyp_http  type scms_crtyp value '04',
  scmst_crtyp_tree  type scms_crtyp value '05',
  scmst_crtyp_rfc   type scms_crtyp value '06',
  scmst_crtyp_rpc   type scms_crtyp value '07',
  scmst_crtyp_file  type scms_crtyp value '08'.
*
parameters:   dir_path(200) lower case,
              dbhost(200) lower case.
tables: toaar, filenameci, path, rfcdes.
*
data:
  log_ar_path(200),
  begin of log_ar occurs 1,
    line(255),
  end of log_ar,
  i_toaar like toaar occurs 1 with header line,
  i_screp like scms_screp occurs 1 with header line,
  i_path like path occurs 1 with header line,
  pathintern like filenameci-pathintern,
  dfies_tab0 like dfies occurs 1 with header line,
  dfies_tab like dfies occurs 1 with header line.
*
field-symbols:
  <f>.
*
select * from toaar into table i_toaar.
*
select * from crep into corresponding fields of table i_screp.
loop at i_screp.
  case i_screp-crep_type.
    when scmst_crtyp_ftp.
      select single * from crep_ftp
             into corresponding fields of i_screp
             where crep_id = i_screp-crep_id.
    when scmst_crtyp_r3db.
      select single * from crep_r3db
             into corresponding fields of i_screp
             where crep_id = i_screp-crep_id.
    when scmst_crtyp_http.
      select single * from crep_http
             into corresponding fields of i_screp
             where crep_id = i_screp-crep_id.
    when scmst_crtyp_tree.
      select single * from crep_tree
             into corresponding fields of i_screp
             where crep_id = i_screp-crep_id.
    when scmst_crtyp_rfc.
      select single * from crep_rfc
             into corresponding fields of i_screp
             where crep_id = i_screp-crep_id.
    when scmst_crtyp_rpc.
      select single * from crep_rpc
             into corresponding fields of i_screp
             where crep_id = i_screp-crep_id.
    when scmst_crtyp_file.
      select single * from crep_file
             into corresponding fields of i_screp
             where crep_id = i_screp-crep_id.
  endcase.
  modify i_screp.
endloop.
*
perform ddif_fieldinfo_get tables dfies_tab0 using 'TOAAR'.
check sy-subrc = 0.
loop at i_toaar.
  concatenate dir_path '/log/' sy-sysid '_' dbhost
              '_' i_toaar-archiv_id '.log' into log_ar_path.
  refresh log_ar.
  clear log_ar.
*
  loop at dfies_tab0.
    assign component dfies_tab0-fieldname
           of structure i_toaar to <f>.
    if <f> <> space.
      concatenate 'TOAAR-' dfies_tab0-fieldname '=' <f>
                into log_ar-line.
      append log_ar.
    endif.
  endloop.
  log_ar-line = space. append log_ar.
*
  pathintern = space.
  select single * from filenameci
    where fileintern = i_toaar-basicpath.
  if sy-subrc = 0.
    perform ddif_fieldinfo_get tables dfies_tab using 'FILENAMECI'.
    loop at dfies_tab.
      assign component dfies_tab-fieldname
             of structure filenameci to <f>.
      if <f> <> space.
        concatenate 'FILENAMECI-' dfies_tab-fieldname '=' <f>
                  into log_ar-line.
        append log_ar.
      endif.
      if dfies_tab-fieldname = 'PATHINTERN'.
        pathintern = <f>.
      endif.
    endloop.
    log_ar-line = space. append log_ar.
  endif.
*
  perform ddif_fieldinfo_get tables dfies_tab using 'PATH'.
  select * from path into table i_path
    where pathintern = pathintern.
  loop at i_path.
    loop at dfies_tab.
      assign component dfies_tab-fieldname
             of structure i_path to <f>.
      if <f> <> space.
        concatenate 'PATH-' dfies_tab-fieldname '=' <f>
                  into log_ar-line.
        append log_ar.
      endif.
    endloop.
  endloop.
  log_ar-line = space. append log_ar.
*
  pathintern = space.
  select single * from filenameci
    where fileintern = i_toaar-archivpath.
  if sy-subrc = 0.
    perform ddif_fieldinfo_get tables dfies_tab using 'FILENAMECI'.
    loop at dfies_tab.
      assign component dfies_tab-fieldname
             of structure filenameci to <f>.
      if <f> <> space.
        concatenate 'FILENAMECI-' dfies_tab-fieldname '=' <f>
                  into log_ar-line.
        append log_ar.
      endif.
      if dfies_tab-fieldname = 'PATHINTERN'.
        pathintern = <f>.
      endif.
    endloop.
    log_ar-line = space. append log_ar.
  endif.
*
  perform ddif_fieldinfo_get tables dfies_tab using 'PATH'.
  select * from path into table i_path
    where pathintern = pathintern.
  loop at i_path.
    loop at dfies_tab.
      assign component dfies_tab-fieldname
             of structure i_path to <f>.
      if <f> <> space.
        concatenate 'PATH-' dfies_tab-fieldname '=' <f>
                  into log_ar-line.
        append log_ar.
      endif.
    endloop.
  endloop.
  log_ar-line = space. append log_ar.
*
*
  if i_toaar-rpc_servic <> space.
    select single * from rfcdes where rfcdest = i_toaar-rpc_servic.
    if sy-subrc = 0.
      perform ddif_fieldinfo_get tables dfies_tab using 'RFCDES'.
      loop at dfies_tab.
        assign component dfies_tab-fieldname
               of structure rfcdes to <f>.
        if <f> <> space.
          concatenate 'RFCDES-' dfies_tab-fieldname '=' <f>
                    into log_ar-line.
          append log_ar.
        endif.
      endloop.
    endif.
  endif.
*
*
  perform write_log_ar.
endloop.
*
perform ddif_fieldinfo_get tables dfies_tab0 using 'SCMS_SCREP'.
check sy-subrc = 0.
loop at i_screp.
  concatenate dir_path '/log/' sy-sysid '_' dbhost
              '_' i_screp-crep_id '.log' into log_ar_path.
  refresh log_ar.
  clear log_ar.
*
  loop at dfies_tab0.
    assign component dfies_tab0-fieldname
           of structure i_screp to <f>.
    if <f> <> space.
      concatenate 'SCMS_SCREP-' dfies_tab0-fieldname '=' <f>
                into log_ar-line.
      append log_ar.
    endif.
  endloop.
  log_ar-line = space. append log_ar.
*
  pathintern = space.
  select single * from filenameci
    where fileintern = i_screp-basicpath.
  if sy-subrc = 0.
    perform ddif_fieldinfo_get tables dfies_tab using 'FILENAMECI'.
    loop at dfies_tab.
      assign component dfies_tab-fieldname
             of structure filenameci to <f>.
      if <f> <> space.
        concatenate 'FILENAMECI-' dfies_tab-fieldname '=' <f>
                  into log_ar-line.
        append log_ar.
      endif.
      if dfies_tab-fieldname = 'PATHINTERN'.
        pathintern = <f>.
      endif.
    endloop.
    log_ar-line = space. append log_ar.
  endif.
*
  perform ddif_fieldinfo_get tables dfies_tab using 'PATH'.
  select * from path into table i_path
    where pathintern = pathintern.
  loop at i_path.
    loop at dfies_tab.
      assign component dfies_tab-fieldname
             of structure i_path to <f>.
      if <f> <> space.
        concatenate 'PATH-' dfies_tab-fieldname '=' <f>
                  into log_ar-line.
        append log_ar.
      endif.
    endloop.
  endloop.
  log_ar-line = space. append log_ar.
*
  pathintern = space.
  select single * from filenameci
    where fileintern = i_screp-archivpath.
  if sy-subrc = 0.
    perform ddif_fieldinfo_get tables dfies_tab using 'FILENAMECI'.
    loop at dfies_tab.
      assign component dfies_tab-fieldname
             of structure filenameci to <f>.
      if <f> <> space.
        concatenate 'FILENAMECI-' dfies_tab-fieldname '=' <f>
                  into log_ar-line.
        append log_ar.
      endif.
      if dfies_tab-fieldname = 'PATHINTERN'.
        pathintern = <f>.
      endif.
    endloop.
    log_ar-line = space. append log_ar.
  endif.
*
  perform ddif_fieldinfo_get tables dfies_tab using 'PATH'.
  select * from path into table i_path
    where pathintern = pathintern.
  loop at i_path.
    loop at dfies_tab.
      assign component dfies_tab-fieldname
             of structure i_path to <f>.
      if <f> <> space.
        concatenate 'PATH-' dfies_tab-fieldname '=' <f>
                  into log_ar-line.
        append log_ar.
      endif.
    endloop.
  endloop.
  log_ar-line = space. append log_ar.
*
*
  select single * from rfcdes where rfcdest = i_screp-rfc_dest.
  if sy-subrc = 0.
    perform ddif_fieldinfo_get tables dfies_tab using 'RFCDES'.
    loop at dfies_tab.
      assign component dfies_tab-fieldname
             of structure rfcdes to <f>.
      if <f> <> space.
        concatenate 'RFCDES-' dfies_tab-fieldname '=' <f>
                  into log_ar-line.
        append log_ar.
      endif.
    endloop.
*
  endif.
*
  if i_screp-crep_type = scmst_crtyp_http.
*
    data:
      server_pversion(10).
*
    call function 'FUNCTION_EXISTS'
         exporting
              funcname           = 'SCMS_HTTP_SERVER_INFO'
         exceptions
              function_not_exist = 1
              others             = 2.
    if sy-subrc = 0.
      call function 'SCMS_HTTP_SERVER_INFO'
           exporting
                crep_id                    = i_screp-crep_id
           importing
*               SERVER_STATUS              =
*               SERVER_VENDOR              =
*               SERVER_BUILD               =
*               SERVER_TIME                =
*               SERVER_DATE                =
*               SERVER_STATUS_DESCRIPTION  =
                server_pversion            = server_pversion
*               CONTREP_DESCRIPTION        =
*               CONTREP_STATUS             =
*               CONTREP_STATUS_DESCRIPTION =
           exceptions
                error_http                 = 1
                others                     = 2
                .
      if sy-subrc = 0.
        if server_pversion <> i_screp-version.
          if server_pversion lt i_screp-version.
            concatenate 'ERROR-VERSION' '=' i_screp-version
                        '(' server_pversion ')'
                  into log_ar-line.
          else.
            concatenate 'WARNING-VERSION' '=' i_screp-version
                        '(' server_pversion ')'
                  into log_ar-line.
          endif.
          append log_ar.
        endif.
      endif.
    endif.
  endif.
*
  perform write_log_ar.
endloop.
*
*
*
*---------------------------------------------------------------------*
*       FORM DDIF_FIELDINFO_GET                                       *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  DFIES_TAB                                                     *
*  -->  TAB                                                           *
*---------------------------------------------------------------------*
form ddif_fieldinfo_get
     tables dfies_tab structure dfies
     using tab.
  call function 'DDIF_FIELDINFO_GET'
       exporting
            tabname        = tab
       tables
            dfies_tab      = dfies_tab
       exceptions
            not_found      = 1
            internal_error = 2
            others         = 3.
endform.
*
*---------------------------------------------------------------------*
*       FORM WRITE_LOG_AR                                             *
*---------------------------------------------------------------------*
form write_log_ar.
  delete dataset log_ar_path.
  open dataset log_ar_path for output in text mode encoding non-unicode.
  if sy-subrc <> 0.
    write: / 'Cannot open', log_ar_path intensified, '!'.
    exit.
  endif.
  log_ar-line = '#'.
  log_ar-line+2 = sy-repid.
  transfer log_ar to log_ar_path.
  loop at log_ar.
    transfer log_ar to log_ar_path.
  endloop.
  close dataset log_ar_path.
endform.
