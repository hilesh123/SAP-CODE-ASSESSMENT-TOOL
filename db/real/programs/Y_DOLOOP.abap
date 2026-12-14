REPORT Y_DOLOOP.

data: lv_count type i.

do 20 times.

  lv_count = sy-index.

  "skip
  if lv_count = 10.
    continue.
    endif.

    if lv_count = 5.
    continue.
    endif.

    "stop loop at 7
    if lv_count = 20.
      exit.
      endif.

      write: / lv_count.
      enddo.
