*&---------------------------------------------------------------------*
*& Report  ZFLE_ETIQ_PROD
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zfle_etiq_prod.

TABLES: nast, tnapr, itcpo, vepo, vekp.

DATA: retcode   LIKE sy-subrc,         "Returncode
      xscreen(1) TYPE c.

DATA: s_vekp LIKE vekp,
      s_vepo LIKE vepo,
      v_status TYPE vekp-status,
      v_mtart TYPE mara-mtart,
      v_stock(1),
      v_qualite TYPE zsd_qualt-vtext,
      v_couleur TYPE zsd_coult-vtext,
      v_objkey TYPE hures-objkey,
      v_objitm TYPE hures-objitm,
      v_bstkd TYPE vbkd-bstkd,
      v_long TYPE ehswae_eaintam,
      v_larg TYPE ehswae_eaintam,
      v_largmm TYPE ehswae_eaintam,
      v_poids TYPE ehswae_eaintam,
      v_length TYPE ehswae_eaintam,
      v_weight TYPE ehswae_eaintam,
      v_width TYPE ehswae_eaintam,
      v_object TYPE ausp-objek,
      t_outclass TYPE sclass OCCURS 0 WITH HEADER LINE,
      t_outobject_qualite TYPE clobjdat OCCURS 0 WITH HEADER LINE,
      t_outobject_couleur TYPE clobjdat OCCURS 0 WITH HEADER LINE,
      t_outobject_laize TYPE clobjdat OCCURS 0 WITH HEADER LINE,
      t_outobject_bain TYPE clobjdat OCCURS 0 WITH HEADER LINE,
      t_outobject_choix TYPE clobjdat OCCURS 0 WITH HEADER LINE.


*&---------------------------------------------------------------------*
*&      Form  ENTRY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->RETURN_CODE  text
*      -->US_SCREEN    text
*----------------------------------------------------------------------*
FORM entry USING return_code TYPE i
                 us_screen TYPE c.

  CLEAR retcode.
  xscreen = us_screen.
  PERFORM processing.
  IF retcode NE 0.
    return_code = 1.
  ELSE.
    return_code = 0.
  ENDIF.

ENDFORM.                    "ENTRY

*---------------------------------------------------------------------*
*       FORM PROCESSING                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM processing.

  PERFORM get_data.
  CHECK retcode = 0.

  nast-anzal = 2.

  DO nast-anzal TIMES.

    PERFORM item_print.
    CHECK retcode = 0.

  ENDDO.

ENDFORM.                    "PROCESSING


*&---------------------------------------------------------------------*
*&      Form  get_data
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .

  SELECT SINGLE * FROM vekp INTO s_vekp WHERE venum = nast-objky.

  SELECT SINGLE * FROM vepo INTO s_vepo WHERE venum = nast-objky.

*Recherche de Z_QUALITE----------------------------------------------------------

  CONCATENATE s_vepo-matnr s_vepo-charg INTO v_object.

  CALL FUNCTION 'CLAF_CLASSIFICATION_OF_OBJECTS'
      EXPORTING
    class                      = 'Z_TISSU'
*   CLASSTEXT                  = 'X'
    classtype                  = '001'
*   CLINT                      = 0
*    FEATURES                  = 'X'
*   LANGUAGE                   = SY-LANGU
    object                     = v_object
    objecttable                = 'MARA'
*   KEY_DATE                   = SY-DATUM
*   INITIAL_CHARACT            = 'X'
*   NO_VALUE_DESCRIPT          =
*   CHANGE_SERVICE_CLF         = 'X'
*   INHERITED_CHAR             = ' '
*   CHANGE_NUMBER              = ' '
    TABLES
     t_class                   = t_outclass
     t_objectdata              = t_outobject_qualite
*   I_SEL_CHARACTERISTIC       =
*   T_NO_AUTH_CHARACT          =
    EXCEPTIONS
     no_classification         = 1
     no_classtypes             = 2
     invalid_class_type        = 3
     OTHERS                    = 4
              .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  READ TABLE t_outobject_qualite WITH KEY atnam = 'Z_QUALITE'.

  IF sy-subrc = 0.
  ENDIF.

  SELECT SINGLE vtext FROM zsd_qualt INTO v_qualite WHERE spras = nast-spras AND
                                                          zz_qual = t_outobject_qualite-ausp1.

*Recherche de Z_COULEUR------------------------------------------------------------------------

  CALL FUNCTION 'CLAF_CLASSIFICATION_OF_OBJECTS'
        EXPORTING
    class                      = 'Z_TISSU'
*   CLASSTEXT                  = 'X'
      classtype                = '001'
*   CLINT                      = 0
*    FEATURES                  = 'X'
*   LANGUAGE                   = SY-LANGU
      object                   = v_object
      objecttable              = 'MARA'
*   KEY_DATE                   = SY-DATUM
*   INITIAL_CHARACT            = 'X'
*   NO_VALUE_DESCRIPT          =
*   CHANGE_SERVICE_CLF         = 'X'
*   INHERITED_CHAR             = ' '
*   CHANGE_NUMBER              = ' '
      TABLES
       t_class                 = t_outclass
       t_objectdata            = t_outobject_couleur
*   I_SEL_CHARACTERISTIC       =
*   T_NO_AUTH_CHARACT          =
      EXCEPTIONS
       no_classification       = 1
       no_classtypes           = 2
       invalid_class_type      = 3
       OTHERS                  = 4
                .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  READ TABLE t_outobject_couleur WITH KEY atnam = 'Z_COULEUR'.

  IF sy-subrc = 0.
  ENDIF.

  SELECT SINGLE vtext FROM zsd_coult INTO v_couleur WHERE spras = nast-spras AND
                                                          zz_coul = t_outobject_couleur-ausp1.

*Recherche de Z_LAIZE_REELLE--------------------------------------------------------------------

  CALL FUNCTION 'CLAF_CLASSIFICATION_OF_OBJECTS'
          EXPORTING
        class                    = 'Z_TISSU'
*   CLASSTEXT                  = 'X'
        classtype                = '023'
*   CLINT                      = 0
*    FEATURES                  = 'X'
*   LANGUAGE                   = SY-LANGU
        object                   = v_object
        objecttable              = 'MARA'
*   KEY_DATE                   = SY-DATUM
*   INITIAL_CHARACT            = 'X'
*   NO_VALUE_DESCRIPT          =
*   CHANGE_SERVICE_CLF         = 'X'
*   INHERITED_CHAR             = ' '
*   CHANGE_NUMBER              = ' '
        TABLES
         t_class                 = t_outclass
         t_objectdata            = t_outobject_laize
*   I_SEL_CHARACTERISTIC       =
*   T_NO_AUTH_CHARACT          =
        EXCEPTIONS
         no_classification       = 1
         no_classtypes           = 2
         invalid_class_type      = 3
         OTHERS                  = 4
                  .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  READ TABLE t_outobject_laize WITH KEY atnam = 'Z_LAIZE'.

  IF sy-subrc = 0.
  ENDIF.

*Recherche de Z_NUM_BAIN----------------------------------------------------------

  CALL FUNCTION 'CLAF_CLASSIFICATION_OF_OBJECTS'
          EXPORTING
      class                      = 'Z_TISSU'
*   CLASSTEXT                  = 'X'
        classtype                = '023'
*   CLINT                      = 0
*    FEATURES                  = 'X'
*   LANGUAGE                   = SY-LANGU
        object                   = v_object
        objecttable              = 'MARA'
*   KEY_DATE                   = SY-DATUM
*   INITIAL_CHARACT            = 'X'
*   NO_VALUE_DESCRIPT          =
*   CHANGE_SERVICE_CLF         = 'X'
*   INHERITED_CHAR             = ' '
*   CHANGE_NUMBER              = ' '
        TABLES
         t_class                 = t_outclass
         t_objectdata            = t_outobject_bain
*   I_SEL_CHARACTERISTIC       =
*   T_NO_AUTH_CHARACT          =
        EXCEPTIONS
         no_classification       = 1
         no_classtypes           = 2
         invalid_class_type      = 3
         OTHERS                  = 4
                  .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  READ TABLE t_outobject_bain WITH KEY atnam = 'Z_NUM_BAIN'.

  IF sy-subrc = 0.
  ENDIF.

*Recherche de Z_CHOIX----------------------------------------------------------

  CALL FUNCTION 'CLAF_CLASSIFICATION_OF_OBJECTS'
          EXPORTING
      class                      = 'Z_TISSU'
*   CLASSTEXT                  = 'X'
        classtype                = '023'
*   CLINT                      = 0
*    FEATURES                  = 'X'
*   LANGUAGE                   = SY-LANGU
        object                   = v_object
        objecttable              = 'MARA'
*   KEY_DATE                   = SY-DATUM
*   INITIAL_CHARACT            = 'X'
*   NO_VALUE_DESCRIPT          =
*   CHANGE_SERVICE_CLF         = 'X'
*   INHERITED_CHAR             = ' '
*   CHANGE_NUMBER              = ' '
        TABLES
         t_class                 = t_outclass
         t_objectdata            = t_outobject_choix
*   I_SEL_CHARACTERISTIC       =
*   T_NO_AUTH_CHARACT          =
        EXCEPTIONS
         no_classification       = 1
         no_classtypes           = 2
         invalid_class_type      = 3
         OTHERS                  = 4
                  .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  READ TABLE t_outobject_choix WITH KEY atnam = 'Z_CHOIX'.

  IF sy-subrc = 0.
  ENDIF.

*A faire :
*         partie R12 (libell    prendre en compte) quand j'aurai la valeur de Z_CHOIX.


*Conversion des unit s--------------------------------------------------------------------

*Conversion longueur en Yard YD.

  v_length = s_vepo-vemng.

  CALL FUNCTION 'EHSWA_490_UNIT_CONVERSION'
    EXPORTING
      i_unit_source           = 'M'
      i_unit_target           = 'YD'
      i_quantity_source       = v_length
    IMPORTING
      e_quantity_target       = v_long
    EXCEPTIONS
      parameter_error         = 1
      err_conversion_global   = 2
      err_conversion_material = 3
      OTHERS                  = 4.

*Conversion largeur en mm.

  v_width = t_outobject_laize-ausp1.

  CALL FUNCTION 'EHSWA_490_UNIT_CONVERSION'
    EXPORTING
      i_unit_source           = 'M'
      i_unit_target           = 'MM'
      i_quantity_source       = v_width
    IMPORTING
      e_quantity_target       = v_largmm
    EXCEPTIONS
      parameter_error         = 1
      err_conversion_global   = 2
      err_conversion_material = 3
      OTHERS                  = 4.

*Conversion largeur en Inch PE.

  CALL FUNCTION 'EHSWA_490_UNIT_CONVERSION'
    EXPORTING
      i_unit_source           = 'M'
      i_unit_target           = 'PE'
      i_quantity_source       = v_width
    IMPORTING
      e_quantity_target       = v_larg
    EXCEPTIONS
      parameter_error         = 1
      err_conversion_global   = 2
      err_conversion_material = 3
      OTHERS                  = 4.

*Conversion poids en LBS LB.

  v_weight = s_vekp-brgew.

  CALL FUNCTION 'EHSWA_490_UNIT_CONVERSION'
    EXPORTING
      i_unit_source           = s_vekp-gewei
      i_unit_target           = 'LB'
      i_quantity_source       = v_weight
    IMPORTING
      e_quantity_target       = v_poids
    EXCEPTIONS
      parameter_error         = 1
      err_conversion_global   = 2
      err_conversion_material = 3
      OTHERS                  = 4.

*Information stockage----------------------------------------------------------------------

  SELECT SINGLE mtart FROM mara INTO v_mtart WHERE matnr = s_vepo-matnr.

  IF v_mtart NE 'ZAF0'.

    IF s_vepo-sobkz = 'E'.
      v_stock = 'C'.
    ELSE.
      v_stock = 'S'.
    ENDIF.

  ELSEIF v_mtart = 'ZAF0'.

    SELECT SINGLE objkey objitm FROM hures INTO (v_objkey,v_objitm) WHERE venum = nast-objky.

    SELECT SINGLE bstkd FROM vbkd INTO v_bstkd WHERE vbeln = v_objkey AND
                                                     posnr = v_objitm.

    IF NOT v_bstkd IS INITIAL.
      v_stock = 'C'.
    ELSE.
      v_stock = 'S'.
    ENDIF.

  ENDIF.

ENDFORM.                    " get_data


*&---------------------------------------------------------------------*
*&      Form  item_print
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM item_print .

  DATA: g_fm_name             TYPE rs38l_fnam.
  DATA: gs_output_options     TYPE ssfcompop.
  DATA: gs_control_parameters TYPE ssfctrlop.

* D termination du module fonction d'appel du formulaire ETIQUETTE_DETAILS_UM
  CLEAR g_fm_name.
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname                 = tnapr-sform
*     VARIANT                  = ' '
*     DIRECT_CALL              = ' '
    IMPORTING
      fm_name                  = g_fm_name
    EXCEPTIONS
      no_form                  = 1
      no_function_module       = 2
      OTHERS                   = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

* Nouvel ordre spool (param tre d'impression)
  gs_output_options-tdnewid = 'X'.

* Ordre spool termin
  gs_output_options-tdfinal = 'X'.

* No dialog
  gs_control_parameters-no_dialog = 'X'.

* Appel du formulaire SMARTFORMS d'impression ETIQUETTE_DETAILS_UM
  CALL FUNCTION g_fm_name
    EXPORTING
*     ARCHIVE_INDEX              =
*     ARCHIVE_INDEX_TAB          =
*     ARCHIVE_PARAMETERS         =
      control_parameters         = gs_control_parameters
*     MAIL_APPL_OBJ              =
*     MAIL_RECIPIENT             =
*     MAIL_SENDER                =
      output_options             = gs_output_options
      user_settings              = 'X'
*{Donn es sp cifiques
      z_um                       = s_vekp-exidv
      z_lot                      = s_vepo-charg
      z_long                     = s_vepo-vemng
      z_poids                    = s_vekp-brgew
      z_length                   = v_long
      z_larg                     = v_largmm
      z_width                    = v_larg
      z_weight                   = v_poids
      z_qualite                  = t_outobject_qualite-ausp1
      z_des_qualite              = v_qualite
      z_couleur                  = t_outobject_couleur-ausp1
      z_des_couleur              = v_couleur
      z_laize                    = t_outobject_laize-ausp1
      z_bain                     = t_outobject_bain-ausp1
      z_choix                    = t_outobject_choix-ausp1
      z_date                     = s_vekp-erdat
      z_heure                    = s_vekp-eruhr
      z_stock                    = v_stock
      z_matnr                    = s_vepo-matnr
      Z_VEMNG                    = s_vepo-VEMNG
      z_ALTME                    = s_vepo-VEMEH

*}Donn es sp cifiques
*   IMPORTING
*     DOCUMENT_OUTPUT_INFO       =
*     JOB_OUTPUT_INFO            =
*     JOB_OUTPUT_OPTIONS         =
*    TABLES
   EXCEPTIONS
     formatting_error           = 1
     internal_error             = 2
     send_error                 = 3
     user_canceled              = 4
     OTHERS                     = 5.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    retcode = sy-subrc.
  ENDIF.

ENDFORM.                    "item_print
