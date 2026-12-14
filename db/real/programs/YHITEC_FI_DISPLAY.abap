*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

**&---------------------------------------------------------------------
*
**& Report  CACS_FI_DISPLAY
*
**&
*
**&---------------------------------------------------------------------
*
**&
*
**&
*
**&---------------------------------------------------------------------
*
*
REPORT  cacs_fi_display          .
*TYPE-POOLS rkd.
*DATA: l_sen       LIKE rstirec,
*      l_nam       TYPE rkd_s_ronam,
*      lt_dfies    LIKE dfies      OCCURS 0 WITH HEADER LINE,
*      lt_fieldr   LIKE rstifields OCCURS 0 WITH HEADER LINE,
*      lt_selr     LIKE rstisel    OCCURS 0 WITH HEADER LINE,
*      l_pay_ref_id LIKE YHITEC_dochd-pay_ref_id,
*      l_doc_id    TYPE cacsdocid,
*      l_post_year TYPE cacspstyear.
*
******************** I N I T I A L I Z A T I O N
************************
*INITIALIZATION.
** Get current aspect
*  CALL FUNCTION 'RSTI_APPL_STACK_POP'
*       IMPORTING
*            i_sen                      = l_sen
*       EXCEPTIONS
*            appl_stack_not_initialized = 1.
*  IF sy-subrc <> 0.
*    MESSAGE a108(cacsis).
**    Rufen Sie diesen Report nur  ber die Bericht/Bericht-Schnittstelle
*  ENDIF.
*
******************* S T A R T   O F   S E L E C T I O N
*****************
*START-OF-SELECTION.
*  l_nam = l_sen-ronam.                 "#EC DOM_EQUAL
** Get structure of current aspect
*  CALL FUNCTION 'DDIF_FIELDINFO_GET'
*       EXPORTING
*            tabname   = l_nam-tabname
*       TABLES
*            dfies_tab = lt_dfies.
** Prepare lt_fieldr
*  LOOP AT lt_dfies.
*    CLEAR lt_fieldr.
*    lt_fieldr-rfield   = lt_dfies-fieldname.
*    lt_fieldr-rollname = lt_dfies-rollname.
*    lt_fieldr-domname  = lt_dfies-domname.
*    APPEND lt_fieldr.
*  ENDLOOP.
*  CALL FUNCTION 'RSTI_SELECTION_IMPORT'
*       TABLES
*            it_sel            = lt_selr
*            it_fields         = lt_fieldr
*       EXCEPTIONS
*            no_selection_data = 1
*            OTHERS            = 2.
*  IF sy-subrc <> 0.
*    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*  ENDIF.
** check doc_id and post_year are selected
*  PERFORM check_selected TABLES   lt_selr
*                         USING    'SETTLE_DOC_ID'
*                         CHANGING l_doc_id.
*  PERFORM check_selected TABLES   lt_selr
*                         USING    'SETTLE_POST_YEAR'
*                         CHANGING l_post_year.
** now it's sure that 1 document is selected -> read HEADER
*  SELECT SINGLE pay_ref_id INTO l_pay_ref_id
*  FROM YHITEC_dochd
*  WHERE doc_id = l_doc_id AND post_year = l_post_year.
*  IF sy-subrc <> 0.
*    MESSAGE e112(cacsis).
**   Der ausgew hlte Beleg hat keine Kopfdaten!
*  ELSEIF l_pay_ref_id IS INITIAL.
*    MESSAGE e119(cacsis) WITH l_post_year l_doc_id.
**   Kein FI-Beleg zu Provisionsbeleg &/& vorhanden!
*  ENDIF.
*  CALL FUNCTION 'YHITEC_TRANSFER_FI_DISPLAY'  "#EC DOM_EQUAL
*       EXPORTING
*            i_docid   = l_pay_ref_id
*            i_pstyear = l_post_year
*       EXCEPTIONS
*            not_found = 1
*            OTHERS    = 2.
*  IF sy-subrc <> 0.
*    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*  ENDIF.
*
****************** F O R M   R O U T I N E S
****************************
*FORM rsti_selection_exit TABLES it_fieldrm
*                         USING flg_own_logic. "#EC CALLED
*  flg_own_logic = 'X'.
*ENDFORM.
*
*
*INCLUDE YHITEC_fi_display_u01.
