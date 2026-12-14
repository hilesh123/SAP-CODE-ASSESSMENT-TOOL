*&---------------------------------------------------------------------*
*& Report  ZAH_RSEUMOD
*&
*&---------------------------------------------------------------------*

REPORT  zah_rseumod.
TYPE-POOLS: vrm.

DATA:
      gs_eumod TYPE rseumod,
      gv_field_for_dropdown  TYPE vrm_id VALUE 'PA_CTRL',
      gt_values              TYPE vrm_values,
      gs_values              LIKE LINE OF gt_values.

SELECT-OPTIONS: so_user FOR gs_eumod-uname DEFAULT sy-uname
OBLIGATORY NO-EXTENSION.

SELECTION-SCREEN BEGIN OF BLOCK editor WITH FRAME TITLE text-edi.
PARAMETERS:
pa_ctrl TYPE seu_ecntrl AS LISTBOX VISIBLE LENGTH 30.
SELECTION-SCREEN END OF BLOCK editor.

SELECTION-SCREEN BEGIN OF BLOCK debug WITH FRAME TITLE text-deb.
PARAMETERS: pa_deb TYPE seu_debugger DEFAULT 'C'
AS LISTBOX VISIBLE LENGTH 30.
SELECTION-SCREEN END OF BLOCK debug.

INITIALIZATION.
* Fill two-column dropdown list
  gs_values-key  = '1'.
  gs_values-text = 'Line editor'(lin).
  APPEND gs_values TO gt_values.

  gs_values-key  = ' '.
  gs_values-text = '4.6 frontend editor'(fro).
  APPEND gs_values TO gt_values.

  gs_values-key  = 'A'.
  gs_values-text = 'New frontend editor'(new).
  APPEND gs_values TO gt_values.

  CALL FUNCTION 'VRM_SET_VALUES'
    EXPORTING
      id     = gv_field_for_dropdown
      values = gt_values.

  pa_ctrl = 'A'.

START-OF-SELECTION.
  SELECT  *
  FROM rseumod
  INTO gs_eumod
  WHERE uname IN so_user.

*   general workbench settings
    gs_eumod-whb_start = space. " do not display tag library
    gs_eumod-nobitmap = 'X'. " do not display background picture

* ABAP editor
*   gs_eumod-pcmode = 0. "???
    gs_eumod-editcntrl = pa_ctrl.
    "1 = backend (line), space = 4.6 frontend, A = new frontend
    gs_eumod-line_size = 72.
    gs_eumod-indent = '1'. "Pretty printer: indent
    gs_eumod-style = space.
    "Pretty printer: space = w/o change of capitalisation, X = w/ change
    gs_eumod-lowercase = 'G'.
    "Pretty printer: key words G (capital) K (small)
    gs_eumod-show_style = ' '. "Change of capitalisation in display mode
    gs_eumod-with_try_endtry = 'X'. "Func mod. calls with TRY/ENDTRY

*   degugger settings
    gs_eumod-debugger = pa_deb.

*   SAPscript settings
    gs_eumod-gra_editor = space. "sic! space means graphical!
    gs_eumod-gra_fpaint = 'X'.
    gs_eumod-gra_zoom = 60.

    MODIFY rseumod FROM gs_eumod.
    IF sy-subrc = 0.
      WRITE: / 'Update successful for user'(upd), gs_eumod-uname.
    ENDIF.
  ENDSELECT.

  IF sy-dbcnt = 0.
    WRITE: / 'No users found'(nou).
  ENDIF.
