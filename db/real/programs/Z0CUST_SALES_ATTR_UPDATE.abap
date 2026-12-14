*&---------------------------------------------------------------------*
*& Report  Z0CUST_SALES_ATTR_UPDATE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT Z0CUST_SALES_ATTR_UPDATE.
*
* WARNING: This report should only be used/run in conjunction with notes
*          986005 and 1707140.
*
*
* This report fixes the following datasources:
*  - 0CUST_SALES_ATTR in order to allow delta extraction to an ODS-object
*

TYPE-POOLS: rsaot.

DATA:
  lt_datasource TYPE TABLE OF rsaot_oltpsource,
  ls_datasource TYPE rsaot_oltpsource,
  lt_roosource TYPE TABLE OF roosource.

FIELD-SYMBOLS:
  <fs_roosource> TYPE roosource.

*
* Build table of datasources to be read
*

ls_datasource = '0CUST_SALES_ATTR'.
APPEND ls_datasource TO lt_datasource.

CHECK NOT lt_datasource[] IS INITIAL.
*
* Read 'Delivered' version of datasources
*

*Read ROOSOURCE for datasource
SELECT * FROM  roosource INTO TABLE lt_roosource
       FOR ALL ENTRIES IN lt_datasource
       WHERE  oltpsource  = lt_datasource-table_line
       AND    objvers     = rsaot_c_objvers-delivered.


LOOP AT lt_roosource ASSIGNING <fs_roosource>.
  CASE <fs_roosource>-oltpsource.

    WHEN '0CUST_SALES_ATTR'.
*Change the Delta method to NEWE
      <fs_roosource>-delta = 'NEWE'.
*Clear BASOSOURCE for compatibility reasons
      clear <fs_roosource>-basosource.
  ENDCASE.
ENDLOOP.

IF lt_roosource[] IS INITIAL.
  WRITE: 'no datasource ', ls_datasource ,' found to be updated'.
ELSE.
  UPDATE roosource FROM TABLE lt_roosource.
  IF sy-subrc = 0.
    COMMIT WORK.
    WRITE: 'Nb of entries successfully updated: ', sy-dbcnt.
  ELSE.
    ROLLBACK WORK.
    WRITE: 'Error updating datasources'.
  ENDIF.
ENDIF.
