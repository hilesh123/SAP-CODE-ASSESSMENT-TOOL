REPORT GPC3IL91J3FDQJFRDFHTFNJSIKF800 MESSAGE-ID GR
                NO STANDARD PAGE HEADING
                LINE-SIZE 132 LINE-COUNT 59.
*----------------------------------------------------------------------*
*         Executable for report group 1OAB                             *
*----------------------------------------------------------------------*
*         report group   : 1OAB Mesta tro ka: Stv./plan./obaveze       *
*         program class  : RW_EXECUTION                                *
*         program version: 00000001                                    *
*         client         : 800                                         *
*----------------------------------------------------------------------*
*         user      :  C5163960                                        *
*         date      :  13.04.12                                        *
*         time      :  08:02.45                                        *
*         release   :  731                                             *
*----------------------------------------------------------------------*

*----------------------------------------------------------------------*
* eject
*----------------------------------------------------------------------*
*......... declarations ...............................................*
*----------------------------------------------------------------------*

TABLES COSP                          .
TABLES COSS                          .
TABLES COSPP                         .
TABLES COSSP                         .
TABLES COSR                          .
TABLES CCR1S                         .
TABLES CCSS                          .
TABLES CCR1Z                         .
* eject
*----------------------------------------------------------------------*
*.........copy of include FGRWFXD1.....................................*
*----------------------------------------------------------------------*

***INCLUDE FGRWFXD1 .

INCLUDE: fgrwfds0,
         fgrwfdtp,
         fgrwfdjt,
         <cntn01>.

TABLES: grrt,
        grep,
        admi_files,
        sscrfields,
        t804f.

DATA: job_name         LIKE t803j-rgjnr,
      job_table        LIKE t801k-tab,
      x_report         LIKE sy-repid,
      s_report         LIKE sy-repid,
      e_report         LIKE sy-repid.

DATA: x_proc_popups(1)    TYPE c,
      x_external_call(1)  TYPE c,
      sy_ucomm            LIKE sy-ucomm.

DATA: it_rstisel       LIKE rstisel    OCCURS 0 WITH HEADER LINE,
      it_rstifields    LIKE rstifields OCCURS 0 WITH HEADER LINE,
      it_grix          LIKE grix       OCCURS 0 WITH HEADER LINE,
      it_grix_txt      LIKE grix_txt   OCCURS 0 WITH HEADER LINE,
      old_grix         LIKE grix,
      it_mesg          TYPE tsmesg,
      it_option        TYPE grwt_it_option.

DATA: l_dynpfields LIKE dynpread OCCURS 0                   "INS 415471
                   WITH HEADER LINE.                        "INS 415471
DATA: l_dyname LIKE d020s-prog,                             "INS 415471
      l_dynumb LIKE d020s-dnum.                             "INS 415471

* eject
*----------------------------------------------------------------------*
*......... begin special application include X DATA....................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*......... end special application include X DATA......................*
*----------------------------------------------------------------------*


*.........end of include FGRWFXD1......................................*

* eject
*----------------------------------------------------------------------*
*......... macros .....................................................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*.........copy of include FGRWFXM1.....................................*
*----------------------------------------------------------------------*

***INCLUDE FGRWFXM1 .

DEFINE exit_check.
*----------------------------------------------------------------------
* &1 : = 'X': update seltab from current parameters
*      = ' ': seltab already updated from parameters
* &2 : selection table
* &3 : = 'X': exit in any case
*      = ' ': exit only if E- or A-messages have been collected so far
*----------------------------------------------------------------------
* get input parameters (if demanded) ..................................
  if &1 = 'X'.
    perform params_get changing &2.
  endif.

* get messages ........................................................
  perform msg_get(sapfgrwt)
          changing it_mesg
                   l_msgty
                   l_count
                   l_x_active.

* set single message ..................................................
  clear l_s_mesg.
  if l_count = 1.
    read table it_mesg into l_s_mesg index 1.
  elseif l_count > 1.
    l_s_mesg-arbgb = 'GR'.
    l_s_mesg-txtnr = '053'.
    l_s_mesg-msgty = l_msgty.
  endif.

* send messages .......................................................
  if x_external_call = ' ' and l_count > 1.
    perform msg_show(sapfgrwt) using ' ' t803t-jtext.
  endif.

  perform msg_reset(sapfgrwt).

  case x_external_call.
    when ' '.
*.... internal call: prompt message on selection screen
      if not l_s_mesg is initial.
        message id     l_s_mesg-arbgb
                type   l_s_mesg-msgty
                number l_s_mesg-txtnr
                with   l_s_mesg-msgv1 l_s_mesg-msgv2
                       l_s_mesg-msgv3 l_s_mesg-msgv4.
      endif.
    when 'X'.
*.... external call: export messages to memory
      export it_mesg   to memory id grwt_mid_it_mesg.
      export it_option to memory id grwt_mid_it_option.
    when others.
      message x214.
  endcase.

* exit (if demanded) ..................................................
  if &3 = 'X' or l_msgty ca 'AE'.
    exit.
  endif.

END-OF-DEFINITION.

DEFINE check_subrc.

  if sy-subrc <> 0.
    mess_store sy-msgid sy-msgty sy-msgno
               sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  endif.

END-OF-DEFINITION.

*.........end of include FGRWFXM1......................................*

* eject
*----------------------------------------------------------------------*
*......... parameters .................................................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*.........copy of include FGRWFXP1.....................................*
*----------------------------------------------------------------------*

***INCLUDE FGRWFXP1 .

*----------------------------------------------------------------------*
*          fix parameters for JjjjjmmX, JjjjjmmS, JjjjjmmE             *
*----------------------------------------------------------------------*

*......... output parameters ..........................................
  SELECTION-SCREEN BEGIN OF BLOCK output_params_xse
                   WITH FRAME TITLE text-173.
  PARAMETERS:
    out_devi       TYPE out_devi         DEFAULT '0'      MODIF ID in2,
    out_form       TYPE out_form         DEFAULT '0'      MODIF ID in2,
    outform1       TYPE out_form1        DEFAULT '0'      MODIF ID in2,
    out_type       LIKE lgrwo-pc_format  DEFAULT ''       MODIF ID in2,
    out_file       LIKE lgrwo-out_file   DEFAULT ''       MODIF ID in2,
    out_appd       TYPE rw_out_appd      DEFAULT ''       MODIF ID in2,
    rec_key        LIKE swotobjid-objkey DEFAULT ''       MODIF ID in2,
    nodialog       TYPE c                DEFAULT ''       MODIF ID in2,
    pnoprint       TYPE c                DEFAULT ''       MODIF ID in2,
*>>>>>>> begin insert (note 308204) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    cb_prog        TYPE progname         DEFAULT ''       MODIF ID in2,
    cb_form        TYPE formname         DEFAULT ''       MODIF ID in2.
*<<<<<<< end insert (note 308204) <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
  SELECTION-SCREEN END OF BLOCK output_params_xse.

*......... selected reports ...........................................
  SELECTION-SCREEN BEGIN OF BLOCK selected_reports_xse
                   WITH FRAME TITLE text-174.
  SELECT-OPTIONS:
    p_index        FOR sy-tabix                           MODIF ID in3.
  SELECTION-SCREEN END OF BLOCK selected_reports_xse.

*......... date for master data .......................................
  SELECTION-SCREEN BEGIN OF BLOCK master_data_date_xse
                   WITH FRAME TITLE text-175.
  PARAMETERS:
    mt-date        LIKE rgrwa-masterdate                  MODIF ID in3.
  SELECTION-SCREEN END OF BLOCK master_data_date_xse.

*......... currency conversion ........................................
  SELECTION-SCREEN BEGIN OF BLOCK curr_conv_xse
                   WITH FRAME TITLE text-177.
  PARAMETERS:
    pecccurr       TYPE rgrwa-rw_curr                     MODIF ID in7,
    peccrate       TYPE rgrwa-rw_rate                     MODIF ID in7,
    peccdate       TYPE rgrwa-rw_date                     MODIF ID in7.
  SELECT-OPTIONS:
    secckeyf       FOR t804f-dsentry                      MODIF ID in7.
  SELECTION-SCREEN END OF BLOCK curr_conv_xse.

*....... common extract parameters ....................................
  SELECTION-SCREEN BEGIN OF BLOCK extract_params_xse
                   WITH FRAME TITLE text-171.
  PARAMETERS:
    indxpwd        LIKE grep_param-password1              MODIF ID in1.
  SELECTION-SCREEN END OF BLOCK extract_params_xse.

*....... Report/report-interface ......................................
  SELECTION-SCREEN BEGIN OF BLOCK rc_params_xse
                   WITH FRAME.
  PARAMETERS:
    rc_mode        TYPE sysubrc DEFAULT 0                 MODIF ID in3.
*                  - This parameter is completely ignored if RRI is not
*                    active.
*                  - If RRI is active:
*                    - The parameters of the X-report are initialized
*                      according to the sender data as usual
*                      (independend of the value of RC_MODE).
*                    - If RC_MODE = 0 (default), the sender data is
*                      also used for the S- and E-report as usual.
*                    - If RC_MODE = 4, the sender data is completely
*                      ignored by the S- and E-report.
*                  RC_MODE = 4 is recommended if the RRI is used to
*                  submit report groups generically (e.g. for workplace
*                  integration)
  SELECTION-SCREEN END OF BLOCK rc_params_xse.

*.........end of include FGRWFXP1......................................*

* eject
*----------------------------------------------------------------------*
*.........copy of include FGRWFXP2.....................................*
*----------------------------------------------------------------------*

***INCLUDE FGRWFXP2 .

*----------------------------------------------------------------------*
*          fix parameters for JjjjjmmX                                 *
*----------------------------------------------------------------------*

*......... extract parameters .........................................
  SELECTION-SCREEN BEGIN OF BLOCK EXTRACT_PARAMETERS_X
                   WITH FRAME TITLE TEXT-171.
* submit selection ('S') or edition ('E') ...
  PARAMETERS:
    SUBMIT_P(1)    TYPE C                DEFAULT ''  MODIF ID IN1.
*                  = 'S' : Submit jjjjjmms directly.
*                  = 'E' : Submit jjjjjmme directly.
*                          It is assumed that the parameters
*                          ihash, icounter, ... are specified correctly.
*                  = ' ' : Send popup to select extract if there are any
*                          (standard setting for dialog mode).
  INCLUDE RKASMAWF.                                              "449163
  PARAMETERS:                                                    "449163
       gs_id LIKE schedman_key-id NO-DISPLAY,                    "449163
       gs_mandt LIKE schedman_key-mandt NO-DISPLAY.              "449163
                                                                 "449163
  TYPES: BEGIN OF Schedman_type,                                 "449163
           scmawitem LIKE scma_witem,                            "449163
           wf_okey LIKE wf_okey,                                 "449163
           key LIKE schedman_key,                                "449163
         END OF Schedman_type.                                   "449163
                                                                 "449163
  DATA gs_key LIKE schedman_key.                                 "449163
  DATA global_schedman_struc TYPE Schedman_type.                 "449163
* to read old extract ...
  parameters:
    IHASHV         LIKE GRIX-HASHV                   MODIF ID IN1,
    ICOUNTV        LIKE GRIX-COUNTERV                MODIF ID IN1.
  SELECTION-SCREEN END OF BLOCK EXTRACT_PARAMETERS_X.

*......... currency conversion ........................................
  SELECTION-SCREEN BEGIN OF BLOCK CURR_CONV_X
                   WITH FRAME TITLE TEXT-177.
  PARAMETERS:
    PXCCMODE        TYPE C               DEFAULT ''       MODIF ID IN7,
*                   This parameters specifies when the currency
*                   conversion should be performed. The currency
*                   conversion parameters are then copied to the
*                   corresponding parameters of the S- resp. E-report:
*                   ' ' : according to SUBMIT_P (default)
*                   'S' : selection
*                   'E' : edition
*                   '*' : the currency conversion parameters for
*                         the S- resp. E-report are already fully
*                         specified
    PXCCCURR        TYPE RGRWA-RW_CURR                    MODIF ID IN7,
    PXCCRATE        TYPE RGRWA-RW_RATE                    MODIF ID IN7,
    PXCCDATE        TYPE RGRWA-RW_DATE                    MODIF ID IN7.
  SELECT-OPTIONS:
    SXCCKEYF        FOR T804F-DSENTRY                     MODIF ID IN7.
  SELECTION-SCREEN END OF BLOCK CURR_CONV_X.

*.........end of include FGRWFXP2......................................*

* eject
*----------------------------------------------------------------------*
*.........copy of include FGRWFSP1.....................................*
*----------------------------------------------------------------------*

***INCLUDE FGRWFSP1 .

*----------------------------------------------------------------------*
*          fix parameters (JjjjjmmX, JjjjjmmS)                         *
*----------------------------------------------------------------------*

*......... extract parameters (to save new extract) ...................
  SELECTION-SCREEN BEGIN OF BLOCK extract_params_xs
                   WITH FRAME TITLE text-171.
  PARAMETERS:
    indxt          LIKE rgrwa-indxt                  MODIF ID in1,
    indxn          LIKE grix_txt-ltext               MODIF ID in1,
    valdate        LIKE grep_param-valdate           MODIF ID in1,
    valperio       LIKE grep_param-valperio          MODIF ID in1,
    statusau       LIKE grep_param-status_au         MODIF ID in1.
  SELECTION-SCREEN END OF BLOCK extract_params_xs.

*......... archiving parameters .......................................
  DATA: arch_object LIKE arch_obj-object.
  SELECTION-SCREEN BEGIN OF BLOCK arch_params_xs
                   WITH FRAME TITLE text-176.
  PARAMETERS:
    xusedb         LIKE rfpdo_dtin-xusedb            MODIF ID in3,
    xusear         LIKE rfpdo_dtin-xusear            MODIF ID in3,
    xuseas         TYPE boole_d                      MODIF ID in3.
  SELECT-OPTIONS:
    archobjs       FOR arch_object                   MODIF ID in3,
    arch_sel       FOR admi_files-archiv_key         MODIF ID in3.
  SELECTION-SCREEN END OF BLOCK arch_params_xs.

*......... currency conversion ........................................
  SELECTION-SCREEN BEGIN OF BLOCK curr_conv_xs
                   WITH FRAME TITLE text-177.
  PARAMETERS:
    pscccurr        TYPE rgrwa-rw_curr                    MODIF ID in7,
    psccrate        TYPE rgrwa-rw_rate                    MODIF ID in7,
    psccdate        TYPE rgrwa-rw_date                    MODIF ID in7.
  SELECT-OPTIONS:
    sscckeyf        FOR t804f-dsentry                     MODIF ID in7.
  SELECTION-SCREEN END OF BLOCK curr_conv_xs.

*......... others .....................................................
  SELECTION-SCREEN BEGIN OF BLOCK other_params_xs
                   WITH FRAME TITLE text-170.
  PARAMETERS:
    edition        LIKE rgrwa-edition    DEFAULT 'X' MODIF ID in3,
    stats(1)       TYPE c                DEFAULT 'X' MODIF ID in3.
  SELECTION-SCREEN END OF BLOCK other_params_xs.

*.........end of include FGRWFSP1......................................*

* eject
*----------------------------------------------------------------------*
*.........copy of include FGRWFEP1.....................................*
*----------------------------------------------------------------------*

***INCLUDE FGRWFEP1 .

*----------------------------------------------------------------------*
*          fix parameters (JjjjjmmX, JjjjjmmE)                         *
*----------------------------------------------------------------------*

*......... extract parameters (to read old extract) ...................
  SELECTION-SCREEN BEGIN OF BLOCK extract_params_xe
                   WITH FRAME TITLE text-171.
  PARAMETERS:
    ihash          LIKE grep-hash                    MODIF ID in1,
    icount         LIKE grep-counter                 MODIF ID in1,
    icrnam         LIKE grep-crnam                   MODIF ID in1,
    icrdat         LIKE grep-crdat                   MODIF ID in1,
    icrtime        LIKE grep-crtime                  MODIF ID in1.
  SELECTION-SCREEN END OF BLOCK extract_params_xe.



















*.........end of include FGRWFEP1......................................*


*......... value variables ............................................*

SELECTION-SCREEN BEGIN OF BLOCK VALUE_SELECTION
                 WITH FRAME TITLE TEXT-003.
  PARAMETERS: $1KOKRE  LIKE CCR1S-KOKRS .
  PARAMETERS: %1KOKRE  LIKE CCR1S-KOKRS MODIF ID IN4.
  PARAMETERS: $1GJAHR  LIKE COSP-GJAHR .
  PARAMETERS: %1GJAHR  LIKE COSP-GJAHR MODIF ID IN4.
  PARAMETERS: $1PERIV  LIKE COSP-PERBL .
  PARAMETERS: %1PERIV  LIKE COSP-PERBL MODIF ID IN4.
  PARAMETERS: $1PERIB  LIKE COSP-PERBL .
  PARAMETERS: %1PERIB  LIKE COSP-PERBL MODIF ID IN4.
  PARAMETERS: $1VERP   LIKE COSP-VERSN .
  PARAMETERS: %1VERP   LIKE COSP-VERSN MODIF ID IN4.
  PARAMETERS: $1VALUTP LIKE CCR1S-VALUTYP .
  PARAMETERS: %1VALUTP LIKE CCR1S-VALUTYP MODIF ID IN4.
SELECTION-SCREEN END OF BLOCK VALUE_SELECTION.


*......... set variables ..............................................*

SELECTION-SCREEN BEGIN OF BLOCK SET_SELECTION
                 WITH FRAME TITLE TEXT-004.
  PARAMETERS: $1KOSET  LIKE RKSB1-KSGRU.
  PARAMETERS: %1KOSET  LIKE RGSBS-SETNR MODIF ID IN5.
  SELECT-OPTIONS _1KOSET  FOR CCR1S-KOSTL .
  PARAMETERS: $1KSTAR  LIKE RKSB1-KAGRU.
  PARAMETERS: %1KSTAR  LIKE RGSBS-SETNR MODIF ID IN5.
  SELECT-OPTIONS _1KSTAR  FOR CCR1Z-KSTAR .
SELECTION-SCREEN END OF BLOCK SET_SELECTION.

*......... variation levels ...........................................*

SELECTION-SCREEN BEGIN OF BLOCK VARIATION_PARAMETERS
  WITH FRAME TITLE TEXT-172.
  PARAMETERS:       VAR_DEF  TYPE C
                             DEFAULT 'X' MODIF ID IN6,
                    VAR_VAL  TYPE C
                             DEFAULT 'X' MODIF ID IN6.
  PARAMETERS:       VARF0101 LIKE RGRWD-VLEVEL1
                             DEFAULT '01' MODIF ID IN6.
  PARAMETERS:       VART0101 LIKE T801E-VLEVEL2
                             DEFAULT '99' MODIF ID IN6.
  PARAMETERS:       VARV0101 LIKE T801E-VVALUES
                          DEFAULT 'X' MODIF ID IN6.
SELECTION-SCREEN END OF BLOCK VARIATION_PARAMETERS.
* eject
*----------------------------------------------------------------------*
*......... at selection-screen on value-request for ... ...............*
*----------------------------------------------------------------------*


*......... value request for $1KOSET. .................................*

AT SELECTION-SCREEN ON VALUE-REQUEST FOR $1KOSET .

  l_dyname = 'GPC3IL91J3FDQJFRDFHTFNJSIKF800 '.
  l_dynumb = '1000'.
  clear l_dynpfields.

  move '$1KOSET ' to l_dynpfields-fieldname.
  append l_dynpfields.

  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
       dyname     = l_dyname
       dynumb     = l_dynumb
    TABLES
       dynpfields = l_dynpfields.

  read table l_dynpfields with key fieldname = '$1KOSET '.
  check l_dynpfields-FIELDINP = 'X'.

  CALL FUNCTION 'K_GROUP_SELECT'
       EXPORTING
            CLASS              = '0101'
            FIELD_NAME         = 'KOSTL                         '
            TABLE              = 'CCSS                          '
       IMPORTING
            SETID              = %1KOSET
            SET_NAME           = $1KOSET
       EXCEPTIONS
            NO_SET_PICKED      = 02.
  CASE SY-SUBRC.
    WHEN 1. MESSAGE S003.
    WHEN 2. MESSAGE S004.
  ENDCASE.


*......... value request for $1KSTAR. .................................*

AT SELECTION-SCREEN ON VALUE-REQUEST FOR $1KSTAR .

  l_dyname = 'GPC3IL91J3FDQJFRDFHTFNJSIKF800 '.
  l_dynumb = '1000'.
  clear l_dynpfields.

  move '$1KSTAR ' to l_dynpfields-fieldname.
  append l_dynpfields.

  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
       dyname     = l_dyname
       dynumb     = l_dynumb
    TABLES
       dynpfields = l_dynpfields.

  read table l_dynpfields with key fieldname = '$1KSTAR '.
  check l_dynpfields-FIELDINP = 'X'.

  CALL FUNCTION 'K_GROUP_SELECT'
       EXPORTING
            CLASS              = '0102'
            FIELD_NAME         = 'KSTAR                         '
            TABLE              = 'CCSS                          '
       IMPORTING
            SETID              = %1KSTAR
            SET_NAME           = $1KSTAR
       EXCEPTIONS
            NO_SET_PICKED      = 02.
  CASE SY-SUBRC.
    WHEN 1. MESSAGE S003.
    WHEN 2. MESSAGE S004.
  ENDCASE.

* eject
*----------------------------------------------------------------------*
*......... initialization .............................................*
*----------------------------------------------------------------------*

initialization.
  JOB_NAME        = '1OAB'.

*......... message for job log ........................................*

  IF NOT SY-BATCH IS INITIAL.
    MESSAGE I548 WITH JOB_NAME.
  ENDIF.

*.........Check for correct client.....................................*

  IF SY-MANDT NE '800'.
    MESSAGE S019 WITH SY-MANDT '800' SY-REPID.
    LEAVE PROGRAM.
  ENDIF.
* eject
*----------------------------------------------------------------------*
*......... other events ...............................................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*.........copy of include FGRWFXE1.....................................*
*----------------------------------------------------------------------*

***INCLUDE FGRWFXE1 .

*----------------------------------------------------------------------*
*      initialization (cont.)                                          *
*----------------------------------------------------------------------*
PERFORM f90_init_diagnosis(sapfgrwx) USING job_name.

PERFORM ev_initialization
        USING    job_name ' '
        CHANGING x_seltab.

PERFORM init_popups.
PERFORM init_screen.

*----------------------------------------------------------------------*
*      at selection-screen output                                      *
*----------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.

  rw_break 2 'event AT SELECTION-SCREEN OUTPUT ...'.        "#EC *

  PERFORM ev_at_selection_screen_output
          USING    job_name ' '
          CHANGING x_seltab
                   gt_screen.

*----------------------------------------------------------------------*
*      at selection-screen                                             *
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.

  sy_ucomm = sscrfields-ucomm.
  rw_break 2 'event AT SELECTION-SCREEN ...'.               "#EC *

  PERFORM ev_at_selection_screen
         USING    job_name sy_ucomm ' '
         CHANGING x_seltab.

*----------------------------------------------------------------------*
*      start-of-selection                                              *
*----------------------------------------------------------------------*
START-OF-SELECTION.

  rw_break 2 'event START-OF-SELECTION ...'.                "#EC *

  PERFORM ev_start_of_selection
          USING    job_name sy_ucomm ' '
          CHANGING x_seltab.

*----------------------------------------------------------------------*
*      end-of-selection                                                *
*----------------------------------------------------------------------*
END-OF-SELECTION.

  rw_break 2 'event END-OF-SELECTION ...'.                  "#EC *

  PERFORM ev_end_of_selection USING job_name ' '.

*----------------------------------------------------------------------*
*      top-of-page                                                     *
*----------------------------------------------------------------------*
TOP-OF-PAGE.

  PERFORM ev_top_of_page(sapfgrwe).

* eject
*----------------------------------------------------------------------*
*......... begin special application include X EVENTS..................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*......... end special application include X EVENTS....................*
*----------------------------------------------------------------------*


*.........end of include FGRWFXE1......................................*

* eject
*----------------------------------------------------------------------*
*......... forms ......................................................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*       SUBROUTINE: SET_PROGRAM_VERSION                                *
*----------------------------------------------------------------------*
FORM SET_PROGRAM_VERSION CHANGING PROGRAM_VERSION.

  PROGRAM_VERSION = '00000001'.
  E_REPORT = 'GPC1DV3PKI1ZZVAL6VA5Q4PGVEN800'.
  S_REPORT = 'GPC5NBEDHOSRH7KXJZPH56E45Q7800'.
  X_REPORT = 'GPC3IL91J3FDQJFRDFHTFNJSIKF800'.

ENDFORM.

* eject
*----------------------------------------------------------------------*
*.........copy of include FGRWFXF1.....................................*
*----------------------------------------------------------------------*

**INCLUDE FGRWFXF1 .
*---------------------------------------------------------------------*
*       FORM EV_INITIALIZATION                                        *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  SELTAB                                                        *
*  -->  RGJNR                                                         *
*  -->  X_EXT_CALL                                                    *
*---------------------------------------------------------------------*
FORM ev_initialization
       USING    rgjnr      TYPE rgjnr
                x_ext_call TYPE c
       CHANGING seltab     TYPE grw_t_params.

  DATA: lt_mesg TYPE tsmesg.

*...... initializations ...............................................
  job_name = rgjnr.
  IF x_ext_call CO ' X'.
    x_external_call = x_ext_call.
    EXPORT x_external_call TO MEMORY ID grwt_mid_x_ext_call.
  ENDIF.

*...... Avoid db locks in batch if report has just been compiled ......
  IF NOT sy-batch IS INITIAL.
    CALL FUNCTION 'DB_COMMIT'.
  ENDIF.

*...... select RW tables ..............................................
  SELECT SINGLE * FROM t803j WHERE rgjnr = job_name.
  IF sy-subrc <> 0. MESSAGE x214. ENDIF.
  SELECT SINGLE * FROM t803t WHERE langu = sy-langu
                               AND rgjnr = job_name.
  IF sy-subrc <> 0. CLEAR t803t. ENDIF.
  SELECT SINGLE * FROM t801k WHERE lib = t803j-lib.
  IF sy-subrc <> 0. MESSAGE x214. ENDIF.
  SELECT SINGLE * FROM t804a WHERE tab = t801k-tab.
  IF sy-subrc <> 0. MESSAGE x214. ENDIF.
  job_table = t801k-tab.

*...... reset message collector .......................................
  PERFORM msg_reset(sapfgrwt).

*...... check authorization ...........................................
  CALL FUNCTION 'G_JOB_AUTHORITY_CHECK'
    EXPORTING
      actvt        = '03'
      rgjnr        = job_name
    EXCEPTIONS
      no_authority = 1.
  IF sy-subrc <> 0.
    mess_store 'GR' 'E' '355' t803j-authgr '' '' ''.
  ENDIF.

*....... catch form pools .............................................
  IF NOT t804a-mpool IS INITIAL.
    PERFORM dummy IN PROGRAM (t804a-mpool) IF FOUND.
  ENDIF.
  PERFORM dummy(sapfgrwx) IF FOUND.
  PERFORM dummy(sapfgrws) IF FOUND.
  PERFORM dummy(sapfgrwe) IF FOUND.

*....... reset set manager ............................................
  CALL FUNCTION 'G_BUFFER_RESET'.

*....... reset buffer (see E51_GET_AREA_SELECTION) ........ "INS 427802
  PERFORM e51_gas_buffer_reset(sapfgrwe)                    "INS 427802
          USING '*'.                                        "INS 427802

*...... check job status ..............................................
  PERFORM e30_check_job_status(sapfgrws)
          USING    job_name 'X'
          CHANGING lt_mesg.
  PERFORM msg_append(sapfgrwt) USING lt_mesg.

*...... set program version ...........................................
  PERFORM set_program_version CHANGING program_version.

*...... other initializations .........................................
  PERFORM import_data USING job_name.
  PERFORM init_data.

  IF sy-batch = ' ' AND rc_call <> 0 AND x_external_call = ' '.
    x_proc_popups = 'X'.
  ELSE.
    x_proc_popups = ' '.
  ENDIF.

  PERFORM init_variables.
  PERFORM init_variation_parameters TABLES var_params.
  PERFORM init_reptab_parameters TABLES p_index.
  PERFORM init_parameters.

* eject
*----------------------------------------------------------------------*
*......... begin special application include X INIT....................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*......... end special application include X INIT......................*
*----------------------------------------------------------------------*


*.. export parameters .................................................
  PERFORM params_get CHANGING seltab.

*.. prompt message if RC_CALL = 0 and G_GWX CA 'S' ....................
  IF rc_call = 0 AND g_gwx CA 'S'.
    mess_store 'GR' 'W' '053' '' '' '' ''.
  ENDIF.

ENDFORM.                    "ev_initialization

*---------------------------------------------------------------------*
*       FORM ev_at_selection_screen_output                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  i_rgjnr                                                       *
*  -->  i_ext_call                                                    *
*  -->  ct_params                                                     *
*  -->  et_screen                                                     *
*---------------------------------------------------------------------*
FORM ev_at_selection_screen_output
     USING    i_rgjnr    TYPE rgjnr
              i_ext_call TYPE flag
     CHANGING ct_params  TYPE grw_t_params
              et_screen  TYPE grw_t_screen.

  DATA: lt_params   TYPE grw_t_params,                      " dummy
        l_s_mesg    TYPE smesg,
        l_msgty     TYPE smesg-msgty,
        l_count     TYPE i,
        l_x_active  TYPE flag,
        l_subrc     TYPE sysubrc.

*......................................................................
  job_name = i_rgjnr.

  IF i_ext_call CO ' X'.
    x_external_call = i_ext_call.
    EXPORT x_external_call TO MEMORY ID grwt_mid_x_ext_call.
    IF i_ext_call = 'X'.
      PERFORM ev_initialization
             USING    job_name 'Y'
             CHANGING lt_params.
      PERFORM params_set USING ct_params.
    ENDIF.
  ENDIF.

*.. main processing for event AT SELECTION-SCREEN OUTPUT ..............
  PERFORM status_modify.
  PERFORM screen_modify.

* eject
*----------------------------------------------------------------------*
*......... begin special application include X SELSCR OUTP.............*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*......... end special application include X SELSCR OUTP...............*
*----------------------------------------------------------------------*


*.. export data .......................................................
  PERFORM params_get CHANGING ct_params.
  PERFORM screen_get CHANGING et_screen.

*.. exit event ........................................................
  exit_check 'X' ct_params ' '.

ENDFORM.                    "ev_at_selection_screen_output

*---------------------------------------------------------------------*
*       FORM EV_AT_SELECTION_SCREEN                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  SELTAB                                                        *
*  -->  RGJNR                                                         *
*  -->  SY_UCOMM                                                      *
*  -->  X_EXT_CALL                                                    *
*---------------------------------------------------------------------*
FORM ev_at_selection_screen
     USING    rgjnr      TYPE rgjnr
              sy_ucomm   LIKE sy-ucomm
              x_ext_call TYPE c
     CHANGING seltab     TYPE grw_t_params.

  DATA: lt_variation          TYPE STANDARD TABLE OF vard,
        lt_variation_rep      TYPE STANDARD TABLE OF vardr,
        l_rname               TYPE rname,
        dummy_seltab          TYPE grw_t_params,
        l_s_mesg              TYPE smesg,
        l_msgty               TYPE smesg-msgty,
        l_count               TYPE i,
        l_x_active            TYPE flag,
        l_gwx(20)             TYPE c,                       "nav
        l_show_x_controls     TYPE flag,                    "nav
        l_show_x_save_extract TYPE flag,
        l_show_status         TYPE flag,
        ls_rgrwe              TYPE rgrwe,
        l_subrc               TYPE sy-subrc.

*.. initializations ...................................................
  IF x_ext_call CO ' X'.
    x_external_call = x_ext_call.
    EXPORT x_external_call TO MEMORY ID grwt_mid_x_ext_call.
    REFRESH: it_mesg, it_option.
    IF x_external_call = 'X'.
      job_name = rgjnr.
      PERFORM ev_initialization
             USING    job_name 'Y'
             CHANGING dummy_seltab.
      PERFORM params_set USING seltab.
    ENDIF.
  ENDIF.

*.. special functions: extract utilities, ... .........................
  CASE sy_ucomm.
    WHEN 'GDOC'.
*.... report group docu
      l_rname = t803j-rgjnr.
      CALL FUNCTION 'G_MAINTAIN_REPORT_DOCU'
        EXPORTING
          display  = 2
          d_type   = 'G'
          id       = 'TXTG'
          language = sy-langu
          lib      = t803j-lib
          name     = l_rname
        EXCEPTIONS
          OTHERS   = 1.
      EXIT.
    WHEN 'GRE8'.
*.... settings for extract management
      CALL FUNCTION 'REPP_USER_PARAMETERS_MAINTAIN'
        EXPORTING
          p_scrnid  = '001'
        EXCEPTIONS
          cancelled = 4.
      IF sy-subrc = 0.
        CALL FUNCTION 'REPP_DATASRCE_DEFAULTS_READ'
          EXPORTING
            p_reptab   = job_table
          IMPORTING
            p_submit_p = submit_p.
      ENDIF.
      EXIT.
    WHEN 'ISET'.
*.... dialog settings
      GET PARAMETER ID 'GWX'  FIELD l_gwx.                  "nav
      IF l_gwx CS 'NAV'.                                    "nav
        l_show_x_controls = 'X'.                            "nav
      ELSE.                                                 "nav
        l_show_x_controls = ' '.                            "nav
      ENDIF.                                                "nav
      PERFORM f98_set_show_x_save_extract(sapfgrwe)
              USING    t801k-tab
              CHANGING l_show_x_save_extract.
      PERFORM f98_standard_status_check(sapfgrwe)
              USING    t801k
              CHANGING l_show_status.
      CALL FUNCTION 'G_INTERACTIVE_SETTINGS_GET'
        EXPORTING
          i_show_x_controls     = l_show_x_controls
          i_show_x_save_extract = l_show_x_save_extract
          i_show_status         = l_show_status
        IMPORTING
          es_rgrwe              = ls_rgrwe
          e_subrc               = l_subrc.
      IF l_subrc = 0.
        g_s_grwe = ls_rgrwe.
      ENDIF.
      EXIT.
    WHEN 'SEARCH'.
*.... search for extract
      SUBMIT rgrgrix4 VIA SELECTION-SCREEN AND RETURN
             WITH r_rgjnr EQ job_name.
      EXIT.
    WHEN 'TINFO'.
*.... technical info
      CALL FUNCTION 'G_TECHNICAL_INFO_PRINT'
        EXPORTING
          job             = job_name
          program_version = program_version.
      EXIT.
  ENDCASE.

  exit_check 'X' seltab ' '.

*.. modify variation parameters according to var_def, var_val .........
  PERFORM set_variation_parameters
          TABLES var_params
          USING  var_def var_val.
  var_def = var_val = '*'.

*.. check input for variables .........................................
  PERFORM check_input_for_variables
          TABLES   variables
          CHANGING seltab
                   it_option.
  exit_check ' ' seltab ' '.

*.. fill tables for extract management ................................
  PERFORM f01_fill_grep_tables(sapfgrwx)
          TABLES seltab variables parms rsd
                 i_grix_selp i_grix_rsd
          USING  job_name.

*.. special functions: POP* ...........................................
  IF sy_ucomm CP 'POP*'.
    PERFORM fill_variation_popup TABLES var_params varitab.
    PERFORM fill_reptab_popup TABLES p_index reptab.
    PERFORM process_button USING sy_ucomm.
    exit_check 'X' seltab 'X'.
  ENDIF.

*.. set memory ids ....................................................
  PERFORM set_memory_ids.

*.. check variation parameters ........................................
  PERFORM check_variation_parameters
          TABLES   var_params
          CHANGING seltab.
  exit_check ' ' seltab ' '.

*.. check output parameters ...........................................
  PERFORM check_output_parameters CHANGING seltab.
  exit_check ' ' seltab ' '.

* eject
*----------------------------------------------------------------------*
*......... begin special application include X SELSCR..................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*......... end special application include X SELSCR....................*
*----------------------------------------------------------------------*


*.. check ok-code .....................................................
  IF sy_ucomm = 'ONLI'  OR                                  " execute
     sy_ucomm = 'PRIN'  OR             " execute + print
     sy_ucomm = 'SJOB'  OR             " execute in background
     sy_ucomm = 'BATCH' OR             " create job
     sy_ucomm = 'SPOS'.                " save as variant
*     continue.
  ELSE.
    exit_check 'X' seltab 'X'.
  ENDIF.

*.. check if there are any extracts ...................................
  IF submit_p <> 'S' AND
     ( ( x_external_call = ' ' AND x_proc_popups = 'X' ) OR
       x_external_call = 'X' ).
    CLEAR old_grix.
    old_grix-hash     = ihash.
    old_grix-counter  = icount.
    old_grix-crnam    = icrnam.
    old_grix-crdat    = icrdat.
    old_grix-crtime   = icrtime.
    old_grix-hashv    = ihashv.
    old_grix-counterv = icountv.
    IF NOT old_grix IS INITIAL.
      old_grix-rgjnr = job_name.
    ENDIF.
    REFRESH: lt_variation, lt_variation_rep.
    CALL FUNCTION 'G_EXTRACT_SELECT_POPUP'
      EXPORTING
        rgjnr             = job_name
        table             = job_table
        in_grix           = old_grix
        submit_p          = submit_p
        flag_subnodes     = 'X'
        flag_display      = ' '
        flag_suppr_popups = x_external_call
      IMPORTING
        out_grix          = igrix
        out_grix_txt      = igrix_txt
        out_grep          = out_grep
      TABLES
        selections        = i_grix_selp
        variation         = lt_variation
        variation_rep     = lt_variation_rep
        i_grix_rsd        = i_grix_rsd
        t_grix            = it_grix
        t_grix_txt        = it_grix_txt
      CHANGING
        out_password      = indxpwd
      EXCEPTIONS
        no_entries_found  = 2
        no_entry_selected = 3
        new_selection     = 4.
    CASE sy-subrc.
      WHEN 0.
        submit_p = 'E'.
        ihash    = igrix-hash.
        icount   = igrix-counter.
        icrnam   = igrix-crnam.
        icrdat   = igrix-crdat.
        icrtime  = igrix-crtime.
        ihashv   = igrix-hashv.
        icountv  = igrix-counterv.
        PERFORM f01_extend_it_option_f_it_grix(sapfgrwx)
                TABLES it_grix
                       it_grix_txt
                       it_option.
      WHEN 2.
        submit_p = 'S'.
        CLEAR: ihash, icount, icrnam, icrdat, icrtime,
               ihashv, icountv.
      WHEN 3.
        submit_p = ' '.
        CLEAR: ihash, icount, icrnam, icrdat, icrtime,
               ihashv, icountv.
        PERFORM f01_extend_it_option_f_it_grix(sapfgrwx)
                TABLES it_grix
                       it_grix_txt
                       it_option.
        mess_store 'GR' 'E' '170' '' '' '' ''.
      WHEN 4.
        submit_p = 'S'.
        CLEAR: ihash, icount, icrnam, icrdat, icrtime,
               ihashv, icountv.
      WHEN OTHERS.
        MESSAGE x214.
    ENDCASE.
    exit_check 'X' seltab ' '.
  ELSEIF submit_p = ' '  AND
     ihash    IS INITIAL AND
     icount   IS INITIAL AND
     icrnam   IS INITIAL AND
     icrdat   IS INITIAL AND
     icrtime  IS INITIAL AND
     ihashv   IS INITIAL AND
     icountv  IS INITIAL.
    submit_p = 'S'.
  ENDIF.

*.. check authorization to display / create extract ...................
  CASE submit_p.
    WHEN 'E'.
*.... display extract
    WHEN 'S'.
*.... new selection
      IF indxt = 'X'.
        CALL FUNCTION 'G_EXTRACT_AUTHORITY_CHECK'
          EXPORTING
            i_rgjnr      = job_name
            i_actvt      = '01'
          EXCEPTIONS
            no_authority = 1.
        IF sy-subrc <> 0.
          mess_store 'GR' 'E' '182' '' '' '' ''.
        ENDIF.
      ENDIF.
    WHEN OTHERS.
      MESSAGE x214.
  ENDCASE.

  exit_check 'X' seltab ' '.

*.. special functions: BATCH...........................................
  IF sy_ucomm = 'BATCH'.               " create job
    PERFORM batch_request_create
            USING job_name
                  grwj_c_progtype_execution.
  ENDIF.

*.. check ok-code .....................................................
  IF sy_ucomm = 'ONLI'  OR                                  " execute
     sy_ucomm = 'PRIN'.                " execute + print
*     continue.
  ELSE.
    exit_check 'X' seltab 'X'.
  ENDIF.

* eject
*----------------------------------------------------------------------*
*......... begin special application include X MAIN....................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*......... end special application include X MAIN......................*
*----------------------------------------------------------------------*


*.. replace variables, update dynamic sets ............................
  PERFORM replace_variables.
* CALL FUNCTION 'G_SET_UPDATE_DYNAMIC_SETS'.                    "513441
  PERFORM e92_update_dynamic_sets_new(sapfgsb0)                 "513441
          USING mt-date.                                        "513441

*.. get input parameters
  PERFORM params_get CHANGING seltab.

*.. check check input on selection screen ..............................
  PERFORM f03_check_selscreen_input(sapfgrwx)
          USING seltab
                'RW_X_AT_SELECTION_SCREEN'
                t804a-mpool
                t801k
                t803j
                rc_call.

*.. exit event ........................................................
  exit_check 'X' seltab ' '.

ENDFORM.                    "ev_at_selection_screen

*---------------------------------------------------------------------*
*       FORM EV_START_OF_SELECTION                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  SELTAB                                                        *
*  -->  RGJNR                                                         *
*  -->  SY_UCOMM                                                      *
*  -->  X_EXT_CALL                                                    *
*---------------------------------------------------------------------*
FORM ev_start_of_selection
     USING    rgjnr      TYPE rgjnr
              sy_ucomm   LIKE sy-ucomm
              x_ext_call TYPE c
     CHANGING seltab     TYPE grw_t_params.

  DATA: lt_variation     TYPE STANDARD TABLE OF vard,
        lt_variation_rep TYPE STANDARD TABLE OF vardr,
        l_s_mesg         TYPE smesg,
        l_count          TYPE i,
        l_msgty          TYPE smesg-msgty,
        l_x_active       TYPE flag.

  gs_key-id = gs_id.                                             "449163
  gs_key-mandt = gs_mandt.                                       "449163
  global_schedman_struc-scmawitem-wf_witem = wf_witem.           "449163
  global_schedman_struc-scmawitem-wf_wlist = wf_wlist.           "449163
  global_schedman_struc-wf_okey = wf_okey.                       "449163
  global_schedman_struc-key = gs_key.                            "449163

*......................................................................
  IF x_ext_call CO ' X'.
    x_external_call = x_ext_call.
    EXPORT x_external_call TO MEMORY ID grwt_mid_x_ext_call.
    subrc = 0.
    IF x_external_call = 'X'.
      job_name = rgjnr.
      PERFORM ev_at_selection_screen
              USING    job_name sy_ucomm 'Y'
              CHANGING seltab.
      exit_check 'X' seltab ' '.
    ENDIF.
  ENDIF.

*.. RRI processing ....................................................
  IF rc_call = 0 AND rc_mode = 4.
    rc_call = 4.
  ENDIF.

*.. delete all non valid extracts .....................................
  CALL FUNCTION 'G_DELETE_NON_VALID_EXTRACTS'
    EXPORTING
      rgjnr = job_name.

*.. adjust SUBMIT_P and extract key parameters ........................
  CASE submit_p.
    WHEN 'E'.
      PERFORM fill_variation_tables
              TABLES var_params
                     lt_variation
                     lt_variation_rep.
      PERFORM modify_extract_key(saplgrix)
              TABLES   i_grix_selp
                       lt_variation
                       lt_variation_rep
                       i_grix_rsd
              USING    job_name
                       job_table
              CHANGING submit_p
                       ihash
                       icount
                       icrnam
                       icrdat
                       icrtime
                       ihashv
                       icountv.

  EXPORT ihashv TO MEMORY ID 'REPORT_WRITER_TMP_IHASHV'.   "note 441954
  EXPORT icountv TO MEMORY ID 'REPORT_WRITER_TMP_ICOUNTV'. "note 441954

    WHEN OTHERS.
      submit_p = 'S'.
      CLEAR: ihash,
             icount,
             icrnam,
             icrdat,
             icrtime,
             ihashv,
             icountv.
  ENDCASE.

  CASE submit_p.
    WHEN 'E'.
      CLEAR extract_key.
      extract_key-hash    = ihash.
      extract_key-counter = icount.
      extract_key-rgjnr   = job_name.
      extract_key-crnam   = icrnam.
      extract_key-crdat   = icrdat.
      extract_key-crtime  = icrtime.
      CALL FUNCTION 'G_EXTRACT_PASSWORD_CHECK'
        EXPORTING
          extract_key  = extract_key
        CHANGING
          pwd_actual   = indxpwd
        EXCEPTIONS
          invalid_key  = 1
          no_authority = 2.
      CASE sy-subrc.
        WHEN 1.
          mess_store 'GR' 'E' '188' '' '' '' ''.
        WHEN 2.
          mess_store 'GR' 'E' '558' '' '' '' ''.
      ENDCASE.
      exit_check 'X' seltab ' '.
  ENDCASE.

*.. replace variables and modify parameters ...........................
  PERFORM correct_variation_parameters TABLES var_params.
  PERFORM correct_output_parameters USING sy_ucomm.
  PERFORM set_currconv_parameters.

*.. get print parameters (submit to sap spool) if demanded ............
  IF nodialog = 'X'.
    CALL FUNCTION 'GET_PRINT_PARAMETERS'
      EXPORTING
        mode                   = 'CURRENT '
        no_dialog              = 'X'
      IMPORTING
        out_parameters         = print_parameters
        out_archive_parameters = archive_parameters.
  ENDIF.

*.. submit JjjjjmmS resp. JjjjjmmE ....................................
  CASE submit_p.
    WHEN 'S'.
      PERFORM submit_selection.
    WHEN 'E'.
      PERFORM submit_edition.
    WHEN ' '.
      MESSAGE s055.
    WHEN OTHERS.
      MESSAGE x214.
  ENDCASE.

ENDFORM.                    "ev_start_of_selection

*---------------------------------------------------------------------*
*       FORM ev_end_of_selection                                      *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  rgjnr                                                         *
*  -->  x_ext_call                                                    *
*---------------------------------------------------------------------*
FORM ev_end_of_selection
     USING    rgjnr      LIKE t803j-rgjnr
              x_ext_call TYPE c.

  DATA: lt_mesg TYPE tsmesg.

  PERFORM msg_leave(sapfgrwt)
          USING    t803t-jtext
          CHANGING lt_mesg.

ENDFORM.                    "ev_end_of_selection

*---------------------------------------------------------------------*
*       FORM INIT_SCREEN                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM init_screen.

  DATA: restrict TYPE sscr_restrict,
        opt_list TYPE sscr_opt_list,
        ass      TYPE sscr_ass.

*...... restrict select options: only inclusive values allowed ........
  CLEAR opt_list.
  opt_list-name       = 'OPT_LIST'.
  opt_list-options-bt = 'X'.
  opt_list-options-eq = 'X'.
  APPEND opt_list TO restrict-opt_list_tab.

  CLEAR ass.
  ass-kind    = 'B'.
  ass-name    = 'SET_SELECTION'.
  ass-sg_main = 'I'.
  ass-op_main = 'OPT_LIST'.
  APPEND ass TO restrict-ass_tab.

  CALL FUNCTION 'SELECT_OPTIONS_RESTRICT'
    EXPORTING
      restriction = restrict.

ENDFORM.                    "init_screen

*---------------------------------------------------------------------*
*       FORM status_modify                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM status_modify.

  CONSTANTS: lc_std_variation         TYPE flag VALUE ' ',
             lc_std_selected_reports  TYPE flag VALUE ' ',
             lc_std_output_parameters TYPE flag VALUE ' ',
             lc_std_curr_conversion   TYPE flag VALUE ' ',
             lc_std_extract           TYPE flag VALUE ' '.

  DATA: BEGIN OF it_extab OCCURS 0,
            fcode LIKE sy-pfkey,
        END OF it_extab.

  DATA: l_rname     TYPE rname,
        gui_status  LIKE sy-pfkey,
        gui_program LIKE sy-repid,
        l_count     LIKE sy-tabix.

  STATICS:
    s_docu_rc       TYPE sysubrc VALUE -1.

*...... set excluded functions ........................................
  REFRESH it_extab.

  it_extab-fcode = 'SCRH'. APPEND it_extab.
  it_extab-fcode = 'ALLS'. APPEND it_extab.
  it_extab-fcode = 'FEWS'. APPEND it_extab.

* variation
  DESCRIBE TABLE varitab LINES l_count.
  IF l_count = 0 OR
     ( g_s_grwe-x_expert = ' ' AND lc_std_variation = ' ' ).
    it_extab-fcode = 'POP3'. APPEND it_extab.
  ENDIF.

* selected reports
  DESCRIBE TABLE reptab LINES l_count.
  IF l_count <= 1 OR
     ( g_s_grwe-x_expert = ' ' AND lc_std_selected_reports = ' ' ).
    it_extab-fcode = 'POP4'. APPEND it_extab.
  ENDIF.

* docu
  IF s_docu_rc LT 0.
    l_rname = t803j-rgjnr.
    CALL FUNCTION 'G_MAINTAIN_REPORT_DOCU'
      EXPORTING
        display   = 5
        d_type    = 'G'
        id        = 'TXTG'
        language  = sy-langu
        lib       = t803j-lib
        name      = l_rname
      EXCEPTIONS
        not_found = 1.
    s_docu_rc = sy-subrc.
  ENDIF.
  IF s_docu_rc NE 0.
    it_extab-fcode = 'GDOC'. APPEND it_extab.
  ENDIF.

* other functions for expert mode only
  IF g_s_grwe-x_expert = ' '.
*.. output parameters
    IF lc_std_output_parameters = ' '.
      it_extab-fcode = 'POP2'. APPEND it_extab.
    ENDIF.
*.. currency conversion
    IF lc_std_curr_conversion = ' '.
      it_extab-fcode = 'POP6'. APPEND it_extab.
    ENDIF.
*.. create extract
    IF lc_std_extract = ' '.
      it_extab-fcode = 'POP1'. APPEND it_extab.
    ENDIF.
  ENDIF.

*...... set status ....................................................
  IF t804a-selscreen_status IS INITIAL.
    gui_status  = 'SELSCREEN'.
    gui_program = 'SAPFGRWX'.
  ELSE.
    gui_status  = t804a-selscreen_status.
    gui_program = t804a-mpool.
  ENDIF.

  IF NOT sy-dbnam IS INITIAL AND
     NOT sy-dbnam CP 'D$*'.
    CONCATENATE gui_status sy-dbnam(3) INTO gui_status
                SEPARATED BY '_'.
  ENDIF.

  IF NOT subinfo-mode_vari IS INITIAL.
    CONCATENATE gui_status 'VC' INTO gui_status
                SEPARATED BY '_'.
  ENDIF.

  CALL FUNCTION 'RS_SET_SELSCREEN_STATUS'
    EXPORTING
      p_status  = gui_status
      p_program = gui_program
    TABLES
      p_exclude = it_extab.

ENDFORM.                    "status_modify

*---------------------------------------------------------------------*
*       FORM screen_modify                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM screen_modify.

  DATA: lt_screen TYPE grw_t_screen.

  FIELD-SYMBOLS: <ls_screen> TYPE grw_s_screen.

  PERFORM screen_get CHANGING lt_screen.

  LOOP AT lt_screen ASSIGNING <ls_screen>.
    CASE <ls_screen>-group1(2).
      WHEN 'IN'.
        IF rw_diagnosis-d_int_params CA <ls_screen>-group1+2(1).
          <ls_screen>-input      = '0'.
        ELSE.
          <ls_screen>-input      = '0'.
          <ls_screen>-output     = '0'.
          <ls_screen>-active     = '0'.
        ENDIF.
    ENDCASE.
  ENDLOOP.

  PERFORM screen_set USING lt_screen.

ENDFORM.                    "screen_modify

*---------------------------------------------------------------------*
*       FORM PROCESS_BUTTON                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  SY_UCOMM                                                      *
*---------------------------------------------------------------------*
FORM process_button USING sy_ucomm.

  DATA: lt_keyf          TYPE STANDARD TABLE OF rgrw_keyf,
        lt_variation     TYPE STANDARD TABLE OF vard,
        lt_variation_rep TYPE STANDARD TABLE OF vardr.

  igrix-hash     = ihash.
  igrix-counter  = icount.
  igrix-crnam    = icrnam.
  igrix-crdat    = icrdat.
  igrix-crtime   = icrtime.
  igrix-hashv    = ihashv.
  igrix-counterv = icountv.

  PERFORM fill_t_keyf(sapfgrwx)
          TABLES data_fields
                 df_texts
                 lt_keyf.

  REFRESH: lt_variation, lt_variation_rep.

  CALL FUNCTION 'G_RW_FILL_SELECTION_SCREEN'
       EXPORTING
            rgjnr             = job_name
            table             = job_table
            is_t801k          = t801k
            ok_code           = sy_ucomm
       TABLES
            varitab           = varitab
            reptab            = reptab
            arch_sel          = arch_sel
            archobjs          = archobjs
            i_grix_selp       = i_grix_selp
            i_grix_rsd        = i_grix_rsd
            variation         = lt_variation
            variation_rep     = lt_variation_rep
            t_keyf            = lt_keyf
       CHANGING
            indxt             = indxt
            indxn             = indxn
            indxpwd           = indxpwd
            valdate           = valdate
            valperio          = valperio
            status_au         = statusau
            out_grix          = igrix
            out_grep          = out_grep
            submit_p          = submit_p
            edition           = edition
            date              = mt-date
            out_devi          = out_devi
            out_form          = out_form
            out_form1         = outform1
            out_type          = out_type
            out_file          = out_file
            out_appd          = out_appd
            recipient_key     = rec_key
            xusedb            = xusedb
            xusear            = xusear
            xuseas            = xuseas
            c_mode            = pxccmode
            c_curr            = pxcccurr
            c_rate            = pxccrate
            c_date            = pxccdate
            c_keyf            = sxcckeyf[]
            cs_rgrwe          = g_s_grwe
       EXCEPTIONS
            variation_canceled.

  ihash       = igrix-hash.
  icount      = igrix-counter.
  icrnam      = igrix-crnam.
  icrdat      = igrix-crdat.
  icrtime     = igrix-crtime.
  ihashv      = igrix-hashv.
  icountv     = igrix-counterv.

  PERFORM fill_variation_parameters TABLES var_params varitab.
  PERFORM fill_reptab_parameters TABLES p_index reptab.

ENDFORM.                    "process_button

*---------------------------------------------------------------------*
*       FORM IMPORT_DATA                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  JOB_NAME                                                      *
*---------------------------------------------------------------------*
FORM import_data USING job_name.

  DATA: import_id   LIKE indx-srtfd.

  DATA: subrc1  LIKE sy-subrc,
        subrc2  LIKE sy-subrc,
        var     LIKE rgsgv-variable,
        formula LIKE rgsgv-fkt.

  DATA: l_s_grrt_key LIKE grrt_key,
        l_acc_active type flag.

*....... sets .........................................................

  l_s_grrt_key-rgjnr = job_name.
  l_s_grrt_key-versn = program_version.
  l_s_grrt_key-type  = grwj_c_datatype_sets.

  CALL FUNCTION 'G_SET_IMPORT'
    EXPORTING
      srtfd                          = ''
      grrt_key                       = l_s_grrt_key
    EXCEPTIONS
      import_not_successful          = 1
      evalerror_field_too_short      = 2
      evalerror_conversion_failed    = 3
      evalerror_arithmetic_exception = 4
      from_gt_to_due_to_variable     = 5.
  subrc1 = sy-subrc.

  IF subrc1 = 4.
    CALL FUNCTION 'G_SET_GET_EVALUATION_ERROR'
      IMPORTING
        variable   = var
        formula    = formula
        error_code = subrc
      EXCEPTIONS
        OTHERS     = 1.
    subrc2 = sy-subrc.
  ENDIF.

  CASE subrc1.
    WHEN 0.
    WHEN 1.
      mess_store 'GR' 'W' '951' '' '' '' ''.
    WHEN 2.
      mess_store 'GS' 'W' '765' var '' '' ''.
    WHEN 3.
      mess_store 'GS' 'W' '762' var '' '' ''.
    WHEN 4.
      CASE subrc.
        WHEN 0.
        WHEN 8.
          mess_store 'GS' 'W' '761' formula '' '' ''.
        WHEN 11.
          mess_store 'GS' 'W' '751' formula '' '' ''.
        WHEN 12.
          mess_store 'GS' 'W' '752' formula '' '' ''.
        WHEN 13.
          mess_store 'GS' 'W' '753' formula '' '' ''.
        WHEN 14.
          mess_store 'GS' 'W' '754' formula '' '' ''.
        WHEN 15.
          mess_store 'GS' 'W' '755' formula '' '' ''.
        WHEN 16.
          mess_store 'GS' 'W' '756' formula '' '' ''.
        WHEN 17.
          mess_store 'GS' 'W' '757' formula '' '' ''.
        WHEN OTHERS.
          mess_store 'GS' 'W' '763' formula '' '' ''.
      ENDCASE.
    WHEN 5.
      mess_store sy-msgid 'W' sy-msgno
                 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    WHEN OTHERS.
      mess_store 'GR' 'W' '952' var '' '' ''.
  ENDCASE.

*....... job tables....................................................
  l_s_grrt_key-rgjnr = job_name.
  l_s_grrt_key-versn = program_version.
  l_s_grrt_key-type  = grwj_c_datatype_jobtables.
  jobtables import from l_s_grrt_key.
  IF sy-subrc <> 0. MESSAGE x214. ENDIF.

  CALL FUNCTION 'G_RW_CHECK_ACC_MODE'
   IMPORTING
     E_ACC_ACTIVE       = l_acc_active.

  if l_acc_active = 'X'.
    perform adjust_layout_for_acc_mode(sapfgrwx).
  endif.

*....... gentables ....................................................
  l_s_grrt_key-rgjnr = job_name.
  l_s_grrt_key-versn = program_version.
  l_s_grrt_key-type  = grwj_c_datatype_gentables.
  gentables import from l_s_grrt_key.
  IF sy-subrc <> 0. MESSAGE x214. ENDIF.

ENDFORM.                    "import_data

*---------------------------------------------------------------------*
*       FORM INIT_DATA                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM init_data.

  DATA: period_field LIKE common_fields-name,
        l_rec        LIKE rstirec,
        l_sen        LIKE rstirec,
        l_archobj    TYPE admi_run-object.

*....... user parameters ..............................................
  GET PARAMETER ID 'GWX' FIELD g_gwx.

  CALL FUNCTION 'G_INTERACTIVE_SETTINGS_INIT'
    IMPORTING
      e_s_grwe = g_s_grwe.

*....... get submit info ..............................................
  CALL FUNCTION 'RS_SUBMIT_INFO'
    IMPORTING
      p_submit_info = subinfo.

*....... report-report-interface ......................................
  READ TABLE common_fields WITH KEY class = 'P'.
  IF sy-subrc = 0.
    period_field = common_fields-name.
  ELSE.
    CLEAR period_field.
  ENDIF.

  l_rec-rtool = 'RW'.
  l_rec-ronam = job_name.
  CALL FUNCTION 'G_REPORT_INTERFACE_INIT'
    EXPORTING
      table        = job_table
      period_field = period_field
      mode         = '1'
      receiver     = l_rec
    IMPORTING
      subrc        = rc_call
    TABLES
      it_fieldr    = it_fields.

  REFRESH: it_rstisel, it_rstifields.

  CALL FUNCTION 'RSTI_APPL_STACK_POP'
    IMPORTING
      i_sen                      = l_sen
    EXCEPTIONS
      appl_stack_not_initialized = 1.

  IF sy-subrc = 0.
*.. RRI active
    IF l_sen-rtool = 'BB' AND l_sen-rappl = 'KC'.
      rc_no_mesg = 'X'.
    ELSE.
      rc_no_mesg = ' '.
    ENDIF.
    CALL FUNCTION 'RSTI_SELECTION_IMPORT'
      TABLES
        it_sel            = it_rstisel
        it_fields         = it_rstifields
      EXCEPTIONS
        no_selection_data = 1.
    submit_p = 'S'.
  ELSE.
*.. RRI not active
*   submit_p
    CALL FUNCTION 'REPP_DATASRCE_DEFAULTS_READ'
      EXPORTING
        p_reptab   = job_table
      IMPORTING
        p_submit_p = submit_p.
*   archiving parameters
    CALL FUNCTION 'KARL_DATA_INPUT_INIT'
      IMPORTING
        e_xusedb   = xusedb
        e_xusear   = xusear
        e_archobj  = l_archobj
      TABLES
        t_arch_sel = arch_sel.
    REFRESH archobjs.
    IF NOT l_archobj IS INITIAL.
      CLEAR archobjs.
      archobjs-sign   = 'I'.
      archobjs-option = 'EQ'.
      archobjs-low    = l_archobj.
      APPEND archobjs.
    ENDIF.
  ENDIF.

ENDFORM.                    "init_data

*---------------------------------------------------------------------*
*       FORM INIT_VARIATION_PARAMETERS                                *
*---------------------------------------------------------------------*
*       fills VAR_PARAMS and initializes parameters VARFrrmm, ...     *
*---------------------------------------------------------------------*
*  -->  VAR_PARAMS                                                    *
*---------------------------------------------------------------------*
FORM init_variation_parameters
     TABLES var_params  STRUCTURE varparms.

  CALL FUNCTION 'G_RW_VARIATION_PARAMETERS_GET'
    EXPORTING
      memory     = 'X'
    TABLES
      var_params = var_params
    EXCEPTIONS
      not_found  = 4.

  IF sy-subrc = 0.
    CALL FUNCTION 'G_RW_VARIATION_PARAMETERS_INIT'.
    rw_flag = ' '.
  ELSE.
    CALL FUNCTION 'G_RW_VARIATION_PARAMETERS_GET'
      EXPORTING
        report_group = job_name
      TABLES
        var_params   = var_params
      EXCEPTIONS
        not_found    = 4.
    rw_flag = 'X'.
  ENDIF.

  var_def = var_val = 'X'.

ENDFORM.                    "init_variation_parameters

*---------------------------------------------------------------------*
*       FORM SET_VARIATION_PARAMETERS                                 *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  VAR_PARAMS                                                    *
*  -->  VAR_DEF                                                       *
*  -->  VAR_VAL                                                       *
*---------------------------------------------------------------------*
FORM set_variation_parameters
     TABLES var_params  STRUCTURE varparms
     USING  var_def    TYPE c
            var_val    TYPE c.

  DATA: varfrrmm(8) TYPE c VALUE 'VARFrrmm',
        vartrrmm(8) TYPE c VALUE 'VARTrrmm',
        varvrrmm(8) TYPE c VALUE 'VARVrrmm'.

  FIELD-SYMBOLS: <varfrrmm>,
                 <vartrrmm>,
                 <varvrrmm>.

*......................................................................

  CHECK var_def <> '*' OR var_val <> '*'.

  LOOP AT var_params.
*.... check if variation is possible for current dimension
    CHECK: NOT var_params-var_flevel IS INITIAL OR
           NOT var_params-var_tlevel IS INITIAL.
*.... assign field symbols
    UNPACK var_params-report   TO: varfrrmm+4(2),
                                   vartrrmm+4(2),
                                   varvrrmm+4(2).
    UNPACK var_params-vardimno TO: varfrrmm+6(2),
                                   vartrrmm+6(2),
                                   varvrrmm+6(2).
    ASSIGN: (varfrrmm) TO <varfrrmm>,
            (vartrrmm) TO <vartrrmm>,
            (varvrrmm) TO <varvrrmm>.
*.... set variation levels
    IF var_def = 'X'.
      <varfrrmm> = var_params-var_flevel.
      <vartrrmm> = var_params-var_tlevel.
    ELSEIF var_def = ' '.
      <varfrrmm> = var_params-var_flevel.
      IF var_params-var_flevel > 0.
        <vartrrmm> = <varfrrmm>.
      ELSE.
        CLEAR <vartrrmm>.
      ENDIF.
    ENDIF.
*.... set single value flag
    IF <varfrrmm> = -1.
      <varvrrmm> = 'X'.
    ELSEIF var_val = 'X'.
      <varvrrmm> = var_params-var_values.
    ELSEIF var_val = ' '.
      if ( out_devi = '6' and out_form = 'W' and           "note 567388
           out_file = 'RW_WORKPLACE' ).                    "note 567388
        <varvrrmm> = 'X'.                                  "note 567388
      else.                                                "note 567388
      <varvrrmm> = ' '.
      endif.                                               "note 567388
    ENDIF.
  ENDLOOP.

ENDFORM.                    "set_variation_parameters

*---------------------------------------------------------------------*
*       FORM INIT_VARIATION_POPUP                                     *
*---------------------------------------------------------------------*
*       initializes VARITAB                                           *
*---------------------------------------------------------------------*
*  -->  VAR_PARAMS                                                    *
*  -->  VARITAB                                                       *
*---------------------------------------------------------------------*
FORM init_variation_popup
     TABLES var_params  STRUCTURE varparms
            varitab     STRUCTURE vartab.

  DATA: field_attr LIKE dfies.

*......................................................................

  REFRESH varitab.

  LOOP AT var_params.

    CHECK: NOT var_params-var_flevel IS INITIAL OR
           NOT var_params-var_tlevel IS INITIAL OR
           NOT var_params-var_values IS INITIAL.

    CALL FUNCTION 'G_FIELD_READ'
      EXPORTING
        add_flag   = 'X'
        fieldname  = var_params-fname
        langu      = sy-langu
        table      = job_table
        text_flag  = 'X'
      IMPORTING
        field_attr = field_attr
      EXCEPTIONS
        not_found  = 01.

    SELECT SINGLE * FROM t800t WHERE langu = sy-langu
                                 AND lib   = t803j-lib
                                 AND rname = var_params-rname.

    CLEAR varitab.
    varitab-rname   = var_params-rname.
    varitab-fname   = var_params-fname.
    varitab-text    = field_attr-scrtext_m.
    varitab-rtext   = t800t-rtext.
    APPEND varitab.

  ENDLOOP.

ENDFORM.                    "init_variation_popup

*---------------------------------------------------------------------*
*       FORM CHECK_OUTPUT_PARAMETERS                                  *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  SELTAB                                                        *
*---------------------------------------------------------------------*
FORM check_output_parameters
     CHANGING seltab TYPE grw_t_params.

  DATA: recipient TYPE swc_object.
  swc_container container.

*......................................................................

  IF sy-calld = ' ' AND indxt = ' ' AND edition = ' '.
    mess_store 'GR' 'E' '420' '' '' '' ''.
  ENDIF.

*.. check output parameters ...........................................
*.. check output device
  IF out_devi CN ' 012345678O'.
    mess_store 'GR' 'E' '447' '' '' '' ''.
  ENDIF.

*.. check formats for export to application server
  IF out_devi = '1' AND out_form CN '013'.
    mess_store 'GR' 'E' '448' '' '' '' ''.
  ENDIF.

*.. check formats for export to presentation server
  IF out_devi = '2' AND out_form CN '0123'.
    mess_store 'GR' 'E' '448' '' '' '' ''.
  ENDIF.

* check formats for output to screen or printer
  IF out_devi CO '03' AND out_form CN ' 0'.
    mess_store 'GR' 'E' '449' '' '' '' ''.
  ENDIF.

*.. check mailing parameters ..........................................
  IF out_devi = '7'.
    swc_create_object recipient 'RECIPIENT' rec_key.
    check_subrc.
  ENDIF.

*.. update selection table ............................................
  PERFORM params_get CHANGING seltab.

ENDFORM.                    "check_output_parameters

*---------------------------------------------------------------------*
*       FORM SUBMIT_EDITION                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM submit_edition.

  DATA: ls_extract_key   TYPE extract_key,
        l_s_grep_key     LIKE grep_key,
        l_versn          TYPE gr_versn,
        x_seltab         TYPE grw_t_params,
        e_seltab         TYPE grw_t_params,
        e_seltab_rest    TYPE grw_t_params,
        variation_params TYPE grw_t_params,
        wa_seltab        TYPE grw_s_params,
        lt_mesg          TYPE tsmesg,
        l_msgty          TYPE smesg-msgty,
        l_count          TYPE i,
        l_x_active       TYPE flag,
        l_subrc          TYPE sysubrc.

*.. initializations ...................................................
  CLEAR ls_extract_key.
  ls_extract_key-hash    = ihash.
  ls_extract_key-counter = icount.
  ls_extract_key-rgjnr   = job_name.
  ls_extract_key-crnam   = icrnam.
  ls_extract_key-crdat   = icrdat.
  ls_extract_key-crtime  = icrtime.

*.. prepare submit ....................................................
  CALL FUNCTION 'GRW_EXTRACT_SUBMIT_PREPARE'
    EXPORTING
      is_extract_key       = ls_extract_key
      i_message_level      = 99
      i_no_authority_check = 'X'
      i_no_auto_import     = 'X'
    IMPORTING
      e_subrc              = l_subrc
      et_mesg              = lt_mesg
      e_program_name       = e_report
      e_version            = l_versn
    EXCEPTIONS
      OTHERS               = 4.

  IF sy-subrc <> 0 OR l_subrc > 2.
    PERFORM msg_append(sapfgrwt) USING lt_mesg.
    EXIT.
  ENDIF.

*.. provide non-variation edition parameters ..........................
  PERFORM params_get CHANGING x_seltab.
  x_seltab_0 = x_seltab.

  PERFORM f02_get_input_parameters(sapfgrwt)
          USING    e_report
          CHANGING e_seltab.

  PERFORM f02_convert_seltab(sapfgrwt)
          USING    x_seltab
          CHANGING e_seltab
                   e_seltab_rest.

*.. provide variation parameters ......................................
  REFRESH variation_params.
  LOOP AT e_seltab INTO wa_seltab WHERE selname+0(3) = 'VAR'.
    APPEND wa_seltab TO variation_params.
  ENDLOOP.

  PERFORM f01_get_variation_parameters(sapfgrwx)
          TABLES variation_params
                 variables
          USING  job_name
                 ihash
                 icount
                 icrnam
                 icrdat
                 icrtime
                 ihashv
                 icountv.

  LOOP AT variation_params INTO wa_seltab.
    PERFORM f02_modify_parameter(sapfgrwt)
            USING    'U' 'X'
                     wa_seltab-selname
                     wa_seltab-low
            CHANGING e_seltab
                     e_seltab_rest.
  ENDLOOP.

*.. check if all edition parameters have been provided ................
  DESCRIBE TABLE e_seltab_rest LINES l_count.
  IF l_count <> 0. MESSAGE x214. ENDIF.

*.. prepare environment for external perform ..........................
  CLEAR l_s_grep_key.
  MOVE-CORRESPONDING ls_extract_key TO l_s_grep_key.
  l_s_grep_key-type    = 'E'.
  l_s_grep_key-block   = 'STS'.
  PERFORM e19_import_from_grep(sapfgsb0)
          USING l_s_grep_key.

  IF l_versn <> program_version.
    PERFORM jobtables_import(sapfgrwx)
            USING job_name l_versn.
  ENDIF.

*.. save messages .....................................................
  PERFORM msg_get(sapfgrwt)
          CHANGING g_t_xmesg
                   l_msgty
                   l_count
                   l_x_active.

*.. list e_seltab .....................................................
  IF rw_diagnosis-d_submit_params = 'X'.
    PERFORM f90_display_seltab(sapfgrwx)
            TABLES e_seltab
            USING  print_parameters
                   x_report ' : Submit' e_report '...'.
  ENDIF.

*.. submit edition ....................................................
  rw_break 1 'form SUBMIT_EDITION (perform main ...)'.
  PERFORM f90_export_rw_diagnosis(sapfgrwx) USING job_name.
  PERFORM Moni_Close USING                                       "449163
                      global_schedman_struc-scmawitem            "449163
                      global_schedman_struc-wf_okey              "449163
                      global_schedman_struc-key.                 "449163
  PERFORM main IN PROGRAM (e_report) USING e_seltab IF FOUND.

ENDFORM.                    "submit_edition

*---------------------------------------------------------------------*
*       FORM SUBMIT_SELECTION                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM submit_selection.

  DATA: x_seltab        TYPE grw_t_params,
        s_seltab        TYPE grw_t_params,
        s_seltab_rest   TYPE grw_t_params.

  DATA: l_count         TYPE i,
        l_msgty         TYPE smesg-msgty,
        l_x_active      TYPE flag.

  FIELD-SYMBOLS: <setvar>,
                 <setclass>.

*....... get input parameters of current report .......................
  PERFORM params_get CHANGING x_seltab.
  x_seltab_0 = x_seltab.

*.. get parameters of JjjjjmmS ........................................
  PERFORM f02_get_input_parameters(sapfgrwt)
         USING    s_report
         CHANGING s_seltab.

*.. convert selection table ...........................................
  PERFORM f02_convert_seltab(sapfgrwt)
          USING    x_seltab
          CHANGING s_seltab
                   s_seltab_rest.

  DESCRIBE TABLE s_seltab_rest LINES l_count.
  IF l_count <> 0. MESSAGE x214. ENDIF.

*.. save messages .....................................................
  PERFORM msg_get(sapfgrwt)
          CHANGING g_t_xmesg
                   l_msgty
                   l_count
                   l_x_active.

*....... list s_seltab ................................................
  IF rw_diagnosis-d_submit_params = 'X'.
    PERFORM f90_display_seltab(sapfgrwx)
            TABLES s_seltab
            USING  print_parameters
                   x_report ' : Submit' s_report '...'.
  ENDIF.

*....... submit selection .............................................
  rw_break 1 'form SUBMIT_SELECTION (perform main ...)'.
  PERFORM f90_export_rw_diagnosis(sapfgrwx) USING job_name.
  PERFORM Moni_Close USING                                       "449163
                      global_schedman_struc-scmawitem            "449163
                      global_schedman_struc-wf_okey              "449163
                      global_schedman_struc-key.                 "449163
  PERFORM main IN PROGRAM (s_report) USING s_seltab IF FOUND.

ENDFORM.                    "submit_selection

*---------------------------------------------------------------------*
*       FORM FILL_VARIATION_POPUP                                     *
*---------------------------------------------------------------------*
*       sets VARITAB according to parameters VARFrrmm, ...            *
*---------------------------------------------------------------------*
*  -->  VARIATAB                                                      *
*---------------------------------------------------------------------*
FORM fill_variation_popup TABLES var_params STRUCTURE varparms
                                 varitab    STRUCTURE vartab.

  DATA: varfrrmm(8) TYPE c VALUE 'VARFrrmm',
        vartrrmm(8) TYPE c VALUE 'VARTrrmm',
        varvrrmm(8) TYPE c VALUE 'VARVrrmm'.

  FIELD-SYMBOLS: <varfrrmm>,
                 <vartrrmm>,
                 <varvrrmm>.

*......................................................................

  LOOP AT varitab.
    READ TABLE var_params WITH KEY rname = varitab-rname
                                   fname = varitab-fname.
    IF sy-subrc <> 0. MESSAGE x214. ENDIF.
    UNPACK var_params-report   TO: varfrrmm+4(2),
                                   vartrrmm+4(2),
                                   varvrrmm+4(2).
    UNPACK var_params-vardimno TO: varfrrmm+6(2),
                                   vartrrmm+6(2),
                                   varvrrmm+6(2).
    ASSIGN: (varfrrmm) TO <varfrrmm>,
            (vartrrmm) TO <vartrrmm>,
            (varvrrmm) TO <varvrrmm>.
    varitab-varfrom = <varfrrmm>.
    varitab-varto   = <vartrrmm>.
    varitab-varv    = <varvrrmm>.
    MODIFY varitab.
  ENDLOOP.

ENDFORM.                    "fill_variation_popup

*---------------------------------------------------------------------*
*       FORM FILL_VARIATION_PARAMETERS                                *
*---------------------------------------------------------------------*
*       sets parameters VARFrrmm, ... according to VARITAB            *
*---------------------------------------------------------------------*
*  -->  VARIATAB                                                      *
*---------------------------------------------------------------------*
FORM fill_variation_parameters TABLES var_params STRUCTURE varparms
                                      varitab    STRUCTURE vartab.

  DATA: varfrrmm(8) TYPE c VALUE 'VARFrrmm',
        vartrrmm(8) TYPE c VALUE 'VARTrrmm',
        varvrrmm(8) TYPE c VALUE 'VARVrrmm'.

  FIELD-SYMBOLS: <varfrrmm>,
                 <vartrrmm>,
                 <varvrrmm>.

*......................................................................

  LOOP AT varitab.
    READ TABLE var_params WITH KEY rname = varitab-rname
                                   fname = varitab-fname.
    IF sy-subrc <> 0. MESSAGE x214. ENDIF.
    UNPACK var_params-report   TO: varfrrmm+4(2),
                                   vartrrmm+4(2),
                                   varvrrmm+4(2).
    UNPACK var_params-vardimno TO: varfrrmm+6(2),
                                   vartrrmm+6(2),
                                   varvrrmm+6(2).
    ASSIGN: (varfrrmm) TO <varfrrmm>,
            (vartrrmm) TO <vartrrmm>,
            (varvrrmm) TO <varvrrmm>.
    <varfrrmm> = varitab-varfrom.
    <vartrrmm> = varitab-varto.
    <varvrrmm> = varitab-varv.
  ENDLOOP.

ENDFORM.                    "fill_variation_parameters

*---------------------------------------------------------------------*
*       FORM CHECK_VARIATION_PARAMETERS                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  VAR_PARAMS                                                    *
*  -->  SELTAB                                                        *
*---------------------------------------------------------------------*
FORM check_variation_parameters
     TABLES   var_params  STRUCTURE varparms
     CHANGING seltab      TYPE      grw_t_params.

  DATA: varfrrmm(8) TYPE c VALUE 'VARFrrmm',
        vartrrmm(8) TYPE c VALUE 'VARTrrmm',
        varvrrmm(8) TYPE c VALUE 'VARVrrmm'.

  FIELD-SYMBOLS: <varfrrmm>,
                 <vartrrmm>,
                 <varvrrmm>.

*......................................................................

  LOOP AT var_params.
    CHECK: NOT var_params-var_flevel IS INITIAL OR
           NOT var_params-var_tlevel IS INITIAL OR
           NOT var_params-var_values IS INITIAL.
    UNPACK var_params-report   TO: varfrrmm+4(2),
                                   vartrrmm+4(2),
                                   varvrrmm+4(2).
    UNPACK var_params-vardimno TO: varfrrmm+6(2),
                                   vartrrmm+6(2),
                                   varvrrmm+6(2).
    ASSIGN: (varfrrmm) TO <varfrrmm>,
            (vartrrmm) TO <vartrrmm>,
            (varvrrmm) TO <varvrrmm>.
    READ TABLE rsd WITH KEY rname     = var_params-rname
                            fieldname = var_params-fname.
    IF sy-subrc <> 0. MESSAGE x214. ENDIF.
    PERFORM e20_check_var_levels_input(sapfgrws)
            USING 0
                  <varfrrmm>
                  <vartrrmm>
                  <varvrrmm>
                  var_def var_val subrc.
    CASE subrc.
      WHEN 8.
        mess_store 'GR' 'E' '563'
                   var_params-fname var_params-rname '' ''.
    ENDCASE.
  ENDLOOP.

  PERFORM params_get CHANGING seltab.

ENDFORM.                    "check_variation_parameters

*---------------------------------------------------------------------*
*       FORM INIT_POPUPS                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM init_popups.

  CHECK: x_proc_popups = 'X'.

  PERFORM init_variation_popup TABLES var_params varitab.
  PERFORM init_reptab_popup    TABLES p_index    reptab.

ENDFORM.                    "init_popups

*---------------------------------------------------------------------*
*       FORM INIT_REPTAB_PARAMETERS                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  P_INDEX                                                       *
*---------------------------------------------------------------------*
FORM init_reptab_parameters TABLES p_index STRUCTURE p_index.

  REFRESH p_index.

ENDFORM.                    "init_reptab_parameters

*---------------------------------------------------------------------*
*       FORM INIT_REPTAB_POPUP                                        *
*---------------------------------------------------------------------*
*       initializes REPTAB                                            *
*---------------------------------------------------------------------*
*  -->  P_INDEX                                                       *
*  -->  REPTAB                                                        *
*---------------------------------------------------------------------*
FORM init_reptab_popup TABLES p_index STRUCTURE p_index
                              reptab  STRUCTURE reptab.

  DATA: p_r LIKE sy-tabix.

*......................................................................

  REFRESH reptab.

  LOOP AT r.
    CLEAR reptab.
    reptab-rgjnr = job_name.
    reptab-seqnr = r-index.
    reptab-rname = r-rname.
    APPEND reptab.
  ENDLOOP.

ENDFORM.                    "init_reptab_popup

*---------------------------------------------------------------------*
*       FORM FILL_REPTAB_PARAMETERS                                   *
*---------------------------------------------------------------------*
*       fills P_INDEX according to REPTAB                             *
*---------------------------------------------------------------------*
*  -->  P_INDEX                                                       *
*  -->  REPTAB                                                        *
*---------------------------------------------------------------------*
FORM fill_reptab_parameters TABLES p_index STRUCTURE p_index
                                   reptab  STRUCTURE reptab.


  REFRESH p_index.

  LOOP AT reptab WHERE cluster_id IS initial.
    CLEAR p_index.
    p_index-sign   = 'E'.
    p_index-option = 'EQ'.
    p_index-low    = reptab-seqnr.
    APPEND p_index.
  ENDLOOP.

ENDFORM.                    "fill_reptab_parameters

*---------------------------------------------------------------------*
*       FORM FILL_REPTAB_POPUP                                        *
*---------------------------------------------------------------------*
*       sets REPTAB according to P_INDEX                              *
*---------------------------------------------------------------------*
*  -->  REPTAB                                                        *
*  -->  P_INDEX                                                       *
*---------------------------------------------------------------------*
FORM fill_reptab_popup TABLES p_index STRUCTURE p_index
                              reptab  STRUCTURE reptab.

  LOOP AT reptab.
    IF reptab-seqnr IN p_index.
      reptab-cluster_id = 'X'.
    ELSE.
      reptab-cluster_id = ' '.
    ENDIF.
    MODIFY reptab.
  ENDLOOP.

ENDFORM.                    "fill_reptab_popup

TYPES: BEGIN OF tgrix_s_report_index,
         report   LIKE vardr-report,
         vardimno LIKE vardr-vardimno,
         ve_index LIKE vardr-ve_index_l,
       END OF tgrix_s_report_index.

TYPES: tgrix_t_report_index
         TYPE tgrix_s_report_index OCCURS 0.

*---------------------------------------------------------------------*
*       FORM INIT_VARIABLES                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM init_variables.

  DATA: range_name_t(10)    TYPE c,
        default_setid       LIKE rgsmh-setnr,
        default_value       LIKE rgsgv-defvalue,
        sgp_value(250)      TYPE c,
        setclass            LIKE rgsmh-setclass,
        subrc               LIKE sy-subrc.

  FIELD-SYMBOLS: <int_par>, <ext_par>,
                 <var_range> TYPE table.

*......................................................................

  LOOP AT variables.

*.... assign field symbols ............................................
    ASSIGN: (variables-abap_name)   TO <int_par>,
            (variables-dynpro_name) TO <ext_par>.
    CLEAR: <int_par>, <ext_par>.
    IF variables-gtype = 'S'.
      CONCATENATE variables-abap_name_so '[]' INTO range_name_t.
      ASSIGN (range_name_t) TO <var_range>.
    ENDIF.

*.... get default set resp. default value .............................
    CALL FUNCTION 'G_VARIABLE_READ_DEFAULT'
      EXPORTING
        variable           = variables-name
      IMPORTING
        default_setname    = default_setid
        default_value      = default_value
      EXCEPTIONS
        variable_not_found = 1.
    IF sy-subrc <> 0.
      mess_store 'GS' 'W' '766' variables-name '' '' ''.
    ENDIF.

*.... get memory id ...................................................
    IF variables-paramid <> ''.
      GET PARAMETER ID variables-paramid FIELD sgp_value.
    ELSE.
      CLEAR sgp_value.
    ENDIF.

*.... init variables ..................................................

    IF rc_call = 0.
*...... RC_CALL = 0, i.e. report is called by sender report ...........

      CALL FUNCTION 'G_REPORT_GET_GLOBAL_VALUE'
        EXPORTING
          global_name    = variables-name
          global_default = <int_par>
          global_type    = variables-gtype
          global_usage   = variables-usage
          global_field   = variables-field
        IMPORTING
          global_value   = <int_par>
          subrc          = subrc.

      IF subrc <> 0.
        CASE variables-gtype.
          WHEN 'V'.
*............ value variable
            CLEAR <int_par>.
            IF rc_no_mesg = ' '.
              mess_store 'GR' 'W' '053' '' '' '' ''.
            ENDIF.
          WHEN 'S'.
*............ set variable
            CLEAR <int_par>.
            CALL FUNCTION 'G_REPORT_GET_DIMENSION_RANGES'
              EXPORTING
                dim_field             = variables-field
              TABLES
                ranges_tab            = <var_range>
              EXCEPTIONS
                rc_empty_ranges_table = 3.
        ENDCASE.
      ENDIF.

    ELSE.
*...... report is called directly .....................................

      IF variables-gtype <> 'S' OR variables-setselopt <> 'V'.
        IF sgp_value IS INITIAL.
          CASE variables-gtype.
            WHEN 'S'.
              <int_par> = default_setid.
            WHEN 'V'.
              <int_par> = default_value.
          ENDCASE.
        ELSE.
          <ext_par> = sgp_value.
        ENDIF.
      ENDIF.

    ENDIF.

*.... fill <ext_par> out of <int_par> .................................
    IF NOT <int_par> IS INITIAL.
      CASE variables-gtype.
        WHEN 'S'.
          CALL FUNCTION 'G_SET_DECRYPT_SETID'
            EXPORTING
              setid     = <int_par>
            IMPORTING
              shortname = <ext_par>.
        WHEN 'V'.
          <ext_par> = <int_par>.
      ENDCASE.
    ENDIF.

*.... clear names of temporary sets
    IF variables-gtype = 'S' AND rc_call <> 0 AND r-test <> 'X'.
      setclass = <int_par>+0(4).
      IF setclass = gsetc_temporary_setclass.
        CLEAR <ext_par>.
      ENDIF.
    ENDIF.

    variables-current_value = <int_par>.
    MODIFY variables.

  ENDLOOP.                             "AT VARIABLES

ENDFORM.                    "init_variables

*---------------------------------------------------------------------*
*       FORM INIT_PARAMETERS                                          *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM init_parameters.

  DATA:
    wa_rstisel      LIKE rstisel,
    fieldname       LIKE dfies-fieldname,
    l_s_so_keyf     TYPE grwte_s_so_key_figure,
    l_so_keyf       TYPE grwte_so_key_figure,
    l_so_name       LIKE rsparams-selname,
    l_so_name_t(10) TYPE c,
    lt_processed    LIKE l_so_name OCCURS 0.

  FIELD-SYMBOLS:
    <fs>,
    <l_sign>,
    <l_option>,
    <l_low>,
    <l_high>,
    <ls_so>,
    <lt_so> TYPE table.

*......................................................................

*.. Check if T804B-parameters are provided by sender report ...........
  IF rc_call = 0.
    LOOP AT parms.
      fieldname = 'PARMnn'.
      UNPACK sy-tabix TO fieldname+4(2).
      ASSIGN (fieldname) TO <fs>.
      IF sy-subrc <> 0. MESSAGE x214. ENDIF.
      CONCATENATE '&PA' parms-pname
                  INTO wa_rstisel-field
                  SEPARATED BY '\'.
      READ TABLE it_rstisel WITH KEY field = wa_rstisel-field.
      IF sy-subrc = 0.
        <fs> = it_rstisel-low.
      ELSE.
        IF rc_no_mesg = ' '.
          mess_store 'GR' 'W' '053' '' '' '' ''.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDIF.

*.. Check if archive parameters are provided by sender report .........
  IF rc_call = 0.
    REFRESH archobjs.
    LOOP AT it_rstisel WHERE field = '&AR\ARCHOBJ'.
        MOVE-CORRESPONDING it_rstisel TO archobjs.
        APPEND archobjs.
*      mess_store 'GR' 'W' '061' '' '' '' ''.        "del note 1449627
    ENDLOOP.
    REFRESH arch_sel.
    LOOP AT it_rstisel WHERE field = '&AR\ARCHSEL'.
      MOVE-CORRESPONDING it_rstisel TO arch_sel.
      APPEND arch_sel.
    ENDLOOP.
    READ TABLE it_rstisel WITH KEY field = '&AR\XUSEAR'.
    IF sy-subrc = 0.
      xusear = it_rstisel-low.
    ENDIF.
    READ TABLE it_rstisel WITH KEY field = '&AR\XUSEDB'.
    IF sy-subrc = 0.
      xusedb = it_rstisel-low.
    ENDIF.
* >>>>> begin insert note 1449627
    READ TABLE it_rstisel WITH KEY field = '&AR\XUSEAS'.
    IF sy-subrc = 0.
      xuseas = it_rstisel-low.
    ENDIF.
* <<<<< end insert note 1449627
  ENDIF.

*.. set other parameters provided directly by sender report ...........
  IF rc_call = 0.
    LOOP AT it_rstisel WHERE field+0(11) = '&PARAMETER\'.
      fieldname = it_rstisel-field+11.
      ASSIGN (fieldname) TO <fs>.
      IF sy-subrc = 0.
        <fs> = it_rstisel-low.
      ELSE.
        IF rc_no_mesg = ' '.
          mess_store 'GR' 'W' '053' '' '' '' ''.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDIF.

*.. set select-options provided directly by sender report .............
  IF rc_call = 0.
    REFRESH lt_processed.
    LOOP AT it_rstisel WHERE field+0(15) = '&SELECT-OPTION\'.
*...... unassign field symbols
      UNASSIGN: <ls_so>,
                <lt_so>,
                <l_sign>,
                <l_option>,
                <l_low>,
                <l_high>.
*...... set names
      l_so_name = it_rstisel-field+15.
      CONCATENATE l_so_name '[]' INTO l_so_name_t.
*...... assign field symbols
      ASSIGN (l_so_name) TO <ls_so>.
      ASSIGN COMPONENT 'SIGN'   OF STRUCTURE <ls_so> TO <l_sign>.
      ASSIGN COMPONENT 'OPTION' OF STRUCTURE <ls_so> TO <l_option>.
      ASSIGN COMPONENT 'LOW'    OF STRUCTURE <ls_so> TO <l_low>.
      ASSIGN COMPONENT 'HIGH'   OF STRUCTURE <ls_so> TO <l_high>.
      ASSIGN (l_so_name_t) TO <lt_so>.
*...... check if field symbols have been assigned successfully
      IF <ls_so>     IS ASSIGNED AND
         <l_sign>    IS ASSIGNED AND
         <l_option>  IS ASSIGNED AND
         <l_low>     IS ASSIGNED AND
         <l_high>    IS ASSIGNED AND
         <lt_so>     IS ASSIGNED.
*........ Yes: field symbols have been assigned
        READ TABLE lt_processed
             WITH KEY = l_so_name
             BINARY SEARCH
             TRANSPORTING NO FIELDS.
        IF sy-subrc <> 0.
          REFRESH <lt_so>.
          INSERT l_so_name INTO lt_processed INDEX sy-tabix.
        ENDIF.
        CLEAR <ls_so>.
        <l_sign>   = it_rstisel-sign.
        <l_option> = it_rstisel-option.
        <l_low>    = it_rstisel-low.
        <l_high>   = it_rstisel-high.
        APPEND <ls_so> TO <lt_so>.
      ELSE.
*........ No: invalid select-option provided by sender
        IF rc_no_mesg = ' '.
          mess_store 'GR' 'W' '053' '' '' '' ''.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDIF.

*.. set target currency ...............................................
  IF rc_call = 0.
*.... PXCCMODE
    pxccmode = '*'.
*.... check currency conversion parameters for S-report
    REFRESH l_so_keyf.
    LOOP AT it_rstisel WHERE field = '&CC\SSCCKEYF'
                         AND NOT sign IS initial
                         AND NOT option IS initial.
      CLEAR l_s_so_keyf.
      l_s_so_keyf-sign   = it_rstisel-sign.
      l_s_so_keyf-option = it_rstisel-option.
      l_s_so_keyf-low    = it_rstisel-low.
      l_s_so_keyf-high   = it_rstisel-high.
      APPEND l_s_so_keyf TO l_so_keyf.
    ENDLOOP.
*.... SSCCKEYF
    REFRESH sscckeyf.
    LOOP AT data_fields WHERE dsentry IN l_so_keyf
                          AND unit_type = 'C'.
      CLEAR sscckeyf.
      sscckeyf-sign   = 'I'.
      sscckeyf-option = 'EQ'.
      sscckeyf-low    = data_fields-dsentry.
      APPEND sscckeyf.
    ENDLOOP.
    IF sy-subrc = 0.
*...... PSCCCURR
      READ TABLE it_rstisel WITH KEY field = '&CC\PSCCCURR'.
      IF sy-subrc = 0.
        pscccurr = it_rstisel-low.
      ENDIF.
*...... PSCCRATE
      READ TABLE it_rstisel WITH KEY field = '&CC\PSCCRATE'.
      IF sy-subrc = 0.
        psccrate = it_rstisel-low.
      ENDIF.
*...... PSCCDATE
      READ TABLE it_rstisel WITH KEY field = '&CC\PSCCDATE'.
      IF sy-subrc = 0.
        psccdate = it_rstisel-low.
      ENDIF.
    ELSE.
      CLEAR: pscccurr,
             psccrate,
             psccdate.
    ENDIF.
*.... check currency conversion parameters for E-report
    REFRESH l_so_keyf.
    LOOP AT it_rstisel WHERE field = '&CC\SECCKEYF'
                         AND NOT sign IS initial
                         AND NOT option IS initial.
      CLEAR l_s_so_keyf.
      l_s_so_keyf-sign   = it_rstisel-sign.
      l_s_so_keyf-option = it_rstisel-option.
      l_s_so_keyf-low    = it_rstisel-low.
      l_s_so_keyf-high   = it_rstisel-high.
      APPEND l_s_so_keyf TO l_so_keyf.
    ENDLOOP.
*.... SECCKEYF
    REFRESH secckeyf.
    LOOP AT data_fields WHERE dsentry IN l_so_keyf
                          AND unit_type = 'C'.
      CLEAR secckeyf.
      secckeyf-sign   = 'I'.
      secckeyf-option = 'EQ'.
      secckeyf-low    = data_fields-dsentry.
      APPEND secckeyf.
    ENDLOOP.
    IF sy-subrc = 0.
*...... PECCCURR
      READ TABLE it_rstisel WITH KEY field = '&CC\PECCCURR'.
      IF sy-subrc = 0.
        pecccurr = it_rstisel-low.
      ENDIF.
*...... PECCRATE
      READ TABLE it_rstisel WITH KEY field = '&CC\PECCRATE'.
      IF sy-subrc = 0.
        peccrate = it_rstisel-low.
      ENDIF.
*...... PECCDATE
      READ TABLE it_rstisel WITH KEY field = '&CC\PECCDATE'.
      IF sy-subrc = 0.
        peccdate = it_rstisel-low.
      ENDIF.
    ELSE.
      CLEAR: pecccurr,
             peccrate,
             peccdate.
    ENDIF.
  ENDIF.                               " rc_call = 0

ENDFORM.                    "init_parameters

*---------------------------------------------------------------------*
*       FORM SET_MEMORY_IDS                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM set_memory_ids.

  DATA: sgp_value(250) TYPE c,
        prefix(1)      TYPE c.

  FIELD-SYMBOLS: <ext_par>.

*......................................................................

  CHECK rc_call <> 0 AND r-test <> 'X'.

  LOOP AT variables WHERE paramid <> ''.
    ASSIGN (variables-dynpro_name) TO <ext_par>.
    sgp_value = <ext_par>.
    prefix = sgp_value+0(1).
    CHECK: sgp_value <> '',
           NOT ( variables-gtype = 'S' AND prefix = '$' ).
    SET PARAMETER ID variables-paramid FIELD sgp_value.
  ENDLOOP.

ENDFORM.                    "set_memory_ids

*---------------------------------------------------------------------*
*       FORM REPLACE_VARIABLES                                        *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM replace_variables.

  DATA: string(255)              TYPE c,
        range_name_t(10)         TYPE c,
        x_upd_value_variables(1) TYPE c.

  DATA: loc_var       LIKE RGSGV-VARIABLE,                      "530029
        loc_subrc     LIKE SY-SUBRC,                            "530029
        loc_formula   LIKE RGSGV-FKT,                           "530029
        loc_text(30)  TYPE C,                                   "530029
        loc_text1(3)  TYPE C.                                   "530029

  FIELD-SYMBOLS: <var>,
                 <var_range> TYPE table.

*......................................................................

  x_upd_value_variables = ' '.

  DATA: l_fcom_active TYPE xfeld, "CO renovation feature switch on/off
        lv_setid      TYPE setid,
        lv_setname    TYPE setnamenew.

  LOOP AT variables.

* If CCMGMT is active and mt-date that is not 0000, see if inactive
* hierarchy exists for KOSTL group
    l_fcom_active = cl_fcom_ccmgmt_switch_check=>fin_co_ccmgmt_rs( ).
    IF l_fcom_active = abap_true AND variables-field  = 'KOSTL'.
      IF mt-date NE '00000000'.
        CALL METHOD
             cl_fcom_inactivegroup_utility=>get_valid_inactive_group
          EXPORTING
            iv_active_setid       = variables-current_value
            iv_keydate            = mt-date
          IMPORTING
            ev_inactive_setid     = lv_setid
            ev_active_setname     = lv_setname
          EXCEPTIONS
            input_parameter_error = 1
            not_found             = 2
            OTHERS                = 3.
        IF sy-subrc = 0 AND lv_setid IS NOT INITIAL.
          variables-setclass      = lv_setid(4).
          variables-current_value = lv_setid.
          MODIFY variables.
        ENDIF.
        ASSIGN variables-current_value TO <var>.
      ELSE.
        ASSIGN (variables-abap_name) TO <var>.
      ENDIF.
    ELSE.
      ASSIGN (variables-abap_name) TO <var>.
    ENDIF.

    CASE variables-gtype.

      WHEN 'V'.
*........ value variable
        PERFORM e90_replace_global(sapfgsb0)
                USING job_table ' ' variables-name <var>.
        x_upd_value_variables = 'X'.

      WHEN 'S'.
*........ set variable
        IF <var> IS INITIAL.
*.......... assign ranges table
          CONCATENATE variables-abap_name_so '[]' INTO range_name_t.
          ASSIGN (range_name_t) TO <var_range>.
*.......... create temporary set
          PERFORM e59_global_text(sapfgsb0)
                  USING variables-name sy-langu string.
          CONCATENATE gsetc_temporary_setclass
                      '$' job_name variables-name
                      INTO <var>.
          PERFORM e45_generate_set_from_values(sapfgrws)
                  TABLES <var_range>
                  USING  variables-length
                         variables-def_fieldname
                         variables-def_tabname
                         string(30)
                         <var>.
        ENDIF.
*       PERFORM e92_replace_global(sapfgsb0)                    "513441
*               USING variables-name <var>.                     "513441
        PERFORM e92_replace_global_new(sapfgsb0)                "513441
                USING variables-name <var> mt-date.             "513441

      WHEN OTHERS.
*........ should not occur
        MESSAGE x214.

    ENDCASE.

  ENDLOOP.

  IF x_upd_value_variables = 'X'.
    PERFORM e91_update_globals(sapfgsb0) USING job_table ' '.
    IF sy-subrc <> 0.                                           "530029
      PERFORM e44_get_evaluation_errors(sapfgsb0)               "530029
              USING loc_var                                     "530029
                    loc_subrc                                   "530029
                    loc_formula.                                "530029
      loc_text1 = loc_subrc.                                    "530029
      CONCATENATE 'SUBRC=' loc_text1 ';' INTO loc_text.         "530029
      MESSAGE E016 WITH 'REPLACE_VARIABLES;'                    "530029
                        loc_text                                "530029
                        loc_var                                 "530029
                        loc_formula.                            "530029
    ENDIF.                                                      "530029
  ENDIF.

ENDFORM.                    "replace_variables

*---------------------------------------------------------------------*
*       FORM CORRECT_VARIATION_PARAMETERS                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  VARITAB                                                       *
*---------------------------------------------------------------------*
FORM correct_variation_parameters
     TABLES var_params  STRUCTURE varparms.

  DATA: varfrrmm(8) TYPE c VALUE 'VARFrrmm',
        vartrrmm(8) TYPE c VALUE 'VARTrrmm',
        varvrrmm(8) TYPE c VALUE 'VARVrrmm'.

  DATA: loc_header  LIKE rgsmh.

  FIELD-SYMBOLS: <varfrrmm>,
                 <vartrrmm>,
                 <varvrrmm>.

*......................................................................

  LOOP AT var_params.
    CHECK: NOT var_params-var_flevel IS INITIAL OR
           NOT var_params-var_tlevel IS INITIAL OR
           NOT var_params-var_values IS INITIAL.
    UNPACK var_params-report   TO: varfrrmm+4(2),
                                   vartrrmm+4(2),
                                   varvrrmm+4(2).
    UNPACK var_params-vardimno TO: varfrrmm+6(2),
                                   vartrrmm+6(2),
                                   varvrrmm+6(2).
    ASSIGN: (varfrrmm) TO <varfrrmm>,
            (vartrrmm) TO <vartrrmm>,
            (varvrrmm) TO <varvrrmm>.
    READ TABLE rsd WITH KEY rname     = var_params-rname
                            fieldname = var_params-fname.
    IF sy-subrc <> 0. MESSAGE x214. ENDIF.
    CALL FUNCTION 'G_SET_READ_INDEXED'
      EXPORTING
        index  = rsd-pdown
      IMPORTING
        header = loc_header.
    IF loc_header-setclass = gsetc_temporary_setclass AND
       loc_header-shortname+0(2) <> 'OB' and      "ins note 363288 (II)
       loc_header-min      = loc_header-max.
*.... deactivate variation
      CASE <varfrrmm>.
        WHEN -1.
          CLEAR: <vartrrmm>.
        WHEN -2.
          CLEAR: <vartrrmm>, <varvrrmm>.
        WHEN OTHERS.
          <vartrrmm> = <varfrrmm>.
      ENDCASE.
    ENDIF.
  ENDLOOP.

ENDFORM.                    "correct_variation_parameters

*---------------------------------------------------------------------*
*       FORM CORRECT_OUTPUT_PARAMETERS                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  SY_UCOMM                                                      *
*---------------------------------------------------------------------*
FORM correct_output_parameters USING sy_ucomm LIKE sy-ucomm.

  IF sy_ucomm = 'PRIN' OR sy-batch = 'X'.
    nodialog = 'X'.
  ENDIF.

  IF out_devi = '7'.
    indxt = 'X'.
  ENDIF.

  CASE out_form.
    WHEN '1'.
      IF outform1 <> '0'.
        outform1 = '1'.
      ENDIF.
    WHEN OTHERS.
      outform1 = ' '.
  ENDCASE.

ENDFORM.                    "correct_output_parameters

*---------------------------------------------------------------------*
*       FORM SET_CURRCONV_PARAMETERS                                  *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM set_currconv_parameters.

  CASE pxccmode.
    WHEN 'S'.
    WHEN 'E'.
    WHEN '*'.
    WHEN ' '.
      pxccmode = submit_p.
    WHEN OTHERS.
      MESSAGE x214.
  ENDCASE.

  CASE pxccmode.
    WHEN 'S'.
      pscccurr = pxcccurr.
      psccrate = pxccrate.
      psccdate = pxccdate.
      REFRESH sscckeyf.
      APPEND LINES OF sxcckeyf TO sscckeyf.
    WHEN 'E'.
      pecccurr = pxcccurr.
      peccrate = pxccrate.
      peccdate = pxccdate.
      REFRESH secckeyf.
      APPEND LINES OF sxcckeyf TO secckeyf.
  ENDCASE.

  IF pscccurr IS INITIAL.
    CLEAR: psccrate, psccdate.
    REFRESH sscckeyf.
  ENDIF.

  IF pecccurr IS INITIAL.
    CLEAR: peccrate, peccdate.
    REFRESH secckeyf.
  ENDIF.

ENDFORM.                    "set_currconv_parameters

*---------------------------------------------------------------------*
*       FORM GET_SPECIAL_VALUES                                       *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  P_T_VALUE                                                     *
*---------------------------------------------------------------------*
FORM get_special_values
     CHANGING p_t_value TYPE grwt_t_field_value.

  DATA: l_s_tmsb  TYPE rgsmh,
        l_s_value TYPE grwt_field_value.

  REFRESH p_t_value.

  LOOP AT special_fields WHERE sel_only = 'X' AND value_only = 'X'.
    LOOP AT rsd WHERE fieldname = special_fields-fname.
      CALL FUNCTION 'G_SET_READ_INDEXED'
        EXPORTING
          index  = rsd-pdown
        IMPORTING
          header = l_s_tmsb.
      CLEAR l_s_value.
      l_s_value-name  = special_fields-fname.
      l_s_value-value = l_s_tmsb-min.
      APPEND l_s_value TO p_t_value.
      EXIT.
    ENDLOOP.
  ENDLOOP.

ENDFORM.                    "get_special_values

*---------------------------------------------------------------------*
*       FORM CHECK_INPUT_FOR_VARIABLES                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  VARIABLES                                                     *
*  -->  SELTAB                                                        *
*  -->  IT_OPTION                                                     *
*---------------------------------------------------------------------*
FORM check_input_for_variables
     TABLES   variables  STRUCTURE rgrw_vars
     CHANGING seltab     TYPE      grw_t_params
              it_option  TYPE      grwt_it_option.

  DATA: it_sets   LIKE setlist  OCCURS 0 WITH HEADER LINE,
        wa_option TYPE grwt_option.

  DATA: set_info       LIKE setinfo,
        count          TYPE i.

  FIELD-SYMBOLS: <int_par>,
                 <ext_par>.

*...... check input for variables .....................................
  LOOP AT variables.

    ASSIGN (variables-abap_name)   TO <int_par>.
    IF sy-subrc <> 0. MESSAGE x214. ENDIF.
    ASSIGN (variables-dynpro_name) TO <ext_par>.
    IF sy-subrc <> 0. MESSAGE x214. ENDIF.

    CASE variables-gtype.

      WHEN 'S'.
*........ set variable ................................................
        IF <ext_par> IS INITIAL.
*.......... no input for set variable made ............................
          CLEAR <int_par>.
        ELSE.
*.......... input for set variable made ...............................
         if rc_call <> 0 or      "no report-interface call  "INS 412268
            <int_par> is initial.                           "INS 412268
          PERFORM check_existence_of_set
                  TABLES   it_sets
                  USING    variables-def_tabname
                           variables-def_fieldname
                           variables-setclass
                           <ext_par>
                  CHANGING <int_par>.
         endif.                                             "INS 412268
          DESCRIBE TABLE it_sets LINES count.
          IF x_external_call = 'X' AND count > 0.
*............ external call, set not uniquely specified by short name
            LOOP AT it_sets.
              CALL FUNCTION 'G_SET_GET_INFO'
                EXPORTING
                  setname = it_sets-setname
                IMPORTING
                  info    = set_info.
              CLEAR wa_option.
              wa_option-name  = variables-abap_name.
              wa_option-value = it_sets-setname.
              wa_option-text  = set_info-title.
              APPEND wa_option TO it_option.
            ENDLOOP.
            mess_store 'GR' 'E' '803' '' '' '' ''.
          ELSEIF NOT <int_par> IS INITIAL.
*............ int. call or ext. call and set uniquely specified
            PERFORM check_select_option USING variables.
            CALL FUNCTION 'G_RW_CHECK_EXISTENCE_OF_SET'
              EXPORTING
                setid     = <int_par>
                tabname   = job_table
                fieldname = variables-field
              EXCEPTIONS
                OTHERS    = 1.
            check_subrc.
            CALL FUNCTION 'SET_AUTHORITY'
              EXPORTING
                action = 'UD   '
                set    = <int_par>
                table  = job_table
              EXCEPTIONS
                OTHERS = 4.
            check_subrc.
          ENDIF.
        ENDIF.

      WHEN 'V'.
*........ value variable ..............................................
        IF <ext_par> IS INITIAL.
          CLEAR <int_par>.
        ELSE.
          <int_par> = <ext_par>.
        ENDIF.

      WHEN OTHERS.
*........ should not occur ............................................
        MESSAGE x214.

    ENDCASE.

    variables-current_value = <int_par>.
    MODIFY variables.

  ENDLOOP.

  PERFORM params_get CHANGING seltab.

ENDFORM.                    "check_input_for_variables

*---------------------------------------------------------------------*
*       FORM CHECK_EXISTENCE_OF_SET                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  IT_SETS                                                       *
*  -->  TABLE                                                         *
*  -->  FIELD                                                         *
*  -->  SETCLASS                                                      *
*  -->  SHORTNAME                                                     *
*  -->  SETID                                                         *
*---------------------------------------------------------------------*
FORM check_existence_of_set
     TABLES   it_sets    STRUCTURE setlist
     USING    table
              field
              setclass   LIKE      rgsbs-class
              shortname
     CHANGING setid      LIKE      sethier-setid.

  DATA: tabname          LIKE sethier-tabname,
        fieldname        LIKE sethier-fieldname,
        old_setid        LIKE sethier-setid,
        new_setid        LIKE sethier-setid,
        l_setclass       LIKE rgsbs-class,
        l_kokrs          TYPE kokrs,
        l_count          TYPE i.

*......................................................................

  tabname   = table.
  fieldname = field.
  old_setid = setid.

  DATA: l_x_no_popup TYPE flag.
  IF x_external_call = 'X' OR sy-batch = 'X'.
    l_x_no_popup = 'X'.
  ELSE.
    l_x_no_popup = ' '.
  ENDIF.

  CASE rc_call.
    WHEN 0.
      CLEAR l_setclass.
    WHEN OTHERS.
      l_setclass = setclass.
      IF l_setclass CP gsetc_all_co_setclasses.
        PERFORM get_kokrs CHANGING l_kokrs.
      ENDIF.
  ENDCASE.

  CALL FUNCTION 'G_SET_GET_ID_FROM_NAME'
    EXPORTING
      shortname     = shortname
      old_setid     = old_setid
      tabname       = tabname
      fieldname     = fieldname
      setclass      = l_setclass
      supress_popup = l_x_no_popup
      kokrs         = l_kokrs
    IMPORTING
      new_setid     = new_setid
    TABLES
      t_sets        = it_sets
    EXCEPTIONS
      OTHERS        = 4.

  IF sy-subrc = 0.
    DESCRIBE TABLE it_sets LINES l_count.
    IF sy-batch = 'X' AND l_count > 1.
      mess_store 'GR' 'E' '062'
                 shortname tabname fieldname ''.
    ELSE.
      setid = new_setid.
    ENDIF.
  ELSE.
    CLEAR setid.
    check_subrc.
  ENDIF.

ENDFORM.                    "check_existence_of_set

*---------------------------------------------------------------------*
*       FORM CHECK_SELECT_OPTION                                      *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  VARIABLES                                                     *
*---------------------------------------------------------------------*
FORM check_select_option
     USING  variables  STRUCTURE rgrw_vars.

  DATA: table_name(10) TYPE c,
        title          LIKE rgsgv-title,
        count          TYPE i.

  FIELD-SYMBOLS: <table> TYPE table,
                 <wa>,
                 <sign>, <option>, <low>, <high>,
                 <int_par>.

*.. process set variables only ........................................
  CHECK variables-gtype = 'S'.

*.. assign field symbols ..............................................
  ASSIGN (variables-abap_name)         TO <int_par>.
  ASSIGN (variables-abap_name_so)      TO <wa>.
  ASSIGN COMPONENT 1 OF STRUCTURE <wa> TO <sign>.
  ASSIGN COMPONENT 2 OF STRUCTURE <wa> TO <option>.
  ASSIGN COMPONENT 3 OF STRUCTURE <wa> TO <low>.
  ASSIGN COMPONENT 4 OF STRUCTURE <wa> TO <high>.
  CONCATENATE variables-abap_name_so '[]' INTO table_name.
  ASSIGN (table_name) TO <table>.

*.. check input for set variable against select options ...............
  DESCRIBE TABLE <table> LINES count.
  IF count > 0 AND NOT <int_par> IS INITIAL.
    CALL FUNCTION 'G_VARIABLE_READ_TITLE'
      EXPORTING
        variable = variables-name
      IMPORTING
        title    = title.
    IF title = ' '.
      title = variables-name.
    ENDIF.
    mess_store 'GR' 'E' '620' title '' '' ''.
  ENDIF.

*.. check input for select option .....................................
  LOOP AT <table> INTO <wa>.
    READ TABLE variables_texts WITH KEY langu = sy-langu
                                        name  = variables-name.
    IF sy-subrc = 0.
      title = variables_texts-title.
    ELSE.
      CONCATENATE variables-abap_name_so
                  ' / '
                  variables-field
                  INTO title.
    ENDIF.
    IF <sign> <> 'I'.
      mess_store 'DB' 'E' '768' title <sign> '' ''.
    ENDIF.
    IF <option> <> 'EQ' AND <option> <> 'BT'.
      mess_store 'DB' 'E' '774' title <option> '' ''.
    ENDIF.
  ENDLOOP.

ENDFORM.                    "check_select_option

*---------------------------------------------------------------------*
*       FORM GET_KOKRS                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  <--  E_KOKRS  Controlling area                                     *
*---------------------------------------------------------------------*
FORM get_kokrs
     CHANGING e_kokrs TYPE kokrs.

  DATA:
    l_kokrs_from TYPE kokrs,
    l_kokrs_to   TYPE kokrs.

  FIELD-SYMBOLS:
    <l_s_common_field> LIKE LINE OF common_fields[],
    <l_s_variable>     LIKE LINE OF variables[],
    <l_s_int_variable> LIKE LINE OF int_variables[],
    <l_kokrs>          TYPE kokrs.

  CLEAR e_kokrs.
  READ TABLE common_fields ASSIGNING <l_s_common_field>
       WITH KEY rollname = 'KOKRS'.
  CHECK sy-subrc EQ 0.
  CHECK NOT <l_s_common_field>-flag   IS INITIAL AND
            <l_s_common_field>-gl_set IS INITIAL.

* Check fix range
  l_kokrs_from = <l_s_common_field>-fix_min.
  l_kokrs_to   = <l_s_common_field>-fix_max.

* External variables
  LOOP AT variables ASSIGNING <l_s_variable>
          WHERE field EQ <l_s_common_field>-name.
    ASSIGN (<l_s_variable>-abap_name) TO <l_kokrs>.
    CHECK sy-subrc EQ 0.
    IF l_kokrs_from GT <l_kokrs>.
      l_kokrs_from = <l_kokrs>.
    ENDIF.
    IF l_kokrs_to LT <l_kokrs>.
      l_kokrs_to = <l_kokrs>.
    ENDIF.
  ENDLOOP.

* Internal variables
  LOOP AT int_variables ASSIGNING <l_s_int_variable>
          WHERE field EQ <l_s_common_field>-name.
    ASSIGN (<l_s_int_variable>-abap_name) TO <l_kokrs>.
    CHECK sy-subrc EQ 0.
    IF l_kokrs_from GT <l_kokrs>.
      l_kokrs_from = <l_kokrs>.
    ENDIF.
    IF l_kokrs_to LT <l_kokrs>.
      l_kokrs_to = <l_kokrs>.
    ENDIF.
  ENDLOOP.

  IF l_kokrs_from EQ l_kokrs_to.
    e_kokrs = l_kokrs_from.
  ENDIF.

ENDFORM.                    "get_kokrs

*---------------------------------------------------------------------*
*       FORM BATCH_REQUEST_CREATE                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  I_RGJNR                                                       *
*  -->  I_PROGTYPE                                                    *
*---------------------------------------------------------------------*
FORM batch_request_create
     USING i_rgjnr    TYPE rgjnr
           i_progtype TYPE grwj_progtype.

  DATA: l_t_jobstep   TYPE grwj_t_jobstep,
        l_s_jobstep   TYPE grwj_s_jobstep.

*....... fill table with job steps
  REFRESH l_t_jobstep.

  CLEAR l_s_jobstep.
  l_s_jobstep-rgjnr    = i_rgjnr.
  l_s_jobstep-progtype = i_progtype.
  APPEND l_s_jobstep TO l_t_jobstep.

*....... create batch request
  CALL FUNCTION 'G_RW_PROGRAM_CREATE_JOB'
    EXPORTING
      i_t_jobstep         = l_t_jobstep
    EXCEPTIONS
      cant_create_job     = 1
      invalid_job_data    = 2
      job_create_canceled = 3.
  check_subrc.

ENDFORM.                    "batch_request_create

*---------------------------------------------------------------------*
*       FORM FILL_VARIATION_TABLES                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  IT_VAR_PARAMS                                                 *
*  -->  ET_VARIATION                                                  *
*  -->  ET_VARIATION_REP                                              *
*---------------------------------------------------------------------*
FORM fill_variation_tables
     TABLES it_var_params    STRUCTURE varparms
            et_variation     STRUCTURE vard
            et_variation_rep STRUCTURE vardr.

  DATA: ls_var_params    TYPE varparms,
        ls_variation     TYPE vard,
        ls_variation_rep TYPE vardr,
        ls_r             LIKE r,
        ls_rsd           LIKE rsd,
        ln_report        TYPE vardr-report,
        l_p_rsd          TYPE sytabix,
        ln_vardimno      TYPE vardr-vardimno,
        l_varfrrmm(8)    TYPE c VALUE 'VARFrrmm',
        l_vartrrmm(8)    TYPE c VALUE 'VARTrrmm',
        l_varvrrmm(8)    TYPE c VALUE 'VARVrrmm'.

  FIELD-SYMBOLS: <l_varfrrmm>,
                 <l_vartrrmm>,
                 <l_varvrrmm>.

*......................................................................

  REFRESH: et_variation,
           et_variation_rep.

  LOOP AT it_var_params INTO ls_var_params.
*.. check if variation is possible for current dimension
    CHECK: NOT ls_var_params-var_flevel IS INITIAL OR
           NOT ls_var_params-var_tlevel IS INITIAL.
*.. read r
    READ TABLE r INTO ls_r WITH KEY rname = ls_var_params-rname.
    IF sy-subrc <> 0. MESSAGE x214. ENDIF.
    UNPACK ls_r-index TO ln_report.
*.. read rsd
    READ TABLE rsd INTO ls_rsd
         WITH KEY rname     = ls_var_params-rname
                  fieldname = ls_var_params-fname.
    IF sy-subrc <> 0. MESSAGE x214. ENDIF.
    l_p_rsd = sy-tabix.
    UNPACK ls_rsd-var_nr TO ln_vardimno.
*.. prepare assign
    MOVE ln_report   TO: l_varfrrmm+4(2),
                         l_vartrrmm+4(2),
                         l_varvrrmm+4(2).
    MOVE ln_vardimno TO: l_varfrrmm+6(2),
                         l_vartrrmm+6(2),
                         l_varvrrmm+6(2).
*.. assign field symbols
    ASSIGN: (l_varfrrmm) TO <l_varfrrmm>,
            (l_vartrrmm) TO <l_vartrrmm>,
            (l_varvrrmm) TO <l_varvrrmm>.
*.. collect variation
    CLEAR ls_variation.
    ls_variation-vardimno = ln_vardimno.
    ls_variation-fname    = ls_rsd-fieldname.
    COLLECT ls_variation INTO et_variation.
*.. append et_variation_rep
    CLEAR ls_variation_rep.
    ls_variation_rep-report     = ln_report.
    ls_variation_rep-vardimno   = ln_vardimno.
    ls_variation_rep-p_rsd      = l_p_rsd.
    ls_variation_rep-from_level = <l_varfrrmm>.
    ls_variation_rep-to_level   = <l_vartrrmm>.
    ls_variation_rep-value_flag = <l_varvrrmm>.
    APPEND ls_variation_rep TO et_variation_rep.
  ENDLOOP.

ENDFORM.                    "fill_variation_tables

* eject
*----------------------------------------------------------------------*
*......... begin special application include X FORMS...................*
*----------------------------------------------------------------------*

* eject
*----------------------------------------------------------------------*
*......... end special application include X FORMS.....................*
*----------------------------------------------------------------------*


*.........end of include FGRWFXF1......................................*

* eject
*----------------------------------------------------------------------*
*.........copy of include FGRWFC01.....................................*
*----------------------------------------------------------------------*

*---------------------------------------------------------------------*
*       FORM params_Get                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  seltab                                                        *
*---------------------------------------------------------------------*
FORM params_get CHANGING seltab TYPE grw_t_params.

  DATA: prog_name      LIKE sy-repid,
        table_name(10) TYPE c,
        seltab_0       TYPE grw_t_params,
        l_s_seltab_0   TYPE grw_s_params,
        l_s_seltab     TYPE grw_s_params.

  DATA: processed TYPE SORTED TABLE OF grw_s_params-selname
                       WITH UNIQUE KEY TABLE LINE.

  FIELD-SYMBOLS: <field>,
                 <table> TYPE table,
                 <wa>,
                 <sign>, <option>, <low>, <high>.

*.. get input parameters ..............................................
  prog_name = sy-repid.
  PERFORM f02_get_input_parameters(sapfgrwt)
          USING    prog_name
          CHANGING seltab_0.

  REFRESH: processed, seltab.

*.. process parameters and select options .............................
  LOOP AT seltab_0 INTO l_s_seltab_0.
*.... check if parameter/select option has already been processed
    READ TABLE processed TRANSPORTING NO FIELDS
         WITH KEY = l_s_seltab_0-selname.
    CHECK sy-subrc <> 0.
    INSERT l_s_seltab_0-selname INTO TABLE processed.
    CASE l_s_seltab_0-kind.
      WHEN 'P'.
*........ process parameter
        ASSIGN (l_s_seltab_0-selname) TO <field>.
        CLEAR l_s_seltab.
        l_s_seltab-selname = l_s_seltab_0-selname.
        l_s_seltab-kind    = l_s_seltab_0-kind.
        l_s_seltab-low     = <field>.
        APPEND l_s_seltab TO seltab.
      WHEN 'S'.
*........ process select option
        CONCATENATE l_s_seltab_0-selname '[]' INTO table_name.
        ASSIGN (table_name) TO <table>.
        ASSIGN (l_s_seltab_0-selname) TO <wa>.
        ASSIGN COMPONENT 1 OF STRUCTURE <wa> TO <sign>.
        ASSIGN COMPONENT 2 OF STRUCTURE <wa> TO <option>.
        ASSIGN COMPONENT 3 OF STRUCTURE <wa> TO <low>.
        ASSIGN COMPONENT 4 OF STRUCTURE <wa> TO <high>.
        LOOP AT <table> INTO <wa>.
          CLEAR l_s_seltab.
          l_s_seltab-selname = l_s_seltab_0-selname.
          l_s_seltab-kind    = l_s_seltab_0-kind.
          l_s_seltab-sign    = <sign>.
          l_s_seltab-option  = <option>.
          l_s_seltab-low     = <low>.
          l_s_seltab-high    = <high>.
          APPEND l_s_seltab TO seltab.
        ENDLOOP.

        READ TABLE <table> INDEX 1 INTO <wa>.               "INS 419231

        IF sy-subrc <> 0.
          CLEAR l_s_seltab.
          l_s_seltab-selname = l_s_seltab_0-selname.
          l_s_seltab-kind    = l_s_seltab_0-kind.
          APPEND l_s_seltab TO seltab.
        ENDIF.
      WHEN OTHERS.
        MESSAGE x214.
    ENDCASE.
  ENDLOOP.

* SORT seltab BY selname kind.                              "DEL 427738
  SORT seltab STABLE BY selname kind.                       "INS 427738

ENDFORM.

*---------------------------------------------------------------------*
*       FORM params_set                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  seltab                                                        *
*---------------------------------------------------------------------*
FORM params_set USING seltab TYPE grw_t_params.

  DATA: l_s_seltab     TYPE grw_s_params,
        wa             TYPE grw_s_params,
        table_name(10) TYPE c.

  DATA: processed TYPE SORTED TABLE OF grw_s_params-selname
                       WITH UNIQUE KEY TABLE LINE.

  FIELD-SYMBOLS: <field>,
                 <table> TYPE table,
                 <wa>,
                 <sign>, <option>, <low>, <high>.

*.. initializations ...................................................
  REFRESH: processed.

* process parameters and select options ...............................
  LOOP AT seltab INTO l_s_seltab.
*.... check if parameter/select option has already been processed
    READ TABLE processed TRANSPORTING NO FIELDS
         WITH KEY = l_s_seltab-selname.
    CHECK sy-subrc <> 0.
    INSERT l_s_seltab-selname INTO TABLE processed.
    CASE l_s_seltab-kind.
      WHEN 'P'.
*...... process parameter
        ASSIGN (l_s_seltab-selname) TO <field>.
        CHECK sy-subrc EQ 0.
        <field> = l_s_seltab-low.
      WHEN 'S'.
*...... process select option
        CONCATENATE l_s_seltab-selname '[]' INTO table_name.
        ASSIGN (table_name) TO <table>.
        CHECK sy-subrc EQ 0.
        ASSIGN (l_s_seltab-selname) TO <wa>.
        ASSIGN COMPONENT 1 OF STRUCTURE <wa> TO <sign>.
        ASSIGN COMPONENT 2 OF STRUCTURE <wa> TO <option>.
        ASSIGN COMPONENT 3 OF STRUCTURE <wa> TO <low>.
        ASSIGN COMPONENT 4 OF STRUCTURE <wa> TO <high>.
        REFRESH <table>.
        LOOP AT seltab INTO wa
             WHERE selname = l_s_seltab-selname
               AND kind    = l_s_seltab-kind.
          CHECK: NOT wa-sign IS INITIAL AND NOT wa-option IS INITIAL.
          CLEAR <wa>.
          <sign>   = wa-sign.
          <option> = wa-option.
          <low>    = wa-low.
          <high>   = wa-high.
          APPEND <wa> TO <table>.
        ENDLOOP.
      WHEN OTHERS.
        MESSAGE x214.
    ENDCASE.
  ENDLOOP.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM screen_get                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  et_screen                                                     *
*---------------------------------------------------------------------*
FORM screen_get CHANGING et_screen TYPE grw_t_screen.

  DATA: ls_screen TYPE grw_s_screen.

  REFRESH et_screen.

  LOOP AT SCREEN.
    MOVE-CORRESPONDING screen TO ls_screen.
    APPEND ls_screen TO et_screen.
  ENDLOOP.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM screen_set                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  it_Screen                                                     *
*---------------------------------------------------------------------*
FORM screen_set USING it_screen TYPE grw_t_screen.

  FIELD-SYMBOLS: <ls_screen> TYPE grw_s_screen.

  LOOP AT SCREEN.
    READ TABLE it_screen ASSIGNING <ls_screen>
         WITH KEY name = screen-name.
    CHECK sy-subrc = 0.
    MOVE-CORRESPONDING <ls_screen> TO screen.
    MODIFY SCREEN.
  ENDLOOP.

ENDFORM.

*------------------- BEGIN OF INSERT 449163 ---------------------------*
*-------------Implementation for Schedule Manager----------------------*
*&---------------------------------------------------------------------*
*&      Form  moni_close
*&---------------------------------------------------------------------*
*      - close connection to schedman monitor
*      - will be executed only in X-ABAP
*----------------------------------------------------------------------*
*
*
*----------------------------------------------------------------------*
FORM moni_close USING
                 p_scmawitem LIKE scma_witem
                 p_wf_okey LIKE SWOTOBJID-OBJKEY
                 p_key LIKE schedman_key.

data: l_gd_aplstat like smmain-aplstat,
      l_gd_handle     type balloghndl,
      l_gs_scma_event like scma_event.

constants: c_status_aborted       value 'A'.
constants: c_status_error         value '4'.
constants: c_status_ok            value '0'.
constants: c_status_undefined     value '2'.
constants: yes                    value 'X'.

include schedman_events.

* application status
  l_gd_aplstat = c_status_ok.
*----  put a global(!) variable like l_gd_aplstat in X-ABAP and change
*----  it like shown below at error occurence,
*----  if an errorhandling will be demanded by any customer.
*----  Then the Schedman will become aware of the error occurence.
*----  Now no error handling is implemented (all times status 'ok')
* gd_aplstat = c_status_undefined.
* gd_aplstat = c_status_error.
* gd_aplstat = c_status_aborted.

* If the report ended with error -> stop whole workflow. Otherwise
* start the next job

  if l_gd_aplstat = '4' or l_gd_aplstat = 'A'.
    l_gs_scma_event-wf_event = cs_wf_events-error.
  else.
    l_gs_scma_event-wf_event = cs_wf_events-finished.
  endif.

* the variables wf_witem and wf_okey
* are from include RKASMAWF and are filled AUTOMATICALLY
* fill them into strcuture ls_scma_event

  l_gs_scma_event-WF_WITEM = p_scmawitem-wf_witem.
  l_gs_scma_event-WF_OKEY  = p_wf_okey.

* take messages for application log
*  gs_message-log_handle = gd_handle.
  CALL FUNCTION 'KPEP_MONI_CLOSE_RECORD'
       EXPORTING
            LS_KEY        = p_key
*            LS_MESSAGE    = gs_message
*            LD_OBJECTS    = 27
*           LS_EXT        =
*           LS_RL         =
            LS_SCMA_EVENT = l_gs_scma_event
*      TABLES
*         LT_SPOOL      =
       CHANGING
            ld_aplstat    = l_gd_aplstat
       EXCEPTIONS
            NO_ID_GIVEN   = 1
            OTHERS        = 2.
  commit work.
ENDFORM.                    " moni_close
*------------------- END OF INSERT 449163 ---------------------------*

*.........end of include FGRWFC01......................................*


*.. The following subroutine is for internal (FuGr RSSG) use only! ..*


FORM _RSSG_PROGRAM_LOADCHECK
     CHANGING E_S_PDIR TYPE RSSGTPDIR
              E_FOUND  TYPE FLAG. "#EC CALLED
CONSTANTS:
BEGIN OF _RSSG_C_PCLA,
  PROGCLASS TYPE  RSSGTPCLA-PROGCLASS
    VALUE 'RW_EXECUTION',
  CLIDEP TYPE  RSSGTPCLA-CLIDEP
    VALUE 'X',
  GENFLAG TYPE  RSSGTPCLA-GENFLAG
    VALUE 'X',
  SUBC TYPE  RSSGTPCLA-SUBC
    VALUE '1',
  TEMPLATE TYPE  RSSGTPCLA-TEMPLATE
    VALUE ' ',
END   OF _RSSG_C_PCLA,

BEGIN OF _RSSG_C_PDIR,
  UNI_IDC25 TYPE  RSSGTPDIR-UNI_IDC25
    VALUE 'C3IL91J3FDQJFRDFHTFNJSIKF',
  CLIENT TYPE  RSSGTPDIR-CLIENT
    VALUE '800',
  PROGCLASS TYPE  RSSGTPDIR-PROGCLASS
    VALUE 'RW_EXECUTION',
  PROGNAME TYPE  RSSGTPDIR-PROGNAME
    VALUE 'GPC3IL91J3FDQJFRDFHTFNJSIKF800',
  CREUSER TYPE  RSSGTPDIR-CREUSER
    VALUE 'SCHWEINLE',
  CRETSTMP TYPE  RSSGTPDIR-CRETSTMP
    VALUE 19981015152045,
  GENUSER TYPE  RSSGTPDIR-GENUSER
    VALUE 'C5163960',
  GENTSTMP TYPE  RSSGTPDIR-GENTSTMP
    VALUE 20120413060259,
  GENRELEASE TYPE  RSSGTPDIR-GENRELEASE
    VALUE '731',
  GENSTATUS TYPE  RSSGTPDIR-GENSTATUS
    VALUE '00',
  TEMPLATE TYPE  RSSGTPDIR-TEMPLATE
    VALUE ' ',
  UPDUSERTPL TYPE  RSSGTPDIR-UPDUSERTPL
    VALUE ' ',
  UPDDATETPL TYPE  RSSGTPDIR-UPDDATETPL
    VALUE '00000000',
  UPDTIMETPL TYPE  RSSGTPDIR-UPDTIMETPL
    VALUE '000000',
  SUBC TYPE  RSSGTPDIR-SUBC
    VALUE '1',
  WITH_SUBTEMPL TYPE  RSSGTPDIR-WITH_SUBTEMPL
    VALUE ' ',
END   OF _RSSG_C_PDIR.

  MOVE-CORRESPONDING _RSSG_C_PDIR TO E_S_PDIR.
  E_FOUND = 'X'.
ENDFORM.
