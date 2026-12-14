*&---------------------------------------------------------------------*
*& Report  ZAH_AUTH_GRP_FOR_TABLE
*& This report enters an authority group for a table so
*& that logging via SCU3 works.
*&---------------------------------------------------------------------*

REPORT  zah_auth_grp_for_table.

TABLES: tddat.
PARAMETERS:
  pa_table TYPE dd02l-tabname DEFAULT 'ZCARGO',
  pa_class TYPE tddat-cclass DEFAULT 'SA' .  "same as for SPFLI etc.

tddat-tabname = pa_table.
tddat-cclass = pa_class.

MODIFY tddat.

WRITE: sy-dbcnt.
