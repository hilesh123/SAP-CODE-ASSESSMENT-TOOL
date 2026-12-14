
************************************************************************
*Reporte "Evolucion de cc-nominas - ALV"          (ZARCEC00ALV)        *
************************************************************************
REPORT zarcec00alv LINE-SIZE 600 USING DATABASE pnp
                NO STANDARD PAGE HEADING.

INCLUDE rpc2cd09.                      "Cluster Directory

INCLUDE zcecar00alv.                   "Data definitions
include zcecar10alv.                   "Main routine
include zcecar20alv.                   "Form routines
INCLUDE zcecar30alv.                   "Table read routines

INCLUDE pcrgdar0.                      "RG_DIR select.for active employ.
INCLUDE pcermar0.                      "Form routines for error messages
INCLUDE rpppxm00.                      "module pcl1(2)-buffer
