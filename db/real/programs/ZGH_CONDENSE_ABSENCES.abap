*&----------------------------------------------------------------
*
*& Report  ZGH_CONDENSE_ABSENCES
*
*&
*
*&----------------------------------------------------------------
*
*&
*
*&
*
*&----------------------------------------------------------------
*


REPORT  ZGH_CONDENSE_ABSENCES   line-size 137.

infotypes: 0001,
           0002,
           0003,
           2001.

tables: pernr.

types:     begin of st_p2001,
              b_delete type c,
              b_modify type c,
              d_endda type d,
              awtxt type awtxt,
              itf_p0001 type p0001,
              itf_p0002 type p0002,
              itf_p2001 type p2001,
            end of st_p2001,
            begin of pernr_mark,
              persnr type persno,
              b_modify type c,
            end of pernr_mark.

data: it_bdc type table of bdcdata,
      wa_bdc type bdcdata,
      wa_params type ctu_params,
      it_bdcerror TYPE TABLE OF BDCMSGCOLL,
      wa_bdcerror type bdcmsgcoll,
      wa_t100 like t100,
      laenge type i,
      b_error type c.

data: it_p2001 type table of st_p2001
        with non-unique key itf_p2001-pernr
                            itf_p2001-awart
                            itf_p2001-endda
                            itf_p2001-begda,
      wa_p2001 type st_p2001,
      wa_old_p2001 type st_p2001,
      it_pernr type table of pernr_mark,
      wa_pernr type pernr_mark.

data:  h_dat type d,
       h_idx type i,
       h_dat_x(10) type c,
       count_abs type i,
       count_mod type i,
       count_del type i,
       count_err type i,
       dn_name(40) type c,
       wa_text(80) type c.



select-options: abwart for p2001-awart.

parameter:  testlauf   type c as checkbox  default 'X',
            allabw     type c as checkbox  DEFAULT SPACE.


*--------------------------------
* Standardinclude f r GHs Reports
*--------------------------------
include zgh_include.

*--------------------------------
* Initialisierung
*--------------------------------
initialization.
  clear it_p2001[].
  clear it_p2001.
  clear it_pernr[].
  clear it_pernr.
  clear wa_pernr.
  clear count_err.

  perform start.
*--------------------------------
* Dienstnehmer einlesen
*--------------------------------
get pernr.
  perform progress using 'Einlesen der Dienstnehmerdaten'.
  clear wa_p2001.

  rp_provide_from_last p0001 space pn-begda pn-endda.
  rp_provide_from_last p0002 space pn-begda pn-endda.

  move-corresponding p0001 to wa_p2001-itf_p0001.
  move-corresponding p0002 to wa_p2001-itf_p0002.
  move wa_p2001-itf_p0002-pernr to wa_pernr.
  append wa_pernr to it_pernr.

LOOP AT P2001 WHERE BEGDA LE PN-ENDDA
                              AND ENDDA GE PN-BEGDA
                              AND awart IN ABWART.
    clear: wa_p2001-b_delete, wa_p2001-b_modify,
           wa_p2001-itf_p2001, wa_p2001-awtxt.

    move-corresponding p2001 to wa_p2001-itf_p2001.
    move wa_p2001-itf_p2001-endda to wa_p2001-d_endda.
    PERFORM PROVIDE_AWART_TEXT
                USING
                   wa_p2001-itf_p2001-awart
                   wa_p2001-itf_p0001-werks
                   wa_p2001-itf_p0001-btrtl.
    if sy-subrc = 0.
      move wa_awtxt-atext to wa_p2001-awtxt.
    endif.
    append wa_p2001 to it_p2001.
endloop.

*--------------------------------
*
*--------------------------------
end-of-selection.
  sort it_p2001.

  clear wa_old_p2001.
  loop at it_p2001 into wa_p2001 where itf_p2001-alldf = 'X'.
    perform progress
      using 'Vergleichen der Abwesenheitsbuchungen'.

    if wa_old_p2001 is initial.
      "ERSTER SATZ KANN NICHT ZU  NDERN SEIN ->
      "SPEICHERN IN VERGLEICHSPUFFER
      move wa_p2001 to wa_old_p2001.
      "h_idx SICHERT DEN TABELLENINDEX DES VORG NGERSATZES
      move sy-tabix to h_idx.
    else.
      h_dat = wa_old_p2001-itf_p2001-endda + 1.
      "BEI GLEICHER ABWESENHEITSART UND GLEICHER PERSNR
      "UND BEGINNDATUM AM FOLGENDEN TAG
      if  wa_p2001-itf_p2001-pernr = wa_old_p2001-itf_p2001-pernr
      and wa_p2001-itf_p2001-awart = wa_old_p2001-itf_p2001-awart
      and h_dat = wa_p2001-itf_p2001-begda.
        "WIRD DAS ENDEDATUM DES VORG NGERSATZES AUF
        "DAS ENDEDATUM DES AKTUELLEN SATZES GE NDERT
        move wa_p2001-itf_p2001-endda
          to wa_old_p2001-itf_p2001-endda .
        "DER VORG NGERSATZ WIRD ZU  NDERND MARKIERT
        move 'X' to wa_old_p2001-b_modify.
        modify it_p2001 from wa_old_p2001 index h_idx.
        "DER AKTUELLE SATZ WIRD ZU L SCHEND MARKIERT
        move 'X' to wa_p2001-b_delete.
        modify it_p2001 from wa_p2001.
      else.
        "KEINE  NDERUNG N TIG
        move wa_p2001 to wa_old_p2001.
        move sy-tabix to h_idx.
      endif.
    endif.
  endloop.

  loop at it_p2001 into wa_p2001.
    add 1 to count_abs.
    if wa_p2001-b_modify = 'X'.
      "ZU MODIFIZIERENDE DN MARKIEREN UND AUSLISTEN
      read table it_pernr into wa_pernr
        with table key persnr = wa_p2001-itf_p0002-pernr
        b_modify = ' '.
      if sy-subrc = 0.
        wa_pernr-b_modify = 'X'.
        modify it_pernr from wa_pernr index sy-tabix.
      endif.
      add 1 to count_mod.
      perform listausgabe.
    endif.
    if wa_p2001-b_delete = 'X'.
      "ZU MODIFIZIERENDE DN MARKIEREN UND AUSLISTEN
      read table it_pernr into wa_pernr
        with table key persnr = wa_p2001-itf_p0002-pernr
        b_modify = ' '.
      if sy-subrc = 0.
        wa_pernr-b_modify = 'X'.
        modify it_pernr from wa_pernr index sy-tabix.
      endif.
      add 1 to count_del.
      perform listausgabe.
    endif.
    if wa_p2001-b_delete = space
      and wa_p2001-b_modify = space
      and allabw <> space.
      "RESTLICHE ABWESENHEITSARTEN NUR AUSLISTEN
      "WENN GEW NSCHT
      perform listausgabe.
    endif.

  endloop.
  uline.
  write:  count_abs, 'Abwesenheit(en) gefunden, davon sind ',
          count_mod , ' zu  ndern und ', count_del,
          'zu l schen'.
  uline.
  if testlauf = 'X'.
    skip.
    write: at 20 'Keine  nderungen durchgef hrt (Testlauf)'.
    uline.
  else.
    perform batch_inp.
  endif.

*-----------------------------------------------------------------
*       FORM batch_inp
*
*-----------------------------------------------------------------
*       ........
*
*-----------------------------------------------------------------
form batch_inp.
  clear count_del.
  clear count_mod.
  "NUR ZU MODIFIZIERENDE DN BEARBEITEN
  loop at it_pernr into wa_pernr where b_modify = 'X'.
    perform progress using 'Durchf hrung der Modifikationen'.

    "ZUERST L SCHEN
    loop at it_p2001 into wa_p2001
        where itf_p2001-pernr = wa_pernr-persnr and
               b_delete = 'X'.
      add 1 to count_del.
      clear it_bdc[].
      clear it_bdc.
      clear wa_bdc.
      wa_bdc-program = 'SAPMP50A'.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = 'X'.
      wa_bdc-fnam = 'RP50G-PERNR'.
      wa_bdc-fval = wa_p2001-itf_p2001-pernr.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-CHOIC'.
      wa_bdc-fval = '2001'.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-BEGDA'.
      PERFORM CONV_DATE USING
        wa_p2001-itf_p2001-begda CHANGING h_dat_x.
      wa_bdc-fval = h_dat_x.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-ENDDA'.
      PERFORM CONV_DATE USING
        wa_p2001-itf_p2001-endda CHANGING  h_dat_x.
      wa_bdc-fval = h_dat_x.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-SUBTY'.
      wa_bdc-fval = wa_p2001-itf_p2001-subty.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'BDC_OKCODE'.
      wa_bdc-fval = '=DEL'.
      append wa_bdc to it_bdc.
      wa_bdc-program = 'MP200000'.
      wa_bdc-dynpro  = 2002.
      wa_bdc-dynbegin = 'X'.
      wa_bdc-fnam = 'BDC_OKCODE'.
      wa_bdc-fval = '=UPDL'.
      append wa_bdc to it_bdc.

      perform transaction.
      if b_error = 'X'.
        subtract 1 from count_del.
      endif.

    endloop.




    loop at it_p2001 into wa_p2001
        where itf_p2001-pernr = wa_pernr-persnr and
        b_modify = 'X'.
      clear it_bdc[].
      clear it_bdc.
      clear wa_bdc.
      add 1 to count_mod.
      wa_bdc-program = 'SAPMP50A'.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = 'X'.
      wa_bdc-fnam = 'RP50G-PERNR'.
      wa_bdc-fval = wa_p2001-itf_p2001-pernr.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-CHOIC'.
      wa_bdc-fval = '2001'.
      append wa_bdc to it_bdc.
      wa_bdc-program = 'SAPMP50A'.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-BEGDA'.
      PERFORM CONV_DATE USING
        wa_p2001-itf_p2001-begda CHANGING h_dat_x.
      wa_bdc-fval = h_dat_x.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-ENDDA'.
      PERFORM CONV_DATE USING wa_p2001-d_endda CHANGING h_dat_x.
      wa_bdc-fval = h_dat_x.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'RP50G-SUBTY'.
      wa_bdc-fval = wa_p2001-itf_p2001-subty.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 1000.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'BDC_OKCODE'.
      wa_bdc-fval = '=MOD'.
      append wa_bdc to it_bdc.
      wa_bdc-program = 'MP200000'.
      wa_bdc-dynpro  = 2002.
      wa_bdc-dynbegin = 'X'.
      wa_bdc-fnam = 'P2001-ENDDA'.
      PERFORM CONV_DATE USING
        wa_p2001-itf_p2001-endda CHANGING h_dat_x.
      wa_bdc-fval = h_dat_x.
      append wa_bdc to it_bdc.
      wa_bdc-dynpro  = 2002.
      wa_bdc-dynbegin = ' '.
      wa_bdc-fnam = 'BDC_OKCODE'.
      wa_bdc-fval = '=UPD'.
      append wa_bdc to it_bdc.

      perform transaction.
      if b_error = 'X'.
        subtract 1 from count_mod.
      endif.
    endloop.
  endloop.

  uline.
  format color col_total.
  write:   count_mod, 'Abwesenheit(en) ge ndert   ',
           count_del, 'Abwesenheit(en) gel scht   ',
           count_err, 'Fehler aufgetreten'.
  format reset.
  uline.

endform.

*-----------------------------------------------------------------
*       FORM listausgabe
*-----------------------------------------------------------------
*       ........
*-----------------------------------------------------------------
form listausgabe.
  PERFORM DN_NAME_C
              USING
                 wa_p2001-itf_p0002-nachn
                 wa_p2001-itf_p0002-vorna
                 DN_NAME.
  if wa_p2001-b_modify = 'X'.
    PERFORM CONV_DATE USING wa_p2001-d_endda
               CHANGING h_dat_x.
  else.
    clear h_dat_x.
  endif.
  new-line.
  if wa_p2001-b_delete = 'X'.
    format color col_positive.
  endif.
  if wa_p2001-b_modify = 'X'.
    format color col_heading.
  endif.
  write:    wa_p2001-b_delete as checkbox input off,
              at 5 wa_p2001-b_modify as checkbox input off,
              at 10 wa_p2001-itf_p0002-pernr,
              dn_name,
              wa_p2001-itf_p2001-begda,
              wa_p2001-itf_p2001-endda,
              h_dat_x,
              wa_p2001-itf_p2001-awart,
              wa_p2001-awtxt.
  format reset.
endform.

*---------------------------------------------------------------------*
*       FORM transaction                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form transaction.
  clear wa_params.
  clear wa_bdcerror.
  clear it_bdcerror[].
  clear it_bdcerror.
  clear b_error.
  wa_params-dismode = 'N'.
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
