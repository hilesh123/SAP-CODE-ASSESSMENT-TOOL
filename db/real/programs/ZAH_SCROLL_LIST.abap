REPORT zah_scroll_list LINE-SIZE 120 .

NODES: spfli.

CONSTANTS:
   pos1         TYPE i VALUE  8,
   pos_city     TYPE i VALUE 20,
   pos_airpfrom TYPE i VALUE 35,
   pos_cityto   TYPE i VALUE 47,
   pos_airpto   TYPE i VALUE 62,
   pos_deptime  TYPE i VALUE 75,
   pos_arrtime  TYPE i VALUE 91,
   pos_distance TYPE i VALUE 102,
   pos_distid   TYPE i VALUE 114.

DATA:
  cf_flag,
  scroll_to TYPE i,
  scroll_area TYPE i.

TOP-OF-PAGE.
  scroll_area = pos_city - 5.
  SET LEFT SCROLL-BOUNDARY COLUMN scroll_area.

GET spfli.
  FORMAT COLOR COL_KEY.
  PERFORM change_format.
  WRITE: sy-vline, 2 spfli-carrid, AT pos1 spfli-connid.
  FORMAT COLOR COL_NORMAL.
  WRITE AT:
    pos_city spfli-cityfrom,
    pos_airpfrom spfli-airpfrom,
    pos_cityto   spfli-cityto,
    pos_airpto   spfli-airpto,
    pos_deptime  spfli-deptime,
    pos_arrtime  spfli-arrtime,
    pos_distance   spfli-distance UNIT spfli-distid,
    pos_distid spfli-distid,
    sy-linsz sy-vline.

START-OF-SELECTION.
  ULINE.

END-OF-SELECTION.
  ULINE.
* Setting status with three buttons for horizontal scrolling
  SET PF-STATUS 'SCROLL'.


AT USER-COMMAND.
  CASE sy-ucomm.
    WHEN 'CITY'.
*         Scrolling to position of cities
      scroll_to = pos_city - scroll_area.
      SCROLL LIST TO COLUMN scroll_to.
    WHEN 'TIME'.
*         Scrolling to position of times
      scroll_to = pos_deptime - scroll_area.
      SCROLL LIST TO COLUMN scroll_to.
    WHEN 'DIST'.
*         Scrolling to position of distances
      scroll_to = pos_distance - scroll_area.
      SCROLL LIST TO COLUMN scroll_to.

  ENDCASE.

*&---------------------------------------------------------------------*
*&      Form  CHANGE_FORMAT
*&---------------------------------------------------------------------*
*       change output format intensified on/off
*----------------------------------------------------------------------*
FORM change_format.
  IF cf_flag IS INITIAL.
    FORMAT INTENSIFIED OFF. cf_flag = 'X'.
  ELSE.
    FORMAT  INTENSIFIED. CLEAR cf_flag.
  ENDIF.
ENDFORM.                               " CHANGE_FORMAT
