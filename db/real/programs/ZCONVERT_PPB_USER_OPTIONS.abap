*&---------------------------------------------------------------------*
*& Report  ZCONVERT_PPB_USER_OPTIONS
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZCONVERT_PPB_USER_OPTIONS.

data:  lt_usr_sel_mcs01 like mcs01 occurs 0 with header line,
       LT_USR02         TYPE TABLE OF USR02 WITH HEADER LINE.

TYPES: BEGIN OF oldmcs01,
          TABNAME    LIKE MCS01-TABNAME,
          FIELDNAME  LIKE MCS01-FIELDNAME,
          LANGU      LIKE MCS01-LANGU,
          POSITION   LIKE MCS01-POSITION,
          OFFSET     LIKE MCS01-OFFSET,
          DOMNAME    LIKE MCS01-DOMNAME,
          ROLLNAME   LIKE MCS01-ROLLNAME,
          CHECKTABLE LIKE MCS01-CHECKTABLE,
          LENG       LIKE MCS01-LENG,
          INTLEN     LIKE MCS01-INTLEN,
          OUTPUTLEN  LIKE MCS01-OUTPUTLEN,
          DECIMALS   LIKE MCS01-DECIMALS,
          DATATYPE   LIKE MCS01-DATATYPE,
          INTTYPE    LIKE MCS01-INTTYPE,
          REFTABLE   LIKE MCS01-REFTABLE,
          REFFIELD   LIKE MCS01-REFFIELD,
          PRECFIELD  LIKE MCS01-PRECFIELD,
          AUTHORID   LIKE MCS01-AUTHORID,
          MEMORYID   LIKE MCS01-MEMORYID,
          LOGFLAG    LIKE MCS01-LOGFLAG,
          MASK       LIKE MCS01-MASK,
          MASKLEN    LIKE MCS01-MASKLEN,
          CONVEXIT   LIKE MCS01-CONVEXIT,
          HEADLEN    LIKE MCS01-HEADLEN,
          SCRLEN1    LIKE MCS01-SCRLEN1,
          SCRLEN2    LIKE MCS01-SCRLEN2,
          SCRLEN3    LIKE MCS01-SCRLEN3,
          FIELDTEXT  LIKE MCS01-FIELDTEXT,
          REPTEXT    LIKE MCS01-REPTEXT,
          SCRTEXT_S  LIKE MCS01-SCRTEXT_S,
          SCRTEXT_M  LIKE MCS01-SCRTEXT_M,
          SCRTEXT_L  LIKE MCS01-SCRTEXT_L,
          KEYFLAG    LIKE MCS01-KEYFLAG,
          LOWERCASE  LIKE MCS01-LOWERCASE,
          MAC        LIKE MCS01-MAC,
          GENKEY     LIKE MCS01-GENKEY,
          NOFORKEY   LIKE MCS01-NOFORKEY,
          VALEXI     LIKE MCS01-VALEXI,
          NOAUTHCH   LIKE MCS01-NOAUTHCH,
          SIGN       LIKE MCS01-SIGN,
          DYNPFLD    LIKE MCS01-DYNPFLD,
          F4AVAILABL LIKE MCS01-F4AVAILABL,
          COMPTYPE   LIKE MCS01-COMPTYPE,
          LFIELDNAME LIKE MCS01-LFIELDNAME,
          TABIX      LIKE MCS01-TABIX,
          QUTAB      LIKE MCS01-QUTAB,
          QUFNA      LIKE MCS01-QUFNA,
          SQTAB      LIKE MCS01-SQTAB,
          SQFNA      LIKE MCS01-SQFNA,
          DISPL_ONLY LIKE MCS01-DISPL_ONLY,
          GESAMTKZ   LIKE MCS01-GESAMTKZ,
                    GRPKZ      LIKE MCS01-GRPKZ,
          FCODE      LIKE MCS01-FCODE,
          GROUP      LIKE MCS01-GROUP,
          SORT_DOWN  LIKE MCS01-SORT_DOWN,
          GROUPING   LIKE MCS01-GROUPING,
          FACTOR     LIKE MCS01-FACTOR,
          ODECIMALS  LIKE MCS01-ODECIMALS,
          SDECIMALS  LIKE MCS01-SDECIMALS,
       END OF oldmcs01.

data: lt_usr_sel_mcs01_old type oldmcs01 occurs 0
      with header line.

tables: PSPPT_INDX, usr02.

TYPES: BEGIN OF INDXKEYS,
        SRTFD LIKE PSPPT_INDX-SRTFD,
       END OF INDXKEYS.

DATA: INDXKEY_STRUCT TYPE INDXKEYS,
      INDXKEY_TAB TYPE STANDARD TABLE OF INDXKEYS,
      INDXKEY_TAB_USR TYPE STANDARD TABLE OF INDXKEYS
         with header line.

DATA: lv_indxkey LIKE PSPPT_INDX-SRTFD,
      LV_BNAME   TYPE USR02-BNAME.


selection-screen uline.
selection-screen skip 1.
SELECT-OPTIONS: S_BNAME FOR LV_BNAME.
selection-screen skip 1.


selection-screen uline.
selection-screen skip 1.
PARAMETERS: p_modus TYPE xfeld default 'X'.
selection-screen skip 1.
selection-screen uline.

Start-Of-Selection.

  SELECT * FROM USR02 INTO TABLE LT_USR02 WHERE BNAME IN S_BNAME.

  LOOP AT LT_USR02.
    CONCATENATE 'FAW_' LT_USR02-BNAME '46C'
                into INDXKEY_TAB_USR-SRTFD.
    APPEND INDXKEY_TAB_USR.

    CONCATENATE 'GRP_' LT_USR02-BNAME '46C'
                into INDXKEY_TAB_USR-SRTFD.
    APPEND INDXKEY_TAB_USR.

    CONCATENATE 'SRT_' LT_USR02-BNAME '46C'
                into INDXKEY_TAB_USR-SRTFD.
    APPEND INDXKEY_TAB_USR.

    CONCATENATE 'FLT_' LT_USR02-BNAME '46C'
                into INDXKEY_TAB_USR-SRTFD.
    APPEND INDXKEY_TAB_USR.
    CONCATENATE 'FLT_RANGE_' LT_USR02-BNAME '46C'
            into INDXKEY_TAB_USR-SRTFD.
APPEND INDXKEY_TAB_USR.

CONCATENATE 'ASS_' LT_USR02-BNAME '46C'
            into INDXKEY_TAB_USR-SRTFD.
APPEND INDXKEY_TAB_USR.

CONCATENATE 'ASN_' LT_USR02-BNAME '46C'
            into INDXKEY_TAB_USR-SRTFD.
APPEND INDXKEY_TAB_USR.

CONCATENATE 'LOBJ_' LT_USR02-BNAME '46C'
            into INDXKEY_TAB_USR-SRTFD.
APPEND INDXKEY_TAB_USR.

CONCATENATE 'CBP_' LT_USR02-BNAME '46C'
            into INDXKEY_TAB_USR-SRTFD.
APPEND INDXKEY_TAB_USR.

CONCATENATE 'CGR_' LT_USR02-BNAME '46C'
            into INDXKEY_TAB_USR-SRTFD.
APPEND INDXKEY_TAB_USR.

CONCATENATE 'CXP_' LT_USR02-BNAME '46C'
            into INDXKEY_TAB_USR-SRTFD.
APPEND INDXKEY_TAB_USR.

CONCATENATE 'CY01_' LT_USR02-BNAME '46C'
            into INDXKEY_TAB_USR-SRTFD.
            APPEND INDXKEY_TAB_USR.

  ENDLOOP.

End-Of-Selection.

  SELECT SRTFD
    FROM PSPPT_INDX
    INTO TABLE INDXKEY_TAB
     FOR ALL ENTRIES IN INDXKEY_TAB_USR
    WHERE SRTFD = INDXKEY_TAB_USR-SRTFD.

  LOOP AT INDXKEY_TAB INTO lv_indxkey.
    import lt_usr_sel_mcs01_old from database psppt_indx(st)
           id lv_indxkey.
      MOVE:
      lt_usr_sel_mcs01_old-TABNAME    to lt_usr_sel_mcs01-TABNAME,
      lt_usr_sel_mcs01_old-FIELDNAME  to lt_usr_sel_mcs01-FIELDNAME,
      lt_usr_sel_mcs01_old-LANGU      to lt_usr_sel_mcs01-LANGU,
      lt_usr_sel_mcs01_old-POSITION   to lt_usr_sel_mcs01-POSITION,
      lt_usr_sel_mcs01_old-OFFSET     to lt_usr_sel_mcs01-OFFSET,
      lt_usr_sel_mcs01_old-DOMNAME    to lt_usr_sel_mcs01-DOMNAME,
      lt_usr_sel_mcs01_old-ROLLNAME   to lt_usr_sel_mcs01-ROLLNAME,
      lt_usr_sel_mcs01_old-CHECKTABLE to lt_usr_sel_mcs01-CHECKTABLE,
      lt_usr_sel_mcs01_old-LENG       to lt_usr_sel_mcs01-LENG,
      lt_usr_sel_mcs01_old-INTLEN     to lt_usr_sel_mcs01-INTLEN,
      lt_usr_sel_mcs01_old-OUTPUTLEN  to lt_usr_sel_mcs01-OUTPUTLEN,
      lt_usr_sel_mcs01_old-DECIMALS   to lt_usr_sel_mcs01-DECIMALS,
      lt_usr_sel_mcs01_old-DATATYPE   to lt_usr_sel_mcs01-DATATYPE,
      lt_usr_sel_mcs01_old-INTTYPE    to lt_usr_sel_mcs01-INTTYPE,
      lt_usr_sel_mcs01_old-REFTABLE   to lt_usr_sel_mcs01-REFTABLE,
      lt_usr_sel_mcs01_old-REFFIELD   to lt_usr_sel_mcs01-REFFIELD,
      lt_usr_sel_mcs01_old-PRECFIELD  to lt_usr_sel_mcs01-PRECFIELD,
      lt_usr_sel_mcs01_old-AUTHORID   to lt_usr_sel_mcs01-AUTHORID,
lt_usr_sel_mcs01_old-MEMORYID   to lt_usr_sel_mcs01-MEMORYID,
lt_usr_sel_mcs01_old-LOGFLAG    to lt_usr_sel_mcs01-LOGFLAG,
lt_usr_sel_mcs01_old-MASK       to lt_usr_sel_mcs01-MASK,
lt_usr_sel_mcs01_old-MASKLEN    to lt_usr_sel_mcs01-MASKLEN,
lt_usr_sel_mcs01_old-CONVEXIT   to lt_usr_sel_mcs01-CONVEXIT,
lt_usr_sel_mcs01_old-HEADLEN    to lt_usr_sel_mcs01-HEADLEN,
lt_usr_sel_mcs01_old-SCRLEN1    to lt_usr_sel_mcs01-SCRLEN1,
lt_usr_sel_mcs01_old-SCRLEN2    to lt_usr_sel_mcs01-SCRLEN2,
lt_usr_sel_mcs01_old-SCRLEN3    to lt_usr_sel_mcs01-SCRLEN3,
lt_usr_sel_mcs01_old-FIELDTEXT  to lt_usr_sel_mcs01-FIELDTEXT,
lt_usr_sel_mcs01_old-REPTEXT    to lt_usr_sel_mcs01-REPTEXT,
lt_usr_sel_mcs01_old-SCRTEXT_S  to lt_usr_sel_mcs01-SCRTEXT_S,
lt_usr_sel_mcs01_old-SCRTEXT_M  to lt_usr_sel_mcs01-SCRTEXT_M,
lt_usr_sel_mcs01_old-SCRTEXT_L  to lt_usr_sel_mcs01-SCRTEXT_L,
lt_usr_sel_mcs01_old-KEYFLAG    to lt_usr_sel_mcs01-KEYFLAG,
lt_usr_sel_mcs01_old-LOWERCASE  to lt_usr_sel_mcs01-LOWERCASE,
lt_usr_sel_mcs01_old-MAC        to lt_usr_sel_mcs01-MAC,
lt_usr_sel_mcs01_old-GENKEY     to lt_usr_sel_mcs01-GENKEY,
lt_usr_sel_mcs01_old-NOFORKEY   to lt_usr_sel_mcs01-NOFORKEY,
lt_usr_sel_mcs01_old-VALEXI     to lt_usr_sel_mcs01-VALEXI,
lt_usr_sel_mcs01_old-NOAUTHCH   to lt_usr_sel_mcs01-NOAUTHCH,
lt_usr_sel_mcs01_old-SIGN       to lt_usr_sel_mcs01-SIGN,
lt_usr_sel_mcs01_old-DYNPFLD    to lt_usr_sel_mcs01-DYNPFLD,
lt_usr_sel_mcs01_old-F4AVAILABL to lt_usr_sel_mcs01-F4AVAILABL,
lt_usr_sel_mcs01_old-COMPTYPE   to lt_usr_sel_mcs01-COMPTYPE,


                lt_usr_sel_mcs01_old-LFIELDNAME to
lt_usr_sel_mcs01-LFIELDNAME,
      lt_usr_sel_mcs01_old-TABIX      to lt_usr_sel_mcs01-TABIX,
      lt_usr_sel_mcs01_old-QUTAB      to lt_usr_sel_mcs01-QUTAB,
      lt_usr_sel_mcs01_old-QUFNA      to lt_usr_sel_mcs01-QUFNA,
      lt_usr_sel_mcs01_old-SQTAB      to lt_usr_sel_mcs01-SQTAB,
      lt_usr_sel_mcs01_old-SQFNA      to lt_usr_sel_mcs01-SQFNA,
      lt_usr_sel_mcs01_old-DISPL_ONLY to lt_usr_sel_mcs01-DISPL_ONLY,
      lt_usr_sel_mcs01_old-GESAMTKZ   to lt_usr_sel_mcs01-GESAMTKZ,
      lt_usr_sel_mcs01_old-GRPKZ      to lt_usr_sel_mcs01-GRPKZ,
      lt_usr_sel_mcs01_old-FCODE      to lt_usr_sel_mcs01-FCODE,
      lt_usr_sel_mcs01_old-GROUP      to lt_usr_sel_mcs01-GROUP,
      lt_usr_sel_mcs01_old-SORT_DOWN  to lt_usr_sel_mcs01-SORT_DOWN,
      lt_usr_sel_mcs01_old-GROUPING   to lt_usr_sel_mcs01-GROUPING,
      lt_usr_sel_mcs01_old-FACTOR     to lt_usr_sel_mcs01-FACTOR,
      lt_usr_sel_mcs01_old-ODECIMALS  to lt_usr_sel_mcs01-ODECIMALS,
      lt_usr_sel_mcs01_old-SDECIMALS  to lt_usr_sel_mcs01-SDECIMALS.
      IF p_modus IS INITIAL.
        export lt_usr_sel_mcs01
               to database psppt_indx(st) id lv_indxkey.

      ENDIF.
      Write: / LT_USR02-BNAME,
               (30) lv_indxkey.
  ENDLOOP.
