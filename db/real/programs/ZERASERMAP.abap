REPORT ZERASERMAP .


* Programm zum L schen von Istdaten in MAP

tables: s952, s957, s958.

select * from s952
  where vrsio = '000'.

delete s952.

endselect.


select * from s957
  where vrsio = '000'.

delete s957.

endselect.


select * from s958
  where vrsio = '000'.

delete s958.

endselect.
