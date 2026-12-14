REPORT YDATA_TYPES_PRGM.
data:lv_name type c length 20,
      lv_age type i,
      lv_salary type p decimals 2,
      lv_doj type d.
lv_name = 'Ravi'.
lv_age = 30.
lv_salary = 55000.
lv_doj = '20051008'.
write:/'employ detailse'.
write:/'----------------'.
write:/'name:',lv_name.
write:/'age:',lv_age.
write:/'salary:',lv_salary.
write:/'doj:',lv_doj.
