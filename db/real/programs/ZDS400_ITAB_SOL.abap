REPORT ZDS400_ITAB_SOL .

data: itab_docs    like standard table of ZDS400_VBAK with header line.
data: itab_item    like standard table of ZDS400_VBAP with header line.
data: itab_subitem like standard table of ZDS400_VBEP with header line.

data: begin type i, end type i, t1 type i, t2 type i.
data: count type i, count1 type i, count2 type i.

parameters: docs    type i default '300' no-display.
parameters: item    type i default '40' no-display.
parameters: subitm type i default '10' no-display.

if docs    > 300. docs    = 300.  endif.
if item > 40.  item = 40.   endif.
if subitm > 10.   subitm = 10.    endif.

refresh: itab_docs, itab_item, itab_subitem.
end = begin = 0.

perform build_tables
            using
               docs
               item
               subitm.

count = 0.
set run time clock resolution low.
get run time field begin.
perform straight.
get run time field end.
t1 = end - begin.
t1 = t1 / 1000.
count1 = count.

count = 0.
get run time field begin.
perform mysolution.
get run time field end.
t2 = end - begin.
t2 = t2 / 1000.
count2 = count.

write: / 'document header      : ', docs.
write: / 'positions per header : ', item.
write: / 'subitems per position: ', subitm.

uline.
write: / 'Version STRAIGHT  : '.
write: / 'Runtime', t1, 'ms'.
write:  'Number of calls', count1.

uline.
write: / 'Version my program: '.
write: / 'Runtime', t2, 'ms'.
write:  'Number of calls', count2.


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
  data: count1 type i, count2 type i.

  do_loop  = c_docs * c_item * c_subitem.
  product1 = c_docs * c_item.
  product2 = c_item * c_subitem.

  do do_loop times.
    if sy-index <= c_docs.
      itab_docs-vbeln = sy-index.
      count1 = count1 + 1.
      if count1 ge 3.
        itab_docs-vbtyp = 'V'.
        count1 = 0.
      else.
        itab_docs-vbtyp = 'A'.
      endif.
      append itab_docs.
    endif.

    if sy-index <= product1.
      itab_item-vbeln = ( sy-index - 1 ) div c_item + 1.
      itab_item-posnr = ( sy-index - 1 ) mod c_item + 1.
      count2 = count2 + 1.
      if count2 ge 4.
        itab_item-matkl = 'HAWA'.
        count2 = 0.
      else.
        itab_item-matkl = 'FRESH'.
      endif.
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
    if itab_docs-vbtyp = 'V'. "Bestellung

      loop at itab_item where vbeln = itab_docs-vbeln.
        if itab_item-matkl = 'HAWA'. "bestimmte Warengruppe

          loop at itab_subitem where vbeln = itab_item-vbeln
                              and posnr = itab_item-posnr.
            perform buffered_read using itab_docs-vbeln
                                        itab_item-posnr
                                        itab_subitem-etenr
                                        ret.
          endloop.
        endif.
      endloop.
    endif.
  endloop.

ENDFORM.                               " straight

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

  data: wa_etenr like ZDS400_VBEP.

  select single * from ZDS400_VBEP into wa_etenr where
                                 vbeln = p_vbeln and
                                 posnr = p_posnr and
                                 etenr = p_etenr.
  p_ret = sy-subrc.
  count = count + 1.
ENDFORM.                    " buffered_read

*&---------------------------------------------------------------------*
*&      Form  mysolution
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM mysolution.
  data index1 like sy-tabix.
  data index2 like sy-tabix.
  data: ret like sy-subrc.

  loop at itab_docs where vbtyp = 'V'. "Bestellung

    read table itab_item with key vbeln = itab_docs-vbeln BINARY SEARCH.
    if sy-subrc = 0.
      index1 = sy-tabix.

      loop at itab_item from index1.
        if itab_item-vbeln <> itab_docs-vbeln.
          exit.
        endif.
        if itab_item-matkl = 'HAWA'. "bestimmte Warengruppe
          read table itab_subitem with key vbeln = itab_item-vbeln
                                           posnr = itab_item-posnr
                                           BINARY SEARCH.
          if sy-subrc = 0.
            index2 = sy-tabix.

            loop at itab_subitem from index2.
              if itab_subitem-posnr <> itab_item-posnr or
                 itab_subitem-vbeln <> itab_item-vbeln.
                exit.
              endif.
              perform buffered_read using itab_docs-vbeln
                                    itab_item-posnr
                                    itab_subitem-etenr
                                    ret.
            endloop. "itab_subitem
          endif.

        endif. "MATKL = HAWA
      endloop. "itab_item
    endif.
  endloop. "itab_docs
ENDFORM.                    " mysolution
