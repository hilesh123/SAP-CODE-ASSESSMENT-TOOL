REPORT ZCASE_PRGM_24.

PARAMETERS:p_day TYPE i.
CASE p_day.
  WHEN 1.
    WRITE:'MONDAY'.
    WHEN 2.
      WRITE:'TUESDAY'.
      WHEN 3.
        WRITE:'WEDNESDAY'.
        WHEN 4.
          WRITE:'THURSDAY'.
          WHEN 5.
            WRITE:'FIRDAY'.
            WHEN 6.
              WRITE:'SATURDAY'.
              WHEN 7.
                WRITE:'SUNDAY'.
                WHEN OTHERS.
                  WRITE:'INVALID DAY NUMBER'.
                  ENDCASE.
