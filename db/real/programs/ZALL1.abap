
REPORT ZALL1.
types: begin of ty_t001,
  bukrs type t001-bukrs,
  butxt type t001-butxt,
  ort01 type t001-ort01,
  end of ty_t001.
  data : it_t001 type table of ty_t001,
        wa_t001 type ty_t001.
SELECT BUKRS BUTXT ORT01 FROM T001 INTO TABLE IT_T001 UP TO 10 ROWS.
* Download the data to application server
OPEN DATASET 'SPT' IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
LOOP AT IT_T001 INTO WA_T001.
  TRANSFER WA_T001 TO 'SPT'.
ENDLOOP.
CLOSE DATASET 'SPT'.
