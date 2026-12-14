REPORT Y_TEST.


data: a type i value 2,
      b type i value 4,
      c type i value 0.

write: / 'first number:',a.
write: / 'second number:',b.
write: / 'third number:',c.
uline.

if a = b.
write: / 'a is equal to b'.
endif.

if a <> b.
write: / 'a is not equal to b'.
endif.

if a <= b.
write: / 'a is less than or equal to b'.
endif.

if a >= b.
write: / 'a is grater than or equal to b'.
endif.

if a > b.
write: / 'a is grater than b'.
endif.

if a < b.
write: / 'a is less than b'.
endif.

if a between c and b.
write: / 'a is between c and b'.
endif.
