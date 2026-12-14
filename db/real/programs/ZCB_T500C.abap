REPORT Zcb_T500C.
PARAMETERS LAND(2).
TABLES: T500C.
delete from T500C client specified
               WHERE LAND1 = LAND
          and   waers = 'DEM'.

COMMIT WORK.
