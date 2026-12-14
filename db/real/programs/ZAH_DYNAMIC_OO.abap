  REPORT  zah_dynamic_oo.
  TYPE-POOLS: abap.
  DATA:
    classname TYPE char30 VALUE 'LCL_NORMAL',
    method1   TYPE char30 VALUE 'GET_NAME',
    gt_par    TYPE abap_parmbind_tab,
    gs_par    LIKE LINE OF gt_par,
    oref1     TYPE REF TO object,
    dref      TYPE REF TO DATA,
    s         TYPE string.

  PARAMETERS:
    pa_class  TYPE seoclsname AS LISTBOX VISIBLE LENGTH 30
              DEFAULT 'LCL_NORMAL',
    pa_name   TYPE text30 DEFAULT sy-uname.


*---------------------------------------------------------------------*
*       CLASS lcl_normal
*---------------------------------------------------------------------*
  CLASS lcl_normal DEFINITION.
    PUBLIC SECTION.
    METHODS:
    constructor
    IMPORTING im_name TYPE text30,
      get_name
      RETURNING VALUE(re_name) TYPE text30.

    PRIVATE SECTION.
    DATA: name TYPE text30.
  ENDCLASS.                    "lcl_normal DEFINITION

*---------------------------------------------------------------------*
  CLASS lcl_normal IMPLEMENTATION.
    METHOD constructor.
      name = im_name.
    ENDMETHOD.                    "constructor

    METHOD get_name.
      re_name = name.
    ENDMETHOD.                    "get_name
  ENDCLASS.                    "lcl_normal IMPLEMENTATION


*---------------------------------------------------------------------*
*       CLASS lcl_reverse
*---------------------------------------------------------------------*
  CLASS lcl_reverse DEFINITION.
    PUBLIC SECTION.
    METHODS:
    constructor
    IMPORTING im_name TYPE text30,
      get_name
      RETURNING VALUE(re_name) TYPE text30.

    PRIVATE SECTION.
    DATA: name TYPE text30.
  ENDCLASS.                    "lcl_reverse DEFINITION

*---------------------------------------------------------------------*
  CLASS lcl_reverse IMPLEMENTATION.
    METHOD constructor.
      name = im_name.
    ENDMETHOD.                    "constructor

    METHOD get_name.
      CALL FUNCTION 'STRING_REVERSE'
      EXPORTING
        string  = name
        lang    = sy-langu
      IMPORTING
        rstring = re_name.
    ENDMETHOD.                    "get_name
  ENDCLASS.                    "lcl_reverse IMPLEMENTATION


*---------------------------------------------------------------------*
*        START-OF-SELECTION
*---------------------------------------------------------------------*
  START-OF-SELECTION.
* Objekt dynamisch erzeugen
* Create object dynamically
  GET REFERENCE OF pa_name INTO dref.
  MOVE:
  'IM_NAME' TO gs_par-name,
  'E' TO gs_par-kind,
  dref TO gs_par-VALUE.
  INSERT gs_par INTO TABLE gt_par.

  CREATE OBJECT oref1 TYPE (pa_class)
    PARAMETER-TABLE gt_par.

* Methode dynamisch aufrufen
* Call method dynamically
  GET REFERENCE OF s INTO dref.
  REFRESH gt_par.
  MOVE:
  'RE_NAME' TO gs_par-name,
  'R' TO gs_par-kind,
  dref TO gs_par-VALUE.
  INSERT gs_par INTO TABLE gt_par.

  CALL METHOD oref1->(method1)
    PARAMETER-TABLE gt_par.

  WRITE: / s.


*---------------------------------------------------------------------*
*        INITIALIZATION
*---------------------------------------------------------------------*
  INITIALIZATION.
* F llen der Dropdownliste f r die Klasse
* Einbinden einer Typgruppe zur Datendeklaration
  TYPE-POOLS: vrm.
  DATA:
    field_for_dropdown TYPE vrm_id,
    gt_values          TYPE vrm_values,
    gs_values          LIKE LINE OF gt_values.


* F r welches Feld soll die selbst-definierte Dropdownliste angezeigt
* werden?
  field_for_dropdown  = 'PA_CLASS'.


* F llen der zweispaltigen Dropdownliste
  gs_values-KEY  = 'LCL_NORMAL'.
  gs_values-TEXT = 'Normal class'(nor).
  APPEND gs_values TO gt_values.

  gs_values-KEY  = 'LCL_REVERSE'.
  gs_values-TEXT = 'Reverse class'(rev).
  APPEND gs_values TO gt_values.


*  bergeben der Informationen an einen Funktionsbaustein
  CALL FUNCTION 'VRM_SET_VALUES'
  EXPORTING
    ID     = field_for_dropdown
    values = gt_values.
