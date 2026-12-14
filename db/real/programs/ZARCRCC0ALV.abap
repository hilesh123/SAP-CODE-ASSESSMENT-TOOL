*&---------------------------------------------------------------------*
*& Report  ZARCRCC0ALV                                                 *
*&                                                                     *
*&---------------------------------------------------------------------*
*&Reporte "Resumen de cc-nominas calculadas - ALV" (ZARCRCC0ALV)       *
*&                                                                     *
*&---------------------------------------------------------------------*
REPORT  zarcrcc0alv LINE-SIZE 800 USING DATABASE pnp
                    NO STANDARD PAGE HEADING.

INCLUDE rpc2cd09.                      "Cluster Directory

INCLUDE zcrccar0alv.                   "Data definitions
INCLUDE zcrccar1alv.                   "Main routine
INCLUDE zcrccar2alv.                   "Form routines
INCLUDE zcrccar3alv.                   "Table read routines

INCLUDE pcrgdar0.                      "RG_DIR select.for active employ.
INCLUDE pcermar0.                      "Form routines for error messages
INCLUDE rpppxm00.                      "module pcl1(2)-buffer
