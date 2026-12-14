*&---------------------------------------------------------------------*
*& Report  ZDS400_APDX_LZA                                             *
*&                                                                     *
*&---------------------------------------------------------------------*
*&
**&
*
*&---------------------------------------------------------------------*

REPORT  ZDS400_APDX_LZA.

data: itab_docs    like standard table of ZDS400_VBAK with header line.
data: itab_item    like standard table of ZDS400_VBAP with header line.
data: itab_subitem like standard table of ZDS400_VBEP with header line.

data:itab_etenr_buf like standard table of ZDS400_VBEP with header line.
data:itab_etenr_nrf like standard table of ZDS400_VBEP with header line.

data: begin type i, end type i, t1 type i, t2 type i, t3 type i.
data: diff type p decimals 1.

parameters: docs    type i default '50'.
parameters: item    type i default '10'.
parameters: subitm type i default '5'.

if docs    > 150. docs    = 150.  endif.
if item > 20.  item = 20.   endif.
if subitm > 5.   subitm = 5.    endif.

refresh: itab_docs, itab_item, itab_subitem.
end = begin = diff = 0.

perform build_tables
            using
               docs
               item
               subitm.

perform straight.
perform sorted.
perform parallel.

write: 'FINISHED'.
*---------------------------------------------------------------------*
*       FORM build_tables                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  c_docs                                                       *
*  -->  c_item                                                    *
*  -->  c_subitem                                                  *
*---------------------------------------------------------------------*
form build_tables
   using c_docs c_item c_subitem.
  data: do_loop type i.
  data: product1 type i.
  data: product2 type i.

  do_loop  = c_docs * c_item * c_subitem.
  product1 = c_docs * c_item.
  product2 = c_item * c_subitem.

  do do_loop times.
    if sy-index <= c_docs.
      itab_docs-vbeln = sy-index.
      append itab_docs.
    endif.

    if sy-index <= product1.
      itab_item-vbeln = ( sy-index - 1 ) div c_item + 1.
      itab_item-posnr = ( sy-index - 1 ) mod c_item + 1.
      append itab_item.
    endif.
    itab_subitem-vbeln = ( sy-index - 1 ) div product2 + 1.
    itab_subitem-posnr = ( ( sy-index - 1 ) div c_subitem )
                            mod c_item + 1.
    itab_subitem-etenr = ( sy-index - 1 ) mod c_subitem + 1.
    append itab_subitem.
  enddo.

  perform table_sort.
endform.


*&---------------------------------------------------------------------*
*&      Form  straight
*&---------------------------------------------------------------------*
*       nested loops with "loop at WHERE" (straightforward)
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM straight.

  data: ret like sy-subrc.

  loop at itab_docs.
    loop at itab_item where vbeln = itab_docs-vbeln.
      loop at itab_subitem where vbeln = itab_item-vbeln
                             and posnr = itab_item-posnr.
        perform buffered_read using itab_docs-vbeln
                                    itab_item-posnr
                                    itab_subitem-etenr
                                    ret.
      endloop.
    endloop.
  endloop.

ENDFORM.                               " straight
*&---------------------------------------------------------------------*
*&      Form  sorted
*&---------------------------------------------------------------------*
*       nested loops with sorted tables
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM sorted.
  data index1 like sy-tabix.
  data index2 like sy-tabix.
  data: ret like sy-subrc.

  loop at itab_docs.
    read table itab_item with key vbeln = itab_docs-vbeln
    binary search.
    index1 = sy-tabix.
* found starting index; now read in a loop checking the value of vbeln
    loop at itab_item from index1.
      if itab_item-vbeln ne itab_docs-vbeln.
        exit.
      endif.
      read table itab_subitem with key
              vbeln = itab_item-vbeln
              posnr = itab_item-posnr
              binary search.
      index2 = sy-tabix.
* found starting index; now read in a loop checking the values of vbeln
* and posnr.
      loop at itab_subitem from index2.
        if itab_subitem-vbeln ne itab_item-vbeln or
           itab_subitem-posnr ne itab_item-posnr.
          exit.
        endif.
        perform buffered_read using itab_docs-vbeln
                                    itab_item-posnr
                                    itab_subitem-etenr
                                    ret.
      endloop.
    endloop.
  endloop.

ENDFORM.                               " sorted
*&---------------------------------------------------------------------*
*&      Form  parallel
*&---------------------------------------------------------------------*
*       Nested loops with parallel cursor technique
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM parallel.
  data index1 like sy-tabix.
  data index2 like sy-tabix.
  data: ret like sy-subrc.

  loop at itab_docs.
    loop at itab_item from index1.
      if itab_item-vbeln <> itab_docs-vbeln.
        index1 = sy-tabix.
        exit.
      endif.
      loop at itab_subitem from index2.
        if itab_subitem-posnr <> itab_item-posnr or
           itab_subitem-vbeln <> itab_item-vbeln.
          index2 = sy-tabix.
          exit.
        endif.
        perform buffered_read using itab_docs-vbeln
                                    itab_item-posnr
                                    itab_subitem-etenr
                                    ret.
      endloop.
    endloop.
  endloop.

ENDFORM.                               " parallel
*&---------------------------------------------------------------------*
*&      Form  table_sort
*&---------------------------------------------------------------------*
*       sort created internal tables
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM table_sort.
  sort itab_docs by vbeln.
  sort itab_item by vbeln posnr.
  sort itab_subitem by vbeln posnr etenr.

ENDFORM.                    " table_sort
*&---------------------------------------------------------------------*
*&      Form  buffered_read
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_VBELN  text
*      -->P_POSNR  text
*      -->P_ETENR  text
*      -->P_RETR   text
*----------------------------------------------------------------------*
FORM buffered_read USING    P_VBELN
                            P_POSNR
                            P_ETENR
                            P_RET.

  data wa_etenr like ZDS400_VBEP.

  p_ret = 4.

* look in buffer table for records found in the database
  loop at itab_etenr_buf where
                          vbeln = p_vbeln and
                          posnr = p_posnr and
                          etenr = p_etenr.
    p_ret = 0.
    exit.
  endloop.

* look in buffer table for records not found in the database
  read table itab_etenr_nrf with key vbeln = p_vbeln
                                     posnr = p_posnr
                                     etenr = p_etenr.

  if sy-subrc = 0.
    exit.
  else.
* have a look at the database
    select single * from ZDS400_VBEP into wa_etenr where
                               vbeln = p_vbeln and
                               posnr = p_posnr and
                               etenr = p_etenr.
    if sy-subrc = 0.
* found the record
      append wa_etenr to itab_etenr_buf.
      sort itab_etenr_buf.
      p_ret = 0.
    else.
* the record does not exist
      itab_etenr_nrf-vbeln = p_vbeln.
      itab_etenr_nrf-posnr = p_posnr.
      itab_etenr_nrf-etenr = p_etenr.

      append itab_etenr_nrf.
      sort itab_etenr_nrf.
    endif.
  endif.

ENDFORM.                    " buffered_read
