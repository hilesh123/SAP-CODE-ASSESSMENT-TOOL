REPORT ZBV_AR00.
*
* Archivcustomizing SAP Walldorf (Main)
* Bertram Vielsack 16.07.98
*
* Bertram Vielsack 20.07.98
* Auswertung von Profile-Parametern
*
* Bertram Vielsack 23.07.98
* neue Kommando: NOTNEW, OPSYS
*
* Bertram Vielsack 27.07.98
* dbhost in Pfad f r Logdatei
* neue Kommandos DBHOST und NODBHOST
* infos zu verf gbaren Servern
*
* Bertram Vielsack 27.07.98
* upload von: ZBV_AR01,_AR02,_AR03,_AR21,_AR30,_AR40,_AR45,_AR46
* bei sy-batch = 'X'
*
* Bertram Vielsack 29.07.98
* neu ZBV_AR31
*
* Bertram Vielsack 07.08.98
* ZBV_AR31 erst ab 3.1H (zu 3.1G gibt es noch keinen Spoolpfad)
*
* Bertram Vielsack 11.08.98
* Ermittlung master f r Training und Kommando MASTER
*
* Bertram Vielsack 01.09.98
* Ermittlung codepage
*
* Bertram Vielsack 30.09.98
* Anpassung an neues Customizing Tabellen CREP*
*
* Bertram Vielsack 01.10.98
* Fehler in check_table_exists korrigiert
*
* Bertram Vielsack 16.03.99
* Syntax Rel. 2.1 ('SXPG_PROFILE_PARAMETER_GET' nicht verwenden)
*
* Bertram Vielsack 22.07.99/26.07.99
* Workarround (NEW-PAGE PRINT ON ..), siehe VER02502
*
* Bertram Vielsack 10.07.99
* Neue Variable ShHost f r unqualifizierten HOST
*
* Bertram Vielsack / Egon Lehmann 24.11.00
* Ausf hrliches Logging nur noch manuell (Parameter LOGALL)
* Kommandoo MOVE auch mehrfach m glich
* Kommandoo MASTER auch mehrfach m glich
* Zeilenendekommentare mit #
* neues Kommando TEXT
*
*Susanne Decker 20.11.01
*neues Kommando NO_SIG f r Signatur HTTP-Archiv
*
* Susanne Decker 30.11.01
* Flag RFC_SRV gesetzt, wenn RFC-Programm sich beim SAP-GW registriert
*
PARAMETER:
  BATCH  LIKE SY-BATCH DEFAULT 'X',
  TEST   LIKE SY-INPUT DEFAULT ' ',
  LOGALL LIKE SY-INPUT DEFAULT ' '.
*
FIELD-SYMBOLS: <HEX>, <V>, <LINE>.
*
TABLES: TOAAR, TOAOM.
*
DATA:
  DIR_PATH(200),
  CFG_PATH(200),
  LOG_PATH(200),
  LOG_AR_PATH(200),
*  DBHOST LIKE TPFYVALUE-VALUE,
  DBHOST(200),
  LINE(200),
  ARG1(200), ARG2(200), ARG3(200), ARG4(200), ARG5(200), ARG6(200),
  REST(200),
  HEX TYPE X,
  INT_TAB TYPE I VALUE 9,
  HEX_TAB(1),
  LEN TYPE I,
  MAX_VERSION LIKE TOAAR-VERSION,
  MASTER LIKE SY-SYSID,
  MASTER_COUNT TYPE I,
  CODEPAGE LIKE TCP00-CPCODEPAGE,
*
  BEGIN OF DATA,
    VALID       LIKE SY-INPUT,
    MASTER      LIKE SY-INPUT,
    BATCH       LIKE SY-BATCH,
    ARCHIV_ID   LIKE TOAV0-ARCHIV_ID,
    ARCHIV_TEXT LIKE TOASR-OBJECTTEXT,
    HOST        LIKE TOAAR-RPC_HOST,
    SHHOST      LIKE TOAAR-RPC_HOST,
    RPC         LIKE TOAAR-RPC_SERVIC,
    FILE_PATH(20),                     "TOAAR-FILEDIRECT,
    RFCDEST     LIKE RFCDES-RFCDEST,
    RFCPROG(50),
    RFCTEXT(50),
    RFC_SRV(1),
    PROTOCOL      LIKE TOAAR-PROTOKOLL,
    VERSION       LIKE TOAAR-VERSION,
    PATHA         LIKE TOAAR-ARCHIVPATH,
    PATHB         LIKE TOAAR-BASICPATH,
    PATHSP(70),                        " TOAAR-SPOOLPATH,
    TEXTA(200),
    TEXTB(200),
    LFUXA(100),
    LFNTA(100),
    LFNTB(100),
    LFUXB(100),
    GWHOST(100),
    GWSERV(100),
    GWOPT(100),
    SCRIPT(100),
    NO_SIG(20),
  END OF DATA,
*
  BEGIN OF MOVE OCCURS 1,
    OLDARC      LIKE TOAV0-ARCHIV_ID,
    STA1(1), STA2(1), STA3(1),
  END OF MOVE,
*
  BEGIN OF LOG OCCURS 1,
    LINE(255),
  END OF LOG,
*
  BEGIN OF LIST OCCURS 1,
    ARCHIV_ID LIKE TOAAR-ARCHIV_ID,
  END OF LIST.
*
DATA:  BEGIN OF SVLIST OCCURS 1.
        INCLUDE STRUCTURE MSXXLIST.
DATA:  END OF SVLIST.
*
DATA: PARAMS LIKE PRI_PARAMS.
*
IF SY-BATCH = 'X'.
  SUBMIT ZVUJREPR TO SAP-SPOOL
         WITHOUT SPOOL DYNPRO
         WITH REPNA0   = 'ZBV_AR01'
         WITH REPNA1   = 'ZBV_AR02'
         WITH REPNA2   = 'ZBV_AR03'
         WITH REPNA3   = 'ZBV_AR04'
         WITH MAIL     = 'N'
         COVER TEXT
  '@2U@ (..) ZBV_AR01,_AR02,_AR03,_AR04'
         DATASET EXPIRATION 5
         DEPARTMENT 'Basis BPT'
         DESTINATION 'WD01'
         IMMEDIATELY ' '
         LAYOUT 'X_65_80'
         LINE-COUNT 65
         LINE-SIZE 80
         NEW LIST IDENTIFICATION 'X'
         RECEIVER 'Bertram Vielsack'
         SAP COVER PAGE 'X'
         AND RETURN.
  SUBMIT ZVUJREPR TO SAP-SPOOL
         WITHOUT SPOOL DYNPRO
         WITH REPNA0   = 'ZBV_AR21'
         WITH REPNA1   = 'ZBV_AR30'
         WITH REPNA2   = 'ZBV_AR31'
         WITH REPNA3   = 'ZBV_AR40'
         WITH REPNA4   = 'ZBV_AR45'
         WITH REPNA5   = 'ZBV_AR46'
         WITH REPNA6   = 'ZBV_CR46'
         WITH MAIL     = 'N'
         COVER TEXT
  '@2U@ (..) ZBV_AR21,_AR30,_AR31,_AR40,_AR45,_AR46,_CR46'
         DATASET EXPIRATION 5
         DEPARTMENT 'Basis BPT'
         DESTINATION 'WD01'
         IMMEDIATELY ' '
         LAYOUT 'X_65_80'
         LINE-COUNT 65
         LINE-SIZE 80
         NEW LIST IDENTIFICATION 'X'
         RECEIVER 'Bertram Vielsack'
         SAP COVER PAGE 'X'
         AND RETURN.
*
  CALL FUNCTION 'GET_PRINT_PARAMETERS'
    EXPORTING
      MODE ='CURRENT'
      NO_DIALOG = 'X'
    IMPORTING
      OUT_PARAMETERS = PARAMS.
*
  NEW-PAGE PRINT ON NO DIALOG PARAMETERS PARAMS.
*
ENDIF.
*
WRITE: / '*** protocol: zbv_ar00 ***'.
*
CASE SY-OPSYS.
  WHEN 'Windows NT'.
    PERFORM CONCATENATE4 USING
        '\\' 'hs5000.wdf.sap-ag.de' '/sapspool/uk/pra/'
        'spool_u/ARCHIV' DIR_PATH.
  WHEN OTHERS.
    PERFORM CONCATENATE2 USING
        '/sapmnt/home2/uk/pr_admi/'
        'spool_u/ARCHIV' DIR_PATH.
ENDCASE.
*
HEX = '09'.
ASSIGN INT_TAB TO <HEX> TYPE 'C'.
HEX_TAB = cl_abap_char_utilities=>horizontal_tab.
*
IF SY-SAPRL GE '300'.
  PERFORM GET_MASTER(ZBV_AR30) USING MASTER MASTER_COUNT.
ENDIF.
*
MAX_VERSION = '00'.
MAX_VERSION+2 = SY-SAPRL(2).
*
CALL 'C_SAPGPARAM' ID 'NAME'  FIELD 'SAPDBHOST'
                   ID 'VALUE' FIELD DBHOST.
*
*CALL FUNCTION 'SXPG_PROFILE_PARAMETER_GET'
*     EXPORTING
*          PARAMETER_NAME  = 'SAPDBHOST'
*     IMPORTING
*          PARAMETER_VALUE = DBHOST.
*
PERFORM CONCATENATE3 USING DIR_PATH '/log0/' SY-SYSID LOG_PATH.
PERFORM CONCATENATE3 USING LOG_PATH '_' DBHOST LOG_PATH.
PERFORM CONCATENATE2 USING LOG_PATH '.log' LOG_PATH.
*
PERFORM CONCATENATE3 USING DIR_PATH '/' 'config' CFG_PATH.
*
OPEN DATASET CFG_PATH FOR INPUT IN TEXT MODE ENCODING DEFAULT.
IF SY-SUBRC <> 0.
  WRITE: / 'Fehler beim  ffnen'(001), CFG_PATH INTENSIFIED, '!'.
  EXIT.
ENDIF.
*
CALL FUNCTION 'SYSTEM_CODEPAGE'
     IMPORTING
          CODEPAGE = CODEPAGE.
*
PERFORM CONCATENATE2 USING 'SY-SYSID='  SY-SYSID LOG-LINE.  APPEND LOG.
PERFORM CONCATENATE2 USING 'SY-HOST='   SY-HOST  LOG-LINE.  APPEND LOG.
PERFORM CONCATENATE2 USING 'SY-SAPRL='  SY-SAPRL LOG-LINE.  APPEND LOG.
PERFORM CONCATENATE2 USING 'SY-BATCH='  SY-BATCH LOG-LINE.  APPEND LOG.
PERFORM CONCATENATE2 USING 'BATCH='     BATCH LOG-LINE.     APPEND LOG.
PERFORM CONCATENATE2 USING 'COPDEPAGE=' CODEPAGE LOG-LINE.  APPEND LOG.
IF MASTER <> SPACE.
  PERFORM CONCATENATE2 USING 'MASTER='  MASTER LOG-LINE.    APPEND LOG.
ENDIF.
*
CALL FUNCTION 'TH_SERVER_LIST'
     TABLES
          LIST           = SVLIST
     EXCEPTIONS
          NO_SERVER_LIST = 1
          OTHERS         = 2.
LOOP AT SVLIST.
  PERFORM CONCATENATE2 USING 'SERVER=' SVLIST-NAME        LOG-LINE.
  PERFORM CONCATENATE3 USING LOG-LINE ',' SVLIST-HOST     LOG-LINE.
  PERFORM CONCATENATE3 USING LOG-LINE ',' SVLIST-SERV     LOG-LINE.
  PERFORM CONCATENATE3 USING LOG-LINE ',' SVLIST-MSGTYPES LOG-LINE.
  PERFORM CONCATENATE3 USING LOG-LINE ',' SVLIST-HOSTADR  LOG-LINE.
  PERFORM CONCATENATE3 USING LOG-LINE ',' SVLIST-SERVNO   LOG-LINE.
  APPEND LOG.
ENDLOOP.
*
DO.
  READ DATASET CFG_PATH INTO LINE.
  IF SY-SUBRC <> 0.  EXIT. ENDIF.      " end of file
  CHECK LINE(1) <> '#'.                " skip comment
*
  IF LINE CA '#'.
    ASSIGN LINE+SY-FDPOS(*) TO <LINE> TYPE 'C'.
    CLEAR <LINE>.
  ENDIF.
*
  PERFORM REPLACE USING HEX_TAB SPACE LINE.
  PERFORM REPLACE2 USING '(Host)' DATA-HOST       LINE.
  PERFORM REPLACE2 USING '(ShHost)' DATA-SHHOST   LINE.
  PERFORM REPLACE2 USING '(Sid)'  SY-SYSID        LINE.
  PERFORM REPLACE2 USING '(Aid)'  DATA-ARCHIV_ID  LINE.
  PERFORM REPLACE2 USING '(Vers)' DATA-VERSION    LINE.
  PERFORM REPLACE2 USING '(Prot)' DATA-PROTOCOL   LINE.
  PERFORM REPLACE2 USING '(Dbhost)' DBHOST        LINE.
*
  CONDENSE LINE.
  PERFORM SPLIT6 USING LINE ARG1 ARG2 ARG3 ARG4 ARG5 ARG6.
  PERFORM SPLIT2 USING LINE ARG1 REST.
  CASE ARG1.
    WHEN 'PROFILE'.
      PERFORM GET_PROFILE USING ARG2.
      PERFORM GET_PROFILE USING ARG3.
      PERFORM GET_PROFILE USING ARG4.
      PERFORM GET_PROFILE USING ARG5.
      PERFORM GET_PROFILE USING ARG6.
    WHEN 'BEGIN'.
      CLEAR DATA.
      CLEAR MOVE.
      REFRESH MOVE.
    WHEN 'END'.
      IF DATA-MASTER = '-'.
        DATA-VALID = SPACE.
      ENDIF.
      IF DATA-VALID = 'X'.
        PERFORM CUSTOMIZE.
      ENDIF.
    WHEN 'SID'.
      IF SY-SYSID CP ARG2 OR
         SY-SYSID CP ARG3 OR
         SY-SYSID CP ARG4 OR
         SY-SYSID CP ARG5 OR
         SY-SYSID CP ARG6.
        DATA-VALID = 'X'.
      ENDIF.
    WHEN 'NOSID'.
      IF SY-SYSID CP ARG2 OR
         SY-SYSID CP ARG3 OR
         SY-SYSID CP ARG4 OR
         SY-SYSID CP ARG5 OR
         SY-SYSID CP ARG6.
        DATA-VALID = SPACE.
      ENDIF.
    WHEN 'NOTNEW'.
      SELECT SINGLE * FROM TOAAR WHERE ARCHIV_ID = DATA-ARCHIV_ID.
      IF SY-SUBRC <> 0.
        DATA-VALID = SPACE.
      ENDIF.
    WHEN 'OPSYS'.
      IF NOT ( SY-OPSYS CP ARG2 OR
         SY-OPSYS CP ARG3 OR
         SY-OPSYS CP ARG4 OR
         SY-OPSYS CP ARG5 OR
         SY-OPSYS CP ARG6 ).
        DATA-VALID = SPACE.
      ENDIF.
    WHEN 'MASTER'.
      IF DATA-MASTER IS INITIAL.
        DATA-MASTER = '-'.
      ENDIF.
      IF MASTER <> SPACE AND
       ( MASTER CP ARG2 OR
         MASTER CP ARG3 OR
         MASTER CP ARG4 OR
         MASTER CP ARG5 OR
         MASTER CP ARG6 ).
        DATA-MASTER = 'X'.
      ENDIF.
    WHEN 'MOVE'.
      MOVE-OLDARC = ARG2.
      MOVE-STA1 = ARG3.
      MOVE-STA2 = ARG4.
      MOVE-STA3 = ARG5.
      APPEND MOVE.
    WHEN 'DBHOST'.
      IF NOT ( DBHOST CP ARG2 OR
         DBHOST CP ARG3 OR
         DBHOST CP ARG4 OR
         DBHOST CP ARG5 OR
         DBHOST CP ARG6 ).
        DATA-VALID = SPACE.
      ENDIF.
    WHEN 'NODBHOST'.
      IF DBHOST CP ARG2 OR
         DBHOST CP ARG3 OR
         DBHOST CP ARG4 OR
         DBHOST CP ARG5 OR
         DBHOST CP ARG6.
        DATA-VALID = SPACE.
      ENDIF.
    WHEN 'REL'.
      IF NOT ( SY-SAPRL CP ARG2 OR
         SY-SAPRL CP ARG3 OR
         SY-SAPRL CP ARG4 OR
         SY-SAPRL CP ARG5 OR
         SY-SAPRL CP ARG6 ).
        DATA-VALID = SPACE.
      ENDIF.
    WHEN 'ARCHIV'.
      DATA-ARCHIV_ID = ARG2.
      DATA-HOST = ARG3.
      PERFORM SPLITHOST USING ARG3 DATA-SHHOST.
      DATA-PROTOCOL = ARG4.
      IF ARG5 GT MAX_VERSION.
        DATA-VERSION = MAX_VERSION.
      ELSE.
        DATA-VERSION = ARG5.
      ENDIF.
    WHEN 'BATCH'.
      DATA-BATCH = 'X'.
    WHEN 'TEXTAR'.
      DATA-ARCHIV_TEXT = REST.
    WHEN 'RPC'.
      DATA-RPC = ARG2.
    WHEN 'RFC_SRV'.
      DATA-RFC_SRV = ARG2.
    WHEN 'RFC'.
      DATA-RFCDEST = ARG2.
      DATA-RFCPROG = ARG3.
      DATA-GWHOST  = ARG4.
      DATA-GWSERV  = ARG5.
      DATA-GWOPT   = ARG6.
    WHEN 'SPOOL'.
      DATA-PATHSP = ARG2.
    WHEN 'TEXT'.
      DATA-TEXTA = REST.
      DATA-TEXTB = REST.
    WHEN 'TEXTA'.
      DATA-TEXTA = REST.
    WHEN 'TEXTB'.
      DATA-TEXTB = REST.
    WHEN 'TEXTRFC'.
      DATA-RFCTEXT = REST.
    WHEN 'FILE'.
      DATA-FILE_PATH = ARG2.
    WHEN 'HTTP'.
      DATA-SCRIPT = ARG2.
    WHEN 'PATH'.
      DATA-PATHA = DATA-PATHB = ARG2.
      DATA-LFUXA = DATA-LFUXB = ARG3.
      DATA-LFNTA = DATA-LFNTB = ARG4.
    WHEN 'PATHA'.
      DATA-PATHA = ARG2.
      DATA-LFUXA = ARG3.
      DATA-LFNTA = ARG4.
    WHEN 'PATHB'.
      DATA-PATHB = ARG2.
      DATA-LFUXB = ARG3.
      DATA-LFNTB = ARG4.
    WHEN 'NO_SIG'.
      DATA-NO_SIG = ARG2.
    WHEN SPACE.
    WHEN OTHERS.
      PERFORM CONCATENATE2 USING '# ERROR:' LINE
                                 LOG-LINE.
      APPEND LOG.
  ENDCASE.
ENDDO.
*
*
IF SY-OPSYS = 'OS/400'.
  WRITE: / '*** no logging for OS/400'.
  EXIT.
ENDIF.
*
PERFORM WRITE_LOG.
IF LOGALL = 'X'.
  IF SY-SAPRL GE '46A'.
    PERFORM CHECK_TABLE_EXISTS USING 'CREP'.
    IF SY-SUBRC = 0.
      WRITE: / '*** start zbv_ar04'.
      SUBMIT ZBV_AR04 WITH DIR_PATH = DIR_PATH WITH DBHOST = DBHOST
         AND RETURN.
    ELSE.
      WRITE: / '*** start zbv_ar01'.
      SUBMIT ZBV_AR01 WITH DIR_PATH = DIR_PATH WITH DBHOST = DBHOST
         AND RETURN.
    ENDIF.
  ELSEIF SY-SAPRL GE '300'.
    WRITE: / '*** start zbv_ar03'.
    SUBMIT ZBV_AR03 WITH DIR_PATH = DIR_PATH WITH DBHOST = DBHOST
       AND RETURN.
  ELSE.
    WRITE: / '*** start zbv_ar02'.
    SUBMIT ZBV_AR02 WITH DIR_PATH = DIR_PATH WITH DBHOST = DBHOST
       AND RETURN.
  ENDIF.
ENDIF.
*
*---------------------------------------------------------------------*
*       FORM CUSTOMIZE                                                *
*---------------------------------------------------------------------*
FORM CUSTOMIZE.
*
  IF SY-BATCH = 'X' OR BATCH = 'X'.
    IF DATA-BATCH = SPACE.
      PERFORM CONCATENATE3
        USING 'AID=' DATA-ARCHIV_ID ' (NO BATCH)' LOG-LINE.
      APPEND LOG.
      EXIT.
    ENDIF.
  ENDIF.
*
  IF TEST = 'X'.
    PERFORM CONCATENATE3
      USING 'AID=' DATA-ARCHIV_ID ' (TEST ONLY)' LOG-LINE.
    APPEND LOG.
    EXIT.
  ENDIF.
*
  PERFORM CONCATENATE2
    USING 'AID=' DATA-ARCHIV_ID LOG-LINE.
  APPEND LOG.
*
  LIST-ARCHIV_ID = DATA-ARCHIV_ID.
  APPEND LIST.
*
  IF SY-SAPRL GE '46A'.
    WRITE: / '*** start zbv_ar46', 'for', DATA-ARCHIV_ID.
    IF BATCH = 'X'.
      SUBMIT ZBV_AR46
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
        WITH PATHF     = DATA-FILE_PATH
        WITH PATHSP    = DATA-PATHSP
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
        WITH SCRIPT    = DATA-SCRIPT
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ELSE.
      SUBMIT ZBV_AR46
        VIA SELECTION-SCREEN
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
        WITH PATHF     = DATA-FILE_PATH
        WITH PATHSP    = DATA-PATHSP
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
        WITH SCRIPT    = DATA-SCRIPT
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ENDIF.
    PERFORM CHECK_TABLE_EXISTS USING 'CREP'.
    IF SY-SUBRC = 0.
      WRITE: / '*** start zbv_cr46', 'for', DATA-ARCHIV_ID.
      IF BATCH = 'X'.
        SUBMIT ZBV_CR46
          WITH ARCHIVID  = DATA-ARCHIV_ID
          WITH ARCTEXT   = DATA-ARCHIV_TEXT
          WITH HOST      = DATA-HOST
          WITH LFNTA     = DATA-LFNTA
          WITH LFNTB     = DATA-LFNTB
          WITH LFUXA     = DATA-LFUXA
          WITH LFUXB     = DATA-LFUXB
          WITH PATHA     = DATA-PATHA
          WITH PATHB     = DATA-PATHB
          WITH PATHF     = DATA-FILE_PATH
          WITH PATHSP    = DATA-PATHSP
          WITH PROTOCOL  = DATA-PROTOCOL
          WITH RFCDEST   = DATA-RFCDEST
          WITH RFCPROG   = DATA-RFCPROG
          WITH GWHOST    = DATA-GWHOST
          WITH GWSERV    = DATA-GWSERV
          WITH GWOPT     = DATA-GWOPT
          WITH RFCTEXT   = DATA-RFCTEXT
          WITH RFC_SRV   = DATA-RFC_SRV
          WITH RPC       = DATA-RPC
          WITH SCRIPT    = DATA-SCRIPT
          WITH TEXTA     = DATA-TEXTA
          WITH TEXTB     = DATA-TEXTB
          WITH VERSION   = DATA-VERSION
          WITH NO_SIG    = DATA-NO_SIG
        AND RETURN.
      ELSE.
        SUBMIT ZBV_CR46
          VIA SELECTION-SCREEN
          WITH ARCHIVID  = DATA-ARCHIV_ID
          WITH ARCTEXT   = DATA-ARCHIV_TEXT
          WITH HOST      = DATA-HOST
          WITH LFNTA     = DATA-LFNTA
          WITH LFNTB     = DATA-LFNTB
          WITH LFUXA     = DATA-LFUXA
          WITH LFUXB     = DATA-LFUXB
          WITH PATHA     = DATA-PATHA
          WITH PATHB     = DATA-PATHB
          WITH PATHF     = DATA-FILE_PATH
          WITH PATHSP    = DATA-PATHSP
          WITH PROTOCOL  = DATA-PROTOCOL
          WITH RFCDEST   = DATA-RFCDEST
          WITH RFCPROG   = DATA-RFCPROG
          WITH GWHOST    = DATA-GWHOST
          WITH GWSERV    = DATA-GWSERV
          WITH GWOPT     = DATA-GWOPT
          WITH RFCTEXT   = DATA-RFCTEXT
          WITH RFC_SRV   = DATA-RFC_SRV
          WITH RPC       = DATA-RPC
          WITH SCRIPT    = DATA-SCRIPT
          WITH TEXTA     = DATA-TEXTA
          WITH TEXTB     = DATA-TEXTB
          WITH VERSION   = DATA-VERSION
          WITH NO_SIG    = DATA-NO_SIG
        AND RETURN.
      ENDIF.
*
    ENDIF.
  ELSEIF SY-SAPRL GE '450'.
    WRITE: / '*** start zbv_ar45', 'for', DATA-ARCHIV_ID.
    IF BATCH = 'X'.
      SUBMIT ZBV_AR45
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
        WITH PATHF     = DATA-FILE_PATH
        WITH PATHSP    = DATA-PATHSP
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
        WITH SCRIPT    = DATA-SCRIPT
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ELSE.
      SUBMIT ZBV_AR45
        VIA SELECTION-SCREEN
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
        WITH PATHF     = DATA-FILE_PATH
        WITH PATHSP    = DATA-PATHSP
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
        WITH SCRIPT    = DATA-SCRIPT
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ENDIF.
  ELSEIF SY-SAPRL GE '400'.
    WRITE: / '*** start zbv_ar40', 'for', DATA-ARCHIV_ID.
    IF DATA-SCRIPT <> SPACE.
      WRITE: / '*** unsupported parameters for', DATA-ARCHIV_ID.
      EXIT.
    ENDIF.
    IF BATCH = 'X'.
      SUBMIT ZBV_AR40
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
        WITH PATHF     = DATA-FILE_PATH
        WITH PATHSP    = DATA-PATHSP
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
*        with script    = data-script
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ELSE.
      SUBMIT ZBV_AR40
        VIA SELECTION-SCREEN
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
        WITH PATHF     = DATA-FILE_PATH
        WITH PATHSP    = DATA-PATHSP
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
*        with script    = data-script
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ENDIF.
  ELSEIF SY-SAPRL GE '31H'.
    WRITE: / '*** start zbv_ar31', 'for', DATA-ARCHIV_ID.
    IF DATA-SCRIPT <> SPACE.
      WRITE: / '*** unsupported parameters for', DATA-ARCHIV_ID.
      EXIT.
    ENDIF.
    IF BATCH = 'X'.
      SUBMIT ZBV_AR31
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
        WITH PATHF     = DATA-FILE_PATH
        WITH PATHSP    = DATA-PATHSP
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
*        with script    = data-script
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ELSE.
      SUBMIT ZBV_AR31
        VIA SELECTION-SCREEN
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
        WITH PATHF     = DATA-FILE_PATH
        WITH PATHSP    = DATA-PATHSP
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
*        with script    = data-script
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ENDIF.
  ELSEIF SY-SAPRL GE '300'.
    WRITE: / '*** start zbv_ar30', 'for', DATA-ARCHIV_ID.
    IF DATA-SCRIPT <> SPACE OR DATA-FILE_PATH <> SPACE
    OR DATA-PATHSP <> SPACE.
      WRITE: / '*** unsupported parameters for', DATA-ARCHIV_ID.
      EXIT.
    ENDIF.
    IF BATCH = 'X'.
      SUBMIT ZBV_AR30
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
*        with pathf     = data-file_path
*        with pathsp    = data-pathsp
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
*        with script    = data-script
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ELSE.
      SUBMIT ZBV_AR30
        VIA SELECTION-SCREEN
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
        WITH LFNTA     = DATA-LFNTA
        WITH LFNTB     = DATA-LFNTB
        WITH LFUXA     = DATA-LFUXA
        WITH LFUXB     = DATA-LFUXB
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
*        with pathf     = data-file_path
*        with pathsp    = data-pathsp
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
*        with script    = data-script
        WITH TEXTA     = DATA-TEXTA
        WITH TEXTB     = DATA-TEXTB
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ENDIF.
  ELSEIF SY-SAPRL GE '210'.
    WRITE: / '*** start zbv_ar21', 'for', DATA-ARCHIV_ID.
    IF DATA-SCRIPT <> SPACE OR DATA-FILE_PATH <> SPACE
    OR DATA-LFNTA <> SPACE OR DATA-LFNTB <> SPACE
    OR DATA-LFUXA <> SPACE OR DATA-LFUXB <> SPACE
    OR DATA-TEXTA <> SPACE OR DATA-TEXTB <> SPACE
    OR DATA-PATHSP <> SPACE.
      WRITE: / '*** unsupported parameters for', DATA-ARCHIV_ID.
      EXIT.
    ENDIF.
    IF BATCH = 'X'.
      SUBMIT ZBV_AR21
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
*        with lfnta     = data-lfnta
*        with lfntb     = data-lfntb
*        with lfuxa     = data-lfuxa
*        with lfuxb     = data-lfuxb
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
*        with pathf     = data-file_path
*        with pathsp    = data-pathsp
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
*        with script    = data-script
*        with texta     = data-texta
*        with textb     = data-textb
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ELSE.
      SUBMIT ZBV_AR21
        VIA SELECTION-SCREEN
        WITH ARCHIVID  = DATA-ARCHIV_ID
        WITH ARCTEXT   = DATA-ARCHIV_TEXT
        WITH HOST      = DATA-HOST
*        with lfnta     = data-lfnta
*        with lfntb     = data-lfntb
*        with lfuxa     = data-lfuxa
*        with lfuxb     = data-lfuxb
        WITH PATHA     = DATA-PATHA
        WITH PATHB     = DATA-PATHB
*        with pathf     = data-file_path
*        with pathsp    = data-pathsp
        WITH PROTOCOL  = DATA-PROTOCOL
        WITH RFCDEST   = DATA-RFCDEST
        WITH RFCPROG   = DATA-RFCPROG
        WITH GWHOST    = DATA-GWHOST
        WITH GWSERV    = DATA-GWSERV
        WITH GWOPT     = DATA-GWOPT
        WITH RFCTEXT   = DATA-RFCTEXT
        WITH RFC_SRV   = DATA-RFC_SRV
        WITH RPC       = DATA-RPC
*        with script    = data-script
*        with texta     = data-texta
*        with textb     = data-textb
        WITH VERSION   = DATA-VERSION
      AND RETURN.
    ENDIF.
  ELSE.
    WRITE: / '*** nothing to start', 'for', DATA-ARCHIV_ID.
  ENDIF.
  LOOP AT MOVE.
    WRITE: / '*** start move_connections', 'for',
             MOVE-OLDARC, MOVE-STA1, MOVE-STA2, MOVE-STA3.
    PERFORM MOVE_CONNECTIONS.
  ENDLOOP.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM MOVE_CONNECTIONS                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM MOVE_CONNECTIONS.
  DATA: BEGIN OF S_TOAOM.
          INCLUDE STRUCTURE TOAOM.
  DATA: END OF S_TOAOM.
  SELECT * FROM TOAOM CLIENT SPECIFIED
    WHERE ARCHIV_ID LIKE MOVE-OLDARC AND AR_STATUS LIKE MOVE-STA1.
    S_TOAOM = TOAOM.
    IF MOVE-STA2 <> '*'.
      DELETE TOAOM CLIENT SPECIFIED.
      TOAOM-AR_STATUS = MOVE-STA2.
      INSERT TOAOM CLIENT SPECIFIED.
    ENDIF.
    S_TOAOM-ARCHIV_ID = DATA-ARCHIV_ID.
    IF MOVE-STA3 <> '*'. S_TOAOM-AR_STATUS = MOVE-STA3. ENDIF.
    TOAOM = S_TOAOM.
    INSERT TOAOM CLIENT SPECIFIED.
  ENDSELECT.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM WRITE_LOG                                                *
*---------------------------------------------------------------------*
FORM WRITE_LOG.
  DATA:
    BEGIN OF LIST2 OCCURS 1.
          INCLUDE STRUCTURE TOAAR.
  DATA:
    END OF LIST2.
  SELECT * FROM TOAAR INTO TABLE LIST2.
  LOOP AT LIST2.
    READ TABLE LIST WITH KEY LIST2-ARCHIV_ID.
    IF SY-SUBRC <> 0.
      WRITE: / '*** no info for', LIST2-ARCHIV_ID.
      PERFORM CONCATENATE3
        USING 'AID=' LIST2-ARCHIV_ID ' (NO INFO)' LOG-LINE.
      APPEND LOG.
    ENDIF.
  ENDLOOP.
*
  IF SY-OPSYS = 'OS/400'.
    WRITE: / '*** no logging for OS/400'.
    EXIT.
  ENDIF.
*
  DELETE DATASET LOG_PATH.
  OPEN DATASET LOG_PATH FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
  IF SY-SUBRC <> 0.
    WRITE: / 'Fehler beim  ffnen'(001), LOG_PATH INTENSIFIED, '!'.
    EXIT.
  ENDIF.
  LOG-LINE = '#'.
  LOG-LINE+2 = SY-REPID.
  TRANSFER LOG TO LOG_PATH.
  LOOP AT LOG.
    TRANSFER LOG TO LOG_PATH.
  ENDLOOP.
  CLOSE DATASET LOG_PATH.
ENDFORM.
*
*
*---------------------------------------------------------------------*
*       FORM REPLACE2                                                 *
*---------------------------------------------------------------------*
FORM REPLACE2 USING VALUE(PAT) VALUE(REP) LINE.
  PERFORM REPLACE USING PAT REP LINE.
  TRANSLATE PAT TO UPPER CASE.
  TRANSLATE REP TO UPPER CASE.
  PERFORM REPLACE USING PAT REP LINE.
  TRANSLATE PAT TO LOWER CASE.
  TRANSLATE REP TO LOWER CASE.
  PERFORM REPLACE USING PAT REP LINE.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM REPLACE                                                  *
*---------------------------------------------------------------------*
FORM REPLACE USING PAT REP LINE.
  CHECK PAT <> REP.
  CHECK PAT = HEX_TAB OR REP <> SPACE.
  IF PAT <> SPACE.
    LEN = STRLEN( REP ).
    IF LEN = 0. LEN = 1. ENDIF.
    ASSIGN REP(LEN) TO <V>.
    REPLACE PAT WITH <V> INTO LINE.
    WHILE SY-SUBRC = 0.
      REPLACE PAT WITH <V> INTO LINE.
    ENDWHILE.
  ENDIF.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM SPLIT6                                                   *
*---------------------------------------------------------------------*
FORM SPLIT6 USING LINE ARG1 ARG2 ARG3 ARG4 ARG5 ARG6.
  DATA:
    LEN TYPE I,
    POS TYPE I.
  FIELD-SYMBOLS:
    <F>.
  DESCRIBE FIELD LINE LENGTH LEN IN CHARACTER MODE.
  POS = 0.
  ARG1 = ARG2 = ARG3 = ARG4 = ARG5 = ARG6 = SPACE.
*
  CHECK LEN > 0.
  ASSIGN LINE+POS(LEN) TO <F>.
  IF <F> CA ' '.
    IF SY-FDPOS > 0.
      ASSIGN LINE+POS(SY-FDPOS) TO <F>.
      ARG1 = <F>.
    ENDIF.
    POS = POS + SY-FDPOS + 1.
    LEN = LEN - SY-FDPOS - 1.
  ENDIF.
*
  CHECK LEN > 0.
  ASSIGN LINE+POS(LEN) TO <F>.
  IF <F> CA ' '.
    IF SY-FDPOS > 0.
      ASSIGN LINE+POS(SY-FDPOS) TO <F>.
      ARG2 = <F>.
    ENDIF.
    POS = POS + SY-FDPOS + 1.
    LEN = LEN - SY-FDPOS.
  ENDIF.
*
  CHECK LEN > 0.
  ASSIGN LINE+POS(LEN) TO <F>.
  IF <F> CA ' '.
    IF SY-FDPOS > 0.
      ASSIGN LINE+POS(SY-FDPOS) TO <F>.
      ARG3 = <F>.
    ENDIF.
    POS = POS + SY-FDPOS + 1.
    LEN = LEN - SY-FDPOS.
  ENDIF.
*
  CHECK LEN > 0.
  ASSIGN LINE+POS(LEN) TO <F>.
  IF <F> CA ' '.
    IF SY-FDPOS > 0.
      ASSIGN LINE+POS(SY-FDPOS) TO <F>.
      ARG4 = <F>.
    ENDIF.
    POS = POS + SY-FDPOS + 1.
    LEN = LEN - SY-FDPOS - 1.
  ENDIF.
*
  CHECK LEN > 0.
  ASSIGN LINE+POS(LEN) TO <F>.
  IF <F> CA ' '.
    IF SY-FDPOS > 0.
      ASSIGN LINE+POS(SY-FDPOS) TO <F>.
      ARG5 = <F>.
    ENDIF.
    POS = POS + SY-FDPOS + 1.
    LEN = LEN - SY-FDPOS - 1.
  ENDIF.
*
  CHECK LEN > 0.
*
  ASSIGN LINE+POS(LEN) TO <F>.
  ARG6 = <F>.
*
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM SPLIT2                                                   *
*---------------------------------------------------------------------*
FORM SPLIT2 USING LINE ARG1 REST.
  DATA:
    LEN TYPE I,
    POS TYPE I.
  FIELD-SYMBOLS:
    <F>.
  DESCRIBE FIELD LINE LENGTH LEN IN CHARACTER MODE.
  POS = 0.
  ARG1 = REST = SPACE.
*
  CHECK LEN > 0.
  ASSIGN LINE+POS(LEN) TO <F>.
  IF <F> CA ' '.
    IF SY-FDPOS > 0.
      ASSIGN LINE+POS(SY-FDPOS) TO <F>.
      ARG1 = <F>.
    ENDIF.
    POS = POS + SY-FDPOS + 1.
    LEN = LEN - SY-FDPOS - 1.
  ENDIF.
*
  CHECK LEN > 0.
  ASSIGN LINE+POS(LEN) TO <F>.
  REST = <F>.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM SPLITHOST                                                *
*---------------------------------------------------------------------*
FORM SPLITHOST USING LINE ARG1.
  DATA:
    LEN TYPE I,
    POS TYPE I.
  FIELD-SYMBOLS:
    <F>.
  DESCRIBE FIELD LINE LENGTH LEN IN CHARACTER MODE.
  POS = 0.
  ARG1 = REST = SPACE.
*
  CHECK LEN > 0.
  ASSIGN LINE+POS(LEN) TO <F>.
  IF <F> CA '.'.
    IF SY-FDPOS > 0.
      ASSIGN LINE+POS(SY-FDPOS) TO <F>.
      ARG1 = <F>.
    ENDIF.
    POS = POS + SY-FDPOS + 1.
    LEN = LEN - SY-FDPOS - 1.
  ELSE.
    ARG1 = LINE.
  ENDIF.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM CONCATENATE2                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ARG1                                                          *
*  -->  ARG2                                                          *
*  -->  DEST                                                          *
*---------------------------------------------------------------------*
FORM CONCATENATE2 USING ARG1 ARG2 DEST.
  PERFORM CONCATENATE4 USING ARG1 ARG2 SPACE SPACE DEST.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM CONCATENATE3                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ARG1                                                          *
*  -->  ARG2                                                          *
*  -->  ARG3                                                          *
*  -->  DEST                                                          *
*---------------------------------------------------------------------*
FORM CONCATENATE3 USING ARG1 ARG2 ARG3 DEST.
  PERFORM CONCATENATE4 USING ARG1 ARG2 ARG3 SPACE DEST.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM CONCATENATE4                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ARG1                                                          *
*  -->  ARG2                                                          *
*  -->  ARG3                                                          *
*  -->  ARG4                                                          *
*  -->  DEST                                                          *
*---------------------------------------------------------------------*
FORM CONCATENATE4 USING ARG1 ARG2 ARG3 ARG4 DEST.
  DATA:
    POS TYPE I, LEN TYPE I, LEN2 TYPE I.
  FIELD-SYMBOLS: <F>.
*
  POS = 0.
  DESCRIBE FIELD DEST LENGTH LEN IN CHARACTER MODE.
*
  DEST = ARG1.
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
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM GET_PROFILE                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ARG                                                           *
*---------------------------------------------------------------------*
FORM GET_PROFILE USING ARG.
  DATA:
    PARAMETER_NAME(60),                "LIKE TPFET-PARNAME,
    PARAMETER_VALUE(320).              "LIKE TPFYVALUE-VALUE.
*
  CHECK ARG <> SPACE.
*
  PARAMETER_NAME  = ARG.
  PARAMETER_VALUE = SPACE.
*
*  CALL FUNCTION 'SXPG_PROFILE_PARAMETER_GET'
*       EXPORTING
*            PARAMETER_NAME  = PARAMETER_NAME
*       IMPORTING
*            PARAMETER_VALUE = PARAMETER_VALUE.
  CALL 'C_SAPGPARAM' ID 'NAME'  FIELD PARAMETER_NAME
                     ID 'VALUE' FIELD PARAMETER_VALUE .
*
  IF PARAMETER_VALUE <> SPACE.
    PERFORM CONCATENATE4 USING
      'PROFILE-' ARG '=' PARAMETER_VALUE LOG-LINE.
    APPEND LOG.
  ENDIF.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM CHECK_TABLE_EXISTS                                       *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  TABNAME                                                       *
*---------------------------------------------------------------------*
FORM CHECK_TABLE_EXISTS USING TABNAME.
  DATA: SUBRC LIKE SY-SUBRC.
  CALL FUNCTION 'DD_EXIST_TABLE'
       EXPORTING
            TABNAME      = TABNAME
            STATUS       = 'A'
            NTAB         = ' '
       IMPORTING
            SUBRC        = SUBRC
       EXCEPTIONS
            WRONG_STATUS = 1
            OTHERS       = 2.
  SY-SUBRC = SUBRC.
ENDFORM.
