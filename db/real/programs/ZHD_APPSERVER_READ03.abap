REPORT zhd_appserver_read03.

 PARAMETERS: pa_file TYPE string DEFAULT '/usr/sap/tmp/kna1data.txt' LOWER CASE.


DATA: lv_line    TYPE string,
      lv_id      TYPE char10,
      lv_country TYPE char2,
      lv_name    TYPE char30,
      lv_city    TYPE char20,
      lv_pin     TYPE char10,
      lv_code    TYPE char10.

* DATA:lv_line TYPE string.

 OPEN DATASET pa_file FOR INPUT IN TEXT MODE ENCODING DEFAULT.

IF sy-subrc EQ 0.

WRITE:/ 'file opened successfully'.
SKIP.

"x`x`Print column headers

  WRITE: / 'ID',
          13 'Country',
          17 'Name',
          38 'City',
          55 'PIN',
          63 'Code'.
  ULINE.



DO.
CLEAR:lv_line.
READ DATASET pa_file INTO lv_line.
IF sy-subrc <> 0.
EXIT.
ENDIF.
 SPLIT lv_line AT '#' INTO lv_id
                              lv_country
                              lv_name
                              lv_city
                              lv_pin
                              lv_code.



  WRITE: / lv_id,
            13 lv_country,
            17 lv_name,
            38 lv_city,
            55 lv_pin,
            63 lv_code.


WRITE: / lv_line.
ENDDO.
SKIP.
WRITE:/ 'read file is completed'.
ELSE.
WRITE:/ 'file opened failed'.
ENDIF.
CLOSE DATASET pa_file.


*
*REPORT zhd_appserver_read03.
*
*PARAMETERS: pa_file TYPE string DEFAULT '/usr/sap/tmp/knaldata.txt' LOWER CASE.
*
*DATA: lv_line    TYPE string,
*      lv_id      TYPE char10,
*      lv_country TYPE char2,
*      lv_name    TYPE char30,
*      lv_city    TYPE char20,
*      lv_pin     TYPE char10,
*      lv_code    TYPE char10.
*
*OPEN DATASET pa_file FOR INPUT IN TEXT MODE ENCODING DEFAULT.
*
*IF sy-subrc EQ 0.
*  WRITE:/ 'file opened successfully'.
*  SKIP.
*
*
*  WRITE: / 'ID',
*          12 'Country',
*          22 'Name',
*          48 'City',
*          70 'PIN',
*          80 'Code'.
*  ULINE.
*
*  DO.
*    CLEAR: lv_line, lv_id, lv_country, lv_name, lv_city, lv_pin, lv_code.
*    READ DATASET pa_file INTO lv_line.
*    IF sy-subrc <> 0.
*      EXIT.
*    ENDIF.
*
*    " Split the raw line by '#' into individual column fields
*    SPLIT lv_line AT '#' INTO lv_id
*                              lv_country
*                              lv_name
*                              lv_city
*                              lv_pin
*                              lv_code.
*
*    " Print each field aligned precisely under the column headers
*    WRITE: / lv_id,
*            12 lv_country,
*            22 lv_name,
*            48 lv_city,
*            70 lv_pin,
*            80 lv_code.
*  ENDDO.
*
*  SKIP.
*  ULINE.
*  WRITE:/ 'read file is completed'.
*
*  CLOSE DATASET pa_file.
*ELSE.
*  WRITE:/ 'file opened failed'.
*ENDIF.
