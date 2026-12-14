*&---------------------------------------------------------------------*
*& Report  ZBIT603_CONVERT_XML_02                                      *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zbit603_convert_xml_02                  .


START-OF-SELECTION.

* type for a position
  TYPES: BEGIN OF pos,
           number TYPE i,
           name   TYPE string,
         END OF pos.

* table for the positions
  DATA: positions TYPE TABLE OF pos.

* header-data
  DATA: BEGIN OF header,
           header_name  TYPE char100,
           header_date  TYPE sydatum,
        END OF header.

  DATA: l_pos  TYPE pos,
        l_node TYPE REF TO if_ixml_node,
        l_xml  TYPE REF TO cl_xml_document.


* fill header and positions using some demo-data
  header-header_name = 'value for header-name'.
  header-header_date = sy-datum.

  l_pos-number = 1.
  l_pos-name   = 'example for position 1'.
  APPEND l_pos TO positions.

  l_pos-number = 2.
  l_pos-name   = 'example for position 2'.
  APPEND l_pos TO positions.

* create a service objekt
  CREATE OBJECT l_xml.

* create a XML-root-element (well formed!)
  l_node = l_xml->create_simple_element( name = 'root' ).

* convert the header to XML. Pass the root-element (l_node) as parameter
* The header will be included as sub-element of this root-element.
  CALL METHOD l_xml->set_data( parent_node = l_node
    name = 'HEADER'
    dataobject = header ) .
* convert the positions to XML (as sub-elements of 'root')
  CALL METHOD l_xml->set_data( parent_node = l_node
    name = 'positions'
    dataobject = positions ) .



* data is converted to XML; display the XML-document
  CALL METHOD l_xml->display( ).



* convert the XML to ABAP-structure
  DATA: positions2     LIKE positions.
  DATA: header2        LIKE header.
  DATA: header_node    TYPE REF TO if_ixml_node.
  DATA: positions_node TYPE REF TO if_ixml_node.

*- get the header-values
  CALL METHOD l_xml->find_node
    EXPORTING
      name   = 'HEADER'
*     ROOT   =
    RECEIVING
      node   = header_node
      .

  CALL METHOD l_xml->get_node_data
    EXPORTING
      node       = header_node
    IMPORTING
      dataobject = header2
*     RETCODE    =
      .
  CHECK sy-subrc = 0.

*- get the positions-values
  CALL METHOD l_xml->find_node
    EXPORTING
      name   = 'positions'
*     ROOT   =
    RECEIVING
      node   = positions_node
      .

  CALL METHOD l_xml->get_node_data
    EXPORTING
      node       = positions_node
    IMPORTING
      dataobject = positions2
*     RETCODE    =
      .
  CHECK sy-subrc = 0.
