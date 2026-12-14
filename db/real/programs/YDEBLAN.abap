REPORT YDEBLAN .
TABLES: KNA1, adrc.
Data: begin of i-kna1 occurs 20,
        adrnr like kna1-adrnr.
data: end of i-kna1.

Data: i-adrc like adrc occurs 20 with header line.

IF SY-SYSID <> 'ID3'.
  PARAMETERS: LANGUAGE LIKE adrc-langu.

* change kna1-spras (necessary for printing forms)
  UPDATE  KNA1
     SET SPRAS = LANGUAGE.
  write: / 'kna1 changed:' , sy-dbcnt.

* read customer master records
  select * from kna1
           into corresponding fields of table i-kna1.

  write: / 'debitors found:' , sy-dbcnt.

* read adress data records
  select * from adrc
            for all entries in i-kna1
            where ADDRNUMBER = I-KNA1-adrnr.
      move-corresponding adrc to i-adrc.
      i-adrc-langu = language.
      append i-adrc.
   endselect.

   write: / 'language definitions read:' , sy-dbcnt.

* change adress data records - communication language
  update  adrc from table i-adrc.


  IF SY-SUBRC <> 0.
    WRITE: / 'no debitors changed' .
  ELSE.
   WRITE: /  'debitors changed:' , sy-dbcnt.
  ENDIF.
ELSE.
  WRITE: / 'NEVER NEVER executed programs like this in ID3'.
ENDIF.
