*&---------------------------------------------------------------------*
*& Report  ZBIT603_CONVERT_XML_01                                      *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zbit603_convert_xml_01                  .


START-OF-SELECTION.

* type for a position
  TYPES: BEGIN OF pos,
           number TYPE i,
           name   TYPE string,
         END OF pos.

* define a struktur that includes the header-data and that
* also includes a table of all positions
  DATA: BEGIN OF struc,
*          --- header-data ---
           header_name  TYPE char100,
           header_date  TYPE sydatum,
*          --- positions ---
           positions TYPE STANDARD TABLE OF pos,
       END OF struc.
  DATA: l_pos  TYPE pos,
        l_xml  TYPE REF TO cl_xml_document.


* fill the strukture using some demo-data
  struc-header_name = 'value for header-name'.
  struc-header_date = sy-datum.

  l_pos-number = 1.
  l_pos-name   = 'example for position 1'.
  APPEND l_pos TO struc-positions.

  l_pos-number = 2.
  l_pos-name   = 'example for position 2'.
  APPEND l_pos TO struc-positions.

* create a service objekt
  CREATE OBJECT l_xml.

* convert the complete strukture to XML
  CALL METHOD l_xml->create_with_data( dataobject = struc ).



* data is converted to XML; display the xml-document
  CALL METHOD l_xml->display.



* convert the XML to ABAP-structure
  DATA: struc2    LIKE struc.

  CALL METHOD l_xml->get_data
    CHANGING
      dataobject = struc2.

  CHECK sy-subrc = 0.
