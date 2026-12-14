REPORT Y_STRING_.

data text type string value '1245'.

if text cn'0123456789'.
  write:'contain non-numeric character'.
  endif.
