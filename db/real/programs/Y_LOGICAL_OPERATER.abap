REPORT Y_LOGICAL_OPERATER.

data: a type i value 7,
      b type i value 7,
      c type i value 6.


if 7 = 7.
write: / '7 = 7'.
endif.

if a <> b.
write: / 'a <> b'.
endif.

if a < b.
write: / 'a < b'.
endif.

if a > b.
write: / 'a > b'.
endif.

if a <= b.
write: / 'a <= b'.
endif.

if a >= b.
write: / 'a >= b'.
endif.

if a between c and b.
write: / 'a between c and b'.
endif.
