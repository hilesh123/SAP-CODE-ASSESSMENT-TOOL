REPORT ZCUSTOM_PGM_FETCH.

TABLES: trdir.
SELECT-OPTIONS s_name FOR trdir-name.
PARAMETERS: p_max  TYPE i DEFAULT 0,
            p_file TYPE string LOWER CASE DEFAULT 'C:\temp\prog_lines.txt'.

TYPES: ty_line(255) TYPE c.
DATA: gt_trdir TYPE STANDARD TABLE OF trdir,
      gs_trdir TYPE trdir,
      gt_src   TYPE STANDARD TABLE OF ty_line,
      gs_src   TYPE ty_line,
      gt_out   TYPE STANDARD TABLE OF string,
      gv_out   TYPE string,
      gv_name  TYPE sy-repid,
      gv_no    TYPE n LENGTH 5,
      gv_tab   TYPE c LENGTH 1,
      gv_progs TYPE i,
      gv_rows  TYPE i.

CLASS cl_abap_char_utilities DEFINITION LOAD.

INITIALIZATION.
* Default selection: Z*, Y*, and function group mains SAPLZ*/SAPLY*
  s_name-sign = 'I'. s_name-option = 'CP'.
  s_name-low = 'Z*'.     APPEND s_name.
  s_name-low = 'Y*'.     APPEND s_name.
  s_name-low = 'SAPLZ*'. APPEND s_name.
  s_name-low = 'SAPLY*'. APPEND s_name.

START-OF-SELECTION.
  gv_tab = cl_abap_char_utilities=>horizontal_tab.

* p_max = 0 means no limit
  SELECT * FROM trdir INTO TABLE gt_trdir
    UP TO p_max ROWS
    WHERE name IN s_name.

  CONCATENATE 'PROGNAME' 'TYPE' 'LINE' 'CODE'
    INTO gv_out SEPARATED BY gv_tab.
  APPEND gv_out TO gt_out.

  LOOP AT gt_trdir INTO gs_trdir.
    gv_name = gs_trdir-name.
    REFRESH gt_src.
    READ REPORT gv_name INTO gt_src.
    CHECK sy-subrc = 0.

    gv_progs = gv_progs + 1.
    CLEAR gv_no.
    LOOP AT gt_src INTO gs_src.
      gv_no = gv_no + 1.
      CONCATENATE gs_trdir-name gs_trdir-subc gv_no gs_src
        INTO gv_out SEPARATED BY gv_tab.
      APPEND gv_out TO gt_out.
      gv_rows = gv_rows + 1.
    ENDLOOP.
  ENDLOOP.

  CALL METHOD cl_gui_frontend_services=>gui_download
    EXPORTING
      filename = p_file
      filetype = 'ASC'
    CHANGING
      data_tab = gt_out
    EXCEPTIONS
      OTHERS   = 1.

  IF sy-subrc = 0.
    WRITE: / 'Saved:', p_file.
    WRITE: / 'Programs/includes:', gv_progs, ' Code lines:', gv_rows.
  ELSE.
    WRITE: / 'Download failed'.
  ENDIF.
