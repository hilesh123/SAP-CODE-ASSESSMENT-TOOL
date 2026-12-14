************************************************************************
report rfindex message-id fb line-size 160 no standard page heading.
************************************************************************
tables: bkpf, bseg, bsis, bsas, bsid, bsad, bsik, bsak, t001, skb1,
        lfb1, knb1, tbsl, rfblg, t009, glt0, knc1, lfc1, knc3, lfc3,
        t001a, t881, t882, t030, ska1, trdir, DD07T, kna1, lfa1.

************************************************************************
*                         RFINDEX aus ALR
*                          02.03.2000
*                        by Rainer Soltek                              *
*                       SAP Release >= 4.0 (3.1)                       *
************************************************************************
*      Please make the following adjustments if necessary:
*      Release 3.0*:
*   !  Try to compile and if it doesn't work
*      Insert/delete Coding blocks marked with '3.0' and '4.0'
*      Reason: In 3.0 there's no field Bseg-xnegp
*      Release <= 4.0:
*   !  Insert/Delete Coding blocks marked with '4.0'
*       and try to compile them.

************************************************************************
*      General restrictions:
*    -Fixpoint arithmetic in the reports attributes must be switched off
*    -Don't forget to copy text-elements otherwise compiling errors    *
*     may occur                                                        *
************************************************************************
*                Types Variables and Constants                         *
************************************************************************
*      ------------  declare types here  ---------------

* ----- begin of delete block <= 4.0 -----
  data: huge_amount type Wertv13.             " <-- insert asteric 4.0
* ------ end of delete block <= 4.0 ------
* ----- begin of insert block <= 4.0 -----
*   data: huge_amount LIKE RGVALUE-WERTV10.   " <-- remove asteric 4.0
* ------ end of insert block <= 4.0 ------
* ******************************************************************** *
types:
*      Used for internal SKB1, must be read for any new companycode.
       begin of ty_skb1,
          saknr like skb1-saknr,
          xopvw like skb1-xopvw,
          xkres like skb1-xkres,
          mitkz like skb1-mitkz,
          xbilk like ska1-xbilk,
          zuawa like skb1-zuawa,
          xsalh like skb1-xsalh,
          wmeth like skb1-wmeth,
       end of ty_skb1,
*      Used for internal KNB1, must be read for any new companycode.
       begin of ty_knb1,
         kunnr like bseg-kunnr,
       end of ty_knb1,
*      Used for internal LFB1, must be read for any new companycode.
       begin of ty_lfb1,
         lifnr like bseg-lifnr,
       end of ty_lfb1,
*      Used for Period/Postingdate scheck.
       begin of ty_monat,
          gjahr like bkpf-gjahr,
          monat like bkpf-monat,
          fiday like bkpf-budat,
          laday like bkpf-budat,
       end of ty_monat,
*      Used for Ty_error_log
       begin of tt_error,
          check  type i,
          error  type i,
          create type i,
          delete type i,
          update type i,
          modify type i,
          clear  type i,
       end of tt_error,
*      Used  for structured Error Output
       begin of ty_error_log,
          bsis type tt_error,
          bsas type tt_error,
          bsid type tt_error,
          bsad type tt_error,
          bsik type tt_error,
          bsak type tt_error,
          bseg type tt_error,
          bkpf type tt_error,
       end of ty_error_log,
*      Used for Zero-balance check
       begin of ty_currency,
         dmbtr like huge_amount, "glt0-hsl01,  "bseg-dmbtr,
         dmbe2 like huge_amount, "  "bseg-dmbe2,
         dmbe3 like huge_amount, "  "bseg-dmbe3,
         wrbtr like huge_amount, "  "bseg-wrbtr,
       end of ty_currency,
*      Used for Clearing check
       begin of ty_clear,
         koart like bseg-bukrs,
         bukrs like bseg-bukrs,
         konto like bseg-hkont,
         hkont like bseg-hkont,
         gsber like bseg-gsber,
         umsks like bseg-umsks,
         umskz like bseg-umskz,
         augdt like bseg-augdt,
         augbl like bseg-augbl,
         pswsl like bseg-pswsl,
         dmbtr like huge_amount,
         dmbe2 like huge_amount,
         dmbe3 like huge_amount,
         pswbt like huge_amount,
         arcnt type i,
         ebseg type i,
       end of ty_clear,
*      Used for Clearing Check
       begin of ty_clear_sako,
*         hkont like bseg-hkont,
         gsber like bseg-gsber,
         pswsl like bseg-pswsl,
         augdt like bseg-augdt,
         augbl like bseg-augbl,
         dmbtr like huge_amount,
         dmbe2 like huge_amount,
         dmbe3 like huge_amount,
         pswbt like huge_amount,
         arcnt type i,
         mbseg type i,
         rbseg type i,
       end of ty_clear_sako,
*      Used for Clearing Check
       begin of ty_clear2,
         bstat like bkpf-bstat,
         koart like bseg-bukrs,
         bukrs like bseg-bukrs,
         konto like bseg-hkont,
         hkont like bseg-hkont,
         kunnr like bseg-kunnr,
         lifnr like bseg-lifnr,
         gsber like bseg-gsber,
         umsks like bseg-umsks,
         umskz like bseg-umskz,
         augdt like bseg-augdt,
         augbl like bseg-augbl,
         belnr like bseg-belnr,
         gjahr like bseg-gjahr,
         buzei like bseg-buzei,
         pswsl like bseg-pswsl,
         shkzg like bseg-shkzg,
         dmbtr like bseg-dmbtr,
         dmbe2 like huge_amount,
         dmbe3 like huge_amount,
         pswbt like huge_amount,
         xarch like bsis-xarch,
         arcnt type i,
         ebseg type i,
       end of ty_clear2,
*      Used for Clearing Check
       begin of ty_clear3,
          ikey  type ty_clear,
          ibseg type ty_clear2,
          index type ty_clear2,
       end of ty_clear3,
*      Doc key fields
       begin of ty_beln,
         bukrs like bseg-bukrs,
         belnr like bseg-belnr,
         gjahr like bseg-gjahr,
         ertxt(100) type c,
       end of ty_beln,
*      Used for Output of X_BSEG-Errors
       begin of ty_bsegerror,
         bukrs like bseg-bukrs,
         belnr like bseg-belnr,
         gjahr like bseg-gjahr,
         buzei like bseg-buzei,
         recon like bseg-zuonr,
         konto like bseg-hkont,
         estng(100) type c,
         umsks like bseg-umsks,
         umskz like bseg-umskz,
         augdt like bseg-augdt,
         augbl like bseg-augbl,
         zuonr like bseg-zuonr,
         dmbtr like huge_amount,
         wrbtr like huge_amount,
         pswbt like huge_amount,
         zbseg like bseg,
         ybseg like bseg,
       end of ty_bsegerror,
*      Used for Docs/Transaction Figures
       begin of ty_trans,
         accnt like bseg-hkont,
         rldnr like glt0-rldnr,
         shbkz like knc3-shbkz,
         gsber like bseg-gsber,
         gjahr like bseg-gjahr,
         monat like bkpf-monat,
         pswsl like bseg-pswsl,
         tslsb like huge_amount,
         hslsb like huge_amount,
         kslsb like huge_amount,
         tslhb like huge_amount,
         hslhb like huge_amount,
         kslhb like huge_amount,
         tslsv like huge_amount,
         hslsv like huge_amount,
         kslsv like huge_amount,
         tslhv like huge_amount,
         hslhv like huge_amount,
         kslhv like huge_amount,
         tslsd like huge_amount,
         hslsd like huge_amount,
         kslsd like huge_amount,
         tslhd like huge_amount,
         hslhd like huge_amount,
         kslhd like huge_amount,
         iiale type i,
       end of ty_trans,
*      Used for Repair of Transaction Figures
       begin of ty_reptr,
         name  like bseg-bukrs,
         bukrs like bseg-bukrs,
         accnt like bseg-hkont,
         rldnr like glt0-rldnr,
         shbkz like knc3-shbkz,
         gsber like bseg-gsber,
         gjahr like bseg-gjahr,
         monat like bkpf-monat,
         shkzg like bseg-shkzg,
         pswsl like bseg-pswsl,
         delta like huge_amount,
         rpmax like glt0-rpmax,
       end of ty_reptr,
*      Association of Bseg-dmbe2/3 and Ledger
       begin of ty_curtab,
         rldnr like glt0-rldnr,
         usetsl type i,
         usehsl type i,
         useksl type i,
         map1 type i,
         map2 type i,
         map3 type i,
         curr1 like t882-curr1,
         curr2 like t882-curr2,
         curt1 like t001a-curtp,
         curt2 like t001a-curtp,
       end of ty_curtab,
       begin of ty_f070_bseg,
        shkzg like bseg-shkzg,
*       ----- Begin of delete block <= 3.0 -----
        xnegp like bseg-xnegp,    " <-- insert asteric  3.0
*       ------ end of delete block <= 3.0 ------
        umskz like bseg-umskz,
        xumsw like bseg-xumsw,
        koart like bseg-koart,
        pswsl like bseg-pswsl,
        gsber like bseg-gsber,
        hkont like bseg-hkont,
        kunnr like bseg-kunnr,
        lifnr like bseg-lifnr,
        pswbt like bseg-pswbt,
        wrbtr like bseg-wrbtr,
        dmbtr like bseg-dmbtr,
        dmbe2 like bseg-dmbe2,
        dmbe3 like bseg-dmbe3,
       end of ty_f070_bseg,
       begin of ty_f070_bkpf,
        belnr like bkpf-belnr,
        gjahr like bkpf-gjahr,
        cpudt like bkpf-cpudt,
        cputm like bkpf-cputm,
        monat like bkpf-monat,
        bukrs like bkpf-bukrs,
       end of ty_f070_bkpf,
      begin of ty_bsxx,
        gjahr like bsis-gjahr,
        accnt like bsis-hkont,
        umskz like bsik-umskz,
        gsber like bsis-gsber,
        shkzg like bsis-shkzg,
        bschl like bsis-bschl,
        monat like bsis-monat,
        pswsl like bsis-pswsl,
        xnegp like bsis-xnegp,
        xumsw like bseg-xumsw,
        pswbt like huge_amount,
        dmbtr like huge_amount,
        dmbe2 like huge_amount,
        dmbe3 like huge_amount,
        iiale type i,
      end of ty_bsxx,
      begin of ty_err_f190,
        koart like bseg-koart,
        accnt like bseg-hkont,
        ermsg(50) type c,
      end of ty_err_f190,
      begin of ty_ops,
       accnt like bseg-hkont,
       umskz like bseg-umskz,
       hkont like bseg-hkont,
       dmbtr like huge_amount,
       iiale type i,
       end of ty_ops,
      begin of ty_waers,
        HW1 like bkpf-waers,
        HW2 like bkpf-waers,
        HW3 like bkpf-waers,
      end of ty_waers.
* cb
* interne tabelle f r das hervorheben der wichtigsten felder
* f r die verschiedenen optionen (X_BSEG etc.)

data: begin of i_highlight occurs 100,
      choice(10),
      dyn_field(10),
      end of i_highlight.

* interne tabelle in der alle angew hlten optionen gespeichert
* werden
data : begin of choice_tab occurs 10,
       choice(10),
       end of choice_tab.
*cb

************************************************************************
*    -------------------     Constants   ------------------------      *
constants:
      true type i value 1,
      false type i value 0,
      c_progress_small type i value 100,
      c_progress_large type i value 1000,
      e_index_ok type i value 0,
      e_index_zuonr type i value 1,
      e_index_noindex type i value 4,
      c_max type i value 1000,
      c_init_accnt_no like bseg-hkont value 'ASDWQAS',
      c_f070(9) type c value 'Documents',
      c_f190(9) type c value 'Indexes',
      c_fbila(9) type c value 'Balance'.
************************************************************************
*      --------------   Define global data here  -------------------   *
data:
      it001 like t001 occurs 20 with header line,  " <-- Buchungskreise
      itbsl like tbsl occurs 20 with header line,  " <-- Posting Keys
      no_ty_bsegerror type ty_bsegerror,"<-- Dummyvariable f r structure
      tmonat type ty_monat occurs 10 with header line, " <-- Periodenver
      no_ty_clear type ty_clear, " <-- DUMMYVARIABLE F R STRUCTURE ...
      no_ty_clear3 type ty_clear3, " <-- DUMMYVARIABLE F R STRUCTURE ...
      no_ty_ops type ty_ops occurs 0 with header line,
      bseg_written type i value 0, " <-- Hilfsvariable f r Listausgabe
      account_written,  " <-- Hilfsvariable f r Listausgabe
      expert, " <-- Expertenmodus
      h_clear type ty_clear, " <-- Hidebereich f r Ausgleichsvorg nge
      h_beln type ty_beln, " <--  Hidebereich f r Call Tr. FB03
      h_beln2 type ty_beln, " <--  Hidebereich f r Call Tr. FB03
      no_skb1 type ty_skb1, " <-- DUMMYVARIABLE F R STRUCTURE ...
      no_knb1 type ty_knb1, " <-- DUMMYVARIABLE F R STRUCTURE ...
      no_lfb1 type ty_lfb1, " <-- DUMMYVARIABLE F R STRUCTURE ...
      no_curtab type ty_curtab,  " <-- DUMMYVARIABLE F R STRUCTURE ...
      no_err_f190 type ty_err_f190 occurs 0 with header line,
*      tcurtab type ty_curtab occurs 0 with header line,
      string100(100), " <-- Dummyvariable f r like
      odd type i,
      starttime like sy-uzeit,
      tvz type ty_trans occurs 0 with header line, " <-- Dummy f. VZ
      tdelta type ty_reptr occurs 0 with header line, "<-- Rep. VZ
      excute_tr type i,
      Tab_name_input like dd02l-tabname occurs 10 with header line,
      no_clear_sako type ty_clear_sako.

************************************************************************
selection-screen begin of block 001 with frame title text-002.
  selection-screen begin of line.
    selection-screen position 1.
    parameters: x_bseg as checkbox modif id kil.
    selection-screen comment 4(20) text-010.

    selection-screen position 25.
    parameters: x_index as checkbox modif id kil.
    selection-screen comment 28(20) text-011.

    selection-screen position 50.
    parameters: x_rfblg as checkbox modif id kil.
    selection-screen comment 53(21) text-012.
  selection-screen end of line.
  selection-screen begin of line.

    selection-screen position 1.
    parameters: x_heade as checkbox modif id kil.
    selection-screen comment 4(17) text-013.

    selection-screen position 25.
    parameters: x_clear as checkbox modif id kil.
    selection-screen comment 28(15) text-014.

    selection-screen position 50.
    parameters: x_f070 as checkbox modif id kil.
    selection-screen comment 53(24) text-021.

  selection-screen end of line.

  selection-screen begin of line.

    selection-screen position 1.
    parameters: x_f190 as checkbox modif id kil.
    selection-screen comment 4(18) text-022.

    selection-screen position 25.
    parameters: x_opdate as checkbox modif id kil.
    selection-screen comment 28(18) text-023.

    selection-screen position 50.
    parameters: x_duplic as checkbox modif id kil.
    selection-screen comment 53(20) text-024.

  selection-screen end of line.
  selection-screen begin of line.
    selection-screen position 1.
    parameters: x_bila as checkbox modif id kil.
    selection-screen comment 4(20) text-025.
    selection-screen position 25.
*    parameters: x_count no-display modif id kil.
*    selection-screen comment 28(20) text-026.

  selection-screen end of line.


selection-screen end of block 001.

* check or Repair mode
selection-screen begin of block 005 with frame title text-005.
    parameters: repair as checkbox modif id inc,
                x_delind as checkbox modif id inc,
                x_delhd as checkbox modif id inc,
                x_repvz as checkbox modif id inc.
selection-screen end of block 005.

* Protocoll details
selection-screen begin of block 007 with frame title text-007.

 selection-screen begin of line.
  selection-screen position 1.
  parameters: protox radiobutton group 0009 default 'X'.
  selection-screen comment 3(14) text-015.
  selection-screen position 25.
  parameters: protoc radiobutton group 0009.
  selection-screen comment 27(8) text-016.
  selection-screen position 50.
  parameters: protos radiobutton group 0009.
  selection-screen comment 52(12) text-017.
 selection-screen end of line.

selection-screen end of block 007.
selection-screen begin of block 002 with frame title text-001.
select-options: p_bukrs for bseg-bukrs memory id BUK,
                p_gjahr for bseg-gjahr memory id GJR,
                p_monat for bkpf-monat,
                p_budat for bkpf-budat,
                p_cpudt for bkpf-cpudt,
                p_waers for bkpf-waers,
                p_blart for bkpf-blart.

selection-screen end of block 002.
* Check from bseg -> Index
selection-screen begin of block 003 with frame title text-006.
select-options: p_belnr for bseg-belnr,
                p_xblnr for bkpf-xblnr.

selection-screen end of block 003.
* Check from account to bseg
selection-screen begin of block 004 with frame title text-004.
  parameters x_sako as checkbox.
  select-options p_hkont for skb1-saknr memory id SAK.
  parameters x_debi as checkbox.
  select-options p_kunnr for knb1-kunnr memory id KUN.
  parameters x_kredi as checkbox.
  select-options p_lifnr for lfb1-lifnr memory id LIF.
selection-screen skip.
 selection-screen begin of line.
  selection-screen position 1.
  parameters: p_any radiobutton group 0010 default 'X'.
  selection-screen comment 3(9) text-018.
  selection-screen position 25.
  parameters: p_oi radiobutton group 0010.
  selection-screen comment 27(10) text-019.
  selection-screen position 50.
  parameters: p_cl radiobutton group 0010.
  selection-screen comment 52(13) text-020.
 selection-screen end of line.
selection-screen end of block 004.
* for Clearing_check
selection-screen begin of block 008 with frame title text-008.
      select-options: p_augbl for bseg-augbl,
                      p_augdt for bseg-augdt,
                      p_gsber for bseg-gsber,
                      p_pswsl for bseg-pswsl,
                      p_umsks for bseg-umsks,
                      p_umskz for bseg-umskz.
      parameters: c_bseg as checkbox.
selection-screen end of block 008.


* -------------------------------------------------------------------- *
* macro for highlightening of screen-fields
* s. initialization event.
* -------------------------------------------------------------------- *
define highlight.

i_highlight-choice = '&1'.     " ausgew hlte option
* -----------------------
i_highlight-dyn_field = '&2'.   " 1. relevantes feld
append i_highlight .
i_highlight-dyn_field = '&3'.
append i_highlight .
i_highlight-dyn_field = '&4'.
append i_highlight .
i_highlight-dyn_field = '&5'.   " 4. relevantes feld
append i_highlight .

end-of-definition.


* -------------------------------------------------------------------- *
*                            Events                                    *
* -------------------------------------------------------------------- *
* -------------------------------------------------------------------- *
*                            Initialization                            *
* -------------------------------------------------------------------- *

* cb
initialization.

select single * from trdir where NAME = sy-REPID.
if sy-subrc = 0.
  if trdir-FIXPT = 'X'.
       clear trdir-FIXPT.
       update trdir.
       commit work.
       message a000 with 'Fixp. arithmetic deactivated, regen. report'.
     exit.
  endif.
endif.

* aufruf des makros 'highlight':
* highlight 'FLAG' '1. relevantes Feld' ... '4. relevantes Feld'
* immer nur 4 relevante Felder angeben, Rest mit P_DUMMY auff llen !
* makro eventuell  fters aufrufen !
*
* das makro muss f r alle optionen aufgerufen werden die
* die funktionalit t des hervorhebens haben sollen.
* ausserdem muss die routine 'MAKE_YOUR_CHOICE' angepasst werden.

highlight x_bseg p_bukrs p_belnr p_gjahr p_monat.
highlight x_bseg p_debi p_kredi p_sako p_budat.
highlight x_bseg p_cpudt p_waers p_xblnr p_xblnr.
highlight x_bseg p_blart p_dummy p_dummy p_dummy.

highlight x_f190 p_bukrs p_gjahr p_monat p_sako.
highlight x_f190 p_debi p_kredi p_dummy p_dummy.

highlight x_f070 p_bukrs p_gjahr p_monat p_sako.
highlight x_f070 p_debi p_kredi p_dummy p_dummy.

highlight x_bila p_bukrs p_gjahr p_monat p_sako.
highlight x_bila p_debi p_kredi p_dummy p_dummy.

highlight x_index p_bukrs p_gjahr p_monat p_sako.
highlight x_index p_debi p_kredi p_belnr p_dummy.

highlight x_opdate p_bukrs p_gjahr p_monat p_dummy.
highlight x_opdate p_sako p_debi p_kredi p_dummy.

highlight x_rfblg p_bukrs p_gjahr p_belnr p_dummy.

highlight x_heade p_bukrs p_gjahr p_belnr p_xblnr.
highlight x_heade p_monat p_budat p_cpudt p_waers.
highlight x_heade p_blart  p_dummy p_dummy p_dummy.

highlight x_clear p_sako p_debi p_kredi c_bseg.
highlight x_clear p_bukrs p_gsber p_pswsl p_dummy.
highlight x_clear p_augbl p_augdt p_umsks p_umskz.

highlight x_duplic p_bukrs p_gjahr p_monat p_sako.
highlight x_duplic p_debi p_kredi p_belnr p_dummy.

sort i_highlight by choice.

* die routine 'MAKE_YOUR_CHOICE' muss angepasst werden !
* nicht vergessen !

*cb

************************************************************************
* ----------------- AT SELECTION-SCREEN OUTPUT ----------------------- *
************************************************************************
at selection-screen output.
   loop at screen.
        if screen-group1 = 'INC'.
           if expert = true.
              screen-invisible = false.
           else.
              screen-invisible = true.
           endif.
           modify screen.
        endif.
*----------------------------------------------------------
* cb  logik f r das hervorheben relevanter eingabefelder
*----------------------------------------------------------
* 'normale' darstellung einschalten f r alle felder...
       screen-intensified = false.
       screen-display_3d =  false.
       modify screen.

loop at choice_tab.        " interne tabelle in der alle optionen
                            " (x_bseg etc. ) gespeichert werden.
loop at i_highlight where choice eq choice_tab-choice.
      if screen-name cs i_highlight-dyn_field.
*     'besondere' darstellung ein !
*      funktioniert nicht f r checkboxes und radiobuttons....
      screen-display_3d = true.
      screen-intensified = true.
      modify screen.     " nicht vergessen !
      endif.
endloop. " of loop at i_highlight.
endloop. " of loop at choice_tab.
*----------------------------------------------------------------
* cb  ende der logik f r das hervorheben relevanter eingabefelder
*----------------------------------------------------------------
* cb
   endloop.
at selection-screen on p_bukrs.
select single bukrs into t001-bukrs from t001 where bukrs in p_bukrs.
if sy-subrc ne 0.
   message e000 with 'Company Code does not exsist'.
endif.

************************************************************************
* ------------------ AT LINE-SELECTION ------------------------------- *
************************************************************************
at line-selection.
  clear h_clear.
  clear h_beln2.
  clear excute_tr.
  case sy-lsind.
  when 1.
    read line sy-lilli index sy-listi.
    perform line_selection_1.
  when 2.
    perform line_selection_2.
  endcase.

************************************************************************
* ----------------- AT SELECTION-SCREEN ------------------------------ *
************************************************************************
 at selection-screen.
   perform set_expert changing expert.
* cb
   perform make_your_choice.
* cb
************************************************************************
* ----------------- AT START-OF-SELECTION ---------------------------- *
* ---------------- (Start of main program) --------------------------- *
************************************************************************
start-of-selection.
* -------------------------------------------------------------------- *
*                    Check repair flags
* -------------------------------------------------------------------- *
  data ret type i.
  perform want_repair changing ret.
  if ret = false.
    exit.
  endif.
  get time field starttime.
* -------------------------------------------------------------------- *
*               Fill Company code table (IT001)                        *
* -------------------------------------------------------------------- *
  perform fill_it001.
*  PERFORM CHECK_AUTHORITY_IT001 CHANGING RET.
*  IF RET = FALSE.
*    EXIT.
*  ENDIF.

* Start_off
* -------------------------------------------------------------------- *
*                  Check from BSEG to Account
* -------------------------------------------------------------------- *
  if x_bseg = 'X' or x_heade = 'X'.
    perform bseg_vs_index.
  endif.
* -------------------------------------------------------------------- *
*                  Check from Account to BSEG                          *
* -------------------------------------------------------------------- *
  if x_index = 'X'.
    perform index_vs_bseg.
  endif.
* -------------------------------------------------------------------- *
*                  Check from RFBLG to BKPF                            *
* -------------------------------------------------------------------- *
  if x_rfblg = 'X'.
    if  sy-dbsys ne 'ORACLE' or sy-SAPRL le '31I'.
      perform rfblg_vs_bkpf.
    else.
      perform rfblg_vs_bkpf_fast.
    endif.
  endif.
* -------------------------------------------------------------------- *
*                  Check Clearings                                     *
* -------------------------------------------------------------------- *
  if x_clear = 'X'.
    perform clearing_check.
  endif.
* -------------------------------------------------------------------- *
*                  Check Bseg - Transaction Figures                    *
* -------------------------------------------------------------------- *
  if x_f070 = 'X'.
    perform f070.
  endif.
* -------------------------------------------------------------------- *
*                  Check Index - Transaction Figures                   *
* -------------------------------------------------------------------- *
  if x_f190 = 'X'.
    perform f190.
  endif.
* -------------------------------------------------------------------- *
*                  Check Open items at date                            *
* -------------------------------------------------------------------- *
  if x_opdate = 'X'.
    perform offene_posten.
  endif.
* -------------------------------------------------------------------- *
*                  Find duplicate Indexes                              *
* -------------------------------------------------------------------- *
  if x_duplic = 'X'.
    perform duplicate_indexes.
  endif.
* -------------------------------------------------------------------- *
* Check Balance and find missing account master data
* -------------------------------------------------------------------- *
if x_bila = 'X'.
    perform fbila.
endif.
* -------------------------------------------------------------------- *
* Count table entries (BKPF, RFBLG, BSIS, BSAS, BSID, BSAD, BSIK, BSAK)
* -------------------------------------------------------------------- *
* if x_count = 'X'.
*   perform count_table_entries.
* endif.

* -------------------------------------------------------------------- *
*                  Finally write program runtime                       *
* -------------------------------------------------------------------- *
get time.
new-line.
uline (24).
write:/ sy-vline, (11) 'Started at', starttime, sy-vline.
write:/ sy-vline, (11) 'Stopped at', sy-uzeit, sy-vline.
starttime = sy-uzeit - starttime.
write:/ sy-vline, (11) 'Runtime', starttime, sy-vline.
new-line.
uline (24).
* **********************************************************************
*                  End of main program                                 *
* **********************************************************************
* -------------------------------------------------------------------- *
*      Makro to append Errorstatements Index -> Bseg                   *
* -------------------------------------------------------------------- *
define append_error.
if error_line is initial.
 concatenate
   error_line
   &1
   into error_line separated by space.
 else.
 concatenate
   error_line
   &1
   into error_line separated by ', '.
 endif.
end-of-definition.

* -------------------------------------------------------------------- *
*              6 help makros to increase counts                        *
* -------------------------------------------------------------------- *
define add_any.
  if name = 'BSIS'. add 1 to p_error_log-bsis-&1.
  elseif name = 'BSAS'. add 1 to p_error_log-bsas-&1.
  elseif name = 'BSID'. add 1 to p_error_log-bsid-&1.
  elseif name = 'BSAD'. add 1 to p_error_log-bsad-&1.
  elseif name = 'BSIK'. add 1 to p_error_log-bsik-&1.
  elseif name = 'BSAK'. add 1 to p_error_log-bsak-&1.
  elseif name = 'BSEG'. add 1 to p_error_log-bseg-&1.
  elseif name = 'BKPF'. add 1 to p_error_log-bkpf-&1.
 endif.
end-of-definition.
define add_check.
  add_any check.
end-of-definition.
define add_error.
  add_any error.
end-of-definition.
define add_delete.
  add_any delete.
end-of-definition.
define add_insert.
  add_any create.
end-of-definition.
define add_update.
  add_any update.
end-of-definition.
define add_modify.
  add_any modify.
end-of-definition.

* ----------------------------------------------------------------------
*     Makro to compare single BSEG-fields with Index-fields
* ----------------------------------------------------------------------
define compare_single.
  if bseg-&1 <> p_index-&1.
     append_error '&1'.
     p_state = 'X'.
  endif.
end-of-definition.

* ----------------------------------------------------------------------
*     Makro to compare single BKPF-fields with Index-fields
* ----------------------------------------------------------------------
define compare__single.
  if b_kopf-&1 <> p_kopf-&1.
     append_error '&1'.
     if p_state is initial.
       p_state = 'X'.
     endif.
  endif.
end-of-definition.

* ----------------------------------------------------------------------
*     Makro to compare two fields
* ----------------------------------------------------------------------
define compare_double.
  if &1 <> &2.
     append_error '&1 <> &2'.
     if p_state is initial.
       p_state = 'X'.
     endif.
  endif.
end-of-definition.
* -------------------------------------------------------------------- *
*                       Index change.                                  *
* -------------------------------------------------------------------- *
define index_change.
  data str_&1&3 like string100.
  &1 (&2) from &3.
  if sy-subrc = 0.
    concatenate '&1_' &2 into str_&1&3.
    append_error str_&1&3.
    add_&1.
  else.
    concatenate '&1_' &2 '_FAILED' into str_&1&3.
    append_error str_&1&3.
  endif.
end-of-definition.

* -------------------------------------------------------------------- *
*                       Index insert.                                  *
* -------------------------------------------------------------------- *
define index_insert.
  index_change insert &1 &2.
end-of-definition.
* -------------------------------------------------------------------- *
*                       Index delete.                                  *
* -------------------------------------------------------------------- *
define index_delete.
  index_change delete &1 &2.
end-of-definition.

* -------------------------------------------------------------------- *
*                       Index update.                                  *
* -------------------------------------------------------------------- *
define index_update.
  index_change update &1 &2.
end-of-definition.

* -------------------------------------------------------------------- *
*                       Index modify.                                  *
* -------------------------------------------------------------------- *
define index_modify.
  index_change modify &1 &2.
end-of-definition.


* -------------------------------------------------------------------- *
*    Makro/Perf to output a line at 'Find missing header' (X_heade)    *
* -------------------------------------------------------------------- *
define write_error_x_heade.
  if &4 = false.
    uline (100).
    write:/ '|',
        (20) &1 color col_key no-gap,
        (76) ' ' color col_key intensified off no-gap,
        100 '|'.
    &4 = true.
  endif.
  write:/ '|',
         (20) &2 color col_normal no-gap.
  write: (1) ' ' color col_normal intensified off no-gap,
         (75) &3 color col_normal intensified off no-gap,
        100 '|'.

end-of-definition.
* -------------------------------------------------------------------- *
*                  Find duplicate Indexes (cb)
* -------------------------------------------------------------------- *
define find_duplicate_index.
data: accnt like bseg-hkont,
      odd type i value 1,
      dbcnt like sy-dbcnt,
      acctyp(9) type c,
      msg like string100.
if '&1' = 'S'.
   acctyp = 'G/L Accnt'.
elseif '&1' = 'D'.
   acctyp = 'Customer'.
elseif '&1' = 'K'.
   acctyp = 'Vendor'.
endif.
* &1    'K'      'S'     'D'      account type
* &2  'LIFNR'  'HKONT'  'KUNNR'
**** &3  'KREDI'  'SAKO'   'DEBI'  (corresponding to &2)

select  bsi&1~bukrs bsi&1~belnr  bsi&1~gjahr bsi&1~buzei bsi&1~&2
* hier muss bsi&1-&2 mit '~' stehen ! (Tile = DB-Feld)
             into (bsi&1-bukrs, bsi&1-belnr, bsi&1-gjahr, bsi&1-buzei,
                   bsi&1-&2  )
* hier muss bsi&1-&2 mit '-' stehen ! (Bindestrich = WORKAREA)
                   from bsi&1 inner join bsa&1 on
                   bsi&1~bukrs = bsa&1~bukrs and
                   bsi&1~&2    = bsa&1~&2    and  " hkont, lifnr, kunnr
                   bsi&1~gjahr = bsa&1~gjahr and
                   bsi&1~belnr = bsa&1~belnr and
                   bsi&1~buzei = bsa&1~buzei
                   where bsi&1~bukrs  in p_bukrs and
                         bsi&1~&2    in  p_&2    and
                         bsi&1~belnr in  p_belnr and
                         bsi&1~gjahr in  p_gjahr and
                         bsi&1~monat in  p_monat.
           perform execute_progress using sy-dbcnt '&2' .
* Bemerkung: beim left inner join ist vollkommen egal wo die bedingungen
* stehen, in der where klausel oder in der join-bedingung !!
if sy-dbcnt = 1.
  msg = 'comparing BSI&1 vs BSA&1'.
  perform write_dbl_index_header using msg.
endif.
if accnt ne bsi&1-&2.
   if dbcnt > 0.
     format color col_total.
     format intensified on.

     write:/ sy-vline no-gap,
             dbcnt no-gap,
           (10) 'Errors on' no-gap,
           (10)  acctyp no-gap,
           (11)  accnt no-gap,
           (36) 'Duplicate Indexes comp. BSI&1 vs BSA&1'
                                                 no-gap right-justified,

           80 sy-vline no-gap.
   endif.
   clear dbcnt.
   accnt =  bsi&1-&2.
   odd = 1.
*   new-line. uline (80).
   format color col_heading.
   format intensified on.
    write:/ sy-vline no-gap,
       (13) 'Company Code' no-gap,
        (5)  bsi&1-bukrs no-gap,
        (10)  acctyp no-gap,
       (11)  accnt no-gap,
       (39) 'Duplicate Indexes comp. BSI&1 vs BSA&1'
                                                 no-gap right-justified,
         80 sy-vline no-gap.
  format color off.
*  new-line. uline (80).
endif.
format color col_normal.
format intensified = odd.
add 1 to dbcnt.
if protox = 'X'.
  write:/ sy-vline no-gap,
     (11) bsi&1-belnr no-gap,
     (5)  bsi&1-gjahr no-gap,
     (62)  bsi&1-buzei no-gap,
       80  sy-vline no-gap.
endif.
if odd = 0.
   odd = 1.
else.
   odd = 0.
endif.
endselect.
   if dbcnt > 0.
     format color col_total.
     format intensified on.

     write:/ sy-vline no-gap,
             dbcnt no-gap,
           (10) 'Errors on' no-gap,
           (10)  acctyp no-gap,
           (11)  accnt no-gap,
           (36) 'Duplicate Indexes comp. BSI&1 vs BSA&1'
                                                 no-gap right-justified,


           80 sy-vline no-gap.
     new-line. uline (80).
   endif.

* delete workarea at the end of selection.

clear bsi&1.
format color off.
format intensified on.
end-of-definition.


define find_duplicate_index_2.
data: accnt like bseg-hkont,
      odd type i value 1,
      dbcnt like sy-dbcnt,
      acctyp(9) type c,
      count type i,
      error type i,
      msg like string100.
if '&1' = 'S'.
   acctyp = 'G/L Accnt'.
elseif '&1' = 'D'.
   acctyp = 'Customer'.
elseif '&1' = 'K'.
   acctyp = 'Vendor'.
endif.
* &1   BSIS, BSAS, BSID, BSAD, BSIK oder BSAK
* &2  'LIFNR'  'HKONT'  'KUNNR'
* &3  'KREDI'  'SAKO'   'DEBI'  (corresponding to &2)
select  &1~bukrs
        &1~belnr
        &1~gjahr
        &1~buzei
        &1~&2
        count( * )
* hier muss bsi&1-&2 mit '~' stehen ! (Tile = DB-Feld)
             into (&1-bukrs,
                   &1-belnr,
                   &1-gjahr,
                   &1-buzei,
                   &1-&2,
                   count)
* hier muss bsi&1-&2 mit '-' stehen ! (Bindestrich = WORKAREA)
                   from &1
                   where &1~bukrs  in p_bukrs and
                         &1~&2    in  p_&2    and
                         &1~belnr in  p_belnr and
                         &1~gjahr in  p_gjahr and
                         &1~monat in  p_monat

*           ---- begin of delete block <= 4.0 -----
            group by bukrs &2 belnr buzei gjahr " <-- insert asteric 4.0
            having count( * ) > 1.              " <-- insert asteric 4.0
*           ---- end of delete block <= 4.0 -----

*           ---- begin of insert block <= 4.0 -----
*            group by bukrs &2 belnr buzei gjahr."<-- remove asteric 4.0
*           ---- end of insert block <= 4.0 ------

           perform execute_progress using error '&2' .
* Bemerkung: beim left inner join ist vollkommen egal wo die bedingungen
* stehen, in der where klausel oder in der join-bedingung !!
if count ne 1.
if error = 0.
  msg = 'in &1'.
  perform write_dbl_index_header using msg.
*  error = 1.
endif.
add 1 to error.
if accnt ne &1-&2.
   if dbcnt > 0.
     format color col_total.
     format intensified on.

     write:/ sy-vline no-gap,
             dbcnt no-gap,
           (10) 'Errors on' no-gap,
           (10)  acctyp no-gap,
           (11)  accnt no-gap,
           (36) 'Duplicate Indexes in &1' no-gap right-justified,
           80 sy-vline no-gap.
   endif.
   clear dbcnt.
   accnt =  &1-&2.
   odd = 1.
*   new-line. uline (80).
   format color col_heading.
   format intensified on.
    write:/ sy-vline no-gap,
       (13) 'Company Code' no-gap,
        (5) &1-bukrs no-gap,
       (10) acctyp no-gap,
       (11) accnt no-gap,
       (39) 'Duplicate Indexes in &1' no-gap right-justified,
         80 sy-vline no-gap.
  format color off.
endif.
format color col_normal.
format intensified = odd.
add 1 to dbcnt.
if protox = 'X'.
  write:/ sy-vline no-gap,
     (11) &1-belnr no-gap,
     (5)  &1-gjahr no-gap,
     (4)  &1-buzei no-gap,
     (58) count no-gap,
       80 sy-vline no-gap.
endif.
if odd = 0.
   odd = 1.
else.
   odd = 0.
endif.
endif.
endselect.
   if dbcnt > 0.
     format color col_total.
     format intensified on.

     write:/ sy-vline no-gap,
             dbcnt no-gap,
           (10) 'Errors on' no-gap,
           (10)  acctyp no-gap,
           (11)  accnt no-gap,
           (36) 'Duplicate Indexes in &1' no-gap right-justified,
           80 sy-vline no-gap.
     new-line. uline (80).
   endif.

* delete workarea at the end of selection.

clear &1.
format color off.
format intensified on.
end-of-definition.

* -------------------------------------------------------------------- *
*         Write Statement for 'Find missing heder'                     *
* -------------------------------------------------------------------- *
form write_error_heade using
                             p_stmnt like string100
                       changing
                                pp_stmnt like string100.

  bseg_written = true.
  concatenate pp_stmnt p_stmnt into pp_stmnt separated by '; '.
endform.
* -------------------------------------------------------------------- *
*                 F070: get Cursor to BKPF                             *
* -------------------------------------------------------------------- *
form get_bkpf using bkrs like bseg-bukrs
                    minday like bkpf-budat
                    maxday like bkpf-budat
           changing pcursor type cursor.
  if minday is initial or maxday is initial.
*   This if branch is not reached anymore
    open cursor with hold pcursor for select
    belnr gjahr cpudt cputm monat from bkpf
       where bukrs eq bkrs
         and bstat eq space
         and gjahr in p_gjahr
         and monat in p_monat.

  else.
*   Normal if branch always reached
    open cursor with hold pcursor for select
    belnr gjahr cpudt cputm monat from bkpf
       where bukrs eq bkrs
         and bstat eq space
         and budat ge minday
         and budat le maxday
         and gjahr in p_gjahr
         and monat in p_monat.
*         order by gjahr monat.

  endif.
endform.

* -------------------------------------------------------------------- *
*       F070: Build up G/L Transaction Figures (Docs).                 *
* -------------------------------------------------------------------- *
define set_amounts.
* &1 = 1, 2 or 3.
* &2 = S or H.
  case curtab-map&1.
            when '2'. bel-hsl&2b = dmbe&1.
                      bel-hsl&2d = dmbe&1.
            when '3'. bel-ksl&2b = dmbe&1.
                      bel-ksl&2d = dmbe&1.
  endcase.
end-of-definition.
* -------------------------------------------------------------------- *

form sako_vz_bsxs tables bel structure tvz curtab structure no_curtab
                   using bsx type ty_bsxx.

   clear bel.
   bel-accnt = bsx-accnt.
   bel-gsber = bsx-gsber.
   bel-monat = bsx-monat.
   bel-gjahr = bsx-gjahr.
   bel-pswsl = bsx-pswsl.

   data: pswbt like huge_amount.
   data: dmbe1 like huge_amount.
   data: dmbe2 like huge_amount.
   data: dmbe3 like huge_amount.
   case bsx-shkzg.  " <-- Vorzeichen setzen
     when 'S'.
         pswbt = bsx-pswbt.
         dmbe1 = bsx-dmbtr.
         dmbe2 = bsx-dmbe2.
         dmbe3 = bsx-dmbe3.
     when others.
         pswbt = - bsx-pswbt.
         dmbe1 = - bsx-dmbtr.
         dmbe2 = - bsx-dmbe2.
         dmbe3 = - bsx-dmbe3.
   endcase.
   loop at curtab.
     clear: bel-tslsb, bel-hslsb, bel-kslsb, bel-tslhb, bel-hslhb,
            bel-kslhb, bel-tslsd, bel-hslsd, bel-kslsd, bel-tslhd,
            bel-hslhd, bel-kslhd.
     check curtab-map1 > 0 or curtab-map2 > 0 or curtab-map3 > 0.
     bel-rldnr = curtab-rldnr.
*    ibseg-xnegp must commented out for Release 3.0
*   ----- begin of insert block <= 3.0 ------
*   IF bsx-shkzg eq 'S'.          " <-- remove asteric 3.0
*   ----- end of insert block <= 3.0 ------
*   ----- begin of delete block <= 3.0 ------
     if ( bsx-shkzg eq 'S' and bsx-xnegp eq space ) " insert asteric 3.0
     or ( bsx-shkzg eq 'H' and bsx-xnegp ne space )." insert asteric 3.0
*   ----- end of delete block <= 3.0 ------
       bel-tslsb = pswbt.
       bel-tslsd = pswbt.
       set_amounts 1 s.
       set_amounts 2 s.
       set_amounts 3 s.
     else.
       bel-tslhb = pswbt.
       bel-tslhd = pswbt.
       set_amounts 1 h.
       set_amounts 2 h.
       set_amounts 3 h.
     endif.
     collect bel.
   endloop.
endform.

* -------------------------------------------------------------------- *
*         F070: Build up Sub-ledger Transaction Figures.               *
* -------------------------------------------------------------------- *
form nb_vz_bsxi tables bel structure tvz using ibsid type ty_bsxx.
  clear bel.
  data: dmbtr like huge_amount.
  bel-accnt = ibsid-accnt.
  bel-monat = ibsid-monat.
  bel-gjahr = ibsid-gjahr.
  bel-shbkz = ibsid-umskz.
  dmbtr = ibsid-dmbtr.
* ****** Sales are mapped to tsls-fields ********
  if ibsid-xumsw = 'X' and ibsid-umskz is initial.
        if ibsid-shkzg = 'S'.
           bel-tslsb = dmbtr.
           bel-tslsd = dmbtr.
        else.
           bel-tslsb = - dmbtr.
           bel-tslsd = - dmbtr.
        endif.
  endif. " Sales on TSLS field
* ***********************************************
  if not ibsid-umskz is initial.
       bel-monat = '01'.
  endif.

* ----- begin of delete block <= 3.0 -----
  if ibsid-xnegp = 'X'.                       " <--   insert asteric 3.0
      dmbtr =   - dmbtr.                      " <--   insert asteric 3.0
  endif.                                      " <--   insert asteric 3.0
* ------ end of delete block <= 3.0 ------

* ----- begin of insert block <= 3.0 -----
* IF ibsid-shkzg = 'S'.                       " <--   remove asteric 3.0
* ------ end of insert block <= 3.0 ------

* ----- begin of delete block <= 3.0 -----
  if ( ibsid-shkzg = 'S' and ibsid-xnegp = space ) "<-insert asteric 3.0
  or ( ibsid-shkzg = 'H' and ibsid-xnegp = 'X' ).  "<-insert asteric 3.0
* ------ end of delete block <= 3.0 ------

        bel-hslsb = dmbtr.
        bel-hslsd = dmbtr.
  else.
        bel-hslhb = dmbtr.
        bel-hslhd = dmbtr.
  endif.
  collect bel.
endform.
* -------------------------------------------------------------------- *
*  F070: Select line items in BSEG zu build up Txn.Fig. of doc. side   *
* -------------------------------------------------------------------- *
form vzb tables critbel structure h_beln
                curtab structure no_curtab
                s_bel structure tvz
                d_bel structure tvz
                k_bel structure tvz
                d_shb structure tvz
                k_shb structure tvz
         using  pbkpf type ty_f070_bkpf
                shbflag type c
      changing  p_used type c.
data: ibseg type ty_f070_bseg occurs 4 with header line,
      errors_all type i,
      ddmbtr like huge_amount,
      ddmbe3 like huge_amount,
      ddmbe2 like huge_amount,
      dwrbtr like huge_amount,
      wabsxs type ty_bsxx,
      wabsxd type ty_bsxx,
      wabsxk type ty_bsxx.

   select shkzg
* ----- begin of delete block <= 3.0 -----
          xnegp                               " <--   insert asteric 3.0
* ------ end of delete block <= 3.0 ------
          umskz xumsw koart pswsl gsber hkont kunnr lifnr
          pswbt wrbtr dmbtr dmbe2 dmbe3
          from bseg into table ibseg where bukrs = pbkpf-bukrs
                                         and belnr = pbkpf-belnr
                                         and gjahr = pbkpf-gjahr.
* *********************** Caution !!!! ******************************* *
* The order of the selected fields in the select statement is important
* It must be the same as in the type definition of ty_bseg_f070.
* ******************************************************************** *
    describe table critbel lines sy-tfill.
    if sy-batch is initial.
      perform execute_progress using sy-tfill 'BKPF'.
    endif.
* **********************
* perform the line items
* **********************
  loop at ibseg.
*   ********************************
*   Used for zero-balance check
*   ********************************
    if ibseg-shkzg = 'S'.
       add ibseg-dmbtr to ddmbtr.
       add ibseg-dmbe2 to ddmbe2.
       add ibseg-dmbe3 to ddmbe3.
       add ibseg-wrbtr to dwrbtr.
    elseif ibseg-shkzg = 'H'.
       subtract ibseg-dmbtr from ddmbtr.
       subtract ibseg-dmbe2 from ddmbe2.
       subtract ibseg-dmbe3 from ddmbe3.
       subtract ibseg-wrbtr from dwrbtr.
    endif.
*      clear wabsxs.
      move: pbkpf-gjahr to wabsxs-gjahr,
            ibseg-hkont to wabsxs-accnt,
            ibseg-gsber to wabsxs-gsber,
            ibseg-shkzg to wabsxs-shkzg,

            pbkpf-monat to wabsxs-monat,
            ibseg-pswsl to wabsxs-pswsl,
            ibseg-xumsw to wabsxs-xumsw,

* ----- begin of delete block 3.0 -----
            ibseg-xnegp to wabsxs-xnegp,      " <--   insert asteric 3.0
* ------ end of delete block 3.0 ------

            ibseg-pswbt to wabsxs-pswbt,
            ibseg-dmbtr to wabsxs-dmbtr,
            ibseg-dmbe2 to wabsxs-dmbe2,
            ibseg-dmbe3 to wabsxs-dmbe3.



*   ***********************************
*   1.)Build up G/L txn figs
*   ***********************************
    if x_sako = 'X' and ibseg-hkont in p_hkont.
      p_used = 'X'.
      perform sako_vz_bsxs tables s_bel curtab using wabsxs.
*      perform sako_vz tables s_bel curtab using ibseg pbkpf.
    endif.
*   ***********************************
*   ***********************************
*   2.)Build up customers txn figs
*   ***********************************
    if ibseg-koart = 'D' and x_debi = 'X' and ibseg-kunnr in p_kunnr.
      p_used = 'X'.
*     a) for Normal transactions
*      perform nb_vz tables d_bel using ibseg ibseg-kunnr pbkpf.
      wabsxd = wabsxs.
      wabsxd-accnt = ibseg-kunnr.
      wabsxd-umskz = ibseg-umskz.
      if wabsxd-umskz is initial.
         perform nb_vz_bsxi tables d_bel using wabsxd.
      else.
        if shbflag = 'X'.
*         b) for Special G/L transactions if check runs for all periods
*          perform nb_vz_shb tables d_shb using ibseg ibseg-kunnr pbkpf.
           perform nb_vz_bsxi tables d_shb using wabsxd.
        endif.
      endif.
    endif.
*   ***********************************
*   ***********************************
*   3.)Build up Vendors txn figs
*   ***********************************
    if ibseg-koart = 'K' and x_kredi = 'X' and ibseg-lifnr in p_lifnr.
      p_used = 'X'.
      wabsxk = wabsxs.
      wabsxk-accnt = ibseg-lifnr.
      wabsxk-umskz = ibseg-umskz.
*     a) for Normal transactions
      if wabsxk-umskz is initial.
         perform nb_vz_bsxi tables k_bel using wabsxk.
*        perform nb_vz tables k_bel using ibseg ibseg-lifnr pbkpf.
      else.
        if shbflag = 'X'.
*         b) for Special G/L transactions if check runs for all periods
*          perform nb_vz_shb tables k_shb using ibseg ibseg-lifnr pbkpf.
          perform nb_vz_bsxi tables k_shb using wabsxk.
        endif.
      endif.
    endif.
*   ***********************************
  endloop.
* **************************************************************
* After one doc. is checked: is it unbalanced or no line items ?
* -> append it to critbel table
* **************************************************************
  if sy-subrc <> 0 or ddmbtr <> 0 or ddmbe2 <> 0 or ddmbe3 <> 0
     or dwrbtr <> 0.
    clear critbel.
    if sy-subrc <> 0.
      critbel-ertxt = 'Document Header without Line Items'.
    else.
      critbel-ertxt = 'Document is unbalanced or wrong BSEG-SHKZG'.
    endif.
    move-corresponding pbkpf to critbel.
    append critbel.
  endif.
endform.
* -------------------------------------------------------------------- *
*  F070: Makro to fill internal Txn. Fig. table (G/L, GLT0 side)       *
* -------------------------------------------------------------------- *
define pro_monat.
 if &1 in p_monat and &1 <= glt0-rpmax.
   clear: vz.
   vz-gjahr = glt0-ryear.
   vz-accnt = glt0-racct.
   vz-gsber = glt0-rbusa.
   vz-monat = &1.
   vz-pswsl = glt0-rtcur.
   vz-rldnr = glt0-rldnr.
   if glt0-drcrk = 'S'.
       vz-tslsv = glt0-tsl&1.
       vz-tslsd = - glt0-tsl&1.
       if curtab-usehsl = 1.
         vz-hslsv = glt0-hsl&1.
         vz-hslsd = - glt0-hsl&1.
       endif.
       if curtab-useksl = 1.
         vz-kslsv = glt0-ksl&1.
         vz-kslsd = - glt0-ksl&1.
       endif.
   else.
         vz-tslhv = glt0-tsl&1.
         vz-tslhd = - glt0-tsl&1.
         if curtab-usehsl = 1.
           vz-hslhv = glt0-hsl&1.
           vz-hslhd = - glt0-hsl&1.
         endif.
         if curtab-useksl = 1.
           vz-kslhv = glt0-ksl&1.
           vz-kslhd = - glt0-ksl&1.
         endif.
   endif.
   if vz-tslsv <> 0 or vz-hslsv <> 0 or vz-kslsv <> 0
   or vz-tslhv <> 0 or vz-hslhv <> 0 or vz-kslhv <> 0.
     collect vz.
   endif.
 endif.
end-of-definition.

* -------------------------------------------------------------------- *
*  F070: Makro to fill internal Txn. Fig. table (Sub-ledger, KNC1,LFC1)
* -------------------------------------------------------------------- *
define pro_monat2_all.
* &1 = LFC1 oder KNC1
* &2 = LIFNR oder KUNNR
 if p_monat is initial and compare_mode = c_fbila.
   clear: vz.
   vz-gjahr = &1-gjahr.
   vz-accnt = &1-&2.
   vz-monat = 99.

   vz-hslsv  = &1-umsav.     " <-- SOLL auf   HSLS
   vz-hslsd  = - &1-umsav.     " <-- SOLL auf   HSLS

   if vz-hslsv <> 0 or vz-hslhv <> 0 or vz-tslsv <> 0.
     collect vz.
   endif.
 endif.


    pro_monat2 01 &1 &2.
    pro_monat2 02 &1 &2.
    pro_monat2 03 &1 &2.
    pro_monat2 04 &1 &2.
    pro_monat2 05 &1 &2.
    pro_monat2 06 &1 &2.
    pro_monat2 07 &1 &2.
    pro_monat2 08 &1 &2.
    pro_monat2 09 &1 &2.
    pro_monat2 10 &1 &2.
    pro_monat2 11 &1 &2.
    pro_monat2 12 &1 &2.
    pro_monat2 13 &1 &2.
    pro_monat2 14 &1 &2.
    pro_monat2 15 &1 &2.
    pro_monat2 16 &1 &2.
end-of-definition.
define pro_monat2.
 if &1 in p_monat.
   clear: vz.
   vz-gjahr = &2-gjahr.
   vz-accnt = &2-&3.
   vz-monat = &1.

   vz-hslsv  = &2-um&1s.     " <-- SOLL auf   HSLS
   vz-hslhv  = &2-um&1h.     " <-- HABEN auf  HSLH
   vz-tslsv  = &2-um&1u.     " <-- Umsatz auf TSLS

   vz-hslsd  = - &2-um&1s.     " <-- SOLL auf   HSLS
   vz-hslhd  = - &2-um&1h.     " <-- HABEN auf  HSLH
   vz-tslsd  = - &2-um&1u.     " <-- Umsatz auf TSLS

   if vz-hslsv <> 0 or vz-hslhv <> 0 or vz-tslsv <> 0.
     collect vz.
   endif.
 endif.
end-of-definition.
* -------------------------------------------------------------------- *
*  F070: Makro to fill int. Txn. Fig. tab. (Sub-led. Sp.G/L, KNC3,LFC3)
* -------------------------------------------------------------------- *
define pro_monat3.
  if p_monat is initial.
     if compare_mode = C_FBILA.
       clear: vz.
       vz-gjahr = &1-gjahr.
       vz-accnt = &1-&2.
       vz-monat = 99.
       vz-shbkz = &1-shbkz.

       vz-hslsv  = &1-SALDV.     " <-- SOLL auf   HSLS
       vz-hslsd  = - &1-SALDV.
       if vz-hslsv <> 0 or vz-hslhv <> 0.
         collect vz.
       endif.
     endif.
  endif.
   clear: vz.
   vz-gjahr = &1-gjahr.
   vz-accnt = &1-&2.
   vz-monat = '01'.
   vz-shbkz = &1-shbkz.

   vz-hslsv  = &1-solll.     " <-- SOLL auf   HSLS
   vz-hslhv  = &1-habnl.     " <-- HABEN auf  HSLH
   vz-hslsd  =  - &1-solll.     " <-- SOLL auf   HSLS
   vz-hslhd  =  - &1-habnl.     " <-- HABEN auf  HSLH



   if vz-hslsv <> 0 or vz-hslhv <> 0.
     collect vz.
   endif.
end-of-definition.

* -------------------------------------------------------------------- *
*  F070: Fill int. tab. mapping GLT0 (G/L Txn Fig.)                    *
* -------------------------------------------------------------------- *

form vz_s_fill tables vz structure tvz
                      curtab structure no_curtab
               using  bkrs like bseg-bukrs compare_mode like c_f070.
  if x_sako = 'X'.
    loop at curtab.
       if curtab-usehsl is initial and curtab-useksl is initial.
         continue.
       endif.
       select * from glt0 where rrcty = '0'
                            and rvers = '001'
                            and bukrs = bkrs
                            and rldnr = curtab-rldnr
                            and ryear in p_gjahr
                            and racct in p_hkont
                            and rpmax = '016'.

        if compare_mode = c_fbila.
        if p_monat is initial.
          clear: vz.
          vz-gjahr = glt0-ryear.
          vz-accnt = glt0-racct.
          vz-gsber = glt0-rbusa.
          vz-monat = 99.
          vz-pswsl = glt0-rtcur.
          vz-rldnr = glt0-rldnr.
          if glt0-drcrk = 'S'.
            vz-tslsv = glt0-tslvt.
            vz-tslsd = - glt0-tslvt.
            if curtab-usehsl = 1.
              vz-hslsv = glt0-hslvt.
              vz-hslsd = - glt0-hslvt.
            endif.
            if curtab-useksl = 1.
              vz-kslsv = glt0-kslvt.
              vz-kslsd = - glt0-kslvt.
           endif.
         else.
           vz-tslhv = glt0-tslvt.
           vz-tslhd = - glt0-tslvt.
           if curtab-usehsl = 1.
             vz-hslhv = glt0-hslvt.
             vz-hslhd = - glt0-hslvt.
           endif.
           if curtab-useksl = 1.
             vz-kslhv = glt0-kslvt.
             vz-kslhd = - glt0-kslvt.
           endif.
         endif.
         if vz-tslsv <> 0 or vz-hslsv <> 0 or vz-kslsv <> 0
         or vz-tslhv <> 0 or vz-hslhv <> 0 or vz-kslhv <> 0.
           collect vz.
         endif.
        endif.

        endif.
        pro_monat 01.
        pro_monat 02.
        pro_monat 03.
        pro_monat 04.
        pro_monat 05.
        pro_monat 06.
        pro_monat 07.
        pro_monat 08.
        pro_monat 09.
        pro_monat 10.
        pro_monat 11.
        pro_monat 12.
        pro_monat 13.
        pro_monat 14.
        pro_monat 15.
        pro_monat 16.
      endselect.

    endloop.

  endif.
endform.

* -------------------------------------------------------------------- *
*  F070: Fill int. tab. mapping KNC3 (Spec. G/L Txn Fig. Customers)    *
* -------------------------------------------------------------------- *
form vz_d_fill_shb tables vz structure tvz
                   using  bkrs like bseg-bukrs compare_mode like c_f070.
  if x_debi = 'X'.
       select * from knc3 where kunnr in p_kunnr
                            and bukrs = bkrs
                            and gjahr in p_gjahr.
         pro_monat3 knc3 kunnr.
       endselect.
  endif.
endform.
* -------------------------------------------------------------------- *
*  F070: Fill int. tab. mapping LFC3 (Spec. G/L Txn Fig. Vendors)      *
* -------------------------------------------------------------------- *
form vz_k_fill_shb tables vz structure tvz
                   using  bkrs like bseg-bukrs compare_mode like c_f070.

  if x_kredi = 'X'.
       select * from lfc3 where lifnr in p_lifnr
                            and bukrs = bkrs
                            and gjahr in p_gjahr.
         pro_monat3 lfc3 lifnr.
       endselect.
  endif.
endform.

* -------------------------------------------------------------------- *
*      F070: Fill int. tab. mapping KNC1 (Txn Fig. Customers)          *
* -------------------------------------------------------------------- *
form vz_d_fill tables vz structure tvz
               using  bkrs like bseg-bukrs compare_mode like c_f070.
     if x_debi = 'X'.
       select * from knc1 where kunnr in p_kunnr
                            and bukrs = bkrs
                            and gjahr in p_gjahr.
         pro_monat2_all knc1 kunnr.
       endselect.
     endif.
endform.

* -------------------------------------------------------------------- *
*      F070: Fill int. tab. mapping LFC1 (Txn Fig. Vendors)            *
* -------------------------------------------------------------------- *
form vz_k_fill tables vz structure tvz
               using bkrs like bseg-bukrs compare_mode like c_f070.
if x_kredi = 'X'.
  select * from lfc1 where lifnr in p_lifnr
                        and bukrs eq bkrs
                        and gjahr in p_gjahr.
    pro_monat2_all lfc1 lifnr.
  endselect.
endif.

endform.
* -------------------------------------------------------------------- *
*    F190-Helper to fill account error-table for sub-ledgers and to
*    to remove not needed entries from the *b-tables
* -------------------------------------------------------------------- *
define to_xxb1.
* **********************
* &1 = kb, db, dsb, ksb.
* &2 = iknb1, ilfb1.
* &3 = lifnr, kunnr
* &4 = Koart K, D
* &5 = Messagestring
* *********************
  loop at &1.

*    clear: &1-tslsv, &1-tslsd.
*    modify &1.
*   ****************************
*   No Difference -> not needed
*   ****************************
    if compare_mode ne c_fbila.
    if &1-tslsd = 0 and &1-hslsd = 0 and &1-kslsd = 0 and
           &1-tslhd = 0 and &1-hslhd = 0 and &1-kslhd = 0.
         delete &1.
         continue.
    endif.
    endif.
    if compare_mode eq c_fbila.
     if &1-hslsv = 0 and &1-hslhv = 0 and &1-kslsv = 0 and &1-kslhv = 0.
       delete &1.
       continue.
     endif.
    endif.
*   ******************************
*   Read the internal Master Table
*   ******************************
    read table &2 with key &3 = &1-accnt binary search.

    if sy-subrc <> 0.
*       *************************************************
*       Entry has no KNB1/LFB1 entry -> Error, write into
*       error_f190 table
*       *************************************************
        error_f190-koart = '&4'.
        error_f190-ermsg = '&5'.
        error_f190-accnt = &1-accnt.
        collect error_f190.
        continue.
    endif.

   endloop.
end-of-definition.
************************************************************************
* -------------------------------------------------------------------- *
*                Main Form to list the balance.                        *
* -------------------------------------------------------------------- *
************************************************************************
form fbila.
  loop at it001.
    perform F070_bukrs using it001 c_fbila.
  endloop.
endform.

************************************************************************
* -------------------------------------------------------------------- *
*          Main Form to compare Docs to Txn Figures.                   *
* -------------------------------------------------------------------- *
************************************************************************
form f070.
if not sy-batch = 'X' and x_sako is initial and x_debi is initial
and x_kredi is initial.
call function 'POPUP_TO_DISPLAY_TEXT'
     exporting
         titel        = 'No Account to be checked'
         textline1    =
                      'At least one account must be given in the Group'
         textline2    =
                      'Do not forget to check at least one Account Type'
         .
endif.

check x_sako = 'X' or x_debi = 'X' or x_kredi = 'X'.

perform initialize_progress.
* ***************************************
* ***** tdelta is a global table !!!! ***
* ***************************************
clear: tdelta.
refresh: tdelta.

loop at it001.
  perform F070_bukrs using it001 c_f070.
endloop.   " <-- Big loop over IT001

if not sy-batch  = 'X'.
  describe table tdelta lines sy-tfill.
  clear excute_tr.
  if sy-tfill > 0.
    excute_tr = 1.
    write:/ sy-vline,
            '@15@' as icon hotspot,
            'Repair Transaction Figures now ? Company Codes',
            'with critical documents will not be affected',
            115 sy-vline.
    hide excute_tr.
    new-line.
    uline (115).
  else.
     write:/ sy-vline,
            'No repairable Differences found',
             115 sy-vline.
     new-line. uline (115).
  endif.
else.
  if x_repvz = 'X'.
    perform vz_korrigieren.
  endif.
endif.
endform.
* -------------------------------------------------------------------- *
* F070 compare an individual CC.
* -------------------------------------------------------------------- *
form F070_bukrs using pit001 like t001 compare_mode like c_f070.
  data: datenow like sy-datum,
        timenow like sy-uzeit,
        minday like sy-datum,
        maxday like sy-datum,
        stop_flag type i,
        shb type c,
        canrep type c,
        critbel type ty_beln occurs 2 with header line,  " Critical docs
        curtab type ty_curtab occurs 2 with header line, " Currency Info
        sb type ty_trans occurs 100 with header line,   " GLT0 from Docs
        db type ty_trans occurs 100 with header line,   " KNC1 from Docs
        kb type ty_trans occurs 100 with header line,   " LFC1 from Docs
        dsb type ty_trans occurs 100 with header line,  " KNC3 from Docs
        ksb type ty_trans occurs 100 with header line,  " LFC3 from Docs
        iskb1 type ty_skb1 occurs 10 with header line,
        iknb1 type ty_knb1 occurs 10 with header line,
        ilfb1 type ty_lfb1 occurs 10 with header line,
        error_f190 type ty_err_f190 occurs 0 with header line.

* **************************
* Store actual date/time now
* **************************
  get time.
  datenow = sy-datum.
  timenow = sy-uzeit.
  stop_flag = false. " wird true wenn aktuell gebuchte Belege gefunden
* *********************************************************************
* Determine first and last day of the period range to check at cc level.
* In case of an error initial value will be returned -> Terminate check
* for this CC.
* *********************************************************************
  if compare_mode ne c_fbila.
    perform get_min_max_day using pit001 changing minday maxday.
    if minday is initial or maxday is initial.
       exit.
    endif.
  endif.
  perform stammsaetze_lesen tables iskb1 iknb1 ilfb1 using it001.

  perform Verkehrsz_lesen tables sb db kb dsb ksb curtab
                                 error_f190 iskb1 iknb1 ilfb1
                           using pit001 compare_mode
                        changing shb.

  case compare_mode.
     when c_f070.
        perform Belege_lesen tables sb db kb dsb ksb curtab critbel
                              using pit001 minday maxday
                                    datenow timenow shb
                           changing stop_flag.
*      ******************************************************
*             remove entries without differences
*      ******************************************************
       to_xxb1 sb iskb1 saknr s MISSING_MASTER_DATA_FOR_bseg_hkont.
       to_xxb1 db iknb1 kunnr d MISSING_MASTER_DATA_FOR_bseg_kunnr.
       to_xxb1 dsb iknb1 kunnr d MISSING_MASTER_DATA_FOR_bseg_kunnr.
       to_xxb1 kb ilfb1 lifnr k MISSING_MASTER_DATA_FOR_bseg_lifnr.
       to_xxb1 ksb ilfb1 lifnr k MISSING_MASTER_DATA_FOR_BSEG_lifnr.

     when c_f190.
        perform Indices_lesen tables sb db kb dsb ksb curtab
                                     error_f190 iskb1 iknb1 ilfb1
                               using pit001 minday maxday shb.
  endcase.


* ******************************************************************
* Compare Calculated Txn.Figs. to real Txn.Figs. / Balance analysis
* ******************************************************************
  clear canrep. " Flag wird gesetzt, wenn Critbel[] initial ist

  if stop_flag = false. " No Posting during run, only set in F070 mode

    describe table critbel lines sy-tfill.
    if sy-tfill = 0 and compare_mode = c_f070. " No crit. docs.
       canrep = 'X'.
    endif.

    perform vergleichen tables sb db kb dsb ksb curtab
                         using pit001 canrep shb compare_mode.
  endif." <-- Stop_Flag  not set

  perform konto_fehler_ausgeben tables error_f190.
  perform write_crit_beln tables critbel.


endform.
* -------------------------------------------------------------------- *
* F070: Read the Transaction Figures to collect amounts
* -------------------------------------------------------------------- *
form Verkehrsz_lesen tables sb structure tvz
                            db structure tvz
                            kb structure tvz
                            dsb structure tvz
                            ksb structure tvz
                            curtab structure no_curtab
                            error_f190 structure no_err_f190
                            iskb1 structure no_skb1
                            iknb1 structure no_knb1
                            ilfb1 structure no_lfb1
                      using pit001 like t001 compare_mode like c_f070
                   changing shb_flag type c.
* *******************************************************
* Determine the ledgers to be checked / fill table curtab
* *******************************************************
  perform ledger_lesen tables curtab using pit001.
* *****************************************************
* Fill int. Txn Fig. tables over database Txn Fig.tables
* *****************************************************
  perform vz_s_fill tables sb curtab using pit001-bukrs compare_mode.
  to_xxb1 sb iskb1 saknr s MISSING_MASTER_DATA_FOR_glt0_racct.
  loop at sb.
     read table iskb1 with key saknr = sb-accnt binary search.
*    **********************************************
*    Posted with foreign currency and XSALH = 'X' ?
*    **********************************************
     if sy-subrc = 0 and iskb1-xsalh = 'X' and sb-pswsl ne pit001-waers.
         error_f190-koart = 'S'.
         data buf(16) type c value 'XSALH=X_&_RTCUR='.
         data buf2(21) type c.
         buf2 = sb-pswsl.
         concatenate buf buf2 into buf2.
         error_f190-ermsg = Buf2.
         error_f190-accnt = sb-accnt.
         collect error_f190.
     endif.
*    ******************************************
*    No line item display -> Not needed anymore
*    ******************************************
     if compare_mode = c_f190 and sy-subrc = 0.
        if sy-subrc = 0 and iskb1-xkres is initial.
           delete sb.
           continue.
        endif.
     endif.
  endloop.

  perform vz_d_fill tables db using pit001-bukrs compare_mode.
  to_xxb1 db iknb1 kunnr d MISSING_MASTER_DATA_FOR_knc1_kunnr.
  perform vz_k_fill tables kb using pit001-bukrs compare_mode.
  to_xxb1 kb ilfb1 lifnr k MISSING_MASTER_DATA_FOR_lfc1_lifnr.
* ********************************************************
* Can Sp.G/L Txn be checked. If yes, then read KNC3/LFC3 *
* ********************************************************
  perform kann_shb_pruefen using pit001-periv changing shb_flag.
  if shb_flag = 'X'.
    perform vz_d_fill_shb tables dsb using pit001-bukrs compare_mode.
    to_xxb1 dsb iknb1 kunnr d MISSING_MASTER_DATA_FOR_knc3_kunnr.
    perform vz_k_fill_shb tables ksb using pit001-bukrs compare_mode.
    to_xxb1 ksb ilfb1 lifnr k MISSING_MASTER_DATA_FOR_lfc3_lifnr.
  endif.
endform.
* -------------------------------------------------------------------- *
* F070: Read the Indices to collect amounts
* -------------------------------------------------------------------- *
form Indices_lesen tables sb structure tvz
                          db structure tvz
                          kb structure tvz
                          dsb structure tvz
                          ksb structure tvz
                          curtab structure no_curtab
                          error_f190 structure no_err_f190
                          iskb1 structure no_skb1
                          iknb1 structure no_knb1
                          ilfb1 structure no_lfb1
                   using pit001 like t001
                         minday like sy-datum
                         maxday like sy-datum
                         shb_flag type c.

data compare_mode like c_f190 value c_f190.

*  ****************************************************************
*  Read the BSIS/BSAS entries to build up transaction figures (G/L)
*  ****************************************************************

   if x_sako = 'X'.
    perform fill_f190s tables sb curtab
               using pit001-bukrs minday maxday 'BSIS'.
    perform fill_f190s tables sb curtab
               using pit001-bukrs minday maxday 'BSAS'.
    perform Loeschen_Pruefen_f190s tables SB ISKB1 error_f190.
   endif.

*  *****************************************************************
*  Read the BSID/BSAD entries to build up transaction figures (Cust)
*  *****************************************************************
   if x_debi = 'X'.
    perform fill_f190d tables db dsb
               using pit001-bukrs minday maxday shb_flag 'BSID'.
    perform fill_f190d tables db dsb
               using pit001-bukrs minday maxday shb_flag 'BSAD'.

    to_xxb1 db iknb1 kunnr d MISSING_MASTER_DATA_FOR_index_kunnr.
    to_xxb1 dsb iknb1 kunnr d MISSING_MASTER_DATA_FOR_index_kunnr.

   endif.

*  *****************************************************************
*  Read the BSIK/BSAK entries to build up transaction figures (Vend)
*  *****************************************************************
   if x_kredi = 'X'.
    perform fill_f190k tables kb ksb
               using pit001-bukrs minday maxday shb_flag 'BSIK'.
    perform fill_f190k tables kb ksb
               using pit001-bukrs minday maxday shb_flag 'BSAK'.

    to_xxb1 kb ilfb1 lifnr k MISSING_MASTER_DATA_FOR_index_lifnr.
    to_xxb1 ksb ilfb1 lifnr k MISSING_MASTER_DATA_FOR_index_lifnr.

   endif.

endform.
* -------------------------------------------------------------------- *
* F070: Read the documents to collect amounts
* -------------------------------------------------------------------- *
form Belege_lesen tables sb structure tvz
                         db structure tvz
                         kb structure tvz
                         dsb structure tvz
                         ksb structure tvz
                         curtab structure no_curtab
                         critbel structure h_beln
                   using pit001 like t001
                         minday like sy-datum
                         maxday like sy-datum
                         datenow like sy-datum
                         timenow like sy-uzeit
                         shb_flag type c
                changing stop_flag type i.

data: dcursor type cursor,
      wa_bkpf type ty_f070_bkpf,
      doc_used type c.

* ************************
* Get the Cursor to BKPF *
* ************************
  perform get_bkpf using pit001-bukrs minday maxday changing dcursor.
* ***************************************************************
* Loop over BKPF Cursor and build up calc. Txn. Figs. over BSEG *
* ***************************************************************
  do.
*     ***************************************
*     assigning the cursor to the workarea
*     (bukrs is filled below)
*     ***************************************
      fetch next cursor dcursor into wa_bkpf.
      if sy-subrc <> 0.
*        ********************************
*        the last entry is reached
*        -> exit do loop and close cursor
*        ********************************
         close cursor dcursor.
         exit.
      endif.
      wa_bkpf-bukrs = pit001-bukrs.
*     **************************************************************
*     Collecting the amounts from the bseg-entries of one bkpf-entry
*     **************************************************************
      perform vzb tables critbel curtab sb db kb dsb ksb
                   using wa_bkpf shb_flag changing doc_used.
      if doc_used = 'X'.
*        **************************************************************
*        The document was needed for one of to accounts to be checked *
*        then check BKPF-CPUTM... . If this date/time is after        *
*        DATENOW/TIMENOW this is an exit condition                    *
*        **************************************************************
         Perform Datum_Pruefen using pit001 wa_bkpf datenow timenow
                            changing stop_flag.
        if stop_flag = true.
          close cursor dcursor.
          exit.
        endif.
      endif.

  enddo.
endform.
* -------------------------------------------------------------------- *
* F070/190            Do the comparisons
* -------------------------------------------------------------------- *
form vergleichen tables sb structure tvz
                        db structure tvz
                        kb structure tvz
                        dsb structure tvz
                        ksb structure tvz
                        curtab structure no_curtab
                  using pit001 like t001
                        canrep type c
                        shb type c
                        from type any.
 case from.
   when C_F070 or C_F190.
     if x_debi = 'X'.
       perform nb_vgl tables db curtab using pit001 'KNC1' from canrep.
     endif.

     if x_kredi = 'X'.
       perform nb_vgl tables kb curtab using pit001 'LFC1' from canrep.
     endif.

     if x_sako = 'X'.
       perform hb_vgl tables sb curtab using pit001 canrep from 'A'.
     endif.

     if x_debi = 'X'.
      perform shb_vgl tables dsb using pit001 'KNC3' from canrep shb.
     endif.

     if x_kredi = 'X'.
      perform shb_vgl tables ksb using pit001 'LFC3' from canrep shb.
     endif.
   when c_fbila.
     if x_sako = 'X'.
      perform list_balance tables sb curtab using pit001 'A' 'GLT0'.
     endif.
     if x_debi = 'X'.
      perform list_balance tables db curtab using pit001 'A' 'KNC1'.
      perform list_balance tables dsb curtab using pit001 'A' 'KNC3'.
     endif.
     if x_kredi = 'X'.
      perform list_balance tables kb curtab using pit001 'A' 'LFC1'.
      perform list_balance tables ksb curtab using pit001 'A' 'LFC3'.
     endif.

 endcase.
endform.
* -------------------------------------------------------------------- *
* F070: check date < start-time
* -------------------------------------------------------------------- *
Form Datum_Pruefen using pit001 like t001
                         pbkpf  type ty_f070_bkpf
                         datenow like sy-datum
                         timenow like sy-uzeit
                changing pstop type i.
      if ( ( pbkpf-cpudt = datenow and pbkpf-cputm > timenow ) or
         ( pbkpf-cpudt > datenow ) ).
*       ***************************************************************
*       Found doc. line itm, that points to an accnt being checked with
*       a cputm/cpudt > actual date/time -> terminate check for this CC
*       ***************************************************************
        new-line.uline (115).
        write:/ sy-vline no-gap,
        (13) 'Company Code' color col_positive no-gap,
        (4)  pit001-bukrs color col_positive no-gap,
        (1) ' ' color col_positive no-gap,
        (95) pit001-butxt color col_positive no-gap,
        sy-vline no-gap.
        write:/ sy-vline no-gap,
               (113) 'Run canceled - posting during run'
                      color col_negative no-gap,
                sy-vline no-gap.
        format color col_normal.
        write:/ sy-vline no-gap,
                'Check Date: ' no-gap,
                datenow no-gap,
                ' Check Time ' no-gap,
                timenow no-gap,
                (68) ' Document that caused termination:' no-gap,
                115 sy-vline no-gap.
        write:/ sy-vline no-gap,
                (5)  pbkpf-bukrs no-gap,
                (11) pbkpf-belnr no-gap,
                (5)  pbkpf-gjahr no-gap,
                (10) pbkpf-cpudt no-gap,
                (1)  ' ' no-gap,
                (81)  pbkpf-cputm no-gap left-justified,
                115 sy-vline.
        new-line. uline (115).
        format color off.
        pstop = true.
      endif.

endform.

************************************************************************
* -------------------------------------------------------------------- *
*          Main Form to compare Indexes to Txn Figures.                *
* -------------------------------------------------------------------- *
************************************************************************

form f190.
if not sy-batch = 'X' and x_sako is initial and x_debi is initial
and x_kredi is initial.
call function 'POPUP_TO_DISPLAY_TEXT'
     exporting
         titel        = 'No Account to be checked'
         textline1    =
                      'At least one account must be given in the Group'
         textline2    =
                      'Do not forget to check at least one Account Type'
         .
endif.

check x_sako = 'X' or x_debi = 'X' or x_kredi = 'X'.

perform initialize_progress.

loop at it001.
  perform F070_bukrs using it001 c_f190.
endloop.   " <-- Big loop over IT001

endform.
* -------------------------------------------------------------------- *
* F190: Check and Delete not needed G/L entries
* -------------------------------------------------------------------- *
form Loeschen_Pruefen_f190s tables SB structure tvz
                                       ISKB1 structure no_skb1
                                       error_f190 structure no_err_f190.
    loop at sb.
*    ***********************************
*    No Difference -> not needed anymore
*    ***********************************
     if sb-tslsd = 0 and sb-hslsd = 0 and sb-kslsd = 0 and
        sb-tslhd = 0 and sb-hslhd = 0 and sb-kslhd = 0.
       delete sb.
       continue.
     endif.

*    ******************************
*    Read the internal Master Table
*    ******************************
     read table iskb1 with key saknr = sb-accnt binary search.

*    *********************************************
*    Index found, but no line item display in SKB1
*    *********************************************
     if sy-subrc = 0 and iskb1-xkres is initial.
        error_f190-koart = 'S'.
        error_f190-ermsg = 'NO_LINE_ITEM_DISPLAY'.
        error_f190-accnt = sb-accnt.
        collect error_f190.
        delete sb.
        continue.
     endif.

*    *********************************
*    Index found, but no entry in SKB1
*    *********************************
     if sy-subrc <> 0.
        error_f190-koart = 'S'.
        error_f190-ermsg = 'NO_SKB1_ENTRY_FOR_INDEX_HKONT'.
        error_f190-accnt = sb-accnt.
        collect error_f190.
        delete sb.
     endif.

    endloop.

endform.
* -------------------------------------------------------------------- *
*   F190: Write Acounts found without entries in SKB1 KNB1 LFB1.
* -------------------------------------------------------------------- *
form konto_fehler_ausgeben tables error_f190 structure no_err_f190.
  data odd type i.
  sort error_f190 by koart accnt ermsg.
  describe table error_f190 lines sy-tfill.
  if sy-tfill > 0.
        format color col_heading.
        format intensified = odd.
        new-line. uline (115).
        write :/ sy-vline no-gap,
                 'Critical Accounts (Koart/Accountno/Message)' no-gap,
                 115 sy-vline no-gap.
        new-line. uline (115).

  endif.
  loop at error_f190.
      format intensified = odd.
      at new accnt.
      format color col_key.
      write:/ sy-vline no-gap,
              (1) error_f190-koart no-gap,
              sy-vline no-gap,
              (10) error_f190-accnt no-gap,
              sy-vline no-gap.

      endat.
      format color col_normal.
      data len type i.
      len = strlen( error_f190-ermsg ) .
      len = len + 1.
      write: at (len) error_f190-ermsg no-gap.


      at end of accnt.
        write: 115 sy-vline.
        if odd = 0. odd = 1. else. odd = 0. endif.
      endat.
  endloop.
  format color off.
  format intensified on.


endform.

* -------------------------------------------------------------------- *
*              F190 Fill from index site (G/L accnt)
* -------------------------------------------------------------------- *
form fill_f190s tables sb structure tvz
                       curtab structure no_curtab
                 using bkrs like bseg-bukrs
                       minday like bkpf-budat
                       maxday like bkpf-budat
                       name type any.
data: errors type i,
      wa_bsis type ty_bsxx.

select hkont gjahr gsber shkzg monat pswsl xnegp
       sum( pswbt ) sum( dmbtr ) sum( dmbe2 ) sum( dmbe3 )
  into (wa_bsis-accnt, wa_bsis-gjahr, wa_bsis-gsber,
        wa_bsis-shkzg, wa_bsis-monat, wa_bsis-pswsl,
        wa_bsis-xnegp, wa_bsis-pswbt, wa_bsis-dmbtr,
        wa_bsis-dmbe2, wa_bsis-dmbe3)
  from (name) where bukrs = bkrs
                and hkont in p_hkont
                and gjahr in p_gjahr
                and monat in p_monat
                and budat >= minday
                and budat <= maxday
                and bstat = space
   group by hkont gjahr pswsl gsber monat shkzg xnegp.
   if sy-batch is initial.
      perform execute_progress using errors name.
   endif.
   perform sako_vz_bsxs tables sb curtab using wa_bsis.
endselect.
endform.
* -------------------------------------------------------------------- *
*            F190 helper to select BSID/BSAD and BSIK/BSAK
* -------------------------------------------------------------------- *
define get_fill_sub.
* *****************
* &1 = KUNNR, LIFNR
* &2 = debi, kredi
* *****************
select &1
       gjahr
       umskz
       shkzg
       bschl
       monat
       xnegp
       sum( dmbtr )
into (wa_bsis-accnt,
      wa_bsis-gjahr,
      wa_bsis-umskz,
      wa_bsis-shkzg,
      wa_bsis-bschl,
      wa_bsis-monat,
      wa_bsis-xnegp,
      wa_bsis-dmbtr)
from (name) where bukrs = bkrs
            and &1 in p_&1
            and gjahr in p_gjahr
            and monat in p_monat
            and budat >= minday
            and budat <= maxday
            and bstat = space
  group by &1 gjahr umskz monat shkzg bschl xnegp.
*      ******* Get the information for Sales *******
       if wa_bsis-bschl ne save_bschl.
          clear save_bschl.
          read table itbsl with key bschl = wa_bsis-bschl binary search.
          if sy-subrc = 0.
             save_bschl = itbsl-bschl.
          endif.
       endif.
       if not save_bschl is initial.
          wa_bsis-xumsw = itbsl-xumsw.
       endif.
*      *********************************************
       if sy-batch is initial.
         perform execute_progress using errors name.
       endif.
       if wa_bsis-umskz is initial.
         perform nb_vz_bsxi tables sb using wa_bsis.
       elseif shb = 'X'.
         perform nb_vz_bsxi tables ssb using wa_bsis.
       endif.
endselect.


end-of-definition.
* -------------------------------------------------------------------- *
*              F190 Fill from index site (customers)
* -------------------------------------------------------------------- *
form fill_f190d tables sb structure tvz
                       ssb structure tvz
                 using bkrs like bseg-bukrs
                       minday like bkpf-budat
                       maxday like bkpf-budat
                       shb type c
                       name type any.
data: errors type i,
     wa_bsis type ty_bsxx,
     save_bschl like bseg-bschl.
get_fill_sub kunnr.

endform.
* -------------------------------------------------------------------- *
*              F190 Fill from index site (vendors)
* -------------------------------------------------------------------- *
form fill_f190k tables sb structure tvz
                       ssb structure tvz
                 using bkrs like bseg-bukrs
                       minday like bkpf-budat
                       maxday like bkpf-budat
                       shb type c
                       name type any.
data: errors type i,
     wa_bsis type ty_bsxx,
     save_bschl like bseg-bschl.
get_fill_sub lifnr.

endform.

* -------------------------------------------------------------------- *
*                 Can Sp.G/L.Txn.Figs. be checked
* -------------------------------------------------------------------- *
form kann_shb_pruefen using periv like t001-periv
                           changing shbflag type c.
* Bedingung: alle Perioden von 1-RPMAX m ssen innerhalb des  ber
* p_monat vom Benutzer angegeben Bereichs liegen ->SonderhauptVZ k nnen
* nur f r komplette Gesch ftsjahre gepr ft werden !!!
* Wenn die Bedingung erf llt ist, dann wird 'X' zur ckgegeben
* andernfalls der Initial-Wert
data: rpmax like glt0-rpmax value 16.
perform get_rpmax using periv
                  changing rpmax.
  if  ( 01 in p_monat or 01 > rpmax ) and
      ( 02 in p_monat or 02 > rpmax ) and
      ( 03 in p_monat or 03 > rpmax ) and
      ( 04 in p_monat or 04 > rpmax ) and
      ( 05 in p_monat or 05 > rpmax ) and
      ( 06 in p_monat or 06 > rpmax ) and
      ( 07 in p_monat or 07 > rpmax ) and
      ( 08 in p_monat or 08 > rpmax ) and
      ( 09 in p_monat or 09 > rpmax ) and
      ( 10 in p_monat or 10 > rpmax ) and
      ( 11 in p_monat or 11 > rpmax ) and
      ( 12 in p_monat or 12 > rpmax ) and
      ( 13 in p_monat or 13 > rpmax ) and
      ( 14 in p_monat or 14 > rpmax ) and
      ( 15 in p_monat or 15 > rpmax ) and
      ( 16 in p_monat or 16 > rpmax ).
       shbflag = 'X'.
    else.
      clear shbflag.
    endif.
endform.
* -------------------------------------------------------------------- *
*                F070: Write Critical Documents                        *
* -------------------------------------------------------------------- *
form write_crit_beln tables critbel structure h_beln.
sort critbel by bukrs belnr gjahr.
statics: old_tfill like sy-tfill.
describe table critbel lines sy-tfill.
if sy-tfill > 0.
  new-line.
  uline (115).
  write:/ sy-vline no-gap,
(113)
 'Documents without Bseg or unbalanced Documents, Repair not possible'
                                             color col_negative no-gap,
  sy-vline no-gap.
  new-line.
  uline (115).
  loop at critbel.
   write:/ sy-vline no-gap color col_normal,
           (5) critbel-bukrs color col_normal no-gap,
           (11) critbel-belnr color col_normal no-gap,
           (5) critbel-gjahr color col_normal no-gap,
           (92) critbel-ertxt color col_normal no-gap,
           115 sy-vline color col_normal no-gap.
  endloop.

  new-line.
  uline (115).

else.
  new-line.
  uline (115).
  describe table tdelta lines sy-tfill.
  if sy-tfill > old_tfill.
    old_tfill = sy-tfill.
    write:/ sy-vline no-gap,
   (113) 'No critical Documents found. Repair is possible'
                             color col_positive no-gap,
    sy-vline no-gap.
    new-line.
    uline (115).
  endif.
endif.
endform.

* -------------------------------------------------------------------- *
*            F070: Determine Ledgers used by a given CC                *
* -------------------------------------------------------------------- *
form ledger_lesen tables curtab structure no_curtab
                   using  pit001 like t001.
clear curtab. refresh curtab.
data: curt like t001a-curtp occurs 3 with header line,
      xgledtab like gledtab occurs 2 with header line,
      savetabix like sy-tabix.
* Kurstyp 10 ist Hausw hrung, immer auf DMBTR <-> Ledger 00 / HSL*
* Kurstyp 30 ist Konzernw hrung, immer auf DMBE2 <-> Ledger 00 / KSL*
* Kurstyp ??:
* DMBE3 <-> Ledger ?? / KSL oder HSL -> 'G_GIVE_LEDGERS_FOR_GLT0'
* -> Index 1 aus Ergebnistabelle gef llt von 'G_GIVE_LEDGERS_FOR_GLT0'
* DMBE3 <-> Ledger = XGLEDTAB-RLDNR aber auf HSL- oder KSL-Felder ?
* Antwort: entsprechend XGLEDTAB-CURRNUMBER (2 = HSL 3 = KSL)
* Welche Felder werden  berhaupt gebraucht:
* PSWBT immer
* DMBTR immer
* DMBE2, wenn T001A-CURTP nicht initial ist
* DMBE3, wenn T001A-CURTP2 nicht initial ist
* CURTAB: MAPDMBE1-3: Wertebereich (2=HSL und 3=KSL)
* Pro ledgernummer eine Zeile:
* -> bseg-dmb*-felder werden f r das jeweilige Ledger auf HSL oder
*    KSL Felder in der GLT0 abgebildet.
* Zuordnung gilt jeweils pro Ledger:
* curtab-map1: (=2) DMBTR auf HSL Felder
* curtab-map1: (=3) DMBTR auf KSL Felder

* curtab-map2: (=2) DMBE2 auf HSL Felder
* curtab-map2: (=3) DMBE2 auf KSL Felder

* curtab-map3: (=2) DMBE3 auf HSL Felder
* curtab-map3: (=3) DMBE3 auf KSL Felder

curt = '10'.
append curt.
select single * from t001a where bukrs = pit001-bukrs.
if sy-subrc = 0.
  if not t001a-curtp is initial.
    curt = t001a-curtp.
    append curt.
  endif.
  if not t001a-curtp2 is initial.
    curt = t001a-curtp2.
    append curt.
  endif.
endif.
* ab hier sind die maximal 3 Kurstypen bekannt.
loop at curt.
    clear curtab.
    savetabix = sy-tabix.
    if curt = '10'.
      curtab-rldnr = '00'.
      curtab-usetsl = 1.
      curtab-usehsl = 1.
      curtab-map1 = 2.
      curtab-curr1 = it001-waers.
      curtab-curt1 = curt.
*      bukrs_waers-HW1 = it001-waers.
      collect curtab.
      continue.
    endif.
    if curt = '30'.
      read table curtab index 1.
      select single CURR2 into t882-curr2
                          from t882 where bukrs = it001-bukrs
                                      and rldnr = '00'.
      if sy-subrc = 0.
*        bukrs_waers-HW2 = t882-curr2.
        curtab-curr2 = t882-curr2.
        curtab-curt2 = curt.
        curtab-rldnr = '00'.
        curtab-useksl = 1.
        if savetabix = 2.
          curtab-map2 = 3.
        else.
          curtab-map3 = 3.
        endif.
        modify curtab index 1.
      endif.
      continue.
    endif.
    call function 'G_GIVE_LEDGERS_FOR_GLT0'
         exporting
              bukrs  = pit001-bukrs
              curtp  = curt
         tables
              ledtab = xgledtab.
*   wenn mehrere Legders vorhanden - nimm das erste
    describe table xgledtab lines sy-tfill.
    if sy-tfill gt 1. sort xgledtab. endif.
    read table xgledtab index 1.
*   wenn kein ledger gef hrt wird muss das reported werden
    if sy-tfill = 0.
      write:/ 'Company Code', pit001-bukrs,
              'No Ledger found for Currency Type', curt.
      exit.
    endif.
    read table curtab with key rldnr =  xgledtab-rldnr.
    curtab-rldnr = xgledtab-rldnr.

    select single curr1 curr2 into (t882-curr1, t882-curr2) from t882
                                            where bukrs = it001-bukrs
                                             and rldnr = xgledtab-rldnr.



    if savetabix = 2.

      curtab-map2 = xgledtab-currnumber.
      if xgledtab-currnumber = 3.
        curtab-useksl = 1.
        curtab-curr2 = t882-curr2.
        curtab-curt2 = curt.
      elseif xgledtab-currnumber = 2.
        curtab-curr1 = t882-curr1.
        curtab-curt1 = curt.
        curtab-usehsl = 1.
      endif.
    endif.
    if savetabix = 3.
      curtab-map3 = xgledtab-currnumber.
      if xgledtab-currnumber = 3.
        curtab-curr2 = t882-curr2.
        curtab-curt2 = curt.
        curtab-useksl = 1.
      elseif xgledtab-currnumber = 2.
        curtab-curr1 = t882-curr1.
        curtab-curt1 = curt.
        curtab-usehsl = 1.
      endif.
    endif.
    collect curtab.
endloop.
* BUKRS_CURTAB[] = curtab[].
sort curtab by rldnr.
* sort BUKRS_CURTAB by rldnr.
endform.

* -------------------------------------------------------------------- *
*              F070: Write a GLT0-Difference                           *
* -------------------------------------------------------------------- *
form write_f070_sako tables curtab structure no_curtab
                      using tb type ty_trans
                            ii type i
                            level type c.
data: b like huge_amount,
      v like huge_amount,
      d like huge_amount,
      sh type c,
      thk(7) type c,
      mo(2) type c,
      cc type i,
      waers like bkpf-waers.
statics: s_curtab like no_curtab.
  statics: current_account like bseg-hkont value c_init_accnt_no.
  statics: current_rldnr like glt0-rldnr value '__'.
  statics: current_year like bseg-gjahr value '0000'.
  statics: current_gsber like bseg-gsber value '____'.
  statics: current_pswsl like bseg-pswsl value '____'.

if tb-accnt = c_init_accnt_no.
  current_account = c_init_accnt_no.
  current_rldnr = '__'.
  current_year = '0000'.
  current_gsber = '____'.
  current_pswsl = '____'.
  exit.
endif.
***************************************************


if s_curtab-rldnr ne tb-rldnr.
   read table curtab with key rldnr = tb-rldnr.
   if sy-subrc = 0.
     s_curtab = curtab.
   endif.
endif.
    mo = tb-monat.
    if tb-monat is initial.
       mo = '**'.
    endif.
  case ii.
    when 1.
    b = tb-tslsb.v = tb-tslsv.sh = 'S'.thk = 'TSL'.d = tb-tslsd. cc = 1.
    when 2.
    b = tb-hslsb.v = tb-hslsv.sh = 'S'.thk = 'HSL'.d = tb-hslsd. cc = 4.
    when 3.
    b = tb-kslsb.v = tb-kslsv.sh = 'S'.thk = 'KSL'.d = tb-kslsd. cc = 4.
    when 4.
    b = tb-tslhb.v = tb-tslhv.sh = 'H'.thk = 'TSL'.d = tb-tslhd. cc = 1.
    when 5.
    b = tb-hslhb.v = tb-hslhv.sh = 'H'.thk = 'HSL'.d = tb-hslhd. cc = 4.
    when 6.
    b = tb-kslhb.v = tb-kslhv.sh = 'H'.thk = 'KSL'.d = tb-kslhd. cc = 4.
  endcase.
  case thk.
    when 'TSL'.
      waers = tb-pswsl.
    when 'HSL'.
      waers = s_curtab-curr1.
    when 'KSL'.
      waers = s_curtab-curr2.
  endcase.
  concatenate thk mo into thk.
  format color = cc.
  if ii = 3 or ii = 6 or ii = 1 or ii = 4.
     format intensified off.
  endif.

* highest level, rests all sublevels.
  if current_account ne tb-accnt
  or current_rldnr ne tb-rldnr
  or current_year ne tb-gjahr
  or current_gsber ne tb-gsber
  or current_pswsl ne tb-pswsl.
    if current_account ne tb-accnt.
      new-line. uline (115).
    endif.
    write:/ sy-vline no-gap.
    write:  tb-accnt no-gap.
    write 13(5) tb-rldnr no-gap.
    write 19(5) tb-gjahr no-gap.
    write 25(5) tb-gsber no-gap.
    write 31(5) tb-pswsl no-gap.
  else.
    write:/ sy-vline no-gap.
  endif.

  if current_account ne tb-accnt.
    current_account = tb-accnt.
    current_rldnr = '__'.
    current_year = '0000'.
    current_gsber = '____'.
    current_pswsl = '____'.
  endif.
  if current_rldnr ne tb-rldnr.
    current_rldnr = tb-rldnr.

    current_year = '0000'.
    current_gsber = '____'.
    current_pswsl = '____'.
  endif.
  if current_year ne tb-gjahr.
    current_year = tb-gjahr.

    current_gsber = '____'.
    current_pswsl = '____'.
  endif.
  if current_gsber ne tb-gsber.
    current_gsber = tb-gsber.

    current_pswsl = '____'.
  endif.
  if current_pswsl ne tb-pswsl.
    current_pswsl = tb-pswsl.

  endif.
  concatenate thk '_' sh into thk.
  write:
    37(9) thk no-gap, sy-vline no-gap.

  if sh = 'S'.
    format intensified on.
  else.
    format intensified off.
  endif.
  if level = 'A'.
    format color col_normal.
  else.
    format color col_total.
  endif.
  write:
      (22) b no-gap currency waers, sy-vline no-gap,
      (22) v no-gap currency waers, sy-vline no-gap,
      (22) d no-gap currency waers, sy-vline no-gap.
  format intensified on.
  format color off.
endform.

* -------------------------------------------------------------------- *
*             FBila: Write                                             *
* -------------------------------------------------------------------- *
form write_f070_bila tables curtab structure no_curtab
                      using tb type ty_trans
                            ii type i
                            level type c
                            comp_type type c.
data: s like huge_amount,
      h like huge_amount,
      d like huge_amount,
      thk(7) type c,
      mo(2) type c,
      cc type i,
      waers like bkpf-waers.
statics: s_curtab like no_curtab.
  statics: current_account like bseg-hkont value c_init_accnt_no.
  statics: current_rldnr like glt0-rldnr value '__'.
  statics: current_year like bseg-gjahr value '0000'.
  statics: current_gsber like bseg-gsber value '____'.
  statics: current_pswsl like bseg-pswsl value '____'.
  statics: current_shbkz like bseg-umskz value '_'.

if tb-accnt = c_init_accnt_no.
  current_account = c_init_accnt_no.
  current_rldnr = '__'.
  current_year = '0000'.
  current_gsber = '____'.
  current_pswsl = '____'.
  current_shbkz = '_'.
  exit.
endif.
***************************************************


* if s_curtab-rldnr ne tb-rldnr.
   read table curtab with key rldnr = tb-rldnr.
   if sy-subrc = 0.
     s_curtab = curtab.
   endif.
*endif.
    mo = tb-monat.
    if tb-monat is initial.
       mo = '**'.
    endif.
    if tb-monat = 99.
       mo = 'VT'.
    endif.
  case ii.
    when 1.
     s = tb-hslsv.
     h = tb-hslhv.
     thk = 'HSL'.
     if comp_type = 'S'.
       d = s + h.
     else.
       d = s - h.
     endif.
     cc = 4.
    when 2.
     s = tb-kslsv.
     h = tb-kslhv.
     thk = 'KSL'.
     if comp_type = 'S'.
       d = s + h.
     else.
       d = s - h.
     endif.

     cc = 4.
  endcase.
  case thk.
    when 'TSL'.
      waers = tb-pswsl.
    when 'HSL'.
      waers = s_curtab-curr1.
    when 'KSL'.
      waers = s_curtab-curr2.
  endcase.
  concatenate thk mo into thk.
  format color = cc.
  if ii = 3 or ii = 6 or ii = 1 or ii = 4.
     format intensified off.
  endif.

* highest level, rests all sublevels.
  if current_account ne tb-accnt
  or current_rldnr ne tb-rldnr
  or current_year ne tb-gjahr
  or current_gsber ne tb-gsber
  or current_pswsl ne tb-pswsl
  or current_shbkz ne tb-shbkz.
    if current_account ne tb-accnt.
      new-line. uline (115).
    endif.
    write:/ sy-vline no-gap.
    write:  tb-accnt no-gap.
    write 13(5) tb-rldnr no-gap.
    write 19(5) tb-gjahr no-gap.
    if comp_type ne 'M'.
       write 25(5) tb-gsber no-gap.
    else.
       write 25(5) tb-shbkz no-gap.
    endif.
    write 31(5) tb-pswsl no-gap.
  else.
    write:/ sy-vline no-gap.
  endif.

  if current_account ne tb-accnt.
    current_account = tb-accnt.
    current_rldnr = '__'.
    current_year = '0000'.
    current_gsber = '____'.
    current_pswsl = '____'.
    current_shbkz = '_'.
  endif.
  if current_rldnr ne tb-rldnr.
    current_rldnr = tb-rldnr.

    current_year = '0000'.
    current_gsber = '____'.
    current_pswsl = '____'.
    current_shbkz = '_'.
  endif.
  if current_year ne tb-gjahr.
    current_year = tb-gjahr.

    current_gsber = '____'.
    current_pswsl = '____'.
    current_shbkz = '_'.
  endif.
  if current_gsber ne tb-gsber.
    current_gsber = tb-gsber.

    current_pswsl = '____'.
  endif.
  if current_pswsl ne tb-pswsl.
    current_pswsl = tb-pswsl.

  endif.
  if current_shbkz ne tb-shbkz.
    current_shbkz = tb-shbkz.
  endif.

*  concatenate thk '_' sh into thk.
  if comp_type = 'M'.

     clear thk.
     if tb-monat = '01'.
       thk = 'Year'.
     elseif tb-monat = '99'.
       thk = 'Crry. Fwd'.
     else.
       thk = '*'.
     endif.
  endif.
  write:
    37(9) thk no-gap, sy-vline no-gap.

*  if sh = 'S'.
*    format intensified on.
*  else.
*    format intensified off.
*  endif.
  if level = 'A'.
    format color col_normal.
  else.
    format color col_total.
  endif.
  write:
      (22) s no-gap currency waers, sy-vline no-gap,
      (22) h no-gap currency waers, sy-vline no-gap,
      (22) d no-gap currency waers, sy-vline no-gap.
  format intensified on.
  format color off.
endform.




* -------------------------------------------------------------------- *
* FBILA: List the balance.
* -------------------------------------------------------------------- *

form list_balance tables tb structure tvz
                         curtab structure no_curtab
                   using pt001 like t001
                         recursion_level type c
                         Compare_tab type any.


  data: stringbuf(100) type c,
        firster type i,
        lastaccnt like bseg-hkont,
        re_init like tvz,
        colltab like tvz occurs 10 with header line,
        comp_type type c.
  re_init-accnt = c_init_accnt_no.


  if compare_tab = 'GLT0'.
    sort tb by accnt rldnr gjahr gsber pswsl monat.
    comp_type = 'S'.
  else.
    sort tb by accnt gjahr shbkz monat.
    if compare_tab ca '1'.
      comp_type = 'N'.
    elseif  compare_tab ca '3'.
      comp_type = 'M'.
    endif.
  endif.
  if  ( protox is initial and comp_type = 'S'
       and ( recursion_level = 'A' or recursion_level = 'B' ) ) or
   ( protox is initial and recursion_level = 'A' and comp_type ne 'S' ).
*      continue.
*       new-line.
*       uline (115).

  else.
      if recursion_level ne 'A'.
       new-line.
       uline (115).
      endif.
  endif.
  if recursion_level = 'A'.
     format color col_positive.
     new-line.
     uline (115).
     write:/ sy-vline no-gap,
            (13) 'Company Code' no-gap,
            (4)  pt001-bukrs no-gap,
            (1) ' ' no-gap,
            (85) pt001-butxt no-gap,
            (10) 'Balance' no-gap right-justified,
            sy-vline no-gap.
     if comp_type = 'S'.
       perform list_ledgers tables curtab.
     endif.
     format color off.
  endif.

  if  ( protox is initial and comp_type = 'S'
       and ( recursion_level = 'A' or recursion_level = 'B' ) ) or
   ( protox is initial and recursion_level = 'A' and comp_type ne 'S' ).
*      continue.
  else.

         concatenate 'Comparison' 'Balance' Compare_tab 'Level'
                recursion_level into stringbuf separated by space.
         write:/ sy-vline no-gap,
                (113) stringbuf color col_total no-gap,
                 sy-vline no-gap.
  endif.


  perform write_f070_bila tables curtab
                   using re_init 1 recursion_level comp_type.

  loop at tb.
    if firster = 0.
      firster = 1.
      if  ( protox is initial and comp_type = 'S' and
          ( recursion_level = 'A' or recursion_level = 'B' ) ) or
          ( protox is initial and recursion_level = 'A' and
          ( comp_type ne 'S' ) ).
      else.
        perform accnt_header_bila using comp_type.
      endif.
    else.
      if lastaccnt <> tb-accnt.
*         ******** Reinit statics in 'write_f070_bila' *********
          perform write_f070_bila tables curtab
                            using re_init 1 recursion_level comp_type.
*         ******************************************************
      endif.
    endif.
    if tb-hslsv ne 0 or tb-hslhv ne 0 or tb-kslsv ne 0 or tb-kslhv ne 0.
      perform rekursion_vorbereiten_bila tables tb colltab
                                   using recursion_level comp_type.

      lastaccnt = tb-accnt.

      if  ( protox is initial and comp_type = 'S' and
          ( recursion_level = 'A' or recursion_level = 'B' ) ) or
          ( protox is initial and recursion_level = 'A' and
          ( comp_type ne 'S' ) ).
            continue.
      endif.
      if tb-hslsv ne 0 or tb-hslhv ne 0.
        perform write_f070_bila tables curtab
                               using tb 1 recursion_level comp_type.
      endif.
      if comp_type = 'S' and ( tb-kslsv ne 0 or tb-kslhv ne 0 ) .
        perform write_f070_bila tables curtab
                               using tb 2 recursion_level comp_type.
      endif.
    endif.
  endloop.


  if ( recursion_level = 'D' and comp_type = 'S' )
  or ( recursion_level = 'C' and comp_type ne 'S' ) .
*    ******* after the last step of recursion: exit *******
     exit.
  else.
    describe table TB lines sy-tfill.
    if sy-tfill > 0.
*   ******** Jump into recursion ********
    data: next_recursion_level type c.
    if recursion_level = 'A'.
      next_recursion_level = 'B'.
    elseif recursion_level = 'B'.
      next_recursion_level = 'C'.
    elseif recursion_level = 'C'.
      next_recursion_level = 'D'.
    endif.

    perform list_balance tables colltab curtab
                    using pt001 next_recursion_level compare_tab.
  else.
    if protox = 'X'.
       write: 95(20) 'No Data' color col_total no-gap.
    else.
         concatenate 'Comparison' 'Balance' Compare_tab 'Level'
                recursion_level into stringbuf separated by space.
         write:/ sy-vline no-gap,
                (113) stringbuf color col_total no-gap,
                 sy-vline no-gap.

          write: 95(20) 'No Data' color col_total no-gap.
    endif.
  endif.
  endif.


endform.
* -------------------------------------------------------------------- *
* FBILA: Write ledger info
* -------------------------------------------------------------------- *
form list_ledgers tables pcurtab structure no_curtab.
data: Curt_txt like dd07t-DDTEXT.
     loop at pcurtab.
       if pcurtab-usehsl = 1.
          clear curt_txt.
          select single DDText into Curt_txt from dd07t
                                   where Domname = 'CURTP'
                                       and DDLanguage = sy-LANGU
                                       and AS4LOCAL = 'A'
                                       and DOMVALUE_L = pcurtab-curt1.
          write :/ sy-vline no-gap,
                   'Ledger',
                   pcurtab-rldnr,
                   '-'.
          write : 'HSL-Fields: Currency',
                   pcurtab-curr1,
                   'Currency Type',
                   pcurtab-curt1,
                   (50) Curt_txt.
          write : 115 sy-vline.
       endif.
       if pcurtab-useksl = 1.
          clear curt_txt.
          select single DDText into Curt_txt from dd07t
                                   where Domname = 'CURTP'
                                       and DDLanguage = sy-LANGU
                                       and AS4LOCAL = 'A'
                                       and DOMVALUE_L = pcurtab-curt2.

          write :/ sy-vline no-gap,
                   'Ledger',
                   pcurtab-rldnr,
                   '-'.

          write : 'KSL-Fields: Currency',
                   pcurtab-curr2,
                   'Currency Type',
                   pcurtab-curt2,
                   (50) Curt_txt.
          write : 115 sy-vline.
       endif.

     endloop.
endform.

* -------------------------------------------------------------------- *
* FBILA: Write account header
* -------------------------------------------------------------------- *
form accnt_header_bila using Compare_mode type c.
      format color col_normal.
      if Compare_mode = 'S'.
        write:/ sy-vline no-gap,
         (11) 'Account' no-gap,
         (6) 'RLDNR' no-gap,
         (6) 'GJAHR' no-gap,
         (6) 'GSBER' no-gap,
         (6) 'RTCUR' no-gap,
         (9) 'Field' no-gap,
         (22) 'Debit' no-gap right-justified,
         (23) 'Credit' no-gap right-justified,
         (23) 'Balance' no-gap right-justified,
         (1) ' ' color col_normal no-gap,
       sy-vline no-gap.
       elseif compare_mode = 'N'.
         write:/ sy-vline no-gap,
          (11) 'Account' no-gap,
          (6)  ' ' no-gap,
          (18) 'GJAHR' no-gap,
          (9) 'Field' no-gap,
          (22) 'Debit' no-gap right-justified,
          (23) 'Credit' no-gap right-justified,
          (23) 'Balance' no-gap right-justified,
          (1) ' ' color col_normal no-gap,
          sy-vline no-gap.
       elseif  compare_mode = 'M'.
         write:/ sy-vline no-gap,
          (17) 'Account' color col_normal no-gap,
           (6) 'GJAHR' color col_normal no-gap,
          (12) 'SHBKZ' color col_normal no-gap,
           (9) 'Field' color col_normal no-gap,
          (22) 'Debit' no-gap right-justified,
          (23) 'Credit' no-gap right-justified,
          (23) 'Balance' no-gap right-justified,
          (1) ' ' color col_normal no-gap,
          sy-vline no-gap.
       endif.
       format color off.
endform.

* -------------------------------------------------------------------- *
* F070: Compare calc. Txn.Figs. to real Txn.Figs (G/L)
* -------------------------------------------------------------------- *

form hb_vgl tables tb structure tvz
                 curtab structure no_curtab
                 using  pt001 like t001
                        canrep type c
                        compare_from type any
                        recursion_level type c.
data: rpmax like glt0-rpmax value 16,
      colltab like tvz occurs 10 with header line,
      re_init like tvz.

re_init-accnt = c_init_accnt_no.
perform get_rpmax using pt001-periv
                  changing rpmax.
new-line.
uline (115).
if ( x_kredi is initial and x_debi is initial )
   and recursion_level = 'A'.
   format color col_positive.
   write:/ sy-vline no-gap,
        (13) 'Company Code' no-gap,
        (4)  pt001-bukrs no-gap,
        (1) ' ' no-gap,
        (85) pt001-butxt no-gap,
        (10) compare_from no-gap right-justified,
        sy-vline no-gap.
        perform list_ledgers tables curtab.
        format color off.
endif.
data stringbuf(100) type c.
concatenate 'Comparison' compare_from '- GLT0' 'Level' recursion_level
                                               into stringbuf
             separated by space.
write:/ sy-vline no-gap,
        (113) stringbuf color col_total no-gap,
        sy-vline no-gap.

data: buffer1 like huge_amount, buffer2 like huge_amount,
      buffer3 like huge_amount, buffer4 like huge_amount,
      buffer5 like huge_amount, buffer6 like huge_amount,
      err_cnt type i value 0, firster type i,
      lastaccnt like bseg-hkont.
sort tb by accnt rldnr gjahr gsber pswsl monat.

*   ***** Reinitialize the statics variables in write_f070_sako ****** *
perform write_f070_sako tables curtab using re_init 1 recursion_level.
*   ****************************************************************** *
loop at tb.
  clear: buffer1, buffer2, buffer3, buffer4, buffer5, buffer6.

  buffer1 = tb-tslsd.  "TB-tsls - TV-tsls.
  buffer2 = tb-hslsd.  "TB-hsls - TV-hsls.
  buffer3 = tb-kslsd.  "TB-ksls - TV-ksls.
  buffer4 = tb-tslhd.  "TB-tslh - TV-tslh.
  buffer5 = tb-hslhd.  "TB-hslh - TV-hslh.
  buffer6 = tb-kslhd.  "TB-kslh - TV-kslh.
  if buffer1 <> 0 or buffer2 <> 0 or buffer3 <> 0
  or buffer4 <> 0 or buffer5 <> 0 or buffer6 <> 0.
    perform rekursion_vorbereiten tables tb colltab
                                   using recursion_level 'S'.

    if firster = 0.
      firster = 1.
      format color col_normal.
      write:/ sy-vline no-gap,

       (11) 'Account' no-gap,
       (6) 'RLDNR' no-gap,
       (6) 'GJAHR' no-gap,
       (6) 'GSBER' no-gap,
       (6) 'PSWSL' no-gap,
       (9) 'Field' no-gap,
       (22) compare_from no-gap right-justified,
       (23) 'GLT0' no-gap right-justified,
       (23) 'Difference' no-gap right-justified,
       (1) ' ' color col_normal no-gap,
       sy-vline no-gap.
       format color off.
    else.
      if lastaccnt <> tb-accnt.
*         ******** Reinit statics in 'write_f070_sako' *********
          perform write_f070_sako tables curtab
                                   using re_init 1 recursion_level.
*         ******************************************************
      endif.
    endif.
    lastaccnt = tb-accnt.
    endif.    " any of buffer1-6 <> 0.
  if buffer1 <> 0.
    add 1 to err_cnt.
    perform write_f070_sako tables curtab using tb 1 recursion_level.
    if canrep = 'X'.
      perform differenzen_sammeln
                          using tb pt001-bukrs 'TSL' 'S' buffer1 rpmax.
    endif.
  endif.
  if buffer2 <> 0.
    add 1 to err_cnt.
    perform write_f070_sako tables curtab using tb 2 recursion_level.
    if canrep = 'X'.
      perform differenzen_sammeln
                      using tb pt001-bukrs 'HSL' 'S' buffer2 rpmax.
    endif.

  endif.
  if buffer3 <> 0.
    add 1 to err_cnt.
    perform write_f070_sako tables curtab using tb 3 recursion_level.
    if canrep = 'X'.
      perform differenzen_sammeln
                       using tb pt001-bukrs 'KSL' 'S' buffer3 rpmax.
    endif.
  endif.
  if buffer4 <> 0.
    add 1 to err_cnt.
    perform write_f070_sako tables curtab using tb 4 recursion_level.
    if canrep = 'X'.
      perform differenzen_sammeln
                      using tb pt001-bukrs 'TSL' 'H' buffer4 rpmax.
    endif.
  endif.
  if buffer5 <> 0.
    add 1 to err_cnt.
    perform write_f070_sako tables curtab using tb 5 recursion_level.
    if canrep = 'X'.
      perform differenzen_sammeln
                          using tb pt001-bukrs 'HSL' 'H' buffer5 rpmax.
    endif.
  endif.
  if buffer6 <> 0.
    add 1 to err_cnt.
    perform write_f070_sako tables curtab using tb 6 recursion_level.
    if canrep = 'X'.
      perform differenzen_sammeln
                   using tb pt001-bukrs 'KSL' 'H' buffer6 rpmax.
    endif.
  endif.
endloop.

if err_cnt = 0.
   write: 95(20) 'No Differences found' color col_total no-gap.
else.
  if recursion_level = 'D'.
*    ******* after the last step of recursion: exit *******
     exit.
  else.

*   ******** Jump into recursion ********
    data: next_recursion_level type c.
    if recursion_level = 'A'.
      next_recursion_level = 'B'.
    elseif recursion_level = 'B'.
      next_recursion_level = 'C'.
    elseif recursion_level = 'C'.
      next_recursion_level = 'D'.
    endif.

    perform hb_vgl tables colltab curtab
                    using pt001 '' compare_from next_recursion_level.
  endif.
endif.
endform.
* -------------------------------------------------------------------- *
* F070, F190 Prepare recursion step
* -------------------------------------------------------------------- *
form rekursion_vorbereiten tables tb structure tvz
                                  colltab structure tvz
                           using  rekursions_stufe type c
                                  mode type c.
      colltab = tb.
  case mode.
    when 'S'.
*     ************ G/L-accounts *********************
      if colltab-hslsd = 0.
         clear: colltab-hslsb, colltab-hslsv.
      endif.
      if colltab-hslhd = 0.
         clear: colltab-hslhb, colltab-hslhv.
      endif.
      if colltab-kslsd = 0.
         clear: colltab-kslsb, colltab-kslsv.
      endif.
      if colltab-kslhd = 0.
         clear: colltab-kslhb, colltab-kslhv.
      endif.
      clear: colltab-tslsd, colltab-tslsb, colltab-tslsv,
             colltab-tslhd, colltab-tslhb, colltab-tslhv.

      Case rekursions_stufe.
        when 'A'.
          colltab-pswsl = '*****'.
          colltab-gsber = '*****'.
          collect colltab.

        when 'B'.
          colltab-accnt = '**********'.
          collect colltab.

        When 'C'.
           colltab-monat = '**'.
           colltab-shbkz = '**'.
           collect colltab.
      endcase.

    when 'N'.
*     **************** Subledger normal transactions
      if colltab-hslsd = 0.
        clear: colltab-hslsb,
               colltab-hslsv.
      endif.
      if colltab-hslhd = 0.
        clear: colltab-hslhb,
               colltab-hslhv.
      endif.
      if tb-tslsd = 0.
        clear: colltab-tslsb,
               colltab-tslsv.
      endif.

      Case rekursions_stufe.

        When 'B'.
          colltab-monat = '**'. " important for normal txns
          colltab-shbkz = '**'. " important for spec. G/L txns
          collect colltab.

        When '' or 'X'.
          colltab-accnt = '**********'.
          collect colltab.

      endcase.
  endcase.
endform.
* -------------------------------------------------------------------- *
* FBILA Prepare recursion step
* -------------------------------------------------------------------- *

form rekursion_vorbereiten_bila tables tb structure tvz
                                  colltab structure tvz
                           using  rekursions_stufe type c
                                  mode type c.
      colltab = tb.
  case mode.
    when 'S'.
*     ************ G/L-accounts *********************
      if colltab-hslsd = 0.
*         clear: colltab-hslsb, colltab-hslsv.
      endif.
      if colltab-hslhd = 0.
*         clear: colltab-hslhb, colltab-hslhv.
      endif.
      if colltab-kslsd = 0.
*         clear: colltab-kslsb, colltab-kslsv.
      endif.
      if colltab-kslhd = 0.
*         clear: colltab-kslhb, colltab-kslhv.
      endif.
      clear: colltab-tslsd, colltab-tslsb, colltab-tslsv,
             colltab-tslhd, colltab-tslhb, colltab-tslhv.

      Case rekursions_stufe.
        when 'A'.
          colltab-pswsl = '*****'.
          colltab-gsber = '*****'.
          collect colltab.

        when 'B'.
          colltab-accnt = '**********'.
          collect colltab.

        When 'C'.
           colltab-monat = '**'.
           colltab-shbkz = '**'.
           collect colltab.
      endcase.

    when 'N' or 'M'.
*     **************** Subledger normal transactions
      if colltab-hslsd = 0.
*        clear: colltab-hslsb,
*               colltab-hslsv.
      endif.
      if colltab-hslhd = 0.
*        clear: colltab-hslhb,
*               colltab-hslhv.
      endif.
      if tb-tslsd = 0.
*       clear: colltab-tslsb,
*              colltab-tslsv.
      endif.

      Case rekursions_stufe.

        When 'B'.
          colltab-monat = '**'. " important for normal txns
          colltab-shbkz = '**'. " important for spec. G/L txns
          collect colltab.

        When 'A'.
          colltab-accnt = '**********'.
          collect colltab.

      endcase.
  endcase.
endform.

* -------------------------------------------------------------------- *
* F070: Compare calc. Txn.Figs. to real Txn.Figs (Sub-ledger)          *
* -------------------------------------------------------------------- *
form nb_vgl tables tb structure tvz
                   curtab structure no_curtab
            using  pt001 like t001
                   name like string100
                   compare_from type any
                   canrep type c.

  data: buffer1 like huge_amount, buffer2 like huge_amount,
        buffer5 like huge_amount,
        err_cnt type i value 0,
        firster type i,
        bkrs like t001-bukrs,
        lastaccnt like bseg-hkont,
        colltab like tvz occurs 10 with header line.



bkrs = pt001-bukrs.
new-line.
uline (115).
if ( name = 'KNC1' or x_debi is initial  ) and canrep ca ' X'.
  format color col_positive.
  write:/ sy-vline no-gap,
        (13) 'Company Code' no-gap,
        (4)  bkrs no-gap,
        (1) ' ' no-gap,
        (85) pt001-butxt no-gap,
        (10) compare_from no-gap right-justified,
        sy-vline no-gap.
        perform list_ledgers tables curtab.
  format color off.
endif.
data stringbuf(100) type c.
data lev type c.
if canrep ca ' X'.
  lev = 'A'.
else.
  lev = canrep.
endif.

concatenate 'Comparison' compare_from '-' name 'Level' lev
             into stringbuf separated by space.

write:/ sy-vline no-gap,
        (113) stringbuf color col_total no-gap,
        sy-vline no-gap.
  sort tb by accnt gjahr monat.
  loop at tb.
    clear: buffer1, buffer2, buffer5.
    buffer1 = tb-tslsd. "TB-tsls - TV-tsls.
    buffer2 = tb-hslsd. "TB-hsls - TV-hsls.
    buffer5 = tb-hslhd. "TB-hslh - TV-hslh.
    if buffer1 <> 0 or buffer2 <> 0 or buffer5 <> 0.
*     ***********************
      perform rekursion_vorbereiten tables tb colltab
                                   using canrep 'N'.
*     ***********************
      if firster = 0.
        firster = 1.
        format color col_normal.
        write:/ sy-vline no-gap,
         (11) 'Account' no-gap,
         (6)  ' ' no-gap,
         (18) 'GJAHR' no-gap,
         (9) 'Field' no-gap,
         (22) compare_from no-gap right-justified,
         (23) name no-gap right-justified,
         (23) 'Difference' no-gap right-justified,
         (1) ' ' no-gap,
         sy-vline no-gap.
         new-line.
         uline (115).
         format color off.
      else.
        if lastaccnt <> tb-accnt.
           new-line.
           uline (115).
        endif.
      endif.
      lastaccnt = tb-accnt.

    endif.
    if buffer1 <> 0.
      add 1 to err_cnt.
      perform write_f070_nb using tb 1 lev pt001.
      if canrep = 'X'.
        perform differenzen_sammeln using tb bkrs name 'U' buffer1 16.
      endif.
    endif.
    if buffer2 <> 0.
      add 1 to err_cnt.
      perform write_f070_nb using tb 2 lev pt001.
      if canrep = 'X'.
        perform differenzen_sammeln using tb bkrs name 'S' buffer2 16.
      endif.
    endif.
    if buffer5 <> 0.
      add 1 to err_cnt.
      perform write_f070_nb using tb 3 lev pt001.
      if canrep = 'X'.
        perform differenzen_sammeln using tb bkrs name 'H' buffer5 16.
      endif.
    endif.

  endloop.
  if err_cnt = 0.
    write: 95(20) 'No Differences found' color col_total no-gap.
  else.
    if canrep = 'C'.
       exit.
    endif.
    if canrep = '' or canrep = 'X'.
      perform nb_vgl tables colltab curtab
                      using pt001 name compare_from 'B'.
    elseif canrep = 'B'.
      perform nb_vgl tables colltab curtab
                      using pt001 name compare_from 'C'.
    endif.
  endif.
endform.
* -------------------------------------------------------------------- *
* F070: Write the diffs for sub-ledger normal transactions
* -------------------------------------------------------------------- *
form write_f070_nb using tb like tvz mode type i level type c
                         pit001 like t001.

format intensified on.

data: mon(2) type c,
      shu type c,
      amntb like huge_amount,
      amntv like huge_amount,
      amntd like huge_amount,
      fld(6) type c.
mon = tb-monat.
if tb-monat is initial.
    mon = '**'.
endif.
if mode = 1.
   format color col_heading.
   shu = 'U'.
   amntb = tb-tslsb.
   amntv = tb-tslsv.
   amntd = tb-tslsd.
elseif mode = 2.
   format color col_key.
   shu = 'S'.
   amntb = tb-hslsb.
   amntv = tb-hslsv.
   amntd = tb-hslsd.
elseif mode = 3.
   format color col_key.
   format intensified off.
   shu = 'H'.
   amntb = tb-hslhb.
   amntv = tb-hslhv.
   amntd = tb-hslhd.
endif.
concatenate 'UM' mon '_' shu into fld.

      write:/ sy-vline no-gap,
              (11) tb-accnt no-gap,
              (6) ' ' no-gap,
              (18) tb-gjahr no-gap,
              (9) fld no-gap, sy-vline no-gap.

      if level = 'A'.
        format color col_normal.
      else.
        format color col_total.
      endif.
      if shu = 'S'.
        format intensified off.
      else.
        format intensified on.
      endif.
      write:  (22) amntb currency pit001-waers no-gap, sy-vline no-gap,
              (22) amntv currency pit001-waers no-gap, sy-vline no-gap,
              (22) amntd currency pit001-waers no-gap, sy-vline no-gap.

format intensified on.
format color off.

endform.
* -------------------------------------------------------------------- *
* F070: Compare calc. Txn.Figs. to real Txn.Figs (Sub-ledger Sp.G/L Txn)
* -------------------------------------------------------------------- *
form shb_vgl tables tb structure tvz
                     using  pt001 like t001
                            name like string100
                            compare_from type any
                            canrep type c
                            canshb type c.


data: rpmax like glt0-rpmax value 16,
      colltab like tvz occurs 10 with header line.
perform get_rpmax using pt001-periv
                  changing rpmax.
data: rpmax2 like bkpf-monat.
rpmax2 = rpmax.
  data: err_cnt type i value 0,
        firster type i,
        lastaccnt like bseg-hkont.
new-line.
uline (115).
data stringbuf(100) type c.
data lev type c.
if canrep ca ' X'.
  lev = 'A'.
else.
  lev = canrep.
endif.

concatenate 'Comparison' compare_from '-' name 'Level' lev
             into stringbuf separated by space.

write:/ sy-vline no-gap,
        (113) stringbuf color col_total no-gap,
        sy-vline no-gap.
if canshb = 'X'.
  sort tb by accnt gjahr shbkz.
  loop at tb.
    check tb-hslsd <> 0 or tb-hslhd <> 0.
*     ***********************
      perform rekursion_vorbereiten tables tb colltab
                                   using canrep 'N'.

      add 1 to err_cnt.
      if firster = 0.
          firster = 1.
          perform write_header_shp using compare_from name.
      else.
        if lastaccnt <> tb-accnt.
           new-line.
           uline (115).
        endif.
      endif.
      lastaccnt = tb-accnt.
      if tb-hslsd <> 0.
        format intensified on.
        perform write_f070_err_shb using pt001 tb 'S' lev.
        if canrep = 'X'.
          perform differenzen_sammeln
          using tb pt001-bukrs name 'S' tb-hslsd 16.
        endif.
      endif.
      if tb-hslhd <> 0.
        format intensified off.
        perform write_f070_err_shb using pt001 tb 'H' lev.
        format intensified on.
        if canrep = 'X'.
          perform differenzen_sammeln
          using tb pt001-bukrs name 'H' tb-hslhd 16.
        endif.
      endif.
  endloop.
if err_cnt = 0.
  write: 95(20) 'No Differences found' color col_total no-gap.
else.
  if canrep = 'C'.
     exit.
  endif.

  if canrep = '' or canrep = 'X'.
    perform shb_vgl tables colltab
                    using pt001 name
                          compare_from 'B' canshb.
  elseif canrep = 'B'.
    perform shb_vgl tables colltab
                    using pt001 name
                          compare_from 'C' canshb.
  endif.
endif.
else. " <-- p_pmonat
  write:/ sy-vline no-gap,
       (55) 'Not checked - Check requires a period range from 01 to'
              color col_normal no-gap,
       (3) rpmax2 color col_normal no-gap left-justified,
       (55) '(all Periods)' color col_normal no-gap,
          sy-vline no-gap.

endif. " <-- p_pmonat
endform.
* -------------------------------------------------------------------- *
*                     Write header for Sp.G/L tr.
* -------------------------------------------------------------------- *
form write_header_shp using compare_from type any
                            compare_to type any.
 write:/ sy-vline no-gap,
     (17) 'Account' color col_normal no-gap,
     (6) 'GJAHR' color col_normal no-gap,
     (12) 'SHBKZ' color col_normal no-gap,
     (9) 'Field' color col_normal no-gap,
     (22) compare_from color col_normal no-gap right-justified,
     (23) compare_to color col_normal no-gap right-justified,
     (23) 'Difference' color col_normal no-gap right-justified,
     (1) ' ' color col_normal no-gap,
     sy-vline no-gap.
     new-line.
     uline (115).
endform.


* -------------------------------------------------------------------- *
*          Write the diffs F070/F190 ...vs GLT0
* -------------------------------------------------------------------- *
form write_f070_err_shb using pit001 like t001 tb type ty_trans
                              sh type any level type c.
  if sh = 'S'.
      format color col_key.
      write:/ sy-vline no-gap,
              (17) tb-accnt no-gap, " sy-vline no-gap,
              (6)  tb-gjahr no-gap, " sy-vline no-gap,
              (12)  tb-shbkz no-gap, " sy-vline no-gap.
              (9) 'SOLLL' no-gap, sy-vline no-gap.
       if level = 'A'.
         format color col_normal.
       else.
         format color col_total.
       endif.
  write: (22) tb-hslsb currency pit001-waers no-gap, sy-vline no-gap,
         (22) tb-hslsv currency pit001-waers no-gap, sy-vline no-gap,
         (22) tb-hslsd currency pit001-waers no-gap, sy-vline no-gap.
  else.
      format color col_key.
      write:/ sy-vline no-gap,
              (17) tb-accnt no-gap, " sy-vline no-gap,
              (6)  tb-gjahr no-gap, " sy-vline no-gap,
              (12)  tb-shbkz no-gap, " sy-vline no-gap.
              (9) 'HABNL' no-gap, sy-vline no-gap.

       if level = 'A'.
         format color col_normal.
       else.
         format color col_total.
       endif.
   write: (22) tb-hslhb currency pit001-waers no-gap, sy-vline no-gap,
          (22) tb-hslhv currency pit001-waers no-gap, sy-vline no-gap,
          (22) tb-hslhd currency pit001-waers no-gap, sy-vline no-gap.

  endif.
  format color off.
endform.
* -------------------------------------------------------------------- *
* Determine RPMAX for GLT0 for a given Period-version                  *
* -------------------------------------------------------------------- *
form get_rpmax using pperiv like t001-periv
               changing rpmax like glt0-rpmax.
  select single * from t009 where periv = pperiv.
    if sy-subrc = 0.
      rpmax = t009-anzbp + t009-anzsp.
    endif.
endform.
* -------------------------------------------------------------------- *
*         Avoid initial entries in Txn. Figs.
* -------------------------------------------------------------------- *
form avoid_zero_amount using name type any.
if name = 'GLT0'.
     if glt0-tslvt = 0 and glt0-hslvt = 0 and glt0-kslvt = 0
    and glt0-tsl01 = 0 and glt0-hsl01 = 0 and glt0-ksl01 = 0
    and glt0-tsl02 = 0 and glt0-hsl02 = 0 and glt0-ksl02 = 0
    and glt0-tsl03 = 0 and glt0-hsl03 = 0 and glt0-ksl03 = 0
    and glt0-tsl04 = 0 and glt0-hsl04 = 0 and glt0-ksl04 = 0
    and glt0-tsl05 = 0 and glt0-hsl05 = 0 and glt0-ksl05 = 0
    and glt0-tsl06 = 0 and glt0-hsl06 = 0 and glt0-ksl06 = 0
    and glt0-tsl07 = 0 and glt0-hsl07 = 0 and glt0-ksl07 = 0
    and glt0-tsl08 = 0 and glt0-hsl08 = 0 and glt0-ksl08 = 0
    and glt0-tsl09 = 0 and glt0-hsl09 = 0 and glt0-ksl09 = 0
    and glt0-tsl10 = 0 and glt0-hsl10 = 0 and glt0-ksl10 = 0
    and glt0-tsl11 = 0 and glt0-hsl11 = 0 and glt0-ksl11 = 0
    and glt0-tsl12 = 0 and glt0-hsl12 = 0 and glt0-ksl12 = 0
    and glt0-tsl13 = 0 and glt0-hsl13 = 0 and glt0-ksl13 = 0
    and glt0-tsl14 = 0 and glt0-hsl14 = 0 and glt0-ksl14 = 0
    and glt0-tsl15 = 0 and glt0-hsl15 = 0 and glt0-ksl15 = 0
    and glt0-tsl16 = 0 and glt0-hsl16 = 0 and glt0-ksl16 = 0.
    delete glt0.
  endif.
endif.
if name = 'KNC1'.
   if knc1-umsav = 0
   and knc1-um01h = 0 and knc1-um01s = 0 and knc1-um01u = 0
   and knc1-um02h = 0 and knc1-um02s = 0 and knc1-um02u = 0
   and knc1-um03h = 0 and knc1-um03s = 0 and knc1-um03u = 0
   and knc1-um04h = 0 and knc1-um04s = 0 and knc1-um04u = 0
   and knc1-um05h = 0 and knc1-um05s = 0 and knc1-um05u = 0
   and knc1-um06h = 0 and knc1-um06s = 0 and knc1-um06u = 0
   and knc1-um07h = 0 and knc1-um07s = 0 and knc1-um07u = 0
   and knc1-um08h = 0 and knc1-um08s = 0 and knc1-um08u = 0
   and knc1-um09h = 0 and knc1-um09s = 0 and knc1-um09u = 0
   and knc1-um10h = 0 and knc1-um10s = 0 and knc1-um10u = 0
   and knc1-um11h = 0 and knc1-um11s = 0 and knc1-um11u = 0
   and knc1-um12h = 0 and knc1-um12s = 0 and knc1-um12u = 0
   and knc1-um13h = 0 and knc1-um13s = 0 and knc1-um13u = 0
   and knc1-um14h = 0 and knc1-um14s = 0 and knc1-um14u = 0
   and knc1-um15h = 0 and knc1-um15s = 0 and knc1-um15u = 0
   and knc1-um16h = 0 and knc1-um16s = 0 and knc1-um16u = 0
   and knc1-babzg = 0
   and knc1-uabzg = 0
   and knc1-kzins = 0
   and knc1-kumag = 0.
     delete knc1.
  endif.
endif.
if name = 'LFC1'.
   if lfc1-umsav = 0
   and lfc1-um01h = 0 and lfc1-um01s = 0 and lfc1-um01u = 0
   and lfc1-um02h = 0 and lfc1-um02s = 0 and lfc1-um02u = 0
   and lfc1-um03h = 0 and lfc1-um03s = 0 and lfc1-um03u = 0
   and lfc1-um04h = 0 and lfc1-um04s = 0 and lfc1-um04u = 0
   and lfc1-um05h = 0 and lfc1-um05s = 0 and lfc1-um05u = 0
   and lfc1-um06h = 0 and lfc1-um06s = 0 and lfc1-um06u = 0
   and lfc1-um07h = 0 and lfc1-um07s = 0 and lfc1-um07u = 0
   and lfc1-um08h = 0 and lfc1-um08s = 0 and lfc1-um08u = 0
   and lfc1-um09h = 0 and lfc1-um09s = 0 and lfc1-um09u = 0
   and lfc1-um10h = 0 and lfc1-um10s = 0 and lfc1-um10u = 0
   and lfc1-um11h = 0 and lfc1-um11s = 0 and lfc1-um11u = 0
   and lfc1-um12h = 0 and lfc1-um12s = 0 and lfc1-um12u = 0
   and lfc1-um13h = 0 and lfc1-um13s = 0 and lfc1-um13u = 0
   and lfc1-um14h = 0 and lfc1-um14s = 0 and lfc1-um14u = 0
   and lfc1-um15h = 0 and lfc1-um15s = 0 and lfc1-um15u = 0
   and lfc1-um16h = 0 and lfc1-um16s = 0 and lfc1-um16u = 0.
     delete lfc1.
  endif.
endif.
if name = 'KNC3'.
  if knc3-saldv = 0 and knc3-solll = 0 and knc3-habnl = 0.
   delete knc3.
  endif.
endif.
if name = 'LFC3'.
  if lfc3-saldv = 0 and lfc3-solll = 0 and lfc3-habnl = 0.
   delete lfc3.
  endif.
endif.

endform.
* -------------------------------------------------------------------- *
*                    F070: Collect Differences                         *
* -------------------------------------------------------------------- *
form differenzen_sammeln using tb like tvz
                             bkrs like bseg-bukrs
                             name type any
                             sh
                             delta like huge_amount
                             prpmax like glt0-rpmax.
  clear tdelta.
  tdelta-name = name.
  tdelta-bukrs = bkrs.
  tdelta-accnt = tb-accnt.
  tdelta-rldnr = tb-rldnr.
  tdelta-shbkz = tb-shbkz.
  tdelta-gsber = tb-gsber.
  tdelta-gjahr = tb-gjahr.
  tdelta-monat = tb-monat.
  tdelta-shkzg = sh.
  tdelta-pswsl = tb-pswsl.
  tdelta-delta = delta.
  tdelta-rpmax = prpmax.
  append tdelta.
endform.
* -------------------------------------------------------------------- *
*                    F070: Change Txn Figs.                            *
* -------------------------------------------------------------------- *
form vz_korrigieren.
loop at tdelta.
clear: glt0, knc1, lfc1, knc3, lfc3.
* <------------------------ GLT0 UPDATE ------------------------------
if tdelta-name cp '*SL'.
  select single * from skb1 where bukrs = tdelta-bukrs
                              and saknr = tdelta-accnt.
  if sy-subrc <> 0.
     write:/ 'No SKB1-Entry, could not change Transaction Figures for:'.
     write:/ tdelta-bukrs, tdelta-accnt.
     continue.
  endif.
  select single * from glt0 where rldnr = tdelta-rldnr
                              and rrcty = '0'
                              and rvers = '001'
                              and bukrs = tdelta-bukrs
                              and ryear = tdelta-gjahr
                              and racct = tdelta-accnt
                              and rbusa = tdelta-gsber
                              and rtcur = tdelta-pswsl
                              and drcrk = tdelta-shkzg
                              and rpmax = '016'.

    if sy-subrc <> 0.
      glt0-rldnr = tdelta-rldnr.
      glt0-rrcty = '0'.
      glt0-rvers = '001'.
      glt0-bukrs = tdelta-bukrs.
      glt0-ryear = tdelta-gjahr.
      glt0-racct = tdelta-accnt.
      glt0-rbusa = tdelta-gsber.
      glt0-rtcur = tdelta-pswsl.
      glt0-drcrk = tdelta-shkzg.
      glt0-rpmax = '016'.
    endif.
    perform hb_update using tdelta.
    modify glt0.
    perform avoid_zero_amount using 'GLT0'.

endif.
* --------------------------------------------------------------------
* <------------------------ KNC1 UPDATE ------------------------------
if tdelta-name = 'KNC1'.
  select single * from knb1 where bukrs = tdelta-bukrs
                              and kunnr = tdelta-accnt.
  if sy-subrc <> 0.
     write:/ 'No KNB1-Entry, could not change Transaction Figures for:'.
     write:/ tdelta-bukrs, tdelta-accnt.
     continue.
  endif.

  select single * from knc1 where bukrs = tdelta-bukrs
                              and kunnr = tdelta-accnt
                              and gjahr = tdelta-gjahr.
  if sy-subrc <> 0.
    knc1-bukrs = tdelta-bukrs.
    knc1-kunnr = tdelta-accnt.
    knc1-gjahr = tdelta-gjahr.
    knc1-erdat = sy-datum.
    knc1-usnam = sy-repid.
  endif.
  perform nb_update using tdelta.
  modify knc1.
  perform avoid_zero_amount using 'KNC1'.
endif.
* --------------------------------------------------------------------
* <----------------------- LFC1 UPDATE -------------------------------
if tdelta-name = 'LFC1'.
  select single * from lfb1 where bukrs = tdelta-bukrs
                              and lifnr = tdelta-accnt.
  if sy-subrc <> 0.
     write:/ 'No LFB1-Entry, could not change Transaction Figures for:'.
     write:/ tdelta-bukrs, tdelta-accnt.
     continue.
  endif.

  select single * from lfc1 where bukrs = tdelta-bukrs
                              and lifnr = tdelta-accnt
                              and gjahr = tdelta-gjahr.
  if sy-subrc <> 0.
    lfc1-bukrs = tdelta-bukrs.
    lfc1-lifnr = tdelta-accnt.
    lfc1-gjahr = tdelta-gjahr.
    lfc1-erdat = sy-datum.
    lfc1-usnam = sy-repid.
  endif.
  perform nb_update using tdelta.
  modify lfc1.
  perform avoid_zero_amount using 'LFC1'.
endif.
* --------------------------------------------------------------------
* <--------------------- KNC3 UPDATE ---------------------------------
if tdelta-name = 'KNC3'.
  select single * from knb1 where bukrs = tdelta-bukrs
                              and kunnr = tdelta-accnt.
  if sy-subrc <> 0.
     write:/ 'No KNB1-Entry, could not change Transaction Figures for:'.
     write:/ tdelta-bukrs, tdelta-accnt.
     continue.
  endif.

  select single * from knc3 where bukrs = tdelta-bukrs
                              and kunnr = tdelta-accnt
                              and shbkz = tdelta-shbkz
                              and gjahr = tdelta-gjahr.
  if sy-subrc <> 0.
    knc3-bukrs = tdelta-bukrs.
    knc3-kunnr = tdelta-accnt.
    knc3-gjahr = tdelta-gjahr.
    knc3-shbkz = tdelta-shbkz.
  endif.
  perform nb_update using tdelta.
  modify knc3.
  perform avoid_zero_amount using 'KNC3'.
endif.
* --------------------------------------------------------------------
* <--------------------- LFC3 UPDATE ---------------------------------
if tdelta-name = 'LFC3'.
  select single * from lfb1 where bukrs = tdelta-bukrs
                              and lifnr = tdelta-accnt.
  if sy-subrc <> 0.
     write:/ 'No LFB1-Entry, could not change Transaction Figures for:'.
     write:/ tdelta-bukrs, tdelta-accnt.
     continue.
  endif.

  select single * from lfc3 where bukrs = tdelta-bukrs
                              and lifnr = tdelta-accnt
                              and shbkz = tdelta-shbkz
                              and gjahr = tdelta-gjahr.
  if sy-subrc <> 0.
    lfc3-bukrs = tdelta-bukrs.
    lfc3-lifnr = tdelta-accnt.
    lfc3-gjahr = tdelta-gjahr.
    lfc3-shbkz = tdelta-shbkz.
  endif.
  perform nb_update using tdelta.
  modify lfc3.
  perform avoid_zero_amount using 'LFC3'.
endif.
endloop.
describe table tdelta lines sy-tfill.
if sy-batch is initial.
  message i000 with sy-tfill 'Entries changed'.
endif.


clear tdelta.
refresh tdelta.
endform.


* -------------------------------------------------------------------- *
*                      F070: KNC1/LFC1 Change                          *
* -------------------------------------------------------------------- *
define vz_update.
if tb-monat = &1.
  amount_delta = tb-delta.
  if tb-shkzg = 'S'.
    amount_before = &2-um&1s.
    &2-um&1s = &2-um&1s + tb-delta.
    amount_after = &2-um&1s.
  endif.
  if tb-shkzg = 'H'.
    amount_before = &2-um&1h.
    &2-um&1h = &2-um&1h + tb-delta.
    amount_after = &2-um&1h.
  endif.
  if tb-shkzg = 'U'.
    amount_before = &2-um&1u.
    &2-um&1u = &2-um&1u + tb-delta.
    amount_after = &2-um&1u.
  endif.
  write:/ tb-name,
          &2-bukrs,
          tb-accnt,
          &2-gjahr,
          tb-shkzg,
          tb-monat,
          'Before',
          amount_before,
          'After',
          amount_after,
          'Delta',
          amount_delta.

endif.
end-of-definition.
* -------------------------------------------------------------------- *
*                      F070: GLT0 Change                               *
* -------------------------------------------------------------------- *
define vz_update_glt0.
if tb-monat = &1.
  amount_delta = tb-delta.
  if tb-name = 'TSL'.
    amount_before = glt0-tsl&1.
    glt0-tsl&1 = glt0-tsl&1 + tb-delta.
    amount_after = glt0-tsl&1.
  endif.
  if tb-name = 'HSL'.
    amount_before = glt0-hsl&1.
    glt0-hsl&1 = glt0-hsl&1 + tb-delta.
    amount_after = glt0-hsl&1.
  endif.
  if tb-name = 'KSL'.
    amount_before = glt0-ksl&1.
    glt0-ksl&1 = glt0-ksl&1 + tb-delta.
    amount_after = glt0-ksl&1.
  endif.
  write:/ GLT0-rldnr,
          GLT0-bukrs,
          GLT0-racct,
          GLT0-ryear,
          GLT0-rbusa,
          GLT0-drcrk,
          GLT0-rtcur,
          tb-name,
          tb-monat,
          'Before',
          amount_before,
          'After',
          amount_after,
          'Delta',
          amount_delta.
endif.
end-of-definition.

* -------------------------------------------------------------------- *
*                      F070: KNC3/LFC3 Change
* -------------------------------------------------------------------- *
define vz_update_shb.
  amount_delta = tb-delta.
  if tb-shkzg = 'S'.
    amount_before = &1-solll.
    &1-solll = &1-solll + tb-delta.
    amount_after = &1-solll.
  endif.
  if tb-shkzg = 'H'.
    amount_before = &1-habnl.
    &1-habnl = &1-habnl + tb-delta.
    amount_before = &1-habnl.
  endif.
  write:/ tb-name,
          &1-bukrs,
          tb-accnt,
          &1-gjahr,
          &1-shbkz,
          'Before',
          amount_before,
          'After',
          amount_after,
          'Delta',
          amount_delta.

end-of-definition.


* -------------------------------------------------------------------- *
*                     F070: Subledger Changes                          *
* -------------------------------------------------------------------- *
form nb_update using tb like tdelta.
  data: amount_before like glt0-hsl01,
        amount_after like glt0-hsl01,
        amount_delta like glt0-hsl01.

if tb-name = 'KNC3'.
   vz_update_shb knc3.
endif.
if tb-name = 'LFC3'.
   vz_update_shb lfc3.
endif.

if tb-name = 'KNC1'.
  vz_update 01 knc1.
  vz_update 02 knc1.
  vz_update 03 knc1.
  vz_update 04 knc1.
  vz_update 05 knc1.
  vz_update 06 knc1.
  vz_update 07 knc1.
  vz_update 08 knc1.
  vz_update 09 knc1.
  vz_update 10 knc1.
  vz_update 11 knc1.
  vz_update 12 knc1.
  vz_update 13 knc1.
  vz_update 14 knc1.
  vz_update 15 knc1.
  vz_update 16 knc1.
endif.

if tb-name = 'LFC1'.
  vz_update 01 lfc1.
  vz_update 02 lfc1.
  vz_update 03 lfc1.
  vz_update 04 lfc1.
  vz_update 05 lfc1.
  vz_update 06 lfc1.
  vz_update 07 lfc1.
  vz_update 08 lfc1.
  vz_update 09 lfc1.
  vz_update 10 lfc1.
  vz_update 11 lfc1.
  vz_update 12 lfc1.
  vz_update 13 lfc1.
  vz_update 14 lfc1.
  vz_update 15 lfc1.
  vz_update 16 lfc1.
endif.



endform.
* -------------------------------------------------------------------- *
*                      F070: G/L update                                *
* -------------------------------------------------------------------- *
form hb_update using tb like tdelta.
  data: amount_before like glt0-hsl01,
        amount_after like glt0-hsl01,
        amount_delta like glt0-hsl01.
  vz_update_glt0 01.
  vz_update_glt0 02.
  vz_update_glt0 03.
  vz_update_glt0 04.
  vz_update_glt0 05.
  vz_update_glt0 06.
  vz_update_glt0 07.
  vz_update_glt0 08.
  vz_update_glt0 09.
  vz_update_glt0 10.
  vz_update_glt0 11.
  vz_update_glt0 12.
  vz_update_glt0 13.
  vz_update_glt0 14.
  vz_update_glt0 15.
  vz_update_glt0 16.
endform.
************************************************************************
*                |---------------------------------|                   *
*                | E n d   o f  F 0 7 0    p a r t |                   *
*                |---------------------------------|                   *
************************************************************************
* -------------------------------------------------------------------- *
*            Debitoren selektieren und pr fen
*                     Index - Bseg
* -------------------------------------------------------------------- *
form debi_select tables iknb1 structure no_knb1
                        iperiv structure tmonat
                        ebseg structure bseg
                 using a_bukrs like t001-bukrs
                 changing p_error_log type ty_error_log.
    perform initialize_progress.
    loop at iknb1.
         clear account_written.
         odd = true.
      if p_any = 'X' or p_oi = 'X'.
         perform bsid_bsad_pruefen tables iperiv
                                          ebseg
                                   using 'BSID'
                                         a_bukrs
                                         iknb1-kunnr
                                changing p_error_log.
      endif.
         clear account_written.
      if p_any = 'X' or p_cl = 'X'.
         perform bsid_bsad_pruefen tables iperiv
                                          ebseg
                                   using 'BSAD'
                                         a_bukrs
                                         iknb1-kunnr
                                changing p_error_log.
      endif.
     endloop. "knb1.
endform.

* -------------------------------------------------------------------- *
*                Kreditoren selektieren und pr fen
*                         Index - Bseg
* -------------------------------------------------------------------- *
form kredi_select tables   ilfb1 structure no_lfb1
                           iperiv structure tmonat
                           ebseg structure bseg
                  using    a_bukrs like t001-bukrs
                  changing p_error_log type ty_error_log.
    perform initialize_progress.
    loop at ilfb1.
         clear account_written.
         odd = true.
      if p_any = 'X' or p_oi = 'X'.
         perform bsik_bsak_pruefen tables iperiv
                                          ebseg
                                   using    'BSIK'
                                            a_bukrs
                                            ilfb1-lifnr
                                   changing p_error_log.
      endif.
      clear account_written.
      if p_any = 'X' or p_cl = 'X'.
         perform bsik_bsak_pruefen tables iperiv
                                          ebseg
                                   using    'BSAK'
                                            a_bukrs
                                            ilfb1-lifnr
                                   changing p_error_log.
      endif.
    endloop. "lfb1.
endform.

* -------------------------------------------------------------------- *
*            Sachkonten selektieren und pr fen
*                    Index - Bseg
* -------------------------------------------------------------------- *
form sako_select tables iskb1 structure no_skb1
                        iperiv structure tmonat
                        ebseg structure bseg
                 using a_bukrs like t001-bukrs
                 changing p_error_log type ty_error_log.

 data : konsist_oi type i,
        masterstring1(80),
        masterstring2(75).
 perform initialize_progress.
 loop at iskb1.
   move-corresponding iskb1 to skb1.
   skb1-bukrs = a_bukrs.
   clear account_written.
   check not iskb1-saknr is initial.
   konsist_oi = true.
   if iskb1-mitkz is initial
     and iskb1-xopvw = 'X' and iskb1-xkres is initial.
*    Offenpostenflag ist gesetzt aber Einzelpostenflag nicht
*    Korrektur der SKB1 erforderlich, danach nochmals Report starten
     concatenate 'Company Code:' a_bukrs 'G/L account' iskb1-saknr
     into masterstring1 separated by space.
     skip.
     write:/ masterstring1 color col_total intensified off.
     concatenate 'SKB1-XKRES = space' 'and SKB1-XOPVW = "X"'
     into masterstring2 separated by space.
     write:/6 masterstring2 color col_heading intensified off.
     write:/10(71) 'G/L master must be corrected, no check possible'
                color col_normal intensified off.
     konsist_oi = false.
   endif.
   if konsist_oi = true.
         odd = true.
     if p_any = 'X' or p_oi = 'X'.
         perform bsis_bsas_pruefen tables iperiv
                                          ebseg
                                   using    'BSIS'
                                            a_bukrs
                                            iskb1-saknr
                                   changing p_error_log.
     endif.
     clear account_written.
     if p_any = 'X' or p_cl = 'X'.
         perform bsis_bsas_pruefen tables iperiv
                                          ebseg
                                   using    'BSAS'
                                            a_bukrs
                                            iskb1-saknr
                                   changing p_error_log.
     endif.

   endif.
 endloop. "skb1.

endform.

* -------------------------------------------------------------------- *
*            Sachkontenindices selektieren und pr fen
* -------------------------------------------------------------------- *
form bsis_bsas_pruefen tables iperiv structure tmonat
                              ebseg structure bseg
                       using name like bseg-bukrs
                             p_bukrs like bseg-bukrs
                             p_saknr like bseg-saknr
                       changing p_error_log type ty_error_log.
data: buffer like bseg,
      buffer2 like bkpf,
      p_cursor type cursor.
ranges: raugbl for bseg-augbl,
        raugdt for bseg-augdt.
      if name ca 'A'.
        raugbl[] = p_augbl[].
        raugdt[] = p_augdt[].
      endif.

  open cursor with hold p_cursor for select * from (name)
      where  bukrs  eq p_bukrs
      and    hkont  eq p_saknr
      and    augdt  in raugdt
      and    augbl  in raugbl

      and    gjahr  in p_gjahr
      and    belnr  in p_belnr
      and    monat  in p_monat
      and    budat  in p_budat
      and    gsber  in p_gsber
      and    pswsl  in p_pswsl
      and    xarch  eq space.
        do.
           fetch next cursor p_cursor into bsis.
           if sy-subrc <> 0.
             close cursor p_cursor.
             exit.
           endif.
           check bsis-budat in  p_budat.
           check bsis-monat in p_monat.
           check bsis-gsber in p_gsber.
           check bsis-pswsl in p_pswsl.
           check bsis-xarch is initial.
           check bsis-waers in p_waers.
           check not bsis-hkont is initial.         " <-- zur Sicherheit
           check not bsis-bukrs is initial.         " <-- zur Sicherheit
           clear buffer.
           move-corresponding bsis to buffer.
           move-corresponding bsis to buffer2.
           add_check.
           perform check_index1 tables   iperiv
                                         ebseg
                                using    buffer
                                         buffer2
                                         name
                                changing p_error_log.
      enddo.
      if repair = 'X' or x_delhd = 'X' or x_delind = 'X'.
        commit work.
      endif.
endform.

* -------------------------------------------------------------------- *
*            Debitorenindices selektieren und pr fen
* -------------------------------------------------------------------- *
form bsid_bsad_pruefen tables iperiv structure tmonat
                              ebseg structure bseg
                       using name like bseg-bukrs
                             p_bukrs like bseg-bukrs
                             p_kunnr like bseg-kunnr
                       changing p_error_log type ty_error_log.
data: buffer like bseg,
      buffer2 like bkpf,
      p_cursor type cursor.
ranges: raugbl for bseg-augbl,
        raugdt for bseg-augdt.
      if name ca 'A'.
        raugbl[] = p_augbl[].
        raugdt[] = p_augdt[].
      endif.


  open cursor with hold p_cursor for select * from (name)
       where  bukrs  eq p_bukrs
       and    kunnr  eq p_kunnr
       and    umsks  in p_umsks
       and    umskz  in p_umskz
       and    augdt  in raugdt
       and    augbl  in raugbl

       and    gjahr  in p_gjahr
       and    belnr  in p_belnr
       and    monat  in p_monat
       and    budat  in p_budat
       and    gsber  in p_gsber
       and    pswsl  in p_pswsl

       and    xarch  =  space.

         do.
           fetch next cursor p_cursor into bsid.
           if sy-subrc <> 0.
             close cursor p_cursor.
             exit.
           endif.
           check bsid-monat in p_monat.
           check bsid-budat in  p_budat.
           check bsid-gsber in p_gsber.
           check bsid-pswsl in p_pswsl.
           check bsid-waers in p_waers.
           check bsid-xarch is initial.
           check not bsid-kunnr is initial.         " <-- zur Sicherheit
           check not bsid-bukrs is initial.         " <-- zur Sicherheit
           clear buffer.
           move-corresponding bsid to buffer.
           move-corresponding bsid to buffer2.
           add_check.
           perform check_index1 tables iperiv
                                       ebseg
                                 using buffer buffer2 name
                              changing p_error_log.
      enddo.
      if repair = 'X' or x_delhd = 'X' or x_delind = 'X'.
        commit work.
      endif.
endform.

* -------------------------------------------------------------------- *
*            Kreditorenindices selektieren und pr fen
* -------------------------------------------------------------------- *
form bsik_bsak_pruefen tables iperiv structure tmonat
                              ebseg structure bseg
                       using name like bseg-bukrs
                             p_bukrs like bseg-bukrs
                             p_lifnr like bseg-lifnr
                       changing p_error_log type ty_error_log.
data: buffer like bseg,
      buffer2 like bkpf,
      p_cursor type cursor.
ranges: raugbl for bseg-augbl,
        raugdt for bseg-augdt.
      if name ca 'A'.
        raugbl[] = p_augbl[].
        raugdt[] = p_augdt[].
      endif.

       open cursor with hold p_cursor for select * from (name)
         where  bukrs  eq p_bukrs
         and    lifnr  eq p_lifnr
         and    umsks  in p_umsks
         and    umskz  in p_umskz
         and    augdt  in raugdt
         and    augbl  in raugbl
         and    gjahr  in p_gjahr
         and    belnr  in p_belnr
         and    monat  in p_monat
         and    budat  in p_budat
         and    gsber  in p_gsber
         and    pswsl  in p_pswsl
         and    xarch  =  space.

         do.
           fetch next cursor p_cursor into bsik.
           if sy-subrc <> 0.
             close cursor p_cursor.
             exit.
           endif.
           check bsik-budat in  p_budat.
           check bsik-monat in p_monat.
           check bsik-gsber in p_gsber.
           check bsik-pswsl in p_pswsl.
           check bsik-waers in p_waers.
           check bsik-xarch is initial.
           check not bsik-lifnr is initial.         " <-- zur Sicherheit
           check not bsik-bukrs is initial.         " <-- zur Sicherheit
           clear buffer.
           move-corresponding bsik to buffer.
           move-corresponding bsik to buffer2.
           add_check.
           perform check_index1 tables iperiv
                                       ebseg
                                using buffer buffer2 name
                             changing p_error_log.
      enddo.
      if repair = 'X' or x_delhd = 'X' or x_delind = 'X'.
        commit work.
      endif.
endform.

* -------------------------------------------------------------------- *
*           Eine Index-zeile mit der Bseg vergleichen
*                       Index - Bseg
* ----------------------------------------------------------------------
form check_index1 tables   iperiv structure tmonat
                           ebseg structure bseg
                  using    index like bseg
                           kopf  like bkpf
                           name like bseg-bukrs
                  changing p_error_log type ty_error_log.
data: error,
      error_line like string100,
      bkpf_kopf like bkpf,
      errors_all type i.
statics: db_change type i.
* -------------------------------------------------------------------- *
* Bseg vorhanden ?                                                     *
* konsistente Ausgleichsinformation in Bseg ?                          *
* -------------------------------------------------------------------- *
perform get_bseg_from_index
        using index
        changing error_line error p_error_log.
*    Returncodes:
*       Error = 'A' = Bseg fehlt zum Index
*       Error = 'C' = Inkonsistente Ausgleichsinformation in Bseg
* ------------- Pr fen / L schen BKPF -------------------------------- *
perform check_bkpf tables   iperiv
                   using    index
                            kopf
                            name
                   changing error
                            error_line
                            bkpf_kopf
                            p_error_log.

* --------------- Allgemeine Checks ---------------------------------- *
*  berpr fen ob der Eintrag in die Tabelle geh rt
perform index_in_correct_table
        using name index
        changing error error_line.
* -------------------------------------------------------------------- *
*     Error = 'X' = nur wenn Bseg vorhanden mit kons. Ausgl.inf.
*     und Index in falscher Tabelle oder mit inkon. Ausgl.inf.
*     ansonsten bleibt die Errorvariable unver ndert
* -------------------------------------------------------------------- *

* -------------------------------------------------------------------- *
*                   Gibt's die Ausgleichsbelegnummer                   *
*   Standardm  ig auskommentiert, da bei Archivierung problematisch    *
* -------------------------------------------------------------------- *

if not error ca 'AC'.
*  Bseg vorhanden mit konsistenter Ausgleichsinformation
*  dann weitere Pr fungen ( auch wenn Error = 'X' )
   perform check_any_index tables   iperiv
                           using    name
                                    index
                                    kopf
                                    bkpf_kopf
                           changing error
                                    error_line
                                    p_error_log.
endif.

* -------------------------------------------------------------------- *
* nach den Pr fungen ensprechend der 'error'-Variablen reagieren:
* Bem: repair = 'X' wird durch den Benutzer gesetzt
*       error = 'A' keine Bseg; Index wird nicht gel scht obwohl
*                   scheinbar  berfl ssig.
*                   dient zur sicherheit, damit bei kaputten bsegs
*                   nicht f lschlicherweise der index gel scht wird.
*       error = 'C  Inkonsistente Ausgleichsinformation in Bseg
*                   aber konsistent zum index. status ausgeben, aber
*                   keine Reparatur des Index
*       error = ' ' es wird keine reparatur durchgef hrt Index ok.
*       error = 'X' der aufgetretene Fehler wird repariert.
* -------------------------------------------------------------------- *

if ( repair   = 'X' and error = 'X' ) or
   ( x_delind = 'X' and error = 'A' ).
* Es soll (repair =   'X') und es kann (error = 'X') repariert werden
* Es soll (x_delind = 'X') und es kann (error = 'A') gel scht werden

* ----- Zwischenspeichern der Kopfinformation und Index l schen ------ *
  data save_bkpf like bkpf.
  perform store_delete_index using    name
                                      bkpf_kopf
                                      kopf
                             changing save_bkpf
                                      p_error_log
                                      error_line.
  if error = 'X'.
* ------------------ Neuen Index erzeugen ---------------------------- *
    perform modify_index using    bseg
                                  save_bkpf
                                  name
                         changing p_error_log
                                  error_line.
  endif.
endif.
* ------------------ Fehlerausgabe ----------------------------------- *
if error <> space or not error_line is initial.
   if repair = 'X' or x_delhd = 'X' or x_delind = 'X'.
     add 1 to db_change.
     if db_change >= c_max.
       call function 'DB_COMMIT'.
       db_change = 0.
     endif.
   endif.
   perform write_index_err
           tables ebseg
           using bseg index name error_line error
           changing p_error_log.
endif.
perform fehler_summieren                      "  <--  Fehler summieren
                using p_error_log
             changing errors_all.

perform execute_progress using errors_all
                               name.
endform.
* -------------------------------------------------------------------- *
*             gibt's die Ausgleichsbelegnummer
* -------------------------------------------------------------------- *
form ausgleichsbelegnummer using    index like bseg
                           changing error_line like string100.
check not index-augbl is initial.
data: len type i.
len = strlen( index-augbl ).
check len > 3.                      " R/2 Ausgleichsziffern nicht pr fen
statics dummy like bkpf.
if index-bukrs = dummy-bukrs and
   index-belnr = dummy-belnr and
   index-gjahr = dummy-gjahr.
  exit.
endif.
select single bukrs belnr gjahr from bkpf
                         into corresponding fields of dummy
       where  bukrs  = index-bukrs
       and    belnr  = index-augbl
       and    gjahr  = index-gjahr.

if sy-subrc <> 0.
  append_error 'NO_AUGBL'.
endif.

endform.

* -------------------------------------------------------------------- *
*           Index in der richtigen Tabelle ?
* -------------------------------------------------------------------- *
form index_in_correct_table using name p_index like bseg
                         changing p_state error_line.
if ( name cp 'BSI*' and
     ( ( not p_index-augdt is initial ) or
      ( not p_index-augbl is initial ) ) )  or
   ( name cp 'BSA*' and
     ( ( p_index-augdt is initial ) or
      ( p_index-augbl is initial ) ) ).
*    Index in falscher Tabelle !!
*    Konsistent falsch oder inkonsistente Ausgleichsinformation ?
     if ( p_index-augdt is initial and not p_index-augbl is initial ) or
        ( not p_index-augdt is initial and p_index-augbl is initial ).
*          Inkonsistente Ausgleichsinformation
           append_error 'Incon. Clear.'.
     else.
*          Eintrag mit konsistenter Ausgleichsinf. in falscher Tabelle
           append_error 'Entry in wrong Table'.
      endif.
      if p_state is initial.
*       Bseg vorh. und mit konsistenter Ausgleichsinformation
        p_state = 'X'.
      endif.
endif.

endform.

* -------------------------------------------------------------------- *
*      Gibt's zum Index einen Bseg Eintrag ?
* -------------------------------------------------------------------- *
form get_bseg_from_index using p_index like bseg
                      changing error_line
                               p_state
                               p_error_log type ty_error_log.

select single * from  bseg
       where  bukrs  = p_index-bukrs
       and    belnr  = p_index-belnr
       and    gjahr  = p_index-gjahr
       and    buzei  = p_index-buzei.
     if sy-subrc <> 0.
*      Es gibt keine Bseg zum Index
       add 1 to p_error_log-bseg-error.
       p_state = 'A'. " <-- Bseg fehlt
       append_error 'NO_BSEG'.
     else.
*      Es gibt eine Bseg zum Index
       add 1 to p_error_log-bseg-check.
*      Konsistente Ausgleichsinformation in Bseg ?
       if ( bseg-augbl is initial and  not bseg-augdt is initial ) or
          ( not bseg-augbl is initial and bseg-augdt is initial ).
           append_error 'Bseg_Incon_Clear'.
           p_state = 'C'. " <-- bei Inkonsistenter Ausgleichsinf.in Bseg
       endif.
     endif.
endform.

* -------------------------------------------------------------------- *
*    Belegkopf l schen, wenn keine Bseg, aber Index ist vorhanden      *
*    Zus tzlich auch noch RFBLG l schen wenn vorhanden                 *
* -------------------------------------------------------------------- *
form check_bkpf tables p_periv structure tmonat
                using    p_index like bseg
                         ikopf like bkpf
                         p_name like bseg-bukrs
                changing p_state type c
                         error_line like string100
                         p_bkpf like bkpf
                         p_error_log type ty_error_log.

statics: savebkpf like bkpf.
data: name like bseg-bukrs.
name = 'BKPF'.
if savebkpf-bukrs <> p_index-bukrs or
   savebkpf-belnr <> p_index-belnr or
   savebkpf-gjahr <> p_index-gjahr.
  select single * from bkpf where bukrs eq p_index-bukrs
                              and belnr eq p_index-belnr
                              and gjahr eq p_index-gjahr.

  if sy-subrc = 0.
     data: no_use type c.
     add_check.
     perform periode_pruefen_2 tables   p_periv
                               using    bkpf-budat
                                        bkpf-monat
                                        bkpf-gjahr
                                        'BKPF'
                               changing p_error_log
                                        error_line
                                        no_use.
      p_bkpf = bkpf.
      savebkpf = bkpf.                           " <-- merken
      if p_state = 'A'.
*       Es gibt einen Kopf, die Bseg-zeile zum Index fehlt
*       Nachlesen, ob der Kopf keine Zeilen hat
        perform delete_header using    p_bkpf
                              changing p_error_log
                                       error_line.
      endif.                                     " <-- p_state = 'A'
  else.                                          " <-- sy-subrc auf BKPF
    add_error.
    append_error 'NO_BKPF'.
  endif.                                         " <-- sy-subrc auf BKPF
else.                                            " <-- If savebkpf...
*     Vorg nger-Belegkopf = Aktueller Belegkopf
     p_bkpf = savebkpf.
     add_check.
     perform periode_pruefen_2 tables   p_periv
                               using    savebkpf-budat
                                        savebkpf-monat
                                        savebkpf-gjahr
                                        'BKPF'
                               changing p_error_log
                                        error_line
                                        no_use.

      if p_state = 'A'.
*       Es gibt einen Kopf, die Bseg-zeile zum Index fehlt
*       Nachlesen, ob der Kopf keine Zeilen hat
        perform delete_header using    savebkpf
                              changing p_error_log
                                       error_line.
      endif.                                     " <-- p_state = 'A'

endif.                                           " <-- If savebkpf...
endform.
* -------------------------------------------------------------------- *
*             Kopf/RFBLG ohne BSEG l schen (Index->Bseg)
* -------------------------------------------------------------------- *
form delete_header using    p_bkpf like bkpf
                   changing p_error_log type ty_error_log
                            error_line like string100.
  data: string like string100 value 'Other BSEG with BUZEI:' .
  select * from  bseg
        where    bukrs  = p_bkpf-bukrs
          and    belnr  = p_bkpf-belnr
          and    gjahr  = p_bkpf-gjahr.
        concatenate string bseg-buzei into string separated by space.
  endselect.
  if sy-subrc <> 0.     " <-- es gibt keine keine einzige bseg-zeile
        if x_delhd = 'X'.
*         Kopf ohne Bseg wird gel scht -> auch Cluster l schen
          perform kopf_loeschen using    p_bkpf
                                changing p_error_log
                                         error_line.
        else.
          append_error 'BKPF_FOUND'.
        endif.
  else.                                      " <-- sy-subrc auf BSEG
        append_error string.
  endif.                                     " <-- sy-subrc auf BSEG


endform.

* -------------------------------------------------------------------- *
*             Kopf/RFBLG ohne BSEG l schen (Index->Bseg)
* -------------------------------------------------------------------- *
form kopf_loeschen using    p_bkpf like bkpf
                   changing p_error_log type ty_error_log
                            error_line like string100.

  delete from rfblg where bukrs eq p_bkpf-bukrs
                      and belnr eq p_bkpf-belnr
                      and gjahr eq p_bkpf-gjahr.
  if sy-subrc = 0.
     append_error 'RFBLG_DELETED'.
  endif.
  data name like bseg-bukrs.
  name = 'BKPF'.
  index_delete name p_bkpf.
endform.
* -------------------------------------------------------------------- *
*              Indices neu erzeugen                                    *
* -------------------------------------------------------------------- *
form modify_index using    p_bseg like bseg
                           p_bkpf like bkpf
                           name   like bseg-bukrs
                  changing p_error_log type ty_error_log
                           error_line.
* ------------- Sachkontenindex neu ---------------------------------- *
  if p_bseg-koart ca 'SM' and p_bseg-xkres = 'X'.
    if name = 'BSIS' or name = 'BSAS'.
       perform modify_sako using    p_bseg
                                    p_bkpf
                           changing p_error_log
                                    error_line.
    endif.
  endif.
* ------------- Abstimmkontenindex neu ------------------------------- *
  if p_bseg-koart ca 'DKA' and p_bseg-xhres = 'X'.
    if name = 'BSIS' or name = 'BSAS'.
       perform modify_recon using    p_bseg
                                     p_bkpf
                            changing p_error_log
                                     error_line.
    endif.
  endif.
* ------------- Debitorenindex neu ----------------------------------- *
  if p_bseg-koart = 'D'.
    if name = 'BSID' or name = 'BSAD'.
       perform modify_debi using    p_bseg
                                    p_bkpf
                           changing p_error_log
                                    error_line.
    endif.
  endif.
* ------------- Kreditorenindex neu ---------------------------------- *
  if p_bseg-koart = 'K'.
    if name = 'BSIK' or name = 'BSAK'.
      perform modify_kredi using    p_bseg
                                    p_bkpf
                           changing p_error_log
                                    error_line.
    endif.
  endif.
endform.

* -------------------------------------------------------------------- *
*    Neuen Sachkontenindex erzeugen                                    *
* -------------------------------------------------------------------- *
form modify_sako using    p_bseg like bseg
                          p_bkpf like bkpf
                 changing p_error_log type ty_error_log
                          error_line.

    data: name like bseg-bukrs value 'BSAS'.
    if p_bseg-augbl is initial. name = 'BSIS'. endif.
    move-corresponding p_bkpf to bsis.
    move-corresponding p_bseg to bsis.
    index_modify name bsis.
endform.

* -------------------------------------------------------------------- *
*    Neuen Abstimmkontenindex erzeugen                                 *
* -------------------------------------------------------------------- *
form modify_recon using    p_bseg like bseg
                           p_bkpf like bkpf
                  changing p_error_log type ty_error_log
                           error_line.

    data: name like bseg-bukrs value 'BSAS'.
    if p_bseg-augbl is initial. name = 'BSIS'. endif.
    move-corresponding p_bkpf to bsis.
    move-corresponding p_bseg to bsis.
    bsis-zuonr = p_bseg-hzuon.
    clear bsis-xopvw.
    index_modify name bsis.



endform.

* -------------------------------------------------------------------- *
*    Neuen Debitorenindex erzeugen                                     *
* -------------------------------------------------------------------- *
form modify_debi using    p_bseg like bseg
                          p_bkpf like bkpf
                 changing p_error_log type ty_error_log
                          error_line.

    data: name like bseg-bukrs value 'BSAD'.
    if p_bseg-augbl is initial. name = 'BSID'. endif.
    move-corresponding p_bkpf to bsid.
    move-corresponding p_bseg to bsid.
    index_modify name bsid.
endform.

* -------------------------------------------------------------------- *
*    Neuen Kreditorenindex erzeugen                                    *
* -------------------------------------------------------------------- *
form modify_kredi using    p_bseg like bseg
                           p_bkpf like bkpf
                  changing p_error_log type ty_error_log
                           error_line.
    data: name like bseg-bukrs value 'BSAK'.
    if p_bseg-augbl is initial. name = 'BSIK'. endif.
    move-corresponding p_bkpf to bsik.
    move-corresponding p_bseg to bsik.
    index_modify name bsik.
endform.

* -------------------------------------------------------------------- *
*    Speichern der Kopf-Information, l schen Index                     *
* -------------------------------------------------------------------- *
form store_delete_index using name like bseg-bukrs
                              p_bkpf_kopf like bkpf
                              p_index_kopf like bkpf
                     changing p_bkpf like bkpf
                              p_error_log type ty_error_log
                              error_line.

p_bkpf = p_index_kopf.
 if not p_bkpf_kopf is initial.
*  Wenn einen Belegkopf in der BKPF gibt, dann  bernehmen
   p_bkpf = p_bkpf_kopf.
 endif.
case name.
  when 'BSIS' or 'BSAS'.
    index_delete name bsis.
  when 'BSID' or 'BSAD'.
    index_delete name bsid.
  when 'BSIK' or 'BSAK'.
    index_delete name bsik.
endcase.
endform.

* -------------------------------------------------------------------- *
*            Fehler bei Index gegen Bseg ausgeben                      *
* -------------------------------------------------------------------- *
form write_index_err tables ebseg structure bseg
                      using p_pbseg like bseg
                            p_pindex like bseg
                            name
                            p_error_line
                            p_error
                   changing p_error_log type ty_error_log.
data: p_index like bseg,
      p_bseg like bseg,
      p_act_typ(30) type c.

p_index = p_pindex.
p_bseg = p_pbseg.
* p_bseg = gelesene bseg.
* p_index = aktueller index
* p_name = tabellen name
* p_act_typ = Kontoart Rec.accnt, G/L accnt, Customer oder Vendor.
* p_konto = Kontonummer des Index (Hkont, Kunnr oder Lifnr).
* p_error_line = Kommentarstring der Fehler
* Fehler counts erh hen
add_error.
*          Wenn protoc oder protox gesetzt ist dann ausgeben           *
if protoc = 'X' or protox = 'X'.
  if name = 'BSIS' or name = 'BSAS'.
     p_act_typ = 'G/L account'.
     if not skb1-mitkz is initial.
        p_bseg-zuonr = p_bseg-hzuon.
        p_act_typ = 'Rec.Acc('.
        concatenate p_act_typ skb1-mitkz ')' into p_act_typ.
     endif.
  endif.
  if name = 'BSID' or name = 'BSAD'.
     p_index-hkont = p_index-kunnr.
     p_bseg-hkont = p_bseg-kunnr.
     p_act_typ = 'Customer'.
  endif.
  if name = 'BSIK' or name = 'BSAK'.
     p_index-hkont = p_index-lifnr.
     p_bseg-hkont = p_bseg-lifnr.
     p_act_typ = 'Vendor'.
  endif.
  if account_written is initial.
     perform konto_ueberschrift using name p_index p_act_typ.
  endif.
  perform index_fehler_schreiben using p_index p_error_line.
  if protox = 'X'.
    ebseg = p_index.
    ebseg-sgtxt = p_act_typ.
    if ebseg-shkzg = 'H'.
      ebseg-wrbtr = - ebseg-wrbtr.
      ebseg-dmbtr = - ebseg-dmbtr.
      ebseg-dmbe2 = - ebseg-dmbe2.
      ebseg-dmbe3 = - ebseg-dmbe3.
      ebseg-pswbt = - ebseg-pswbt.
    endif.
    append ebseg.
    if p_error <> 'A'.
      perform ausgabe_zeile_schreiben using 'BSEG' p_bseg 1 .
    endif.
    perform ausgabe_zeile_schreiben using name p_index 0.
  endif.
endif. "                               <-- PROTOC = 'X' or Protox = 'X'.
endform.

* -------------------------------------------------------------------- *
*                  Fehlerhafte Indexzeile ausgeben                     *
* -------------------------------------------------------------------- *
form index_fehler_schreiben using p_index like bseg
                                  p_error_line type any.
  data: d_err like string100,
        col2 type i value 4,
        char type c value '|'.
  if protox = 'X'.
    col2 = 1.
    odd = 1.
    char = ' '.
  endif.
  d_err = p_error_line.
  shift d_err left.
  format color = col2.
  format intensified = odd.
  write:/ sy-vline no-gap,
          (11) p_index-belnr no-gap,
          (5)  p_index-gjahr no-gap,
               p_index-buzei no-gap,
               char          no-gap,
        (106)  d_err         no-gap,
          sy-vline no-gap.
    format intensified on.
    format color off.
    if protoc = 'X'.
      if odd = 0. odd = 1. else. odd = 0. endif.
    endif.
endform.

* -------------------------------------------------------------------- *
*                    Konto berschrift ausgeben
* -------------------------------------------------------------------- *
form konto_ueberschrift using p_name like bseg-bukrs
                              p_index like bseg
                              p_act_typ type any.
  data: recstring like string100.
  concatenate p_name 'vs BSEG' into recstring separated by space.
  new-line.
  uline (128).
  format color col_total.
    write:/ sy-vline                           no-gap,
            'Cpcd '                            no-gap,
            'Account_Type '                    no-gap,
         (10) 'Account_No'                     no-gap,
         (98) 'Reconciliation' right-justified no-gap,
            sy-vline                           no-gap.
    format intensified off.
    write:/ sy-vline no-gap,
            (5) p_index-bukrs             no-gap,
           (13) p_act_typ                 no-gap,
           (10) p_index-hkont             no-gap,
           (98) recstring right-justified no-gap,
                sy-vline                  no-gap.
    format color col_heading.
    format intensified on.
    write:/ sy-vline no-gap,
     (19)  'DOCUMENTNO YEAR POS'  no-gap,
            ' ' no-gap,
     (106) 'Errors / Statements' no-gap,
            sy-vline no-gap.

    if protox = 'X'.
    format color col_key.
    write:/ sy-vline no-gap,
            (5) 'TABL'    no-gap,
           (11) 'ACCOUNT' no-gap,
            (6) 'UMSKS'   no-gap,
            (6) 'UMSKZ'   no-gap,
           (11) 'AUGDT'   no-gap,
           (11) 'AUGBL'   no-gap,
           (19) 'ZUONR'   no-gap,
            (4) 'S/H'     no-gap,
            (3) 'PK'      no-gap,
           (16) 'DMBTR'   no-gap right-justified,
                ' '       no-gap,
           (16) 'DMBE2'   no-gap right-justified,
                ' '       no-gap,
           (16) 'DMBE3'   no-gap right-justified,
                sy-vline no-gap.
      new-line.
      uline (128).
    endif.
  account_written = 'X'.
endform.

* -------------------------------------------------------------------- *
*               Internes Write statement                               *
* -------------------------------------------------------------------- *
form ausgabe_zeile_schreiben
               using name like bseg-bukrs
                     p_index like bseg
                     int type i.
    format color col_key.
    format intensified = int.
    write:/   sy-vline no-gap,
          (5) name          no-gap,
         (11) p_index-hkont no-gap,
          (6) p_index-umsks no-gap,
          (6) p_index-umskz no-gap,
         (11) p_index-augdt no-gap,
         (11) p_index-augbl no-gap,
         (19) p_index-zuonr no-gap,
          (4) p_index-shkzg no-gap,
          (3) p_index-bschl no-gap,
         (16) p_index-dmbtr no-gap,
              ' '           no-gap,
         (16) p_index-dmbe2 no-gap,
              ' '           no-gap,
              p_index-dmbe3 no-gap,
      128 sy-vline no-gap.
    format color off.
    format intensified on.
endform.

* -------------------------------------------------------------------- *
*          makro for special checks for customers and vendors
* -------------------------------------------------------------------- *
define check_sl_special.
  compare_single umsks.
  compare_single umskz.
  compare_single &1.
  compare_single zuonr.
  compare_single fipos.
  compare_single zlspr.
  compare_single zlsch.
  compare_single fistl.
  compare__single xnetb.
  compare__single monat.
* ****************************************************************
* Inkonsistenz zwischen Stammsatz und bseg (Debitor/Kreditor)
* Bseg sollte hier schon konsistent sein (da schon bei Abstimmung
* der Bseg gegen Stammsatz konsistent gemacht. Daher die Updates
* auf die Bseg nur zur Sicherheit.
* ****************************************************************
  if bseg-xkres <> 'X' or bseg-xopvw <> 'X'.
    if bseg-xkres <> 'X'.
      append_error 'XKRES'.
    endif.
    if bseg-xopvw <> 'X'.
      append_error 'XOPVW'.
    endif.
    if repair = 'X'.
      bseg-xkres = 'X'.
      bseg-xopvw = 'X'.
      update bseg.
    endif.
endif. "bseg-xkres....
end-of-definition.

* -------------------------------------------------------------------- *
*                       checks der Indices                             *
* -------------------------------------------------------------------- *
form check_any_index tables   iperiv structure tmonat
                     using    name like bseg-bukrs
                              p_index like bseg
                              p_kopf  like bkpf
                              b_kopf  like bkpf

                     changing state type c
                              strin like string100
                              p_error_log type ty_error_log.
* Kontoartunabh ngige Pr fungen
  perform check_index_all tables   iperiv
                          using    p_index
                                   p_kopf
                                   b_kopf
                                   name
                          changing state
                                   strin
                                   p_error_log.


* Kontoartabh ngige Pr fungen
  case name.
    when 'BSIS' or 'BSAS'. " <-- Sachkonten
      if skb1-mitkz is initial.
         perform check_gl_special using p_index changing state strin.
      else.
         perform check_recon_special using p_index changing state strin.
      endif.
    when 'BSID' or 'BSAD'. " <-- Debitoren
        perform check_debi_special using    p_index
                                            p_kopf
                                            b_kopf
                                   changing state
                                            strin.
    when 'BSIK' or 'BSAK'.  " <-- Kreditoren
        perform check_kredi_special using    p_index
                                             p_kopf
                                             b_kopf
                                    changing state
                                             strin.
  endcase.
endform.

* -------------------------------------------------------------------- *
*                       checks for all accnts                          *
* -------------------------------------------------------------------- *
form check_index_all tables   iperiv structure tmonat
                     using    p_index like bseg
                              p_kopf like bkpf           "Kopf aus Index
                              b_kopf like bkpf           "Kopf aus BKPF
                              name   like bseg-bukrs
                     changing p_state type c
                              error_line like string100
                              p_error_log type ty_error_log.
* Please enter account independent checks in this form rountine
  compare_single hkont.
  compare_single gsber.
  compare_single wrbtr.
  compare_single dmbtr.
  compare_single dmbe2.
  compare_single dmbe3.
  compare_single augbl.
  compare_single augdt.
  compare_single pswbt.
  compare_single pswsl.
  compare_single shkzg.
  compare_single bschl.
  if not b_kopf is initial.
      compare__single monat.
      compare__single budat.
      compare__single bldat.
      compare__single blart.
      compare__single xblnr.
      compare__single waers.
      compare__single bstat.
*      compare__single xstov.  " this comparsion caused too many errors
*                              " -> commented out because not important
  endif.
  data: no_use type ty_error_log.
  perform periode_pruefen_2 tables iperiv
                            using  p_kopf-budat
                                   p_kopf-monat
                                   p_kopf-gjahr
                                   name
                          changing no_use
                                   error_line
                                   p_state.

  if not p_index-augbl is initial and not p_index-augdt is initial.
    if p_kopf-budat > p_index-augdt.
       append_error 'BKPF-BUDAT_AUGBL'.
    endif.
  endif.
endform.

* -------------------------------------------------------------------- *
*                  Special checks for G/L accnts                       *
* -------------------------------------------------------------------- *
form check_gl_special
     using  p_index like bseg
     changing p_state error_line.

* falsche Zuordnungsnummer (Sachkonto)
compare_single zuonr.

* Inkonsistenz zwischen Stammsatz und bseg (Sachkonto), anpassen der
* Kontosteuerung in der bseg an die Werte, die im Stammsatz stehen
* (1)
if skb1-xkres <> bseg-xkres or skb1-xopvw <> bseg-xopvw.
  compare_double skb1-xkres bseg-xkres.
  compare_double skb1-xopvw bseg-xopvw.
  p_state = 'X'.
  if repair = 'X'.
    bseg-xkres = skb1-xkres.
    bseg-xopvw = skb1-xopvw.
    if bseg-koart = 'M'.
*      verhindern von OP und Koart M. -> Stammsatz eines Materialkontos
*      OP-verwaltet
       if bseg-xopvw = 'X'.
         append_error 'XOPVW = X for Mat.accnt; rejecting Bseg update'.
         clear bseg-xopvw.
       endif.
    endif.
    update bseg.
  endif.
endif. "skb1-xkres....
if skb1-xkres is initial and skb1-xopvw is initial.
*    G/L Account master is not OI or LI managed, this index is not
*    required anymore -> will be deleted.
*    **********************  Important *******************************
*    if this index is already cleared the corresponding clearing info.
*    in bseg is not changed (stays cleared though the accounts master
*    now says 'No OI, No LI'). This means that there's a small
*    inconsistency between Bseg-clearing info and Account master. The
*    advantage is: LI- OI-Management can be build up again without the
*    loss of clearing information.
*    *****************************************************************
     append_error 'SKB1-XKRES initial, can be deleted'.
     p_state = 'X'.
     if repair = 'X'.
        clear: bseg-xkres,
               bseg-xopvw.
        update bseg.
     endif.
endif.

* XOPVW inkonsistent
compare_single xopvw.

* Bei Materialkonten: Ist SKB1-OPVW oder BSEG-XOPVW gesetzt:
*   nur protokollieren weder Stammsatz noch Bseg werden angepa t
*   -> Fehlermeldung ausgeben, da  Stammsatz ge ndert werden mu

*   Wird nach der Stammsatz nderung nochmals das Programm startet, dann
*   tritt eine Inkonsistenz unter (1) auf und p_state wird auf 'X' geset
*   Bseg dem Stammsatz angepa t und der Index sp ter nachgezogen

* Materialkontenstammsatz nicht OPVW = 'X' aber nicht Stammsatz reparier
* aber keine inkonsistenz Stammsatz und Bseg
* -> Inkonsistenz in der Bseg selbst

if bseg-koart = 'M' and skb1-xopvw = 'X'.
  append_error 'SKB1-XOPVW = X for Koart M, correct master first'.
endif.
if bseg-koart = 'M' and bseg-xopvw = 'X'.
  append_error 'BSEG-XOPVW = X for Koart M, correct master first'.
endif.

endform.

* -------------------------------------------------------------------- *
*              Special checks for Reconciliation accounts              *
* -------------------------------------------------------------------- *
form check_recon_special
     using p_index like bseg
     changing p_state error_line.
* falsche Zuordnungsnummer (Abstimmkonto oder Anlage)
  compare_double bseg-hzuon p_index-zuonr.
* Inkonsistenz zwischen Stammsatz und bseg (Abstimmkonto)
  if skb1-xkres <> bseg-xhres.
    compare_double skb1-xkres bseg-xhres.
    p_state = 'X'.
    if repair = 'X'.
      bseg-xhres = skb1-xkres.
      update bseg.
    endif.
  endif.
  if skb1-xkres is initial.
*    Recon. Account master is not LI managed, this index is not
*    required anymore -> will be deleted.
*    **********************  Important *******************************
*    if this index is already cleared the corresponding clearing info.
*    in bseg is not changed (stays cleared though the accounts master
*    now says 'No OI, No LI'). This means that there's a small
*    inconsistency between Bseg-clearing info and Account master. The
*    advantage is: LI- OI-Management can be build up again without the
*    loss of clearing information.
*    *****************************************************************
     append_error 'SKB1-XKRES initial, can be deleted'.
     p_state = 'X'.
     if repair = 'X'.
       clear bseg-xhres.
       update bseg.
     endif.
  endif.

endform.

* -------------------------------------------------------------------- *
*                  Special checks for customers                        *
* -------------------------------------------------------------------- *
form check_debi_special
                  using    p_index like bseg
                           p_kopf  like bkpf
                           b_kopf  like bkpf
                  changing p_state
                           error_line.
  check_sl_special kunnr.
endform.

* -------------------------------------------------------------------- *
*                  Special checks for vendors                          *
* -------------------------------------------------------------------- *
form check_kredi_special
                   using    p_index like bseg
                            p_kopf  like bkpf
                            b_kopf  like bkpf

                   changing p_state error_line.
  check_sl_special lifnr.
endform.

************************************************************************
************************************************************************
************************************************************************
* -------------------------------------------------------------------- *
*                  Indices selektieren/pr fen
* -------------------------------------------------------------------- *
form indices_pruefen tables   bsegerror structure no_ty_bsegerror
                              iperiv structure tmonat
                     changing p_error_log type ty_error_log.
if x_sako = 'X'.
* ******************************************************
* BSIS/BSAS wenn Einzelposten oder OP in bseg
* bseg ist zu diesem Zeitpunkt konsistent zum Stammsatz
* ******************************************************

  case bseg-koart.
      when 'S' or 'M'.
        if bseg-xkres = 'X' and bseg-hkont in p_hkont.
*         Als Sachkonto  berpr fen
          perform sakoindex tables bsegerror iperiv
                          changing p_error_log.
        endif.
      when 'D' or 'K' or 'A'.
        if bseg-xhres = 'X' and bseg-hkont in p_hkont.
*          Als Abstimmkonto  berpr fen.
           perform rekoindex tables bsegerror iperiv
                           changing p_error_log.
        endif.
  endcase.

endif.
* *****************************************************
* BSID/BSAD Debitoren sind immer OP -> immer pr fen
* BSIK/BSAK Kreditoren sind immer OP -> immer pr fen
* *****************************************************
if x_debi = 'X' and bseg-koart = 'D' and bseg-kunnr in p_kunnr.
  perform debiindex tables bsegerror iperiv
                  changing p_error_log.
endif.
if x_kredi = 'X' and bseg-koart = 'K' and bseg-lifnr in p_lifnr.
  perform krediindex tables bsegerror iperiv
                   changing p_error_log.
endif.
endform.


* -------------------------------------------------------------------- *
*                    Abstimmkonten pr fen                              *
*                 Abstimmung Bseg gegen Index                          *
* -------------------------------------------------------------------- *
form rekoindex tables   bsegerror structure no_ty_bsegerror
                        iperiv structure tmonat
               changing p_error_log type ty_error_log.

data: name1(4) value 'BSIS',
      name2(4) value 'BSAS',
      name(4),
      wa_index like bsis,
      error_line like string100,
      p_state,
      p_index like bseg,
      p_kopf  like bkpf,
      returncode type i.

if not bseg-augbl is initial. name = name2. else. name = name1. endif.
if name ca 'A'.
  check p_oi is initial.
else.
  check p_cl is initial.
endif.

perform reko_index_selektieren
                          using name
                       changing wa_index
                                returncode
                                p_error_log
                                error_line.
case returncode.
when e_index_noindex or e_index_zuonr.
    if returncode = e_index_zuonr.
      add_check.
*      WA_INDEX-ZUONR = BSEG-HZUON.
      clear wa_index-xopvw.
      move-corresponding wa_index to p_index.
    endif.
    p_state = 'X'.
    if repair = 'X'.
      move-corresponding bkpf to wa_index.
      move-corresponding bseg to wa_index.
      wa_index-zuonr = bseg-hzuon.
      clear wa_index-xopvw.
      index_insert name wa_index.
    endif.
when e_index_ok.
  add_check.

  move-corresponding wa_index to p_index.
  move-corresponding wa_index to p_kopf.
  if not wa_index-xopvw is initial.
     append_error 'XOPVW=X'.
     p_state = 'X'.
  endif.

  perform check_index_all
          tables iperiv
          using p_index
                p_kopf
                bkpf
                name
      changing  p_state
                error_line
                p_error_log.

  if repair = 'X' and p_state = 'X'.
      move-corresponding bkpf to wa_index.
      move-corresponding bseg to wa_index.
      wa_index-zuonr = bseg-hzuon.
      clear wa_index-xopvw.
      index_update name wa_index.
  endif.
endcase.

if p_state <> space.
  add_error.
  if protoc = 'X' or protox = 'X'.
     data d_bseg like bseg.
     d_bseg = bseg.
     d_bseg-bukrs = 'BSEG'.
     if returncode <> e_index_noindex.
       p_index-bukrs = name.
     endif.
     d_bseg-kunnr = d_bseg-hkont.
     d_bseg-lifnr = d_bseg-hkont.
     d_bseg-zuonr = d_bseg-hzuon.
     perform append_bseg_error tables bsegerror
              using d_bseg p_index 'BSEG-RECO' error_line.
  endif.
endif.
endform.                    " REKOINDEX
* -------------------------------------------------------------------- *
*                     Sachkonten pr fen                                *
*                 Abstimmung Bseg gegen Index                          *
* -------------------------------------------------------------------- *
form sakoindex tables   bsegerror structure no_ty_bsegerror
                        iperiv structure tmonat
               changing p_error_log type ty_error_log.

data: name1(4) value 'BSIS',
      name2(4) value 'BSAS',
      name(4),
      wa_index like bsis,
      error_line like string100,
      p_state,
      p_index like bseg,
      p_kopf  like bkpf,
      returncode type i.

if not bseg-augbl is initial. name = name2. else. name = name1. endif.
if name ca 'A'.
  check p_oi is initial.
else.
  check p_cl is initial.
endif.

perform sako_index_selektieren
                          using name
                       changing wa_index
                                returncode
                                p_error_log
                                error_line.
case returncode.
when e_index_noindex or e_index_zuonr.
    if returncode = e_index_zuonr.
      add_check.
      move-corresponding wa_index to p_index.
    endif.
    p_state = 'X'.
    if repair = 'X'.
      move-corresponding bkpf to wa_index.
      move-corresponding bseg to wa_index.
      index_insert name wa_index.
    endif.
when e_index_ok.
  add_check.
  move-corresponding wa_index to p_index.
  move-corresponding wa_index to p_kopf.
  perform check_index_all
          tables    iperiv
          using     p_index
                    p_kopf
                    bkpf
                    name
          changing  p_state
                    error_line
                    p_error_log.
  compare_single xopvw.
  if repair = 'X' and p_state = 'X'.
      move-corresponding bkpf to wa_index.
      move-corresponding bseg to wa_index.
      index_update name wa_index.
  endif.
endcase.

if p_state <> space.
  add_error.
  if protoc = 'X' or protox = 'X'.
     data d_bseg like bseg.
     d_bseg = bseg.
     d_bseg-bukrs = 'BSEG'.
     if returncode <> e_index_noindex.
       p_index-bukrs = name.
     endif.
     perform append_bseg_error tables bsegerror
              using d_bseg p_index 'BSEG-SAKO' error_line.
  endif.
endif.
endform.                    " SAKOINDEX

* -------------------------------------------------------------------- *
*                     Debitoren pr fen                                 *
*                 Abstimmung Bseg gegen Index                          *
* -------------------------------------------------------------------- *
form debiindex tables   bsegerror structure no_ty_bsegerror
                        iperiv structure tmonat
               changing p_error_log type ty_error_log.

data: name1(4) value 'BSID',
      name2(4) value 'BSAD',
      name(4),
      wa_index like bsid,
      error_line like string100,
      p_state,
      p_index like bseg,
      p_kopf  like bkpf,
      returncode type i.

if not bseg-augbl is initial. name = name2. else. name = name1. endif.
if name ca 'A'.
  check p_oi is initial.
else.
  check p_cl is initial.
endif.

perform nb_index_selektieren
                          using name
                       changing wa_index
                                returncode
                                p_error_log
                                error_line.
case returncode.
when e_index_noindex or e_index_zuonr.
    if returncode = e_index_zuonr.
      add_check.
      move-corresponding wa_index to p_index.
    endif.
    p_state = 'X'.
    if repair = 'X'.
      move-corresponding bkpf to wa_index.
      move-corresponding bseg to wa_index.
      index_insert name wa_index.
    endif.
when e_index_ok.
  add_check.
  move-corresponding wa_index to p_index.
  move-corresponding wa_index to p_kopf.
  perform check_index_all
          tables    iperiv
          using     p_index
                    p_kopf
                    bkpf
                    name
          changing  p_state
                    error_line
                    p_error_log.

  perform check_debi_special using    p_index
                                      p_kopf
                                      bkpf
                             changing p_state error_line.

  if repair = 'X' and p_state = 'X'.
      move-corresponding bkpf to wa_index.
      move-corresponding bseg to wa_index.
      index_update name wa_index.
  endif.
endcase.

if p_state <> space.
  add_error.
  if protoc = 'X' or protox = 'X'.
     data d_bseg like bseg.
     d_bseg = bseg.
     d_bseg-bukrs = 'BSEG'.
     if returncode <> e_index_noindex.
       p_index-bukrs = name.
     endif.
     perform append_bseg_error tables bsegerror
              using d_bseg p_index 'BSEG-DEBI' error_line.
  endif.
endif.

endform.                    " DEBIINDEX

* -------------------------------------------------------------------- *
*                     Kreditoren pr fen                                *
*                     Abstimmung Bseg gegen Index                      *
* -------------------------------------------------------------------- *
form krediindex tables   bsegerror structure no_ty_bsegerror
                         iperiv structure tmonat
                changing p_error_log type ty_error_log.

data: name1(4) value 'BSIK',
      name2(4) value 'BSAK',
      name(4),
      wa_index like bsik,
      error_line like string100,
      p_state,
      p_index like bseg,
      p_kopf  like bkpf,
      returncode type i.

if not bseg-augbl is initial. name = name2. else. name = name1. endif.
if name ca 'A'.
  check p_oi is initial.
else.
  check p_cl is initial.
endif.

perform nb_index_selektieren
                          using name
                       changing wa_index
                                returncode
                                p_error_log
                                error_line.
case returncode.
when e_index_noindex or e_index_zuonr.
    if returncode = e_index_zuonr.
      add_check.
      move-corresponding wa_index to p_index.
    endif.
    p_state = 'X'.
    if repair = 'X'.
      move-corresponding bkpf to wa_index.
      move-corresponding bseg to wa_index.
      index_insert name wa_index.
    endif.
when e_index_ok.
  add_check.
  move-corresponding wa_index to p_index.
  move-corresponding wa_index to p_kopf.
  perform check_index_all
          tables    iperiv
          using     p_index
                    p_kopf
                    bkpf
                    name
          changing  p_state
                    error_line
                    p_error_log.

  perform check_kredi_special using    p_index
                                       p_kopf
                                       bkpf
                              changing p_state error_line.

  if repair = 'X' and p_state = 'X'.
      move-corresponding bkpf to wa_index.
      move-corresponding bseg to wa_index.
      index_update name wa_index.
  endif.
endcase.

if p_state <> space.
  add_error.
  if protoc = 'X' or protox = 'X'.
     data d_bseg like bseg.
     d_bseg = bseg.
     d_bseg-bukrs = 'BSEG'.
     if returncode <> e_index_noindex.
       p_index-bukrs = name.
     endif.
     perform append_bseg_error tables bsegerror
              using d_bseg p_index 'BSEG-KRED' error_line.
  endif.
endif.

endform.                    " KREDIINDEX

* -------------------------------------------------------------------- *
*          Makro f r Debi/Kredi-select
* -------------------------------------------------------------------- *
define nebenbuch_select.
       select * from  (name) into wa_index
       where  bukrs = bseg-bukrs
       and    &1 = bseg-&1
       and    umsks = bseg-umsks
       and    umskz = bseg-umskz
       and    augdt = bseg-augdt
       and    augbl = bseg-augbl
       and    gjahr = bseg-gjahr
       and    belnr = bseg-belnr
       and    buzei = bseg-buzei.


end-of-definition.

* -------------------------------------------------------------------- *
*          Makro f r Debi/Kredi-select
* -------------------------------------------------------------------- *
define nebenbuch_select_single.
       select single * from  (name) into wa_index
       where  bukrs = bseg-bukrs
       and    &1 = bseg-&1
       and    umsks = bseg-umsks
       and    umskz = bseg-umskz
       and    augdt = bseg-augdt
       and    augbl = bseg-augbl
       and    zuonr = bseg-zuonr
       and    gjahr = bseg-gjahr
       and    belnr = bseg-belnr
       and    buzei = bseg-buzei.


end-of-definition.

* -------------------------------------------------------------------- *
*                  Abstimmkontenindex selektieren
* -------------------------------------------------------------------- *
form reko_index_selektieren
                       using name like bseg-bukrs
                    changing wa_index like bsis
                             returncode type i
                             p_error_log type ty_error_log
                             error_line like string100.
   clear wa_index.
   data: error_str like string100.
   select single * from  (name) into wa_index
       where  bukrs = bseg-bukrs
       and    hkont = bseg-hkont
       and    augdt = bseg-augdt
       and    augbl = bseg-augbl
       and    zuonr = bseg-hzuon
       and    gjahr = bseg-gjahr
       and    belnr = bseg-belnr
       and    buzei = bseg-buzei.
   if sy-subrc = 0.
      returncode = e_index_ok.
      exit.
   else.
   select * from  (name) into wa_index
   where  bukrs = bseg-bukrs
     and    hkont = bseg-hkont
     and    augdt = bseg-augdt
     and    augbl = bseg-augbl
     and    gjahr = bseg-gjahr
     and    belnr = bseg-belnr
     and    buzei = bseg-buzei.
     if repair = 'X'.
         index_delete name wa_index.
     else.
        append_error 'HZUON'.
     endif.
   endselect.
   if sy-subrc = 0.
      returncode = e_index_zuonr.
      exit.
   endif.
   endif.
   returncode = e_index_noindex.
   concatenate 'NO_' name into error_str.
   append_error error_str.
endform.

* -------------------------------------------------------------------- *
*                  Sachkontenindex selektieren
* -------------------------------------------------------------------- *
form sako_index_selektieren
                       using name like bseg-bukrs
                    changing wa_index like bsis
                             returncode type i
                             p_error_log type ty_error_log
                             error_line like string100.
   clear wa_index.
   data: error_str like string100.
*  select with full key
   select single * from  (name) into wa_index
       where  bukrs = bseg-bukrs
       and    hkont = bseg-hkont
       and    augdt = bseg-augdt
       and    augbl = bseg-augbl
       and    zuonr = bseg-zuonr
       and    gjahr = bseg-gjahr
       and    belnr = bseg-belnr
       and    buzei = bseg-buzei.
   if sy-subrc = 0.
      returncode = e_index_ok.
      exit.
   else.
*  index not found -> select without ZUONR
   select * from  (name) into wa_index
   where  bukrs = bseg-bukrs
     and    hkont = bseg-hkont
     and    augdt = bseg-augdt
     and    augbl = bseg-augbl
     and    gjahr = bseg-gjahr
     and    belnr = bseg-belnr
     and    buzei = bseg-buzei.
     if repair = 'X'.
         index_delete name wa_index.
     else.
        append_error 'ZUONR'.
     endif.
   endselect.
   if sy-subrc = 0.
      returncode = e_index_zuonr.
      exit.
   endif.
   endif.
   returncode = e_index_noindex.
   concatenate 'NO_' name into error_str.
    append_error error_str.
endform.

* -------------------------------------------------------------------- *
*             Nebenbuch selektieren
* -------------------------------------------------------------------- *
define _select.
   nebenbuch_select_single &1.
   if sy-subrc = 0.
      returncode = e_index_ok.
      exit.
   endif.
   nebenbuch_select &1.
   if repair = 'X'.
         delete (name) from wa_index.
         append_error 'INDEX_DELETE'.
         add_delete.
   else.
        append_error 'ZUONR'.
   endif.
   endselect.
end-of-definition.

* -------------------------------------------------------------------- *
*                  Nebenbuchindex selektieren                          *
* -------------------------------------------------------------------- *
form nb_index_selektieren
                       using name like bseg-bukrs
                    changing wa_index type any
                             returncode type i
                             p_error_log type ty_error_log
                             error_line like string100.
   clear wa_index.
   data: error_str like string100.
   case name.
     when 'BSIK' or 'BSAK'.
      _select lifnr.
     when 'BSID' or 'BSAD'.
      _select kunnr.
   endcase.
   if sy-subrc = 0.
      returncode = e_index_zuonr.
      exit.
   endif.
   returncode = e_index_noindex.
   concatenate 'NO_' name into error_str.
   append_error error_str.
endform.

* -------------------------------------------------------------------- *
*     F llen der Error_tab f r Bseg-fehler
* -------------------------------------------------------------------- *
form append_bseg_error tables error_tab structure no_ty_bsegerror
                        using p_bseg    like bseg
                              p_index   like bseg
                              errortype like bseg-zuonr
                              ssss       type any.
data sss(100).
     sss = ssss.
case p_bseg-koart.
  when 'S' or 'M' or 'A'.
      error_tab-konto = p_bseg-hkont.
  when 'D'.
      error_tab-konto = p_bseg-kunnr.
  when 'K'.
      error_tab-konto = p_bseg-lifnr.
  when others.
      clear error_tab-konto.
endcase.
  loop at error_tab where buzei = bseg-buzei
                      and recon = errortype.
    condense  sss.
    concatenate error_tab-estng sss
         into error_tab-estng separated by space.
    modify error_tab.
  endloop.
  if sy-subrc <> 0.
    error_tab-recon = errortype.
    error_tab-zbseg = p_bseg.
    error_tab-ybseg = p_index.
    condense  sss.
    error_tab-estng = sss.
    move-corresponding p_bseg to error_tab.
    append error_tab.
  endif.
endform.


* -------------------------------------------------------------------- *
*     Korrekte Konto art ?
* -------------------------------------------------------------------- *
form koart_pruefen tables bsegerror structure no_ty_bsegerror
                changing return_code
                         p_error_log type ty_error_log.
  if bseg-koart ca 'SMDKA'.
*   Kontoart stimmt
    read table itbsl with key bschl = bseg-bschl binary search.
    if sy-subrc = 0.
       if itbsl-koart = bseg-koart.
         return_code = true.
       else.
         add 1 to p_error_log-bseg-error.
         data: d_bseg like bseg.
         d_bseg = bseg.
         data: stringbuf2(113).
         concatenate 'TBSL_KOART:' itbsl-koart
                     'BSEG_KOART:' bseg-koart
                                into stringbuf2 separated by space.
          perform append_bseg_error tables bsegerror
                     using d_bseg d_bseg 'KOART_CHK' stringbuf2.

         return_code = false.
       endif.
    else.
         d_bseg = bseg.
         add 1 to p_error_log-bseg-error.
         concatenate 'BSEG_BSCHL:' bseg-bschl
                     'NO_TBSL_ENTRY'
                                into stringbuf2 separated by space.
          perform append_bseg_error tables bsegerror
                     using d_bseg d_bseg 'KOART_CHK' stringbuf2.

         return_code = false.

    endif.
  else.
*   falsche Kontoart in BSEG
    add 1 to p_error_log-bseg-error.
*    data: d_bseg like bseg.
    d_bseg = bseg.
    read table itbsl with key bschl = bseg-bschl binary search.
    if sy-subrc = 0.
        d_bseg-koart = itbsl-koart.
        add 1 to p_error_log-bseg-error.
        data: stringbuf(113).
        concatenate
            'KOART_FROM_BSCHL:'
             itbsl-koart
            'No_further_checks'
             into stringbuf separated by space.
    else.
        stringbuf = 'Wrong_KOART_and_BSCHL, No_further_checks'.
    endif.
    perform append_bseg_error tables bsegerror
            using d_bseg d_bseg 'KOART_CHK' stringbuf.
    return_code = false.
  endif. " <--- Bseg-Koart ca 'SMDKA'.
endform.

* -------------------------------------------------------------------- *
*  F llen der internen tabelle Stammsatz-Tabellen pro Buchungskreis
* ----------------------------------------------------------------------
form stammsaetze_lesen tables i_skb1 structure no_skb1
                              i_knb1 structure no_knb1
                              i_lfb1 structure no_lfb1
                        using pit001 like t001.

* Fill internal tables of master
  refresh i_skb1.
  clear i_skb1.
  refresh i_knb1.
  clear i_knb1.
  refresh i_lfb1.
  clear i_lfb1.
  if x_sako = 'X'.
        select skb1~saknr skb1~xopvw skb1~xkres skb1~mitkz ska1~xbilk
               skb1~zuawa skb1~xsalh skb1~wmeth
        into table i_skb1 from skb1 inner join ska1
                         on skb1~saknr = ska1~saknr
                         where skb1~bukrs = pit001-bukrs
                           and skb1~saknr in p_hkont
                           and ska1~ktopl = pit001-ktopl.
    sort i_skb1 by saknr.
  endif.
  if x_debi = 'X'.
  select knb1~kunnr from knb1
                    inner join KNA1 on kna1~kunnr eq knb1~KUNNR
         into table i_knb1
         where knb1~kunnr in p_kunnr
           and knb1~bukrs = pit001-bukrs.
  sort i_knb1 by kunnr.
  endif.
  if x_kredi = 'X'.
  select lfb1~lifnr from lfb1
                   inner join LFa1 on LFa1~LIFnr eq LFb1~LIFNR
         into table i_lfb1
         where lfb1~lifnr in p_lifnr
           and lfb1~bukrs = pit001-bukrs.
  sort i_lfb1 by lifnr.
  endif.
endform.
* -------------------------------------------------------------------- *
*  F llen der internen tabelle Stammsatz-Tabellen pro Buchungskreis
*  for Open items at Date Abstimmkonten von D und K
* ----------------------------------------------------------------------
form stammsaetze_lesen_oi tables i_skb1 structure no_skb1
                                 i_knb1 structure no_knb1
                                 i_lfb1 structure no_lfb1
                                  using pit001 like t001.


* Fill internal tables of master
  refresh i_skb1.
  clear i_skb1.
  refresh i_knb1.
  clear i_knb1.
  refresh i_lfb1.
  clear i_lfb1.
if ( X_debi = 'X' and p_kunnr[] is initial ) or
   ( X_kredi = 'X' and p_lifnr[] is initial ).
* Read all accounts because rec. accnt. are checked. So the accounts
* in the range of p_hkont my be not sufficient -> read all G/L accounts
* Rec. accnts will be checked in case of initial p_kunnr range or
* initial p_lifnr range !!!
  select skb1~saknr skb1~xopvw skb1~xkres skb1~mitkz ska1~xbilk
               skb1~zuawa skb1~xsalh skb1~wmeth
  into table i_skb1 from skb1 inner join ska1
                     on skb1~saknr = ska1~saknr
                         where skb1~bukrs = pit001-bukrs
*                           and skb1~saknr in p_hkont
                           and ska1~ktopl = pit001-ktopl.
else.
  select skb1~saknr skb1~xopvw skb1~xkres skb1~mitkz ska1~xbilk
               skb1~zuawa skb1~xsalh skb1~wmeth
  into table i_skb1 from skb1 inner join ska1
                     on skb1~saknr = ska1~saknr
                         where skb1~bukrs = pit001-bukrs
                           and skb1~saknr in p_hkont
                           and ska1~ktopl = pit001-ktopl.


endif.

  sort i_skb1 by saknr.

  if x_debi = 'X'.
  select knb1~kunnr from knb1
                    inner join KNA1 on kna1~kunnr eq knb1~KUNNR
         into table i_knb1
         where knb1~kunnr in p_kunnr
           and knb1~bukrs = pit001-bukrs.
  sort i_knb1 by kunnr.
  endif.
  if x_kredi = 'X'.
  select lfb1~lifnr from lfb1
                   inner join LFa1 on LFa1~LIFnr eq LFb1~LIFNR
         into table i_lfb1
         where lfb1~lifnr in p_lifnr
           and lfb1~bukrs = pit001-bukrs.
  sort i_lfb1 by lifnr.
  endif.


endform.

* -------------------------------------------------------------------- *
* Stammsatz f r Hkont  berpr fen und gegebenenfalls anpassen           *
* -------------------------------------------------------------------- *
form bseg_gegen_stammsatz_pruefen
                  tables i_skb1 structure no_skb1
                         i_knb1 structure no_knb1
                         i_lfb1 structure no_lfb1
                         bsegerror structure no_ty_bsegerror
                changing p_error_log type ty_error_log.
data: error_flag type i.
data: bseg_error type i.
data: bseg_change type i.
* Nur pr fen, wenn X_Bseg (Checkbox in Eingabemaske) = 'X' .
check x_bseg = 'X'.
* Debitoren und Kreditoren pr fen
if ( bseg-koart = 'D' and bseg-kunnr in p_kunnr  and x_debi = 'X' )
or ( bseg-koart = 'K' and bseg-lifnr in p_lifnr and x_kredi = 'X' ).

if bseg-koart = 'D'.
  read table i_knb1 with key kunnr = bseg-kunnr binary search.
  if sy-subrc <> 0.
    perform append_bseg_error tables bsegerror
       using bseg bseg 'BSEG-KNB1' 'NO_KNB1_ENTRY'.
    bseg_error = true.
  endif.
endif.
if bseg-koart = 'K'.
  read table i_lfb1 with key lifnr = bseg-lifnr binary search.
  if sy-subrc <> 0.
    perform append_bseg_error tables bsegerror
       using bseg bseg 'BSEG-LFB1' 'NO_LFB1_ENTRY'.
    bseg_error = true.
  endif.
endif.

* Konten die im Range sind: pr fen
* Kontoart D und K sind immer op-verwaltet
  data dummy like bseg-zuonr value 'KOART'.
  concatenate dummy bseg-koart into dummy separated by ' '.
  if bseg-xopvw <> 'X'.
    bseg-xopvw = 'X'.
    bseg_error = true.
    error_flag = 1.
    perform append_bseg_error tables bsegerror
          using bseg bseg dummy 'XOPVW_INITIAL'.
    if repair = 'X'.
       bseg_change = true.
       update bseg.
    endif.
  endif.
  if bseg-xkres <> 'X'.
    bseg-xkres = 'X'.
    bseg_error = true.
    error_flag = 1.
    perform append_bseg_error tables bsegerror
        using bseg bseg dummy 'XKRES_INITIAL'.
    if repair = 'X'.
       bseg_change = true.
       update bseg.
    endif.
  endif.
endif. " <-- Bseg-koart = D oder K
* >>>>>>>> Debitoren und Kreditoren pr fen ist hier zu Ende <<<<<<<<<< *

* >>>>>>>> Mit Sachkontenstammsatz  berpr fen <<<<<<<<<<<<<<<<<<<<<<<< *
* >>>>>>>> Abstimmkonten f. Koart D,K oder A werden hier auch gepr ft
check bseg-hkont in p_hkont and x_sako = 'X' .

read table i_skb1 with key saknr = bseg-hkont binary search.
if sy-subrc = 0.
    case bseg-koart.
* >>>>>>             Sach- oder Materialkonten                 <<<<<<  *
    when 'S' or 'M'.
      if i_skb1-xkres <> bseg-xkres or i_skb1-xopvw <> bseg-xopvw
      or not i_skb1-mitkz is initial.

        data stringbuf(100) type c.
        if i_skb1-xkres <> bseg-xkres.
          error_flag = 1.
          bseg_error = true.
* >>>>>>  EP-Flag in Bseg inkon. zu SKB1.
          concatenate stringbuf 'BSEG-XKRES=' bseg-xkres into stringbuf.
        endif.
        if i_skb1-xopvw <> bseg-xopvw.
          error_flag = 1.
          bseg_error = true.
* >>>>>>  OP-Flag in Bseg inkon. zu SKB1.
          concatenate stringbuf 'BSEG-XOPVW=' bseg-xopvw into stringbuf.
        endif.
        if not i_skb1-mitkz is initial.
* >>>>>>  Mit Koart S oder M auf Abstimmkonto gebucht
          error_flag = 1.
          bseg_error = true.
          concatenate stringbuf 'MITKZ=' i_skb1-mitkz into stringbuf.
        endif.
        bseg-xopvw = i_skb1-xopvw.
* >>>>> Materialkonten d rfen nicht OPVW sein, tritt auf, wenn der
* >>>>> Stammsatz auf OP ge ndert aber Bseg noch nicht angepa t wurde
* >>>>> daher hier OP in der Bseg verhindern
        if bseg-koart = 'M' and bseg-xopvw = 'X'.
           bseg_error = true.
           clear bseg-xopvw.
           clear stringbuf.
stringbuf = 'Material Master OI mangaged, BSEG-XOPVW will not be set'.
        endif.
        bseg-xkres = i_skb1-xkres.
        perform append_bseg_error tables bsegerror
                       using bseg bseg 'BSEG-SKB1' stringbuf.
        if bseg-zuonr is initial and i_skb1-xkres = 'X'.
* >>>>>>   Zuorndungsnummer, wenn noch nicht gesetzt, setzen (wenn
*          EP oder OP-Verwaltung des Stammsatzes).
           PERFORM ZUORDNUNG_AUFBAUEN(RSZUN000)
                    USING i_skb1-ZUAWA BSEG-ZUONR.
        endif.
        if repair = 'X'.
           bseg_change = true.
           update bseg.
        endif.
        endif.
* >>>>>>             Abstimmkonten f. D, K, A                   <<<<<< *
    when 'D' or 'K' or 'A'.  "<< Debitoren-, Kreditoren, Anlagen
          if i_skb1-xkres <> bseg-xhres or bseg-koart <> i_skb1-mitkz.
            error_flag = 1.
            bseg_error = true.
            if i_skb1-xkres <> bseg-xhres.
* >>>>>>       Stammsatz Abstimmkonto-EP <> BSEG-XHRES
               concatenate stringbuf 'BSEG-XHRES=' bseg-xhres
                         into stringbuf.
            endif.
            if bseg-koart <> i_skb1-mitkz.
* >>>>>>       SKB1-MITKZ ist <> BSEG-KOART. Ein Abtimmkonto darf nur
* >>>>>>       mit Kontoart = Stammsatz-Mitbuchkennzeichen beb.werden.
* >>>>>>       wenn diese Bed. nicht erf llt -> Fehler
               concatenate stringbuf 'MITKZ=' i_skb1-mitkz
                                                    into stringbuf.
               bseg_error = true.
            endif.
            perform append_bseg_error tables bsegerror
                           using bseg bseg 'BSEG-SKB1' stringbuf.
            bseg-xhres = i_skb1-xkres.
           if bseg-hzuon is initial and i_skb1-xkres = 'X'.
* >>>>>>      Zuordnungsnummer, wenn noch nicht gesetzt, setzen (wenn
*             EP-Verwaltung des Abstimmkontos).
              bseg_error = true.
              PERFORM ZUORDNUNG_AUFBAUEN(RSZUN000)
                      USING i_skb1-ZUAWA BSEG-HZUON.
        endif.

            if repair = 'X'.
              bseg_change = true.
              update bseg.
            endif.
          endif.
        endcase.
else. "<< sy-subrc auf read table
* >>>>>> Sachkontenstammsatz existiert nicht
  error_flag = 1.
  bseg_error = true.
  perform append_bseg_error tables bsegerror
       using bseg bseg 'BSEG-SKB1' 'NO_SKB1_ENTRY'.
endif.  "<< sy-subrc auf read table
if error_flag = 1.
   add 1 to p_error_log-bseg-error.
endif.
if bseg_change = true.
   add 1 to p_error_log-bseg-update.
endif.
endform.

* ---------------------------------------------------------------------*
*       Form  SET_EXPERT
* ---------------------------------------------------------------------*
form set_expert changing p_expert.
  data: l_expert_on like sy-ucomm value 'XXPM'.

  if x_bseg = 'X' and x_index = 'X' and x_heade = 'X'
    and x_rfblg = 'X' and x_clear = 'X' and x_f070 = 'X'
    and x_f190 = 'X' and x_opdate = 'X' and x_duplic = 'X'
    and x_bila = 'X' . " and x_count = 'X'.

    call 'SYST_LOGOFF'.
  endif.
*  if sy-ucomm eq l_expert_on.
*     p_expert = true.
*     exit.
*  endif.
  case sy-ucomm.
    when l_expert_on.
       p_expert = true.
    when 'BKPF'.
       tab_name_input = sy-ucomm.
       collect tab_name_input.
       call function 'POPUP_TO_DISPLAY_TEXT'
         exporting
           titel        = 'Table to count entries'
           textline1    = Sy-ucomm.

    when 'RFBL' or 'RFBLG'.
       tab_name_input = 'RFBLG'.
       collect tab_name_input.
       call function 'POPUP_TO_DISPLAY_TEXT'
         exporting
           titel        = 'Table to count entries'
           textline1    = 'RFBLG'.

    when 'BSIS'.
       tab_name_input = sy-ucomm.
       collect tab_name_input.
       call function 'POPUP_TO_DISPLAY_TEXT'
         exporting
           titel        = 'Table to count entries'
           textline1    = Sy-ucomm.

    when 'BSAS'.
       tab_name_input = sy-ucomm.
       collect tab_name_input.
       call function 'POPUP_TO_DISPLAY_TEXT'
         exporting
           titel        = 'Table to count entries'
           textline1    = Sy-ucomm.

    when 'BSID'.
       tab_name_input = sy-ucomm.
       collect tab_name_input.
       call function 'POPUP_TO_DISPLAY_TEXT'
         exporting
           titel        = 'Table to count entries'
           textline1    = Sy-ucomm.

    when 'BSAD'.
       tab_name_input = sy-ucomm.
       collect tab_name_input.
       call function 'POPUP_TO_DISPLAY_TEXT'
         exporting
           titel        = 'Table to count entries'
           textline1    = Sy-ucomm.

    when 'BSIK'.
       tab_name_input = sy-ucomm.
       collect tab_name_input.
       call function 'POPUP_TO_DISPLAY_TEXT'
         exporting
           titel        = 'Table to count entries'
           textline1    = Sy-ucomm.

    when 'BSAK'.
       tab_name_input = sy-ucomm.
       collect tab_name_input.
       call function 'POPUP_TO_DISPLAY_TEXT'
         exporting
           titel        = 'Table to count entries'
           textline1    = Sy-ucomm.

*    when others.
*      call function 'POPUP_TO_DISPLAY_TEXT'
*         exporting
*           titel        = 'Unknown user command'
*           textline1    = Sy-ucomm.
    endcase.
endform.                    " SET_EXPERT

* ----------------------------------------------------------------------
*                     Abfrage Reparaturmodus
* ----------------------------------------------------------------------
form want_repair changing return_value type i.
*select single * from trdir where NAME = sy-REPID.
*if sy-subrc = 0.
*  if trdir-FIXPT = 'X'.
*     write:/ 'Fixpoint arithmetic in program attributes must be off.',
*             'Program stopped'.
*     return_value = false.
*     exit.
*  endif.
*else.
*  write:/ 'could not find TRDIR-Entry'.
* endif.
data: rr.
  if sy-batch = 'X'.
     return_value = true.
     exit.
  endif.
*  DATA CHECKED TYPE C.
if x_bseg is initial and x_index is initial and x_heade is initial
and x_rfblg is initial and x_clear is initial and x_f070 is initial
and x_f190 is initial and x_opdate is initial and x_duplic is initial
and x_bila is initial. "  and x_count is initial.

call function 'POPUP_TO_DISPLAY_TEXT'
     exporting
          titel        = 'No Reconciliation Flags specified'
          textline1    =
                       'Please specify at least one Reconciliation Flag'
          textline2    = 'Up to seven Reconciliation Flags can be set'
          .
    exit.
elseif ( x_rfblg is initial and x_heade is initial ) and
    (  x_sako is initial and x_debi is initial and x_kredi is initial ).

* if x_count is initial.
 call function 'POPUP_TO_DISPLAY_TEXT'
     exporting
          titel        = 'No Account category chosen'
          textline1    = 'Specifiy at least one account category'
          textline2    = '(s. <Account Selection> )'.
      exit.
* endif.
endif.


  if not repair is initial
  or not x_delhd is initial
  or not x_delind is initial
  or not x_repvz is initial.
*  IF CHECKED = 'X'.
    data rrr(40).
    rrr ='Running in repair mode, continue ?'.
*    data rr.
    call function 'POPUP_TO_CONFIRM_STEP'
      exporting
           defaultoption  = 'N'
           textline1 = rrr
           titel          = 'Confirm'
           cancel_display = ''
      importing
           answer         = rr.

    if rr <> 'J'.
      return_value = false.
      exit.
    else.
      return_value = true.
      exit.
    endif.
  else.
    return_value = true.
  endif.

endform.
* ----------------------------------------------------------------------
*     Abfrage Reparaturmodus f r Verkehrszhalen
* ----------------------------------------------------------------------
form confirm_to_rep_vz changing return_value type i.

    data rrr(40).
    rrr ='Want to change transaction figures now ?'.
    data rr.
    call function 'POPUP_TO_CONFIRM_STEP'
      exporting
           defaultoption  = 'N'
           textline1 = rrr
           titel          = 'Confirm'
           cancel_display = ''
      importing
           answer         = rr.

    if rr <> 'J'.
      return_value = false.
      exit.
    else.
      return_value = true.
      exit.
    endif.

endform.

* ----------------------------------------------------------------------
*              Kopf ohne Bseg l schen und ausgeben
*                 bei Abstimmung Bseg -> Index
* ----------------------------------------------------------------------
form delete_header_without_bseg
                   tables bkpferror structure no_ty_bsegerror
                   changing p_error_log type ty_error_log.
  data save_subrc like sy-subrc.
  data d_bseg like bseg.
  data del_string(60) type c.
  data hd_string(60) type c.
  if x_delhd = 'X'.
    del_string = 'NO_BSEG_Header_deleted,'.
  else.
    del_string = 'NO_BSEG,'.
  endif.
* Schauen ob's zum Kopf noch einen RFBLG-Eintrag gibt.
  select single * from rfblg where bukrs = bkpf-bukrs
                                and belnr = bkpf-belnr
                                and gjahr = bkpf-gjahr
                                and pageno = '0'.
  save_subrc = sy-subrc.

  move-corresponding bkpf to d_bseg.
  data: error_str(100).
  concatenate bkpf-bukrs bkpf-belnr bkpf-gjahr into hd_string
                                               separated by space.
     if save_subrc = 0.
         if rfblg-pagelg <> 10.
            concatenate del_string 'RFBLG_OK'
                     into error_str separated by space.
         else.
            concatenate del_string 'RFBLG_INITIAL'
                     into error_str separated by space.
         endif.
         perform append_bseg_error tables bkpferror
                  using d_bseg d_bseg 'BKPF-RFBLG' error_str.

        if x_delhd = 'X'.
*       Kopf ohne Bseg wird gel scht -> auch Cluster l schen
           delete from rfblg where bukrs = bkpf-bukrs
                               and belnr = bkpf-belnr
                               and gjahr = bkpf-gjahr.
*           add sy-dbcnt to
        endif.
     else.
        error_str = 'NO_BSEG, RFBLG_MISSING'.
        perform append_bseg_error tables bkpferror
              using d_bseg d_bseg 'BKPF-RFBLG' error_str.
     endif.
     if x_delhd = 'X'.
       delete bkpf.
       add 1 to p_error_log-bkpf-delete.
     endif.
endform.

* -------------------------------------------------------------------- *
*             W hrungsbetr ge summieren
*                   Bseg -> Index
* -------------------------------------------------------------------- *
form waehrungsbetraege_summieren
     using p_bseg like bseg
     changing p_currency type ty_currency.

 if p_bseg-shkzg = 'S'.
  add p_bseg-dmbtr to p_currency-dmbtr.
  add p_bseg-dmbe2 to p_currency-dmbe2.
  add p_bseg-dmbe3 to p_currency-dmbe3.
  add p_bseg-wrbtr to p_currency-wrbtr.
 else.
  subtract p_bseg-dmbtr from p_currency-dmbtr.
  subtract p_bseg-dmbe2 from p_currency-dmbe2.
  subtract p_bseg-dmbe3 from p_currency-dmbe3.
  subtract p_bseg-wrbtr from p_currency-wrbtr.
 endif.
endform.

* -------------------------------------------------------------------- *
* Kleines Makro f r Saldo 0 Pr fung
* -------------------------------------------------------------------- *
define check_zero.
  if p_currency-&1 <> 0.
    error_flg = true.
    concatenate error_str '&1' into error_str separated by ' '.
  endif.
end-of-definition.

* -------------------------------------------------------------------- *
*                 Saldo NULL Pr fung
*                   Bseg -> Index
* -------------------------------------------------------------------- *
form zero_balance_check
     tables bkpferror structure no_ty_bsegerror
     using p_bkpf like bkpf
           p_currency type ty_currency
     changing p_error_log type ty_error_log.

data: error_str(100) type c value 'UNBALANCED:'.
data: error_flg type i value 0.
data: d_bseg like bseg.
check_zero dmbtr.
check_zero dmbe2.
check_zero dmbe3.
check_zero wrbtr.
if error_flg = true.
   add 1 to p_error_log-bseg-error.
   move-corresponding p_bkpf to d_bseg.
   move-corresponding p_currency to d_bseg.
   perform append_bseg_error tables bkpferror
              using d_bseg d_bseg 'Balance' error_str.
endif.
endform.

* -------------------------------------------------------------------- *
*             Bseg zum Kopf selektieren
*                   Bseg -> Index
* -------------------------------------------------------------------- *
form bseg_pruefen tables   i_skb1 structure no_skb1
                           i_knb1 structure no_knb1
                           i_lfb1 structure no_lfb1
                           iperiv structure tmonat
                           bsegerror structure no_ty_bsegerror
                           bkpferror structure no_ty_bsegerror
                  changing p_error_log type ty_error_log.
 data:  d_currency type ty_currency,
        ret_code type i,
        ibseg like bseg occurs 10 with header line.
 statics: db_change type i.
 select  * from  bseg into table ibseg
                      where  bukrs  = bkpf-bukrs
                      and    belnr  = bkpf-belnr
                      and    gjahr  = bkpf-gjahr.

  loop at ibseg.
      bseg = ibseg.
      data: save_bseg_error_count type i.
      data: save_bseg_update_count type i.
      save_bseg_error_count = p_error_log-bseg-error.
      save_bseg_update_count = p_error_log-bseg-update.
      add 1 to p_error_log-bseg-check.

      perform waehrungsbetraege_summieren     " <-- Betr ge summieren
                           using    bseg
                           changing d_currency.

      perform koart_pruefen                   " <--schadhafte bseg-Koart
                tables   bsegerror
                changing ret_code
                         p_error_log.
      check ret_code = true.

      perform ausgleich_datum_pruefen         " <--Pr fen Ausgleichsinfo
                tables   bsegerror
                changing ret_code
                         p_error_log.

     perform bseg_gegen_stammsatz_pruefen " <--Pr fen zu Stammsatz
                     tables i_skb1
                            i_knb1
                            i_lfb1
                            bsegerror
                   changing p_error_log.
*      bseg ist ab hier ausreichend konsistent
    if x_bseg = 'X'.
       perform indices_pruefen                 " <--Pr fen der INDICES
                          tables bsegerror
                                 iperiv
                        changing p_error_log.
    endif.                                            " <-- X_BSEG = 'X'

    if p_error_log-bseg-error > save_bseg_error_count.
      p_error_log-bseg-error = save_bseg_error_count + 1.
    endif.
    if p_error_log-bseg-update > save_bseg_update_count.
      p_error_log-bseg-update = save_bseg_update_count + 1.
    endif.

 endloop.                                             " <-- bseg-select
 if sy-subrc <> 0.
    add 1 to p_error_log-bseg-error.
    perform delete_header_without_bseg tables bkpferror
                                     changing p_error_log.
 else.
* Saldo 0 Pr fung
  perform zero_balance_check
      tables bkpferror
       using bkpf
             d_currency
    changing p_error_log.
 endif.


endform.
* -------------------------------------------------------------------- *
*            ALLE FEHLER SUMMIEREN
* -------------------------------------------------------------------- *
form fehler_summieren using error_log type ty_error_log
                   changing errors_all type i.
errors_all = error_log-bseg-error
           + error_log-bsis-error
           + error_log-bsas-error
           + error_log-bsid-error
           + error_log-bsad-error
           + error_log-bsik-error
           + error_log-bsak-error
           + error_log-bkpf-error.
endform.
* -------------------------------------------------------------------- *
*           Pr fen der Ausgleichsinformation der Bseg                  *
* -------------------------------------------------------------------- *
form ausgleich_datum_pruefen
          tables   bsegerror
          changing ret_code type i
                   p_error_log type ty_error_log.
  ret_code = true.
  if ( not bseg-augbl is initial and     bseg-augdt is initial )
  or (     bseg-augbl is initial and not bseg-augdt is initial ).
       perform append_bseg_error tables bsegerror
               using bseg bseg
                    'BSEG_CLEAR'
                    'INCON_CLEARING, No further checks'.
       ret_code = false.
     exit.
  endif.

  check not bseg-augbl is initial.
  check bkpf-budat > bseg-augdt.
  ret_code = false.
  add 1 to p_error_log-bseg-error.
  perform append_bseg_error tables bsegerror
              using bseg bseg 'BKPF-BSEG' 'BUDAT>AUGDT'.
endform.
* -------------------------------------------------------------------- *
*                        Ausgabe der Summary                           *
* -------------------------------------------------------------------- *
define write_prot_line.
  write:/10 &1 color 2 intensified off,
         21(67) 'in Table &2' color 2 intensified off.
end-of-definition.
define write_prot_line_2.
  write: &1 color 2 intensified off no-gap.
  write: sy-vline no-gap.
end-of-definition.

define write_prot_block.
  write_prot_line error_log-bsis-&1 bsis.
  write_prot_line error_log-bsas-&1 bsas.
  write_prot_line error_log-bsid-&1 bsid.
  write_prot_line error_log-bsad-&1 bsad.
  write_prot_line error_log-bsik-&1 bsik.
  write_prot_line error_log-bsak-&1 bsak.
  write_prot_line error_log-bseg-&1 bseg.
  write_prot_line error_log-bkpf-&1 bkpf.
end-of-definition.

define write_prot_block_2.
  write:/   '|' no-gap.
  write: (17) &2 color 2 intensified off no-gap.
  write: sy-vline no-gap.
  write_prot_line_2 error_log-bsas-&1.
  write_prot_line_2 error_log-bsad-&1.
  write_prot_line_2 error_log-bsak-&1.
  write (67) '' color col_normal intensified off.
  write 123 '|'.
end-of-definition.
define write_prot_block_3.
  write:/   '|' no-gap.
  write: (17) &2 color 2 intensified off no-gap.
  write: sy-vline no-gap.

  write_prot_line_2 error_log-bsis-&1.
  write_prot_line_2 error_log-bsas-&1.
  write_prot_line_2 error_log-bsid-&1.
  write_prot_line_2 error_log-bsad-&1.
  write_prot_line_2 error_log-bsik-&1.
  write_prot_line_2 error_log-bsak-&1.
  write_prot_line_2 error_log-bseg-&1.
  write_prot_line_2 error_log-bkpf-&1.
  write (12) '' color col_normal intensified off.
  write 128 '|'.
end-of-definition.

define write_prot_block_4.
  write:/   '|' no-gap.
  write: (17) &2 color 2 intensified off no-gap.
  write: sy-vline no-gap.
  write_prot_line_2 error_log-bkpf-&1.
  write_prot_line_2 error_log-bseg-&1.
  write_prot_line_2 error_log-bsis-&1.
  write_prot_line_2 error_log-bsas-&1.
  write_prot_line_2 error_log-bsid-&1.
  write_prot_line_2 error_log-bsad-&1.
  write_prot_line_2 error_log-bsik-&1.
  write_prot_line_2 error_log-bsak-&1.
  write (13) '' color col_normal intensified off.
  write 128 '|'.
end-of-definition.

* ----------------------------------------------------------------------
*                        Abstimmung Bseg -> Index
*                               (Haupt Form)
* ----------------------------------------------------------------------
form bseg_vs_index.
data:
    i_skb1 type ty_skb1 occurs 10 with header line,
    i_knb1 type ty_knb1 occurs 10 with header line,
    i_lfb1 type ty_lfb1 occurs 10 with header line,
    error_log type ty_error_log,
    iperiv type ty_monat occurs 16 with header line,
    bsegerror type ty_bsegerror occurs 5 with header line,
    bkpferror type ty_bsegerror occurs 5 with header line,
    errors_all type i,
    save_all type i,
    head like string100,
    p_cursor type cursor.

statics: db_change type i.
  perform ueberschrift1.

  loop at it001.
*   Stammsatz Puffer f llen
    perform stammsaetze_lesen tables i_skb1
                                     i_knb1
                                     i_lfb1
                               using it001.
*   Vergleichstabelle Monat/budat f llen pro Buchungskreis f llen.
    perform fill_iperiv tables iperiv using it001-periv it001-bukrs.
    perform initialize_progress.
    perform get_cursor using it001-bukrs changing p_cursor.
    do.
        fetch next cursor p_cursor into bkpf.
        if sy-subrc <> 0.
           close cursor p_cursor.
           exit.
        endif.
       check bkpf-belnr in p_belnr.
       check bkpf-gjahr in p_gjahr.
       check bkpf-monat in p_monat.
       check bkpf-budat in p_budat.
       check bkpf-waers in p_waers.
       check bkpf-cpudt in p_cpudt.
       check bkpf-xblnr in p_xblnr.
       check bkpf-blart in p_blart.
       check bkpf-bstat = space.
       add 1 to error_log-bkpf-check.
       clear:   bsegerror, bkpferror.
       refresh: bsegerror, bkpferror.

       perform fehler_summieren using error_log
                             changing errors_all.

       perform execute_progress using errors_all 'BKPF'.

       perform periode_pruefen tables bkpferror iperiv
                             changing error_log.

       perform bseg_pruefen tables i_skb1 i_knb1 i_lfb1
                                   iperiv bsegerror bkpferror
                          changing error_log.

      perform write_errors tables bkpferror bsegerror using bkpf.

      if repair = 'X' or x_delhd = 'X' or x_delind = 'X'.
        perform fehler_summieren using error_log
                              changing save_all.
        if errors_all < save_all.
          save_all = save_all - errors_all.
          add save_all to db_change.
          if db_change >= c_max.
            call function 'DB_COMMIT'.
            db_change = 0.
          endif.
        endif.
      endif.

    enddo. " <-- bkpf.
  endloop.   " <-- t001.

*  perform fehler_summieren using error_log
*                  changing errors_all.
  if repair = 'X'.
    head = 'Summary of Reconciliation BSEG vs INDEX (Repairmode)'.
  else.
    head = 'Summary of Reconciliation BSEG vs INDEX (Testmode)'.
  endif.
  new-line.
  uline (128).

  write:/ '|' no-gap,
         (126) head color col_total no-gap,
      128 '|' no-gap.
  new-line.
  uline (128).
  write:/ '|' no-gap,
         (17) 'Table' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BKPF' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSEG' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSIS' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSAS' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSID' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSAD' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSIK' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSAK' color col_normal no-gap,
         sy-vline no-gap,
         (13) '' color col_normal no-gap,
      128 '|' no-gap.
  new-line.
  uline (128).
  write_prot_block_4 error 'Errors'.
  write_prot_block_4 check 'Read'.
  if repair = 'X' or x_delhd = 'X' or x_delind = 'X'.
    write_prot_block_4 delete 'Deleted'.
    write_prot_block_4 create 'Created'.
    write_prot_block_4 update 'Updated'.
  endif.
  new-line.
  uline (128).
  skip 2.
endform.
* -------------------------------------------------------------------- *
*   Write header line bseg_Index
* -------------------------------------------------------------------- *
form ueberschrift1.
  format color col_total.
  new-line. uline (128).
  write:/ sy-vline no-gap,
          (126) 'Reconciliation BKPF/BSEG vs Indexes' no-gap,
          128 sy-vline no-gap.
  new-line. uline (128).
  format color col_key.
  write:/ sy-vline no-gap,
 (126) 'BKRS BELNR      YEAR POS Comparison Account    Message' no-gap,
          128 sy-vline no-gap.

        if protox = 'X'.

         write:/ sy-vline no-gap.
         format color col_normal.
         write: 5(5)  'Tabl' no-gap,
             (12) 'Umsks Umskz' no-gap,
             (11) 'Augdt' no-gap left-justified,
             (11) 'Augbl' no-gap,
             (16) 'Zuonr' no-gap,
             (2)     ' S' no-gap right-justified,
             (3)     ' ' no-gap,
             (3)  'PK' no-gap,
             (16) 'Wrbtr' no-gap right-justified,
             (17) 'Dmbtr' no-gap right-justified,
             (17) 'Pswbt' no-gap right-justified,
                  ' ' no-gap,
             (3)  'XK' no-gap,
             (3)  'XO' no-gap,
             (3)  'XH' no-gap,


           128 sy-vline no-gap.

        endif.
  new-line. uline (128).
  format color off.

endform.
* -------------------------------------------------------------------- *
*   Cursor f r BKPF select besorgen
* -------------------------------------------------------------------- *
form get_cursor using    bkrs like bkpf-bukrs
                changing p_cursor type cursor.
if not p_belnr is initial.
    open cursor with hold p_cursor for select * from bkpf
      where  bukrs  eq bkrs
      and    belnr  in p_belnr
      and    gjahr  in p_gjahr
      and    budat  in p_budat
      and    monat  in p_monat
      and    cpudt  in p_cpudt
      and    blart  in p_blart
*      AND    BSTAT  EQ  SPACE
      and    xblnr  in p_xblnr.
      exit.
endif.
if not p_blart is initial.
    open cursor with hold p_cursor for select * from bkpf
      where  bukrs eq bkrs
        and  bstat eq space
        and  blart in p_blart
        and  xblnr in p_xblnr
        and  belnr in p_belnr
        and  gjahr in p_gjahr.

    exit.
endif.
if not p_xblnr is initial.
    open cursor with hold p_cursor for select * from bkpf
      where  bukrs eq bkrs
        and  bstat eq space
        and  xblnr in p_xblnr
        and  blart in p_blart.
      exit.
    else.
    if p_budat is initial.
    if p_cpudt is initial.
    open cursor with hold p_cursor for select * from bkpf
      where  bukrs  eq bkrs
      and    belnr  in p_belnr
      and    gjahr  in p_gjahr
      and    budat  in p_budat
      and    monat  in p_monat
      and    bstat  eq  space
      and    waers  in p_waers
      and    blart  in p_blart.
      exit.
    else.
    open cursor with hold p_cursor for select * from bkpf
      where  bukrs eq bkrs
        and  cpudt in p_cpudt
        and  bstat = space "Keine Muster-/Dauerbu'belege
        and  blart in p_blart.


    endif.
    else.
    open cursor with hold p_cursor
         for select * from bkpf
      where  bukrs  = it001-bukrs
        and  bstat = space "Keine Muster-/Dauerbu'belege
        and  budat in p_budat
        and  monat in p_monat
        and  waers in p_waers
        and  blart in p_blart.
    endif.
    endif.

endform.

* -------------------------------------------------------------------- *
*   Ausgabe des Fehlerprotokolls (Bseg-Index)
* -------------------------------------------------------------------- *
form write_errors tables bkpferror structure no_ty_bsegerror
                         bsegerror structure no_ty_bsegerror
                   using p_bkpf like bkpf.
  data: dc1 type i,
        dc2 type i,
        odd type i value 1,
        col type i value 4,
        errors like string100.

  if protox = 'X'.
     col = 4.
  endif.

  describe table bkpferror lines dc1.
  describe table bsegerror lines dc2.
  if dc1 > 0 or dc2 > 0.
       loop at bkpferror.
          concatenate errors bkpferror-estng into errors
          separated by space.
       endloop.
      condense errors.
      if dc1 > 0.
      format color col_key.
      write:/ sy-vline no-gap,
           (5) p_bkpf-bukrs no-gap,
           (11) p_bkpf-belnr no-gap,
            (5) p_bkpf-gjahr no-gap,
            (4) '*** ' no-gap,
            (22) 'Document' no-gap,
           (79) errors color = col no-gap,
        128 sy-vline no-gap.
        move-corresponding p_bkpf to h_beln2.
        hide h_beln2.

      format color off.
      if protox is initial.
          if odd = 0. odd = 1. else. odd = 0. endif.
      endif.

      endif.

  loop at bsegerror.
     format intensified = odd.
     format color col_key.
     write:/ sy-vline no-gap.
     if odd = 1 and sy-tabix = 1 or protox = 'X'.
     write:(5) p_bkpf-bukrs no-gap,
        (11) p_bkpf-belnr no-gap,
        (5) p_bkpf-gjahr no-gap.
     endif.

     write:23(4) bsegerror-buzei no-gap,
        (11) bsegerror-recon no-gap,
        (10) bsegerror-konto no-gap,
             ' ' no-gap,
       (79) bsegerror-estng color = col no-gap,
        128  sy-vline no-gap.
        move-corresponding p_bkpf to h_beln2.
        hide h_beln2.

     format intensified on.
     format color off.
     if protox is initial.
*         if odd = 0. odd = 1. else. odd = 0. endif.
          if odd = 1. odd = 0. endif.
     else.
         perform write_protox using bsegerror.
     endif.
  endloop.
 endif.


endform.

* -------------------------------------------------------------------- *
*           Ausgabe des erweiterten Protokolls (BSEG-INDEX)
* -------------------------------------------------------------------- *
form write_protox using bsegerror like no_ty_bsegerror.
  case bsegerror-recon.
  when 'BSEG-RECO' or 'BSEG-KRED' or 'BSEG-DEBI' or 'BSEG-SAKO'.
    if bsegerror-recon = 'BSEG-RECO'.
      clear: bsegerror-zbseg-umsks,
             bsegerror-zbseg-umskz.
    endif.
    perform write_protox_2 using bsegerror-zbseg.
    if not bsegerror-ybseg-bukrs is initial.
      perform write_protox_2 using bsegerror-ybseg.
    endif.
  endcase.
endform.

* -------------------------------------------------------------------- *
*           Ausgabe des erweiterten Protokolls (BSEG-INDEX)
* -------------------------------------------------------------------- *
form write_protox_2 using zbseg like bseg.
  write:/ sy-vline no-gap,
  5(5) zbseg-bukrs color col_normal no-gap intensified off,
  (6) zbseg-umsks color col_normal no-gap intensified off,
  (6) zbseg-umskz color col_normal no-gap intensified off,
 (11) zbseg-augdt color col_normal no-gap intensified off,
 (11) zbseg-augbl color col_normal no-gap intensified off,
 (17) zbseg-zuonr color col_normal no-gap intensified off,
  (4) zbseg-shkzg color col_normal no-gap intensified off,
  (3) zbseg-bschl color col_normal no-gap intensified off,
      zbseg-wrbtr color col_normal no-gap intensified off,
      ' ' color col_normal no-gap intensified off,
      zbseg-dmbtr color col_normal no-gap intensified off,
      ' ' color col_normal no-gap intensified off,
      zbseg-pswbt color col_normal no-gap intensified off,
      ' ' color col_normal no-gap intensified off,

 (3) zbseg-xkres color col_normal no-gap intensified off,
 (3) zbseg-xopvw color col_normal no-gap intensified off,
 (3) zbseg-xhres color col_normal no-gap intensified off,
 128  sy-vline no-gap.
endform.

* ----------------------------------------------------------------------
*                        Abstimmung Index -> Bseg
*                               (Haupt Form)
* ----------------------------------------------------------------------
form index_vs_bseg.
  if x_bseg = 'X' or x_heade = 'X'.
    skip 1.
  endif.
  data : error_log type ty_error_log,
         iskb1 type ty_skb1 occurs 10 with header line,
         iknb1 type ty_knb1 occurs 10 with header line,
         ilfb1 type ty_lfb1 occurs 10 with header line,
         iperiv type ty_monat occurs 16 with header line,
         ebseg like bseg occurs 10 with header line.
  loop at it001.
    t001 = it001.
    perform stammsaetze_lesen tables iskb1
                                     iknb1
                                     ilfb1
                               using it001.

    perform fill_iperiv tables iperiv using it001-periv it001-bukrs.


    check not t001-bukrs is initial.
*   Sachkonten / Abstimmkonten  berpr fen
    if x_sako = 'X'.
      perform sako_select tables iskb1
                                 iperiv
                                 ebseg
                          using  it001-bukrs changing error_log.
    endif. "x_sako = 'X'
*   Debitoren  berpr fen
    if x_debi = 'X'.
      perform debi_select tables iknb1
                                 iperiv
                                 ebseg
                          using  it001-bukrs changing error_log.
    endif. "x_debi = 'X'
*   Kreditoren  berpr fen
    if x_kredi = 'X'.
      perform kredi_select tables ilfb1
                                  iperiv
                                  ebseg
                           using  it001-bukrs changing error_log.
    endif. "x_kredi = 'X'
  endloop."t001.
  new-line. uline (128).
  sort ebseg by bukrs  gjahr belnr buzei.
  data lastbuzei like bseg-buzei.
  data: savejahr like bseg-gjahr.
  describe table ebseg lines sy-tfill.
  if sy-tfill > 0.
    format color col_total.
    write:/ sy-vline no-gap,
          'Errors Reconciliation Indexes vs BSEG in Document Order',
          128 sy-vline no-gap.
    format color off.
  endif.
  loop at ebseg.
      savejahr = ebseg-gjahr.
     at new belnr.
           clear lastbuzei.
           new-line. uline (128).
           format color col_heading.
           write:/ sy-vline no-gap,
               (5) ebseg-bukrs no-gap,
               (11) ebseg-belnr no-gap,
               (4) savejahr no-gap,
              128    sy-vline no-gap.
           format color off.
     endat.
     format color col_normal.
     format intensified off.
     write:/ sy-vline no-gap,
              (4) ebseg-buzei no-gap,
             (13) ebseg-sgtxt no-gap,
             (11) ebseg-hkont no-gap,
             (3) ebseg-umsks no-gap,
             (2) ebseg-umskz no-gap,
             (11) ebseg-augdt no-gap,
             (11) ebseg-augbl no-gap,
             (17) ebseg-zuonr no-gap,
             (3) ebseg-bschl no-gap,
             (17) ebseg-wrbtr no-gap,
             (17) ebseg-dmbtr no-gap,
             (17) ebseg-pswbt no-gap,
          128    sy-vline no-gap.
          format color off.
          format intensified on.
     if lastbuzei = ebseg-buzei.
        clear: ebseg-dmbtr, ebseg-dmbe2, ebseg-dmbe3, ebseg-wrbtr,
               ebseg-pswbt.
        modify ebseg.
     else.
        lastbuzei = ebseg-buzei.
     endif.
     at end of belnr.
        sum.
        format color col_normal.
        write:/ sy-vline no-gap,
                  (4) ebseg-buzei no-gap,
               77(17) ebseg-wrbtr no-gap,
                 (17) ebseg-dmbtr no-gap,
                 (17) ebseg-pswbt no-gap,
         128 sy-vline no-gap.
        format color off.
     endat.
  endloop.
  new-line.
  uline (128).

  data: head(120) type c.

  if repair = 'X'.
    head = 'Summary of Reconciliation Index vs Bseg (Repairmode)'.
  else.
    head = 'Summary of Reconciliation Index vs Bseg (Testmode)'.
  endif.

  write:/ '|' no-gap,
         (126) head color col_total no-gap,
      128 '|' no-gap.
  new-line.
  uline (128).
  write:/ '|' no-gap,
         (17) 'Table' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSIS' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSAS' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSID' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSAD' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSIK' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSAK' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSEG' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BKPF' color col_normal no-gap,
         sy-vline no-gap,
         (12) '' color col_normal no-gap,
      128 '|' no-gap.
  new-line.
  uline (128).
  write_prot_block_3 error 'Errors'.
  write_prot_block_3 check 'Read'.
  if repair = 'X' or x_delhd = 'X' or x_delind = 'X'.
    write_prot_block_3 delete 'Deleted'.
    write_prot_block_3 create 'Created'.
    write_prot_block_3 update 'Updated'.
    write_prot_block_3 modify 'Modified'.
  endif.
  new-line.
  uline (128).
  skip 2.

endform.
*&---------------------------------------------------------------------*
*&      Form  RFBLG_VS_BKPF
*&---------------------------------------------------------------------*
form rfblg_vs_bkpf.
*  perform write_the_legend3.
  data: d_rfblg like rfblg,
        d_stat,
        d_error_count type i,
        d_stmnt like string100,
        odd type i value 1.
* Anfang der Schleife
  perform initialize_progress.
  loop at it001.
  select bukrs belnr gjahr pagelg from rfblg
  into corresponding fields of d_rfblg
  where bukrs eq it001-bukrs
    and belnr in p_belnr
    and gjahr in p_gjahr
    and pageno = 0.
     perform execute_progress using d_error_count 'RFBLG'.
     bseg_written = false.
     clear d_stmnt.
     d_stat = 'Y'.
     perform find_header_from_rfblg using d_rfblg
                                 changing d_stat d_stmnt.

     perform check_rfblg using d_rfblg d_stat
                                changing d_stmnt.
     if bseg_written = true.
*      Fehlerhafter Beleg.
       if d_error_count = 0.
*        Listen berschrift hier ausgeben
         skip.
         new-line.
         uline (100).
         write:/ '|' no-gap,
                 (98) 'Find missing Header' color col_total,
                 100 '|'.
         new-line.
         uline (100).

         write:/ '|' no-gap,
                 (20) 'Cpcd DocumentNo Year'  color col_heading no-gap,
                 '|' no-gap,
                 (77) 'Statements/Errors'  color col_heading no-gap,
                 100 '|'.
         new-line.
         uline (100).
       endif. " d_error_count.
       data d_head(100).

       concatenate d_rfblg-bukrs d_rfblg-belnr d_rfblg-gjahr
                                       into d_head separated by space.
       shift d_stmnt left by 2 places.
       write:/ '|' no-gap,
              (20) d_head color col_key no-gap intensified = odd,
               '|' no-gap,
              (77) d_stmnt color col_normal no-gap intensified = odd,
              100 '|'.
       if odd = 0.
         odd = 1.
       else.
         odd = 0.
       endif.


       add 1 to  d_error_count.
     endif.
  endselect.  " <-- RFBLG
  endloop.  " <-- IT001
* Ende der Schleife
  if d_error_count = 0.
    new-line.
    uline (100).
    write:/ '|',
            'No errors in reconciliation Find missing Header',
            100 '|'.
  endif.

  new-line.
  uline (100).
  data: d_check_count type i.
  perform query_progress changing d_check_count.
  data: summ(98) type c.
  data: buf1(16) type c.
  data: buf2(16) type c.
  buf1 = d_error_count.
  buf2 = d_check_count.
  concatenate 'Summary:' buf1 'Errors' buf2 'Entries checked' into
              summ separated by space.
  write:/ '|' no-gap,
           summ color col_total no-gap,
      100 '|' no-gap.

  new-line.
  uline (100).
endform. " <-- RFBLG_VS_BKPF
* -------------------------------------------------------------------- *
*          Find missing bkpf_fast
* -------------------------------------------------------------------- *
form rfblg_vs_bkpf_fast.
  data: d_rfblg like rfblg,
        d_stat,
        d_error_count type i,
        d_error_count2 type i,
        d_stmnt like string100,
        odd type i value 1.
format color col_heading.
new-line. uline (36).
write:/ sy-vline, (32) 'Reconciliation Find missing BKPF', sy-vline.
write:/ sy-vline, 'BKRS BELNR      YEAR Message    ', sy-vline.
new-line. uline (36).
format color col_normal.

  perform initialize_progress.
* Anfang der Schleife
 select bkpf~bukrs
        rfblg~bukrs rfblg~gjahr  rfblg~belnr  rfblg~pagelg
 into (bkpf-bukrs,
       rfblg-bukrs, rfblg-gjahr, rfblg-belnr, rfblg-pagelg)
                  from rfblg " client specified
                  left outer join bkpf on
                                 rfblg~bukrs eq bkpf~bukrs and
                                 rfblg~belnr eq bkpf~belnr and
                                 rfblg~gjahr eq bkpf~gjahr
                               where
                                     rfblg~bukrs in p_bukrs
                                 and rfblg~belnr in p_belnr
                                 and rfblg~gjahr in p_gjahr
                                 and rfblg~pageno eq 0.

format intensified = odd.
if rfblg-pagelg = 10.
 add 1 to d_error_count2.
 write:/ sy-vline,
         rfblg-bukrs, rfblg-belnr, rfblg-gjahr, (11) 'RFBLG_INIT',
         sy-vline.
 if odd = 0.
   odd = 1.
 else.
   odd = 0.
 endif.
endif.
if bkpf-bukrs is initial.
 add 1 to d_error_count.
 write:/ sy-vline,
         rfblg-bukrs, rfblg-belnr, rfblg-gjahr, (11) 'NO_BKPF',
                                                sy-vline.
 if odd = 0.
   odd = 1.
 else.
   odd = 0.
 endif.
endif.
  if sy-batch is initial.
    perform execute_progress using d_error_count 'RFBLG'.
  endif.
endselect.
format intensified on.
if d_error_count2 = 0 and d_error_count = 0.
   write:/ sy-vline, (32) 'No Errors', sy-vline.
endif.
format color col_total.

new-line. uline (36).
write:/ sy-vline, 'RFBLGs checked:', sy-dbcnt, (4) ' ', sy-vline.
write:/ sy-vline, 'RFBLGs initial:', d_error_count2, (4) ' ', sy-vline.
write:/ sy-vline, 'BKPFs missing: ', d_error_count, (4) ' ', sy-vline.

new-line. uline (36).
format color off.
exit.



  loop at it001.
  select bukrs belnr gjahr pagelg from rfblg
  into corresponding fields of d_rfblg
  where bukrs eq it001-bukrs
    and belnr in p_belnr
    and gjahr in p_gjahr
    and pageno = 0.
     bseg_written = false.
     clear d_stmnt.
     d_stat = 'Y'.
     perform find_header_from_rfblg using d_rfblg
                                 changing d_stat d_stmnt.

     perform check_rfblg using d_rfblg d_stat
                                changing d_stmnt.
     if bseg_written = true.
*      Fehlerhafter Beleg.
       if d_error_count = 0.
*        Listen berschrift hier ausgeben
         skip.
         new-line.
         uline (100).
         write:/ '|' no-gap,
                 (98) 'Find missing Header' color col_total,
                 100 '|'.
         new-line.
         uline (100).

         write:/ '|' no-gap,
                 (20) 'Cpcd DocumentNo Year'  color col_heading no-gap,
                 '|' no-gap,
                 (77) 'Statements/Errors'  color col_heading no-gap,
                 100 '|'.
         new-line.
         uline (100).
       endif. " d_error_count.
       data d_head(100).

       concatenate d_rfblg-bukrs d_rfblg-belnr d_rfblg-gjahr
                                       into d_head separated by space.
       shift d_stmnt left by 2 places.
       write:/ '|' no-gap,
              (20) d_head color col_key no-gap intensified = odd,
               '|' no-gap,
              (77) d_stmnt color col_normal no-gap intensified = odd,
              100 '|'.
       if odd = 0.
         odd = 1.
       else.
         odd = 0.
       endif.


       add 1 to  d_error_count.
     endif.
  endselect.  " <-- RFBLG
  endloop.  " <-- IT001
* Ende der Schleife
  if d_error_count = 0.
    new-line.
    uline (100).
    write:/ '|',
            'No errors in reconciliation Find missing Header',
            100 '|'.
  endif.

  new-line.
  uline (100).
  data: d_check_count type i.
  perform query_progress changing d_check_count.
  data: summ(98) type c.
  data: buf1(16) type c.
  data: buf2(16) type c.
  buf1 = d_error_count.
  buf2 = d_check_count.
  concatenate 'Summary:' buf1 'Errors' buf2 'Entries checked' into
              summ separated by space.
  write:/ '|' no-gap,
           summ color col_total no-gap,
      100 '|' no-gap.

  new-line.
  uline (100).
endform. " <-- RFBLG_VS_BKPF

*&---------------------------------------------------------------------*
*&                Find Header from RFBLG
*&                Reconciliation RFBLG -> BKPF
*&---------------------------------------------------------------------*
form find_header_from_rfblg
     using    p_rfblg like rfblg
     changing p_stat  like bkpf-bstat
              p_stmnt like string100.

  select single bstat into p_stat from bkpf
  where bukrs = p_rfblg-bukrs
    and belnr = p_rfblg-belnr
    and gjahr = p_rfblg-gjahr.
    if sy-subrc <> 0.
*     Es gibt keinen Kopf zur RFBLG
      perform write_error_heade using 'No_BKPF' changing p_stmnt.
    endif.

endform. " <-- find_header_from_RFBLG
*&---------------------------------------------------------------------*
*&              Check  RFBLG-PAGELG ...
*&            Reconciliation RFBLG -> BKPF
*&---------------------------------------------------------------------*

form check_rfblg using p_rfblg like rfblg p_bstat like bkpf-bstat
                 changing p_stmnt like string100.

  check p_rfblg-pagelg = 10.
* initialer Cluster gefunden
  perform write_error_heade using 'RFBLG_Initial' changing p_stmnt.

endform.

*&---------------------------------------------------------------------*
*&              Check  BSEG ...
*&            Reconciliation RFBLG -> BKPF
*&---------------------------------------------------------------------*
form check_bseg_from_rfblg
     using p_rfblg like rfblg p_bstat like bkpf-bstat
     changing p_stmnt like string100.

  data: d_currency type ty_currency.
  data: d_bkpf like bkpf.
  check p_rfblg-pagelg > 10.
* p_bstat = space normaler Beleg und Kopf vorhanden, dann kann auch
* Saldo NULL gepr ft werden.
  if p_bstat is initial or p_bstat = 'Y'.
      select * from  bseg where bukrs = p_rfblg-bukrs
                            and belnr = p_rfblg-belnr
                            and gjahr = p_rfblg-gjahr.
        perform waehrungsbetraege_summieren
                             using bseg changing d_currency.
      endselect.
      if sy-subrc = 0.
        move-corresponding p_rfblg to d_bkpf.
        d_bkpf-bstat = p_bstat.
*        perform zero_balance_check using d_bkpf d_currency 'RFBLG'
*                                   changing p_stmnt.
      endif.
  else.
*     p_bstat ist nicht space: entweder kein Kopf (p_bstat = 'Y') oder
*     nicht 'Y' und nicht space.
*     Nur Select Single, da keine Saldo 0 Pr fung, ist schneller
      select single * from  bseg
               where  bukrs  = p_rfblg-bukrs
               and    belnr  = p_rfblg-belnr
               and    gjahr  = p_rfblg-gjahr.
  endif.
  if sy-subrc <> 0.
*   Es wurde keine BSEG im vorhandenen Cluster gefunden
    perform write_error_heade using 'No_BSEG' changing p_stmnt.
  endif.
endform.

* -------------------------------------------------------------------- *
*        Hauptform zum  berpr fen von Ausgleichsvorg ngen
* -------------------------------------------------------------------- *
form clearing_check.
  data: error_log type ty_error_log,
        error_f190 type ty_err_f190 occurs 0 with header line.
  perform initialize_progress.

  loop at it001.
    t001 = it001.
    clear error_f190.
    refresh error_f190.
    if x_sako = 'X'.
      perform clearing_check_sako tables error_f190
                                  using t001 changing error_log.
    endif.
    if x_debi = 'X'.
      perform clearing_check_debi using t001-bukrs changing error_log.
    endif.
    if x_kredi = 'X'.
      perform clearing_check_kredi using t001-bukrs changing error_log.
    endif.
    perform konto_fehler_ausgeben tables error_f190.
  endloop.

  if not error_log is initial.
    new-line.
    uline (123).
    write:/ '|' no-gap,
         (121) 'Summary of Clearing Check' color col_total no-gap,
         123 '|' no-gap.
    new-line.
    uline (123).
    write:/ '|' no-gap,
         (17) 'Table' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSAS' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSAD' color col_normal no-gap,
         sy-vline no-gap,
         (11) 'BSAK' color col_normal no-gap,
         sy-vline no-gap,
         (67) '' color col_normal no-gap,
      123 '|' no-gap.
    new-line.
    uline (123).
    write_prot_block_2 error 'Errors found'.
    write_prot_block_2 clear 'Clearings checked'.
    write_prot_block_2 check 'Indexes read'.
    new-line.
    uline (123).
  endif.
endform.

* -------------------------------------------------------------------- *
*                        Nachlesen der Bseg
* -------------------------------------------------------------------- *
form get_psw changing p_wa type ty_clear2.
  select single * from bseg where bukrs = p_wa-bukrs
  and belnr = p_wa-belnr
  and gjahr = p_wa-gjahr
  and buzei = p_wa-buzei.

   if sy-subrc  = 0.
     p_wa-pswsl = bseg-pswsl.
     p_wa-pswbt = bseg-pswbt.
   endif.
endform.

* -------------------------------------------------------------------- *
*                        Cursor auf BSAS
* -------------------------------------------------------------------- *
form get_cursor_sako changing p_cursor type cursor.
  open cursor p_cursor for select *
       from bsas
       where bukrs = skb1-bukrs
       and hkont = skb1-saknr
     and augdt in p_augdt
     and augbl in p_augbl.
endform.

* -------------------------------------------------------------------- *
*                        Cursor auf BSAD
* -------------------------------------------------------------------- *
form get_cursor_debi changing p_cursor type cursor.
  open cursor p_cursor for select *
       from bsad
       where bukrs = knb1-bukrs
       and kunnr = knb1-kunnr
     and umsks in p_umsks
     and umskz in p_umskz
     and augdt in p_augdt
     and augbl in p_augbl.
endform.

* -------------------------------------------------------------------- *
*                        Cursor auf BSAK
* -------------------------------------------------------------------- *
form get_cursor_kredi changing p_cursor type cursor.
  open cursor p_cursor for select *
       from bsak
       where bukrs = lfb1-bukrs
       and lifnr = lfb1-lifnr
     and augdt in p_augdt
     and augbl in p_augbl.
endform.

* -------------------------------------------------------------------- *
*           Makro zum selektieren der Ausgleichsvorg nge
*            f.   berpr fen von Ausgleichsvorg ngen
* -------------------------------------------------------------------- *
define index_loop.
* &1 = BSAS BSAD BSAK
* &2 = HKONT KUNNR LIFNR
* &3 = SKB1 KNB1 LFB1.
* &4 = SAKNR KUNNR LIFNR
* &5 = P_SAKO P_DEBI P_KREDI
* &6 = String 'G/L Account' 'Customer' 'Vendor'
* &7 = UMSKS oder gsber
* &8 = UMSKZ oder gsber
  data: d_wa type ty_clear2,
        account_type like bseg-zuonr,
        d_cursor type cursor.

*  ber Stammsatz gehen und dar ber loopen
  clear skb1.
  account_type = &5.

  select * from &3 where bukrs = p_buk and &4 in p_&2.
   if '&3' = 'SKB1'.
*    nur op-verwaltete Sachkonten pr fen
     if not skb1 is initial.
        case skb1-mitkz.
        when ' '.
          check skb1-xopvw = 'X'.
          account_type = 'G/L Account'.
        when 'A'.
          check skb1-xkres = 'X'.
          account_type = 'Rec.Acct(A)'.
        when 'D'.
          check skb1-xkres = 'X'.
          account_type = 'Rec.Acct(D)'.
        when 'K'.
          check skb1-xkres = 'X'.
          account_type = 'Rec.Acct(K)'.
        endcase.
     endif.
   endif.
     refresh t_clear.
     clear t_clear.
     refresh t_clear2.
     clear t_clear2.

  if '&3' = 'SKB1'.
    perform get_cursor_sako changing d_cursor.
  elseif '&3' = 'KNB1'.
    perform get_cursor_debi changing d_cursor.
  else.
    perform get_cursor_kredi changing d_cursor.
  endif.
  clear d_wa.
  do.
        fetch next cursor d_cursor into &1.
        if sy-subrc <> 0.
          close cursor d_cursor.
          exit.
        endif.
        move-corresponding &1 to d_wa.
        d_wa-ebseg = 0.
        d_wa-bukrs = &3-bukrs.
        d_wa-&2 = &3-&4.
        d_wa-konto = &3-&4.
        if &1-augbl = 'ALE-extern'.
*           write :/ 'Clearing of ALE-Sender'.
           continue.
        endif.
        check d_wa-bstat is initial.
        clear d_wa-arcnt.
        if d_wa-xarch = 'X'.
          d_wa-arcnt = 1.
          clear d_wa-xarch.
        endif.
        d_wa-koart = '&1'.
        if d_wa-pswsl is initial or d_wa-pswbt is initial.
            perform get_psw changing d_wa.
        endif. " <-- nachlesen Bseg
        if d_wa-shkzg = 'H'.
          d_wa-dmbtr = - d_wa-dmbtr.
          d_wa-dmbe2 = - d_wa-dmbe2.
          d_wa-dmbe3 = - d_wa-dmbe3.
          d_wa-pswbt = - d_wa-pswbt.
        endif.

*        check not d_wa-pswsl is initial.
        add 1 to p_error_log-&1-check.
        check d_wa-pswsl in p_pswsl.
        check d_wa-gsber in p_gsber.
        if c_bseg = 'X'.
           index_bseg_vergleich &1.
        endif.

        move-corresponding d_wa to t_clear.
        collect t_clear.
*        collect_t_clear d_wa &2.
        perform execute_progress using p_error_log-&1-error '&1'.
  enddo. " <-- Indextabellen
     perform t_clear_loop
             tables t_clear
                    t_clear2
             using account_type
             changing p_error_log-&1-error  p_error_log-&1-clear.
  endselect. " <-- Stammsatztabellen



end-of-definition.

* -------------------------------------------------------------------- *
*      Hilfsmakro zum selektieren der Bseg beim Ausgleichspr fen       *
* -------------------------------------------------------------------- *
define index_bseg_vergleich.
* &1: BSAS BSAD BSAK
  if &1-xarch is initial.
  select single * from  bseg
       where  bukrs  = &1-bukrs
       and    belnr  = &1-belnr
       and    gjahr  = &1-gjahr
       and    buzei  = &1-buzei.
    if sy-subrc = 0.
       if bseg-augbl <> &1-augbl or bseg-augdt <> &1-augdt.
          move-corresponding d_wa to t_clear2-ikey.
          move-corresponding &1 to t_clear2-index.
          move-corresponding bseg to t_clear2-ibseg.
          append t_clear2.
          d_wa-ebseg = 1.
       endif.
    endif.
  endif.
end-of-definition.
* -------------------------------------------------------------------- *
*      1. Unterform zum  berpr fen von SAKO Ausgleichsvorg ngen
* -------------------------------------------------------------------- *
form clearing_check_sako tables error_f190 structure no_err_f190
     using pt001 like t001
     changing p_error_log type ty_error_log.

  data: t_clear type ty_clear occurs 0 with header line,
        t_clear2 type ty_clear3 occurs 0 with header line,
        p_buk like bseg-bukrs.
  p_buk = pt001-bukrs.
  index_loop bsas hkont skb1 saknr 'G/L Accnt'.
endform.

* -------------------------------------------------------------------- *
*      1. Unterform zum  berpr fen von DEBI Ausgleichsvorg ngen
* -------------------------------------------------------------------- *
form clearing_check_debi
     using p_buk like bseg-bukrs
     changing p_error_log type ty_error_log.
  data: t_clear type ty_clear occurs 0 with header line,
        t_clear2 type ty_clear3 occurs 0 with header line.
  index_loop bsad kunnr knb1 kunnr 'Customer'.

endform.

* -------------------------------------------------------------------- *
*      1. Unterform zum  berpr fen von KREDI Ausgleichsvorg ngen
* -------------------------------------------------------------------- *
form clearing_check_kredi
     using p_buk like bseg-bukrs
     changing p_error_log type ty_error_log.
  data: t_clear type ty_clear occurs 0 with header line,
        t_clear2 type ty_clear3 occurs 0 with header line.
  index_loop bsak lifnr lfb1 lifnr 'Vendor'.

endform.

* -------------------------------------------------------------------- *
*             Auswerten/Ausgeben der T_Clear-Tabelle
* -------------------------------------------------------------------- *
form t_clear_loop
        tables p_clear structure no_ty_clear
               p_clear2 structure no_ty_clear3
        using p_account_type like bseg-zuonr
        changing p_error type i p_ok type i.
data: delta type i,
      w123 type i value 123,
      w80 type i value 80,
      w47 type i value 47,
      odd type i,
      col type i value 5,
      tabl like bseg-bukrs value 'BSAS'.
* Wird am Ende eines Kontos aufgerufen
data error type i.
data account_written type i.

   if p_account_type = 'Vendor'.
     col = 6.
     tabl = 'BSAK'.
   elseif p_account_type = 'Customer'.
     col = 7.
     tabl = 'BSAD'.
   else.
     col = 4.
   endif.
*  sort p_clear by augdt augbl gsber pswsl.
  loop at p_clear.

  if p_clear-dmbtr <> 0
  or p_clear-dmbe2 <> 0
  or p_clear-dmbe3 <> 0
  or p_clear-pswbt <> 0
  or p_clear-ebseg >  0.
    add 1 to p_error.
    if account_written = false.
      new-line.
      uline at (w123).
      write:/ sy-vline no-gap,
             (12) p_account_type color col_heading no-gap,
             (11) p_clear-konto color col_heading no-gap,
             (13) 'Company code' color col_heading no-gap,
             (5) p_clear-bukrs color col_heading no-gap,
         at (w80) 'Check Clearings' color col_heading no-gap
                                             right-justified,
           sy-vline no-gap.
    new-line.
    write:  sy-vline no-gap.
    write: (10) 'HKONT' color col_heading no-gap,
            ' ' color col_heading no-gap.
    write: (4) 'GSBE' color col_heading no-gap.
    write: ' ' color col_heading no-gap,
           (1) 'S' color col_heading no-gap,
             ' ' color col_heading no-gap,
             (1)  'Z' color col_heading no-gap.
    write:  ' ' color col_heading no-gap,
             (10) 'AUGDT' color col_heading no-gap,
             ' ' color col_heading no-gap,
             (10) 'AUGBL' color col_heading no-gap,
             ' ' color col_heading no-gap,
             (5)  'PSWSL' color col_heading no-gap,
             sy-vline no-gap,
             (16) 'DMBTR' color col_heading
                      right-justified no-gap,
             ' ' color col_heading no-gap,
             (16) 'DMBE2' color col_heading
                      right-justified no-gap,
             ' ' color col_heading no-gap,
             (16) 'DMBE3' color col_heading
                      right-justified no-gap,
             ' ' color col_heading no-gap,
             (16) 'PSWBT' color col_heading
                      right-justified no-gap,
             ' ' color col_heading no-gap,
             (5) 'XARCH' color col_heading
                      right-justified no-gap,
             sy-vline no-gap.

      account_written = true.
    endif.
    if protoc = 'X' or protox = 'X'.
    new-line.
    if odd = 0.
      odd = 1.
    else.
      odd = 0.
    endif.
    new-line.
    write: sy-vline no-gap.
    write: 2 p_clear-hkont color col_key intensified = odd no-gap,
          ' ' color col_key intensified = odd no-gap.
    write: p_clear-gsber color col_key intensified = odd no-gap.
    write:   ' ' color col_key intensified = odd no-gap,
             p_clear-umsks color col_key intensified = odd no-gap,
             ' ' color col_key intensified = odd no-gap,
             p_clear-umskz color col_key intensified = odd no-gap.
    write:   ' ' color col_key intensified = odd no-gap,
             p_clear-augdt color col_key intensified = odd no-gap,
             ' ' color col_key intensified = odd no-gap,
             p_clear-augbl color col_key intensified = odd no-gap,
             ' ' color col_key intensified = odd no-gap,
             p_clear-pswsl color col_key intensified = odd no-gap,
             sy-vline no-gap,
         (16) p_clear-dmbtr color col_normal intensified = odd no-gap,
             ' ' color col_normal intensified = odd no-gap,
         (16) p_clear-dmbe2 color col_normal intensified = odd no-gap,
             ' ' color col_normal intensified = odd no-gap,
         (16) p_clear-dmbe3 color col_normal intensified = odd no-gap,
             ' ' color col_normal intensified = odd no-gap,
         (16) p_clear-pswbt color col_normal intensified = odd no-gap,
             ' ' color col_normal intensified = odd no-gap,
        (5)  p_clear-arcnt color col_normal intensified = odd no-gap.
    write: '|'.
    if not sy-batch = 'X'.
       move-corresponding p_clear to h_clear.
       hide h_clear.
    endif. "<-- sy-batch
    if c_bseg = 'X' and p_clear-ebseg > 0.
       loop at p_clear2 where       ikey-hkont = p_clear-hkont
                          and       ikey-umsks = p_clear-umsks
                          and       ikey-umskz = p_clear-umskz
                          and       ikey-augdt = p_clear-augdt
                          and       ikey-augbl = p_clear-augbl
                          and       ikey-gsber = p_clear-gsber
                          and       ikey-pswsl = p_clear-pswsl.

            format color col_normal on.
            format intensified on.
            write:/ sy-vline no-gap,
           (11)   p_clear2-index-belnr no-gap,
           (5)    p_clear2-index-gjahr no-gap,
           (4)    p_clear2-index-buzei no-gap.
            write 49 sy-vline no-gap.
            write: (73)  ' ' no-gap,
                  sy-vline no-gap.
           format intensified off.
           write:/ sy-vline no-gap.
           write:   (10) ' '.
           write:  p_clear2-index-gsber.
           write: p_clear2-index-umsks,
                  p_clear2-index-umskz.
           write: p_clear2-index-augdt,
                  p_clear2-index-augbl,
             (5)  p_clear2-index-pswsl no-gap,
                  sy-vline no-gap,
             (16) p_clear2-index-dmbtr,
             (16) p_clear2-index-dmbe2,
             (16) p_clear2-index-dmbe3,
             (16) p_clear2-index-pswbt,
             (4)  tabl,
                  sy-vline.


          write:/ sy-vline no-gap.
          write: (10) ' '.
          write: p_clear2-ibseg-gsber.
          write:  p_clear2-ibseg-umsks,
                  p_clear2-ibseg-umskz.
          write:  p_clear2-ibseg-augdt,
                  p_clear2-ibseg-augbl,
             (5)  p_clear2-ibseg-pswsl no-gap,
                  sy-vline no-gap,
             (16) p_clear2-ibseg-dmbtr,
             (16) p_clear2-ibseg-dmbe2,
             (16) p_clear2-ibseg-dmbe3,
             (16) p_clear2-ibseg-pswbt,
             (4) 'BSEG',
                  sy-vline.
         format intensified off.
         format color off.
        if repair = 'X' and p_clear-dmbtr = 0.
        update bseg set augbl = p_clear-augbl
                        augdt = p_clear-augdt
                        augcp = p_clear-augdt
           where bukrs = p_clear2-ibseg-bukrs
             and belnr = p_clear2-ibseg-belnr
             and gjahr = p_clear2-ibseg-gjahr
             and buzei = p_clear2-ibseg-buzei
             and augbl = space
             and augdt = '00000000'
             and augcp = '00000000'.
          if sy-subrc <> 0.
            write:/ sy-vline,
               'Update failed',
            123 sy-vline.
          else.
            write:/ sy-vline,
               'Update successful',
            123 sy-vline.

          endif.
        endif.
       endloop.
    endif.
    endif. " <-- protoc = ...
    error = true.

  else.
    add 1 to p_ok.
  endif.

  if error = true.
  at end of konto.
    sum.

     write:/ '|' no-gap.
     data buf(30) type c.
     concatenate 'Sum' p_account_type p_clear-konto
                                          into buf separated by space.

     write: at (w47)
             buf color col_total intensified off no-gap,
             sy-vline no-gap,
        (16) p_clear-dmbtr color col_total intensified off no-gap,
             ' ' color col_total intensified off no-gap,
        (16) p_clear-dmbe2 color col_total intensified off no-gap,
             ' ' color col_total intensified off no-gap,
        (16) p_clear-dmbe3 color col_total intensified off no-gap,
             ' ' color col_total intensified off no-gap,
        (16) p_clear-pswbt color col_total intensified off no-gap,
             ' ' color col_total intensified off no-gap,
        (5)  p_clear-arcnt color col_total intensified off no-gap,
             sy-vline no-gap.
  endat. " <-- at end of Konto
  endif. " <-- Error = true,
  endloop.
refresh p_clear.
clear   p_clear.
refresh p_clear2.
clear   p_clear2.

endform.

* -------------------------------------------------------------------- *
*         Hilfsmakro f r Doppelclicks bei Ausgleichspr fung            *
* -------------------------------------------------------------------- *
define index_at_selection.
* Hidebereichstabelle f r Belgkeys l schen
if not sy-batch = 'X'.
  clear h_beln.
endif.
select * from &1 where bukrs = p_clear-bukrs
                     and &2 = p_clear-konto
                     and &3 = p_clear-&3
                     and &4 = p_clear-&4
                     and augdt = p_clear-augdt
                     and augbl = p_clear-augbl.
    check &1-gsber = p_clear-gsber.
    check &1-bstat is initial.
    if &1-pswsl is initial or &1-pswsl is initial.
       move-corresponding &1 to d_wa.
       perform get_psw changing d_wa.
       &1-pswsl = d_wa-pswsl.
       &1-pswbt = d_wa-pswbt.
    endif.

    check &1-pswsl = p_clear-pswsl.
    move-corresponding &1 to wa_clear.
    add 1 to index_count.
    if &1-shkzg = 'H'.
      wa_clear-dmbtr = - wa_clear-dmbtr.
      wa_clear-dmbe2 = - wa_clear-dmbe2.
      wa_clear-dmbe3 = - wa_clear-dmbe3.
      wa_clear-pswbt = - wa_clear-pswbt.
    endif.

*   Intensified 'off' oder 'on'.
    if odd = 0.
       odd = 1.
    else.
       odd = 0.
    endif.
    write:/0 '|'.
    write:4  &1-bukrs color col_normal,
             &1-belnr color col_normal,
             &1-gjahr color col_normal,
             &1-buzei color col_normal,
             &1-shkzg color col_normal intensified = odd,
        (16) wa_clear-dmbtr color col_normal intensified = odd,
        (16) wa_clear-dmbe2 color col_normal intensified = odd,
        (16) wa_clear-dmbe3 color col_normal intensified = odd,
        (16) wa_clear-pswbt color col_normal intensified = odd.
    write:100 '|'.
    if not sy-batch = 'X'.
*     Hidebereichstabelle f r Belegkeys f llen
      move-corresponding &1 to h_beln.
*      append h_beln.
      hide h_beln.
    endif.
endselect.
  clear h_beln.
  new-line.
  uline (100).
  write:/0 '|'.
  write: 4(26) 'Balance:' color col_total right-justified,
         (16) p_clear-dmbtr color col_total intensified off,
         (16) p_clear-dmbe2 color col_total intensified off,
         (16) p_clear-dmbe3 color col_total intensified off,
         (16) p_clear-pswbt color col_total intensified off,
           100 '|'.
  write:/0 '|'.
  write: 4(17) index_count color col_total no-gap,
         (77) 'Indexes found' color col_total no-gap, 100 '|'.
end-of-definition.

* -------------------------------------------------------------------- *
*                     Klicks auf die Liste                             *
* -------------------------------------------------------------------- *
form get_at_selection
     using p_clear type ty_clear.
data: wa_clear type ty_clear,
      d_wa type ty_clear2,
      odd type i,
      index_count type i.
if p_clear-koart = 'BSAS'.
  index_at_selection bsas hkont augdt augdt.
endif.
if p_clear-koart = 'BSAD'.
  index_at_selection bsad kunnr umsks umskz.
endif.
if p_clear-koart = 'BSAK'.
  index_at_selection bsak lifnr umsks umskz.
endif.
endform.

* -------------------------------------------------------------------- *
*                 berschrift 1. Verzweigungsliste
* -------------------------------------------------------------------- *
form write_headerline_selection_1
     using h_clear type ty_clear.

      new-line.
      uline (100).
      write:/0 '|',
             4(14) 'SELECT * FROM' color col_heading no-gap,
             (81)  h_clear-koart color col_heading no-gap,
             100 '|'.
      if h_clear-koart = 'BSAS'.
        write:/0 '|',
               4 'WHERE HKONT =' color col_heading no-gap,
               (1) ' ' color col_heading no-gap,
               (81) h_clear-konto color col_heading no-gap,
               100 '|'.
      endif.
      if h_clear-koart = 'BSAD'.
        write:/0 '|',
               4 'WHERE KUNNR =' color col_heading no-gap,
              (1) ' ' color col_heading no-gap,
              (81) h_clear-konto color col_heading no-gap,
               100 '|'.
      endif.
      if h_clear-koart = 'BSAK'.
        write:/0 '|',
               4 'WHERE LIFNR =' color col_heading no-gap,
               (1) ' ' color col_heading no-gap,
               (81) h_clear-konto color col_heading no-gap,
               100 '|'.
      endif.
      if not h_clear-koart = 'BSAS'.
      write:/0 '|',
           4(13) 'AND UMSKS =' color col_heading no-gap right-justified,
           (1) ' ' color col_heading no-gap,
           (81) h_clear-umsks color col_heading no-gap,
             100 '|'.
      write:/0 '|',
           4(13) 'AND UMSKZ =' color col_heading no-gap right-justified,
           (1) ' ' color col_heading no-gap,
           (81) h_clear-umskz color col_heading no-gap,
             100 '|'.

      endif.
      write:/0 '|',
           4(13) 'AND AUGDT =' color col_heading no-gap right-justified,
           (1) ' ' color col_heading no-gap,
           (81) h_clear-augdt color col_heading no-gap,
             100 '|'.
      write:/0 '|',
           4(13) 'AND AUGBL =' color col_heading no-gap right-justified,
           (1) ' ' color col_heading no-gap,
           (81) h_clear-augbl color col_heading no-gap,
             100 '|'.
      write:/0 '|',
           4(13) 'AND GSBER =' color col_heading no-gap right-justified,
           (1) ' ' color col_heading no-gap,
           (81) h_clear-gsber color col_heading no-gap,
             100 '|'.
      write:/0 '|',
           4(13) 'AND PSWSL =' color col_heading no-gap right-justified,
           (1) ' ' color col_heading no-gap,
           (81) h_clear-pswsl color col_heading no-gap,
             100 '|'.
    new-line.
    uline (100).

    new-line.
    uline (100).
    new-line.
    write:/0 '|',
             4(29) 'Entries found in Index table'
                         color col_heading,
             33(65) h_clear-koart color col_heading no-gap,
             100 '|'.
    write:/0 '|'.

    write:4(5)   'BUKR' color col_heading intensified off no-gap,
             (11) 'BELNR' color col_heading intensified off no-gap,
             (5)  'JAHR' color col_heading intensified off no-gap,
             (4)  'BUZ' color col_heading intensified off no-gap,
             (2)  'H' color col_heading intensified off no-gap,
             (16) 'DMBTR' color col_heading
                      intensified off right-justified no-gap,
             (17) 'DMBE2' color col_heading
                      intensified off right-justified no-gap,
             (17) 'DMBE3' color col_heading
                      intensified off right-justified no-gap,
             (17) 'PSWBT' color col_heading
                      intensified off right-justified no-gap.
      write:100 '|'.
    new-line.
    uline (100).

endform.

* -------------------------------------------------------------------- *
*                   Auf die Hauptliste geklickt
* -------------------------------------------------------------------- *
form line_selection_1.
if not excute_tr is initial and sy-cucol > 2 and sy-cucol < 6.
  data: ret type i.
  if x_repvz is initial.
     message i000 with 'Repair Mode not set'.
     exit.
  endif.
  perform confirm_to_rep_vz changing ret.
  if ret = true.
    perform vz_korrigieren.
  endif.
  exit.
endif.
if not h_beln2 is initial.
    set parameter id 'BUK' field h_beln2-bukrs.
    set parameter id 'BLN' field h_beln2-belnr.
    set parameter id 'GJR' field h_beln2-gjahr.
    call transaction 'FB03' and skip first screen.
    exit.
endif.
if not h_clear is initial.
    perform write_headerline_selection_1
            using h_clear.

    perform get_at_selection
            using h_clear.

    new-line.
    uline (100).
    new-line.

endif.
endform.

* -------------------------------------------------------------------- *
*                Auf die 1. Verzweigungsliste geklickt
* -------------------------------------------------------------------- *
form line_selection_2.
  data strbuf(30).
  clear h_beln.
  read current line. " sy-LILLI index sy-LISTI.

  if not h_beln is initial.
    set parameter id 'BUK' field h_beln-bukrs.
    set parameter id 'BLN' field h_beln-belnr.
    set parameter id 'GJR' field h_beln-gjahr.
    call transaction 'FB03' and skip first screen.

  endif.
endform.

* -------------------------------------------------------------------- *
*                  Fortschrittsbalken initialisieren                   *
* -------------------------------------------------------------------- *
form initialize_progress.
  data: no_use type i,
        no_name.

  perform do_progress using 'X'
                      changing no_use no_name.
endform.

form execute_progress using p_error_count type i name.
  perform do_progress using ' '
                      changing p_error_count name.
endform.

* -------------------------------------------------------------------- *
*              Abfrage des aktuellen Fehlercounts                      *
* -------------------------------------------------------------------- *
form query_progress changing p_count type i.
  data: no_name.
  perform do_progress using 'A'
                      changing p_count no_name.
endform.

* -------------------------------------------------------------------- *
*            Formroutine zum Hochz hlen und ausgeben                   *
* -------------------------------------------------------------------- *
form do_progress using init_flag
                 changing p_error_count type i name.

statics hit100 type i.
statics hit1000 type i.
statics hitall type i.
data hitstring_count(7) type c.
data string_error(6) type c.
data status_sting(40) type c.
data per_cent type i.
if init_flag = 'A'.
  p_error_count = hitall.
  exit.
endif.
if init_flag = 'X'.
  hit100 = 0.
  hit1000 = 0.
  hitall = 0.
  exit.
endif.

     add 1 to hit100.
     add 1 to hit1000.
     add 1 to hitall.
     if hit100 = c_progress_small.
       hitstring_count = hitall.
       per_cent = hit1000 / 10.
       string_error = p_error_count.
       data name2(30).
       concatenate name ' Entries,' string_error into name2.
       concatenate hitstring_count
                   name2
                  'Errors'
                   into status_sting
                              separated by space.
       perform progress using status_sting per_cent.
       clear hit100.
     endif.
     if hit1000 = c_progress_large.
        clear hit1000.
     endif.

endform.

* -------------------------------------------------------------------- *
*                     Fortschrittsanzeige
* -------------------------------------------------------------------- *
form progress using text outperc.
  call function 'SAPGUI_PROGRESS_INDICATOR'
       exporting
            text       = text
            percentage = outperc.
endform.

* -------------------------------------------------------------------- *
*  Check Buchungsperiode-budat (BSEG->INDEX).
* -------------------------------------------------------------------- *
form periode_pruefen tables   errorbkpf structure no_ty_bsegerror
                              p_periv structure tmonat
                     changing p_error_log type ty_error_log.
* P_periv mu  pro buchungskreis gef llt werden !!  ber IT001.
  read table p_periv with key gjahr = bkpf-gjahr
                              monat = bkpf-monat binary search.
  if sy-subrc = 0.
    if bkpf-budat < p_periv-fiday or bkpf-budat > p_periv-laday.
      data p_bseg like bseg.
      add 1 to p_error_log-bkpf-error.
*      DATA ERROR_STR(100) VALUE 'INCON_MONAT_BUDAT'.
      move-corresponding bkpf to p_bseg.
      perform append_bseg_error tables errorbkpf
                   using p_bseg p_bseg 'BKPF' 'MONAT_BUDAT'.
    endif.
  endif.
endform.

* -------------------------------------------------------------------- *
*  Check Buchungsperiode-budat (INDEX->BSEG).
* -------------------------------------------------------------------- *
form periode_pruefen_2 tables p_periv structure tmonat
                        using p_budat like bkpf-budat
                              p_monat like bkpf-monat
                              p_gjahr like bkpf-gjahr
                              name    like bseg-bukrs
                     changing p_error_log type ty_error_log
                              error_line like string100
                              p_state.
* P_periv mu  pro buchungskreis gef llt werden !!  ber IT001.
  read table p_periv with key gjahr = p_gjahr
                              monat = p_monat binary search.
  if sy-subrc = 0.
    data: string like string100.
    if p_budat < p_periv-fiday or p_budat > p_periv-laday.
      concatenate  name '_BUDAT_MONAT' into string.
      append_error string.
      if name <> 'BKPF'.
         if p_state is initial. p_state = 'X'. endif.
      endif.
       add_error.
    endif.
  endif.
endform.

* -------------------------------------------------------------------- *
* F llen der internen Tabelle zum  berpr fen Budat / Monat /pro BUKRS
* -------------------------------------------------------------------- *
form fill_iperiv tables iperiv structure tmonat
                  using p_periv like t001-periv
                        p_bukrs like t001-bukrs.
refresh iperiv.
clear iperiv.
data: per like bkpf-monat,
      yea like bkpf-gjahr,
      yea_start like bkpf-gjahr,
      yea_end like bkpf-gjahr,
      mon_cnt like t009-anzbp.

if p_gjahr-low is initial.
call function 'GET_CURRENT_YEAR'
    exporting
         bukrs   = p_bukrs
         date    = sy-datum
    importing
         curry   = yea_end
         prevy   = yea_start
          .
if yea_end is initial or yea_start is initial.
 exit.
endif.
else.
yea_start = p_gjahr-low.
yea_end   = p_gjahr-low.
if not p_gjahr-high is initial.
*     es ist noch ein Bis-Jahr angegeben worden
      yea_end = p_gjahr-high.
endif.
endif.
*   Ist die Periodenversion schon schon in der internen Tabelle ?
*   Wenn ja dann raus ansonsten weiter
    select single anzbp anzsp from t009
                 into corresponding fields of t009
                              where periv = p_periv.
     if sy-subrc = 0.
       yea = yea_start.
       while yea <= yea_end.
*      solange der Yea-z hler kleiner oder gleich dem Letzten zu
*      f llenden Jahr ist: ausf hren, ansonsten raus
       per = 1.
       mon_cnt = t009-anzbp + t009-anzsp.
       while per <= mon_cnt.
*        solange der per-z hler kleiner oder gleich dem Letzten zu
*        f llenden Periode ist: ausf hren, ansonsten raus
         iperiv-monat = per.
         iperiv-gjahr = yea.
*         IPERIV-PERIV = t009-periv.
         if per in p_monat.
           append iperiv.
         endif.
         add 1 to per.
       endwhile.
       add 1 to yea.
       endwhile.
    endif.
* endselect.
* Anfangs- und End-tag der Perioden f llen
loop at iperiv.
  call function 'PERIOD_DAY_DETERMINE'
     exporting
          i_gjahr              = iperiv-gjahr
          i_monat              = iperiv-monat
          i_periv              = p_periv
     importing
          e_fday               = iperiv-fiday
          e_lday               = iperiv-laday
    exceptions
         error_period         = 1
         error_period_version = 2
         firstday_not_defined = 3
         period_not_defined   = 4
         year_invalid         = 5
         others               = 6.
  if sy-subrc = 0.
*    Wenn's klappt, dann  bernehmen
     modify iperiv.
  else.
*    anderenfalls l schen
     delete iperiv.
  endif.
endloop.

sort iperiv by gjahr monat.
endform.

* -------------------------------------------------------------------- *
*                       F llen der IT001
* -------------------------------------------------------------------- *
form fill_it001.
* Get Company code information
  clear it001.
  refresh it001.
  select * from  t001 into table it001 where bukrs in p_bukrs.
* Get posting key information
  clear itbsl.
  refresh itbsl.
  select * from tbsl into table itbsl order by primary key.
endform.
* -------------------------------------------------------------------- *
*                Check Authority for CC in use
* -------------------------------------------------------------------- *
form check_authority_it001 changing ret type i.
data: return type i.
data: err type i.
loop at it001.
  perform bukrs_authority using it001 changing return.
  case return.
   when '0'.
     if err = 0.
       err = 1.
       new-line. uline (62).
       write:/ sy-vline no-gap,
'No Authority to display data of the following Company Codes ' no-gap,
       62 sy-vline no-gap.
       new-line. uline (62).
     endif.
     write:/ sy-vline no-gap,
               it001-bukrs no-gap,
              62 sy-vline no-gap.
     delete it001.
   when '3'. " Nur Anzeige

    if repair = 'X' or x_delind = 'X' or x_delhd = 'X' or x_repvz = 'X'.
     if err = 0.
       err = 1.
       new-line. uline (62).
       write:/ sy-vline no-gap,
   'No Authority to change data of the following Company Codes ' no-gap,
       62 sy-vline no-gap.
       new-line. uline (62).
     endif.

      write:/ sy-vline no-gap,
               it001-bukrs no-gap,
              62 sy-vline no-gap.
       delete it001.
    endif.
   endcase.
  endloop.
  if err = 1.
    new-line. uline (62).
  endif.
  describe table it001 lines sy-tfill.
  if sy-tfill = 0.
     ret = false.
  else.
    ret = true.
 endif.
endform.

* -------------------------------------------------------------------- *
*  f r F070: bestimmen des Datums 1. und letzter Tag des selektierten
*  Bereichs.
* -------------------------------------------------------------------- *
form get_min_max_day using    pt001 like t001
                     changing minday like bkpf-budat
                              maxday like bkpf-budat.

  data: min like bkpf-monat value '01',
        max like bkpf-monat value '16',
        miny like bkpf-gjahr value '1900',
        maxy like bkpf-gjahr value '3000',
        maxlast like bkpf-monat value '16'.

  select single * from t009 where periv = pt001-periv.
  if sy-subrc <> 0.
    format color col_positive.
    new-line. uline (115).
    write:/ sy-vline no-gap,
            'Company Code' no-gap,
            ' ' no-gap,
             pt001-bukrs no-gap,
            ' ' no-gap,
          (95) pt001-butxt no-gap,
           115 sy-vline no-gap.
    format color col_negative.
    write:/ sy-vline no-gap,
             'Fiscal Year Variant' no-gap,
            ' "' no-gap,
             pt001-periv no-gap,
            '" ' no-gap,
           (88) 'not found, Company Code not Checked' no-gap,
           115 sy-vline no-gap.

    new-line. uline (115).
    format color off.
    clear: minday,maxday.
    exit.
  else.
    maxlast = t009-anzbp + t009-anzsp.
  endif.
  max = maxlast.
  if not p_monat[] is initial.

    min = maxlast.
    max = '01'.
    loop at p_monat.
      if p_monat-low < min and not p_monat-low is initial.
          min = p_monat-low.
      endif.
      if p_monat-high < min and not p_monat-high is initial.
          min = p_monat-high.
      endif.
      if p_monat-low > max and not p_monat-low is initial.
          max = p_monat-low.
      endif.
      if p_monat-high > max and not p_monat-high is initial.
          max = p_monat-high.
      endif.
    endloop.
  endif.
  if not p_gjahr[] is initial.
    miny = '9999'.
    maxy = '0001'.
    loop at p_gjahr.
      if p_gjahr-low < miny and not p_gjahr-low is initial.
          miny = p_gjahr-low.
      endif.
      if p_gjahr-high < miny and not p_gjahr-high is initial.
          miny = p_gjahr-high.
      endif.
      if p_gjahr-low > maxy and not p_gjahr-low is initial.
          maxy = p_gjahr-low.
      endif.
      if p_gjahr-high > maxy and not p_gjahr-high is initial.
          maxy = p_gjahr-high.
      endif.
    endloop.
  endif.
  call function 'PERIOD_DAY_DETERMINE'
     exporting
          i_gjahr              = miny
          i_monat              = min
          i_periv              = pt001-periv
     importing
          e_fday               = minday
*          E_LDAY               = mayday
    exceptions
         error_period         = 1
         error_period_version = 2
         firstday_not_defined = 3
         period_not_defined   = 4
         year_invalid         = 5
         others               = 6.
  if sy-subrc <> 0.
    format color col_positive.
    new-line. uline (115).
    write:/ sy-vline no-gap,
            'Company Code' no-gap,
            ' ' no-gap,
             pt001-bukrs no-gap,
            ' ' no-gap,
          (95) pt001-butxt no-gap,
           115 sy-vline no-gap.
    format color col_negative.
    write:/ sy-vline no-gap,
           (15) 'Period Version' no-gap,
            (3)  pt001-periv no-gap,
            (5) 'Year' no-gap,
            (5)  miny no-gap,
           (20) 'First Day of Period' no-gap,
            (3)  min no-gap,
           (62) 'could not be determined' no-gap,
           115 sy-vline no-gap.
    new-line. uline (115).
    format color off.
    clear: minday,maxday.
    exit.
  endif.
  call function 'PERIOD_DAY_DETERMINE'
     exporting
          i_gjahr              = maxy
          i_monat              = max
          i_periv              = pt001-periv
     importing
*          E_FDAY               = minday
          e_lday               = maxday
    exceptions
         error_period         = 1
         error_period_version = 2
         firstday_not_defined = 3
         period_not_defined   = 4
         year_invalid         = 5
         others               = 6.
  if sy-subrc <> 0.
    format color col_positive.
    new-line. uline (115).
    write:/ sy-vline no-gap,
            'Company Code' no-gap,
            ' ' no-gap,
             pt001-bukrs no-gap,
            ' ' no-gap,
          (95) pt001-butxt no-gap,
           115 sy-vline no-gap.
    format color col_negative.
    write:/ sy-vline no-gap,
           (15) 'Period Version' no-gap,
            (3)  pt001-periv no-gap,
            (5) 'Year' no-gap,
            (5)  maxy no-gap,
           (19) 'Last Day of Period' no-gap,
            (3)  max no-gap,
           (63) 'could not be determined' no-gap,
           115 sy-vline no-gap.

    new-line. uline (115).
    format color off.
    clear: minday,maxday.
    exit.

  endif.



endform.
************************************************************************
* -------------------------------------------------------------------- *
*                   Mainform: OPs at date
* -------------------------------------------------------------------- *
************************************************************************
form offene_posten.
if not sy-batch = 'X' and p_gjahr is initial.

call function 'POPUP_TO_DISPLAY_TEXT'
     exporting
         titel        = 'No Fiscal Year given'
         textline1    =
                      'Please enter one fical year'.
endif.

perform initialize_progress.
check x_sako = 'X' or x_debi = 'X' or x_kredi = 'X'.
check not p_gjahr is initial.
skip.
  new-line. uline (115).
  format color col_heading.
  write:/ sy-vline,
          'Sum of Open Items to Account Balance',
    115 sy-vline.
  new-line. uline (115).
  format color off.

if not p_lifnr is initial and x_kredi = 'X'.
     new-line. uline (115).
     write:/ sy-vline,
             '"Sum of Vendors Open Items to Balance',
             'of Rec. Account" can only be checked for all Vendors',
          115 sy-vline.
     new-line. uline (115).
endif.
if not p_kunnr is initial and x_debi = 'X'.
     if p_lifnr is initial or x_kredi is initial.
       new-line. uline (115).
     endif.
     write:/ sy-vline,
             '"Sum of Customers Open Items to Balance',
             'of Rec. Account" can only be checked for all Customers',
          115 sy-vline.
     new-line. uline (115).
endif.


loop at it001.
   perform offene_posten_bukrs using it001.
endloop.
if sy-subrc <> 0.
  new-line. uline (115).
  write:/ sy-vline,
          'Reconciliation Open Items to Balance:',
          'No Company Codes checked',
      115  sy-vline.
  new-line. uline (115).
  exit.
endif.


endform.
* -------------------------------------------------------------------- *
*         Sum of Open items for a specific CC
* -------------------------------------------------------------------- *
form offene_posten_bukrs using pit001 like t001.
  data: minday like bkpf-budat,
        maxday like bkpf-budat,
        curtab type ty_curtab occurs 2 with header line,
        iskb1 type ty_skb1 occurs 10 with header line,
        iknb1 type ty_knb1 occurs 10 with header line,
        ilfb1 type ty_lfb1 occurs 10 with header line,

        eskb1 like skb1 occurs 0 with header line,
        messagestring(60) type c.

  perform get_min_max_day using pit001 changing minday maxday.
  if minday is initial.
    exit.
  endif.
* **************************************
* Read account master data
* **************************************
  perform stammsaetze_lesen_oi tables iskb1
                                   iknb1
                                   ilfb1
                             using pit001.

* **************************************
* Get the required ledgers
* **************************************
  perform ledger_lesen tables curtab using pit001.
* **************************************
*  skip.
  new-line. uline (115).
  format color col_heading.
  write:/ sy-vline no-gap,
          'Company Code ' no-gap,
          pit001-bukrs no-gap,
          ' Sum of Open Items before date ' no-gap,
      (52) minday no-gap,
    115 sy-vline no-gap.
  perform list_ledgers tables curtab.
  new-line. uline (115).
  format color off.


* **************************************
* Perform the comparisons
* **************************************
  if x_sako = 'X'.
*   ************************************
*   Compare G/L items to balance G/L
*   ************************************
    perform op_at_date_sako tables curtab iskb1 eskb1
                             using pit001 minday.
  endif.
  if x_debi = 'X'.
*   ****************************************************
*   Compare Customers items to Customer and rec. balance
*   ****************************************************
    perform op_at_date_debi
                       tables curtab iskb1 iknb1 ilfb1 eskb1
                        using pit001 minday.
  endif.
  if x_kredi = 'X'.
*   ****************************************************
*   Compare Vendors items to Vendor and rec. balance
*   ****************************************************
    perform op_at_date_kredi
                        tables curtab iskb1 ilfb1 iknb1 eskb1
                         using pit001 minday.
  endif.
* *****************************************
* Write not exsiting account Master data. *
* *****************************************
describe table eskb1 lines sy-tfill.
if sy-tfill > 0.
  sort eskb1 by mitkz saknr xkres.
  format color col_negative.
  new-line. uline (102).
  write :/ sy-vline no-gap,
           'Critical Accounts in Company Code ' no-gap,
           pit001-bukrs no-gap,
       102  sy-vline no-gap.
  new-line. uline (102).
  format color col_normal.
  loop at eskb1.
  if eskb1-mitkz = 'S'.
*  G/L accounts
   if eskb1-xkres = 'X'.
     messagestring = 'BSID-/BSAD-HKONT without Master Data'.
   elseif eskb1-xkres = 'Y'.
     messagestring = 'BSIK-/BSAK-HKONT without Master Data'.
   elseif eskb1-xkres = 'Z'.
     messagestring = 'BSIS-/BSAS-HKONT without Master Data'.
   elseif eskb1-xkres = 'A'.
    messagestring = 'BSIS-/BSAS-Entries without SKB1-XKRES'.
   elseif eskb1-xkres = 'L'.
    messagestring = 'BSIS-/BSAS-Entries with ALE-Extern'.
   elseif eskb1-xkres = 'M'.
    messagestring = 'Account managemant external, SKB1-WMETH = X'.
   else.
    messagestring = 'GLT0 without Master Data'.
   endif.
   endif.
  if eskb1-mitkz = 'K'.
*  Vendors
   if eskb1-xkres = 'X'.
     messagestring = 'BSIK-/BSAK-LIFNR without Master Data'.
   elseif eskb1-xkres = 'L'.
    messagestring = 'BSIK-/BSAK-Entries with ALE-Extern'.
   elseif eskb1-xkres is initial.
    messagestring = 'LFC* without Master Data'.
   endif.
   endif.
  if eskb1-mitkz = 'D'.
*  Cusromers
   if eskb1-xkres = 'X'.
     messagestring = 'BSID-/BSAD-KUNNR without Master Data'.
   elseif eskb1-xkres = 'L'.
    messagestring = 'BSID-/BSAD-Entries with ALE-Extern'.
   elseif eskb1-xkres is initial.
     messagestring = 'KNC* without Master Data'.
   endif.
   endif.

   write:/ sy-vline no-gap,
           eskb1-mitkz no-gap,
*           sy-vline no-gap,
*           eskb1-bukrs no-gap,
           sy-vline no-gap,
           eskb1-saknr no-gap,
           sy-vline no-gap,
           messagestring,
       102 sy-vline no-gap.
   at end of saknr.
     new-line. uline (102).
   endat.
  endloop.
*  new-line. uline (102).
  format color off.
  refresh eskb1.
endif.

endform.


* -------------------------------------------------------------------- *
*   Ops at date sako
* -------------------------------------------------------------------- *
form op_at_date_sako tables curtab structure no_curtab
                            iskb1  structure no_skb1
                            eskb1  structure skb1

                      using pit001 like t001 minday like bkpf-budat.

data: sb1  type ty_trans occurs 100 with header line. " GLT0 for rec.
perform salden_berechnen_hb tables sb1 eskb1 curtab iskb1
                            using pit001 ''.

data: errors type i,
      wa_bsis type ty_bsxx,
      save_subrc like sy-subrc,
      augbl like bseg-augbl.
select hkont gsber shkzg pswsl augbl
       sum( pswbt ) sum( dmbtr ) sum( dmbe2 ) sum( dmbe3 )
into (wa_bsis-accnt, wa_bsis-gsber, wa_bsis-shkzg,
      wa_bsis-pswsl, augbl, wa_bsis-pswbt, wa_bsis-dmbtr,
      wa_bsis-dmbe2, wa_bsis-dmbe3)
from bsis where bukrs = pit001-bukrs
            and hkont in p_hkont
            and budat < minday
            and bstat = space
 group by hkont gsber pswsl shkzg augbl.
       if sy-batch is initial.
         perform execute_progress using errors 'BSIS'.
       endif.
  clear wa_bsis-iiale.
  if augbl = 'ALE-extern'.
     wa_bsis-iiale = 1.
  endif.
  perform sako_oi tables sb1 curtab using wa_bsis.
endselect.
save_subrc = sy-subrc.
select hkont gsber shkzg pswsl augbl
       sum( pswbt ) sum( dmbtr ) sum( dmbe2 ) sum( dmbe3 )
into (wa_bsis-accnt, wa_bsis-gsber, wa_bsis-shkzg,
      wa_bsis-pswsl, augbl, wa_bsis-pswbt, wa_bsis-dmbtr,
      wa_bsis-dmbe2, wa_bsis-dmbe3)
from bsas where bukrs = pit001-bukrs
            and hkont in p_hkont
            and augdt >= minday
            and budat < minday
            and bstat = space
 group by hkont gsber pswsl shkzg augbl.
       if sy-batch is initial.
         perform execute_progress using errors 'BSAS'.
       endif.
  clear wa_bsis-iiale.
  if augbl = 'ALE-extern'.
     wa_bsis-iiale = 1.
  endif.
  perform sako_oi tables sb1 curtab using wa_bsis.
endselect.
* ******************************************
* Was something read at all ? if not exit
* ******************************************
  if sy-subrc <> 0 and save_subrc <> 0.
    new-line. uline (115).
    write:/ sy-vline,
            'No entries for Company Code',
             pit001-bukrs,
             'in tables BSIS or BSAS for specified key',
        115  sy-vline.
    new-line. uline (115).
*    exit.
  endif.

  sort sb1 by accnt gsber pswsl.

  loop at sb1.
      at new accnt.
*       read the master
        clear iskb1.
        read table iskb1 with key saknr = sb1-accnt binary search.
      endat.
      if iskb1 is initial.
*          Master data's missing
           eskb1-bukrs = pit001-bukrs.
           eskb1-saknr = sb1-accnt.
           eskb1-mitkz = 'S'.
           eskb1-xkres = 'Z'.
           collect eskb1.
           delete sb1 where accnt = sb1-accnt.
           continue.
      endif.
      if iskb1-xkres <> 'X'.
*          index entry for an account without line item display
           eskb1-bukrs = pit001-bukrs.
           eskb1-saknr = sb1-accnt.
           eskb1-mitkz = 'S'.
           eskb1-xkres = 'A'.
           collect eskb1.
      endif.
      if iskb1-wmeth = 'X'.
           eskb1-bukrs = pit001-bukrs.
           eskb1-saknr = sb1-accnt.
           eskb1-mitkz = 'S'.
           eskb1-xkres = 'M'.
           collect eskb1.
           delete sb1 where accnt = sb1-accnt.
           continue.
      endif.
      if sb1-iiale > 0.
           eskb1-bukrs = pit001-bukrs.
           eskb1-saknr = sb1-accnt.
           eskb1-mitkz = 'S'.
           eskb1-xkres = 'L'.
           collect eskb1.
           delete sb1 where accnt = sb1-accnt.
           continue.
      endif.
      if p_oi = 'X'.
*       if p_oi = 'X' the user wants only accounts with OI-management
*       to be checked.
        if iskb1-mitkz is initial and iskb1-xopvw is initial.
*          condition for normal accnts
           delete sb1.
           continue.
        endif.
        if iskb1-mitkz ne space and iskb1-xkres is initial.
*          condition for rec. accnts.
           delete sb1.
           continue.
        endif.
      endif.
  endloop.

***********************************************************************
* Compare BSIS/BSAS OI to Balance of G/L accnts with line item display.
***********************************************************************
data: level type i value 1.
perform oi_to_balance tables sb1 iskb1 curtab
                       using pit001
                            'G/L Accnt'
                            'G/L open items to balance G/L accnt'
                   changing level.

endform.

* -------------------------------------------------------------------- *
*           Helper Macro to select BSID/AD, BSIK/AK                    *
* -------------------------------------------------------------------- *
define select_oi_i.
* Select BSID,BSIK
* &1 = KUNNR, LIFNR
* &2 = BSID,BSIK
* &3 = P_DEBI, P_KREDI

select &1 umskz gsber shkzg pswsl hkont augbl
       sum( pswbt ) sum( dmbtr ) sum( dmbe2 ) sum( dmbe3 )
into (wa_bsis-accnt, wa_bsis-umskz, wa_bsis-gsber, wa_bsis-shkzg,
      wa_bsis-pswsl, hkont, augbl, wa_bsis-pswbt, wa_bsis-dmbtr,
      wa_bsis-dmbe2, wa_bsis-dmbe3)
from &2 where bukrs = pit001-bukrs
            and &1 in p_&1
            and budat < minday
            and bstat = space
 group by &1 umskz pswsl gsber shkzg hkont augbl.
       if sy-batch is initial.
         perform execute_progress using errors '&2'.
       endif.

  clear: sb1, sb.
  sb-accnt = wa_bsis-accnt.
  sb-hkont = hkont.
  if ( ( not wa_bsis-umskz is initial ) and ( p_monat is initial ) )
  or wa_bsis-umskz is initial.
  sb-umskz = wa_bsis-umskz.
  if wa_bsis-shkzg = 'S'.
     sb-dmbtr = wa_bsis-dmbtr.
  else.
      sb-dmbtr = - wa_bsis-dmbtr.
  endif.
  if augbl = 'ALE-extern'.
      sb-iiale = 1.
  endif.

  collect sb.
  endif.
  if p_&1 is initial.
*   check sum of OI Vendor/Customers to OI of
*   rec. accnt can only be applied for all customers/Vendors
    wa_bsis-accnt = hkont.
    if augbl = 'ALE-extern'.
       wa_bsis-iiale = 1.
    endif.

    perform sako_oi tables sb1 curtab using wa_bsis.
  endif.
endselect.
end-of-definition.

define select_oi_a.
* Select BSAD,BSAK
* &1 = KUNNR, LIFNR
* &2 = BSAD,BSAK
* &3 = P_DEBI, P_KREDI

select &1 umskz gsber shkzg pswsl hkont augbl
       sum( pswbt ) sum( dmbtr ) sum( dmbe2 ) sum( dmbe3 )
into (wa_bsis-accnt, wa_bsis-umskz, wa_bsis-gsber, wa_bsis-shkzg,
      wa_bsis-pswsl, hkont, augbl, wa_bsis-pswbt, wa_bsis-dmbtr,
      wa_bsis-dmbe2, wa_bsis-dmbe3)
from &2 where bukrs = pit001-bukrs
            and &1 in p_&1
            and augdt >= minday
            and budat < minday
            and bstat = space
 group by &1 umskz pswsl gsber shkzg hkont augbl.
       if sy-batch is initial.
         perform execute_progress using errors '&2'.
       endif.

  clear: sb1, sb.
  sb-accnt = wa_bsis-accnt.
  sb-hkont = hkont.
  if ( ( not wa_bsis-umskz is initial ) and ( p_monat is initial ) )
  or wa_bsis-umskz is initial.
  sb-umskz = wa_bsis-umskz.
  if wa_bsis-shkzg = 'S'.
     sb-dmbtr = wa_bsis-dmbtr.
  else.
      sb-dmbtr = - wa_bsis-dmbtr.
  endif.
  if augbl = 'ALE-extern'.
      sb-iiale = 1.
  endif.
  collect sb.
  endif.
  if p_&1[] is initial.
*   check sum of OI Vendor/Customers to OI of
*   rec. accnt can only be applied for all customers/Vendors
  if augbl = 'ALE-extern'.
     wa_bsis-iiale = 1.
  endif.

    wa_bsis-accnt = hkont.
    perform sako_oi tables sb1 curtab using wa_bsis.
  endif.
endselect.
end-of-definition.

* -------------------------------------------------------------------- *
*   Ops at date debi
* -------------------------------------------------------------------- *

form op_at_date_debi tables curtab structure no_curtab
                            iskb1  structure no_skb1
                            iknb1  structure no_knb1
                            ilfb1  structure no_knb1
                            eskb1  structure skb1
                      using pit001 like t001 minday like bkpf-budat.

data: sb   type ty_ops occurs 100 with header line,
      sb1  type ty_trans occurs 100 with header line, " GLT0 for rec.
      hkont like bseg-hkont,
      save_subrc like sy-subrc,
      errors type i,
      wa_bsis type ty_bsxx,
      augbl like bseg-augbl.
* **************************************************
* Calculate the balances for the rec. accnts (GLT0).
* **************************************************
   perform salden_berechnen_hb tables sb1 eskb1 curtab iskb1
                                using pit001 'D'.
* *********************************************
* Do the selections on the BSIK and BSAK tables
* *********************************************
select_oi_i kunnr bsid.
save_subrc = sy-subrc.
select_oi_a kunnr bsad.
* ******************************************
* Was something read at all ? if not exit
* ******************************************
if sy-subrc <> 0 and save_subrc <> 0.
  new-line. uline (115).
  write:/ sy-vline,
          'No entries for Company Code',
           pit001-bukrs,
           'in tables BSID or BSAD for specified key',
      115  sy-vline.
  new-line. uline (115).
*  exit.
endif.

* ******************************************
* Compare Sum of Vendor/Customer Items to
* Vendor/Customer balance
* ******************************************
  perform oi_to_balance_nb tables sb eskb1 iknb1 ilfb1 using 'D' pit001.
* ************************************************
* Vendor/Customer Items-Hkont without SKB1-Entry ?
* ************************************************
  perform check_hkont_exsits tables sb1 eskb1 iskb1 using 'X' pit001.
***************************************************
* Compare sum of Customer/Vendor OI
* to Balance of reconciliation Account.
***************************************************
  if p_kunnr is initial.
*   ********************************************************
*   check sum of OI Vendor/Customers to OI of
*   rec. accnt can only be applied for all customers/Vendors
*   ********************************************************
    data level type i value 1.
    perform oi_to_balance tables sb1 iskb1 curtab
                using pit001 'Rec.Accnt'
                'Sum of customer open items to balance rec. accnt'
                changing level.
  endif.
endform.

* -------------------------------------------------------------------- *
*   Ops at date kredi
* -------------------------------------------------------------------- *
form op_at_date_kredi tables curtab structure no_curtab
                             iskb1  structure no_skb1
                             ilfb1  structure no_lfb1
                             iknb1  structure no_knb1
                             eskb1  structure skb1
                       using pit001 like t001 minday like bkpf-budat.

data: sb   type ty_ops occurs 100 with header line,
      sb1  type ty_trans occurs 100 with header line, " GLT0 for rec.
      hkont like bseg-hkont,
      save_subrc like sy-subrc,
      errors type i,
      wa_bsis type ty_bsxx,
      augbl like bseg-augbl.
* **************************************************
* Calculate the balances for the rec. accnts (GLT0).
* **************************************************
   perform salden_berechnen_hb tables sb1 eskb1 curtab iskb1
                                using pit001 'K'.
* *********************************************
* Do the selections on the BSIK and BSAK tables
* *********************************************
select_oi_i lifnr bsik.
save_subrc = sy-subrc.
select_oi_a lifnr bsak.
* ******************************************
* Was something read at all ? if not exit
* ******************************************
if sy-subrc <> 0 and save_subrc <> 0.
  new-line. uline (115).
  write:/ sy-vline,
          'No entries for Company Code',
           pit001-bukrs,
           'in tables BSIK or BSAK for specified key',
      115  sy-vline.
  new-line. uline (115).
*  exit.
endif.
* ******************************************
* Compare Sum of Vendor/Customer Items to
* Vendor/Customer balance
* ******************************************
  perform oi_to_balance_nb tables sb eskb1 iknb1 ilfb1 using 'K' pit001.
* ************************************************
* Vendor/Customer Items-Hkont without SKB1-Entry ?
* ************************************************
  perform check_hkont_exsits tables sb1 eskb1 iskb1 using 'Y' pit001.
***************************************************
* Compare BSIK/BSAK OI to Balance of re. Acc.
***************************************************
  if p_lifnr is initial.
*   ********************************************************
*   check sum of OI Vendor/Customers to OI of
*   rec. accnt can only be applied for all customers/Vendors
*   ********************************************************
    data level type i value 1.
    perform oi_to_balance tables sb1 iskb1 curtab using pit001
                                                        'Rec.Accnt'
                'Sum of vendor open items to balance rec. accnt'
                changing level.
   endif.

endform.
* -------------------------------------------------------------------- *
* Check if an KUNNR/LIFNR in sub ledger indexes exsists
* -------------------------------------------------------------------- *
form chk_kunnr_lifnr_exsits tables eskb1 structure skb1
                                   iknb1 structure no_knb1
                                   ilfb1 structure no_lfb1
                             using koart like bseg-koart
                                   accnt like bseg-hkont
                                   pit001 like t001.
    if koart = 'D'.
       read table iknb1 with key kunnr = accnt binary search.
       if sy-subrc <> 0.
          clear eskb1.
          eskb1-bukrs = pit001-bukrs.
          eskb1-saknr = accnt.
          eskb1-mitkz = 'D'.
          eskb1-xkres = 'X'.
          collect eskb1.
       endif.
    elseif koart = 'K'.
       read table ilfb1 with key lifnr = accnt binary search.
       if sy-subrc <> 0.
          clear eskb1.
          eskb1-bukrs = pit001-bukrs.
          eskb1-saknr = accnt.
          eskb1-mitkz = 'K'.
          eskb1-xkres = 'X'.
          collect eskb1.
       endif.
    endif.
endform.
* -------------------------------------------------------------------- *
* Check if an rec. accnt found in sub ledger indexes exsists
* -------------------------------------------------------------------- *
form check_hkont_exsits tables sb1 structure tvz
                                      eskb1 structure skb1
                                      iskb1  structure no_skb1
                                using d_or_k type c
                                      pit001 like t001.
  sort sb1 by accnt gsber pswsl.
  loop at sb1.
      at new accnt.
        clear iskb1.
        read table iskb1 with key saknr = sb1-accnt binary search.
      endat.

      if iskb1 is initial.
           eskb1-bukrs = pit001-bukrs.
           eskb1-saknr = sb1-accnt.
           eskb1-mitkz = 'S'.
           eskb1-xkres = d_or_k.
           collect eskb1.
           delete sb1.
           continue.
      endif.
 endloop.
endform.


* -------------------------------------------------------------------- *
* Compare Open items to subledger accnt balance
*--------------------------------------------------------------------- *

form oi_to_balance_nb tables sb structure no_ty_ops
                             eskb1 structure skb1
                             iknb1  structure no_knb1
                             ilfb1  structure no_lfb1
                       using koart like bseg-koart
                             pit001 like t001.

sort sb by accnt umskz hkont.
data: saldo like huge_amount,
      dsaldo like huge_amount,
      sb3  type ty_ops occurs 10 with header line, " GLT0 for rec.
      f_accnt_header type c,
      error_count type i,
      error_count_account type i value -1,
      acnt_type_name(8) value 'Customer'.

data: balance type ty_trans occurs 100 with header line.
if koart = 'K'.
  acnt_type_name = 'Vendor'.
endif.
perform salden_berechnen_nb tables balance using koart pit001.
***********************************************
*  Check: is there an KNC1/3 or an LFC1/3 entry
*         without KNB1 or LFB1 entry.
***********************************************
loop at balance.
  clear eskb1.
  if koart = 'D'.
    read table iknb1 with key kunnr = balance-accnt binary search.
  elseif koart = 'K'.
    read table ilfb1 with key lifnr = balance-accnt binary search.
  if sy-subrc <> 0.
*    Transaction figures exist but no accnt master
     eskb1-bukrs = pit001-bukrs.
     eskb1-mitkz = koart.
     eskb1-saknr = balance-accnt.
     collect eskb1.
  else.
    read table sb with key accnt = balance-accnt umskz = balance-shbkz.
    if sy-subrc ne 0.
*     for the accnt/umskz no OI was read but a transaction figure
*     entry does exsist -> add this entry to the SB table
      sb-accnt = balance-accnt.
      sb-umskz = balance-shbkz.
      append sb.
    endif.
  endif.
endif.
endloop.
sort sb by accnt umskz hkont.

loop at sb.
*  Ereignis 'New Account' -> check if master exsists
   at new accnt.
      clear: f_accnt_header,
             error_count_account.
      perform chk_kunnr_lifnr_exsits tables eskb1 iknb1 ilfb1
                                      using koart sb-accnt pit001.
   endat.
*  to know all the different hkonts collect them into sb3 -helper table
   append sb to sb3.
   at end of umskz.
     sum.
*    Ereignis 'End of UMSKZ' -> At this point after sum, DMBTR must be
*                               equal to the account balance (saldo)

*    this perform return the balance of an account. Depending on
*    koart and umskz KNC1, KNC3, LFC1 or LFC3 Balance will be returned:

     clear saldo.
     read table balance with key shbkz = sb-umskz accnt = sb-accnt
                                 binary search.
     if sy-subrc = 0.
       saldo = balance-hslsv.
     endif.
     dsaldo = saldo - sb-dmbtr.
     if sb-iiale > 0.
       clear eskb1.
       eskb1-bukrs = pit001-bukrs.
       eskb1-mitkz = koart.
       eskb1-saknr = sb-accnt.
       eskb1-xkres = 'L'.
       collect eskb1.
       delete sb where accnt = sb-accnt.

     endif.
*    A difference occured:
     if dsaldo <> 0 and sb-iiale = 0.
      add 1 to error_count.
      error_count_account = 1.
      if f_accnt_header is initial.
        f_accnt_header = 'X'.
      endif.
     endif.   " dsaldo <> 0.
     clear sb3.
     refresh sb3.
   endat. "event at end of umskz
   at end of accnt.
     if protox = 'X' and f_accnt_header is initial.
       format color col_normal.
       format intensified off.
*       new-line. uline (102).

       write :/ sy-vline no-gap,
                'Cpcd ' no-gap,
                pit001-bukrs no-gap,
                ' ' no-gap,
                acnt_type_name no-gap,
                ' ' no-gap,
                sb-accnt no-gap,
           (71) 'No_Difference' no-gap right-justified,
               102 sy-vline no-gap.
       format color off.
       format intensified on.
       DELETE SB where accnt = sb-accnt.
*       write:/ sy-subrc.
     endif.
   endat.
endloop.

clear f_accnt_header.
error_count = 0.
error_count_account = 0.
clear sb3.
refresh sb3.




loop at sb.
*  Ereignis 'New Account' -> check if master exsists
   at new accnt.
      clear: f_accnt_header,
             error_count_account.
      perform chk_kunnr_lifnr_exsits tables eskb1 iknb1 ilfb1
                                      using koart sb-accnt pit001.
   endat.
*  to know all the different hkonts collect them into sb3 -helper table
   append sb to sb3.
   at end of umskz.
     sum.
*    Ereignis 'End of UMSKZ' -> At this point after sum, DMBTR must be
*                               equal to the account balance (saldo)

*    this perform return the balance of an account. Depending on
*    koart and umskz KNC1, KNC3, LFC1 or LFC3 Balance will be returned:

     clear saldo.
     read table balance with key shbkz = sb-umskz accnt = sb-accnt
                                 binary search.
     if sy-subrc = 0.
       saldo = balance-hslsv.
     endif.
     dsaldo = saldo - sb-dmbtr.
     if sb-iiale > 0.
       write:/ 'Account is ALE-Sender', sb-accnt.
     endif.
*    A difference occured:
     if dsaldo <> 0 and sb-iiale = 0.
      add 1 to error_count.
      error_count_account = 1.
      if f_accnt_header is initial.
        f_accnt_header = 'X'.
        perform write_nb_header using pit001-bukrs koart sb-accnt.
      endif.
      format color col_normal.
*     Read all hkonts that caused the balance and list them:
      loop at sb3.
          write:/ sy-vline no-gap,
              (5) sb3-umskz no-gap, sy-vline no-gap,
             (15) sb3-hkont no-gap, sy-vline no-gap,
             (21) sb3-dmbtr no-gap, sy-vline no-gap,
             (21) ' ' no-gap,       sy-vline no-gap,
             (21) ' ' no-gap,
             102  sy-vline no-gap.
      endloop.
      format color col_total.
*     Write the difference
      write:/ sy-vline no-gap,
          (5) sb-umskz no-gap, sy-vline no-gap,
         (15) sb-hkont no-gap, sy-vline no-gap,
         (21) sb-dmbtr no-gap, sy-vline no-gap,
         (21) saldo no-gap,    sy-vline no-gap,
         (21) dsaldo no-gap,
         102  sy-vline no-gap.
       format color off.
     else.   " dsaldo <> 0.
       if sb-iiale = 0.
*         write:/ sy-vline no-gap,
*             (11) sb-accnt no-gap, sy-vline no-gap,
*              (5) sb-umskz no-gap, sy-vline no-gap,
*             (21) sb-dmbtr no-gap, sy-vline no-gap,
*             (21) saldo no-gap,    sy-vline no-gap,
*             (21) dsaldo no-gap,
*             102  sy-vline no-gap.

       endif.
     endif.   " dsaldo <> 0.
     clear sb3.
     refresh sb3.
   endat. "event at end of umskz

   at end of accnt.
     if protox = 'X' and f_accnt_header is initial.
*       perform write_nb_header using pit001-bukrs koart sb-accnt.
       format color col_normal.
       format intensified off.
*       format color col_key.
       new-line. uline (102).

       write :/ sy-vline no-gap,
                'Cpcd ' no-gap,
                pit001-bukrs no-gap,
                ' ' no-gap,
                acnt_type_name no-gap,
                ' ' no-gap,
                sb-accnt no-gap,
           (71) 'No_Difference' no-gap right-justified,
               102 sy-vline no-gap.
       format color off.
       format intensified on.
     endif.
   endat.
endloop.



if error_count > 0.
    new-line. uline (102).
endif.

format color off.
endform.
* -------------------------------------------------------------------- *
*                 Calculate Subledger balances
* -------------------------------------------------------------------- *
form salden_berechnen_nb tables balance structure tvz
                          using koart like bseg-koart
                                pit001 like t001.
data: saldo like Huge_amount.
if koart = 'D'.
  if p_monat is initial.
    select kunnr shbkz saldv into
        (balance-accnt, balance-shbkz, balance-hslsv)
        from knc3 where bukrs = pit001-bukrs
                    and kunnr in p_kunnr
                    and gjahr = p_gjahr-low.
      append balance.
    endselect.
  endif.
  select * from knc1 where bukrs = pit001-bukrs
                       and gjahr = p_gjahr-low
                       and kunnr in p_kunnr.

     clear balance.
     perform saldo_berechnen_sub using knc1 changing saldo.
     balance-accnt = knc1-kunnr.
     balance-hslsv = saldo.
     append balance.
  endselect.
elseif koart = 'K'.
  if p_monat is initial.
    select lifnr shbkz saldv into
          (balance-accnt, balance-shbkz, balance-hslsv)
          from lfc3 where bukrs = pit001-bukrs
                      and lifnr in p_lifnr
                      and gjahr = p_gjahr-low.
      append balance.
    endselect.
  endif.
  select * from lfc1 where bukrs = pit001-bukrs
                       and gjahr = p_gjahr-low
                       and lifnr in p_lifnr.
     clear balance.
     move-corresponding lfc1 to knc1.
     knc1-kunnr = lfc1-lifnr.
     perform saldo_berechnen_sub using knc1 changing saldo.
     balance-accnt = lfc1-lifnr.
     balance-hslsv = saldo.
     append balance.

  endselect.

endif.
sort balance by shbkz accnt.

endform.
* -------------------------------------------------------------------- *
* Write NB-header
* -------------------------------------------------------------------- *
form write_nb_header using bkrs like bseg-bukrs
                           koart like bseg-koart
                           accnt like bseg-hkont.
data vend_cust(10) type c.
if koart = 'K'.
  vend_cust = 'Vendor'.
else.
  vend_cust = 'Customer'.
endif.

        format color col_key.
        new-line. uline (102).
        write :/ sy-vline no-gap,
               (5) 'Cpcd' no-gap,
               (5) bkrs no-gap,
              (10) vend_cust no-gap,
              (80) accnt no-gap,
                sy-vline no-gap.
        format color col_heading.
        write :/ sy-vline no-gap,
               (6) 'UMSKZ' no-gap,
              (16) 'HKONT' no-gap,
              (22) 'Calc. Balance' no-gap,
              (22) 'Txn. Balance' no-gap,
              (22) 'Difference' no-gap,
               102  sy-vline no-gap.
        format color off.
endform.
* -------------------------------------------------------------------- *
* Compare Open items to G/L accnt balance
*--------------------------------------------------------------------- *
form oi_to_balance tables sb1 structure tvz
                          iskb1  structure no_skb1
                          curtab structure no_curtab
                    using pit001 like t001
                          compare_name type any
                          compare_from type any
                 changing level type i.

data: account_written,
      error_count type i,
      x_read_from_itab type c,
      sb_gsber type ty_trans occurs 100 with header line,
      sb_pswsl type ty_trans occurs 100 with header line,
      sb_gsber_pswsl type ty_trans occurs 100 with header line.

x_read_from_itab = 'X'.
sort sb1 by accnt rldnr gsber pswsl.

if level = 1.
   perform remove_clean_entries tables sb1 iskb1
                                 using pit001 x_read_from_itab
                                       compare_from.
endif.

loop at sb1.
   at new accnt.
    if not sb_gsber is initial.
      perform write_condensed_account tables
                                     sb_gsber sb_pswsl sb_gsber_pswsl
                                     curtab.
    endif.


    clear: sb_gsber, sb_pswsl, sb_gsber_pswsl.
    refresh: sb_gsber, sb_pswsl, sb_gsber_pswsl.
    perform ueberschrift_sako_op using pit001
                                       level
                                       sb1
                                       compare_name
                                       compare_from.
   endat.
   add 1 to error_count.
   format color col_normal.
   format intensified off.
   perform write_oi_line tables curtab
                         using sb1 'TSL' level.
   perform write_oi_line tables curtab
                         using sb1 'HSL' level.
   perform write_oi_line tables curtab
                         using sb1 'KSL' level.
   format intensified on.
   sb_gsber = sb1.
   sb_pswsl = sb1.
   sb_gsber_pswsl = sb1.
   clear: sb_gsber-gsber,
          sb_pswsl-pswsl,
          sb_gsber_pswsl-gsber,
          sb_gsber_pswsl-pswsl.
   collect: sb_gsber, sb_pswsl, sb_gsber_pswsl.
endloop.
if not sb_gsber is initial.
    perform write_condensed_account tables
                        sb_gsber sb_pswsl sb_gsber_pswsl curtab.
endif.
if error_count > 0.
    new-line. uline (102).
endif.


format color off.

endform.
* -------------------------------------------------------------------- *
* Write the clears on pswsl or gsber or pswsl and gsber
* -------------------------------------------------------------------- *
form write_condensed_account tables sb_gsber structure tvz
                                    sb_pswsl structure tvz
                                    sb_gsber_pswsl structure tvz
                                    curtab structure no_curtab.

format color col_heading.

*write :/ sy-vline no-gap,
*         'Comparison without Business area' no-gap,
*         102  sy-vline no-gap.
*write :/ sy-vline no-gap,
*           (6)  'RLDNR' no-gap,
*           (6)  '*****' no-gap,
*           (6)  'PSWSL' no-gap,
*           (4)  'KEY' no-gap,
*           (22) 'Calc. Balance' no-gap,
*           (22) 'Txn. Balance' no-gap,
*           (22) 'Difference' no-gap,
*           102  sy-vline no-gap.
      new-line. uline (102).
format color col_total.
format intensified off.
loop at sb_gsber.
      perform write_oi_line tables curtab using sb_gsber 'TSL' 2.
      perform write_oi_line tables curtab using sb_gsber 'HSL' 2.
      perform write_oi_line tables curtab using sb_gsber 'KSL' 2.
*      new-line. uline (102).
endloop.
format intensified on.
format color col_heading.

      new-line. uline (102).
format color col_total.
format intensified off.
loop at sb_pswsl.
      perform write_oi_line tables curtab using sb_pswsl 'HSL' 4.
      perform write_oi_line tables curtab using sb_pswsl 'KSL' 4.
*      new-line. uline (102).
endloop.
format intensified on.
format color col_heading.
      new-line. uline (102).
format color col_total.
loop at sb_gsber_pswsl.
      perform write_oi_line tables curtab using sb_gsber_pswsl 'HSL' 3.
      perform write_oi_line tables curtab using sb_gsber_pswsl 'KSL' 3.
*      new-line. uline (102).
endloop.
format color off.
endform.
* -------------------------------------------------------------------  *
* Remove not need and uncheckable entries from sb1
* -------------------------------------------------------------------  *
form remove_clean_entries tables sb1   structure tvz
                                 iskb1 structure no_skb1
                           using pit001 like t001
                                 x_read_from_itab type c
                                 compare_from type any.

ranges: exclude_acc for bseg-hkont.
* **************************************************************
* Fill exclude_acc with accounts that cannot be checked
* -> GuV carryforward accounts
* **************************************************************
select * from t030 where ktopl = pit001-ktopl and ktosl = 'BIL'.
  exclude_acc-sign = 'I'.
  exclude_acc-option = 'EQ'.
  if not t030-konts is initial.
    exclude_acc-low = t030-konts.
    collect exclude_acc.
  endif.
  if not t030-konth is initial.
    exclude_acc-low = t030-konth.
    collect exclude_acc.
  endif.
endselect.
* *************************************************************

  data: error_account like bseg-hkont value C_INIT_ACCNT_NO,
        ok_account like bseg-hkont value C_INIT_ACCNT_NO.
  data: sb2 like tvz occurs 10 with header line.
  data: sb3 like tvz occurs 10 with header line.
  data: is_bilk like ska1-xbilk.
  format color col_normal.
* ******** start of main loop ********************************
  loop at sb1.
*    ****** A new account is read ********
     at new accnt.
       if error_account ne C_INIT_ACCNT_NO.
*          *********************************************************** *
*          all entries for the previous accnt are currently in sb2
*          and an error occured on this previous accnt copy all entries
*          in sb2 to sb3.
           APPEND LINES OF sb2 TO sb3.
*          *********************************************************** *
       elseif ok_account ne C_INIT_ACCNT_NO.
         if protox = 'X'.
           write:/ sy-vline no-gap,
              (5)  pit001-bukrs no-gap,
              (11)     ok_account no-gap,
              (70)    compare_from no-gap,
              (14)    'No_Difference' right-justified no-gap,
               102 sy-vline no-gap.
         endif.
       endif.
       error_account = C_INIT_ACCNT_NO.
       ok_account = C_INIT_ACCNT_NO.
       clear sb2. refresh sb2.
*      *************************************************************** *
*      is the current account a normal G/L account regarding 'XBILK' ? *
       clear is_bilk.
       if x_read_from_itab = 'X'.
          read table iskb1 with key saknr = sb1-accnt binary search.
          if sy-subrc = 0.
             is_bilk = iskb1-xbilk.
          endif.
       else.
          select single xbilk from ska1 into is_bilk
                                    where ktopl = pit001-ktopl
                                      and saknr = sb1-accnt.
       endif.
*      *************************************************************** *
     endat.
*    ****** end of event 'new account' *******
     sb2 = sb1. append sb2.
     ok_account = sb1-accnt.
     if sb1-tslsd <> 0 or sb1-hslsd <> 0 or sb1-kslsd <> 0.
        if not sb1-accnt in exclude_acc. " no P/L carry forw. accnt
           if sb1-iiale = 0 and is_bilk = 'X'.
*             ******************************************************** *
*             under the following conditions the accnt will be checked:
*             1. no ALE accnt.
*             2. no P/L accnt
*             3. at least line item display
*             4. no P/L carry forward accnt
              error_account = sb1-accnt.
*             ******************************************************** *
           endif.
        endif.
     endif.
  endloop.
* ********************************************************
* *            the main loop ends here                   *
* ********************************************************

* **************************************************************
* if the last accnt has an error the 'at new accnt' is not triggered
* therefore it must be processed after the loop.
  if error_account ne C_INIT_ACCNT_NO.
     APPEND LINES OF sb2 TO sb3.
  endif.
* **************************************************************

* ********************************************
* finally copy  a l l  the entries back to sb1
* ********************************************
  sb1[] = sb3[].
* ********************************************
  format color off.
endform.
* -------------------------------------------------------------------  *
* Write account header sum of open items to account balance
* -------------------------------------------------------------------  *
form ueberschrift_sako_op using pit001 like t001
                                level type i
                                psb1 type ty_trans
                                compare_name type any
                                compare_from type any.

    format color col_positive. "col_key.
    new-line. uline (102).
    write :/ sy-vline no-gap,
           (5)  'Cpcd' no-gap,
           (5)  pit001-bukrs no-gap,
           (10) compare_name no-gap,
           (10) psb1-accnt no-gap,
           (70) compare_from no-gap right-justified,
             sy-vline no-gap.
    format color col_heading.
    if level = 1.
      write :/ sy-vline no-gap,
              'Comparison on HKONT, GSBER and PSWSL' no-gap,
              102  sy-vline no-gap.
    endif.
    write :/ sy-vline no-gap,
           (6)  'RLDNR' no-gap,
           (6)  'GSBER' no-gap,
           (6)  'PSWSL' no-gap,
           (4)  'KEY' no-gap,
           (22) 'Calc. Balance' no-gap,
           (22) 'Txn. Balance' no-gap,
           (22) 'Difference' no-gap,
           102  sy-vline no-gap.

    format color off.


endform.
* ------------------------------------------------------------------- *
* Write statement OI to G/L Balance
* ------------------------------------------------------------------- *
form write_oi_line tables curtab structure no_curtab
                   using sb1 like tvz curkey type any level type i.
  if level = 3 and curkey = 'TSL'.  exit. endif.
  read table curtab with key rldnr = sb1-rldnr.
  if curkey = 'HSL'.
    check curtab-usehsl = 1.
  endif.
  if curkey = 'KSL'.
    check curtab-useksl = 1.
  endif.
  if curkey = 'TSL'.
    check curtab-useksl = 1 or curtab-usehsl = 1.
  endif.

  data: gsber like bseg-gsber,
        pswsl like bseg-pswsl.
  gsber = sb1-gsber.
  pswsl = sb1-pswsl.
  if level = 2.
    gsber = '****'.
  endif.
  if level = 3.
    gsber = '****'.
    pswsl = '*****'.
  endif.
  if level = 4.
    pswsl = '*****'.
  endif.
*  if level = 1.
    format color col_key.
*  endif.
  write:/ sy-vline no-gap.
  if ( level < 3 and curkey = 'TSL' ) or
     ( level > 2 and curkey = 'HSL' ) or
     ( level > 2 and curkey = 'KSL' and curtab-useksl = 1
                                    and curtab-usehsl ne 1 ) .
    write:(5) sb1-rldnr no-gap,
               ' ' no-gap,
              (5) gsber no-gap,
               ' ' no-gap,
                  pswsl no-gap.
   else.
     write: (18) ' ' color off.
   endif.
   write:
          20 curkey no-gap,
          sy-vline no-gap.
   if level = 1.
     format color col_normal.
   else.
     format color col_total.
   endif.
   data: curr1 like bkpf-waers,
         curr2 like bkpf-waers.
    curr1 = curtab-curr1. "bukrs_waers-hw1.
    curr2 = curtab-curr2. "bukrs_waers-hw2.

   if curkey = 'TSL'.
     write: (21) sb1-tslsb currency sb1-pswsl no-gap,
            sy-vline no-gap,
            (21) sb1-tslsv currency sb1-pswsl  no-gap,
            sy-vline no-gap,
            (21) sb1-tslsd currency sb1-pswsl  no-gap.
   endif.
   if curkey = 'HSL'.
     write: (21) sb1-hslsb currency curr1 no-gap,
            sy-vline no-gap,
            (21) sb1-hslsv currency curr1 no-gap,
            sy-vline no-gap,
            (21) sb1-hslsd currency curr1 no-gap.
   endif.
   if curkey = 'KSL'.
     write: (21) sb1-kslsb currency curr2 no-gap,
            sy-vline no-gap,
            (21) sb1-kslsv currency curr2 no-gap,
            sy-vline no-gap,
            (21) sb1-kslsd currency curr2 no-gap.
   endif.

     write 102  sy-vline no-gap.
endform.

* -------------------------------------------------------------------- *
* Calculate Sum of OI for G/L account
* -------------------------------------------------------------------- *
define add_monat.
 if &1 < p_monat-low.
       vz-tslsv = glt0-tsl&1.
       vz-tslsd = glt0-tsl&1.
       if curtab-usehsl = 1.
         vz-hslsv = glt0-hsl&1.
         vz-hslsd = glt0-hsl&1.
       endif.
       if curtab-useksl = 1.
         vz-kslsv = glt0-ksl&1.
         vz-kslsd = glt0-ksl&1.
       endif.
       collect vz.
 endif.
end-of-definition.

* -------------------------------------------------------------------- *
*       Open items at dat for G/L accounts.
* -------------------------------------------------------------------- *
form salden_berechnen_hb tables vz structure tvz
                                eskb1 structure skb1
                                curtab structure no_curtab
                                iskb1 structure no_skb1
                          using pit001 like t001
                                mitkz like skb1-mitkz.
if not mitkz is initial.
 if mitkz = 'D'.
    check p_kunnr[] is initial.
 elseif mitkz = 'K'.
    check p_lifnr[] is initial.
 endif.
endif.
    data: racct like glt0-racct.
    loop at curtab.
       if curtab-usehsl is initial and curtab-useksl is initial.
         continue.
       endif.
       select * from glt0 where rrcty = '0'
                            and rvers = '001'
                            and bukrs = pit001-bukrs
                            and rldnr = curtab-rldnr
                            and ryear = p_gjahr-low
                            and rpmax = '016' order by racct.
         if mitkz is initial.
*           used for BSIS/BSAS OI comparison to G/L balance
*           read only selected G/L account
            check glt0-racct in p_hkont.
         endif.
         if racct <> glt0-racct.
*          new racct -> check master
*           clear skb1.
           clear iskb1.
           racct = glt0-racct.
           read table iskb1 with key saknr = glt0-racct binary search.
           if sy-subrc <> 0.
*              no master found collect into eskb1
               clear eskb1.
               eskb1-bukrs = pit001-bukrs.
               eskb1-mitkz = 'S'.
               eskb1-saknr = glt0-racct.
               collect eskb1.
           endif.
         endif.
*        no skb1 entry fount -> skip.
         check not iskb1 is initial.
         if not mitkz is initial.
*           used for BSIDK/BSADK OI comparison to rec. balance
*           Read the rec. accnts balance for a specific. mitkz
*           read all rec. accnt of  a specific. mitkz
            check iskb1-mitkz = mitkz.
         else.
*           used for BSIS/BSAS OI comparison to G/L balance
*           read G/L account with line item display only.
            check iskb1-xkres = 'X'.
         endif.
         clear vz.
         vz-accnt = glt0-racct.
         vz-gsber = glt0-rbusa.
         vz-pswsl = glt0-rtcur.
         vz-rldnr = glt0-rldnr.

           vz-tslsv = glt0-tslvt.
           vz-tslsd = glt0-tslvt.
           if curtab-usehsl = 1.
             vz-hslsv = glt0-hslvt.
             vz-hslsd = glt0-hslvt.
           endif.
           if curtab-useksl = 1.
             vz-kslsv = glt0-kslvt.
             vz-kslsd = glt0-kslvt.
           endif.
        collect vz.
        add_monat 01.
        add_monat 02.
        add_monat 03.
        add_monat 04.
        add_monat 05.
        add_monat 06.
        add_monat 07.
        add_monat 08.
        add_monat 09.
        add_monat 10.
        add_monat 11.
        add_monat 12.
        add_monat 13.
        add_monat 14.
        add_monat 15.
        add_monat 16.

      endselect.

    endloop.
endform.

* ------------------------------------------------------------------- *
* Calc. sum of OI for a customer
* ------------------------------------------------------------------- *
define get_saldo_.
 if &1 < p_monat-low.
   saldo = saldo + pknc1-um&1s.
   saldo = saldo - pknc1-um&1h.
 endif.
end-of-definition.

form saldo_berechnen_sub using pknc1 like knc1
                         changing saldo like huge_amount.
  saldo = pknc1-umsav.
  if p_monat is initial.
       exit.
  else.
       get_saldo_ 01.
       get_saldo_ 02.
       get_saldo_ 03.
       get_saldo_ 04.
       get_saldo_ 05.
       get_saldo_ 06.
       get_saldo_ 07.
       get_saldo_ 08.
       get_saldo_ 09.
       get_saldo_ 10.
       get_saldo_ 11.
       get_saldo_ 12.
       get_saldo_ 13.
       get_saldo_ 14.
       get_saldo_ 15.
       get_saldo_ 16.
     endif.
endform.



define set_amounts_oi.
* &1 = 1, 2 or 3.
         case curtab-map&1.
            when '2'.
                      bel-hslsb = dmbe&1.
                      bel-hslsd = - dmbe&1.
            when '3'.
                      bel-kslsb = dmbe&1.
                      bel-kslsd = - dmbe&1.
         endcase.
end-of-definition.


form sako_oi tables bel structure tvz
                    curtab structure no_curtab
             using  ibsis type ty_bsxx.

   clear bel.
   bel-accnt = ibsis-accnt.
   bel-gsber = ibsis-gsber.
   bel-pswsl = ibsis-pswsl.

   data: pswbt like huge_amount.
   data: dmbe1 like huge_amount.
   data: dmbe2 like huge_amount.
   data: dmbe3 like huge_amount.
   if ibsis-shkzg = 'S'.
       pswbt = ibsis-pswbt.
       dmbe1 = ibsis-dmbtr.
       dmbe2 = ibsis-dmbe2.
       dmbe3 = ibsis-dmbe3.
   else.
       pswbt = - ibsis-pswbt.
       dmbe1 = - ibsis-dmbtr.
       dmbe2 = - ibsis-dmbe2.
       dmbe3 = - ibsis-dmbe3.
   endif.
   loop at curtab.
clear: bel-tslsb, bel-hslsb, bel-kslsb, bel-tslhb, bel-hslhb, bel-kslhb.
clear: bel-tslsd, bel-hslsd, bel-kslsd, bel-tslhd, bel-hslhd, bel-kslhd.
    check curtab-map1 > 0 or curtab-map2 > 0 or curtab-map3 > 0.
    bel-rldnr = curtab-rldnr.
    bel-tslsb = pswbt.
    bel-tslsd = - pswbt.
    bel-iiale = ibsis-iiale.
    set_amounts_oi 1.
    set_amounts_oi 2.
    set_amounts_oi 3.
    collect bel.
   endloop.
endform.



* -------------------------------------------------------------------- *
*                           Authority check
* -------------------------------------------------------------------- *


form bukrs_authority using pt001 like t001
                  changing return type i.
* Returncodes: 0 = keine Anzeigeberechgtigung.
*              2 =  nderungsberechtigung
*              3 = nur Anzeigeberechgtigung

    authority-check object 'F_BKPF_BUK'
                    id 'BUKRS' field pt001-bukrs
                    id 'ACTVT' field '02'.
    if sy-subrc = 0.
      return = 2.
      exit.
    endif.
    authority-check object 'F_BKPF_BUK'
                    id 'BUKRS' field pt001-bukrs
                    id 'ACTVT' field '03'.
    if sy-subrc = 0.
      return = 3.
      exit.
    endif.
  return = false.

endform.                               "BUKRS_INIT_AUTHORITY.

*&---------------------------------------------------------------------*
*&      Form  MAKE_YOUR_CHOICE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form make_your_choice.
*cb
* initialization:
  refresh choice_tab.
*
define check_choice.
 if &1 eq 'X'. choice_tab-choice = '&1'.
  append choice_tab.
 endif.
end-of-definition.

check_choice x_bseg.
check_choice x_index.
check_choice x_heade.
check_choice x_clear.
check_choice x_f070.
check_choice x_f190.
check_choice x_opdate.
check_choice x_rfblg.
check_choice x_duplic.
check_choice x_bila.

* check_choice X_NEW_OPTION.     " replace this line when creating
                                 "a new option.
endform.                         " of MAKE_YOUR_CHOICE
*cb

*&---------------------------------------------------------------------*
*&      Form  DUPLICATE_INDEXES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
* cb

form duplicate_indexes.
  perform initialize_progress.
  if x_sako eq 'X'.
    perform duplicate_indexes_s.
  endif.
  if x_debi eq 'X'.
    perform duplicate_indexes_d.
  endif.

  if x_kredi eq 'X'.
    perform duplicate_indexes_k.
  endif.
endform.                    " DUPLICATE_INDEXES

form duplicate_indexes_s.
  find_duplicate_index s hkont.
  perform duplicate_indexes_s_2i.
  perform duplicate_indexes_s_2a.
endform.

form duplicate_indexes_d.
  find_duplicate_index d kunnr.
  perform duplicate_indexes_d_2i.
  perform duplicate_indexes_d_2a.

endform.

form duplicate_indexes_k.
  find_duplicate_index k lifnr.
  perform duplicate_indexes_k_2i.
  perform duplicate_indexes_k_2a.

endform.

form write_dbl_index_header using p_msg like string100.
   data: msg(78) type c value 'Duplicate Indexes'.
   concatenate msg p_msg into msg separated by space.
   condense msg.
   new-line. uline (80).
   format color col_positive.
   write:/   sy-vline no-gap,
        (78) msg no-gap,
         80  sy-vline no-gap.
   format color off.
endform.

*&---------------------------------------------------------------------*
*&      Form  DUPLICATE_INDEXES_S_2
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM duplicate_indexes_s_2i.
  find_duplicate_index_2 BSIS hkont.
ENDFORM.                    " DUPLICATE_INDEXES_S_2
FORM duplicate_indexes_s_2a.
  find_duplicate_index_2 BSAS hkont.
ENDFORM.                    " DUPLICATE_INDEXES_S_2
FORM duplicate_indexes_d_2i.
  find_duplicate_index_2 BSID kunnr.
ENDFORM.                    " DUPLICATE_INDEXES_S_2
FORM duplicate_indexes_d_2a.
  find_duplicate_index_2 BSAD kunnr.
ENDFORM.                    " DUPLICATE_INDEXES_S_2
FORM duplicate_indexes_k_2i.
  find_duplicate_index_2 BSIK lifnr.
ENDFORM.                    " DUPLICATE_INDEXES_S_2
FORM duplicate_indexes_k_2a.
  find_duplicate_index_2 BSAK lifnr.
ENDFORM.                    " DUPLICATE_INDEXES_S_2
*&---------------------------------------------------------------------*
*&      Form  count_table_entries
*&---------------------------------------------------------------------*
define select_count_index.
* &1 = hkont, kunnr or lifnr
* &2 = hkont, umsks
* &3 = hkont, umskz
         select count(*) into cnt from
                  (tab_name_input) where bukrs in p_bukrs
                                     and &1 in p_&1
                                     and &2 in p_&2
                                     and &3 in p_&3
                                     and augdt in p_augdt
                                     and augbl in p_augbl
                                     and belnr in P_belnr
                                     and gjahr in p_gjahr
                                     and xblnr in p_xblnr
                                     and waers in p_waers
                                     and blart in p_blart
                                     and budat in p_budat.
end-of-definition.
FORM count_table_entries.
  data cnt type i.
  loop at tab_name_input.
    case tab_name_input.
      when 'BKPF'.
         select count(*) into cnt from bkpf where bukrs in p_bukrs
                                     and belnr in P_belnr
                                     and gjahr in p_gjahr
                                     and monat in p_monat
                                     and waers in p_waers
                                     and xblnr in p_xblnr
                                     and cpudt in p_cpudt
                                     and budat in p_budat
                                     and blart in p_blart.

         write:/ 'Number of entries in', tab_name_input, cnt.
      when 'RFBLG'.
         select count(*) into cnt from rfblg where bukrs in p_bukrs
                                     and belnr in P_belnr
                                     and gjahr in p_gjahr.

         write:/ 'Number of entries in', tab_name_input, cnt.
      when 'BSIS' or 'BSAS'.
         select_count_index hkont hkont hkont.
         write:/ 'Number of entries in', tab_name_input, cnt.
      when 'BSID' or 'BSAD'.
         select_count_index kunnr umsks umskz.
         write:/ 'Number of entries in', tab_name_input, cnt.
      when 'BSIK' or 'BSAK'.
         select_count_index lifnr umsks umskz.
         write:/ 'Number of entries in', tab_name_input, cnt.


    endcase.
  endloop.
ENDFORM.                    " count_table_entries
