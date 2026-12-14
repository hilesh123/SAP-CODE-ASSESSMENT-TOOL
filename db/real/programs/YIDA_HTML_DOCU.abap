REPORT YIDA_HTML_DOCU .
* LOIO IDES-node
PARAMETERS: TOPIC_ID     LIKE   SDOKOBJECT-OBJID
                         DEFAULT 'a9fc4f35dfe82578e10000009b38f839'.
* LOIO Tree R/3
PARAMETERS: STRUC_ID     LIKE   SDOKOBJECT-OBJID
                         DEFAULT 'e18e51341a06084de10000009b38f83b'.
*
DATA OBJECT_CLASS         LIKE  SDOKOBJECT-CLASS   VALUE 'IWB_EXTHLP'.
DATA T_CONTEXT            LIKE SDOKPROPTY OCCURS 0 WITH HEADER LINE.
DATA EXTENSION            LIKE  IWEXTEND-ID.
DATA EXTENSION_RELEASE    LIKE  IWEXTEND-REL.
DATA T_EXTENSIONS         LIKE IWEXTEND OCCURS 0.

*
  CALL FUNCTION 'IO_C_REFERENCE_EXTENSION_GET'
         IMPORTING
              EXTENSION          = EXTENSION
              EXTENSION_RELEASE  = EXTENSION_RELEASE
         TABLES
              EXTENSIONS         = T_EXTENSIONS
         EXCEPTIONS
              NO_EXTENSION_FOUND = 1
              OTHERS             = 2.
  T_CONTEXT-NAME  = 'LANGUAGE'.
  T_CONTEXT-VALUE = SY-LANGU.
  APPEND T_CONTEXT.
  T_CONTEXT-NAME  = 'RELEASE'.
  if EXTENSION_RELEASE <> space.
    T_CONTEXT-VALUE = EXTENSION_RELEASE.
  else.
    T_CONTEXT-VALUE = sy-saprl.
  endif.
  APPEND T_CONTEXT.
  T_CONTEXT-NAME  = 'IWB_COUNTRY'.
  T_CONTEXT-VALUE = SPACE.
  APPEND T_CONTEXT.
  T_CONTEXT-NAME  = 'IWB_INDUSTRY'.
  if EXTENSION <> space.
    T_CONTEXT-VALUE = EXTENSION.
  else.
    T_CONTEXT-VALUE = 'IDES'.
  endif.
  APPEND T_CONTEXT.
*
  CALL FUNCTION 'IWB_HTML_HELP_BROWSER_CALL'
         EXPORTING
           OBJECT_CLASS                = OBJECT_CLASS
             TOPIC_OBJECT_ID           = TOPIC_ID
             STRUCTURE_OBJECT_ID       = STRUC_ID
           TABLES
             CONTEXT                   = T_CONTEXT
           EXCEPTIONS
             OTHERS = 1.

* data loc_help_info       like help_info.
* data loctab_dynpselect   like dselc occurs 0.
* data loctab_dynpvaluetab like dval  occurs 0.
* loc_help_info-call      = 'H'.
* loc_help_info-menufunct =  'H_01'.
* loc_help_info-keyword    = 'IDES'.
* call function 'HELP_START'
*  exporting
*        help_infos  = loc_help_info
*  tables
*        dynpselect  =  loctab_dynpselect
*        dynpvaluetab = loctab_dynpvaluetab.
