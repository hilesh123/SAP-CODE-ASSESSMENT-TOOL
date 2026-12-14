REPORT ZBV_AR41.
TABLES: RFCDES, RFCDOC.
TABLES: TOAAR, TOASR.
*
* Archivcustomizing SAP Walldorf (2.1 - 2.2)
* Bertram Vielsack 16.07.98
*
PARAMETER:
  ARCTEXT  LIKE TOASR-OBJECTTEXT,
  ARCHIVID LIKE TOAAR-ARCHIV_ID,
  HOST     LIKE TOAAR-RPC_HOST,
  PROTOCOL LIKE TOAAR-PROTOKOLL,
  VERSION  LIKE TOAAR-VERSION,
  PATHA    LIKE TOAAR-ARCHIVPATH,
  PATHB    LIKE TOAAR-BASICPATH.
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
  GWOPT(50) LOWER CASE.
*
* RFC-Destination
IF RFCDEST <> SPACE.
  RFCDES-RFCDEST        = RFCDEST.
  RFCDES-RFCTYPE        = 'T'.
*
  PERFORM CONCATENATE2 USING   'H=' GWHOST
         RFCDES-RFCOPTIONS.
  IF HOST <> SPACE OR GWSERV <> SPACE.
    PERFORM CONCATENATE5 USING
            RFCDES-RFCOPTIONS  ',G=' HOST ',g=' GWSERV
            RFCDES-RFCOPTIONS.
  ENDIF.
  PERFORM CONCATENATE4 USING
          RFCDES-RFCOPTIONS    ',N=' RFCPROG ','
          RFCDES-RFCOPTIONS.
  IF GWOPT <> SPACE.
    PERFORM CONCATENATE3 USING
            RFCDES-RFCOPTIONS GWOPT ','
            RFCDES-RFCOPTIONS.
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
      VERSION '' 'X'.
ELSEIF RPC <> SPACE.
*- RPC
  PERFORM MODIFY_TOAAR USING
      ARCHIVID PATHA PATHB PROTOCOL HOST RPC
      VERSION 'X' ''.
ENDIF.
*
*
TOASR-LANGUAGE = SY-LANGU.
TOASR-ARCHIV_ID = ARCHIVID.
TOASR-OBJECTTEXT = ARCTEXT.
MODIFY TOASR.
*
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
*---------------------------------------------------------------------*
FORM MODIFY_TOAAR USING
     ARCHIV_ID ARCHIVPATH BASICPATH PROTOKOLL RPC_HOST RPC_SERVIC
     VERSION RPC RFC.
  DATA:
    SPOOLOP LIKE SY-OPSYS,
    SPOOLSERVER LIKE RFCDES-RFCDEST,
    RFCSI       LIKE RFCSI,
    LOGICAL_FILENAME LIKE  FILENAME-FILEINTERN.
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
  MODIFY TOAAR.
ENDFORM.
*
FORM CONCATENATE2 USING ARG1 ARG2 DEST.
  PERFORM CONCATENATE6 USING ARG1 ARG2 SPACE SPACE SPACE SPACE DEST.
ENDFORM.
*
FORM CONCATENATE3 USING ARG1 ARG2 ARG3 DEST.
  PERFORM CONCATENATE6 USING ARG1 ARG2 ARG3 SPACE SPACE SPACE DEST.
ENDFORM.
*
FORM CONCATENATE4 USING ARG1 ARG2 ARG3 ARG4 DEST.
  PERFORM CONCATENATE6 USING ARG1 ARG2 ARG3 ARG4 SPACE SPACE DEST.
ENDFORM.
*
FORM CONCATENATE5 USING ARG1 ARG2 ARG3 ARG4 ARG5 DEST.
  PERFORM CONCATENATE6 USING ARG1 ARG2 ARG3 ARG4 ARG5 SPACE DEST.
ENDFORM.
*
FORM CONCATENATE6 USING ARG1 ARG2 ARG3 ARG4 ARG5 ARG6 DEST.
DATA:
  POS TYPE I, LEN TYPE I, LEN2 TYPE I.
FIELD-SYMBOLS: <F>.
*
  POS = 0.
  DESCRIBE FIELD DEST LENGTH LEN IN CHARACTER MODE.
*
  DEST = SPACE.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG1.
  LEN2 = STRLEN( ARG1 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG2.
  LEN2 = STRLEN( ARG2 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG3.
  LEN2 = STRLEN( ARG3 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG4.
  LEN2 = STRLEN( ARG4 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG5.
  LEN2 = STRLEN( ARG5 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG6.
ENDFORM.
