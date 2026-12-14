INCLUDE zah_evaluatetop.


INITIALIZATION.
  plus_one_point = icon_positive.
  minus_one_point = icon_negative.

AT SELECTION-SCREEN OUTPUT.
  SET PF-STATUS 'SEL'.
  GET PARAMETER ID 'GROUPCNT' FIELD pa_grps.
  IF pa_grps IS INITIAL.
    pa_grps = 3.
  ENDIF.

* Display only those intervals that are needed
  LOOP AT SCREEN.
    CHECK pa_grps < 4.
    IF screen-group1 = 'SO4'.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.

    CHECK pa_grps < 3.
    IF screen-group1 = 'SO3'.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.


    CHECK pa_grps < 2.
    IF screen-group1 = 'SO2'.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.


AT SELECTION-SCREEN ON pa_grps.
  CHECK pa_grps = 0 OR pa_grps > 4.
  MESSAGE 'Gruppenanzahl zwischen 1 und 4!' TYPE 'E'.

AT SELECTION-SCREEN ON BLOCK groups.
  IF so1-high >= so2-low AND pa_grps > 1 OR
     so2-high >= so3-low AND pa_grps > 2 OR
     so3-high >= so4-low AND pa_grps > 3 .
    MESSAGE ' berschneidung der Gruppen' TYPE 'E'.
  ENDIF.
*


AT SELECTION-SCREEN.
  CONCATENATE pa_cours '-' '%' INTO uname.
  SET PARAMETER ID 'GROUPCNT' FIELD pa_grps.

* Write an empty entry into DB table ZAH_VOTE for every course
* participant.
  CHECK sscrfields-ucomm = 'PREPARE'.
  CLEAR wa_zah_vote.
  SELECT bname
    FROM usr01
    INTO wa_zah_vote-uname
    WHERE bname LIKE uname.
    MODIFY zah_vote FROM wa_zah_vote.
  ENDSELECT.
  IF sy-dbcnt = 0.
    MESSAGE e555(bc_global) WITH 'Keine Benutzer vorhanden zum Kurs'(nou)
      pa_cours.
  ELSE.
    MESSAGE i555(bc_global) WITH sy-dbcnt 'User k nnen teilnehmen'(use).
  ENDIF.


START-OF-SELECTION.
  SET PF-STATUS space.
  PERFORM evaluate_all.
*  SET USER-COMMAND 'EVALUATE'.

AT USER-COMMAND.
  CASE sy-ucomm.
    WHEN 'EVALUATE'.
      PERFORM evaluate_all.
      sy-lsind = sy-lsind - 1.
  ENDCASE.

AT LINE-SELECTION.
  GET CURSOR FIELD cur.
  CASE cur.
    WHEN 'PLUS_ONE_POINT'.
      PERFORM change_counter USING 1.
    WHEN 'MINUS_ONE_POINT'.
      PERFORM change_counter USING -1.
  ENDCASE.

TOP-OF-PAGE.
  PERFORM headings.

TOP-OF-PAGE DURING LINE-SELECTION.
  PERFORM headings.


*---------------------------------------------------------------------*
FORM evaluate
  TABLES sel_opt LIKE so1[]
  USING p_grp_no.
  RANGES: ra FOR uname.
  LOOP AT sel_opt.
    MOVE: sel_opt-sign TO ra-sign, sel_opt-option TO ra-option.
    WRITE:
      sel_opt-low TO ra-low LEFT-JUSTIFIED,
      sel_opt-high TO ra-high LEFT-JUSTIFIED.
    CONCATENATE pa_cours '-' ra-low INTO ra-low.
    CONCATENATE pa_cours '-' ra-high INTO ra-high.
    APPEND ra.
  ENDLOOP.

  LOOP AT it_zah_vote
    INTO wa_zah_vote
*    WHERE uname+6 IN sel_opt.
    WHERE uname IN ra.
    CASE wa_zah_vote-intvote.
      WHEN 1.
        ADD 1 TO option1.
      WHEN 2.
        ADD 1 TO option2.
      WHEN 3.
        ADD 1 TO option3.
      WHEN 4.
        ADD 1 TO option4.
      WHEN OTHERS.
        ADD 1 TO no_show.
    ENDCASE.
  ENDLOOP.
  WRITE AT:
    /(column) p_grp_no COLOR COL_TOTAL, (column) option1 LEFT-JUSTIFIED,
     (column) option2 LEFT-JUSTIFIED,   (column) option3 LEFT-JUSTIFIED,
     (column) option4 LEFT-JUSTIFIED,   (column) no_show LEFT-JUSTIFIED.
  WRITE: '|'.
  CASE p_grp_no.
    WHEN 1.
      WRITE AT (column) counter1 LEFT-JUSTIFIED INVERSE.
    WHEN 2.
      WRITE AT (column) counter2 LEFT-JUSTIFIED INVERSE.
    WHEN 3.
      WRITE AT (column) counter3 LEFT-JUSTIFIED INVERSE.
    WHEN 4.
      WRITE AT (column) counter4 LEFT-JUSTIFIED INVERSE.
  ENDCASE.
  WRITE AT:
     (2) plus_one_point AS ICON HOTSPOT,
     (2) minus_one_point AS ICON HOTSPOT.
  CLEAR: option1, option2, option3, option4, no_show.

  grp_no = p_grp_no.
  HIDE grp_no.
ENDFORM.                    "evaluate


*----------------------------------------------------------------------*
FORM evaluate_all.
  SELECT *
    FROM zah_vote
    INTO TABLE it_zah_vote
    WHERE uname LIKE uname.

  CHECK sy-subrc = 0.
  IF pa_grps >= 1.
    PERFORM evaluate TABLES so1[] USING '1'.
  ENDIF.

  IF pa_grps >= 2.
    PERFORM evaluate TABLES so2[] USING '2'.
  ENDIF.


  IF pa_grps >= 3.
    PERFORM evaluate TABLES so3[] USING '3'.
  ENDIF.

  IF pa_grps >= 4.
    PERFORM evaluate TABLES so4[] USING '4'.
  ENDIF.

  LOOP AT it_zah_vote INTO wa_zah_vote.
    CLEAR wa_zah_vote-intvote.
    MODIFY it_zah_vote FROM wa_zah_vote INDEX sy-tabix.
  ENDLOOP.

  UPDATE zah_vote FROM TABLE it_zah_vote.

ENDFORM.                    " evaluate_all

*----------------------------------------------------------------------*
FORM headings.
  FORMAT COLOR COL_HEADING INTENSIFIED OFF.
  WRITE AT:
    /(column) 'Gruppe'(grp),
    (column) 'Option 1'(op1), (column) 'Option 2'(op2),
    (column) 'Option 3'(op3), (column) 'Option 4'(op4),
    (column) 'Ohne Wahl'(nov).
  WRITE: '|', AT (column) 'Gesamtpunkte'(tot) INTENSIFIED ON.
ENDFORM.                    " headings


*----------------------------------------------------------------------*
FORM change_counter
  USING    value(p_operand) TYPE i.
  CASE grp_no.
    WHEN 1.
      ADD p_operand TO counter1.
    WHEN 2.
      ADD p_operand TO counter2.
    WHEN 3.
      ADD p_operand TO counter3.
    WHEN 4.
      ADD p_operand TO counter4.
  ENDCASE.
  PERFORM evaluate_all.
  sy-lsind = sy-lsind - 1.

ENDFORM.                    " change_counter
