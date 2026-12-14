REPORT Y_CASE.
"ifelse




    "elseif

    data:lv_marks type i value 75.

    if lv_marks >= 75.
      write:'grade A'.
      elseif lv_marks >= 60.
        write:'grade B'.
        else.
          write:'grade C'.
          endif.
