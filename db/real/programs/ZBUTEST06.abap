*&---------------------------------------------------------------------*
*& Report  ZBUTEST06                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zbutest06                              .

DATA: ls_viradocitem TYPE viradocitem,
      ls_viradoc     TYPE viradoc,
      ld_amount      TYPE reraamount,
      ld_belnr       TYPE bkpf-belnr,
      ld_augbl       TYPE bseg-augbl,
      ld_counter     TYPE i.


SELECT * FROM viradocitem INTO ls_viradocitem
*                               WHERE objnr = 'IS10000000000000003'
                               WHERE itemtype = 'OI'
*                                 AND clearingstatus = '  '
                                 AND condtype = '0020'.
  ADD 1 TO ld_counter.
  WRITE: / ls_viradocitem-objnr.
  WRITE:   ls_viradocitem-condtype,ls_viradocitem-amount.
  WRITE:   ls_viradocitem-refitemno,ls_viradocitem-itemno.
  SELECT SINGLE * FROM viradoc INTO ls_viradoc
                       WHERE docguid = ls_viradocitem-docguid.
  IF sy-subrc <> 0.
    WRITE: / 'fehler viradoc'.
  ELSE.
    CALL METHOD cl_reex_services_fico=>get_doc_number_by_awkey
            EXPORTING
              id_bukrs     = ls_viradocitem-bukrs
              id_awtyp     = reex1_obj_type
              id_awkey     = ls_viradoc-refdocid
            IMPORTING
              ed_docnumber = ld_belnr
*          ED_FISCYEAR  =
            EXCEPTIONS
              not_found    = 1
              OTHERS       = 2.

    IF sy-subrc <> 0.
      WRITE: / 'fehler refdocid', ls_viradoc-refdocid.
      WRITE: ls_viradoc-processid.
      CONTINUE.
    ENDIF.
    SELECT SINGLE augbl FROM bseg INTO ld_augbl
                       WHERE bukrs = ls_viradocitem-bukrs
                         AND gjahr = ls_viradoc-fisc_year
                         AND belnr = ld_belnr
                         AND buzei = ls_viradocitem-refitemno.
    IF sy-subrc <> 0.
      WRITE: / 'fehler bseg'.
    ENDIF.

  ENDIF.
  ADD ls_viradocitem-amount TO ld_amount.
*WRITE:   ls_viradocitem-refguid,ls_viradocitem-refguidorigin.
ENDSELECT.

WRITE: / ld_counter,ld_amount.
