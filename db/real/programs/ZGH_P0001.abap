

INCLUDE ZGH_0001_TOP                            .
INCLUDE ZGH_P0001_CLASSES.
include zgh_p0001_classes_2.

start-of-selection.
  day-diff = pn-endda - pn-begda + 1 .

get pernr.
  PROVIDE:  pernr vorna nachn from P0002
              pernr empct from p0007
                  pernr kostl kokrs FROM p0001
                      BETWEEN PN-BEGDA AND PN-ENDDA.
    move-corresponding p0001 to wa_list.
    move-corresponding p0007 to wa_list.
    move-corresponding p0002 to wa_list.
    MOVE-corresponding  P0002 TO NAME.
    CONDENSE NAME.
    move name to wa_list-name.

    days = 1 * ( p0001-endda - p0001-begda + 1 ) / day-diff.
    wa_list-bruch = days.
    wa_list-headc = p0007-empct / 100 * wa_list-bruch.
    if p0001-kostl <> 0.
      CALL FUNCTION 'HR_READ_FOREIGN_OBJECT_TEXT'
           EXPORTING
                OTYPE                   = ot_costcenter
                costcenter              = p0001-kostl
                controllingarea         = p0001-kokrs
                begda                   = p0001-begda
                endda                   = p0001-endda
                langu                   = sy-langu
           IMPORTING
                costcenter_name         = rk_ktext
           EXCEPTIONS
                nothing_found           = 1
                wrong_objecttype        = 2
                missing_costcenter_data = 3
                missing_object_id       = 4
                others                  = 5.
      dummy_i = p0001-kostl.
      dummy_c = dummy_i.
      if sy-subrc <> 0.
        concatenate  dummy_c '?????' into dummy_c2
          separated by '- '.
      else.
        concatenate  dummy_c rk_ktext into dummy_c2
          separated by '- '.
      endif.
      condense dummy_c2.
      wa_list-kostl_txt = dummy_c2.
    else.
      wa_list-kostl_txt = '--> nicht zugeordnet'.
    endif.
    append wa_list to it_list.
  endprovide.



end-of-selection.
  call screen 0100.

initialization.


*-------------------------------------------------------------------
*
*       MODULE STATUS_0100 OUTPUT
*
*-------------------------------------------------------------------
*
*       ........
*
*-------------------------------------------------------------------
*
MODULE STATUS_0100 OUTPUT.
  set titlebar 'X0100'.
  set pf-status 'X0100'.


  call method grid_work=>create_grid.

  write pn-begda DD/MM/YYYY to disp-begda.
  write pn-endda to disp-endda.
  write day-diff to disp-days.
  concatenate 'von' disp-begda 'bis' disp-endda
    'das sind' disp-days 'Tage.'
    into ZZZ_ZGH_P0001_IO-hinweis
    separated by ' '.
  condense ZZZ_ZGH_P0001_IO-hinweis.

ENDMODULE.

*-------------------------------------------------------------------
*
*       MODULE USER_COMMAND_0100 INPUT
*
*-------------------------------------------------------------------
*
*       ........
*
*-------------------------------------------------------------------
*
MODULE USER_COMMAND_0100 INPUT.
  case ok_code_0100.
    when 'CANCEL'.
      leave screen.
    when 'EXIT'.
      leave program.
    when 'BACK'.
      leave screen.
    when 'SKRIT'.
      perform skrit_liste.
    when others.
      call screen 0100.
  endcase.


ENDMODULE.

*---------------------------------------------------------------------*
*       FORM skrit_liste                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form skrit_liste.
  call screen 0110 starting at 5 5 ending at 70 20.
endform.

*---------------------------------------------------------------------*
*       MODULE STATUS_0110 OUTPUT                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
MODULE STATUS_0110 OUTPUT.
  SET PF-STATUS 'X0110'.
  SET TITLEBAR 'X0110'.

ENDMODULE.

*---------------------------------------------------------------------*
*       MODULE USER_COMMAND_0110 INPUT                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
MODULE USER_COMMAND_0110 INPUT.

  case ok_code_0110.
    when others.
      call screen 100.
  endcase.

ENDMODULE.
