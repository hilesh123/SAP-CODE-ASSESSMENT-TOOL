REPORT ZCURSOR.


TYPES: BEGIN OF ty_t001,
         bukrs TYPE bukrs, " BUKRS = Company Code
         butxt TYPE butxt, " BUTXT = Name of the Company
         ort01 TYPE ort01, " ORT01 = City
         land1 TYPE land1, " LAND1 = Country Key
         waers TYPE waers, " WAERS = Currency Key
       END OF ty_t001.

DATA: gt_t001 TYPE STANDARD TABLE OF ty_t001, " Company Table
      gs_t001 TYPE ty_t001. " Company Work Area

TYPES: BEGIN OF ty_knb1,
         kunnr TYPE kunnr, " KUNNR = Customer No
         bukrs TYPE bukrs, " BUKRS = Company Code
         akont TYPE akont, " AKONT = Reconciliation Account
       END OF ty_knb1.

DATA: gt_knb1 TYPE STANDARD TABLE OF ty_knb1, " Customer Table
      gs_knb1 TYPE ty_knb1. " Customer Work Area

DATA: gv_bukrs TYPE bukrs. " BUKRS = Company Code

DATA: lv_field TYPE string, " Clicked Field Name
      lv_value TYPE string, " Clicked Field Value
      lv_line  TYPE i.      " Clicked Line Number

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
  SELECT-OPTIONS: s_bukrs FOR gv_bukrs. " Select Company Code
SELECTION-SCREEN END OF BLOCK b1.

START-OF-SELECTION.
  " Get Company Data from T001
  SELECT bukrs butxt ort01 land1 waers
    FROM t001
    INTO TABLE gt_t001
    WHERE bukrs IN s_bukrs.

END-OF-SELECTION.
  IF NOT gt_t001 IS INITIAL.
    WRITE: /5 'Company Code', 15 'Comp Name', 40 'City', 70 'COUNTRY', 80 'Currency'.
    ULINE.
    LOOP AT gt_t001 INTO gs_t001.
      WRITE: /5  gs_t001-bukrs, " Company Code
              15 gs_t001-butxt, " Company Name
              40 gs_t001-ort01, " City
              70 gs_t001-land1, " Country
              80 gs_t001-waers. " Currency
      HIDE: gs_t001. " Save for Double Click
      CLEAR gs_t001.
    ENDLOOP.
  ENDIF.

AT LINE-SELECTION.
  " GET CURSOR - User Ekkada Click Chesado Telusukovadam
  GET CURSOR FIELD lv_field
             VALUE lv_value
             LINE  lv_line.

  WRITE: / 'Clicked Field:', lv_field.
  WRITE: / 'Clicked Value:', lv_value.
  WRITE: / 'Clicked Line:', lv_line.
  ULINE.

  CASE sy-lsind.
    WHEN 1.
      " Get Customers for Clicked Company Code from KNB1
      SELECT kunnr bukrs akont
        FROM knb1
        INTO TABLE gt_knb1
        WHERE bukrs = gs_t001-bukrs. " BUKRS = Company Code

      WRITE: / 'Customers for Company:', gs_t001-bukrs.
      ULINE.
      LOOP AT gt_knb1 INTO gs_knb1.
        WRITE: / gs_knb1-kunnr, " Customer No
                 gs_knb1-bukrs, " Company Code
                 gs_knb1-akont. " Reconciliation Account
        CLEAR gs_knb1.
      ENDLOOP.
  ENDCASE.
