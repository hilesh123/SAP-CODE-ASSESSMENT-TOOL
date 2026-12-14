*&---------------------------------------------------------------------*
*& Report  ZDEMODATES                                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZDEMODATES.

TABLES:  ZDEMODATES, PA0019.

  DATA: BEGIN OF BDCDATA OCCURS 0.
          INCLUDE STRUCTURE BDCDATA.
  DATA: END OF BDCDATA.


  DATA: BEGIN OF MSGTAB OCCURS 2.
          INCLUDE STRUCTURE BDCMSGCOLL.
  DATA: END OF MSGTAB.

  DATA: LINE1(20) TYPE C,
        PP_BEGDA(10) TYPE C,
        PP_ENDDA(10) TYPE C.

  DATA: RET_CODE like sy-subrc.
  DATA: ERR_MSG  like T100-TEXT.

  DATA: tlist like ZDEMODATES occurs 0 with header line.
  data: t0041 like PA0041.

  DATA: T_T100 like T100.

  DATA:TMON(2) type C,
       TDAY(2) type C,
       do41    type C,
       tyrstart type d,
       tyrend type d,
       tdatt(10) type C,
       tdatt2(10) type C,
       tdat2 like sy-datum,
       tdat like sy-datum.
  DATA:line_nr(2) TYPE n,
       dfeld1 LIKE bdcdata-fnam VALUE 'P0041-dar  ',
       dfeld2 LIKE bdcdata-fnam VALUE 'P0041-dat  '.
  DATA: datxs(2),
        datxd TYPE d.
data: begin of rangetab occurs 1.
        include structure vimsellist.
data: end of rangetab.

data: begin of fu_to_excl occurs 1.
        include structure vimexclfun.
data: end of fu_to_excl.

PARAMETERS: tdar like PA0041-DAR01 default '40'.
select-options: tpernr for T0041-pernr.

INITIALIZATION.

*-----------------------------------------------------------------------
* AT USER-COMMAND EVENTS
*---------------------------------------------------------------------*
AT USER-COMMAND.
  CASE SY-UCOMM.
    WHEN 'ZTBL'.
      call function 'VIEW_MAINTENANCE_CALL'
           exporting
                action                 = 'U'
                show_selection_popup   = ''
                view_name              = 'ZDEMODATES'
                variant_for_selection  = ''
                check_ddic_mainflag    = 'X'                "MF 081100
           tables
                dba_sellist            = rangetab
                excl_cua_funct         = fu_to_excl
           exceptions
                foreign_lock           = 2
                no_tvdir_entry         = 8.
      case sy-subrc.
        when 0.
        when 2.
        when 8.
*          if 'US' cs action.
*            perform use_old_maintenance using action
*                                        changing rc.
*          endif.
        when others.
*          rc = 4.
      endcase.


    WHEN OTHERS.
  ENDCASE.


START-OF-SELECTION.

SET PF-STATUS  'Z002'.
write sy-datum+4(2) to TMON.


select * from ZDEMODATES into table tlist
  where pernr in tpernr.

loop at tlist.
  if tlist-PA41_sel = 'X'.
    select single * from PA0041 into t0041
      where pernr = tlist-pernr
        and endda >= sy-datum
        and begda <= sy-datum.
    if sy-subrc = 0.
    write t0041-begda to PP_BEGDA.
    write t0041-ENDDA to PP_ENDDA.
    clear: tdat, LINE_NR, BDCDATA, do41.
    refresh BDCDATA.
    Perform BDC_DYNPRO  using 'SAPMP50A'     '1000'.
    PERFORM BDC_FIELD   using:  'RP50G-PERNR'  t0041-pernr,
                                'RP50G-TIMR6'  'X',
*                                'RP50G-TIMR1'  ' ',
                                'RP50G-CHOIC'  '=0041',
                                'BDC_OKCODE'  '=COP'.
    Perform BDC_DYNPRO  using  'MP004100'     '2000'.
    PERFORM BDC_FIELD   using: 'P0041-BEGDA'  PP_BEGDA,
                               'P0041-ENDDA'  PP_ENDDA.

    DO 12 TIMES
      VARYING datxs FROM t0041-dar01 NEXT t0041-dar02
      VARYING datxd FROM t0041-dat01 NEXT t0041-dat02.
      LINE_NR = LINE_NR + 1.
      IF datxs NE space.
        dfeld1+9(2) = line_nr.
        dfeld2+9(2) = line_nr.
        tdat = datxd.
        IF datxs EQ tdar.
*          PERFORM BDC_FIELD   using:  dfeld1  datxs.
          do41 = 'X'.
          tdat+4(2) = tmon.
          tday = tdat+6(2).
          if tmon = '02' and tday gt '28'.
            tdat+6(2) = '28'.
          else.
            if tday = '31' and ( tmon ='04' or tmon = '06'
                        or tmon = '09' or tmon = '11' ).
              tdat+6(2) = '30'.
            endif.
          endif.
          write tdat to tdatt.
          PERFORM BDC_FIELD   using:  dfeld2  tdatt.
          exit.
        ENDIF.
      ENDIF.
    ENDDO.
    if do41 = 'X'.
      PERFORM BDC_FIELD   using: 'BDC_OKCODE'  '=UPD'.
      PERFORM CALLTRAN.
    else.
      write: / 'No date type', tdar, 'for', t0041-pernr.
    endif.
    endif.
  endif.

  if not tlist-monitor1 is initial.
    REFRESH BDCDATA.
    tdat = sy-datum.
    tday = tlist-monitor1_day.
    tmon = tdat+4(2).
    tyrstart = tyrend = sy-datum.
    tyrstart+4(4) = '0101'.
    tyrend+4(4) = '1231'.
    if tmon = '02' and tday gt '28'.
      tday = '28'.
    else.
      if tday = '31' and ( tmon ='04' or tmon = '06'
                        or tmon = '09' or tmon = '11' ).
        tday = '30'.
      endif.
    endif.
    tdat+6(2) = tday.
    write tdat to tdatt.
    CALL FUNCTION 'MONTH_PLUS_DETERMINE'
      EXPORTING
        MONTHS        = '-1'
        OLDDATE       = tdat
     IMPORTING
       NEWDATE       =  tdat2.
    write tdat2 to tdatt2.
    Perform BDC_DYNPRO  using 'SAPMP50A'     '1000'.
    PERFORM BDC_FIELD   using:  'RP50G-PERNR'  tlist-pernr,
                                'RP50G-TIMR6'  ' ',
                                'RP50G-TIMR3'  'X',
                                'RP50G-CHOIC'  '19'.
    select single * from PA0019
      where pernr = tlist-pernr
        and tmart = tlist-monitor1
        and termn GE tyrstart
        and termn le tyrend.
    if sy-subrc = 0.
      PERFORM BDC_FIELD   using:  'BDC_OKCODE'  '=MOD'.
    else.
      PERFORM BDC_FIELD   using:  'BDC_OKCODE'  '=INS'.
    endif.
    Perform BDC_DYNPRO  using  'MP001900'     '2000'.
    PERFORM BDC_FIELD   using:  'P0019-TMART'  tlist-monitor1,
                                'P0019-TERMN'  tdatt,
                                'P0019-BVMRK' ' ',
                                'P0019-MNDAT'  tdatt2,
                                'BDC_OKCODE'  '=UPD'.
    PERFORM CALLTRAN.
  endif.
  if not tlist-monitor2 is initial.
    REFRESH BDCDATA.
    tdat = sy-datum.
    tday = tlist-monitor2_day.
    tmon = tdat+4(2).
    tyrstart = tyrend = sy-datum.
    tyrstart+4(4) = '0101'.
    tyrend+4(4) = '1231'.
    if tmon = '02' and tday gt '28'.
      tday = '28'.
    else.
      if tday = '31' and ( tmon ='04' or tmon = '06'
                        or tmon = '09' or tmon = '11' ).
        tday = '30'.
      endif.
    endif.
    tdat+6(2) = tday.
    write tdat to tdatt.
    CALL FUNCTION 'MONTH_PLUS_DETERMINE'
      EXPORTING
        MONTHS        = '-1'
        OLDDATE       = tdat
     IMPORTING
       NEWDATE       =  tdat2.
    write tdat2 to tdatt2.
    Perform BDC_DYNPRO  using 'SAPMP50A'     '1000'.
    PERFORM BDC_FIELD   using:  'RP50G-PERNR'  tlist-pernr,
                                'RP50G-TIMR6'  ' ',
                                'RP50G-TIMR3'  'X',
                                'RP50G-CHOIC'  '19'.
    select single * from PA0019
      where pernr = tlist-pernr
        and tmart = tlist-monitor2
        and termn GE tyrstart
        and termn le tyrend.
    if sy-subrc = 0.
      PERFORM BDC_FIELD   using:  'BDC_OKCODE'  '=MOD'.
    else.
      PERFORM BDC_FIELD   using:  'BDC_OKCODE'  '=INS'.
    endif.
    Perform BDC_DYNPRO  using  'MP001900'     '2000'.
    PERFORM BDC_FIELD   using:  'P0019-TMART'  tlist-monitor2,
                                'P0019-TERMN'  tdatt,
                                'P0019-BVMRK' ' ',
                                'P0019-MNDAT'  tdatt2,
                                'BDC_OKCODE'  '=UPD'.
    PERFORM CALLTRAN.

  endif.


endloop.
if sy-subrc = 4.
   write: / 'No ZDEMODATES records processed'.
endif.

END-OF-SELECTION.
*&---------------------------------------------------------------------*
*&      Form  BDC_DYNPRO
*&---------------------------------------------------------------------*
FORM BDC_DYNPRO  USING    VALUE(P_PRGM)
                          VALUE(P_DYNPRO).
  CLEAR BDCDATA.
  BDCDATA-PROGRAM  = P_PRGM.
  BDCDATA-DYNPRO   = P_DYNPRO.
  BDCDATA-DYNBEGIN = 'X'.
  APPEND BDCDATA.

ENDFORM.                    " BDC_DYNPRO
*&---------------------------------------------------------------------*
*&      Form  BDC_FIELD
*&---------------------------------------------------------------------*
FORM BDC_FIELD  USING    VALUE(P_FNAM)
                         VALUE(P_FVAL).
  CLEAR BDCDATA.
  BDCDATA-FNAM = P_FNAM.
  BDCDATA-FVAL = P_FVAL.
  APPEND BDCDATA.

ENDFORM.                    " BDC_FIELD
*&---------------------------------------------------------------------*
*&      Form  CALLTRAN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CALLTRAN .
      CLEAR: RET_CODE, MSGTAB, ERR_MSG.
      REFRESH MSGTAB.
      CALL TRANSACTION 'PA30' USING BDCDATA MODE 'N'
         MESSAGES INTO MSGTAB.
      RET_CODE = SY-SUBRC.

      IF RET_CODE <> 0. " Only process first line of messages
        READ TABLE MSGTAB index 1.
        SELECT SINGLE * FROM T100 into T_T100
                            WHERE SPRSL = MSGTAB-MSGSPRA
                              AND   ARBGB = MSGTAB-MSGID
                              AND   MSGNR = MSGTAB-MSGNR.
        ERR_MSG = T_T100-TEXT.
        REPLACE '&' WITH MSGTAB-MSGV1 INTO ERR_MSG. CONDENSE ERR_MSG.
        REPLACE '&' WITH MSGTAB-MSGV2 INTO ERR_MSG. CONDENSE ERR_MSG.
        REPLACE '&' WITH MSGTAB-MSGV3 INTO ERR_MSG. CONDENSE ERR_MSG.
        REPLACE '&' WITH MSGTAB-MSGV4 INTO ERR_MSG. CONDENSE ERR_MSG.
        write: / 'Error:', tlist-pernr, ERR_MSG.
      ELSE.
        write:  '.'.
      ENDIF.

ENDFORM.                    " CALLTRAN
