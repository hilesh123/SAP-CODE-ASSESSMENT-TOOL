REPORT ZDO_LOOP_WITH_EXITO8.
DATA:LV_COUNT TYPE I.

     DO 10 TIMES.
     LV_COUNT = SY-INDEX.

     "SKIP 3
     IF LV_COUNT = 3.
       CONTINUE.
       ENDIF.

      "STOP LOOP AT 7
       IF LV_COUNT = 7.
         EXIT.
         ENDIF.

 WRITE:/ LV_COUNT.
        ENDDO.
