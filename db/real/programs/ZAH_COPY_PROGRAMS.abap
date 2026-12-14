REPORT  zah_bc408 MESSAGE-ID bc407.
*text-com: Use + for one character, * for any number of characters


*INCLUDE mzah_dummy.

TABLES: tdevc.
DATA:
  it_tadir TYPE TABLE OF tadir,
  wa_tadir LIKE LINE OF it_tadir,
  target_program TYPE tadir-obj_name,
  result_text(100),
  package TYPE tdevc-devclass,
  prog TYPE rs38m-programm.


SELECTION-SCREEN BEGIN OF BLOCK src WITH FRAME.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(60) text-com.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN SKIP.

PARAMETERS:
  pa_prog TYPE rs38m-programm DEFAULT 'SAPBC408+++S%',
  pa_devc1 TYPE tdevc-devclass DEFAULT 'BC408'.

SELECTION-SCREEN END OF BLOCK src.

SELECTION-SCREEN SKIP.

PARAMETERS:
  pa_pref(7) DEFAULT 'Z00' OBLIGATORY,
  pa_devc2 TYPE tdevc-devclass DEFAULT '$TMP' MODIF ID dvc .


************************************************************************
AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    IF screen-group1 = 'DVC'.
      screen-input = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

************************************************************************
AT SELECTION-SCREEN ON pa_devc1.
  package = pa_devc1.
  REPLACE ALL OCCURRENCES OF '*' IN package WITH '%'.
  REPLACE ALL OCCURRENCES OF '+' IN package WITH '_'.

  SELECT SINGLE devclass
    FROM tdevc
    INTO tdevc-devclass
    WHERE devclass LIKE package.
  IF sy-dbcnt <> 1.
    MESSAGE 'Package does not exist.'(nex) TYPE 'E'.
  ENDIF.


************************************************************************
AT SELECTION-SCREEN ON pa_pref.
  CHECK pa_pref(1) <> 'Z' AND pa_pref(1) <> 'Y'
   AND  pa_pref(5) <> 'SAPMZ' AND pa_pref(5) <> 'SAPMY'.
  MESSAGE 'Prefix must start with (SAPM)Z or (SAPM)Y'(e01) TYPE 'E'.


************************************************************************
AT SELECTION-SCREEN ON BLOCK src.
  IF pa_prog IS INITIAL AND pa_devc1 IS INITIAL.
    MESSAGE 'You must enter at least a package or a program.'(atl) TYPE 'E'.
  ENDIF.


************************************************************************
START-OF-SELECTION.
  prog = pa_prog.
  REPLACE ALL OCCURRENCES OF '*' IN prog WITH '%'.
  REPLACE ALL OCCURRENCES OF '+' IN prog WITH '_'.

  package = pa_devc1.
  REPLACE ALL OCCURRENCES OF '*' IN package WITH '%'.
  REPLACE ALL OCCURRENCES OF '+' IN package WITH '_'.


  IF prog IS INITIAL. prog = '%'. ENDIF.
  IF package IS INITIAL. package = '%'. ENDIF.


  IF pa_devc1 = '$TMP'.
    SELECT *
      FROM tadir
      INTO TABLE it_tadir
      WHERE pgmid = 'R3TR' AND
            object = 'PROG' AND
            obj_name LIKE prog AND
            devclass = '$TMP' AND
            author = sy-uname.
  ELSE.
    SELECT *
      FROM tadir
      INTO TABLE it_tadir
      WHERE pgmid = 'R3TR' AND
            object = 'PROG' AND
            obj_name LIKE prog AND
            devclass LIKE package.
  ENDIF.

*
* copy template programs
  LOOP AT it_tadir INTO wa_tadir.

    CONCATENATE pa_pref '_' wa_tadir-obj_name(24) INTO target_program.
*
    CONCATENATE wa_tadir-obj_name '->' target_program
      INTO result_text SEPARATED BY space.
    CONCATENATE result_text ':' INTO result_text.

* Make sure the target program does not exist already
    SELECT SINGLE *
      FROM tadir
      INTO wa_tadir
      WHERE pgmid    = 'R3TR' AND
            object   = 'PROG' AND
            obj_name = target_program.
    IF sy-dbcnt = 1.
      CONCATENATE result_text 'Program exists already'(e03)
        INTO result_text SEPARATED BY space.
      WRITE: AT /8 result_text COLOR COL_NEGATIVE.
    ELSE.

* copy program
      CALL FUNCTION 'RS_COPY_PROGRAM'
        EXPORTING
          devclass           = pa_devc2
          program            = target_program
          source_program     = wa_tadir-obj_name
          suppress_popup     = 'X'
          with_cua           = 'X'
          with_dynpro        = 'X'
          with_includes      = 'X'
          with_textpool      = 'X'
        EXCEPTIONS
          enqueue_lock       = 1
          object_not_found   = 2
          permission_failure = 3
          reject_copy        = 4
          OTHERS             = 5.
      CASE sy-subrc.
        WHEN 0.
          CONCATENATE result_text 'created'(cre)
            INTO result_text SEPARATED BY space.
          WRITE: AT /8 result_text.
        WHEN OTHERS.
          CONCATENATE result_text 'could not be created'(crf)
            INTO result_text.
          WRITE: AT /8 result_text COLOR COL_NEGATIVE.
      ENDCASE.
    ENDIF.
  ENDLOOP.
