*&---------------------------------------------------------------------*
*& Report  ZBMSETAIDNRNG_V
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBMSETAIDNRNG_V.
TABLES: AIDNRNG.

MOVE '800' to     AIDNRNG-MANDT.
MOVE '01'  to     AIDNRNG-NROBJTY. "GTIN
MOVE '5000302' to AIDNRNG-NROBJCT. "5000302 for R-100
*MOVE 'NRSUOBJ
MOVE '36'      to AIDNRNG-LENGTH. "36

INSERT AIDNRNG.
