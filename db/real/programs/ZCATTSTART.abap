REPORT ZCATTSTART LINE-SIZE 98.


*
* Erweiterungen:
* 1.) Dynpros und Styling der Obrefl che  ndern
*

TABLES:
     TNODE02_A,  "CATT - Allgemeine Daten eines Testablaufs
     TNODE02_AC, "CATT - Catt-spezifische Attribute
     TNODE02_AT, "CATT - Catt sprachabh. Kurztexte
     CATF,       "CATT - Folgedaten/Coding des Testablauf
     CATG,       "CATT - Grundtexte eines Testablaufs
     CATU,       "CATT - Ablaufvarianten
     CATV,       "CATT - Variablentexte
     CATP,       "CATT - Variablentypen
     CATFS,      "CATT -  bergabestruktur Start von Testabl ufen
     CATFP.      "CATT - Parameter bergabe beim Start von Testabl ufen

DATA: LFD_NR TYPE I, FLAG, V_FLAG.
DATA: OK_CODE LIKE SY-UCOMM, SAVE_OK LIKE OK_CODE,
      VOK_CODE LIKE OK_CODE, HOK_CODE LIKE OK_CODE.
DATA: HIDE_ABLNR LIKE CATF-LFDNR.
DATA: V_HIDE_ABLNR LIKE CATP-VARID.
DATA: COMMT LIKE CATF-COMMT.
DATA: VARID LIKE CATP-VARID.
DATA: FKTC LIKE CATF-FKTC.
DATA: LFDNR LIKE CATF-LFDNR.
DATA: COPY_CATT LIKE TNODE02_A-TC_NAME.
DATA: LEN TYPE I, LEN2 TYPE I, SUFFIX(11) TYPE C.
DATA: CATT_RUN_MODE.

*
*** Dynprodefinitionen
*

TABLES: YIS_PROCESSES, YIS_VPROCESSES, TSTCT, YIT_USERDATA.

CONTROLS CTRL_PROCESS TYPE TABLEVIEW USING SCREEN '2000'.
CONTROLS CTRL_VARIANT TYPE TABLEVIEW USING SCREEN '4000'.

DATA: TAB_PROC LIKE YIS_PROCESSES OCCURS 0 WITH HEADER LINE.
DATA: VTAB_PROC LIKE YIS_VPROCESSES OCCURS 0 WITH HEADER LINE.

DATA: MARK_PUSHBUTTON(123).
DATA: VMARK_PUSHBUTTON(123).

DATA: ICON_NOT_MARKED(80) VALUE '@BF@'.
DATA: ICON_MARKED(80) VALUE '@BG@'.
DATA: ICON_INACTIVE(80) VALUE '@BZ@'.
DATA: ICON_ACTIVE(80) VALUE '@5B@'.
DATA: LOC_TABIX LIKE SY-TABIX.
DATA: LOC_TABIX_POS LIKE LOC_TABIX.
DATA: LOC_TABIX_SAVE LIKE LOC_TABIX.
DATA: SY_TABIX_OLD LIKE SY-TABIX.
DATA: SY_TABIX_SAVE LIKE SY-TABIX.
DATA: MARKED LIKE TAB_PROC-MARK.

DATA: VDEF_NAME LIKE CATV-PATEXT(35).
DATA: VDEF_NUM LIKE VTAB_PROC-NUM.
DATA: RFC_SYS LIKE RFCDISPLAY-RFCTYTEXT.
DATA: DMARK.
DATA: HELP_SCREEN, SHOW_AGAIN..

*
* Image und Dynproattribute
*

DATA FUNCTION LIKE SY-UCOMM.  " OK-Code field in screen 200
DATA URL(255) TYPE C.         " URL-field in screen 200
DATA URL2(255) TYPE C.        " URL-field in screen 200


* Help Screen nicht aktiv
HELP_SCREEN = SPACE.

* Name und Nummer der Defaultvariante
VDEF_NAME = 'Default Variante'.
VDEF_NUM = '999'.

* temp. Catt = Name des CATTS || suffix
SUFFIX = '__TMP'.

* Startverhalten des CATTs
CATT_RUN_MODE = 'E'.

* temp. Tabellenpos. init.
LOC_TABIX_SAVE = 0.
LOC_TABIX_POS = 0.
SY_TABIX_OLD = 0.
SY_TABIX_SAVE = 0.

* Interne Struktur f r die Testabl ufe und Coding
DATA: BEGIN OF I_TNODE02_A OCCURS 10.
        INCLUDE STRUCTURE TNODE02_A.
DATA: END OF I_TNODE02_A.

* Interne Struktur f r Catt-spezifische Attribute
DATA: BEGIN OF I_TNODE02_AC OCCURS 10.
        INCLUDE STRUCTURE TNODE02_AC.
DATA: END OF I_TNODE02_AC.

* Interne Struktur f r Catt sprachabh. Kurztexte
DATA: BEGIN OF I_TNODE02_AT OCCURS 10.
        INCLUDE STRUCTURE TNODE02_AT.
DATA: END OF I_TNODE02_AT.

* Interne Struktur f r Folgedaten/Coding des Testablauf des temp. TA
* die nur die !aktiven! ausw hlbaren Prozessschritte des Testablaufes
* enthalten

DATA: BEGIN OF IO_CATF OCCURS 10.
        INCLUDE STRUCTURE CATF.
DATA: END OF IO_CATF.

* Interne Struktur f r Folgedaten/Coding des Testablaufes
* data: begin of i_catf occurs 10.
*        include structure catf.
* data: end of i_catf.
DATA: I_CATF LIKE CATF OCCURS 0 WITH HEADER LINE.

* Interne Struktur f r die Grundtexte eines Testablaufs
DATA: BEGIN OF I_CATG OCCURS 10.
        INCLUDE STRUCTURE CATG.
DATA: END OF I_CATG.

* Interne Struktur f r die Ablaufvarianten
DATA: BEGIN OF I_CATU OCCURS 10.
        INCLUDE STRUCTURE CATU.
DATA: END OF I_CATU.

* Interne Struktur f r die Parameter der Testabl ufe
DATA: BEGIN OF I_CATP OCCURS 10.
        INCLUDE STRUCTURE CATP.
DATA: END OF I_CATP.

* Interne Struktur f r die Parameter des temp. Testablaufes
DATA: BEGIN OF IO_CATP OCCURS 10.
        INCLUDE STRUCTURE CATP.
DATA: END OF IO_CATP.

*  bergabestruktur f r die Testabl ufe
DATA: BEGIN OF KEYTAB OCCURS 10.
        INCLUDE STRUCTURE CATFS.
DATA: END OF KEYTAB.

*  bergabestruktur f r die Daten der Testabl ufe
DATA: BEGIN OF PARTAB OCCURS 10.
        INCLUDE STRUCTURE CATFP.
DATA: END OF PARTAB.

*** Erstes Bild mit der Auswahl des Testablaufs
SELECTION-SCREEN BEGIN OF BLOCK CATTNAME WITH FRAME TITLE TEXT-001.
PARAMETERS CATTNAME LIKE TNODE02_A-TC_NAME DEFAULT 'ZTEST_CATT'
                                          OBLIGATORY.
SELECTION-SCREEN END OF BLOCK CATTNAME.

*
*** Dynpro-Includes PBO/PAI f r Image
*

INCLUDE SIMAGECONTROLCLASSDEF.
INCLUDE SIMAGECONTROLCLASSIMPL.

DATA IMAGE_CONTROL_1 TYPE REF TO C_IMAGE_CONTROL.
*data event_receiver  type ref to c_event_receiver.






** Ablauf bis zur Analyse der Hell/Dunkel abzulaufenden Bausteine
START-OF-SELECTION.
*
* F4 Hilfe f r CATT-Suche beim Einstiegsbild bei Start der Reports
* mit Hilfe von SE38
*

  CALL FUNCTION 'REPOSITORY_INFO_SYSTEM_F4'
       EXPORTING
             OBJECT_TYPE               = 'C'
             OBJECT_NAME               = CATTNAME
*            enclosing_object          = 'X'
            SUPPRESS_SELECTION        = ' '
        IMPORTING
              OBJECT_NAME_SELECTED      = CATTNAME
*             enclosing_object_selected =
        EXCEPTIONS
             CANCEL                    = 01
             WRONG_TYPE                = 02.

  CHECK CATTNAME <> ' '.


** Abfrage ob Testablauf im System liegt
  SELECT SINGLE * FROM TNODE02_A WHERE TC_NAME = CATTNAME.
  IF SY-SUBRC <> '0'.
    MESSAGE E899(5A) WITH 'Keinen CATT selektiert'(M01).
  ENDIF.
* temp. Testablauf-Name mittels dem der CATT im System l uft
* Zur Siherheit, damit Orginal-CATT nicht ver ndert wird

  LEN = STRLEN( CATTNAME ).
  LEN2 = STRLEN( SUFFIX ).
  COPY_CATT  = CATTNAME.
  COPY_CATT+LEN(LEN2) = SUFFIX.


* Start Prog.-Flow/clear all structures

*  call screen 1001 starting at 2 2.
  PERFORM RESET_INTERNAL.
  PERFORM RESET_SYSTEM.

  SET PF-STATUS 'START'.
*  call screen 2000 starting at 20 2.
   CALL SCREEN 1002 STARTING AT 8 2 ENDING AT 76 19.

END-OF-SELECTION.

* restlicher Ablauf bis zum Ende (Zur ckschreiben)
AT USER-COMMAND.
  IF SY-UCOMM = 'START'.
    PERFORM GET_ABLNR.
    PERFORM RESET_INTERNAL.
    PERFORM COPY_REFS.
    SET PF-STATUS 'START'.
  ELSEIF SY-UCOMM = 'C_START'.
    PERFORM RESET_INTERNAL.
    PERFORM COPY_REFS.
    PERFORM DEFAULT_VARIANTS.
    PERFORM UPDATE_SYSTEM.
    PERFORM START_CATT.
  ELSEIF SY-UCOMM = 'VARIANT'.
    PERFORM RESET_INTERNAL.
    PERFORM COPY_REFS.
    SET PF-STATUS 'VARIANT'.
    PERFORM GET_VARIANTS.
  ELSEIF SY-UCOMM = 'STARTC'.
    PERFORM CALC_VARIANTS.
    PERFORM UPDATE_SYSTEM.
    PERFORM START_CATT.
  ENDIF.

*---------------------------------------------------------------------*
*       FORM GET_ABLNR                                                *
*---------------------------------------------------------------------*
* Analyse der Hell/Dunkel abzulaufenden Transaktionen/Testbausteine   *
*---------------------------------------------------------------------*
FORM GET_ABLNR.

  SKIP.
  WRITE: / 'Analysierter CATT zum Ablauf: ', CATTNAME.
  WRITE: /(98) SY-ULINE.
  FORMAT COLOR COL_HEADING INTENSIFIED ON.
  WRITE: / SY-VLINE, (6) 'Line ',
         SY-VLINE NO-GAP, (6) 'Typ ',
         SY-VLINE NO-GAP, (26) 'Referenzierte Bausteine ',
         SY-VLINE NO-GAP, (50) 'Funktion',
         SY-VLINE.
  WRITE: /(98) SY-ULINE.

* Analyse der Hell/Dunkel abzulaufenden Transaktionen/Testbausteine
* bestimmen und vom Benutzer ausw hlen

  FKTC = ' '.
  LFDNR = '0'.

* Alle Referenzen auf Testbausteine und auf Transaktionen ausw hlen
* die nicht inaktiv sind

  SELECT * FROM CATF WHERE ABLNR = CATTNAME AND
                     ( FKTC = 'REF' OR FKTC = 'TCD' ) AND
                     INAKT = ' '.
    IF FKTC = ' ' OR LFDNR = '0'.
      MOVE-CORRESPONDING CATF TO I_CATF.
      APPEND I_CATF.
      FKTC = CATF-FKTC.
      LFDNR = CATF-LFDNR.
    ELSEIF FKTC <> CATF-FKTC OR LFDNR <> CATF-LFDNR.
      MOVE-CORRESPONDING CATF TO I_CATF.
      APPEND I_CATF.
      LFDNR = CATF-LFDNR.
    ELSE.
      CONTINUE.
    ENDIF.

*** Auswahl durch Benutzer und Hide-Bereiche f llen

    FLAG = ' '.
    SELECT SINGLE * FROM TNODE02_AT WHERE TC_NAME = CATF-REFNR AND
                                          SPRAS = SY-LANGU.

    IF FKTC = 'REF'.
      WRITE:   FLAG AS CHECKBOX NO-GAP, SY-VLINE, (5) CATF-LFDNR,
           SY-VLINE, (5) CATF-FKTC,
           SY-VLINE, (25) CATF-REFNR,
           SY-VLINE, (50) TNODE02_AT-TWB_TITLE.
    ELSEIF FKTC = 'TCD'.
      WRITE:   FLAG AS CHECKBOX NO-GAP, (5) CATF-LFDNR,
           SY-VLINE, (5) CATF-FKTC,
           SY-VLINE, (25) CATF-TCODE,
           SY-VLINE, (50) TNODE02_AT-TWB_TITLE.

    ENDIF.
    HIDE_ABLNR = CATF-LFDNR.
    HIDE: HIDE_ABLNR.

  ENDSELECT.
  CLEAR: HIDE_ABLNR.
ENDFORM.


*---------------------------------------------------------------------*
*       FORM GET_VARIANTS                                             *
*---------------------------------------------------------------------*
*                                                                     *
* Varianten durch den Benutzer ausw hlen und zuweisen lassen          *
*                                                                     *
*---------------------------------------------------------------------*
FORM GET_VARIANTS.

  SELECT * FROM CATP WHERE ABLNR = CATTNAME.
    IF CATP-VARID <> ' ' AND CATP-VARID(1) <> '&'.
      MOVE-CORRESPONDING CATP TO I_CATP.
      APPEND I_CATP.
    ENDIF.
  ENDSELECT.

  SORT I_CATP BY VARID ASCENDING.

  SKIP.
  WRITE: / 'Varianten des  CATT-Ablauf: ', CATTNAME.
  WRITE: /(52) SY-ULINE.
  FORMAT COLOR COL_HEADING INTENSIFIED ON.
  WRITE: / SY-VLINE, (6) 'Num ',
         SY-VLINE NO-GAP, (40) 'Name ',
         SY-VLINE.
  WRITE: /(52) SY-ULINE.

  WRITE:  / V_FLAG AS CHECKBOX NO-GAP,
           SY-VLINE, (5) '000',
           SY-VLINE, (40) 'Defaulteinstellungen zum Start des Catts'.

  VARID = ' '.
  LOOP AT I_CATP WHERE ABLNR = CATTNAME.
    IF VARID = ' '.
      VARID = I_CATP-VARID.
    ELSEIF VARID <> I_CATP-VARID.
      VARID = I_CATP-VARID.
    ELSE.
      CONTINUE.
    ENDIF.

    V_FLAG = ' '.

    SELECT SINGLE * FROM CATV WHERE ABLNR = CATTNAME AND
                                    SPRAS = SY-LANGU AND
                                    PARNA = VARID.

    WRITE:  / V_FLAG AS CHECKBOX NO-GAP,
             SY-VLINE, (5) I_CATP-VARID,
             SY-VLINE, (40) CATV-PATEXT(35).

    V_HIDE_ABLNR = I_CATP-VARID.
    HIDE: V_HIDE_ABLNR.
  ENDLOOP.
  CLEAR: V_HIDE_ABLNR.

*  lfd_nr = 0.
*  do.
*    clear v_flag.
*    read line sy-index field value v_flag.
*    if sy-subrc ne 0. exit. endif.
*    check v_flag ne space.
*
*    select * from catp where ablnr = cattname and
*                             varid = hide_ablnr.
*
*      partab-ablnr = cattname.
*      partab-lfdnr = lfd_nr.
*      partab-parna = catp-parna.
*      partab-paval = catp-paval.
*      partab-patyp = catp-patyp.
*      append partab.
*
*    endselect.
*    lfd_nr = lfd_nr + 1.
*  enddo.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM CALC_VARIANTS                                            *
*---------------------------------------------------------------------*
* Gew hlte Varianten ermitteln                                        *
*---------------------------------------------------------------------*
FORM CALC_VARIANTS.

*** Alte Elemente zur Sicherheit l schen
  LOOP AT KEYTAB.
    DELETE KEYTAB.
  ENDLOOP.

  LOOP AT PARTAB.
    DELETE PARTAB.
  ENDLOOP.

* Selektierte Varianten ermitteln
  LFD_NR = 1.
  LOOP AT VTAB_PROC WHERE MARK <> SPACE.

    IF VTAB_PROC-MARK <> SPACE AND ( VTAB_PROC-NUM = '00' OR
                    VTAB_PROC-NUM = '00' OR VTAB_PROC-NUM = SPACE ) OR
                    VTAB_PROC-NUM = VDEF_NUM.
      VTAB_PROC-NUM = '0'.
    ENDIF.


*** Beim ersten Durchlauf Catt in Cattliste hinzuf gen
    IF LFD_NR = 1.
*      keytab-ablnr = cattname.
      KEYTAB-ABLNR = COPY_CATT.
      KEYTAB-VARNT = VTAB_PROC-NUM.
      APPEND KEYTAB.
    ELSE.
*      keytab-ablnr = cattname.
      KEYTAB-ABLNR = COPY_CATT.
      KEYTAB-VARNT = VTAB_PROC-NUM.
      APPEND KEYTAB.
    ENDIF.

    IF VTAB_PROC-NUM EQ '0'.
      LOOP AT IO_CATP WHERE ABLNR = COPY_CATT AND
                            VARID = VTAB_PROC-NUM AND
                            PATYP = 'I'.

        PARTAB-ABLNR = COPY_CATT.
        PARTAB-LFDNR = LFD_NR.
        PARTAB-PARNA = IO_CATP-PARNA.
        PARTAB-PAVAL = IO_CATP-PAVAL.
        PARTAB-PATYP = IO_CATP-PATYP.
        APPEND PARTAB.
      ENDLOOP.
    ENDIF.

    LFD_NR = LFD_NR + 1.
  ENDLOOP.


* Keinen Startfall vom User selektiert --> Defaultfall nehmen
  IF LFD_NR = 1.

    KEYTAB-ABLNR = CATTNAME.
    KEYTAB-ABLNR = COPY_CATT.
    KEYTAB-VARNT = '0'.
    APPEND KEYTAB.

    LOOP AT IO_CATP WHERE ABLNR = COPY_CATT AND
                          VARID = '0' AND
                          PATYP = 'I'.

      PARTAB-ABLNR = COPY_CATT.
      PARTAB-LFDNR = LFD_NR.
      PARTAB-PARNA = IO_CATP-PARNA.
      PARTAB-PAVAL = IO_CATP-PAVAL.
      PARTAB-PATYP = IO_CATP-PATYP.
      APPEND PARTAB.
    ENDLOOP.


  ENDIF.


ENDFORM.


*---------------------------------------------------------------------*
*       FORM update_system                                            *
*---------------------------------------------------------------------*
* Systemtabellen mit temp. CATT updaten                               *
*---------------------------------------------------------------------*

FORM UPDATE_SYSTEM.
*** Kopieren des temp-CATTs in alle Systemtabellen

  LOOP AT I_TNODE02_A WHERE TC_NAME = COPY_CATT.
    MOVE-CORRESPONDING I_TNODE02_A TO TNODE02_A.
    INSERT TNODE02_A.
  ENDLOOP.

  LOOP AT I_TNODE02_AC WHERE TC_NAME = COPY_CATT.
    MOVE-CORRESPONDING I_TNODE02_AC TO TNODE02_AC.
    INSERT TNODE02_AC.
  ENDLOOP.

  LOOP AT I_TNODE02_AT WHERE TC_NAME = COPY_CATT.
    MOVE-CORRESPONDING I_TNODE02_AT TO TNODE02_AT.
    INSERT TNODE02_AT.
  ENDLOOP.

  LOOP AT IO_CATF WHERE ABLNR = COPY_CATT.
    MOVE-CORRESPONDING IO_CATF TO CATF.
    INSERT CATF.
  ENDLOOP.

  LOOP AT I_CATG WHERE ABLNR = COPY_CATT.
    MOVE-CORRESPONDING I_CATG TO CATG.
    INSERT CATG.
  ENDLOOP.

  LOOP AT I_CATU WHERE ABLNR = COPY_CATT.
    MOVE-CORRESPONDING I_CATU TO CATU.
    INSERT CATU.
  ENDLOOP.

  LOOP AT IO_CATP WHERE ABLNR = COPY_CATT.
    MOVE-CORRESPONDING IO_CATP TO CATP.
    INSERT CATP.
  ENDLOOP.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM COPY_REFS                                                *
*---------------------------------------------------------------------*
*                                                                     *
* Alle Abl ufe ermitteln die Dunkel ablaufen sollten ermitteln und    *
* den temp. Testablauf mit den ge nderten Daten in die lokalen        *
* Systemtabellen eintragen                                            *
*---------------------------------------------------------------------*
FORM COPY_REFS.

  SELECT * FROM CATF WHERE ABLNR = CATTNAME.
    MOVE-CORRESPONDING CATF TO IO_CATF.
    IO_CATF-ABLNR = COPY_CATT.
    APPEND IO_CATF.
  ENDSELECT.

* Alle Testablauf-Schritte aus dem Hide-Bereich der Oberfl che auslesen,
* die Dunkel ablaufen sollen

  LOOP AT TAB_PROC.
*    clear flag.
*    read line sy-index field value flag.
*    if sy-subrc ne 0. exit. endif.
*    check flag ne space.

    LOOP AT I_CATF.
     IF I_CATF-ABLNR = CATTNAME AND I_CATF-LFDNR = TAB_PROC-REFCATT AND
          TAB_PROC-MARK <> SPACE.
        I_CATF-ABLNR = COPY_CATT.
        I_CATF-WKENN = CATT_RUN_MODE.
        MODIFY I_CATF.
        EXIT.
      ENDIF.
    ENDLOOP.

    LOOP AT IO_CATF.
      IF IO_CATF-ABLNR = COPY_CATT AND IO_CATF-LFDNR = TAB_PROC-REFCATT
         AND TAB_PROC-MARK <> SPACE.
        IO_CATF-WKENN = CATT_RUN_MODE .
        MODIFY IO_CATF.
        EXIT.
      ENDIF.
    ENDLOOP.
  ENDLOOP.

* Kopieren der internen Tabellen mit zu  ndernden TB, um sp ter nach
* der  nderung mit temp. Testbaustein ins System zu  bertragen

  SELECT * FROM TNODE02_A WHERE TC_NAME = CATTNAME.
    MOVE-CORRESPONDING TNODE02_A TO I_TNODE02_A.
    I_TNODE02_A-TC_NAME = COPY_CATT.
    APPEND I_TNODE02_A.
  ENDSELECT.

  SELECT * FROM TNODE02_AC WHERE TC_NAME = CATTNAME.
    MOVE-CORRESPONDING TNODE02_AC TO I_TNODE02_AC.
    I_TNODE02_AC-TC_NAME = COPY_CATT.
    APPEND I_TNODE02_AC.
  ENDSELECT.

  SELECT * FROM TNODE02_AT WHERE TC_NAME = CATTNAME.
    MOVE-CORRESPONDING TNODE02_AT TO I_TNODE02_AT.
    I_TNODE02_AT-TC_NAME = COPY_CATT.
    APPEND I_TNODE02_AT.
  ENDSELECT.

  SELECT * FROM CATG WHERE ABLNR = CATTNAME.
    MOVE-CORRESPONDING CATG TO I_CATG.
    I_CATG-ABLNR = COPY_CATT.
    APPEND I_CATG.
  ENDSELECT.

  SELECT * FROM CATP WHERE ABLNR = CATTNAME.
    MOVE-CORRESPONDING CATP TO IO_CATP.
    IO_CATP-ABLNR = COPY_CATT.
    APPEND IO_CATP.
  ENDSELECT.

  SELECT * FROM CATU WHERE ABLNR = CATTNAME.
    MOVE-CORRESPONDING CATU TO I_CATU.
    I_CATU-ABLNR = COPY_CATT.
    APPEND I_CATU.
  ENDSELECT.

ENDFORM.


*---------------------------------------------------------------------*
*       FORM START_CATT                                               *
*---------------------------------------------------------------------*
* Starten des Catts                                                   *
*---------------------------------------------------------------------*
FORM START_CATT.

*** Patch f r Fehler beim Update von Tabellen
*** Setze Aufzeichungsmodus von Mandanten nderungen an.
***
  CALL FUNCTION 'ZDG_RECORDING'
       EXPORTING
            ACTION = 'OFF'.

* Zu startender Catt-Ablauf
*  keytab-ablnr = cattname.
*  append keytab.


*  lfd_nr = 0.
* Steuerkriterium f r dem Start des CATTs eintragen

*   CATT-Ablauf
*  partab-ablnr = cattname.
*  partab-lfdnr = lfd_nr.
*    catf-parna = 'I01'.
*    catf-patyp = 'I'.
*    cattfp-paval = int_zdg00-rt_ps.
*  append partab.
*  lfd_nr = lfd_nr + 1.

************************************************************************
* Commit Work der Daten erst hier unmittelbar vor Start des Catts
* durchf hren!
  COMMIT WORK.
************************************************************************

IF SYST-SYSID = 'ID3'.
   RFC_SYS = 'IDT_800'.
 ELSE.
   RFC_SYS = SPACE.
ENDIF.

*Gew nschte Catt's aufrufen
 CALL FUNCTION 'CAT_START'
       EXPORTING
            INTR   = ' '
            KTXT   = 'CATT starting TOOL'
            LMAX   = 000000
            MODE   = 'A'
            PROT   = 'L'
            VORG   = ' '
            RFCD   = RFC_SYS
            RF2D   = ' '
            PKNZ   = '0'
       TABLES
            KEYTAB = KEYTAB
            PARTAB = PARTAB
       EXCEPTIONS
            OTHERS = 1.

*** Patch f r Fehler beim Update von Tabellen
*** Setze Aufzeichungsmodus von Mandanten nderungen an.
***
  CALL FUNCTION 'ZDG_RECORDING'
       EXPORTING
            ACTION = 'ON'.

*** Direkt danach resetten
  PERFORM RESET_SYSTEM.

ENDFORM.


*---------------------------------------------------------------------*
*       FORM RESET_SYSTEM                                             *
*---------------------------------------------------------------------*
* Wiederherstellen aller System und Datenbanktabellen                 *
*---------------------------------------------------------------------*
FORM RESET_SYSTEM.

* Alle Systemtabellen mit temp. CATT-Namen l schen

  SELECT * FROM TNODE02_A WHERE TC_NAME = COPY_CATT.
    DELETE TNODE02_A.
  ENDSELECT.

  SELECT * FROM TNODE02_AC WHERE TC_NAME = COPY_CATT.
    DELETE TNODE02_AC.
  ENDSELECT.

  SELECT * FROM TNODE02_AT WHERE TC_NAME = COPY_CATT.
    DELETE TNODE02_AT.
  ENDSELECT.

  SELECT * FROM CATF WHERE ABLNR = COPY_CATT.
    DELETE CATF.
  ENDSELECT.

  SELECT * FROM CATG WHERE ABLNR = COPY_CATT.
    DELETE CATG.
  ENDSELECT.

  SELECT * FROM CATU WHERE ABLNR = COPY_CATT.
    DELETE CATU.
  ENDSELECT.

  SELECT * FROM CATV WHERE ABLNR = COPY_CATT.
    DELETE CATV.
  ENDSELECT.

  SELECT * FROM CATP WHERE ABLNR = COPY_CATT.
    DELETE CATP.
  ENDSELECT.
  COMMIT WORK.

ENDFORM.
*---------------------------------------------------------------------*
*       FORM RESET_INTERNAL                                           *
*---------------------------------------------------------------------*
* L schen aller internen Datenbanktabellen                            *
*---------------------------------------------------------------------*
FORM RESET_INTERNAL.

* Alle Variablen l schen
  LOC_TABIX = '0'.

* Alle interne Tabellen l schen

  LOOP AT I_TNODE02_A.
    DELETE I_TNODE02_A.
  ENDLOOP.

  LOOP AT I_TNODE02_AC.
    DELETE I_TNODE02_AC.
  ENDLOOP.

  LOOP AT I_TNODE02_AT.
    DELETE I_TNODE02_AT.
  ENDLOOP.

  LOOP AT I_CATG.
    DELETE I_CATG.
  ENDLOOP.

  LOOP AT I_CATU.
    DELETE I_CATU.
  ENDLOOP.

  LOOP AT I_CATP.
    DELETE I_CATP.
  ENDLOOP.

  LOOP AT IO_CATF.
    DELETE IO_CATF.
  ENDLOOP.

  LOOP AT IO_CATP.
    DELETE IO_CATP.
  ENDLOOP.

  COMMIT WORK.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  DEFAULT_VARIANTS
*&---------------------------------------------------------------------*
*   Default-Variante in die Startliste der auszuf hrenden Varianten    *
*   eintragen, damit sie markiert wird                                 *
*----------------------------------------------------------------------*
FORM DEFAULT_VARIANTS.

*** Alte Elemente der Varianten-Startliste zur Sicherheit l schen
  LOOP AT KEYTAB.
    DELETE KEYTAB.
  ENDLOOP.

  LOOP AT PARTAB.
    DELETE PARTAB.
  ENDLOOP.


*** Beim Catt in Cattliste hinzuf gen

  KEYTAB-ABLNR = COPY_CATT.
  KEYTAB-VARNT = '0'.
  APPEND KEYTAB.

  LOOP AT IO_CATP WHERE ABLNR = COPY_CATT AND
                        VARID = '0' AND
                        PATYP = 'I'.

    PARTAB-ABLNR = COPY_CATT.
    PARTAB-LFDNR = '0'.
    PARTAB-PARNA = IO_CATP-PARNA.
    PARTAB-PAVAL = IO_CATP-PAVAL.
    PARTAB-PATYP = IO_CATP-PATYP.
    APPEND PARTAB.
  ENDLOOP.
ENDFORM.



************************************************************************
* FORM    LOAD_PIC_FROM_DB
************************************************************************
FORM LOAD_PIC_FROM_DB
     TABLES PIC_DATA
     USING PIC_NAME
     CHANGING PIC_SIZE.
  DATA QUERY_TABLE LIKE W3QUERY OCCURS 1 WITH HEADER LINE.
  DATA HTML_TABLE LIKE W3HTML OCCURS 1.
  DATA RETURN_CODE LIKE  W3PARAM-RET_CODE.
  DATA CONTENT_TYPE LIKE  W3PARAM-CONT_TYPE.
  DATA CONTENT_LENGTH LIKE  W3PARAM-CONT_LEN.

  REFRESH QUERY_TABLE.
  QUERY_TABLE-NAME = '_OBJECT_ID'.
  QUERY_TABLE-VALUE = PIC_NAME.
  APPEND QUERY_TABLE.

  CALL FUNCTION 'WWW_GET_MIME_OBJECT'
       TABLES
            QUERY_STRING   = QUERY_TABLE
            HTML           = HTML_TABLE
            MIME           = PIC_DATA
       CHANGING
            RETURN_CODE    = RETURN_CODE
            CONTENT_TYPE   = CONTENT_TYPE
            CONTENT_LENGTH = CONTENT_LENGTH
        EXCEPTIONS
             INVALID_TABLE       = 1
             PARAMETER_NOT_FOUND = 2
             OTHERS              = 3.
  IF SY-SUBRC = 0.
    PIC_SIZE = CONTENT_LENGTH.
  ENDIF.
ENDFORM.


*** Includes der PAI/PBO Module

INCLUDE ZCATTSTART_PBO.
INCLUDE ZCATTSTART_PAI.
