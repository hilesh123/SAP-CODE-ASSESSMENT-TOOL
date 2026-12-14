REPORT Y_OPERATERPA.

DATA: a   TYPE i VALUE 23,
      b   TYPE i VALUE 5,
      sum TYPE i,
      sub TYPE i,
      mul TYPE i,
      div TYPE i,
      rem type i.


sum = a + b.
sub = a - b.
mul = a * b.
div = a / b.
rem = a mod b.

WRITE: / 'First Number:', a.
WRITE: / 'Second Number:', b.
ULINE.
WRITE: / 'Addition:', sum.
WRITE: / 'Subtraction:', sub.
WRITE: / 'Multiplication:', mul.
WRITE: / 'Division:', div.
write: / 'remainder:', rem.
