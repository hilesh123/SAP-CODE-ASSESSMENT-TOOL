report zfscmbc2 .
include z_fscmbc_cons.
include <cntn01>.
type-pools: slis.

types: begin of outstru.
types: sel.
types: icon(70).
types: idarc like zfscm_idarc.
types: idido like zfscm_idido.
types: idobel like zfscm_idobel.
types: end of outstru.

data gt_outtab   type standard table of outstru.
data gt_fieldcat type slis_t_fieldcat_alv.
data gs_layout   type slis_layout_alv.
data g_action    like sy-ucomm.

parameters p_case type i default 2.

start-of-selection.
  case p_case.
    when 1.
      set titlebar '001'.
    when 2.
      set titlebar '002'.
    when 3.
      set titlebar '003'.
    when 5.
      set titlebar '005'.
    when 6.
      set titlebar '006'.
  endcase.
*  break-point.
  perform get_outtab.
  perform write_list.
*&---------------------------------------------------------------------*
*&      Form  get_outtab
*&---------------------------------------------------------------------*
form get_outtab.
  data ls_outtab like line of gt_outtab.
  data l_icon(70).
  call function 'ICON_CREATE'
       exporting
            name   = 'ICON_ASSIGN'
            info   = 'Beleg zuordnen'
       importing
            result = l_icon
       exceptions
            others = 0.

  if p_case eq 1.
    select a~trxref       as idarc-trxref
           a~credat       as idarc-credat
           a~cretim       as idarc-cretim
           c~docnum       as idido-docnum
           c~credat       as idido-credat
           c~cretim       as idido-cretim
           c~sap_object   as idobel-sap_object
           c~object_id    as idobel-object_id
           c~ar_object    as idobel-ar_object
           into corresponding fields of table gt_outtab
             from zfscm_idarc as a join zfscm_idobel as c
               on a~trxref = c~trxref.

  elseif p_case eq 2.
    select a~trxref       as idarc-trxref
           a~credat       as idarc-credat
           a~cretim       as idarc-cretim
           b~docnum       as idido-docnum
           b~credat       as idido-credat
           b~cretim       as idido-cretim
           c~trxref       as idido-trxref
           into corresponding fields of table gt_outtab
                 from ( zfscm_idarc as a inner join zfscm_idido as b
                        on a~trxref = b~trxref )
                        left outer join zfscm_idobel as c on
                        a~trxref = c~trxref.

    delete gt_outtab where not idido-trxref is initial.

  elseif p_case eq 3.
    select a~trxref       as idarc-trxref
           a~credat       as idarc-credat
           a~cretim       as idarc-cretim
          into corresponding fields of table gt_outtab
          from zfscm_idarc as a
          where     not trxref in ( select trxref from zfscm_idobel )
                and not trxref in ( select trxref from zfscm_idido ).

  elseif p_case eq 5.
    select a~trxref   as idarc-trxref
           a~docnum   as idido-docnum
           a~credat   as idido-credat
           a~cretim   as idido-cretim
           into corresponding fields of table gt_outtab
           from zfscm_idido as a
            where not trxref in ( select trxref from zfscm_idobel )
            and   not trxref in ( select trxref from zfscm_idarc ).

  elseif p_case eq 6.
    select a~trxref       as idarc-trxref
           a~docnum       as idido-docnum
           a~sap_object   as idobel-sap_object
           a~object_id    as idobel-object_id
           a~ar_object    as idobel-ar_object
           a~credat       as idido-credat
           a~cretim       as idido-cretim
           into corresponding fields of table gt_outtab
           from zfscm_idobel as a
            where not trxref in ( select trxref from zfscm_idido )
            and   not trxref in ( select trxref from zfscm_idarc ).

  endif.
  ls_outtab-icon = l_icon.
  modify gt_outtab from ls_outtab
     transporting icon where icon is initial.

endform.                    " get_outtab
*&---------------------------------------------------------------------*
*&      Form  write_list
*&---------------------------------------------------------------------*
form write_list.
  perform build_fieldcat.
  gs_layout-colwidth_optimize = 'X'.
  if p_case ne 1.
    gs_layout-box_fieldname = 'SEL'.
  endif.
  data l_repid like sy-repid.

  l_repid = sy-repid.
  call function 'REUSE_ALV_LIST_DISPLAY'
       exporting
            i_callback_program       = l_repid
            i_callback_pf_status_set = 'SET_STATUS'
            i_callback_user_command  = 'USER_COMMAND'
            is_layout                = gs_layout
            it_fieldcat              = gt_fieldcat
       tables
            t_outtab                 = gt_outtab
       exceptions
            others                   = 0.
endform.                    " write_list
*&---------------------------------------------------------------------*
*&      Form  build_fieldcat
*&---------------------------------------------------------------------*
form build_fieldcat.
  data ls_fc type slis_fieldcat_alv.
  clear gt_fieldcat.

  clear ls_fc.
  ls_fc-fieldname       = 'IDARC-TRXREF'.
  ls_fc-ref_fieldname   = 'TRXREF'.
  if p_case lt 5.
    ls_fc-hotspot         = 'X'.
  endif.
  ls_fc-ref_tabname     = 'ZFSCM_IDARC-TRXREF'.
  ls_fc-seltext_l       = 'BPIDInvoicereferenz'(001).
  ls_fc-ddictxt         = 'L'.
  append ls_fc to gt_fieldcat.

  if p_case lt 5 and p_case gt 1.
    clear ls_fc.
    ls_fc-fieldname       = 'ICON'.
    ls_fc-hotspot         = 'X'.
    ls_fc-icon            = 'X'.
    ls_fc-outputlen       = 2.
    append ls_fc to gt_fieldcat.
  endif.

  if p_case lt 5.
    clear ls_fc.
    ls_fc-fieldname       = 'IDARC-CREDAT'.
    ls_fc-ref_fieldname   = 'CREDAT'.
    ls_fc-ref_tabname     = 'ZFSCM_IDARC-CREDAT'.
    ls_fc-seltext_l       = 'Eingangsdatum'(002).
    ls_fc-ddictxt         = 'L'.
    append ls_fc to gt_fieldcat.

    clear ls_fc.
    ls_fc-fieldname       = 'IDARC-CRETIM'.
    ls_fc-ref_fieldname   = 'CRETIM'.
    ls_fc-ref_tabname     = 'ZFSCM_IDARC-CRETIM'.
    ls_fc-seltext_l       = 'Eingangszeit'(003).
    ls_fc-ddictxt         = 'L'.
    append ls_fc to gt_fieldcat.
  endif.

  if p_case eq 3.
    exit.
  endif.

  clear ls_fc.
  ls_fc-fieldname       = 'IDIDO-DOCNUM'.
  ls_fc-ref_fieldname   = 'DOCNUM'.
  ls_fc-hotspot         = 'X'.
  ls_fc-no_zero         = 'X'.
  ls_fc-ref_tabname     = 'ZFSCM_IDIDO-DOCNUM'.
  ls_fc-seltext_l       = 'IDocNummer'(004).
  ls_fc-ddictxt         = 'L'.
  append ls_fc to gt_fieldcat.

  clear ls_fc.
  ls_fc-fieldname       = 'IDIDO-CREDAT'.
  ls_fc-ref_fieldname   = 'CREDAT'.
  ls_fc-ref_tabname     = 'ZFSCM_IDIDO-CREDAT'.
  ls_fc-seltext_l       = 'Bearbeitungsdatum'(005).
  ls_fc-ddictxt         = 'L'.
  append ls_fc to gt_fieldcat.

  clear ls_fc.
  ls_fc-fieldname       = 'IDIDO-CRETIM'.
  ls_fc-ref_fieldname   = 'CRETIM'.
  ls_fc-ref_tabname     = 'ZFSCM_IDIDO-CRETIM'.
  ls_fc-seltext_l       = 'Bearbeitungszeit'(006).
  ls_fc-ddictxt         = 'L'.
  append ls_fc to gt_fieldcat.

  check p_case eq 1 or p_case eq 6.

  clear ls_fc.
  ls_fc-fieldname       = 'IDOBEL-SAP_OBJECT'.
  ls_fc-ref_fieldname   = 'SAP_OBJECT'.
  ls_fc-ref_tabname     = 'ZFSCM_IDOBEL-SAP_OBJECT'.
  ls_fc-seltext_l       = 'Belegtyp'(007).
  ls_fc-ddictxt         = 'L'.
  append ls_fc to gt_fieldcat.

  clear ls_fc.
  ls_fc-fieldname       = 'IDOBEL-OBJECT_ID'.
  ls_fc-ref_fieldname   = 'OBJECT_ID'.
  ls_fc-ref_tabname     = 'ZFSCM_IIDOBEL-OBJECT_ID'.
  ls_fc-hotspot         = 'X'.
  ls_fc-seltext_l       = 'Belegnummer'(008).
  ls_fc-ddictxt         = 'L'.
  append ls_fc to gt_fieldcat.

  clear ls_fc.
  ls_fc-fieldname       = 'IDOBEL-AR_OBJECT'.
  ls_fc-ref_fieldname   = 'AR_OBJECT'.
  ls_fc-ref_tabname     = 'IDOBEL-AR_OBJECT'.
  ls_fc-seltext_l       = 'Dokumentart'(009).
  ls_fc-ddictxt         = 'L'.
  append ls_fc to gt_fieldcat.

endform.                    " build_fieldcat


*---------------------------------------------------------------------*
*       FORM user_command                                             *
*---------------------------------------------------------------------*
form user_command using r_ucomm like sy-ucomm
                        rs_selfield type slis_selfield.

  data ls_outtab like line of gt_outtab.
  data ls_idarc  like zfscm_idarc.
  data ls_idobel like zfscm_idobel.
  data l_docnum  type edi_docnum.
  data l_sortfield like zfscm_pdf-srtfd.

  case r_ucomm.
*- pick
    when '&IC1'.
      case rs_selfield-fieldname.
        when 'IDARC-TRXREF'.
          read table gt_outtab into ls_outtab
           index rs_selfield-tabindex.
          ls_idarc = ls_outtab-idarc.
          perform display_pdf using ls_idarc.
        when 'IDIDO-DOCNUM'.
          l_docnum = rs_selfield-value.
          call function 'BAPI_IDOCAPPL_DISPLAY'
               exporting
                    idocnumber = l_docnum.
        when 'IDOBEL-OBJECT_ID'.
          read table gt_outtab into ls_outtab
           index rs_selfield-tabindex.
          ls_idobel = ls_outtab-idobel.
          perform display_bel using ls_idobel.
        when 'ICON'.
          read table gt_outtab into ls_outtab
          index rs_selfield-tabindex.
          perform assign_doc using ls_outtab.
          if ls_outtab-idido-docnum is initial.
            delete gt_outtab index rs_selfield-tabindex.
            rs_selfield-refresh = 'X'.
          endif.
      endcase.
    when 'DELE'.
      loop at gt_outtab into ls_outtab where sel = 'X'.
        delete from zfscm_idarc
          where trxref = ls_outtab-idarc-trxref.
        delete from zfscm_idido
          where trxref = ls_outtab-idarc-trxref.
        delete from zfscm_idobel
          where trxref = ls_outtab-idarc-trxref.
        l_sortfield = ls_outtab-idarc-trxref.
        delete from database zfscm_pdf(db) id l_sortfield.
        delete gt_outtab.
      endloop.
      rs_selfield-refresh = 'X'.
*    when 'SEAR'.
*      loop at gt_outtab into ls_outtab where sel = 'X'.
*        perform assign_doc using ls_outtab.
*        if ls_outtab-idido-docnum is initial.
*          delete gt_outtab.
*          rs_selfield-refresh = 'X'.
*        endif.
*      endloop.
    when 'EREF'.
      perform get_outtab.
      rs_selfield-refresh = 'X'.
  endcase.
endform.
*&---------------------------------------------------------------------*
*&      Form  display_pdf
*&---------------------------------------------------------------------*
form display_pdf using    ps_idarc like zfscm_idarc.
  data l_sortfield     like soc3-srtfd.
  data lt_pdfdata_char type standard table of docs.
  data l_len           like sapb-length.
  data l_filename      like rlgrap-filename.
  data ll_filename      type char20.
  data l_command       like rlgrap-filename.
  data l_rcode         type i.
  DATA l_fname TYPE STRING.


  l_sortfield = ps_idarc-trxref.
  import pdf to lt_pdfdata_char
         len to l_len
   from database zfscm_pdf(db) id l_sortfield.

  if sy-subrc ne 0.
    exit.
  endif.
  concatenate ps_idarc-trxref+21(8) '.pdf' into l_command.
  l_fname = l_command.
  CALL METHOD cl_gui_frontend_services=>gui_download
         EXPORTING
           filename = l_fname
           filetype = 'BIN'
         CHANGING
           data_tab = lt_pdfdata_char[]
         EXCEPTIONS
           others = 8.

*  call function 'WS_DOWNLOAD'
*       exporting
*            bin_filesize            = l_len
*            filename                = l_command
*            filetype                = 'BIN'
*       tables
*            data_tab                = lt_pdfdata_char
*       exceptions
*            file_open_error         = 1
*            file_write_error        = 2
*            invalid_filesize        = 3
*            invalid_type            = 4
*            no_batch                = 5
*            unknown_error           = 6
*            invalid_table_width     = 7
*            gui_refuse_filetransfer = 8
*            customer_error          = 9
*            others                  = 10.
  if sy-subrc <> 0.
    exit.
  endif.

  call function 'WS_EXECUTE'
       exporting
            inform             = ' '
            stat               = ' '
            document           = 'X'
            program            = l_command
            exec_rc            = 'X'
       exceptions
            frontend_error     = 1
            no_batch           = 2
            prog_not_found     = 3
            illegal_option     = 4
            gui_refuse_execute = 5
            others             = 6.
  if sy-subrc <> 0.
    exit.
  endif.
endform.                    " display_pdf
*---------------------------------------------------------------------*
*       FORM set_status                                               *
*---------------------------------------------------------------------*
form set_status using rt_extab type slis_t_extab.
  if p_case eq 1.
    append 'DELE' to rt_extab.
  endif.
  set pf-status 'ZTANDARD' excluding rt_extab.
endform.
*&---------------------------------------------------------------------*
*&      Form  assign_doc
*&---------------------------------------------------------------------*
form assign_doc using    ps_outtab type outstru.

  data l_objid  like swotobjid.
  data l_return like swotreturn.
  data l_answer.
  data l_value like toaom-ar_object.
  call function 'SWO_DIALOG_OBJECT_VAL_REQUEST'
       importing
            objid  = l_objid
            return = l_return.

  if l_return-code eq 0.
    call function 'POPUP_TO_GET_VALUE'
         exporting
              fieldname           = 'AR_OBJECT'
              tabname             = 'TOAOM'
              titel               = ps_outtab-idarc-trxref
              valuein             = 'ZFSCMPDF'
         importing
              answer              = l_answer
              valueout            = l_value
         exceptions
              fieldname_not_found = 1
              others              = 2.
    if sy-subrc <> 0.
      exit.
    endif.
    if l_answer ne 'C'.
      call function 'Z_FSCM_APPEND_CONN_TO_QUEUE'
           exporting
                docnum     = ps_outtab-idido-docnum
                bpidtrxref = ps_outtab-idarc-trxref
                objtype    = l_objid-objtype
                objkey     = l_objid-objkey
                ar_object  = l_value
           exceptions
                db_error   = 1
                others     = 2.
      if sy-subrc <> 0.
      else.
        delete from zfscm_idido where trxref = ps_outtab-idarc-trxref.
        clear ps_outtab-idido-docnum.
      endif.
    endif.
  endif.

endform.                    " assign_doc
*&---------------------------------------------------------------------*
*&      Form  display_bel
*&---------------------------------------------------------------------*
form display_bel using    ps_idobel like zfscm_idobel.

  data lo_bel type swc_object.
  swc_container lt_cont.

  swc_create_object lo_bel ps_idobel-sap_object ps_idobel-object_id.
  swc_call_method  lo_bel space lt_cont.

endform.                    " display_bel
