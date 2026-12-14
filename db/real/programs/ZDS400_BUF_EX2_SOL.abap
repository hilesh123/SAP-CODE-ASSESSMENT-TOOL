REPORT ZDS400_BUF_EX2_SOL .

* identical selects on the database although we use buffering modules
* what did we make wrong when realizing the modules?

data: it_zbuf like standard table of ZDS400_BUF with header line.
data: wa_zbuf like ZDS400_BUF.
data: kzrsb(1) type c.

clear kzrsb.

perform fill_table.
if it_zbuf is INITIAL.
  write: ' No entries in database table ZDS400_BUF'.
  write: / ' Please create data first'.
  exit.
endif.

do 3 times.
  loop at it_zbuf.
    perform read_zbuf1 using it_zbuf kzrsb changing wa_zbuf.
  endloop.
enddo.

write:' FINISHED'.

*&---------------------------------------------------------------------*
*&      Form  fill_table
*&---------------------------------------------------------------------*
*   fill internal table it_zbuf
*   some entries exist on database, some do not
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_table.

  data size like sy-dbcnt.

  select * from ZDS400_BUF into table it_zbuf.
  size = sy-dbcnt.

  if size ne 0.
    size = size / 10.

    loop at it_zbuf to size.
      it_zbuf-ebelp = it_zbuf-ebelp + 50.
      modify it_zbuf.
    endloop.
  endif.

ENDFORM.                    " fill_table

*&---------------------------------------------------------------------*
*&      Form  read_zbuf1
*&---------------------------------------------------------------------*
*   buffer module 1 for reading data from ZDS400_BUF.
*   return value in sy-subrc.
*----------------------------------------------------------------------*
*      -->P_ZBUF_IN  (Requested Key-Combination)
*      -->P_RSB      (Flag: Reset Buffer)
*      <--P_WA_ZBUF  (Result Record)
*----------------------------------------------------------------------*
FORM read_zbuf1 USING    P_ZBUF_IN like ZDS400_BUF P_RSB
                CHANGING P_ZBUF_OUT.

  statics it_buf     like standard table of ZDS400_BUF.
  statics it_buf_nrf like standard table of ZDS400_BUF.
  statics: lin_buf type i, lin_nrf type i.
  statics max_lines type i.

  data: la_zbuf like ZDS400_BUF.

  data: rc like sy-subrc.
  data: idx like sy-tabix, idx_nf like sy-tabix.

  max_lines = 300.

* P_RSB tells us, if we should reset the buffer tables.
  if P_RSB = 'X'.
    refresh it_buf.
    refresh it_buf_nrf.
    lin_buf = 0.
    lin_nrf = 0.
  endif.

  read table it_buf into la_zbuf with key
       ebeln = P_ZBUF_IN-ebeln
       ebelp = P_ZBUF_IN-ebelp binary search.
  rc = sy-subrc.

  if sy-subrc = 0.
* record was found in buffer
    p_zbuf_out = la_zbuf.
  else.
* store the index, where the record must be inserted
    idx = sy-tabix.

* check the NO-REOCRD-FOUND Buffer
    read table it_buf_nrf into la_zbuf with key
       ebeln = P_ZBUF_IN-ebeln
       ebelp = P_ZBUF_IN-ebelp binary search.

    if sy-subrc = 0.
* we alreday tried to read this record before, but it does not exist
      rc = 4.
    else.
      idx_nf = sy-tabix.

* first time that we get this key combination  => read from the database
* check now, if we have to reset a buffer table as it did not help
* in spite of its size
      if lin_buf gt max_lines.
        refresh it_buf.
        idx = 1.
      endif.

      if lin_nrf gt max_lines.
        refresh it_buf_nrf.
        idx_nf = 1.
      endif.

* database selection:
      select single * from ZDS400_BUF into la_zbuf where
          ebeln = P_ZBUF_IN-ebeln and
          ebelp = P_ZBUF_IN-ebelp.
      rc = sy-subrc.

      if sy-subrc = 0.
* record exists => fill into buffer
        INSERT la_zbuf INTO it_buf index idx.
* increase the counter for table size
        lin_buf = lin_buf + 1.
      else.
* record does not exist => fill into NRF-buffer
        la_zbuf-ebeln = P_ZBUF_IN-ebeln.
        la_zbuf-ebelp = P_ZBUF_IN-ebelp.
        INSERT la_zbuf INTO it_buf_nrf index idx_nf.
* increase the counter for table size
        lin_nrf = lin_nrf + 1.
      endif.

    endif.
  endif.
  sy-subrc = rc.

ENDFORM.                    " read_zbuf1
