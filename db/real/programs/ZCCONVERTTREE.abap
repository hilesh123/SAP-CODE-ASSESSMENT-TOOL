report zcconverttree .

tables: *zc013,
        *zc014.

include: <icon>,
         <color>.

data: izc013 like zc013 occurs 0 with header line,
      izc014 like zc014 occurs 0 with header line.
data: wroot like snode-id,
      wucomm like sy-ucomm,
      wcreatflag.                      " [T]able or [N]othing

ranges: rtabname for zc013-tabname.



start-of-selection.
  perform read_data.
  perform initialize.

  perform refresh using wroot.
  perform go.





*---------------------------------------------------------------------*
*       FORM refresh                                                  *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  pnodeid                                                       *
*---------------------------------------------------------------------*
form refresh using value(pnodeid) like snode-id.
  data:   lnode like snodetext,
          lnodeid like snode-id,
          lattributes like streeattr,

          ltabname like zc014-tabname,
          lisortkeys type rseusort occurs 0 with header line,
          begin of litables occurs 0,
            tabname like zc013-tabname,
            zcpartab like zc013-zcpartab,
          end of litables,
          begin of lifields occurs 0,
            tabname like zc014-tabname,
            seqnum like zc014-seqnum,
          end of lifields.

*First, Read the node.
  call function 'RS_TREE_GET_NODE'
       exporting
            node_id   = pnodeid
       importing
            node_info = lnode.
  move lnode-text1 to ltabname.


*CHECK CHILDREN IF EXISTS.
  if not lnode-child is initial.

*GET FIRST CHILDREN
    call function 'RS_TREE_GET_NODE'
         exporting
              node_id   = lnode-child
         importing
              node_info = lnode.

*CHILDREN LOOP
    do.

*Tables.
      if lnode-name eq 'TABLE'.
        read table izc013 with key tabname = lnode-text1
                                   zcpartab = lnode-text2 binary search.
        if sy-subrc eq 0.
          clear litables.
          move lnode-text1 to litables-tabname.
          move lnode-text2 to litables-zcpartab.
          append litables.
          if izc013-zcflag ne lnode-text3.
            move izc013-zcflag to lnode-text3.
            if izc013-zcflag is initial.
              move icon_led_inactive to lnode-text.
            else.
              move icon_led_green to lnode-text.
            endif.
            call function 'RS_TREE_SET_NODE'
                 exporting
                      node_info = lnode.
          endif.
          perform refresh using lnode-id.
        else.
          call function 'RS_TREE_DELETE_NODE'
               exporting
                    node_id = lnode-id.
        endif.
      endif.

*Fields.
      if lnode-name eq 'FIELD'.
        read table izc014 with key tabname = lnode-text1
                                   seqnum  = lnode-text2 binary search.
        if sy-subrc eq 0.
          clear lifields.
          move lnode-text1 to lifields-tabname.
          move lnode-text2 to lifields-seqnum.
          append lifields.
          if izc014-fieldname ne lnode-text3 or
             izc014-formname  ne lnode-text4.
            move izc014-fieldname to lnode-text3.
            move izc014-formname  to lnode-text4.
            call function 'RS_TREE_SET_NODE'
                 exporting
                      node_info = lnode.
          endif.
        else.
          call function 'RS_TREE_DELETE_NODE'
               exporting
                    node_id = lnode-id.
        endif.
      endif.


*LAST CHILD
      if lnode-next is initial.
        exit.
      endif.

*READ NEXT CHILD
      call function 'RS_TREE_GET_NODE'
           exporting
                node_id   = lnode-next
           importing
                node_info = lnode.


    enddo.
  endif.

*Add missing tables.
  sort litables.
  loop at izc013 where zcpartab eq ltabname.
    read table litables with key tabname = izc013-tabname
                                 zcpartab = izc013-zcpartab
                                 binary search.
    if sy-subrc ne 0.
      clear lattributes.
      if izc013-zcflag is initial.
        move icon_led_inactive to lattributes-text.
      else.
        move icon_led_green to lattributes-text.
      endif.
      move 4 to lattributes-tlength.
      move 'X' to lattributes-hotspot.
      move izc013-tabname to lattributes-text1.
      describe field izc013-tabname length lattributes-tlength1.
      move col_group to lattributes-tcolor1.
      move izc013-zcpartab to lattributes-text2.
      move izc013-zcflag to lattributes-text3.

      call function 'RS_TREE_ADD_NODE'
           exporting
                new_name           = 'TABLE'
                insert_id          = pnodeid
                relationship       = 'BABY'
                display_attributes = lattributes
           importing
                new_id             = lnodeid.
      perform refresh using lnodeid.
    endif.
  endloop.

  sort lifields.
  loop at izc014 where tabname eq ltabname.
    read table lifields with key tabname = izc014-tabname
                                 seqnum  = izc014-seqnum binary search.
    if sy-subrc ne 0.
      clear lattributes.
      move izc014-tabname to lattributes-text1.
      move izc014-seqnum to lattributes-text2.
      describe field izc014-seqnum length lattributes-tlength2.
      move col_total to lattributes-tcolor2.
      move izc014-fieldname to lattributes-text3.
      describe field izc014-fieldname length lattributes-tlength3.
      move col_key to lattributes-tcolor3.
      move izc014-formname to lattributes-text4.
      describe field izc014-formname length lattributes-tlength4.
      move col_normal to lattributes-tcolor4.

      call function 'RS_TREE_ADD_NODE'
           exporting
                new_name           = 'FIELD'
                insert_id          = pnodeid
                relationship       = 'BABY'
                display_attributes = lattributes
           importing
                new_id             = lnodeid.
    endif.
  endloop.
*sort order.
  append 'NAME                          A' to lisortkeys.
  append 'TEXT1                         A' to lisortkeys.
  append 'TEXT2                         A' to lisortkeys.

*SORT CHILDREN
  call function 'RS_TREE_GET_NODE'
       exporting
            node_id   = pnodeid
       importing
            node_info = lnode.
  if not lnode-child is initial.
    call function 'RS_TREE_SORT_CHILDREN'
         exporting
              parent_id = pnodeid
         tables
              sort_keys = lisortkeys.
  endif.

endform.

*---------------------------------------------------------------------*
*       FORM read_data                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form read_data.
  select * from zc013 into table izc013.
  sort izc013.
  select * from zc014 into table izc014.
  sort izc014.
endform.

*---------------------------------------------------------------------*
*       FORM save_data                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form save_data.
  delete from zc013 where tabname in rtabname.
  insert zc013 from table izc013.
  delete from zc014 where tabname in rtabname.
  insert zc014 from table izc014.
  commit work.
endform.

*---------------------------------------------------------------------*
*       FORM initialize                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form initialize.
  call function 'RS_TREE_CREATE'
       exporting
            root_name          = 'R/3 Model'
*         ROOT_TYPE          =
*         DISPLAY_ATTRIBUTES =
      importing
           root_id            = wroot          .


endform.


*---------------------------------------------------------------------*
*       FORM go                                                       *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form go.
  data: lrepid like sy-repid.
  move sy-repid to lrepid.
  set pf-status 'LD_TREE'.
  call function 'RS_TREE_LIST_DISPLAY'
       exporting
            callback_program          = lrepid
            callback_user_command     = 'CALL_BACK_FORM'
*         CALLBACK_TEXT_DISPLAY     =
*         CALLBACK_MOREINFO_DISPLAY =
*         CALLBACK_COLOR_DISPLAY    =
*         CALLBACK_TOP_OF_PAGE      =
*         CALLBACK_GUI_STATUS       =
*         CALLBACK_CONTEXT_MENU     =
            status                    = 'OWN'
*         CHECK_DUPLICATE_NAME      = '1'
*         COLOR_OF_NODE             = '4'
*         COLOR_OF_MARK             = '3'
*         COLOR_OF_LINK             = '1'
*         COLOR_OF_MATCH            = '5'
*         LOWER_CASE_SENSITIVE      = ' '
*         MODIFICATION_LOG          = ' '
*         NODE_LENGTH               = 30
*         TEXT_LENGTH               = 75
*         TEXT_LENGTH1              = 0
*         TEXT_LENGTH2              = 0
*         RETURN_MARKED_SUBTREE     = ' '
*         SCREEN_START_COLUMN       = 0
*         SCREEN_START_LINE         = 0
*         SCREEN_END_COLUMN         = 0
*         SCREEN_END_LINE           = 0
*         SUPPRESS_NODE_OUTPUT      = ' '
*         LAYOUT_MODE               = ' '
*         USE_CONTROL               = STREE_USE_LIST
*    IMPORTING
*         F15                       =
            .

endform.


*---------------------------------------------------------------------*
*       FORM call_back_form                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  pnode                                                         *
*  -->  pcommand                                                      *
*  -->  pexit                                                         *
*  -->  plist_refresh                                                 *
*---------------------------------------------------------------------*
form call_back_form tables   pnode structure seucomm
                    using    pcommand
                    changing pexit
                             plist_refresh.
  data: ltabix like sy-tabix,
        lanswer.

  move 'X' to plist_refresh.

  case pcommand.

    when 'ZRELOAD'.
      perform read_data.
      perform refresh using wroot.
      move 'X' to plist_refresh.

    when 'ZSAVE'.
      perform save_data.

    when 'ZCREATE'.
      call function 'POPUP_TO_DECIDE'
           exporting
*             DEFAULTOPTION     = '1'
                textline1         = text-p01
*             TEXTLINE2         = ' '
*             TEXTLINE3         = ' '
                text_option1      = text-o01
                text_option2      = text-o02
*             ICON_TEXT_OPTION1 = ' '
*             ICON_TEXT_OPTION2 = ' '
                titel             = text-p00
*             START_COLUMN      = 25
*             START_ROW         = 6
*             CANCEL_DISPLAY    = 'X'
          importing
               answer            = lanswer.
      if lanswer eq '1'.
        clear *zc013.
        if pnode-name eq 'TABLE'.
          move pnode-text1 to *zc013-zcpartab.
          move 'T' to wcreatflag.
        else.
          move 'N' to wcreatflag.
        endif.
        call screen 2000 starting at 10 5.
        if wucomm eq 'OKAY'.
          read table izc013 transporting no fields
               with key tabname = *zc013-tabname
                        zcpartab = *zc013-zcpartab binary search.
          if sy-subrc ne 0.
            insert *zc013 into izc013 index sy-tabix.
            perform refresh using wroot.
          endif.
        endif.
      endif.

      if lanswer eq '2'.
        clear *zc014.
        if pnode-name eq 'TABLE'.
          move pnode-text1 to *zc014-tabname.
          move 'T' to wcreatflag.
        else.
          move 'N' to wcreatflag.
        endif.
        call screen 2010 starting at 10 5.
        if wucomm eq 'OKAY'.
          read table izc014 transporting no fields
               with key tabname = *zc014-tabname
                        seqnum  = *zc014-seqnum  binary search.
          if sy-subrc ne 0.
            insert *zc014 into izc014 index sy-tabix.
            perform refresh using wroot.
          endif.
        endif.
      endif.

    when 'TRPI'.
      clear wcreatflag.
      if pnode-name eq 'TABLE' and pnode-selfield eq 'TEXT'.
        read table izc013 with key tabname = pnode-text1
                                   zcpartab = pnode-text2 binary search.
        if sy-subrc eq 0.
          if izc013-zcflag is initial.
            move 'X' to izc013-zcflag.
          else.
            clear izc013-zcflag.
          endif.
          modify izc013 index sy-tabix.
          perform refresh using wroot.
        endif.
      endif.
      if pnode-name eq 'TABLE' and pnode-selfield eq 'TEXT1'.
        read table izc013 into *zc013
             with key tabname = pnode-text1
                      zcpartab = pnode-text2 binary search.
        move sy-tabix to ltabix.
        if sy-subrc eq 0.
          call screen 2000 starting at 10 5.
          if wucomm eq 'OKAY' and *zc013 ne izc013.
            modify izc013 from *zc013 index ltabix.
            perform refresh using wroot.
          endif.
        endif.
      endif.
      if pnode-name eq 'FIELD' and pnode-selfield(4) eq 'TEXT'.
        read table izc014 into *zc014
             with key tabname = pnode-text1
                      seqnum  = pnode-text2 binary search.
        move sy-tabix to ltabix.
        if sy-subrc eq 0.
          call screen 2010 starting at 10 5.
          if wucomm eq 'OKAY' and *zc014 ne izc014.
            modify izc014 from *zc014 index ltabix.
            perform refresh using wroot.
          endif.
        endif.
      endif.

    when 'ZDELETE'.
      if pnode-name eq 'TABLE'.
        read table izc013 transporting no fields
         with key tabname = pnode-text1
                  zcpartab = pnode-text2 binary search.
        if sy-subrc eq 0.
          delete izc013 index sy-tabix.
          perform refresh using wroot.
        endif.
      endif.
      if pnode-name eq 'FIELD'.
        read table izc014 transporting no fields
         with key tabname = pnode-text1
                  seqnum  = pnode-text2 binary search.
        if sy-subrc eq 0.
          delete izc014 index sy-tabix.
          perform refresh using wroot.
        endif.
      endif.

    when 'ZREFRESH'.
      perform refresh using wroot.

    when 'ZACTALL'.
      loop at izc013.
        move 'X' to izc013-zcflag.
        modify izc013 index sy-tabix.
      endloop.
      perform refresh using wroot.

    when 'ZDESACTALL'.
      loop at izc013.
        clear izc013-zcflag.
        modify izc013 index sy-tabix.
      endloop.
      perform refresh using wroot.
  endcase.
endform.
*&---------------------------------------------------------------------*
*&      Module  COMMON_PBO  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module common_pbo output.
  set pf-status 'OK_CANCEL'.
  if not wcreatflag is initial.
    loop at screen.
      if screen-group1 eq 'KY1'.
        move 1 to screen-input.
        modify screen.
      endif.
      if screen-group1 eq 'KY2' and wcreatflag eq 'N'.
        move 1 to screen-input.
        modify screen.
      endif.
    endloop.
  endif.
endmodule.                             " COMMON_PBO  OUTPUT

*&---------------------------------------------------------------------*
*&      Module  COMMON_EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module common_exit input.
  leave to screen 0.
endmodule.                             " COMMON_EXIT  INPUT

*&---------------------------------------------------------------------*
*&      Module  COMMON_PAI  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module common_pai input.
  leave to screen 0.
endmodule.                             " COMMON_PAI  INPUT

