REPORT  zah_fs_type_casting.

TYPES: BEGIN OF st_date,
          year(4) TYPE n,
          month(2) TYPE n,
          day(2) TYPE n,
        END OF st_date.

FIELD-SYMBOLS <fs1> TYPE st_date.

ASSIGN sy-datum TO <fs1> CASTING.

WRITE : / <fs1>-year, <fs1>-month, <fs1>-day.


**************************************************
FIELD-SYMBOLS: <fs2> TYPE ANY,
               <fs_year> TYPE st_date-year,
               <fs_month> TYPE st_date-month,
               <fs_day> TYPE st_date-day.

ASSIGN sy-datum TO <fs2> CASTING TYPE st_date.

ASSIGN COMPONENT 1 OF STRUCTURE <fs2> TO <fs_year>.
ASSIGN COMPONENT 2 OF STRUCTURE <fs2> TO <fs_month>.
ASSIGN COMPONENT 3 OF STRUCTURE <fs2> TO <fs_day>.

WRITE : / <fs_year>, <fs_month>, <fs_day>.
