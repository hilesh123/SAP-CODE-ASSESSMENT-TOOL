REPORT ZCRP_JOINS_1.


TYPES: BEGIN OF ty_structure,
         " t001 is company codes
         butxt TYPE t001-butxt,
         ort01 TYPE t001-ort01,
         land1 TYPE t001-land1,
         waers TYPE t001-waers,
         spras TYPE t001-spras,

         " kna1 is customer master data
         kunnr TYPE kna1-kunnr,
         name1 TYPE kna1-name1,
         regio TYPE kna1-regio,
         pstlz TYPE kna1-pstlz,
       END OF ty_structure.


data: it_structure type standard table of ty_structure,
wa_structure type ty_structure.

data : lv_land type t001-land1.
select-options : s_land for lv_land.

select
t001~butxt
t001~ort01
t001~land1
t001~waers
t001~spras

kna1~kunnr
kna1~name1
kna1~regio
kna1~pstlz

*from t001 inner join kna1
*on t001~land1 = kna1~land1
*into table it_structure
*up to 40 rows
*where t001~land1 in s_land.

from t001 left outer join kna1
on t001~land1 = kna1~land1
into table it_structure
up to 40 rows
where t001~land1 in s_land.



IF SY-SUBRC EQ 0.
 DATA LV_COUNT TYPE I.
 DESCRIBE TABLE IT_structure lines lv_count.

 ULINE.
  WRITE: / 'No of records' COLOR 4, LV_COUNT.
  ULINE.


  LOOP AT IT_structure into wa_structure.
    WRITE: /
            wa_structure-butxt,
            wa_structure-ort01,
           wa_structure-land1,
            wa_structure-kunnr,
            wa_structure-name1,
            wa_structure-regio,
            wa_structure-pstlz.
   ENDLOOP.

ELSE.
  MESSAGE 'No records found' TYPE 'I'.
ENDIF.
