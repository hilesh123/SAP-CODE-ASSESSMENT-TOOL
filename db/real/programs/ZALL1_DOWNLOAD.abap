REPORT ZALL1_DOWNLOAD.

types: begin of ty_t001,
  bukrs type t001-bukrs,
  butxt type t001-butxt,
  ort01 type t001-ort01,
  end of ty_t001.
  data : it_t001 type table of ty_t001,
        wa_t001 type ty_t001.

OPEN DATASET 'SPT' IN TEXT MODE FOR INPUT ENCODING DEFAULT.
DO.
  READ DATASET 'SPT' INTO WA_T001.
  IF SY-SUBRC = 0.
    APPEND WA_T001 TO IT_T001.
  ELSE.
    EXIT.
  ENDIF.
ENDDO.
CLOSE DATASET 'SPT'.
* Display the output.
LOOP AT IT_T001 INTO WA_T001.
  WRITE:/ WA_T001-BUKRS, WA_T001-BUTXT, WA_T001-ORT01.
ENDLOOP.
