REPORT YIDA_IMPORT_INFO_OBJECTS MESSAGE-ID YI
                                LINE-SIZE 255 NO STANDARD PAGE HEADING.
*=======================================================================
INCLUDE YIINFDAT.                   "data
INCLUDE YIINFFRM.                   "forms


*=======================================================================
END-OF-SELECTION.
FORMAT COLOR COL_BACKGROUND.
* import info from docu server

  DATA: T_INFO_PHIO       LIKE YIS_AIO_IWB1PHIO
                          OCCURS 0 WITH HEADER LINE.
  DATA: T_INFO_LOIO       LIKE         IWB1LOIO
                          OCCURS 0 WITH HEADER LINE.
  CALL FUNCTION 'YIDA_READ_IDES_INFO_OBJECTS' DESTINATION RFC_DOKU
         IMPORTING
           WEBSERVER      = WEBSERVER
         TABLES
*          t_info_objects1 = t_info_objects1
*          t_info_objects2 = t_info_objects_ph
           T_INFO_PHIO     =  T_INFO_PHIO
         EXCEPTIONS
           SYSTEM_FAILURE        = 4
           COMMUNICATION_FAILURE = 8.
SORT T_INFO_PHIO.
LEAVE TO LIST-PROCESSING.
LOOP AT T_INFO_PHIO.
  WRITE / T_INFO_PHIO+0(233).
  WRITE / '  '.
  WRITE   T_INFO_PHIO+233(230).
ENDLOOP.





*break-point.
