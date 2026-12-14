REPORT ZDS400_BUF_EX1_SOL .

data: it_dd09l like standard table of DD09L.
data: it_t005  like standard table of T005.
data: it_t100  like standard table of T100.
data: it_zbuf1 like standard table of ZDS400_BUF1.

* 1st selection:
* not buffered according to technical settings =>DB
SELECT * FROM DD09L INTO TABLE IT_DD09L WHERE TABNAME = 'T000'.

* 2nd selection:
* fully buffered according to technical settings => buffer
SELECT * FROM T005 INTO TABLE IT_T005 WHERE LAND1 = 'GE'.

* 3rd selection:
* generic buffered with 3 key fields and all are specified => buffer
SELECT * FROM ZDS400_BUF1 INTO TABLE IT_ZBUF1 WHERE
        EBELN = '0000000001' AND EBELP = 10.

* 4th selection:
* 2nd key field EBELN is missing => DB
SELECT * FROM ZDS400_BUF1 INTO TABLE IT_ZBUF1 WHERE
        EBELP = 10 AND ETENR = 100.

* 5th selection:
* all key fields are specified => buffer
SELECT * FROM ZDS400_BUF1 INTO TABLE IT_ZBUF1 WHERE
        EBELN = '0000000001' AND EBELP = 10 AND ETENR = 100.

* 6th selection:
* 3rd key field EBELP is missing => DB
SELECT * FROM ZDS400_BUF1 INTO TABLE IT_ZBUF1 WHERE
        EBELN = '0000000001'.

* 7th selection:
* BYPASSING BUFFER explicitly used => DB
SELECT * FROM ZDS400_BUF1 INTO TABLE IT_ZBUF1 BYPASSING BUFFER
        WHERE EBELN = '0000000001' AND EBELP = 10 AND ETENR = 100.

* 8th selection:
* ORDER BY not with primary key => DB
SELECT * FROM T005 INTO TABLE IT_T005 WHERE LAND1 = 'GE'
         ORDER BY ADDRS.

* 9th selection:
* ORDER BY with primary key => buffer
SELECT * FROM T005 INTO TABLE IT_T005 WHERE LAND1 = 'GE'
         ORDER BY PRIMARY KEY.

* 10th selection:
* table is single record buffered, but no SELECT SINGLE => DB
SELECT * FROM T100 INTO TABLE IT_T100
          WHERE SPRSL = 'D'
          AND ARBGB = 'BUS_ROUTING'
          AND MSGNR = '000'.

WRITE: 'FINISHED'.
