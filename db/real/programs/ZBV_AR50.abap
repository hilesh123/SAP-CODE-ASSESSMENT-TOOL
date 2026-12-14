report zbv_ar50.
*
* Archivcustomizing SAP Walldorf (4.0)
* Bertram Vielsack 16.07.98
*
* Bertram Vielsack 29.07.98
* Fallback sy-opsys
*
* Bertram Vielsack 01.08.00
* Neue Variante f r Unicode
*
* Susanne Decker 30.11.01
* Flag RFC_SRV gesetzt, wenn RFC-Programm sich beim SAP-GW registriert
*
* Egon Lehmann 18.09.2002
* missing case handling for HTTP
*
tables: rfcdes, rfcdoc.
tables: toaar, toasr.
tables: filenameci, filetextci, filepath, pathtext, path, *filesys.
tables: tsp03d.
*
parameter:
  arctext  like toasr-objecttext,
  archivid like toaar-archiv_id,
  host     like toaar-rpc_host,
  protocol like toaar-protokoll,
  version  like toaar-version,
  patha    like toaar-archivpath,
  pathb    like toaar-basicpath,
  pathsp   like toaar-spoolpath.
selection-screen skip 1.
*
parameter:
  rpc      like toaar-rpc_servic.
selection-screen skip 1.
*
parameter:
  rfctext(50) lower case,
  rfcdest  like rfcdes-rfcdest,
  rfcprog(50) lower case,
  gwhost(50) lower case,
  gwserv(50) lower case,
  gwopt(50) lower case,
  rfc_srv(1).
selection-screen skip 1.
*
parameter:
  pathf    like toaar-filedirect.
selection-screen skip 1.
*
parameter:
  script   like scms_screp-http_scrpt.
selection-screen skip 1.
*
parameter:
  texta(100) lower case,
  lfuxa(100) lower case,
  lfnta(100) lower case,
  textb(100) lower case,
  lfuxb(100) lower case,
  lfntb(100) lower case.
*
data:
  timestamp like ttzdata-timestamp,
  user like toaar-crea_user,
  lfa(1), lfb(1).
*
* logische Dateinamen
if lfnta = space and lfuxa = space. lfa = space. else. lfa = 'X'. endif.
if lfntb = space and lfuxb = space. lfb = space. else. lfb = 'X'. endif.
*
perform modify_filenameci using patha '' 'BIN' 'BC' patha lfa.
perform modify_filenameci using pathb '' 'BIN' 'BC' pathb lfb.
*
perform modify_filetextci using sy-langu patha texta lfa.
perform modify_filetextci using sy-langu pathb textb lfb.
*
perform modify_filepath using patha lfa.
perform modify_filepath using pathb lfb.
*
perform modify_pathtext using sy-langu patha texta lfa.
perform modify_pathtext using sy-langu pathb textb lfb.
*
perform modify_path using patha 'UNIX' lfuxa lfa.
perform modify_path using pathb 'UNIX' lfuxb lfb.
*
perform modify_path using patha 'AS/400' lfuxa lfa.
perform modify_path using pathb 'AS/400' lfuxb lfb.
*
perform modify_path using patha 'WINDOWS NT' lfnta lfa.
perform modify_path using pathb 'WINDOWS NT' lfntb lfb.
*
perform modify_path using patha 'DOS' lfnta lfa.
perform modify_path using pathb 'DOS' lfntb lfb.
*
*
* RFC-Destination
if rfcdest <> space.
  rfcdes-rfcdest        = rfcdest.
  rfcdes-rfctype        = 'T'.
* Registrierung als Service
  if rfc_srv = 'X'.
    rfcdes-rfcoptions = 'H=%%RFCSERVER%%'.
    if gwhost <> space or gwserv <> space.
     concatenate rfcdes-rfcoptions  ',G=' gwhost ',g=' gwserv ',i=Y' ','
             into rfcdes-rfcoptions.
    endif.
* Anstarten des Programms
  else.
    concatenate                      'H=' gwhost
           into rfcdes-rfcoptions.
    if host <> space or gwserv <> space.
      concatenate rfcdes-rfcoptions  ',G=' host ',g=' gwserv
             into rfcdes-rfcoptions.
    endif.
  endif.
  concatenate rfcdes-rfcoptions    ',N=' rfcprog ','
         into rfcdes-rfcoptions.
  if gwopt <> space.
    concatenate rfcdes-rfcoptions gwopt ',' into rfcdes-rfcoptions.
  endif.
  modify rfcdes.
*
  rfcdoc-rfclang = sy-langu.
  rfcdoc-rfcdest = rfcdest.
  rfcdoc-rfcdoc1 = rfctext.
  modify rfcdoc.
endif.
*
*
* Archiv
*
if rfcdest <> space.
*- RFC
  perform modify_toaar using
      archivid patha pathb protocol space rfcdest
      version 'F' space pathsp.
elseif script <> space.
*- HTTP
  perform modify_toaar using
      archivid patha pathb protocol host rpc
      version 'H' space pathsp.
elseif rpc <> space.
*- RPC
  perform modify_toaar using
      archivid patha pathb protocol host rpc
      version 'P' space pathsp.
else.
*- FILE
  perform modify_toaar using
      archivid patha pathb protocol space space
      version 'F' pathf pathsp.
endif.
*
*
toasr-language = sy-langu.
toasr-archiv_id = archivid.
toasr-objecttext = arctext.
modify toasr.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_FILENAMECI                                        *
*---------------------------------------------------------------------*
form modify_filenameci using
  fileintern fileextern fileformat appli_tr01 pathintern lf.
  filenameci-fileintern = fileintern.
  filenameci-fileextern = fileextern.
  filenameci-fileformat = fileformat.
  filenameci-appli_tr01 = appli_tr01.
  filenameci-pathintern = pathintern.
  if lf = space.
    delete filenameci.
  else.
    modify filenameci.
  endif.
endform.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_FILETEXTCI                                        *
*---------------------------------------------------------------------*
form modify_filetextci using langu fileintern filename lf.
  filetextci-langu       = langu.
  filetextci-fileintern  = fileintern.
  filetextci-filename    = filename.
  if lf = space.
    delete filetextci.
  else.
    modify filetextci.
  endif.
endform.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_FILEPATH                                          *
*---------------------------------------------------------------------*
form modify_filepath using pathintern lf.
  filepath-pathintern = pathintern.
  if lf = space.
    delete filepath.
  else.
    modify filepath.
  endif.
endform.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_PATHTEXT                                          *
*---------------------------------------------------------------------*
form modify_pathtext using language pathintern pathname lf.
  pathtext-language   = language.
  pathtext-pathintern = pathintern.
  pathtext-pathname   = pathname.
  if lf = space.
    delete pathtext.
  else.
    modify pathtext.
  endif.
endform.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_PATH                                              *
*---------------------------------------------------------------------*
form modify_path using pathintern filesys pathextern lf.
  select single * from *filesys where filesys = filesys.
  if sy-subrc = 0 and lf = 'X'.
    path-pathintern = pathintern.
    path-filesys    = filesys.
    path-pathextern = pathextern.
    modify path.
  else.
    delete path.
  endif.
endform.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_TOAAR                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ARCHIV_ID                                                     *
*  -->  ARCHIVPATH                                                    *
*  -->  BASICPATH                                                     *
*  -->  PROTOKOLL                                                     *
*  -->  RPC_HOST                                                      *
*  -->  RPC_SERVIC                                                    *
*  -->  VERSION                                                       *
*  -->  RPC                                                           *
*  -->  RFC                                                           *
*  -->  FILES                                                         *
*  -->  FILEDIRECT                                                    *
*  -->  SPOOLPATH                                                     *
*---------------------------------------------------------------------*
form modify_toaar using
     archiv_id archivpath basicpath protokoll rpc_host rpc_servic
     version com filedirect spoolpath.
  data:
    spoolop like sy-opsys,
    spoolserver like rfcdes-rfcdest,
    rfcsi       like rfcsi,
    logical_filename like  filename-fileintern.
*
  if spoolpath = '(AUTO)'.
    select * from tsp03d up to 1 rows where paarchiver = 'A'.
    endselect.
    if sy-subrc = 0.
      spoolserver = tsp03d-pamsserver.
      call function 'RFC_SYSTEM_INFO' destination spoolserver
         importing
              rfcsi_export       = rfcsi
         exceptions
              others             = 1.
      spoolop = rfcsi-rfcopsys.
    endif.
    if spoolop = space.
      spoolop = sy-opsys.
    endif.
    logical_filename = basicpath.
    call function 'FILE_GET_NAME'
         exporting
*             CLIENT                  = SY-MANDT
              logical_filename        = logical_filename
              operating_system        = spoolop
*             PARAMETER_1             = ' '
*             PARAMETER_2             = ' '
*             USE_PRESENTATION_SERVER = ' '
*             WITH_FILE_EXTENSION     = ' '
*             USE_BUFFER              = ' '
         importing
*             EMERGENCY_FLAG          =
*             FILE_FORMAT             =
              file_name               = spoolpath
         exceptions
              file_not_found          = 1
              others                  = 2
              .
    if sy-subrc <> 0.
      spoolpath = basicpath.
    endif.
  endif.
*
  call function 'TZ_UTC_SYSTEMCLOCK'
       importing
*         UTC_DATE      =
*         UTC_TIME      =
            utc_timestamp = timestamp
       exceptions
            others        = 1.
  user = sy-uname.
  translate user using ' _'.
*
  select single * from toaar where archiv_id = archivid.
  toaar-archiv_id  = archiv_id.
  toaar-interface  = 'archlink'.
*toaar-scan_id    = scan_id.
*toaar-archivname = archivname.
  toaar-archivpath = archivpath.
  toaar-basicpath  = basicpath.
*toaar-archiv_sna = archiv_sna.
*toaar-functions  = functions.
*toaar-in_version = in_version.
  toaar-protokoll  = protokoll.
  toaar-rpc_host   = rpc_host.
  toaar-rpc_servic = rpc_servic.
  toaar-version    = version.
*toaar-viewer     = viewer.
*toaar-viewoption = viewoption.
  case com.
    when 'F'.
      toaar-rfc   = 'X'.
    when 'H'.
      toaar-http  = 'X'.
    when 'P'.
      toaar-rpc   = 'X'.
    when 'F'.
      toaar-files = 'X'.
    when others.
      toaar-rfc   = ' '.
      toaar-http  = ' '.
      toaar-rpc   = ' '.
      toaar-files = ' '.
  endcase.
  toaar-filedirect = filedirect.
  toaar-spoolpath  = spoolpath.
  if toaar-crea_user = space.
    toaar-crea_user  = user.
    toaar-crea_time  = timestamp.
  endif.
  toaar-chng_user  = user.
  toaar-chng_time  = timestamp.
  modify toaar.
endform.
