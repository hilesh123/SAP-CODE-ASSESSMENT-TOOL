REPORT ZBV_AR40.
*
* Archivcustomizing SAP Walldorf (4.0)
* Bertram Vielsack 16.07.98
*
* Bertram Vielsack 29.07.98
* Fallback sy-opsys
*
* Susanne Decker 30.11.01
* Flag RFC_SRV gesetzt, wenn RFC-Programm sich beim SAP-GW registriert
*
TABLES: RFCDES, RFCDOC.
TABLES: TOAAR, TOASR.
TABLES: FILENAMECI, FILETEXTCI, FILEPATH, PATHTEXT, PATH, *FILESYS.
TABLES: TSP03D.
*
PARAMETER:
  ARCTEXT  LIKE TOASR-OBJECTTEXT,
  ARCHIVID LIKE TOAAR-ARCHIV_ID,
  HOST     LIKE TOAAR-RPC_HOST,
  PROTOCOL LIKE TOAAR-PROTOKOLL,
  VERSION  LIKE TOAAR-VERSION,
  PATHA    LIKE TOAAR-ARCHIVPATH,
  PATHB    LIKE TOAAR-BASICPATH,
  PATHSP   LIKE TOAAR-SPOOLPATH.
SELECTION-SCREEN SKIP 1.
*
PARAMETER:
  RPC      LIKE TOAAR-RPC_SERVIC.
SELECTION-SCREEN SKIP 1.
*
PARAMETER:
  RFCTEXT(50) LOWER CASE,
  RFCDEST  LIKE RFCDES-RFCDEST,
  RFCPROG(50) LOWER CASE,
  GWHOST(50) LOWER CASE,
  GWSERV(50) LOWER CASE,
  GWOPT(50) LOWER CASE,
  RFC_SRV(1).
SELECTION-SCREEN SKIP 1.
*
PARAMETER:
  PATHF    LIKE TOAAR-FILEDIRECT.
SELECTION-SCREEN SKIP 1.
*
PARAMETER:
  TEXTA(100) LOWER CASE,
  LFUXA(100) LOWER CASE,
  LFNTA(100) LOWER CASE,
  TEXTB(100) LOWER CASE,
  LFUXB(100) LOWER CASE,
  LFNTB(100) LOWER CASE.
*
DATA:
  TIMESTAMP LIKE TTZDATA-TIMESTAMP,
  USER LIKE TOAAR-CREA_USER,
  LFA(1), LFB(1).
*
* logische Dateinamen
IF LFNTA = SPACE AND LFUXA = SPACE. LFA = SPACE. ELSE. LFA = 'X'. ENDIF.
IF LFNTB = SPACE AND LFUXB = SPACE. LFB = SPACE. ELSE. LFB = 'X'. ENDIF.
*
PERFORM MODIFY_FILENAMECI USING PATHA '' 'BIN' 'BC' PATHA LFA.
PERFORM MODIFY_FILENAMECI USING PATHB '' 'BIN' 'BC' PATHB LFB.
*
PERFORM MODIFY_FILETEXTCI USING SY-LANGU PATHA TEXTA LFA.
PERFORM MODIFY_FILETEXTCI USING SY-LANGU PATHB TEXTB LFB.
*
PERFORM MODIFY_FILEPATH USING PATHA LFA.
PERFORM MODIFY_FILEPATH USING PATHB LFB.
*
PERFORM MODIFY_PATHTEXT USING SY-LANGU PATHA TEXTA LFA.
PERFORM MODIFY_PATHTEXT USING SY-LANGU PATHB TEXTB LFB.
*
PERFORM MODIFY_PATH USING PATHA 'UNIX' LFUXA LFA.
PERFORM MODIFY_PATH USING PATHB 'UNIX' LFUXB LFB.
*
PERFORM MODIFY_PATH USING PATHA 'AS/400' LFUXA LFA.
PERFORM MODIFY_PATH USING PATHB 'AS/400' LFUXB LFB.
*
PERFORM MODIFY_PATH USING PATHA 'WINDOWS NT' LFNTA LFA.
PERFORM MODIFY_PATH USING PATHB 'WINDOWS NT' LFNTB LFB.
*
PERFORM MODIFY_PATH USING PATHA 'DOS' LFNTA LFA.
PERFORM MODIFY_PATH USING PATHB 'DOS' LFNTB LFB.
*
*
* RFC-Destination
IF RFCDEST <> SPACE.
  RFCDES-RFCDEST        = RFCDEST.
  RFCDES-RFCTYPE        = 'T'.
* Registrierung als Service
  IF RFC_SRV = 'X'.
    RFCDES-RFCOPTIONS = 'H=%%RFCSERVER%%'.
    IF GWHOST <> SPACE OR GWSERV <> SPACE.
     CONCATENATE RFCDES-RFCOPTIONS  ',G=' GWHOST ',g=' GWSERV ',i=Y' ','
             INTO RFCDES-RFCOPTIONS.
    ENDIF.
* Anstarten des Programms
  ELSE.
    CONCATENATE                      'H=' GWHOST
           INTO RFCDES-RFCOPTIONS.
    IF HOST <> SPACE OR GWSERV <> SPACE.
      CONCATENATE RFCDES-RFCOPTIONS  ',G=' HOST ',g=' GWSERV
             INTO RFCDES-RFCOPTIONS.
    ENDIF.
  ENDIF.
  CONCATENATE RFCDES-RFCOPTIONS    ',N=' RFCPROG ','
         INTO RFCDES-RFCOPTIONS.
  IF GWOPT <> SPACE.
    CONCATENATE RFCDES-RFCOPTIONS GWOPT ',' INTO RFCDES-RFCOPTIONS.
  ENDIF.
  MODIFY RFCDES.
*
  RFCDOC-RFCLANG = SY-LANGU.
  RFCDOC-RFCDEST = RFCDEST.
  RFCDOC-RFCDOC1 = RFCTEXT.
  MODIFY RFCDOC.
ENDIF.
*
*
* Archiv
*
IF RFCDEST <> SPACE.
*- RFC
  PERFORM MODIFY_TOAAR USING
      ARCHIVID PATHA PATHB PROTOCOL SPACE RFCDEST
      VERSION '' 'X' '' SPACE PATHSP.
ELSEIF RPC <> SPACE.
*- RPC
  PERFORM MODIFY_TOAAR USING
      ARCHIVID PATHA PATHB PROTOCOL HOST RPC
      VERSION 'X' '' '' SPACE PATHSP.
ELSE.
*- FILE
  PERFORM MODIFY_TOAAR USING
      ARCHIVID PATHA PATHB PROTOCOL SPACE SPACE
      VERSION '' '' 'X' PATHF PATHSP.
ENDIF.
*
*
TOASR-LANGUAGE = SY-LANGU.
TOASR-ARCHIV_ID = ARCHIVID.
TOASR-OBJECTTEXT = ARCTEXT.
MODIFY TOASR.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_FILENAMECI                                        *
*---------------------------------------------------------------------*
FORM MODIFY_FILENAMECI USING
  FILEINTERN FILEEXTERN FILEFORMAT APPLI_TR01 PATHINTERN LF.
  FILENAMECI-FILEINTERN = FILEINTERN.
  FILENAMECI-FILEEXTERN = FILEEXTERN.
  FILENAMECI-FILEFORMAT = FILEFORMAT.
  FILENAMECI-APPLI_TR01 = APPLI_TR01.
  FILENAMECI-PATHINTERN = PATHINTERN.
  IF LF = SPACE.
    DELETE FILENAMECI.
  ELSE.
    MODIFY FILENAMECI.
  ENDIF.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_FILETEXTCI                                        *
*---------------------------------------------------------------------*
FORM MODIFY_FILETEXTCI USING LANGU FILEINTERN FILENAME LF.
  FILETEXTCI-LANGU       = LANGU.
  FILETEXTCI-FILEINTERN  = FILEINTERN.
  FILETEXTCI-FILENAME    = FILENAME.
  IF LF = SPACE.
    DELETE FILETEXTCI.
  ELSE.
    MODIFY FILETEXTCI.
  ENDIF.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_FILEPATH                                          *
*---------------------------------------------------------------------*
FORM MODIFY_FILEPATH USING PATHINTERN LF.
  FILEPATH-PATHINTERN = PATHINTERN.
  IF LF = SPACE.
    DELETE FILEPATH.
  ELSE.
    MODIFY FILEPATH.
  ENDIF.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_PATHTEXT                                          *
*---------------------------------------------------------------------*
FORM MODIFY_PATHTEXT USING LANGUAGE PATHINTERN PATHNAME LF.
  PATHTEXT-LANGUAGE   = LANGUAGE.
  PATHTEXT-PATHINTERN = PATHINTERN.
  PATHTEXT-PATHNAME   = PATHNAME.
  IF LF = SPACE.
    DELETE PATHTEXT.
  ELSE.
    MODIFY PATHTEXT.
  ENDIF.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM MODIFY_PATH                                              *
*---------------------------------------------------------------------*
FORM MODIFY_PATH USING PATHINTERN FILESYS PATHEXTERN LF.
  SELECT SINGLE * FROM *FILESYS WHERE FILESYS = FILESYS.
  IF SY-SUBRC = 0 AND LF = 'X'.
    PATH-PATHINTERN = PATHINTERN.
    PATH-FILESYS    = FILESYS.
    PATH-PATHEXTERN = PATHEXTERN.
    MODIFY PATH.
  ELSE.
    DELETE PATH.
  ENDIF.
ENDFORM.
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
FORM MODIFY_TOAAR USING
     ARCHIV_ID ARCHIVPATH BASICPATH PROTOKOLL RPC_HOST RPC_SERVIC
     VERSION RPC RFC FILES FILEDIRECT SPOOLPATH.
  DATA:
    SPOOLOP LIKE SY-OPSYS,
    SPOOLSERVER LIKE RFCDES-RFCDEST,
    RFCSI       LIKE RFCSI,
    LOGICAL_FILENAME LIKE  FILENAME-FILEINTERN.
*
  IF SPOOLPATH = '(AUTO)'.
    SELECT * FROM TSP03D UP TO 1 ROWS WHERE PAARCHIVER = 'A'.
    ENDSELECT.
    IF SY-SUBRC = 0.
      SPOOLSERVER = TSP03D-PAMSSERVER.
      CALL FUNCTION 'RFC_SYSTEM_INFO' DESTINATION SPOOLSERVER
         IMPORTING
              RFCSI_EXPORT       = RFCSI
         EXCEPTIONS
              OTHERS             = 1.
      SPOOLOP = RFCSI-RFCOPSYS.
    ENDIF.
    IF SPOOLOP = SPACE.
      SPOOLOP = SY-OPSYS.
    ENDIF.
    LOGICAL_FILENAME = BASICPATH.
    CALL FUNCTION 'FILE_GET_NAME'
         EXPORTING
*             CLIENT                  = SY-MANDT
              LOGICAL_FILENAME        = LOGICAL_FILENAME
              OPERATING_SYSTEM        = SPOOLOP
*             PARAMETER_1             = ' '
*             PARAMETER_2             = ' '
*             USE_PRESENTATION_SERVER = ' '
*             WITH_FILE_EXTENSION     = ' '
*             USE_BUFFER              = ' '
         IMPORTING
*             EMERGENCY_FLAG          =
*             FILE_FORMAT             =
              FILE_NAME               = SPOOLPATH
         EXCEPTIONS
              FILE_NOT_FOUND          = 1
              OTHERS                  = 2
              .
    IF SY-SUBRC <> 0.
      SPOOLPATH = BASICPATH.
    ENDIF.
  ENDIF.
*
  CALL FUNCTION 'TZ_UTC_SYSTEMCLOCK'
       IMPORTING
*         UTC_DATE      =
*         UTC_TIME      =
            UTC_TIMESTAMP = TIMESTAMP
       EXCEPTIONS
            OTHERS        = 1.
  USER = SY-UNAME.
  TRANSLATE USER USING ' _'.
*
  SELECT SINGLE * FROM TOAAR WHERE ARCHIV_ID = ARCHIVID.
  TOAAR-ARCHIV_ID  = ARCHIV_ID.
  TOAAR-INTERFACE  = 'archlink'.
*toaar-scan_id    = scan_id.
*toaar-archivname = archivname.
  TOAAR-ARCHIVPATH = ARCHIVPATH.
  TOAAR-BASICPATH  = BASICPATH.
*toaar-archiv_sna = archiv_sna.
*toaar-functions  = functions.
*toaar-in_version = in_version.
  TOAAR-PROTOKOLL  = PROTOKOLL.
  TOAAR-RPC_HOST   = RPC_HOST.
  TOAAR-RPC_SERVIC = RPC_SERVIC.
  TOAAR-VERSION    = VERSION.
*toaar-viewer     = viewer.
*toaar-viewoption = viewoption.
  TOAAR-RPC        = RPC.
  TOAAR-RFC        = RFC.
  TOAAR-FILES      = FILES.
  TOAAR-FILEDIRECT = FILEDIRECT.
  TOAAR-SPOOLPATH  = SPOOLPATH.
  IF TOAAR-CREA_USER = SPACE.
    TOAAR-CREA_USER  = USER.
    TOAAR-CREA_TIME  = TIMESTAMP.
  ENDIF.
  TOAAR-CHNG_USER  = USER.
  TOAAR-CHNG_TIME  = TIMESTAMP.
  MODIFY TOAAR.
ENDFORM.
