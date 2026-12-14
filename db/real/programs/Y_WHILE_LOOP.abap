REPORT Y_WHILE_LOOP.

data: lv_num type i value 0.
while lv_num < 10.
 lv_num = lv_num + 1.

 "skip number 5
 if lv_num = 5.
   continue.
   endif.

  "stop loop when numberis 8
   if lv_num = 8.
     exit.
     endif.

     write:/ lv_num.
     endwhile.
