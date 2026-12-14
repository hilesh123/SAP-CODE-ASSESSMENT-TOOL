*&---------------------------------------------------------------------*
*& Report  ZCONN                                                       *
*& Created by Simon Grunder / 04.06.2002                               *
*&---------------------------------------------------------------------*
*& Source coding from Walldorf, Cookbook for FSCM-BC                   *
*&                                                                     *
*&---------------------------------------------------------------------*

report zconn .

*- BOR macros
include <cntn01>.

*- constants
constants: c_url_nam  type so_obj_nam value 'URLCONS',
           c_note_nam type so_obj_nam value 'NOTECONS',
           c_sokey(5) type c          value '&KEY&',
           c_inbeleg  like relroles-roletype value 'INBELEG',
           c_qual_url(3) type c       value 'ZZZ',
           c_qual_trx(3) type c       value '001',
           c_message     like borident-objtype value 'MESSAGE',
           c_idoc        like borident-objtype value 'IDOC',
           c_inb_obj     like sww_contob-element value 'INBOUND_OBJECT'.


*- global variables
tables: edidc, sww_contob.
swc_container lt_cont.

data: lt_docnum     type table of edi_docnum,
      l_docnum      type edi_docnum,
      l_url         type so_url,
      l_trxref      type char50,
      ls_borident   like borident,
      ls_msg_bor    like borident,
      l_rc          type sy-subrc,
      l_note        like breltyp-reltype,
      l_url_exist   type c,
      l_note_exist  type c.

data p_rel46 type c.

ranges: r_data    for edidc-credat.

*- selection screen
selection-screen begin of block sele
   with frame title text-020." 'Selektionskriterien'(020).
   selection-screen begin of line.
    parameters: p_days(3) type n.
    selection-screen comment (70)
                     text-022 "'IDocs wurden heute oder vor h chstens'
                              " xxx Tagen angelegt
                     for field p_days.
  selection-screen end of line.
  selection-screen skip.
  selection-screen begin of block sel2
     with frame title text-027." 'Zusatzselektionskriterien'(027).

  selection-screen begin of line.
    selection-screen comment (20)
                     text-021 "'IDocNummern'
                     for field s_docnum.
    select-options:  s_docnum  for edidc-docnum.
  selection-screen end of line.
  selection-screen begin of line.
    selection-screen comment (23)
                     text-023 "'IDoc Nachrichtentyp'
                     for field p_mestyp.

    parameters: p_mestyp like edidc-mestyp default 'INVOIC'.
  selection-screen end of line.
  selection-screen end of block sel2.
selection-screen end of block sele.

selection-screen begin of block cond
   with frame title text-024." 'Ausf hrung'(020).
  selection-screen begin of line.
    parameters: p_check as checkbox.
    selection-screen comment (60)
                     text-025 "'Verkn pfung nur anlegen, falls noch'
                              " nicht vorhanden
                     for field p_check.
  selection-screen end of line.
*  selection-screen begin of line.
*    parameters: p_rel46 as checkbox default 'X'.
*    selection-screen comment (70)
*                     text-026 "'IDoc und Eingangsbeleg sind auf
*                              "<=4.5-Art verkn pft'
*                     for field p_rel46.
*  selection-screen end of line.

selection-screen end of block cond.


*- start
start-of-selection.
  if sy-saprl(2) >='46'.
    p_rel46 = 'X'.
  endif.

  r_data-low    = sy-datum - p_days.
  r_data-high   = sy-datum.
  r_data-option = 'BT'.
  r_data-sign   = 'I'.
  append r_data.

  select docnum from edidc into table lt_docnum
                           where credat in r_data     and
                                 docnum in s_docnum   and
                                 mestyp eq p_mestyp   and
                                 direct eq '2'.
  write:/ 'Anzahl gefundene IDocs:'(017), sy-dbcnt.


  loop at lt_docnum into l_docnum.
    format intensified on.
    write:/ l_docnum.
    format intensified off.
*- get the invoice
    if not p_rel46 is initial.
      perform get_linked_invoice_46 using l_docnum ls_borident l_rc.
    else.
      perform get_linked_invoice_45 using l_docnum ls_borident l_rc.
    endif.
    if l_rc ne 0.
      write: at /2 'Keinen zugeh rigen Eingangsbeleg gefunden'(004).
    else.
      write: at /2 ls_borident-objtype, ls_borident-objkey.
    endif.
    check l_rc eq 0.

*-  check if there is anything to do
    clear: l_url_exist,  l_note_exist.
    if not p_check is initial.
      perform check_existence using ls_borident
                                    l_url_exist
                                    l_note_exist.
      if not l_url_exist is initial.
        write: at /2 'Url Dokument existiert bereits'(005).
      endif.
      if not l_note_exist is initial.
        write: at /2 'Notiz Dokument existiert bereits'(006).
      endif.
    endif.
    check    l_url_exist  is initial
          or l_note_exist is initial.

*-  get the url and trxref from the incoming idoc
    perform get_url_trxref_from_idoc using l_docnum l_url l_trxref l_rc.
    if l_rc ne 0.
      write:at /2 'Fehler beim Lesen des IDocs'(007).
    endif.
    check l_rc eq 0.
    if l_url is initial.
      write:at /2 'Kein Verweis auf Rechnung im IDoc'(008).
    else.
      write:at /2 'Url:'(010), l_url.
    endif.
    if l_trxref is initial.
      write:at /2 'Keine Transaktionsreferenz im IDoc'(009).
    else.
      write:at /2 'TrxRef:'(011), l_trxref.
    endif.

*-  create message(URL) object to be linked with invoice
    if l_url_exist is initial and not l_url is initial.
      perform create_url_object using l_url l_trxref ls_msg_bor l_rc.
      check l_rc eq 0.

*-    create link for URL
      call function 'BINARY_RELATION_CREATE'
           exporting
                obj_rolea      = ls_borident
                obj_roleb      = ls_msg_bor
                relationtype   = 'URL'
           exceptions
                no_model       = 1
                internal_error = 2
                unknown        = 3
                others         = 4.
      if sy-subrc eq 0.
        write: at /2 'URL Dokument angelegt'(012),
                ls_msg_bor-objkey+17(17).

        commit work.
      endif.
    endif.

    if l_note_exist is initial and not l_trxref is initial.
*-    create message(NOTE) object to be linked with invoice
      perform create_note_object using l_url l_trxref ls_msg_bor l_rc.
      check l_rc eq 0.

*-    create link for NOTE
      call function 'BINARY_RELATION_CREATE'
           exporting
                obj_rolea      = ls_borident
                obj_roleb      = ls_msg_bor
                relationtype   = 'NOTE'
           exceptions
                no_model       = 1
                internal_error = 2
                unknown        = 3
                others         = 4.
      if sy-subrc eq 0.
        write:at /2 'Notiz Dokument angelegt'(013),
                ls_msg_bor-objkey+17(17).
        commit work.
      endif.
    endif.
  endloop.
*&---------------------------------------------------------------------*
*&      Form  create_url_object
*&---------------------------------------------------------------------*
form create_url_object using    p_url      type so_url
                                p_trxref   type char50
                       changing ps_msg_bor like borident
                                p_rc       type sy-subrc.

  data: lt_soli type table of soli,
        ls_soli like soli,
        lo_msg  type swc_object,
        l_len   type i,
        l_url   type so_url,
        l_title type so_obj_des.

  clear p_rc.
  l_url = p_url.
  l_title = 'URL vom Consolidator'(001).

  swc_create_object lo_msg 'MESSAGE' space.

  swc_set_element lt_cont 'DOCUMENTTYPE'  'URL'.
  swc_set_element lt_cont 'DOCUMENTTITLE'  l_title.
  swc_set_element lt_cont 'DOCUMENTNAME'   c_url_nam.
  swc_set_element lt_cont 'NO_DIALOG'     'X'.

*- fill content
  clear lt_soli.
  l_len = strlen( l_url ).
  while l_len > 250.
    clear ls_soli.
    concatenate c_sokey  l_url(250) into ls_soli.
    append ls_soli to lt_soli.
    l_url = l_url+250.
    l_len = strlen( l_url ).
  endwhile.
  if not l_url is initial.
    clear ls_soli.
    concatenate c_sokey l_url into ls_soli.
    append ls_soli to lt_soli.
  endif.

  swc_set_table   lt_cont 'DOCUMENTCONTENT' lt_soli.
  swc_call_method lo_msg  'CREATE'          lt_cont.
  swc_call_method lo_msg  'SAVE'            lt_cont.

  swc_get_object_key lo_msg ps_msg_bor-objkey.
  ps_msg_bor-objtype = c_message.
  swc_free_object lo_msg.

endform.                    " create_url_object
*&---------------------------------------------------------------------*
*&      Form  create_note_object
*&---------------------------------------------------------------------*
form create_note_object using   p_url      type so_url
                                p_trxref   type char50
                       changing ps_msg_bor like borident
                                p_rc       type sy-subrc.

  data: lt_soli type table of soli,
        ls_soli like soli,
        lo_msg type swc_object,
        l_len type i,
        l_url type so_url,
        l_title type so_obj_des.
  clear p_rc.
  l_url = p_url.

  swc_create_object lo_msg 'MESSAGE' space.

  swc_set_element lt_cont 'DOCUMENTTYPE'  'RAW'.
  concatenate 'TrxRef:'(011)
              p_trxref
              into l_title separated by space.
  swc_set_element lt_cont 'DOCUMENTTITLE' l_title.
  swc_set_element lt_cont 'DOCUMENTNAME'  c_note_nam.
  swc_set_element lt_cont 'NO_DIALOG'     'X'.

*- fill content
  clear lt_soli.
*- trxref
  ls_soli = 'Transaktionsreferenz vom Consolidator:'(003).
  append ls_soli to lt_soli.
  ls_soli = p_trxref.
  append ls_soli to lt_soli.

  swc_set_table   lt_cont  'DOCUMENTCONTENT' lt_soli.
  swc_call_method lo_msg   'CREATE'          lt_cont.
  swc_call_method lo_msg   'SAVE'            lt_cont.

  swc_get_object_key lo_msg ps_msg_bor-objkey.
  ps_msg_bor-objtype = c_message.
  swc_free_object lo_msg.
endform.                    " create_url_object
*&---------------------------------------------------------------------*
*&      Form  get_linked_invoice
*&---------------------------------------------------------------------*
form get_linked_invoice_46 using p_docnum    type edi_docnum
                        changing ps_borident like borident
                                 p_rc        type sy-subrc.

  data: l_role        like relroles-roletype,
        lt_neighbours like table of neighbor,
        ls_neighbour  like neighbor,
        ls_borident   like borident.

  clear: ps_borident, p_rc.

*- searching links
  ls_borident-objkey  = p_docnum.
  ls_borident-objtype = c_idoc.

  l_role = c_inbeleg.

  call function 'SREL_GET_NEXT_NEIGHBORS'
    exporting
      object               = ls_borident
*      ROLETYPE             = l_role
*      RELATIONTYPE         = l_role
    tables
      neighbors            = lt_neighbours
    exceptions
      internal_error       = 1
      no_logsys            = 2
      others               = 3.

  loop at lt_neighbours into ls_neighbour
       where roletype eq l_role.
  endloop.

  p_rc = sy-subrc.
  check p_rc eq 0.

  move-corresponding ls_neighbour to ps_borident.

endform.                    " get_linked_invoice
*&---------------------------------------------------------------------*
*&      Form  get_url_trxref
*&---------------------------------------------------------------------*
form get_url_trxref_from_idoc using    p_docnum type edi_docnum
                              changing p_url    type so_url
                                       p_trxref type char50
                                       p_rc     type sy-subrc.

  data: lt_edidd type table of edidd,
        ls_edidc like edidc.

  clear: p_url, p_trxref, p_rc.

* read IDoc segments
  call function 'EDI_DOCUMENT_OPEN_FOR_READ'
       exporting
            document_number = p_docnum
            db_read         = 'Y'
       importing
            idoc_control    = ls_edidc
       exceptions
            others          = 4.
  p_rc = sy-subrc.
  check  p_rc eq 0.

  call function 'EDI_SEGMENTS_GET_ALL'
       exporting
            document_number = p_docnum
       tables
            idoc_containers = lt_edidd
       exceptions
            others          = 3.
  p_rc = sy-subrc.
  check  p_rc eq 0.

*- get url (qualifier 007)
  perform get_text tables lt_edidd using c_qual_url changing  p_url.

*- get trxref (qualifier 001)
  perform get_text tables lt_edidd using c_qual_trx changing  p_trxref.

  call function 'EDI_DOCUMENT_CLOSE_READ'
       exporting
            document_number = l_docnum.

endform.                    " get_url_string
*---------------------------------------------------------------------*
*       FORM GET_LINKED_INVOICE_45                                    *
*---------------------------------------------------------------------*
form get_linked_invoice_45 using p_docnum    type edi_docnum
                        changing ps_borident like borident
                                 p_rc        type sy-subrc.
  data: l_object like swotobjid,
        lt_container like sww_contob occurs 0 with header line.
  clear ps_borident.

  l_object-objkey  = p_docnum.
  l_object-objtype = c_idoc.


  call function 'SWW_WI_READ_CONTAINERS_OF_OBJ'
       exporting
            object                    = l_object
*           TARGET_OBJECT_TYPE        = ' '
       tables
            related_container_objects = lt_container
      exceptions
           object_not_found          = 1
           others                    = 2.
  p_rc = sy-subrc.
  check p_rc eq 0.

  loop at lt_container where element = c_inb_obj.
    move-corresponding lt_container to ps_borident.
    exit.
  endloop.
  p_rc = sy-subrc.
endform.
*---------------------------------------------------------------------*
*       FORM GET_TEXT                                                 *
*---------------------------------------------------------------------*
form get_text tables  pt_edidd structure edidd
              using  p_qualifier type char3
              changing  p_url.
  data:   ls_edidd like edidd,
          ls_t1    type e1edkt1,
          ls_t2    type e1edkt2,
          l_index  type sytabix.

  loop at pt_edidd into ls_edidd
                   where segnam eq 'E1EDKT1' and
                         sdata(3) eq p_qualifier.
    exit.
  endloop.

  check sy-tabix ne 0.
  l_index = ls_edidd-segnum + 1.

  clear p_url.

  loop at pt_edidd into ls_edidd from l_index.
    if ls_edidd-segnam ne 'E1EDKT2'.
      exit.
    endif.

    ls_t2 = ls_edidd-sdata.

    concatenate p_url ls_t2-tdline into p_url.

  endloop.
endform.
*&---------------------------------------------------------------------*
*&      Form  CHECK_EXISTENCE
*&---------------------------------------------------------------------*
form check_existence using    ps_borident
                     changing p_url_exist
                              p_note_exist.

  data: l_role        like relroles-roletype,
        lt_neighbours like table of neighbor,
        ls_neighbour  like neighbor,
        ls_borident   like borident,
        ls_soodk      like soodk,
        ls_soodd      like soodd.

*- get links
  call function 'SREL_GET_NEXT_NEIGHBORS'
       exporting
            object         = ps_borident
       tables
            neighbors      = lt_neighbours
       exceptions
            internal_error = 1
            no_logsys      = 2
            others         = 3.
  check sy-subrc eq 0.

*- check if there is an link, which was created by us
  loop at lt_neighbours into ls_neighbour where objtype = c_message.
    check p_url_exist is initial or p_note_exist is initial.
    ls_soodk = ls_neighbour-objkey+17.
    clear ls_soodd.
    call function 'SO_SOOD_READ'
         exporting
              object_id        = ls_soodk
         importing
              sood_dat         = ls_soodd
         exceptions
              object_not_exist = 1
              x_error          = 2
              others           = 3.
    if sy-subrc <> 0.
      continue.
    endif.
    if ls_soodd-objnam = c_url_nam.
      p_url_exist = 'X'.
      continue.
    elseif ls_soodd-objnam = c_note_nam.
      p_note_exist = 'X'.
      continue.
    endif.
  endloop.
endform.                    " CHECK_EXISTENCE

top-of-page.
  write:/ 'Selektionskriterien:'(015).
  write:/ 'Anlegedatum des IDocs:'(014).
  loop at r_data.
    write:/ r_data-low, '-', r_data-high.
  endloop.
  write:/ 'IdocNummern:'(016).
  loop at s_docnum.
    write:/ s_docnum-sign, space,
            s_docnum-option, space,
            s_docnum-low,  space,
            s_docnum-high.
  endloop.
  write sy-uline.

*- textsymbols to be created (language 'DE')
*ID   mLen  Text
*001	50	URL vom Consolidator
*003	50	BPIDTransaktionsreferenz vom Consolidator:
*004	70	Keinen zugeh rigen Eingangsbeleg gefunden
*005	30	Url Dokument existiert bereits
*006	32	Notiz Dokument existiert bereits
*007	70	Fehler beim Lesen des IDocs
*008	70	Kein Verweis auf Rechnung im IDoc
*009	70	Keine BPIDTransaktionsreferenz im IDoc
*010	10	Url:
*011	10	BPIDTrxRef
*012	25	URL Dokument angelegt
*013	25	Notiz Dokument angelegt
*014	50	Anlegedatum des IDocs:
*015	50	Selektionskriterien:
*016	50	Idocnummern:
*017	50	Anzahl gefundene IDocs:
*020	20	Selektionskriterien
*021	20	IDocnummern
*022	70	Anzahl Tage (f r die r ckwirkend Verkn pfungen angelegt
*            werden sollen)
*023	20	IDoc Nachrichtentyp
*024	20	Ausf hrung
*025	60	Verkn pfungen nur anlegen, falls noch nicht vorhanden
*026	70	IDoc und Eingangsbeleg verwenden Objektverkn pfungen
*            (ab 4.6)
*027	68	Zusatzselektionskriterien
                      .
