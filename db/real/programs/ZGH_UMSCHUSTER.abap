*&---------------------------------------------------------------------*
*& Report  ZGH_UMSCHUSTER                                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZGH_UMSCHUSTER                .
*----------------------------------------------
* declaration
*----------------------------------------------

data: ok_code type sy-ucomm.

data: it_bdc type table of bdcdata,
      wa_bdc type bdcdata,
      wa_params type ctu_params,
      it_bdcerror TYPE TABLE OF BDCMSGCOLL,
      wa_bdcerror type bdcmsgcoll,
      wa_t100 like t100,
      laenge type i,
      b_error type c.


data: begin of name,
        nana(40) type c,
        vona(40) type c,
      end of name,
      h_dat_x(10) type c.

tables: pernr,
        t549q,
        t512t,
        m_premw.


infotypes: 0001,
           0002,
           0008.

types: begin of ty_it,
              pernr type persno,
              dn_name(40) type c,
              begda type datum,
              endda type datum,
              new_begda type datum,
            end of ty_it.

data: wa_it type ty_it,
      it_it type table of ty_it,
      count_mod type i,
      count_err type i.


parameter:  testlauf   type c as checkbox  default 'X'.

*----------------------------------------------
* start-of selection.
*----------------------------------------------
start-of-selection.

get pernr.
  clear it_it.
  rp_provide_from_last p0001 space pn-begda pn-endda.
  rp_provide_from_last p0002 space pn-begda pn-endda.
  loop at p0008
    where endda >= pn-begda and begda <= pn-endda.
    if p0008-trfst <> '  '.
      reject.
    endif.
    clear wa_it.
    move-corresponding p0008 to wa_it.
    perform dn_name_c using p0002-nachn p0002-vorna wa_it-dn_name.
    if pn-begda > wa_it-begda.
      move pn-begda to wa_it-new_begda.
    else.
      move space to wa_it-new_begda.
    endif.
    append wa_it to it_it.
  endloop.
*----------------------------------------------
* end-of-selection
*----------------------------------------------
end-of-selection.
  if testlauf = 'X'.
    loop at it_it into wa_it.
      perform listausgabe.
    endloop.
    skip.
    write: at 20 'Keine  nderungen durchgef hrt (Testlauf)'.
    uline.
  else.
    perform batch_inp.
  endif.

form batch_inp.
  clear count_mod.
  "NUR ZU MODIFIZIERENDE DN BEARBEITEN
  loop at it_it into wa_it.

      add 1 to count_mod.
      clear it_bdc[].
      clear it_bdc.
      clear wa_bdc.

      wa_bdc-program = 'SAPMP50A'.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = 'X'.
      wa_bdc-fnam = 'RP50G-PERNR'.
      wa_bdc-fval = wa_it-pernr.
      append wa_bdc to it_bdc.

      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-CHOIC'.
      wa_bdc-fval = '0008'.
      append wa_bdc to it_bdc.

      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = wa_it-begda.
      wa_bdc-fnam = 'RP50G-BEGDA'.
      PERFORM CONV_DATE USING
        wa_it-begda CHANGING h_dat_x.
      wa_bdc-fval = h_dat_x.
      append wa_bdc to it_bdc.

      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-ENDDA'.
      PERFORM CONV_DATE USING
        wa_it-endda CHANGING  h_dat_x.
      wa_bdc-fval = h_dat_x.
      append wa_bdc to it_bdc.

      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'BDC_OKCODE'.
      if wa_it-new_begda = 0.
        wa_bdc-fval = '=MOD'.
      else.
        wa_bdc-fval = '=COP'.
      endif.
      append wa_bdc to it_bdc.

      wa_bdc-program = 'MP000800'.
      wa_bdc-dynpro  = 2001.
      wa_bdc-dynbegin = 'X'.
      wa_bdc-fnam = 'P0008-TRFST'.
      wa_bdc-fval = '01'.
      append wa_bdc to it_bdc.

      if wa_it-new_begda <> 0.
        wa_bdc-program = 'MP000800'.
        wa_bdc-dynpro  = 2001.
        wa_bdc-dynbegin = ' '.
        wa_bdc-fnam = 'P0008-BEGDA'.
        PERFORM CONV_DATE USING
        wa_it-new_begda CHANGING  h_dat_x.
        wa_bdc-fval = h_dat_x.
        append wa_bdc to it_bdc.
      endif.

      wa_bdc-program = 'MP000800'.
      wa_bdc-dynpro  = 2001.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'BDC_OKCODE'.
      wa_bdc-fval = '=UPD'.
      append wa_bdc to it_bdc.

      perform transaction.
      if b_error = 'X'.
        subtract 1 from count_mod.
      else.
        perform listausgabe.
      endif.

    endloop.

endform.


form dn_name_c using nachn vorna dn_name.
  concatenate nachn vorna into dn_name separated by ' '.
endform.

form conv_date
  using date_in changing date_out.

  data: l_date_in(10) type c,
        l_date_out(10) type c.

  l_date_in = date_in.

  CALL FUNCTION '/SAPDMC/LSM_DATE_CONVERT'
       EXPORTING
            DATE_IN          = L_DATE_IN
            DATE_FORMAT_IN   = 'DYMD'
            TO_OUTPUT_FORMAT = 'X'
       IMPORTING
            DATE_OUT         = L_DATE_OUT.

  date_out = l_date_out.

endform.

form transaction.
  clear wa_params.
  clear wa_bdcerror.
  clear it_bdcerror[].
  clear it_bdcerror.
  clear b_error.
  wa_params-dismode = 'N'.
*  wa_params-dismode = 'A'.
  wa_params-updmode = 'S'.
  wa_params-cattmode = ' '.
  wa_params-defsize = 'X'.
  wa_params-racommit = 'X'.
  wa_params-nobinpt = ' '.
  wa_params-nobiend = ' '.

  call transaction 'PA30' using it_bdc options from wa_params
      messages into it_bdcerror.

  loop at it_bdcerror into wa_bdcerror where msgtyp = 'E'.
    select * from t100 into wa_t100
        where arbgb = wa_bdcerror-msgid
          and msgnr = wa_bdcerror-msgnr
          and sprsl = sy-langu.

      compute laenge = strlen( wa_bdcerror-msgv1 ).
      if laenge > 0.
        replace '&1' with wa_bdcerror-msgv1(laenge) into
           wa_t100-text.
      endif.
      compute laenge = strlen( wa_bdcerror-msgv2 ).
      if laenge > 0.
        replace '&2' with wa_bdcerror-msgv2(laenge) into
           wa_t100-text.
      endif.
      compute laenge = strlen( wa_bdcerror-msgv3 ).
      if laenge > 0.
        replace '&3' with wa_bdcerror-msgv3(laenge) into
             wa_t100-text.
      endif.
      compute laenge = strlen( wa_bdcerror-msgv4 ).
      if laenge > 0.
        replace '&4' with wa_bdcerror-msgv4(laenge) into
              wa_t100-text.
      endif.
      perform listausgabe.
      new-line.
      format color col_negative on.
      write: at 19 'FEHLERHAFT >'.
      write:  wa_t100-text, '<'.
      format color col_negative off.
      skip.
      move 'X' to b_error.
      add 1 to count_err.
    endselect.
  endloop.
endform.

form listausgabe.
  if wa_it-new_begda <> 0.
    PERFORM CONV_DATE USING wa_it-new_begda
               CHANGING h_dat_x.
  else.
    clear h_dat_x.
  endif.
  new-line.
  write:      wa_it-pernr,
              wa_it-dn_name,
              wa_it-begda,
              wa_it-endda,
              h_dat_x.
endform.
