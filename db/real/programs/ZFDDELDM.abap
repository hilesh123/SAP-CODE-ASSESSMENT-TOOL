*&---------------------------------------------------------------------*
*& Report  ZFDDELDM
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZFDDELDM.

tables: fdes, fdesdist, fdsb, fdsbdist, fdsr, fdsrdist.
delete from fdes where dispw = 'DEM'.
delete from fdesdist where dispw = 'DEM'.
delete from fdsb where dispw = 'DEM'.
delete from fdsbdist where dispw = 'DEM'.
delete from fdsr where dispw = 'DEM'.
delete from fdsrdist where dispw = 'DEM'.
commit work.
