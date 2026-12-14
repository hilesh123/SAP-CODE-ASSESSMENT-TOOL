REPORT YIDA_IMPORT_INFO_OBJECTS MESSAGE-ID YI
                                LINE-SIZE 255 NO STANDARD PAGE HEADING.
*=======================================================================
INCLUDE YIINFDAT.                   "data
INCLUDE YIINFFRM.                   "forms


*=======================================================================
END-OF-SELECTION.
FORMAT COLOR COL_BACKGROUND.
* import info from docu server
  PERFORM READ_IDES_INFO_OBJECTS_RFC.
* logical objects : scripts -------------------------------------------
  PERFORM APPEND_T_OBJECTS_LO.
  CHECK SY-SUBRC IS INITIAL.
* physical objects : only entries highest release ---------------------
  PERFORM SORT_T_INFO_OBJECTS_PH.
* update processes: AIO-name , LO_Object_Id ---------------------------
  LEAVE TO LIST-PROCESSING.
  PERFORM UPDATE_PROC_1.
* read processes again from database for manual changes of AIO name ---
  PERFORM UPDATE_PROC_2.
* read processes again from database: update title , status -----------
  PERFORM UPDATE_PROC_3.
* insert new language versions
  PERFORM   INSERT_PROC_1.


*=======================================================================
TOP-OF-PAGE.
ULINE.
WRITE AT 2(12) TEXT-PRO COLOR 2.
WRITE AT  (7)  TEXT-LAN COLOR 2.
WRITE AT  (20) TEXT-NAM COLOR 2.
WRITE AT  (32) TEXT-OID COLOR 2.
ULINE.
