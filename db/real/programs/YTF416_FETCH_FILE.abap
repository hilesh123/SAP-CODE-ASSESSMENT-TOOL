*&---------------------------------------------------------------------*
*& Report  YTF416_FETCH_FILE                                           *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YTF416_FETCH_FILE             .

TABLES:
    sscrfields.

** Selection Screen
PARAMETERS:
    rfcdest       LIKE rfcdes-rfcdest MEMORY ID rfc
                                      LOWER CASE,
    p_trkorr      LIKE e071-trkorr,    " LOWER CASE,

    p_remdir      LIKE stpa-file VISIBLE LENGTH 50 LOWER CASE,
    p_locdir      LIKE stpa-file VISIBLE LENGTH 50 LOWER CASE.

SELECTION-SCREEN FUNCTION KEY 1.
SELECTION-SCREEN FUNCTION KEY 2.


** Global Data Definitions
DATA:
    data_file          LIKE  epsf-epsfilnam,
    cofile             LIKE  epsf-epsfilnam,
    ado_file           LIKE  epsf-epsfilnam,

    remote_data_dir    LIKE  epsf-epsdirnam,
    remote_cofiles_dir LIKE  epsf-epsdirnam,

    local_data_dir     LIKE  epsf-epsdirnam,
    local_cofiles_dir  LIKE  epsf-epsdirnam,
    separator_local    VALUE '\',
    separator_remote   VALUE '\',

    protocol LIKE sprot_u OCCURS 0 WITH HEADER LINE.



*----------------------------------------------------------------------*
*  INITIALIZATION                                                      *
*----------------------------------------------------------------------*
INITIALIZATION.

  sscrfields-functxt_01 = 'RFC-Verbindung einrichten'(rfc).
  sscrfields-functxt_02 = 'TMS aufrufen'(tms).



*----------------------------------------------------------------------*
*  AT SELECTION-SCREEN OUTPUT                                          *
*----------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.

  GET PARAMETER ID 'RFC' FIELD rfcdest.

  CALL FUNCTION 'TRINT_FI_GET_DIRECTORY_NAMES'
       IMPORTING
            ev_trans_dir         = p_locdir
       EXCEPTIONS
            get_dir_trans_failed = 1
            build_path_failed    = 2
            OTHERS               = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


*----------------------------------------------------------------------*
*  AT SELECTION-SCREEN                                                 *
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.

  CASE sscrfields-ucomm.
    WHEN 'FC01'.
      CALL TRANSACTION 'SM59'.
      CLEAR sscrfields-ucomm.
    WHEN 'FC02'.
      CALL TRANSACTION 'STMS'.
      CLEAR sscrfields-ucomm.
  ENDCASE.

  IF p_remdir CA '/'.
    separator_remote = '/'.
  ELSE.
    separator_remote = '\'.
  ENDIF.

  IF p_locdir CA '/'.
    separator_local = '/'.
  ELSE.
    separator_local = '\'.
  ENDIF.

*----------------------------------------------------------------------*
* START-OF-SELECTION                                                   *
*----------------------------------------------------------------------*
START-OF-SELECTION.

  PERFORM initialize_protocol.

** Build names of files
  CONCATENATE 'R'
              p_trkorr+4(6)
              '.'
              p_trkorr(3)
      INTO data_file.

  CONCATENATE 'D'
              p_trkorr+4(6)
              '.'
              p_trkorr(3)
      INTO ado_file.

  CONCATENATE 'K'
              p_trkorr+4(6)
              '.'
              p_trkorr(3)
      INTO cofile.


** Build names of directories
  CONCATENATE p_remdir
              separator_remote
              'data'
      INTO remote_data_dir.

  CONCATENATE p_remdir
              separator_remote
              'cofiles'
      INTO remote_cofiles_dir.

  CONCATENATE p_locdir
              separator_local
              'data'
      INTO local_data_dir.

  CONCATENATE p_locdir
              separator_local
              'cofiles'
      INTO local_cofiles_dir.


** Transfer Data file
  protocol-ag = 'YTF416'.
  protocol-msgnr = '002'.
  APPEND protocol.

  CALL FUNCTION 'EPS_FTP_GET'
       EXPORTING
            rfc_destination  = rfcdest
            remote_file      = data_file
            remote_directory = remote_data_dir
            local_file       = data_file
            local_directory  = local_data_dir
            overwrite_mode   = 'F'
       EXCEPTIONS
            OTHERS           = 12.
  IF sy-subrc <> 0.
    protocol-ag       = sy-msgid.
    protocol-msgnr    = sy-msgno.
    protocol-var1     = sy-msgv1.
    protocol-var2     = sy-msgv2.
    protocol-var3     = sy-msgv3.
    protocol-var4     = sy-msgv4.
    APPEND protocol.
  else.
    protocol-ag       = 'YTF416'.
    protocol-msgnr    = '003'.
    protocol-var1     = data_file.
    APPEND protocol.
  ENDIF.

** Transfer ADO file if exists
  protocol-ag         = 'YTF416'.
  protocol-msgnr      = '004'.
  APPEND protocol.

  CALL FUNCTION 'EPS_FTP_GET'
       EXPORTING
            rfc_destination  = rfcdest
            remote_file      = ado_file
            remote_directory = remote_data_dir
            local_file       = ado_file
            local_directory  = local_data_dir
            overwrite_mode   = 'F'
       EXCEPTIONS
            OTHERS           = 12.
  IF sy-subrc <> 0.
    protocol-ag       = sy-msgid.
    protocol-msgnr    = sy-msgno.
    protocol-var1     = sy-msgv1.
    protocol-var2     = sy-msgv2.
    protocol-var3     = sy-msgv3.
    protocol-var4     = sy-msgv4.
    APPEND protocol.
  else.
    protocol-ag       = 'YTF416'.
    protocol-msgnr    = '005'.
    protocol-var1     = ado_file.
    APPEND protocol.
  ENDIF.

** Transfer cofile
  protocol-ag         = 'YTF416'.
  protocol-msgnr      = '006'.
  APPEND protocol.

  CALL FUNCTION 'EPS_FTP_GET'
       EXPORTING
            rfc_destination  = rfcdest
            remote_file      = cofile
            remote_directory = remote_cofiles_dir
            local_file       = cofile
            local_directory  = local_cofiles_dir
            overwrite_mode   = 'F'
       EXCEPTIONS
            OTHERS           = 12.
  IF sy-subrc <> 0.
    protocol-ag       = sy-msgid.
    protocol-msgnr    = sy-msgno.
    protocol-var1     = sy-msgv1.
    protocol-var2     = sy-msgv2.
    protocol-var3     = sy-msgv3.
    protocol-var4     = sy-msgv4.
    APPEND protocol.
  else.
    protocol-ag       = 'YTF416'.
    protocol-msgnr    = '007'.
    protocol-var1     = cofile.
    APPEND protocol.
  ENDIF.

*&---------------------------------------------------------------------*
*&   Event END-OF-SELECTION
*&---------------------------------------------------------------------*
END-OF-SELECTION.

  CALL FUNCTION 'TR_APPEND_LOG'
       TABLES
            xmsg = protocol.

  CALL FUNCTION 'TR_FLUSH_LOG'
            .



*&---------------------------------------------------------------------*
*&      Form  INITIALIZE_PROTOCOL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM initialize_protocol.

  protocol-level = 1.
  protocol-severity = 'S'.
  protocol-langu = sy-langu.
  protocol-ag = 'YTF416'.
  protocol-msgnr = '001'.
  protocol-newobj = space.
  protocol-var1 = p_trkorr.
  APPEND protocol.

ENDFORM.                               " INITIALIZE_PROTOCOL

