report zconn3 .

type-pools: slis.

data:
  l_icon(50),
  l_cnt type i,
  l_case type i,
  l_c30 type char30.

at line-selection.

  case l_case.
    when 1 or 2 or 3 or 5 or 6.
      submit zfscmbc2 with p_case = l_case and return.
    when 14.
      perform case_14.
      submit zconn3.
    when 99.
      submit zconn3.
  endcase.
  clear l_case.
start-of-selection.

  perform output.

*---------------------------------------------------------------------*
*       FORM output                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form output.

  call function 'ICON_CREATE'
    exporting
      name                        = 'ICON_REFRESH'
      text                        = text-013
    importing
      result                      = l_icon
   exceptions
     others                      = 0.

  l_case = 99.
  write: / l_icon hotspot. hide l_case.
  clear l_case.

  call function 'SAPGUI_PROGRESS_INDICATOR'
       exporting
            percentage = 20.

* case 1: waiting
  select count(*) into l_cnt
                  from zfscm_v_belarc
                  where trxref not in
                  ( select trxref from zfscm_idido ).

  perform write_result using l_cnt 1 text-001 40.

* case 2: no application document

  select count(*) into l_cnt
                            from zfscm_idarc inner join zfscm_idido
                            on zfscm_idarc~trxref eq zfscm_idido~trxref
                            where zfscm_idarc~trxref not in
                              ( select trxref from zfscm_idobel ).

  perform write_result using l_cnt 2 text-002 40.

* case 3: PDF only

  select count(*) into l_cnt
                  from zfscm_idarc
                  where trxref not in
                  ( select trxref from zfscm_idido )
                  and   trxref not in
                  ( select trxref from zfscm_idobel ).

  perform write_result using l_cnt 3 text-003 60.

* case 4: inconsistent entries: idido and idobel entries
  select count(*) into l_cnt
                  from zfscm_idido inner join zfscm_idobel
                  on zfscm_idido~trxref eq zfscm_idobel~trxref.

  l_c30 = text-009.
  call function 'ICON_CREATE'
    exporting
      name                        = 'ICON_TOOLS'
      text                        = text-009
      info                        = l_c30
    importing
      result                      = l_icon
   exceptions
     others                      = 0.

  write: / text-004 color COL_KEY.
  write: /5 l_cnt, text-007.
  if l_cnt ne 0.
    l_case = 14.
    write: / l_icon hotspot color col_negative. hide l_case.
    clear l_case.
  endif.
  skip.

* case 5: idido only
  select count(*) into l_cnt
                  from zfscm_idido
                  where trxref not in
                  ( select trxref from zfscm_idarc )
                  and   trxref not in
                  ( select trxref from zfscm_idobel ).

  perform write_result using l_cnt 5 text-005 80.

* case 6: idobel only
  select count(*) into l_cnt
                  from zfscm_idobel
                  where trxref not in
                  ( select trxref from zfscm_idarc )
                  and   trxref not in
                  ( select trxref from zfscm_idido ).

  perform write_result using l_cnt 6 text-006 100.
  clear l_case.

endform.

*---------------------------------------------------------------------*
*       FORM write_result                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  PI_COUNTER                                                    *
*  -->  PI_CASE                                                       *
*  -->  PI_TEXT                                                       *
*  -->  PI_PERCENTAGE                                                 *
*---------------------------------------------------------------------*
form write_result using pi_counter type i
                        pi_case type i
                        pi_text type char72
                        pi_percentage type i.

  call function 'ICON_CREATE'
    exporting
      name                        = 'ICON_DETAIL'
      text                        = text-008
    importing
      result                      = l_icon
   exceptions
     others                      = 0.

  write: / pi_text color COL_KEY.
  write: / ' '.
  if pi_counter ne 0.
    l_case = pi_case.
    write: l_icon as icon hotspot.
    hide l_case.
    clear l_case.
  endif.
  write: at 5 pi_counter, text-007.
  skip.

  call function 'SAPGUI_PROGRESS_INDICATOR'
       exporting
            percentage = pi_percentage.

  clear l_case.

endform.

*---------------------------------------------------------------------*
*       FORM case_14                                                  *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form case_14.
* delete idido entries for which an idobel entry exists

  data: l_answer type char1,
        l_count type i.

  call function 'POPUP_TO_DECIDE'
       exporting
            textline1    = text-010
            text_option1 = text-011
            text_option2 = text-012
            titel        = text-009
       importing
            answer       = l_answer.

  check l_answer eq '1'.

  select count(*) from zfscm_idido into l_count where trxref in
    ( select trxref from zfscm_idobel ).

  check l_count ne 0.

  delete from zfscm_idido where trxref in
    ( select trxref from zfscm_idobel ).

endform.
