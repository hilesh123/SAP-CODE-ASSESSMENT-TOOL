*&---------------------------------------------------------------------*
*& Report  ZAH_SET_MASTERLANG                                       *
*& This report changes the master language of
*&  - DDIC objects,
*&  - programming objects
*&  - other objects (like forms).
*&---------------------------------------------------------------------*

REPORT  zah_set_masterlang         .
TABLES: tadir, sscrfields, d020s.

RANGES: ra FOR tadir-object.

PARAMETERS:
  new_lang TYPE tadir-masterlang DEFAULT sy-langu.
SELECT-OPTIONS:
  devclass FOR tadir-devclass.

SELECTION-SCREEN SKIP.
SELECTION-SCREEN PUSHBUTTON /1(20) p_all USER-COMMAND all.
SELECTION-SCREEN PUSHBUTTON 30(20) p_none USER-COMMAND none.
SELECTION-SCREEN SKIP.

SELECTION-SCREEN BEGIN OF BLOCK bl_ddic WITH FRAME TITLE text-s01.
PARAMETERS:
  doma AS CHECKBOX,
  dtel AS CHECKBOX,
  tabl AS CHECKBOX,
  ttyp AS CHECKBOX,
  view AS CHECKBOX,
  shlp AS CHECKBOX.
SELECTION-SCREEN END OF BLOCK bl_ddic.

SELECTION-SCREEN SKIP.

SELECTION-SCREEN BEGIN OF BLOCK bl_abap WITH FRAME TITLE text-s02.
PARAMETERS:
  prog AS CHECKBOX,
  fugr AS CHECKBOX,
  tran AS CHECKBOX.
SELECTION-SCREEN END OF BLOCK bl_abap.

SELECTION-SCREEN SKIP.

SELECTION-SCREEN BEGIN OF BLOCK bl_form WITH FRAME TITLE text-s03.
PARAMETERS:
  form AS CHECKBOX,
  sfpf as checkbox,
  sfpi as checkbox.
SELECTION-SCREEN end OF BLOCK bl_form..



INITIALIZATION.
*  devclass-sign = 'I'.
*  devclass-option = 'CP'.
*  devclass-low = 'BC4*'.
*  APPEND devclass.
*
*  devclass-low = 'BC_*'.
*  APPEND devclass.

  p_all = 'Select all'(all).
  p_none = 'Select nothing'(non).

AT SELECTION-SCREEN.
  CASE sscrfields-ucomm.
    WHEN 'NONE'.
      CLEAR:
        doma,
        dtel,
        tabl,
        ttyp,
        view,
        shlp,
        prog,
        fugr,
        tran,
        form,
        sfpf,
        sfpi.
    WHEN 'ALL'.
      doma = 'X'.
      dtel = 'X'.
      tabl = 'X'.
      ttyp = 'X'.
      view = 'X'.
      shlp = 'X'.
      prog = 'X'.
      fugr = 'X'.
      tran = 'X'.
      form = 'X'.
      sfpf = 'X'.
      sfpi = 'X'.
  ENDCASE.


START-OF-SELECTION.
  ra-sign = 'I'.
  ra-option = 'EQ'.

  PERFORM append_ra USING doma 'DOMA'.
  PERFORM append_ra USING dtel 'DTEL'.
  PERFORM append_ra USING tabl 'TABL'.
  PERFORM append_ra USING ttyp 'TTYP'.
  PERFORM append_ra USING view 'VIEW'.
  PERFORM append_ra USING shlp 'SHLP'.

  PERFORM append_ra USING prog 'PROG'.
  PERFORM append_ra USING fugr 'FUGR'.
  PERFORM append_ra USING tran 'TRAN'.

  PERFORM append_ra USING form 'FORM'.
  PERFORM append_ra USING form 'SFPF'.
  PERFORM append_ra USING form 'SFPI'.

  CHECK NOT ra[] IS INITIAL.
  SELECT *
    FROM tadir
    WHERE pgmid = 'R3TR' AND
          object IN ra   AND
          devclass IN devclass.

    tadir-masterlang = new_lang.
    MODIFY tadir.
    WRITE: / tadir-object(4), tadir-obj_name.

* change language of dnypros/screens
    IF tadir-object = 'PROG'.
      UPDATE d020s
        SET spra = new_lang
        WHERE prog = tadir-obj_name.
    ENDIF.
  ENDSELECT.

*---------------------------------------------------------------------*
FORM append_ra
  USING p_var TYPE c
        p_obj TYPE c.
  IF p_var = 'X'.
    ra-low = p_obj.
    APPEND ra.
  ENDIF.
ENDFORM.                    "append_ra
