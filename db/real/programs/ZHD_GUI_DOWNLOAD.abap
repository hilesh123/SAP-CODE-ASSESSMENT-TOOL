REPORT ZHD_GUI_DOWNLOAD.


TYPES: BEGIN OF ty_file,
         kunnr TYPE kna1-kunnr,
         land1 TYPE kna1-land1,
         name1 TYPE kna1-name1,
         ort01 TYPE kna1-ort01,
         pstlz TYPE kna1-pstlz,
         regio TYPE kna1-regio,
       END OF ty_file.

DATA : wa_kna1 TYPE ty_file,
       it_kna1 TYPE TABLE OF ty_file.

DATA : lv_file TYPE string.

PARAMETERS :  pa_file  TYPE  rlgrap-filename DEFAULT 'C:\Users\Hp\OneDrive\Desktop\xd01_flatfile.txt' OBLIGATORY.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR pa_file.

  CALL FUNCTION 'F4_FILENAME'
    EXPORTING
      program_name  = syst-cprog
      dynpro_number = syst-dynnr
      field_name    = 'X'
    IMPORTING
      file_name     = pa_file.

START-OF-SELECTION.

  SELECT kunnr
         land1
         name1
         ort01
         pstlz
  regio FROM kna1 INTO TABLE it_kna1[] UP TO 10 ROWS.

  lv_file = pa_file.



  CALL FUNCTION 'GUI_DOWNLOAD'
    EXPORTING
      filename                = lv_file
      filetype                = 'ASC'
      write_field_separator   = 'X'
*     header                  = ''   "<-- Comment out or remove this line
    TABLES
      data_tab                = it_kna1
    EXCEPTIONS
      file_write_error        = 1
      no_batch                = 2
      gui_refuse_filetransfer = 3
      invalid_type            = 4
      no_authority            = 5
      unknown_error           = 6
      header_not_allowed      = 7
      separator_not_allowed   = 8
      filesize_not_allowed    = 9
      header_too_long         = 10
      dp_error_create         = 11
      dp_error_send           = 12
      dp_error_write          = 13
      unknown_dp_error        = 14
      access_denied           = 15
      dp_out_of_memory        = 16
      disk_full               = 17
      dp_timeout              = 18
      file_not_found          = 19
      dataprovider_exception  = 20
      control_flush_error     = 21
      OTHERS                  = 22.
  IF sy-subrc <> 0.
    MESSAGE : 'Down loading Fail (or) something went wrong' TYPE 'E'.
  ELSE.
    MESSAGE : 'File Download Successfully' TYPE 'S'.
  ENDIF.
