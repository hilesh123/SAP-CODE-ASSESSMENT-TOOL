REPORT ZELIMENTRY_PRGM08.
data:lv_name type c length 20,
      lv_age type i,
      lv_salary type i,
      lv_doj type d.

lv_name = 'Ravi'.
lv_age = 21.
lv_salary = 80000.
lv_doj = '20261026'.

write:/'employ details:'.
write:/'--------------'.
write:/'name = ',lv_name.
write:/'age = ',lv_age.
write:/'salary = ',lv_salary.
write:/'doj = ',lv_doj.
