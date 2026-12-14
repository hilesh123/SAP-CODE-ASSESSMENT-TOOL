* Download Program
REPORT : ZDOWN000.
tables : t517t.

parameters : archivo like rlgrap-filename default 'C:\Temp\t517t.TXT'.

Data : Begin of  inttab occurs 100.
include structure t517t.
DATA : END OF INTTAB.

DATA : TYPE LIKE RLGRAP-FILETYPE VALUE 'ASC'.
DATA l_fname TYPE STRING.

select * from t517t where sprsl = 'S'.
  clear inttab.
  move-corresponding t517t to inttab.
  Write : / inttab.
  Append inttab.
Endselect.

Loop at inttab.
  Write : / INTTAB.
Endloop.

  l_fname = Archivo.
  CALL METHOD cl_gui_frontend_services=>gui_download
         EXPORTING
           filename = l_fname
           filetype = 'ASC'
         CHANGING
           data_tab = inttab[]
         EXCEPTIONS
           others = 8.

*CALL FUNCTION 'DOWNLOAD'
*exporting
*filename = Archivo
*filetype = type
*
*tables
*data_tab = inttab.
