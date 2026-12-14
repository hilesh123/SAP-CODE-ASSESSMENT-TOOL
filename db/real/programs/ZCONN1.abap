report zconn1.

*- this report is a copy of ZCONN4
*- It creates a link between IDoc and Url
*- It creates a link between Application Document and TrxRef/Url
*  (depends on settings)
*- It does not handle any incoming PDF documents!
*  No PDF is required to delete the IDoc from the queues (hopefully)

*- constants
include z_fscmbc_cons.


*- global variables
tables: edidc.

data: lt_idocs      type table of zfscm_idocs,
      ls_idocs      type zfscm_idocs,
      l_docnum      type edi_docnum,
      l_trxref      type zfscm_trxref,
      ls_borident   like borident,
      l_rc          type sy-subrc.


data begin of lt_idoc_queue occurs 0.
data   trxref      type zfscm_trxref.
data   docnum      type edi_docnum.
data end of lt_idoc_queue.

data l_ar_object like toaom-ar_object .

data lt_connections type standard table of zfscm_v_belarc.
data ls_connections type zfscm_v_belarc.
data ls_conn        type zfscm_belarcd.

data l_cnt type i.

data begin of lt_trxref_del  occurs 0.
data  mandt  like sy-mandt.
data  trxref like zfscm_idido-trxref.
data end of lt_trxref_del.

data l_settings type zfscm_set.

data l_pending_id like zfscm_pdf-srtfd.

data l_objtype   like borident-objtype.
data l_objkey    like borident-objkey.
*data l_ar_object like toaom-ar_object.

data l_dat type dats.
data l_tim type tims.


*- start
start-of-selection.

  call function 'Z_FSCM_GET_SETTINGS'
       importing
            settings = l_settings.


  call function 'Z_FSCM_SELECT_IDOCS'
       exporting
            first_date = l_settings-first_date
       importing
            id         = l_pending_id
            seldat     = l_dat
            seltim     = l_tim
       tables
            t_idoc     = lt_idocs.


*- (1) step fill the idoc queue
*-     TrxRef -> docnum
  write: / text-201 color col_heading .
  if not l_dat is initial.
    write:/ l_dat, l_tim.
  endif.

  loop at lt_idocs into ls_idocs.
    l_docnum = ls_idocs-docnum.
    write: / l_docnum.
*-  get the trxref from the incoming Idoc
*-  and add the Idoc to the queue
    call function 'Z_FSCM_GET_TREF_AND_IDOC_APP'
         exporting
              docnum          = l_docnum
*             link_idoc_url   = l_settings-link_idoc_url
              link_idoc_url   = 'X'
         importing
              bpidtrxref      = l_trxref
         exceptions
              idoc_read_error = 1
              no_bpidtrxref   = 2
              db_error        = 3
              others          = 4.
    if sy-subrc <> 0.
      continue.
    else.
      write: l_trxref.
    endif.
  endloop.
  call function 'Z_FSCM_RELEASE_PENDING_IDOCS'
       exporting
            id = l_pending_id.
  commit work.


*- (2) fill the connection queue for all IDocs in the IDocQueue
*-     IDOC -> BORIDENT
*- This step is independent from any selection criteria!
*- An trxref appears either in idido or in idobel!
  uline.
  write text-202 color col_heading .
  select trxref docnum from zfscm_idido
    into table lt_idoc_queue.

  loop at lt_idoc_queue.
    l_docnum = lt_idoc_queue-docnum.
    l_trxref = lt_idoc_queue-trxref.
    clear: l_objtype, l_objkey, l_ar_object.
    write :/  l_trxref, l_docnum, ' -> '.
    call function 'Z_FSCM_IDOC_GET_DOC_AND_APP'
         exporting
              docnum          = l_docnum
              bpidtrxref      = l_trxref
              create_url_link = l_settings-create_url_link
              create_trx_link = l_settings-create_trx_link
*---------------------------------------------------------
              APPEND_TO_IDOBEL = space
*---------------------------------------------------------
         importing
              objtype         = l_objtype
              objkey          = l_objkey
              ar_object       = l_ar_object
         exceptions
              no_doc_found    = 1
              db_error        = 2
              no_trxref_found = 3
              others          = 4.

    if sy-subrc <> 0.
    else.
      write: l_objtype, ':', l_objkey, ':', l_ar_object.
      delete from zfscm_idido where trxref = l_trxref.
    endif.
  endloop.
  commit work.


**- (3) write the archiv link connections
*  uline.
*  write :/ text-203 color col_heading .
*
*  select * from zfscm_v_belarc
*    into table lt_connections.
*
*  clear l_cnt.
*
*  loop at lt_connections into ls_connections.
*
*    move-corresponding ls_connections to ls_conn.
*    call function 'Z_FSCM_MOVE_TO_ARCHIVE'
*         exporting
*              connection            = ls_conn
*         exceptions
*              error_connectiontable = 1
*              others                = 2.
*    if sy-subrc = 0.
*      write :/ ls_conn-trxref,    ':',
*               ls_conn-sap_object,':',
*               ls_conn-object_id, ':',
*               ls_conn-ar_object, ':'.
*      add 1 to l_cnt.
*      lt_trxref_del-mandt  = sy-mandt.
*      lt_trxref_del-trxref = ls_connections-trxref.
*      append lt_trxref_del.
*    endif.
*    if l_cnt eq 100.
*      l_cnt = 0.
*      delete zfscm_idarc  from table lt_trxref_del.
*      delete zfscm_idido  from table lt_trxref_del.
*      delete zfscm_idobel from table lt_trxref_del.
*      clear lt_trxref_del.
*      commit work.
*    endif.
*  endloop.
*  delete zfscm_idarc  from table lt_trxref_del.
*  delete zfscm_idido  from table lt_trxref_del.
*  delete zfscm_idobel from table lt_trxref_del.
*  commit work.
