REPORT Y_CASE_PARAMETERS.

parameters:p_day type i.
skip.
case p_day.
  when 1.
    write:'monday'.
      when 2.
    write:'tuesday'.
      when 3.
    write:'wednesday'.
      when 4.
    write:'thusday'.
      when 5.
    write:'friday'.
      when 6.
    write:'saturady'.
      when 7.
    write:'sunday'.
    when others.
      write:'invalid number'.
      endcase.


      skip.

     parameters:p_yrars type i.
case p_yrars.
    when 1.
    write:'2026'.
endcase.
