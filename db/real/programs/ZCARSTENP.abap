*&---------------------------------------------------------------------*
*& Report  ZCARSTENP
*&---------------------------------------------------------------------*
REPORT Z_TEST_TCUCH.

DATA lt_MARC TYPE MARC OCCURS 0 WITH HEADER LINE.

DATA: yes VALUE 'X'.

SELECT marc~matnr marc~werks

INTO CORRESPONDING FIELDS OF TABLE LT_MARC

FROM mara INNER JOIN marc

ON mara~matnr EQ marc~matnr

WHERE mara~xchpf EQ space

AND marc~xchpf EQ yes.

LOOP AT LT_MARC.

write: / lt_marc-matnr, lt_marc-werks.

ENDLOOP.
