REPORT ZELEMENTARY_PROG.

"step 1: Declare elementary data type
DATA : lv_name type c length 20,
       lv_age type i,
       lv_salary type i,
       lv_doj type d,
       lv_state type c.

"step 2: Assign value
lv_name = 'sharu'.
lv_age = 22.
lv_salary = 15000.
lv_doj = '20260915'.
lv_state = 'karnataka'.

"step 3: Display value on the screen

write:/'Employee details'.
uline.
write:/'name:',lv_name.
write:/'age:',lv_age.
write:/'salary:',lv_salary.
write:/'doj:',lv_doj.
