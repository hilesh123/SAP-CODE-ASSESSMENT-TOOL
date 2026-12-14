REPORT ZHDEC7.
DATA v_netwr type vbak-netwr.
SELECT-OPTIONS so_netwr FOR v_netwr.
TYPES : BEGIN OF ty_sales,
              vbeln type vbak-vbeln,
              netwr type vbak-netwr,
              vkorg type vbak-vkorg,
        END OF ty_sales.

DATA : t_sales type TABLE OF ty_sales,
       wa_sales type ty_sales.

PERFORM getsales.
if t_sales is NOT INITIAL.
  CALL FUNCTION 'GUI_DOWNLOAD'
    EXPORTING
      FILENAME                        = 'C:\Users\Admin\Desktop\may.text'

     APPEND                          = 'X'
    TABLES
      DATA_TAB                        = T_SALES
   EXCEPTIONS
     FILE_WRITE_ERROR                = 1
     NO_BATCH                        = 2
     GUI_REFUSE_FILETRANSFER         = 3
     INVALID_TYPE                    = 4
     NO_AUTHORITY                    = 5
     UNKNOWN_ERROR                   = 6
     HEADER_NOT_ALLOWED              = 7
     SEPARATOR_NOT_ALLOWED           = 8
     FILESIZE_NOT_ALLOWED            = 9
     HEADER_TOO_LONG                 = 10
     DP_ERROR_CREATE                 = 11
     DP_ERROR_SEND                   = 12
     DP_ERROR_WRITE                  = 13
     UNKNOWN_DP_ERROR                = 14
     ACCESS_DENIED                   = 15
     DP_OUT_OF_MEMORY                = 16
     DISK_FULL                       = 17
     DP_TIMEOUT                      = 18
     FILE_NOT_FOUND                  = 19
     DATAPROVIDER_EXCEPTION          = 20
     CONTROL_FLUSH_ERROR             = 21
     OTHERS                          = 22
            .
 case sy-subrc.
   when 0.
     WRITE :/ 'susccesful'.
     when 1.
       WRITE :/ 'failed'.
       ENDCASE.
  ENDIF.

FORM GETSALES.
  SELECT vbeln netwr vkorg FROM vbak
    into TABLE t_sales WHERE netwr in so_netwr.

ENDFORM.
