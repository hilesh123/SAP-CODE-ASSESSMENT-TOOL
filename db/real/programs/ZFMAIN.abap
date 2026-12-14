REPORT ZFMAIN.
data: a type i value 10,
      b type i value 20,
      c type i.

CALL FUNCTION 'ZFM'
  EXPORTING
    NUM1          = a
    NUM2          = b
 IMPORTING
   RESULT        = c.

write:/ 'addition:' , c.
          .
