REPORT YPENNA_DEMO_SELECT_2.

PARAMETERS : P_NUM1 TYPE I,
             P_NUM2 TYPE I.


 DATA :      GV_RES TYPE I.



IF P_NUM1 IS INITIAL AND P_NUM2 IS INITIAL.

  MESSAGE 'No coreect number entereed' TYPE 'W'. "E S I, W"

ELSE.
 GV_RES = P_NUM1 + P_NUM2.
 WRITE : 'Sum od two number = ', GV_RES.
ENDIF.
