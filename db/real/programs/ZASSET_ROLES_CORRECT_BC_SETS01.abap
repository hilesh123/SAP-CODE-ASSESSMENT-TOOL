*&---------------------------------------------------------------------*
*& Report  ZASSET_ROLES_CORRECT_BC_SETS01
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZASSET_ROLES_CORRECT_BC_SETS01.
DATA lv_bln TYPE xfeld.

**********************************************************************
* Determine if EAM Roles Switch EAM_SFWS_UI1_AROLES is switched ON,
* if switched OFF exit from this report
**********************************************************************

CALL METHOD cl_eam_switch_check=>eam_sfws_ui1_aroles
  RECEIVING
    rv_active = lv_bln.

IF lv_bln EQ ''.

  WRITE 'Asset Roles Switch is not ON therefore BC sets cannot be activated '.

  EXIT.

ENDIF.


**************************************************************************
* Correct Customizing entries if switch EAM_SFWS_UI1_AROLES is switched ON
**************************************************************************

**********************************************************************
* Correct Switch BC set EP-PCT_EAM_EA_01_POWL_V_TYPE_S

DATA lt_powl_type TYPE TABLE OF powl_type.
DATA ls_powl_type LIKE LINE OF lt_powl_type.

DATA lt_powl_type_desc TYPE TABLE OF powl_type_t.
DATA ls_powl_type_desc LIKE LINE OF lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_CONFIRMATIONS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_CONF_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_CONFIRMATIONS'.
ls_powl_type_desc-description = 'Confirmations'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_EQUIPMENTS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_EQUIPMENTS'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_EQUIPMENTS'.
ls_powl_type_desc-description = 'Equipment'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_FUNCTIONAL_LOCATIONS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_FUNC_LOCS'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_FUNCTIONAL_LOCATIONS'.
ls_powl_type_desc-description = 'Functional Locations'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_MAINTENANCE_ITEMS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_MITEMS'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_MAINTENANCE_ITEMS'.
ls_powl_type_desc-description = 'Maintenance Items'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type = 'MP_MAINTENANCE_PLANS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_MPLANS'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_MAINTENANCE_PLANS'.
ls_powl_type_desc-description = 'Maintenance Plans'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_MEASURING_POINTS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_MPOINTS'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_MEASURING_POINTS'.
ls_powl_type_desc-description = 'Measuring Points'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_NOTIFICATIONS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_NOTIF_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_NOTIFICATIONS'.
ls_powl_type_desc-description = 'Notifications'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_NOTIFICATIONS_REPORTEDBYME'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_NOTIF_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_NOTIFICATIONS_REPORTEDBYME'.
ls_powl_type_desc-description = 'Notifications Reported by Me'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_NOTIFICATION_TASKS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_TASK_GEN'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_NOTIFICATION_TASKS'.
ls_powl_type_desc-description = 'Notification Tasks'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_OPERATIONS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_OPERATIONS_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_OPERATIONS'.
ls_powl_type_desc-description = 'Operations'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_OPERATIONS_REPORTEDBYME'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_OPERATIONS_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_OPERATIONS_REPORTEDBYME'.
ls_powl_type_desc-description = 'Operations Reported by Me'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_ORDERS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_ORDER_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_ORDERS'.
ls_powl_type_desc-description = 'Orders'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_ORDERS_REPORTEDBYME'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_ORDER_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_ORDERS_REPORTEDBYME'.
ls_powl_type_desc-description = 'Orders Reported by Me'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_PURCHASE_ORDERS'.
ls_powl_type-feeder = 'CL_MMPUR_UI_FEEDER_PO'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_PURCHASE_ORDERS'.
ls_powl_type_desc-description = 'Purchase Orders'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_TASK_LISTS'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_TASK_LISTS'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_TASK_LISTS'.
ls_powl_type_desc-description = 'Task Lists'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MP_WARRANTY_MONITOR'.
ls_powl_type-feeder = 'CL_RPLM_MP_POWL_WARRANTY'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MP_WARRANTY_MONITOR'.
ls_powl_type_desc-description = 'Warranty Monitor'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MS_CONFIRMATIONS'.
ls_powl_type-feeder = 'CL_RPLM_MS_POWL_CONF_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MS_CONFIRMATIONS'.
ls_powl_type_desc-description = 'Confirmations'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MS_NOTIFICATIONS'.
ls_powl_type-feeder = 'CL_RPLM_MS_POWL_NOTIF_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MS_NOTIFICATIONS'.
ls_powl_type_desc-description = 'Notifications'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MS_NOTIFICATIONS_REPORTEDBYME'.
ls_powl_type-feeder = 'CL_RPLM_MS_POWL_NOTIF_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MS_NOTIFICATIONS_REPORTEDBYME'.
ls_powl_type_desc-description = 'Notifications Reported by Me'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MS_NOTIFICATION_TASKS'.
ls_powl_type-feeder = 'CL_RPLM_MS_POWL_TASK_GEN'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MS_NOTIFICATION_TASKS'.
ls_powl_type_desc-description = 'Notification Tasks'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MS_OPERATIONS'.
ls_powl_type-feeder = 'CL_RPLM_MS_POWL_OPERATIONS_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MS_OPERATIONS'.
ls_powl_type_desc-description = 'Operations'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MS_OPERATIONS_REPORTEDBYME'.
ls_powl_type-feeder = 'CL_RPLM_MS_POWL_OPERATIONS_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MS_OPERATIONS_REPORTEDBYME'.
ls_powl_type_desc-description = 'Operations Reported by Me'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MT_MY_NOTIFICATIONS_NEW'.
ls_powl_type-feeder = 'CL_RPLM_MT_POWL_NOTIF_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MT_MY_NOTIFICATIONS_NEW'.
ls_powl_type_desc-description = 'Notifications Reported by Me'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MT_NOTIFICATIONS_NEW'.
ls_powl_type-feeder = 'CL_RPLM_MT_POWL_NOTIF_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MT_NOTIFICATIONS_NEW'.
ls_powl_type_desc-description = 'Notifications'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MT_NOTIFICATIONS_REPORTEDBYME'.
ls_powl_type-feeder = 'CL_RPLM_QIMT_POWL_NOTIF_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MT_NOTIFICATIONS_REPORTEDBYME'.
ls_powl_type_desc-description = 'Notifications Reported by Me'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MT_NOTIFICATION_TASKS'.
ls_powl_type-feeder = 'CL_RPLM_QIMT_POWL_TASK_GEN'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MT_NOTIFICATION_TASKS'.
ls_powl_type_desc-description = 'Notifiation Tasks'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MT_NOTIFICATION_TASKS_NEW'.
ls_powl_type-feeder = 'CL_RPLM_MT_POWL_TASK_GEN'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MT_NOTIFICATION_TASKS_NEW'.
ls_powl_type_desc-description = 'Notifiation Tasks'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MT_OPERATIONS'.
ls_powl_type-feeder = 'CL_RPLM_QIMT_POWL_ORDER_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MT_OPERATIONS'.
ls_powl_type_desc-description = 'Operations'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MT_OPERATIONS_REPORTED_BY_ME'.
ls_powl_type-feeder = 'CL_RPLM_QIMT_POWL_ORDER_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MT_OPERATIONS_REPORTED_BY_ME'.
ls_powl_type_desc-description = 'Operations Reported by Me'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

CLEAR ls_powl_type.
CLEAR ls_powl_type_desc.

ls_powl_type-type =  'MT_ORDERS_REPORTEDBYME'.
ls_powl_type-feeder = 'CL_RPLM_QIMT_POWL_ORDER_PM'.
APPEND ls_powl_type TO lt_powl_type.

ls_powl_type_desc-spras ='E'.
ls_powl_type_desc-type = 'MT_ORDERS_REPORTEDBYME'.
ls_powl_type_desc-description = 'Orders/Operations Reported by Me'.
APPEND ls_powl_type_desc TO lt_powl_type_desc.

***Correction of Switch BC EP-PCT_EAM_EA_01_POWL_V_TYPE_S Complete****
**********************************************************************


**********************************************************************
* Correct Switch BC set EP-PCT-EAM_EA_01-VC_FPB_PERS-C

* Correct View V_FPB_PERSAPPL

DATA lt_persapp TYPE TABLE OF fpb_persappl.
DATA ls_persapp LIKE LINE OF lt_persapp.

DATA lt_persapp_text TYPE TABLE OF fpb_persapplt.
DATA ls_persapp_text LIKE LINE OF lt_persapp_text.

CLEAR ls_persapp_text.
CLEAR ls_persapp.

ls_persapp-applid = 'OPS-EAM-OBJECT'.
ls_persapp-parent_app = 'OPS-EAM'.
APPEND ls_persapp TO lt_persapp.

ls_persapp_text-applid = 'OPS-EAM-OBJECT'.
ls_persapp_text-langu = 'E'.
ls_persapp_text-appltext = 'EAM Roles object'.
APPEND ls_persapp_text TO lt_persapp_text.

CLEAR ls_persapp_text.
CLEAR ls_persapp.

ls_persapp-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_persapp-parent_app = 'OPS-EAM'.
APPEND ls_persapp TO lt_persapp.

ls_persapp_text-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_persapp_text-langu = 'E'.
ls_persapp_text-appltext = ''.
APPEND ls_persapp_text TO lt_persapp_text.

CLEAR ls_persapp_text.
CLEAR ls_persapp.

ls_persapp-applid = 'OPS-MP-POWL-OVERVIEW	 '.
ls_persapp-parent_app = 'OPS-EAM'.
APPEND ls_persapp TO lt_persapp.

ls_persapp_text-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_persapp_text-langu = 'E'.
ls_persapp_text-appltext = ''.
APPEND ls_persapp_text TO lt_persapp_text.

CLEAR ls_persapp_text.
CLEAR ls_persapp.

ls_persapp-applid = 'OPS-MS-POWL'.
ls_persapp-parent_app = 'OPS-EAM'.
APPEND ls_persapp TO lt_persapp.

ls_persapp_text-applid = 'OPS-MS-POWL'.
ls_persapp_text-langu = 'E'.
ls_persapp_text-appltext = ''.
APPEND ls_persapp_text TO lt_persapp_text.

CLEAR ls_persapp_text.
CLEAR ls_persapp.

ls_persapp-applid = 'OPS-MT-POWL-OVERVIEW	'.
ls_persapp-parent_app = 'OPS-EAM'.
APPEND ls_persapp TO lt_persapp.

ls_persapp_text-applid = 'OPS-MT-POWL-OVERVIEW'.
ls_persapp_text-langu = 'E'.
ls_persapp_text-appltext = ''.
APPEND ls_persapp_text TO lt_persapp_text.

* Correct View V_FPB_PERSAPPLFL

DATA lt_fpb_persapplfld TYPE TABLE OF fpb_persapplfld.
DATA ls_fpb_persapplfld LIKE LINE OF lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OBJECT'.
ls_fpb_persapplfld-fieldname = 'AUART'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'AUFART'.
ls_fpb_persapplfld-memid =  'AAT'.
ls_fpb_persapplfld-memid_to = 'AAT'.
ls_fpb_persapplfld-memid_set = 'AAT'.
ls_fpb_persapplfld-resolve = ''.
ls_fpb_persapplfld-reftab = 'T003O'.
ls_fpb_persapplfld-reffld = 'AUART'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OBJECT'.
ls_fpb_persapplfld-fieldname = 'QMART'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'QMART'.
ls_fpb_persapplfld-memid =  'QMR'.
ls_fpb_persapplfld-memid_to = 'QMR'.
ls_fpb_persapplfld-memid_set = 'QMR'.
ls_fpb_persapplfld-resolve = ''.
ls_fpb_persapplfld-reftab = 'TQ80'.
ls_fpb_persapplfld-reffld = 'QMART'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OBJECT'.
ls_fpb_persapplfld-fieldname = 'WARRANTYEXPIRYTIMEFRAME'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'S'.
ls_fpb_persapplfld-comptype = 'RPLM_TD_MP_WARRANTY_TIMEFRAME'.
ls_fpb_persapplfld-reftab = 'RPLM_TS_MT_PERS_OBJLIST'.
ls_fpb_persapplfld-reffld = 'WARRANTY_TIMEFRAME'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OL'.
ls_fpb_persapplfld-fieldname = 'AUART'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'AUFART'.
ls_fpb_persapplfld-memid =  'AAT'.
ls_fpb_persapplfld-memid_to = 'AAT'.
ls_fpb_persapplfld-memid_set = 'AAT'.
ls_fpb_persapplfld-resolve = ''.
ls_fpb_persapplfld-reftab = 'T003O'.
ls_fpb_persapplfld-reffld = 'AUART'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OL'.
ls_fpb_persapplfld-fieldname = 'DAYSINFUTURE'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'S'.
ls_fpb_persapplfld-comptype = 'RPLM_TD_QIMT_NOTIF_PM_DIF'.
ls_fpb_persapplfld-resolve = ''.
ls_fpb_persapplfld-reftab = 'RPLM_TS_MT_PERS_OBJLIST'.
ls_fpb_persapplfld-reffld = 'DAYSINFUTURE'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OL'.
ls_fpb_persapplfld-fieldname = 'DAYSINPAST'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'S'.
ls_fpb_persapplfld-comptype = 'RPLM_TD_QIMT_NOTIF_PM_DATE_DIP'.
ls_fpb_persapplfld-resolve = ''.
ls_fpb_persapplfld-reftab = 'RPLM_TS_MT_PERS_OBJLIST'.
ls_fpb_persapplfld-reffld = 'DAYSINPAST'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OL'.
ls_fpb_persapplfld-fieldname = 'PRIOK'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'S'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'PRIOK'.
ls_fpb_persapplfld-resolve = ''.
ls_fpb_persapplfld-reftab = 'RIHQMEL_LIST'.
ls_fpb_persapplfld-reffld = 'PRIOK'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OL'.
ls_fpb_persapplfld-fieldname = 'QMART'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'QMART'.
ls_fpb_persapplfld-memid =  'QMR'.
ls_fpb_persapplfld-memid_to = 'QMR'.
ls_fpb_persapplfld-memid_set = 'QMR'.
ls_fpb_persapplfld-resolve = ''.
ls_fpb_persapplfld-reftab = 'TQ80'.
ls_fpb_persapplfld-reffld = 'QMART'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OL'.
ls_fpb_persapplfld-fieldname = 'STATUS'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'RPLM_TV_MT_OBJLIST_STATUS'.
ls_fpb_persapplfld-reftab = 'RPLM_TS_MT_PERS_OBJLIST'.
ls_fpb_persapplfld-reffld = 'STATUS'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-OL'.
ls_fpb_persapplfld-fieldname = 'TIME_FRAME'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'S'.
ls_fpb_persapplfld-comptype = 'RPLM_TV_MT_OBJLIST_TIME_FRAME'.
ls_fpb_persapplfld-reftab = 'RPLM_TS_MT_PERS_OBJLIST'.
ls_fpb_persapplfld-reffld = 'TIME_FRAME'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-ORDER_AER'.
ls_fpb_persapplfld-fieldname = 'AUART'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'S'.
ls_fpb_persapplfld-comptype = 'AUART'.
ls_fpb_persapplfld-memid =  'AAT'.
ls_fpb_persapplfld-memid_to = 'AAT'.
ls_fpb_persapplfld-resolve = ''.
ls_fpb_persapplfld-reftab = 'T003O'.
ls_fpb_persapplfld-reffld = 'AUART'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-ORDER_AER'.
ls_fpb_persapplfld-fieldname = 'ITEM_CAT'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'S'.
ls_fpb_persapplfld-comptype = 'POSTP'.
ls_fpb_persapplfld-reftab = 'RESBD'.
ls_fpb_persapplfld-reffld = 'POSTP'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-EAM-ORDER_AER'.
ls_fpb_persapplfld-fieldname = 'STGE_LOC'.
ls_fpb_persapplfld-fill_help = 'X'.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'N'.
ls_fpb_persapplfld-sgl_flag = 'S'.
ls_fpb_persapplfld-comptype = 'LGORT_D'.
ls_fpb_persapplfld-reftab = 'RESBD'.
ls_fpb_persapplfld-reffld = 'LGORT'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_fpb_persapplfld-fieldname = 'DEFAULT_QUERY'.
ls_fpb_persapplfld-fill_help = ''.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'M'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'POWL_QUERY_TY'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_fpb_persapplfld-fieldname = 'LAYOUT'.
ls_fpb_persapplfld-fill_help = ''.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'M'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'POWL_LAYOUT_TY'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_fpb_persapplfld-fieldname = 'DEFAULT_QUERY'.
ls_fpb_persapplfld-fill_help = ''.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'M'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'POWL_QUERY_TY'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_fpb_persapplfld-fieldname = 'LAYOUT'.
ls_fpb_persapplfld-fill_help = ''.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'M'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'POWL_LAYOUT_TY'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-MT-POWL-OVERVIEW'.
ls_fpb_persapplfld-fieldname = 'DEFAULT_QUERY'.
ls_fpb_persapplfld-fill_help = ''.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'M'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'POWL_QUERY_TY'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

CLEAR ls_fpb_persapplfld.

ls_fpb_persapplfld-applid = 'OPS-MT-POWL-OVERVIEW'.
ls_fpb_persapplfld-fieldname = 'LAYOUT'.
ls_fpb_persapplfld-fill_help = ''.
ls_fpb_persapplfld-hier_flag = 'N'.
ls_fpb_persapplfld-int_flag = 'M'.
ls_fpb_persapplfld-sgl_flag = 'M'.
ls_fpb_persapplfld-comptype = 'POWL_LAYOUT_TY'.
APPEND ls_fpb_persapplfld TO lt_fpb_persapplfld.

***Correction of Switch BC EP-PCT-EAM_EA_01-VC_FPB_PERS-C Complete****
**********************************************************************

**********************************************************************
* Correct Switch BC Set EP-PCT-EAM_EA_01-VC_PERSMAIN-C

DATA lt_fpb_dialog TYPE TABLE OF fpb_dialog.
DATA ls_fpb_dialog LIKE LINE OF lt_fpb_dialog.

DATA lt_fpb_dialog_text TYPE TABLE OF fpb_dialogt.
DATA ls_fpb_dialog_text LIKE LINE OF lt_fpb_dialog_text.

ls_fpb_dialog-dialogid = 'DIA_MT_OBJECT'.
APPEND  ls_fpb_dialog TO lt_fpb_dialog.

ls_fpb_dialog_text-langu = 'D'.
ls_fpb_dialog_text-dialogid = 'DIA_MT_OBJECT'.
ls_fpb_dialog_text-diatext = 'Instandhaltungsrollen Objekt'.
APPEND  ls_fpb_dialog_text TO lt_fpb_dialog_text.

* Correct View V_FPB_PERSTAB

DATA lt_fpb_perstab TYPE TABLE OF fpb_perstab.
DATA ls_fpb_perstab LIKE LINE OF lt_fpb_perstab.

DATA lt_fpb_perstab_text TYPE TABLE OF fpb_perstabt.
DATA ls_fpb_perstab_text LIKE LINE OF lt_fpb_perstab_text.

ls_fpb_perstab-dialogid = 'DIA_MT_OBJECT'.
ls_fpb_perstab-tabid = 00.
APPEND ls_fpb_perstab TO lt_fpb_perstab.

ls_fpb_perstab_text-dialogid = 'DIA_MT_OBJECT'.
ls_fpb_perstab_text-tabid = 00.
ls_fpb_perstab_text-langu = 'E'.
ls_fpb_perstab_text-tabtext = 'Data'.
APPEND ls_fpb_perstab_text TO lt_fpb_perstab_text.

* Correct View V_FPB_PERSARR

DATA lt_fpb_persarr TYPE TABLE OF fpb_persarr.
DATA ls_fpb_persarr LIKE LINE OF lt_fpb_persarr.

DATA lt_fpb_persarrt TYPE TABLE OF fpb_persarrt.
DATA ls_fpb_persarrt LIKE LINE OF lt_fpb_persarrt.

ls_fpb_persarr-dialogid = 'DIA_MT_OBJECT'.
ls_fpb_persarr-tabid = 00.
ls_fpb_persarr-arrid = 00.
APPEND ls_fpb_persarr TO lt_fpb_persarr.

ls_fpb_persarrt-dialogid = 'DIA_MT_OBJECT'.
ls_fpb_persarrt-tabid = 00.
ls_fpb_persarrt-arrid = 00.
ls_fpb_persarrt-langu = 'E'.
ls_fpb_persarrt-arrtext = 'Data'.
APPEND ls_fpb_persarrt TO lt_fpb_persarrt.

* Correct View V_FPB_PERSFIELDS

DATA lt_fpb_persdialog TYPE TABLE OF fpb_persdialog.
DATA ls_fpb_persdialog LIKE LINE OF lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_OBJECT'.
ls_fpb_persdialog-applid = 'OPS-EAM-OBJECT'.
ls_fpb_persdialog-fieldname = 'AUART'.
ls_fpb_persdialog-dialogfieldpos = 1.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 0.
ls_fpb_persdialog-arrid = 0.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_OBJECT'.
ls_fpb_persdialog-applid = 'OPS-EAM-OBJECT'.
ls_fpb_persdialog-fieldname = 'QMART'.
ls_fpb_persdialog-dialogfieldpos = 2.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 0.
ls_fpb_persdialog-arrid = 0.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_OBJECT'.
ls_fpb_persdialog-applid = 'OPS-EAM-OBJECT'.
ls_fpb_persdialog-fieldname = 'WARRANTYEXPIRYTIMEFRAME'.
ls_fpb_persdialog-dialogfieldpos = 3.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 0.
ls_fpb_persdialog-arrid = 0.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_OBJLIST'.
ls_fpb_persdialog-applid = 'OPS-EAM-OL'.
ls_fpb_persdialog-fieldname = 'AUART'.
ls_fpb_persdialog-dialogfieldpos = 1.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 0.
ls_fpb_persdialog-arrid = 0.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_OBJLIST'.
ls_fpb_persdialog-applid = 'OPS-EAM-OL'.
ls_fpb_persdialog-fieldname = 'DAYSINFUTURE'.
ls_fpb_persdialog-dialogfieldpos = 6.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 0.
ls_fpb_persdialog-arrid = 0.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_OBJLIST'.
ls_fpb_persdialog-applid = 'OPS-EAM-OL'.
ls_fpb_persdialog-fieldname = 'DAYSINPAST'.
ls_fpb_persdialog-dialogfieldpos = 5.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 0.
ls_fpb_persdialog-arrid = 0.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_OBJLIST'.
ls_fpb_persdialog-applid = 'OPS-EAM-OL'.
ls_fpb_persdialog-fieldname = 'QMART'.
ls_fpb_persdialog-dialogfieldpos = 2.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 0.
ls_fpb_persdialog-arrid = 0.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_OBJLIST'.
ls_fpb_persdialog-applid = 'OPS-EAM-OL'.
ls_fpb_persdialog-fieldname = 'STATUS'.
ls_fpb_persdialog-dialogfieldpos = 3.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 0.
ls_fpb_persdialog-arrid = 0.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_ORDER_AER'.
ls_fpb_persdialog-applid = 'OPS-EAM'.
ls_fpb_persdialog-fieldname = 'GSBER'.
ls_fpb_persdialog-dialogfieldpos = 4.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 1.
ls_fpb_persdialog-arrid = 1.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_ORDER_AER'.
ls_fpb_persdialog-applid = 'OPS-EAM'.
ls_fpb_persdialog-fieldname = 'WERKS'.
ls_fpb_persdialog-dialogfieldpos = 2.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 1.
ls_fpb_persdialog-arrid = 1.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_ORDER_AER'.
ls_fpb_persdialog-applid = 'OPS-EAM-ORDER_AER'.
ls_fpb_persdialog-fieldname = 'AUART'.
ls_fpb_persdialog-dialogfieldpos = 1.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 1.
ls_fpb_persdialog-arrid = 1.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_ORDER_AER'.
ls_fpb_persdialog-applid = 'OPS-EAM-ORDER_AER'.
ls_fpb_persdialog-fieldname = 'ITEM_CAT'.
ls_fpb_persdialog-dialogfieldpos = 5.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 1.
ls_fpb_persdialog-arrid = 1.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

ls_fpb_persdialog-dialogid = 'DIA_MT_ORDER_AER'.
ls_fpb_persdialog-applid = 'OPS-EAM-ORDER_AER'.
ls_fpb_persdialog-fieldname = 'STGE_LOC'.
ls_fpb_persdialog-dialogfieldpos = 3.
ls_fpb_persdialog-tech_flag = ''.
ls_fpb_persdialog-input_flag = 'X'.
ls_fpb_persdialog-tabid = 1.
ls_fpb_persdialog-arrid = 1.
APPEND ls_fpb_persdialog TO lt_fpb_persdialog.

***Correction of Switch BC EP-PCT-EAM_EA_01-VC_PERSMAIN-C Complete****
**********************************************************************

**********************************************************************
* Correct Switch BC Set EP-PCT_EAM_EA_POWL_V_QUERY_R_S

DATA lt_powl_query_rol TYPE TABLE OF powl_query_rol.

DATA ls_powl_query_rol LIKE LINE OF lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_powl_query_rol-query = 'MP_EQUIPMENTS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_EQUIPMENTS'.
ls_powl_query_rol-cat_sequence = 2.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 2.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_powl_query_rol-query = 'MP_FUNCTIONAL_LOCATIONS'..
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_FUNCTIONAL_LOCATIONS'.
ls_powl_query_rol-cat_sequence = 1.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 1.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_powl_query_rol-query = 'MP_MAINTENANCE_ITEMS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_MAINTENANCE_ITEMS'.
ls_powl_query_rol-cat_sequence = 6.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 6.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_powl_query_rol-query = 'MP_MAINTENANCE_PLANS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_MAINTENANCE_PLANS'.
ls_powl_query_rol-cat_sequence = 5.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 5.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_powl_query_rol-query = 'MP_MEASURING_POINTS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_MEASURING_POINTS'.
ls_powl_query_rol-cat_sequence = 4.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 4.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_powl_query_rol-query = 'MP_TASK_LISTS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_TASK_LISTS'.
ls_powl_query_rol-cat_sequence = 7.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 7.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-MASTERDATA'.
ls_powl_query_rol-query = 'MP_WARRANTY_MONITOR'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_WARRANTY_MONITOR'.
ls_powl_query_rol-cat_sequence = 3.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 3.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MP_CONFIRMATIONS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_CONFIRMATIONS'.
ls_powl_query_rol-cat_sequence = 5.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 8.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MP_NOTIFICATIONS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_NOTIFICATIONS'.
ls_powl_query_rol-cat_sequence = 3.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 5.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MP_NOTIFICATIONS_REPORTEDBYME'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_NOTIFICATIONS'.
ls_powl_query_rol-cat_sequence = 3.
ls_powl_query_rol-cat_query_seq = 2.
ls_powl_query_rol-tabs_query_seq = 6.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MP_NOTIFICATION_TASKS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_NOTIFICATION_TASKS'.
ls_powl_query_rol-cat_sequence = 4.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 7.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MP_OPERATIONS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_OPERATIONS'.
ls_powl_query_rol-cat_sequence = 1.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 1.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MP_OPERATIONS_REPORTEDBYME'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_OPERATIONS'.
ls_powl_query_rol-cat_sequence = 1.
ls_powl_query_rol-cat_query_seq = 2.
ls_powl_query_rol-tabs_query_seq = 2.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MP_ORDERS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_ORDERS'.
ls_powl_query_rol-cat_sequence = 2.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 3.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MP_ORDERS_REPORTEDBYME'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_ORDERS'.
ls_powl_query_rol-cat_sequence = 2.
ls_powl_query_rol-cat_query_seq = 2.
ls_powl_query_rol-tabs_query_seq = 4.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MP-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MP_PURCHASE_ORDERS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MP_PURCHASE_ORDERS'.
ls_powl_query_rol-cat_sequence = 6.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 9.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MS-POWL'.
ls_powl_query_rol-query = 'MS_CONFIRMATIONS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_CONFIRMATIONS'.
ls_powl_query_rol-cat_sequence = 4.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 6.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MS-POWL'.
ls_powl_query_rol-query = 'MS_NOTIFICATIONS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_NOTIFICATIONS'.
ls_powl_query_rol-cat_sequence = 2.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 3.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MS-POWL'.
ls_powl_query_rol-query = 'MS_NOTIFICATIONS_REPORTEDBYME'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_NOTIFICATIONS'.
ls_powl_query_rol-cat_sequence = 2.
ls_powl_query_rol-cat_query_seq = 2.
ls_powl_query_rol-tabs_query_seq = 4.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MS-POWL'.
ls_powl_query_rol-query = 'MS_NOTIFICATION_TASKS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_NOTIFICATION_TASKS'.
ls_powl_query_rol-cat_sequence = 3.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 5.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MS-POWL'.
ls_powl_query_rol-query = 'MS_OPERATIONS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_OPERATIONS'.
ls_powl_query_rol-cat_sequence = 1.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 1.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MS-POWL'.
ls_powl_query_rol-query = 'MS_OPERATIONS_REPORTEDBYME'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_OPERATIONS'.
ls_powl_query_rol-cat_sequence = 1.
ls_powl_query_rol-cat_query_seq = 2.
ls_powl_query_rol-tabs_query_seq = 2.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MT-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MT_CONFIRMATIONS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_CONFIRMATIONS'.
ls_powl_query_rol-cat_sequence = 4.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 6.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MT-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MT_MY_NOTIFICATIONS_NEW'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_NOTIFICATIONS'.
ls_powl_query_rol-cat_sequence = 2.
ls_powl_query_rol-cat_query_seq = 2.
ls_powl_query_rol-tabs_query_seq = 4.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MT-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MT_NOTIFICATIONS_NEW'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_NOTIFICATIONS'.
ls_powl_query_rol-cat_sequence = 2.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 2.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MT-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MT_NOTIFICATION_TASKS_NEW'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_NOTIFICATION_TASKS'.
ls_powl_query_rol-cat_sequence = 3.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 5.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MT-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MT_OPERATIONS'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_OPERATIONS'.
ls_powl_query_rol-cat_sequence = 1.
ls_powl_query_rol-cat_query_seq = 1.
ls_powl_query_rol-tabs_query_seq = 1.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

CLEAR ls_powl_query_rol.

ls_powl_query_rol-applid = 'OPS-MT-POWL-OVERVIEW'.
ls_powl_query_rol-query = 'MT_OPERATIONS_REPORTEDBYME'.
ls_powl_query_rol-active = 'X'.
ls_powl_query_rol-category = 'MT_OPERATIONS'.
ls_powl_query_rol-cat_sequence = 1.
ls_powl_query_rol-cat_query_seq = 2.
ls_powl_query_rol-tabs_query_seq = 3.
APPEND ls_powl_query_rol TO lt_powl_query_rol.

***Correction of Switch BC EP-PCT_EAM_EA_POWL_V_QUERY_R_S Complete****
**********************************************************************

**********************************************************************
*     Modify all Customizing Entries
**********************************************************************

* Modify entries for EP-PCT_EAM_EA_01_POWL_V_TYPE_S
MODIFY    powl_type            FROM TABLE lt_powl_type.
MODIFY    powl_type_t          FROM TABLE lt_powl_type_desc.

* Modify entries for EP-PCT-EAM_EA_01-VC_FPB_PERS-C
MODIFY    fpb_persappl         FROM TABLE lt_persapp.
MODIFY    fpb_persapplt        FROM TABLE lt_persapp_text.
MODIFY    fpb_persapplfld      FROM TABLE lt_fpb_persapplfld.

* Modify entries for EP-PCT-EAM_EA_01-VC_PERSMAIN-C
MODIFY    fpb_dialog           FROM TABLE lt_fpb_dialog.
MODIFY    fpb_dialogt          FROM TABLE lt_fpb_dialog_text.
MODIFY    fpb_perstab          FROM TABLE lt_fpb_perstab.
MODIFY    fpb_perstabt         FROM TABLE lt_fpb_perstab_text.
MODIFY    fpb_persarr          FROM TABLE lt_fpb_persarr.
MODIFY    fpb_persarrt         FROM TABLE lt_fpb_persarrt.
MODIFY    fpb_persdialog       FROM TABLE lt_fpb_persdialog.

* Modify entries for BC EP-PCT_EAM_EA_POWL_V_QUERY_R_S
MODIFY    powl_query_rol       FROM TABLE lt_powl_query_rol.
