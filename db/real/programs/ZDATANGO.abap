


REPORT  ZDATANGO.
*&---------------------------------------------------------------------*
*&  Report         ZDATANGO                                            *
*&---------------------------------------------------------------------*
*& Aufruf URL mit Kontextinformationen
*&---------------------------------------------------------------------*
*& Change History                                                      *
*& 17.06.2005     coding                                               *
*& 19.06.2005     coding                                               *
*& 23.06.2005     check Rel.4.0 & 4.5                                  *
*& 25.08.2005     initialisierungen    RS 25.08.2005                   *
*& 26.08.2005     knh: deleted old ZDATANGO Table Stuff                *
*& 04.09.2006     knh: va_datango_ulr & p_service_file_name ge ndert   *
*&---------------------------------------------------------------------*


*&---------------------------------------------------------------------*
* declation of data                                                    *
*&---------------------------------------------------------------------*
TYPES:

  url_tag_t(20)                   TYPE c,
  url_tag_form_t(20)              TYPE c,

  BEGIN OF url_tag_table_struc_t,
    tag                           TYPE url_tag_t,
    tag_form                      TYPE url_tag_form_t,
    wp_url_type                   TYPE wp_url_tp,
  END OF url_tag_table_struc_t,

  url_tag_table_t                 TYPE STANDARD TABLE OF
                                       url_tag_table_struc_t,
  BEGIN OF str_url_params_t,
    paramname                     TYPE string,              " 4.5
    paramvalue                    TYPE string,              " 4.5
  END OF str_url_params_t,

  url_param_tbl_t                 TYPE STANDARD TABLE OF
                                       str_url_params_t,

  urltrns_tbl_t                   TYPE STANDARD TABLE OF
                                       urltrns,             " 4.5

   ty_srv_fna_c(64)               type c.

* dd-tables
TABLES: help_info. "  bergabewerte f r den Helpprozessor

* internal tables
DATA: url_param_tbl     TYPE TABLE OF url_params,
      url_param_str_tbl TYPE url_param_tbl_t,
      tb_dfies_tab      TYPE TABLE OF dfies,
      field_params_tbl  TYPE url_param_tbl_t.

* workareas
DATA: url_param_wa  TYPE url_params,
      wa_params_tbl TYPE str_url_params_t,
      wa_dfies_tab  TYPE dfies,
      wa_syst       TYPE syst,
      wa_help_info  TYPE help_info,
      wa_error_msg  TYPE t100.

* import/export paramwter for fbs 'DDIF_TABL_GET'
DATA: i_tabname  TYPE ddobjname,
      e_gotstate TYPE ddgotstate,
      e_dd02v_wa TYPE dd02v,                                " 4.0
      e_dd09l_wa TYPE dd09v.                                " 4.0

* Variablen
DATA: va_url_datango(132)   TYPE c,
      va_ulr_composed(2048) TYPE c,
      va_url_length         TYPE i,
      va_ulr_go(1024)       TYPE c,
      va_spras(2)           type c,
      va_fieldname          TYPE fieldname,
*    	va_datango_ulr        TYPE srv_fna_c,
      va_datango_ulr        TYPE string,                    " 4.5
      va_value_char         TYPE char10,
      service_url           TYPE service_rl,                " 4.5
      service_url_str       TYPE string,                    " 4.5
      query_param_value     TYPE url_param.                 " 4.0

DATA: int  TYPE i,
      int2 TYPE i,
**** Biermann SMC 25.11.2010 Anzahl g ltiger Zeilen
      count type i.

* field symbols
FIELD-SYMBOLS: <n>,                                         " fieldnamr
               <v>.     " fieldvalue

* constants

*   change here  *******************************************************
CONSTANTS: co_url_datango           TYPE text132    VALUE
   'http://ihr.server.de/ihr/pfad/context.html', "
************************************************************************
           co_start_sign_url_params TYPE char1      VALUE '?',
           co_urlmax_length         TYPE i          VALUE  1024,
           co_tabname_syst          TYPE ddobjname  VALUE 'SYST',
           co_tabname_help_info     TYPE ddobjname  VALUE 'HELP_INFO',
           co_tabname_zdatango      TYPE ddobjname  VALUE 'ZDATANGO',
           co_status_aktiv          TYPE ddgotstate VALUE 'A',
           co_arbgb_sd              TYPE arbgb      VALUE 'SD',
           co_msgnr_836             TYPE msgnr      VALUE '836',
           co_datatype_int4         TYPE dynptype   VALUE 'INT4'.


CONSTANTS: " ausgew hlte Systemfelder: Parameter zur datango url

           co_fieldname_langu      TYPE text10 VALUE 'LANGU',
           co_fieldname_mandt      TYPE text10 VALUE 'MANDT',
           co_fieldname_dbsys      TYPE text10 VALUE 'DBSYS',
           co_fieldname_sysid      TYPE text10 VALUE 'SYSID',
           co_fieldname_opsys      TYPE text10 VALUE 'OPSYS',
           co_fieldname_saprl      TYPE text10 VALUE 'SAPRL',
           co_fieldname_datum      TYPE text10 VALUE 'DATUM',
           co_fieldname_uzeit      TYPE text10 VALUE 'UZEIT',
           co_fieldname_repid      TYPE text10 VALUE 'REPID',
           co_fieldname_uname      TYPE text10 VALUE 'UNAME'.

CONSTANTS: " alle Felder aus HELP_INFO: Parameter zur datango url

           co_fieldname_call       TYPE fieldname VALUE 'CALL',
           co_fieldname_object     TYPE fieldname VALUE 'OBJECT',
           co_fieldname_program    TYPE fieldname VALUE 'PROGRAM',
           co_fieldname_dynpro     TYPE fieldname VALUE 'DYNPRO',
           co_fieldname_tabname    TYPE fieldname VALUE 'TABNAME',
           co_fieldname_fieldname  TYPE fieldname VALUE 'FIELDNAME',
           co_fieldname_fieldtype  TYPE fieldname VALUE 'FIELDTYPE',
           co_fieldname_keyword    TYPE fieldname VALUE 'KEYWORD',
           co_fieldname_fldvalue   TYPE fieldname VALUE 'FLDVALUE',
           co_fieldname_mcobj      TYPE fieldname VALUE 'MCOBJ',
           co_fieldname_spras      TYPE fieldname VALUE 'SPRAS',
           co_fieldname_menufunct  TYPE fieldname VALUE 'MENUFUNCT',
           co_fieldname_messageid  TYPE fieldname VALUE 'MESSAGEID',
           co_fieldname_messagenr  TYPE fieldname VALUE 'MESSAGENR',
           co_fieldname_title      TYPE fieldname VALUE 'TITLE',
           co_fieldname_dynprofld  TYPE fieldname VALUE 'DYNPROFLD',
           co_fieldname_dynproflag TYPE fieldname VALUE 'DYNPROFLAG',
           co_fieldname_checktable TYPE fieldname VALUE 'CHECKTABLE',
           co_fieldname_checkfield TYPE fieldname VALUE 'CHECKFIELD',
           co_fieldname_valexist   TYPE fieldname VALUE 'VALEXIST',
           co_fieldname_tcode      TYPE fieldname VALUE 'TCODE',
           co_fieldname_pfkey      TYPE fieldname VALUE 'PFKEY',
           co_fieldname_docukey    TYPE fieldname VALUE 'DOCUKEY',
           co_fieldname_report     TYPE fieldname VALUE 'REPORT',
           co_fieldname_docuid     TYPE fieldname VALUE 'DOCUID',
           co_fieldname_docuobject TYPE fieldname VALUE 'DOCUOBJEC',
           co_fieldname_headertext TYPE fieldname VALUE 'HEADERTEX',
           co_fieldname_f1syshel   TYPE fieldname VALUE 'F1SYSHEL',
           co_fieldname_msgv1      TYPE fieldname VALUE 'MSGV1',
           co_fieldname_msgv2      TYPE fieldname VALUE 'MSGV2',
           co_fieldname_msgv3      TYPE fieldname VALUE 'MSGV3',
           co_fieldname_msgv4      TYPE fieldname VALUE 'MSGV4',
           co_fieldname_show       TYPE fieldname VALUE 'SHOW',
           co_fieldname_pov        TYPE fieldname VALUE 'POV',
           co_fieldname_curow      TYPE fieldname VALUE 'CUROW',
           co_fieldname_cucol      TYPE fieldname VALUE 'CUCOL',
           co_fieldname_sy_dyn     TYPE fieldname VALUE 'SY_DYN',
           co_fieldname_dynpprog   TYPE fieldname VALUE 'DYNPPROG',
           co_fieldname_stepl      TYPE fieldname VALUE 'STEPL',
           co_fieldname_selectart  TYPE fieldname VALUE 'SELECTART'.


CONSTANTS: " format url params

* single characters needed for URL-generation and their ASCII-code
* (needed, if code runs in an EBCDIC environment):
  c_left_brace                    TYPE url_char    VALUE '(',
  c_code_left_brace               TYPE url_code    VALUE '28',
  c_right_brace                   TYPE url_char    VALUE ')',
  c_code_right_brace              TYPE url_code    VALUE '29',
  c_left_angle_bracket            TYPE url_char    VALUE '<',
  c_code_left_angle_bracket       TYPE url_code    VALUE '3C',
  c_right_angle_bracket           TYPE url_char    VALUE '>',
  c_code_right_angle_bracket      TYPE url_code    VALUE '3E',
  c_hash_sign                     TYPE url_char    VALUE '#',
  c_code_hash_sign                TYPE url_code    VALUE '23',
  c_double_quote                  TYPE url_char    VALUE '"',
  c_code_double_quote             TYPE url_code    VALUE '22',
  c_blank                         TYPE url_char    VALUE ' ',
  c_code_blank                    TYPE url_code    VALUE '20',
  c_tilde                         TYPE url_char    VALUE '~',
  c_code_tilde                    TYPE url_code    VALUE '7E',
  c_asterisk                      TYPE url_char    VALUE '*',
  c_code_asterisk                 TYPE url_code    VALUE '2A',
  c_at_sign                       TYPE url_char    VALUE '@',
  c_code_at_sign                  TYPE url_code    VALUE '40',
  c_percent                       TYPE url_char    VALUE '%',
  c_code_percent                  TYPE url_code    VALUE '25',
  c_colon                         TYPE url_char    VALUE ':',
  c_code_colon                    TYPE url_code    VALUE '3A',
  c_semicolon                     TYPE url_char    VALUE ';',
  c_code_semicolon                TYPE url_code    VALUE '3B',
  c_comma                         TYPE url_char    VALUE ',',
  c_code_comma                    TYPE url_code    VALUE '2C',
  c_dot                           TYPE url_char    VALUE '.',
  c_code_dot                      TYPE url_code    VALUE '2E',
  c_slash                         TYPE url_char    VALUE '/',
  c_code_slash                    TYPE url_code    VALUE '2F',
  c_exclamation_mark              TYPE url_char    VALUE '!',
  c_code_exclamation_mark         TYPE url_code    VALUE '21',
  c_question_mark                 TYPE url_char    VALUE '?',
  c_code_question_mark            TYPE url_code    VALUE '3F',
  c_equal_sign                    TYPE url_char    VALUE '=',
  c_code_equal_sign               TYPE url_code    VALUE '3D',
  c_dollar_sign                   TYPE url_char    VALUE '$',
  c_code_dollar_sign              TYPE url_code    VALUE '24',
  c_underscore                    TYPE url_char    VALUE '_',
  c_code_underscore               TYPE url_code    VALUE '5F',
  c_minus_sign                    TYPE url_char    VALUE '-',
  c_code_minus_sign               TYPE url_code    VALUE '2D',
  c_plus_sign                     TYPE url_char    VALUE '+',
  c_code_plus_sign                TYPE url_code    VALUE '2B',
  c_ampersand                     TYPE url_char    VALUE '&',
  c_code_ampersand                TYPE url_code    VALUE '26',
  c_single_quote                  TYPE url_char    VALUE '''',
  c_code_single_quote             TYPE url_code    VALUE '60',

* "booleans"
  c_cross                         TYPE flag        VALUE 'X',
  c_space                         TYPE flag        VALUE ' ',
  c_char_code_none                TYPE url_code    VALUE space,
  c_yes                           TYPE c           VALUE 'X',
  c_no                            TYPE c           VALUE ' ',
  c_unknown                       TYPE c           VALUE 'U'.


*&---------------------------------------------------------------------*
* work process                                                         *
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      Form  entry
*&---------------------------------------------------------------------*
*       Aufruf aus FBS HELP_START bei Anwahl der Funktion ZDGO         *
*       "datango help system" im Hilfemenue des Systems
*----------------------------------------------------------------------*
*      -->P_WA_SYST       Systeminformationen aus SYST
*      -->P_WA_HELP_INFO  Help_INFO Importparameter von FBS HELP_START
*----------------------------------------------------------------------*
FORM entry USING    p_syst      TYPE syst
                    p_help_info TYPE help_info
           CHANGING p_message   TYPE t100.

  refresh: url_param_tbl, url_param_str_tbl.            " RS 25.08.2005

  help_info  = p_help_info.
  wa_syst    = p_syst.

  CLEAR wa_error_msg.
  wa_error_msg-sprsl  = sy-langu.
  wa_error_msg-arbgb  = co_arbgb_sd.

* datango URL ermitteln
  va_url_datango = co_url_datango.

  clear va_url_datango.

  select count(*)  from ZDATANGO_URL into count where Active = 'X'.
    if sy-subrc eq 0 and count eq 1.
      select single URL from ZDATANGO_URL into va_url_datango  where Active = 'X'.
     endif.

  IF NOT va_url_datango IS INITIAL.
* Parameter f r datango URL hinzuf gen:

    CLEAR: va_ulr_composed.
* set datango url
    MOVE va_url_datango TO va_ulr_composed.
    int = strlen( va_ulr_composed ).
* get length of url
    va_url_length  = int.
* set sign for start of url parameters
    MOVE co_start_sign_url_params TO va_ulr_composed+int. ADD 1 TO int.

    REFRESH: url_param_tbl.
* get parameters for url datango
    DO 2 TIMES.
      IF sy-index = 1.
* get systemfields as params for datango url
        i_tabname = co_tabname_syst.
      ELSE.
* get context-fields form help_info  as params for datango url
        i_tabname = co_tabname_help_info.
      ENDIF.

      REFRESH: tb_dfies_tab.
      CALL FUNCTION 'DDIF_FIELDINFO_GET'
        EXPORTING
          tabname   = i_tabname
          langu     = sy-langu
        TABLES
          dfies_tab = tb_dfies_tab.

      LOOP AT tb_dfies_tab INTO wa_dfies_tab WHERE

* change here **********************************************************
* Parameter aktivieren/deaktivieren durch /*/ in erster Spalte

* Felder aus SYST
               fieldname = co_fieldname_tcode
            OR fieldname = co_fieldname_langu
            OR fieldname = co_fieldname_uname
*           OR fieldname = co_fieldname_cucol
*           OR fieldname = co_fieldname_curow
* choice further params for url datango by deleting comment sign '*'
            OR fieldname = co_fieldname_mandt
*           OR fieldname = co_fieldname_dbsys
*           OR fieldname = co_fieldname_sysid
*           OR fieldname = co_fieldname_opsys
*           OR fieldname = co_fieldname_saprl
*           OR fieldname = co_fieldname_datum
*           OR fieldname = co_fieldname_uzeit
*            OR fieldname = co_fieldname_repid
* Felder aus HELP_INFO
             OR  fieldname = co_fieldname_program     " RS 25.08.2005
             OR fieldname  = co_fieldname_dynpro
             OR fieldname  = co_fieldname_tabname
             OR fieldname  = co_fieldname_fieldname
             OR fieldname  = co_fieldname_fldvalue
             OR fieldname  = co_fieldname_title
*            OR fieldname = co_fieldname_curow
*            OR fieldname = co_fieldname_cucol
*            OR fieldname = co_fieldname_dynpprog
* choice further params for url datango by deleting comment sign '*'
*    OR fieldname = co_fieldname_spras    " choiced from syst
*    or fieldname = co_fieldname_tcode    " choiced from syst
*    or fieldname = co_fieldname_call
*    or fieldname = co_fieldname_OBJECT
*    or fieldname = co_fieldname_FIELDTYPE
*    or fieldname = co_fieldname_KEYWORD
*    or fieldname = co_fieldname_MCOBJ
*    or fieldname = co_fieldname_MENUFUNCT
*    or fieldname = co_fieldname_MESSAGEID
*    or fieldname = co_fieldname_MESSAGENR
*    or fieldname = co_fieldname_DYNPROFLD
*    or fieldname = co_fieldname_DYNPROFLAG
*    or fieldname = co_fieldname_CHECKTABLE
*    or fieldname = co_fieldname_CHECKFIELD
*    or fieldname = co_fieldname_VALEXIST
*    or fieldname = co_fieldname_PFKEY
*    or fieldname = co_fieldname_DOCUKEY
*    or fieldname = co_fieldname_REPORT
*    or fieldname = co_fieldname_DOCUID
*    or fieldname = co_fieldname_DOCUOBJECT
*    or fieldname = co_fieldname_HEADERTEXT
*    or fieldname = co_fieldname_F1SYSHEL
*    or fieldname = co_fieldname_MSGV1
*    or fieldname = co_fieldname_MSGV2
*    or fieldname = co_fieldname_MSGV3
*    or fieldname = co_fieldname_MSGV4
*    or fieldname = co_fieldname_SHOW
*    or fieldname = co_fieldname_POV
*    or fieldname = co_fieldname_SY_DYN
*    or fieldname = co_fieldname_STEPL
*    or fieldname = co_fieldname_SELECTART
            .                                               " Point
* fill table url_param_tbl
        CLEAR: va_fieldname, int.
        MOVE wa_dfies_tab-tabname TO va_fieldname+int.
        int = strlen( va_fieldname ).
        MOVE '-' TO va_fieldname+int. ADD 1 TO int.
        MOVE wa_dfies_tab-fieldname TO va_fieldname+int.

        ASSIGN va_fieldname   TO <n>.
        ASSIGN (va_fieldname) TO <v>.

* check: field-value not initial
        CHECK NOT <n> IS INITIAL AND
              NOT <v> IS INITIAL.

        CLEAR url_param_wa.
        url_param_wa-paramname  =  wa_dfies_tab-fieldname.

        IF wa_dfies_tab-datatype EQ co_datatype_int4.
* format fields type INT4 to char
          CLEAR va_value_char.
          WRITE  <v> TO va_value_char NO-SIGN LEFT-JUSTIFIED.
          url_param_wa-paramvalue = va_value_char.
        ELSE.
          url_param_wa-paramvalue = <v>.
        ENDIF.

* compute max. length of param
        va_url_length  =  va_url_length  + 1.   " start sign of param
        int = strlen( url_param_wa-paramname ).
        va_url_length  =  va_url_length  + int. " name of param
        va_url_length  =  va_url_length  + 1.   " delimiter =
        va_url_length  =  va_url_length  +
                        wa_dfies_tab-outputlen. " max. outputlength
* check limit of url string
        IF va_url_length <= co_urlmax_length.
          APPEND url_param_wa TO url_param_tbl.
        ELSE.
          EXIT.
        ENDIF.
      ENDLOOP.
    ENDDO.

    LOOP AT url_param_tbl INTO url_param_wa.
      MOVE-CORRESPONDING url_param_wa TO wa_params_tbl.
      if url_param_wa-PARAMNAME eq co_fieldname_langu or
         url_param_wa-PARAMNAME eq co_fieldname_spras.
        int = strlen( url_param_wa-PARAMvalue ).
        if int = 1.
          clear va_spras.
          select single LAISO
          from t002
          into va_spras
          where spras = sy-langu.
          if sy-subrc = 0.
            wa_params_tbl-PARAMvalue = va_spras.
          endif.
        endif.
      endif.
      APPEND wa_params_tbl TO url_param_str_tbl.
    ENDLOOP.

    clear: va_datango_ulr, service_url_str, service_url. " RS 25.08.2005
    va_datango_ulr =  va_url_datango.
    PERFORM build_its_url
      USING
        va_datango_ulr
        field_params_tbl[]
        url_param_str_tbl[]
      CHANGING
        service_url_str.

    service_url = service_url_str.
* transform critical characters to %-codes in service_url
    CALL FUNCTION 'URL_ESCAPE_CRITICAL_CHARS'
      EXPORTING
        url_in  = service_url
      IMPORTING
        url_out = service_url.

    CLEAR va_ulr_go.
    va_ulr_go = service_url+0(1024).

    CALL FUNCTION 'CALL_BROWSER'
     EXPORTING
       URL                          =  va_ulr_go
       WINDOW_NAME                  = 'DATANGO_HELP'
*   NEW_WINDOW                   = ' '
*   BROWSER_TYPE                 =
*   CONTEXTSTRING                =
     EXCEPTIONS
       FRONTEND_NOT_SUPPORTED       = 1
       FRONTEND_ERROR               = 2
       PROG_NOT_FOUND               = 3
       NO_BATCH                     = 4
       UNSPECIFIED_ERROR            = 5
       OTHERS                       = 6
              .
    IF SY-SUBRC ne 0.
      wa_error_msg-msgnr  = co_msgnr_836.
      wa_error_msg-text   =
            'Unable to call browser'.
    ENDIF.
  ELSE.
    wa_error_msg-msgnr  = co_msgnr_836.
    wa_error_msg-text   =
     'datango help is not available'(002).
    if count ne 1.
     concatenate wa_error_msg-text ' - URL table error' into wa_error_msg-text separated by space.
    endif.
  ENDIF.

  IF wa_error_msg-msgnr IS INITIAL AND
     wa_error_msg-text  IS INITIAL.
    CLEAR p_message.
  ELSE.
    p_message = wa_error_msg.
  ENDIF.

ENDFORM.                                                    " entry

*&---------------------------------------------------------------------*
*&      Form build_its_url
*&---------------------------------------------------------------------*
FORM build_its_url
  USING
*   p_service_file_name        TYPE srv_fna_c               " 4.0
    p_service_file_name        TYPE string                  " 4.5
    p_field_param_tbl          TYPE url_param_tbl_t " not to be escaped
    p_url_param_tbl            TYPE url_param_tbl_t " to be escaped
  CHANGING
    p_service_url              TYPE string.                 " 4.5

  DATA:
    s_service_file_name        TYPE string,                 " 4.5
    is_first_param             TYPE c,
    wa_url_param               TYPE str_url_params_t,
    subrc                      LIKE sy-subrc.

  s_service_file_name = p_service_file_name.

  p_service_url = s_service_file_name.

* change the non-query-part to lower-case-letters

  TRANSLATE p_service_url TO LOWER CASE.                 "#EC TRANSLANG

* add parameters
  is_first_param = c_yes.
* Parameters in P_URL_PARAM_TBL go directly into the URL
  LOOP AT p_url_param_tbl INTO wa_url_param.
    PERFORM f_url_query_param_add
       USING
         p_service_url
         wa_url_param-paramname
         wa_url_param-paramvalue
* change here    c_blank oder c_cross aktivieren  **********************
* c_blank      TYPE char    VALUE ' '.      " deaktiviert
* c_cross       TYPE flag    VALUE 'X'.     " aktiviert
         c_cross                        " check_uniqueness
         c_cross                        " escape_percent
         c_cross                        " escape_reserved
         c_cross                        " escape_delim
       CHANGING
         p_service_url
         is_first_param
         subrc.
  ENDLOOP.

* Parameters in P_FIELD_PARAM_TBL are checked for critical characters
  LOOP AT p_field_param_tbl INTO wa_url_param.
    PERFORM f_url_query_param_add
      USING
        p_service_url
        wa_url_param-paramname
        wa_url_param-paramvalue
        c_blank                        " check_uniqueness
        c_cross                        " escape_percent
        c_cross                        " escape_reserved
        c_cross                        " escape_delim
      CHANGING
        p_service_url
        is_first_param
        subrc.
  ENDLOOP.
ENDFORM.                    "build_its_url

*&---------------------------------------------------------------------*
*&      Form  F_URL_QUERY_PARAM_ADD
*&---------------------------------------------------------------------*
FORM f_url_query_param_add
  USING
    url_in           TYPE string                            " 4.5
    param_name       TYPE string                            " 4.5
    param_value      TYPE string                            " 4.5
    check_uniqueness TYPE flag
    escape_percent   TYPE flag
    escape_reserved  TYPE flag
    escape_delim     TYPE flag
  CHANGING
    url_out          TYPE string
    is_first_param   TYPE c
    subrc            LIKE sy-subrc.

  FIELD-SYMBOLS:
    <fs_param_name>                TYPE string,             " 4.5
    <fs_param_value>               TYPE string.             " 4.5

  DATA:
    separator                      TYPE c,
    param_name_rl                  TYPE service_rl,         " 4.5
    param_value_rl                 TYPE service_rl,         " 4.5
    param_name_str                 TYPE string,             " 4.5
    param_value_str                TYPE string,             " 4.5
    check_char                     TYPE c,
    check_pos                      TYPE i,
    search_str                     TYPE string,             " 4.5
    query_part_start               TYPE i.


  IF NOT
    ( escape_percent IS INITIAL AND
      escape_reserved IS INITIAL ).
    param_name_rl  = param_name.
    param_value_rl = param_value.

* escape % if requested
    IF NOT escape_percent IS INITIAL.
      CALL FUNCTION 'URL_ESCAPE_PERCENT_CHAR'               " 4.0
           EXPORTING
                url_in  = param_name_rl
           IMPORTING
                url_out = param_name_rl.

      CALL FUNCTION 'URL_ESCAPE_PERCENT_CHAR'
        EXPORTING
          url_in  = param_value_rl
        IMPORTING
          url_out = param_value_rl.
    ENDIF.

* escape reserved characters if requested
    IF NOT escape_reserved IS INITIAL.
      CALL FUNCTION 'URL_ESCAPE_RESERVED_CHARS'             " 4.0
           EXPORTING
                url_in  = param_name_rl
           IMPORTING
                url_out = param_name_rl.

      CALL FUNCTION 'URL_ESCAPE_RESERVED_CHARS'             " 4.0
           EXPORTING
                url_in  = param_value_rl
           IMPORTING
                url_out = param_value_rl.
    ENDIF.

* escape delimiter characters if requested
    IF NOT escape_delim IS INITIAL.
      CALL FUNCTION 'URL_ESCAPE_DELIM_CHARS'                " 4.0
           EXPORTING
                url_in  = param_name_rl
           IMPORTING
                url_out = param_name_rl.

      CALL FUNCTION 'URL_ESCAPE_DELIM_CHARS'                " 4.0
           EXPORTING
                url_in  = param_value_rl
           IMPORTING
                url_out = param_value_rl.
    ENDIF.

    param_name_str = param_name_rl.
    param_value_str = param_value_rl.
    ASSIGN param_name_str  TO <fs_param_name>.
    ASSIGN param_value_str TO <fs_param_value>.
  ELSE.
    ASSIGN param_name  TO <fs_param_name>.
    ASSIGN param_value TO <fs_param_value>.
  ENDIF.

  IF is_first_param = c_unknown.
* do we already have a query-part...
    SEARCH url_in FOR c_question_mark.
    IF sy-subrc = 0.
      is_first_param = c_no.
    ELSE.
      is_first_param = c_yes.
    ENDIF.
  ENDIF.

  IF is_first_param = c_no.

    IF NOT check_uniqueness IS INITIAL.
* check if param_name is in p_query_part:
      CONCATENATE c_ampersand <fs_param_name> '='
        INTO search_str.

      SEARCH url_in FOR search_str.
      IF sy-subrc = 0.
* param_name is already part of the URL...
        url_out = url_in.
        subrc = 1.
        EXIT.
      ENDIF.

      CONCATENATE c_question_mark <fs_param_name> '='
        INTO search_str.

      SEARCH url_in FOR search_str.
      IF sy-subrc = 0.
* param_name is already part of the URL...
        url_out = url_in.
        subrc = 1.
        EXIT.
      ENDIF.
    ENDIF.                             " check uniqueness

    separator = c_ampersand.

  ELSE.

    separator = c_question_mark.

  ENDIF.

  is_first_param = c_no.

  CONCATENATE
    url_in
    separator
    <fs_param_name>
    c_equal_sign
    <fs_param_value>
    INTO url_out.
ENDFORM.                               " F_URL_QUERY_PARAM_ADD

*&---------------------------------------------------------------------*
*&  end of report datango                                       *
*&---------------------------------------------------------------------*
