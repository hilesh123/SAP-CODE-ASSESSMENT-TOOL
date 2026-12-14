REPORT ZBUKILL .
include rhpmconst.
tables: t7pm9.
data: i_hrp1500 like hrp1500 occurs 0 with header line.
data: del_objects like hrobject occurs 0 with header line.

delete from t7pm9 where butgr = c_oed.
if sy-subrc = 0.
  commit work.
endif.

select * from hrp1500 into table i_hrp1500.
loop at i_hrp1500.
  del_objects-plvar = i_hrp1500-plvar.
  del_objects-otype = i_hrp1500-otype.
  del_objects-objid = i_hrp1500-objid.
  append del_objects.
endloop.

break-point.

  CALL FUNCTION 'RH_DELETE_OBJECT'
       EXPORTING
          PLVAR                        = '.:'
          OTYPE                        = 'BU'
*         OBJID                        =
            VTASK                        = 'D'
*         ORDER_FLG                    = 'X'
*         COMMIT_FLG                   = 'X'
*         AUTHY                        = 'X'
*         CONFIRM                      = ' '
*         DELETE_1205_WFDID            = 'X'
*         DELETE_USER_PROFILES         = 'X'
*         DELETE_DEPENDENTS            = 'X'
*         KEEP_LUPD                    =
*         WORKF_ACTV                   = 'X'
*         NO_EXCEPT_FOREIGN_DATA       = ' '
*    IMPORTING
*         CONFIRM_EXIT                 =
*    TABLES
          DEL_OBJECTS                  = del_objects
*         ILFCODE                      =
     EXCEPTIONS
*         ERROR_DURING_DELETE          = 1
*         NO_AUTHORIZATION             = 2
*         CORR_EXIT                    = 3
*         BUFFER_UPD_WITH_FOREIGN_DATA = 4
          OTHERS                       = 5.
 if sy-subrc = 0.
   commit work.
 endif.









