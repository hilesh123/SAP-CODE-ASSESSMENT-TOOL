*&---------------------------------------------------------------------*
*& Report  ZBIT603_CONVERT_XML_03                                      *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zbit603_convert_xml_03                  .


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
        l_xml  TYPE REF TO cl_xml_document.

  DATA: root_node        TYPE REF TO if_ixml_node.
  DATA: header_node      TYPE REF TO if_ixml_node.
  DATA: positions_node   TYPE REF TO if_ixml_node.
  DATA: item_node        TYPE REF TO if_ixml_node.
*  data: root_node TYPE REF TO if_ixml_node.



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
  root_node = l_xml->create_simple_element( name = 'root' ).

* convert the header to XML. Create the elements manually.
* The header will be included as sub-element of this root-element.

* create the element: root/header
  CALL METHOD l_xml->create_simple_element
    EXPORTING
      name     = 'header'
      parent   = root_node
    RECEIVING
      new_node = header_node.
* create the element: root/header/header_name
  CALL METHOD l_xml->set_data
    EXPORTING
      name        = 'header_name'
      dataobject  = header-header_name
      parent_node = header_node.
* create the element: root/header/header_date
  CALL METHOD l_xml->set_data
    EXPORTING
      name        = 'header_date'
      dataobject  = header-header_date
      parent_node = header_node.

* convert the positions to XML (as sub-elements of 'root')

* create the element: root/positions
  CALL METHOD l_xml->create_simple_element
    EXPORTING
      name     = 'positions'
      parent   = root_node
    RECEIVING
      new_node = positions_node.

  LOOP AT positions INTO l_pos.
*   create the element: root/positions/item
    CALL METHOD l_xml->create_simple_element
      EXPORTING
        name     = 'item'
        parent   = positions_node
      RECEIVING
        new_node = item_node.
*   create the element: root/positions/item/number
    CALL METHOD l_xml->set_data
      EXPORTING
        name        = 'number'
        dataobject  = l_pos-number
        parent_node = item_node.
*   create the element: root/positions/item/number
    CALL METHOD l_xml->set_data
      EXPORTING
        name        = 'name'
        dataobject  = l_pos-name
        parent_node = item_node.
  ENDLOOP.



* data is converted to XML; display the XML-document
  CALL METHOD l_xml->display( ).



* convert the XML to ABAP-structure
  DATA: positions2      LIKE positions.
  DATA: header2         LIKE header.
  DATA: node            TYPE REF TO if_ixml_node.
  DATA: positions_index TYPE i.

  CLEAR: root_node.
  CLEAR: header_node.
  CLEAR: positions_node.
  CLEAR: item_node.

*- get the root
  CALL METHOD l_xml->find_node
    EXPORTING
      name   = 'root'
*     ROOT   =
    RECEIVING
      node   = root_node.


*- get value: root/header/header_name
  CALL METHOD l_xml->find_node
    EXPORTING
      name = 'header/header_name'
      root = root_node
    RECEIVING
      node = node.
  CALL METHOD l_xml->get_node_data
    EXPORTING
      node       = node
    IMPORTING
      dataobject = header2-header_name.

*- get value: root/header/header_date
  CALL METHOD l_xml->find_node
    EXPORTING
      name = 'header/header_date'
      root = root_node
    RECEIVING
      node = node.
  CALL METHOD l_xml->get_node_data
    EXPORTING
      node       = node
    IMPORTING
      dataobject = header2-header_date.

*- get node positions: root/positions
  CALL METHOD l_xml->find_node
    EXPORTING
      name = 'positions'
      root = root_node
    RECEIVING
      node = positions_node.

* loop for all children: /root/positions/item
  positions_index = 0.
  CALL METHOD l_xml->get_node_child
    EXPORTING
      node       = positions_node
      index      = positions_index
    RECEIVING
      child_node = item_node.

  WHILE item_node IS BOUND.

    CLEAR: l_pos.

*-- get value: root/positions/item/number
    CALL METHOD l_xml->find_node
      EXPORTING
        name = 'number'
        root = item_node
      RECEIVING
        node = node.
    CALL METHOD l_xml->get_node_data
      EXPORTING
        node       = node
      IMPORTING
        dataobject = l_pos-number.

*-- get value: root/positions/item/name
    CALL METHOD l_xml->find_node
      EXPORTING
        name = 'name'
        root = item_node
      RECEIVING
        node = node.
    CALL METHOD l_xml->get_node_data
      EXPORTING
        node       = node
      IMPORTING
        dataobject = l_pos-name.

    APPEND l_pos TO positions2.

    ADD 1 TO positions_index.
    CALL METHOD l_xml->get_node_child
      EXPORTING
        node       = positions_node
        index      = positions_index
      RECEIVING
        child_node = item_node.

  ENDWHILE.

  CHECK sy-subrc = 0.
