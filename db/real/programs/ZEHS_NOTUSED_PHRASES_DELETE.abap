*&---------------------------------------------------------------------*
*& Report  ZEHS_NOTUSED_PHRASES_DELETE                                 *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZEHS_NOTUSED_PHRASES_DELETE.

INCLUDE CBUI09.
TYPE-POOLS: ESPPH.

PARAMETERS: CATPIN      LIKE ESTPH-CATPIN,
            FLG_TEST(1) TYPE C                 DEFAULT 'X',
            FLG_PROT(1) TYPE C                 DEFAULT 'X'.

DATA: L_ESTPHREC        LIKE ESTPH,
      L_KEYTAB          LIKE RCGSTDRECN OCCURS 10000 WITH HEADER LINE,
      L_USG_SUB_TAB     TYPE ESPPH_USAGE_SUB_TAB_TYPE WITH HEADER LINE,
      L_USG_LAY_TAB     TYPE ESPPH_USAGE_LAY_TAB_TYPE WITH HEADER LINE,
      L_USG_DG_TAB      TYPE ESPPH_USAGE_DG_TAB_TYPE WITH HEADER LINE,
      L_USG_IHS_TAB     TYPE ESPPH_USAGE_IHS_TAB_TYPE WITH HEADER LINE,
      L_USG_dgsd_TAB    type espph_usage_dgsd_tab_type with header line,
      L_USG_waste_TAB   type ESPPH_USAGE_WASTMGMT_TAB_TYPE
                             with header line,
*{   INSERT         IDTK914448                                        1
      l_USG_GLM_TAB     TYPE ESPPH_USAGE_GLM_TAB_TYPE with header line,

*}   INSERT
      L_API_PH_DEL_TAB     TYPE ESPPH_APIPH_TAB_TYPE WITH HEADER LINE,
      L_API_PH_DEL_TMP_TAB TYPE ESPPH_APIPH_TAB_TYPE,
      L_DEL_CNT            TYPE I,
      L_NUMBER          TYPE I,
      L_FLG_LOCKFAIL    TYPE ESP1_BOOLEAN,
      L_FLG_ERROR       TYPE ESP1_BOOLEAN,
      L_FLG_WARNING     TYPE ESP1_BOOLEAN,
      L_ADDINF          LIKE RCGADDINF.


* function code --------------------------------------------------------

* Check if IDES copy---------------------------------------------------

CASE sy-sysid.
* Joachim Buchert: added EC3
When 'IDT' OR 'DE3' OR 'DR3' OR 'DH3' OR 'DL3' or 'EC3'.
EXIT.
WHEN OTHERS.

* initialize
CLEAR L_ESTPHREC.

* set the language support
  CALL FUNCTION 'EHSB_LBLS_CONVMODE_SET'
       EXPORTING
            I_FLG_LOCAL_DATACONV = FALSE
*           I_FD_OPSYS           =
       EXCEPTIONS
            CONVMODE_SET_FAILED  = 1
            OTHERS               = 2
            .
  IF SY-SUBRC <> 0.
    BREAK_POINT.
    message s137(C$) with sy-repid 'EHSB_LBLS_CONVMODE_SET' sy-subrc ' '
.
  ENDIF.

* read the primary keys of all phrases from the given catalogue
L_ESTPHREC-CATPIN = CATPIN.
CALL FUNCTION 'C1F0_PHRASES_FIND_BY_HEAD'
     EXPORTING
          I_ESTPHREC       = L_ESTPHREC
          I_VALDAT         = SY-DATUM
       IMPORTING
            E_RECORDS_FOUND  = L_NUMBER
     TABLES
          E_KEYTAB         = L_KEYTAB
*           I_RESTRICTIONTAB =
          .
IF FLG_PROT = 'X'.
  NEW-PAGE.
  WRITE: / 'Delete all not used phrases of the catalogue ', CATPIN.
  WRITE / '=' AS LINE.
  WRITE: / 'Number of phrases in catalogue: ', L_NUMBER.

  message s137(C$) with 'Delete all not used phrases of the catalogue '
                   CATPIN ' '  ' '.
  message s137(C$) with '======================='  ' '  ' ' ' '.
  message s137(C$) with 'Number of phrases in catalogue: '  L_NUMBER ' '
 ' '.

ENDIF.

* check, which of the phrases are used
CALL FUNCTION 'C1F0_PHRASES_USED'
      EXPORTING
*         I_VALDAT               = SY-DATUM
*         I_AENNR                = ' '
*         I_FLG_USED_IN_SUB      = ESP1_TRUE
*         I_FLG_USED_IN_LAY      = ESP1_TRUE
*         I_FLG_USED_IN_DG       = ESP1_TRUE
*         I_FLG_USED_IN_IHS      = ESP1_TRUE
*         I_FLG_USED_IN_DGSD     = ESP1_TRUE
*         I_FLG_USED_IN_WASTMGMT = ESP1_TRUE
          I_FLG_USED_IN_GLM      = TRUE
*    IMPORTING
*         E_FLG_PHRASES_USED     =
     TABLES
          I_RECN_TAB           = L_KEYTAB
          E_USAGE_SUB_TAB      = L_USG_SUB_TAB
          E_USAGE_LAY_TAB      = L_USG_LAY_TAB
          E_USAGE_DG_TAB       = L_USG_DG_TAB
          E_USAGE_IHS_TAB      = L_USG_IHS_TAB
          E_USAGE_DGSD_TAB     = l_usg_dgsd_tab
          E_USAGE_WASTMGMT_TAB = l_usg_waste_tab
*{   INSERT         IDTK914448                                        2
          E_USAGE_GLM_TAB      = l_USG_GLM_TAB
*}   INSERT
     EXCEPTIONS
          MISSING_EXPORT_TABLE   = 1
          OTHERS                 = 2
          .
IF SY-SUBRC <> 0.
  break_point.
  message e137(c$) with sy-repid 'C1F0_PHRASES_USED' sy-subrc ' '.
  RAISE_ERROR PHRASE_USAGE_FUNCTION.
ENDIF.

* fill the not used phrases into the deletion table
L_NUMBER = 0.
SORT L_USG_SUB_TAB BY RECN.
SORT L_USG_DG_TAB BY RECN.
SORT L_USG_LAY_TAB BY RECN.
SORT L_USG_IHS_TAB BY RECN.
SORT L_USG_dgsd_TAB BY RECN.
SORT L_USG_waste_TAB BY RECN.
LOOP AT L_KEYTAB.
* check usage in substances
  READ TABLE L_USG_SUB_TAB WITH KEY RECN = L_KEYTAB-RECN
             BINARY SEARCH.
  IF SY-SUBRC NE 0.
*   check usage in layouts
    READ TABLE L_USG_LAY_TAB WITH KEY RECN = L_KEYTAB-RECN
               BINARY SEARCH.
    IF SY-SUBRC NE 0.
*     check usage in dangerous goods
      READ TABLE L_USG_DG_TAB WITH KEY RECN = L_KEYTAB-RECN
                 BINARY SEARCH.
      IF SY-SUBRC NE 0.
*       check usage in industrial hygiene
        READ TABLE L_USG_IHS_TAB WITH KEY RECN = L_KEYTAB-RECN
                   BINARY SEARCH.
        IF SY-SUBRC NE 0.
*         check usage in dangerous goods
          READ TABLE L_USG_dgsd_TAB WITH KEY RECN = L_KEYTAB-RECN
                     BINARY SEARCH.
          IF SY-SUBRC NE 0.
*           check usage in waste management
            READ TABLE L_USG_waste_TAB WITH KEY RECN = L_KEYTAB-RECN
                       BINARY SEARCH.
            IF SY-SUBRC NE 0.
*{   INSERT         IDTK914448                                        3
*             check usage in GLM
              READ TABLE L_usg_glm_TAB WITH KEY RECN = L_KEYTAB-RECN
                         BINARY SEARCH.
              IF SY-SUBRC NE 0.
*}   INSERT
*             collect not used phrases
              L_NUMBER = L_NUMBER + 1.
              L_API_PH_DEL_TAB-RECN = L_KEYTAB-RECN.
              l_api_ph_del_tab-valfr = sy-datum.
              l_api_ph_del_tab-valto = sy-datum.
              APPEND L_API_PH_DEL_TAB.
*{   INSERT         IDTK914448                                        4
              ENDIF.
*}   INSERT
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
ENDLOOP.

IF FLG_PROT = 'X'.
  WRITE: / 'Number of not used phrases: ', L_NUMBER.
  message s137(c$) with 'Number of not used phrases: ' L_NUMBER ' '  ' '
.
ENDIF.

*Do.
* if flg_prot = space.
*   exit.
* endif.
*enddo.

* call the delete api
  l_del_cnt = 0.
  refresh l_api_ph_del_tmp_tab[].
  clear   l_api_ph_del_tmp_tab.

  loop at l_api_ph_del_tab.
    l_del_cnt = l_del_cnt + 1.
    append l_api_ph_del_tab to l_api_ph_del_tmp_tab.

    if l_del_cnt > 999.
      perform l_delete_phrases
              tables  l_api_ph_del_tmp_tab
              using   flg_prot
                      flg_test.

      refresh l_api_ph_del_tmp_tab[].
      clear   l_api_ph_del_tmp_tab.
      l_del_cnt = 0.
    endif.

  endloop.

* delete the last chunk
  if not l_api_ph_del_tmp_tab is initial.
    perform l_delete_phrases
            tables  l_api_ph_del_tmp_tab
            using  flg_prot
                   flg_test.
  endif.

ENDCASE.

******** End report

*&---------------------------------------------------------------------*
*&      Form  l_delete_phrases
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_L_API_PH_DEL_TMP_TAB  text
*----------------------------------------------------------------------*
FORM l_delete_phrases
     TABLES X_API_PH_DEL_TMP_TAB type ESPPH_APIPH_TAB_TYPE
     USING  VALUE(I_FLG_PROT)        TYPE C
            VALUE(I_FLG_TEST)        TYPE C.


DATA: L_ADDINF          LIKE RCGADDINF,
      L_FLG_LOCKFAIL    TYPE ESP1_BOOLEAN,
      L_FLG_ERROR       TYPE ESP1_BOOLEAN,
      L_FLG_WARNING     TYPE ESP1_BOOLEAN.

* function code --------------------------------------------------------

  l_addinf-valdat = sy-datum.

  CALL FUNCTION 'C1F0_PHRASES_DELETE'
       EXPORTING
         I_ADDINF                      = L_ADDINF
*        I_FLG_CHECK_ONLY              = ESP1_FALSE
         I_FLG_WITH_USAGE              = FALSE
         I_FLG_HEADER                  = TRUE
*        I_FLG_TEXT                    = ESP1_FALSE
*        I_FLG_REF                     = ESP1_FALSE
*        I_FLG_JOIN                    = ESP1_FALSE
       IMPORTING
         E_FLG_LOCKFAIL                = L_FLG_LOCKFAIL
         E_FLG_ERROR                   = L_FLG_ERROR
         E_FLG_WARNING                 = L_FLG_WARNING
       TABLES
         X_API_HEADER_TAB              = L_API_PH_DEL_tmp_TAB
*        X_API_TEXT_TAB                =
*        X_API_REF_TAB                 =
*        X_API_JOIN_TAB                =
*        E_USAGE_SUB_TAB               =
*        E_USAGE_LAY_TAB               =
*        E_USAGE_DG_TAB                =
*        E_USAGE_IHS_TAB               =
       EXCEPTIONS
         NO_OBJECT_SPECIFIED           = 1
         PARAMETER_ERROR               = 2
         KEYDATE_OR_CHANGENUMBER_ERROR = 3
         OTHERS                        = 4.
  IF SY-SUBRC <> 0.
    BREAK_POINT.
    message e137(c$) with sy-repid 'C1F0_PHRASES_DELETE' sy-subrc ' '.
  ENDIF.

  IF L_FLG_LOCKFAIL = TRUE OR
     L_FLG_ERROR = TRUE.
    DELETE X_API_PH_DEL_tmp_TAB WHERE
             ERRORMODE NE ESPAP_ERRORMODE-NONE.
  ENDIF.
  DESCRIBE TABLE X_API_PH_DEL_TMP_TAB LINES L_NUMBER.

  IF I_FLG_PROT = 'X'.
     write: / 'Number of deleted phrases: ', L_NUMBER.
     message s137(c$) with 'Number of deleted phrases: ' L_NUMBER
             ' ' ' '.
  ENDIF.

  BREAK_POINT.
  IF I_FLG_TEST = SPACE.
    CALL FUNCTION 'C1F0_PHRASES_SAVE_TO_DB'
         EXPORTING
              I_FLG_COMMIT          = ESP1_TRUE
         EXCEPTIONS
              COMMIT_NOT_SUCCESSFUL = 1
              OTHERS                = 2.
    IF SY-SUBRC <> 0.
      message e137(c$) with sy-repid 'C1F0_PHRASES_SAVE_TO_DB' sy-subrc
                       ' '.
    ENDIF.
  ENDIF.
ENDFORM.                    " l_delete_phrases
