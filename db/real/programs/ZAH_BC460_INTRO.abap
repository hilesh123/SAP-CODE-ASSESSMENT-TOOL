*&---------------------------------------------------------------------*
*& Report  ZAH_BC460_INTRO                                             *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE zah_bc460_introtop.

INCLUDE zah_bc460_introf01.

INITIALIZATION.
  pa_end = pa_end + 3.
  options-tddest = 'P280'.
  options-tdpreview = 'X'.

***********************************************
START-OF-SELECTION.
  PERFORM eval_sel_screen
    USING p_bawue text-s03.

  PERFORM eval_sel_screen
    USING p_bayern text-s04.

  PERFORM eval_sel_screen
    USING p_berlin text-s05.

  PERFORM eval_sel_screen
    USING p_brand text-s06.

  PERFORM eval_sel_screen
    USING p_bremen text-s07.

  PERFORM eval_sel_screen
    USING p_hamb text-s08.

  PERFORM eval_sel_screen
    USING p_hessen text-s09.

  PERFORM eval_sel_screen
    USING p_meck text-s10.

  PERFORM eval_sel_screen
    USING p_nieder text-s11.

  PERFORM eval_sel_screen
    USING p_nrw text-s12.

  PERFORM eval_sel_screen
    USING p_rpl text-s13.

  PERFORM eval_sel_screen
    USING p_saar text-s14.

  PERFORM eval_sel_screen
    USING p_sachs text-s15.

  PERFORM eval_sel_screen
    USING p_sachsa text-s16.

  PERFORM eval_sel_screen
    USING p_schle text-s17.

  PERFORM eval_sel_screen
    USING p_thuer text-s18.

  PERFORM eval_sel_screen
    USING p_helve text-s19.

  PERFORM eval_sel_screen
    USING p_oester text-s20.

  PERFORM eval_sel_screen
    USING p_others text-s22.


***************************
  CALL FUNCTION 'OPEN_FORM'
       EXPORTING
            dialog  = space
            form    = 'ZAH_INTRO'
            options = options
       EXCEPTIONS
            OTHERS  = 11.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  CALL FUNCTION 'WRITE_FORM'
       EXPORTING
            element = 'INTRODUCTION'
       EXCEPTIONS
            OTHERS  = 9.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  DESCRIBE TABLE it_states LINES number_of_states.
  IF number_of_states > 0.
    CALL FUNCTION 'WRITE_FORM'
         EXPORTING
              element = 'PARTICIPANTS_HEADER'
         EXCEPTIONS
              OTHERS  = 9.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

    LOOP AT it_states INTO wa_state.
      total_sum = total_sum + wa_state-number.
    ENDLOOP.

    LOOP AT it_states INTO wa_state.
      per_cent = wa_state-number / total_sum * 100.
      CALL FUNCTION 'WRITE_FORM'
           EXPORTING
                element = 'PARTICIPANTS_LIST'
           EXCEPTIONS
                OTHERS  = 9.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
    ENDLOOP.

    DATA: number_of_states_string(4).
    number_of_states = ( number_of_states + 1 ) * '1.5'.
    WRITE: number_of_states TO number_of_states_string.
    REPLACE ',' WITH '.' INTO number_of_states_string.

* linkes K stchen
    CALL FUNCTION 'CONTROL_FORM'
      EXPORTING
    command = 'POSITION WINDOW XORIGIN ''+0.0'' CM YORIGIN ''+2.0'' CM'.
    CONCATENATE: 'BOX FRAME 1 PT HEIGHT ''' number_of_states_string
      ''' LN WIDTH 2 CM' INTO command_line.
    CALL FUNCTION 'CONTROL_FORM'
         EXPORTING
              command = command_line.

* mittleres K stchen
    CALL FUNCTION 'CONTROL_FORM'
      EXPORTING
    command = 'POSITION WINDOW XORIGIN ''+2.0'' CM YORIGIN ''+2.0'' CM'.
    CONCATENATE: 'BOX FRAME 1 PT HEIGHT ''' number_of_states_string
      ''' LN WIDTH 10 CM' INTO command_line.
    CALL FUNCTION 'CONTROL_FORM'
         EXPORTING
              command = command_line.

* rechtes K stchen
    CALL FUNCTION 'CONTROL_FORM'
      EXPORTING
   command = 'POSITION WINDOW XORIGIN ''+12.0'' CM YORIGIN ''+2.0'' CM'
    .
    CONCATENATE: 'BOX FRAME 1 PT HEIGHT ''' number_of_states_string
      ''' LN WIDTH 3 CM' INTO command_line.
    CALL FUNCTION 'CONTROL_FORM'
         EXPORTING
              command = command_line.

  ENDIF.




  CALL FUNCTION 'WRITE_FORM'
       EXPORTING
            element = 'CLOSING'
       EXCEPTIONS
            OTHERS  = 9.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


  CALL FUNCTION 'CLOSE_FORM'
       EXCEPTIONS
            OTHERS = 5.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
