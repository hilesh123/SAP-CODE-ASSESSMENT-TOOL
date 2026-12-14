*&---------------------------------------------------------------------*
*& Report  ZCREATE_SO_FROM_EXCEL_IMPORT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZCREATE_SO_FROM_EXCEL_IMPORT.

*SET BLANK LINES OFF.

DATA: intern LIKE alsmex_tabline OCCURS 0 WITH HEADER LINE.

DATA: BEGIN OF t_record OCCURS 0,
doc_type  TYPE  auart,
sales_org TYPE  vkorg,
distrib_channel TYPE  vtweg,
division  TYPE  spart,
customer  TYPE  kunnr,
po_number   TYPE bstnk,
req_date_h  TYPE  char10, "EDATU_VBAK,
plant TYPE werks_d,
material TYPE matnr,
qty TYPE dzmeng,
*it_item type table of ZSOITEM,
END OF t_record.


DATA : BEGIN OF so_records OCCURS 0,
doc_type  TYPE  auart,
sales_org TYPE  vkorg,
distrib_channel TYPE  vtweg,
division  TYPE  spart,
customer  TYPE  kunnr,
po_number   TYPE bstnk,
*req_date_h  TYPE  char10, "EDATU_VBAK,
*PLANT TYPE WERKS_D,
it_item TYPE TABLE OF zsoitem,
END OF so_records.

DATA : BEGIN OF output_so_records OCCURS 0,
  so_number TYPE vbeln,
  doc_type  TYPE  auart,
  sales_org TYPE  vkorg,
  distrib_channel TYPE  vtweg,
  division  TYPE  spart,
  customer  TYPE  kunnr,
  po_number   TYPE bstnk,
  it_item TYPE TABLE OF zsoitem,
  message TYPE char200,
  END OF output_so_records.

*DATA : it_SO_RECORDS like SO_RECORDS occurs 0 WITH HEADER LINE,
*      WA_SO_RECORDS like SO_RECORDS.

DATA: it_record LIKE t_record OCCURS 0 WITH HEADER LINE ,
      it_record1 LIKE t_record OCCURS 0 WITH HEADER LINE.

DATA: my_it_item LIKE zsoitem OCCURS 0 WITH HEADER LINE ,
      wa_record LIKE t_record,
      wa_item TYPE zsoitem.

DATA : my_material TYPE matnr,
      my_qty TYPE dzmeng,
       my_plant TYPE werks_d,
       my_item_fileds TYPE i VALUE 0,
       my_doc_type TYPE auart.
DATA : my_message TYPE char200,
      my_so_number TYPE vbeln,
      msg TYPE char300,
      temp_date type char8.
DATA : so_item TYPE i,
      currentrow TYPE i.
       so_item = 10.
       DATA : col_count TYPE i,
              count TYPE i,
             item_count TYPE i VALUE 0,
             rowsfromexcel TYPE i.
CONSTANTS : doc_type TYPE c LENGTH 2 VALUE 'NB',
            i_begin_col TYPE i VALUE '1',
            i_begin_row TYPE i VALUE '2',
            i_end_col TYPE i VALUE '50',
            i_end_row TYPE i VALUE '50'.
DATA: wa_prev_record LIKE t_record,
      wa_curr_record LIKE t_record ."wa_record.
DATA : it_so_records LIKE so_records OCCURS 0 WITH HEADER LINE,
      wa_so_records LIKE so_records.
DATA : change_type TYPE i.
DATA : it_output_so_records LIKE output_so_records OCCURS 0 WITH HEADER LINE,
      wa_output_so_records LIKE output_so_records.

PARAMETER: filename LIKE rlgrap-filename.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR filename .

CALL FUNCTION 'F4_FILENAME'
 EXPORTING
   program_name        = syst-cprog
   dynpro_number       = syst-dynnr
   field_name          = ' '
 IMPORTING
   file_name           = filename .

*AT SELECTION-SCREEN.
*  sy-lsind = '2'.
*  NEW-PAGE PRINT OFF.
*  SET BLANK LINES OFF.
*NEW-PAGE NO-TOPOFPAGE LINE-COUNT 2.
CALL FUNCTION 'ALSM_EXCEL_TO_INTERNAL_TABLE'
 EXPORTING
    filename                      = filename
    i_begin_col                   = i_begin_col
    i_begin_row                   = i_begin_row
    i_end_col                     = i_end_col
    i_end_row                     = i_end_row
  TABLES
    intern                        = intern
 EXCEPTIONS
   inconsistent_parameters       = 1
   upload_ole                    = 2
   OTHERS                        = 3  .

IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.


SORT intern BY row col.
READ TABLE intern INDEX 1.
*currentrow = intern-row.
CLEAR it_record[].

START-OF-SELECTION.

LOOP AT intern.
*    if intern-row ne currentrow.
*      append it_record.
*      clear it_record.
*      currentrow = intern-row.
*    endif.
*ON CHANGE OF intern-row.
*append it_record.
*endon.

  currentrow = intern-row.
  ON CHANGE OF currentrow.
  IF currentrow > 1.
    APPEND it_record.
*    clear :it_record-it_item[].
*    clear  my_plant.
  ENDIF.
  ENDON.


CASE intern-col.
      WHEN '0001'.
        it_record-doc_type = intern-value.
      WHEN '0002'.
        it_record-sales_org = intern-value.
      WHEN '0003'.
        it_record-distrib_channel  = intern-value.
      WHEN '0004'.
        it_record-division = intern-value.
      WHEN '0005'.
        it_record-customer = intern-value.
      WHEN '0006'.
        it_record-po_number  = intern-value.
      WHEN '0007'.
        it_record-material = intern-value.
*        it_record-req_date_h = intern-value.
      WHEN '0008'.
        it_record-qty = intern-value.
      WHEN '0009'.
*        it_record-material = intern-value.
        it_record-req_date_h = intern-value.
       WHEN '0010'.
        it_record-plant = intern-value.
        my_plant = intern-value.
*         it_record-qty = intern-value.
      ENDCASE.


ENDLOOP.
  APPEND it_record.
  SORT it_record BY customer po_number.
it_record1[] = it_record[].



*TOP-OF-PAGE.


LOOP AT it_record1[] INTO wa_record.
CALL FUNCTION 'CONVERSION_EXIT_AUART_INPUT'
  EXPORTING
    input         = wa_record-doc_type
 IMPORTING
   output        = my_doc_type.


  IF wa_prev_record-customer = wa_record-customer AND
           wa_prev_record-po_number = wa_record-po_number.

   wa_item-material = wa_record-material.
   wa_item-qty = wa_record-qty.
   wa_item-plant = wa_record-plant.

*   CALL FUNCTION 'CONVERSION_EXIT_SDATE_INPUT'
*     EXPORTING
*       input         = wa_record-req_date_h
*    IMPORTING
*      output        = wa_item-req_date.
*   wa_item-req_date = wa_record-req_date_h.

CALL FUNCTION 'ZCONVERT_DATE_TO_INTERNAL'
    EXPORTING
      UNAME                      = sy-uname
      DATE_EXTERNAL_FORMAT       = wa_record-req_date_h
    IMPORTING
      DATE_INTERNAL_FORMAT       = temp_date.

   wa_item-req_date = temp_date .

   DELETE TABLE it_so_records FROM wa_so_records.
  ELSE.
   CLEAR: wa_so_records-it_item.
   wa_so_records-doc_type = my_doc_type. "wa_record-doc_type.
   wa_so_records-sales_org = wa_record-sales_org.
   wa_so_records-distrib_channel = wa_record-distrib_channel.
   wa_so_records-division = wa_record-division.
   wa_so_records-customer = wa_record-customer.
   wa_so_records-po_number = wa_record-po_number.
*   wa_item-req_date = wa_record-req_date_h.
*     CALL FUNCTION 'CONVERSION_EXIT_SDATE_INPUT'
*     EXPORTING
*       input         = wa_record-req_date_h
*    IMPORTING
*      output        = wa_item-req_date.
   CALL FUNCTION 'ZCONVERT_DATE_TO_INTERNAL'
    EXPORTING
      UNAME                      = sy-uname
      DATE_EXTERNAL_FORMAT       = wa_record-req_date_h
    IMPORTING
      DATE_INTERNAL_FORMAT       = temp_date.

   wa_item-req_date = temp_date .
   wa_item-plant = wa_record-plant.
   wa_item-material = wa_record-material.
   wa_item-qty = wa_record-qty.
  ENDIF.
   APPEND wa_item TO wa_so_records-it_item.
   APPEND wa_so_records TO it_so_records.
   wa_prev_record = wa_record.
     clear wa_record.
ENDLOOP.
*IF it_so_records[] IS NOT INITIAL.
*  DESCRIBE TABLE it_so_records LINES count.
*  WRITE: count, ' SO will be created'.
*ENDIF.

*// Create Sales Order :


*TOP-OF-PAGE.
IF it_so_records[] IS NOT INITIAL.
  CLEAR : wa_so_records.

  LOOP AT it_so_records INTO wa_so_records.
    CALL FUNCTION 'ZCREATESO_SD101' " IN BACKGROUND TASK DESTINATION 'NONE' "Does not pass input back. Hence Saving in Db table.
     EXPORTING
       doc_type              = wa_so_records-doc_type
       sales_org             = wa_so_records-sales_org
       distrib_channel       = wa_so_records-distrib_channel
       division              = wa_so_records-division
       customer              = wa_so_records-customer
     IMPORTING
       sonumber              = my_so_number
       message               = my_message
     TABLES
       in_soitem             = wa_so_records-it_item.

    IF my_so_number IS NOT INITIAL.
      wa_output_so_records-so_number = my_so_number.
      wa_output_so_records-doc_type = wa_so_records-doc_type.
      wa_output_so_records-sales_org = wa_so_records-sales_org.
      wa_output_so_records-distrib_channel = wa_so_records-distrib_channel.
      wa_output_so_records-division = wa_so_records-division.
      wa_output_so_records-customer = wa_so_records-customer.
      wa_output_so_records-it_item = wa_so_records-it_item.
      wa_output_so_records-message = my_message.

      APPEND wa_output_so_records TO it_output_so_records.
      CLEAR wa_output_so_records.
      CONCATENATE my_so_number my_message INTO msg SEPARATED BY space.
    ELSE.
      wa_output_so_records-doc_type = wa_so_records-doc_type.
      wa_output_so_records-sales_org = wa_so_records-sales_org.
      wa_output_so_records-distrib_channel = wa_so_records-distrib_channel.
      wa_output_so_records-division = wa_so_records-division.
      wa_output_so_records-customer = wa_so_records-customer.
      wa_output_so_records-it_item = wa_so_records-it_item.
      wa_output_so_records-message = my_message.

      APPEND wa_output_so_records TO it_output_so_records.
      CLEAR wa_output_so_records.
      CONCATENATE ' ' my_message INTO msg SEPARATED BY space.
    ENDIF.
    CLEAR : my_so_number, my_message.
  ENDLOOP.
ENDIF.


  END-OF-SELECTION.

DESCRIBE TABLE it_record LINES rowsfromexcel. " excel input records
WRITE: rowsfromexcel ,'Lines found from excel'.
NEW-LINE.
*WRITE: 'After Processing'.
* WRITE:/ 'begin..'.
  DESCRIBE TABLE it_output_so_records LINES count.
  NEW-LINE.
*  WRITE: MSG, ' - ', count, ' SO created'.
  ULINE.
  BACK.
  WRITE:/  count, 'SO Records processed'.
  ULINE.
  NEW-LINE.
  NEW-LINE.
  LOOP AT it_output_so_records INTO wa_output_so_records.
    WRITE:/ 'Record ' , sy-tabix , wa_output_so_records-message.
    WRITE:/ wa_output_so_records-so_number,
            wa_output_so_records-doc_type,
            wa_output_so_records-sales_org,
            wa_output_so_records-distrib_channel,
            wa_output_so_records-division,
            wa_output_so_records-customer.
            CLEAR wa_item.
            LOOP AT wa_output_so_records-it_item INTO wa_item.
              WRITE:/ 'Item ' , sy-tabix , ':' ,wa_item-material , wa_item-qty , wa_item-plant, wa_item-req_date. " wa_item-itm_number ,
            ENDLOOP.
            CLEAR : wa_output_so_records.
            ULINE.
  ENDLOOP.
