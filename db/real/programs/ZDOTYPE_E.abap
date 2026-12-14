*****           Implementation of object type ZDOTYPE_E            *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      PLVAR LIKE PLOGI-PLVAR,
      OBJID LIKE PLOGI-OBJID,
      EVENTTYPEID LIKE PLOGI-OBJID,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD ZUNLOCK_DIALOG CHANGING CONTAINER.
DATA:   zobjid LIKE plogi-objid.

if sy-uname = 'RUNYON'.
  break-point.
endif.
*swc_create_object object-eventtype 'PDOTYPE_D' eventtype_key.
swc_get_element container 'OBJID' zobjid.


CALL FUNCTION 'RH_EVENT_LOCK'
   EXPORTING
        plvar                   = object-key-plvar
         ev_id                   = object-key-objid
*         ev_id                   = zobjid
        lock                    = ' '
          MODE                    = 'X'
   EXCEPTIONS
        no_plvar                = 2
        no_event                = 3
        event_not_found         = 4
        room_reservation        = 5
        event_histo             = 6
        no_i1026                = 7
        event_cancelled         = 8
        more_than_one_i1026     = 9
        event_locked            = 10
        event_already_locked    = 11
        event_already_unlocked  = 12
        no_update_authorization = 13
        error_during_update     = 14
        no_insert_authorization = 15
        error_during_insert     = 16
        no_authority            = 17
        no_eventtype_found      = 18
        OTHERS                  = 19.

*set exceptions
 CASE sy-subrc.
   WHEN 0.
   WHEN 1.  exit_return 1001 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
   WHEN 2.  exit_return 1002 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
   WHEN 3.  exit_return 1003 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
   WHEN 4.
     exit_return 1004 object-key-objid object-key-plvar sy-msgv3
                                                        sy-msgv4.
  WHEN 5.  exit_return 1005 object-key-objid sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 6.  exit_return 1006 object-key-objid sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 7.  exit_return 1007 object-key-objid sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 8.  exit_return 1008 object-key-objid sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 9.  exit_return 1009 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 10. exit_return 1010 object-key-objid sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 11. exit_return 1011 object-key-objid sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 12. exit_return 1012 object-key-objid sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 13. exit_return 1013 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 14. exit_return 1014 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 15. exit_return 1015 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 16. exit_return 1016 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 17. exit_return 1017 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN 18. exit_return 1018 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  WHEN OTHERS. exit_return 1019 sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDCASE.
END_METHOD.
