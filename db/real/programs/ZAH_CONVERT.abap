REPORT  zah_convert.


*********************************************************
** Test this program with and without Unicode checking! *
*********************************************************
*
**untersch. Anzahl, problemlose Einzelkonvertierung
*DATA: BEGIN OF struct1,
*        a(1) TYPE c VALUE ' ',
*        b(1) TYPE n VALUE '4',
*        c    TYPE i VALUE 6,
*      END OF struct1.
*
*DATA: BEGIN OF struct2,
*        d(2) TYPE c,
*        e    TYPE i,
*      END OF struct2.
*
*
*struct2 = struct1.
*BREAK-POINT.
*
*
*
** unterschiedliche Anzahl, falsche Einzelkonvertierung
*DATA: BEGIN OF struct3,
*        a(1) TYPE c VALUE ' ',
*        b(1) TYPE n VALUE ' ',
*        c    TYPE i VALUE 6,
*      END OF struct3.
*
*DATA: BEGIN OF struct4,
*        d(2) TYPE c,
*        e    TYPE i,
*      END OF struct4.
*
*
*struct4 = struct3.
*
*BREAK-POINT.
*
*
*
** untersch. Anzahl, falsche Fragmente
*DATA: BEGIN OF struct5,
*        a(10) TYPE c VALUE '1234567890',
*        b(1) TYPE n VALUE '1',
*        c    TYPE i VALUE 6,
*      END OF struct5.
*
*DATA: BEGIN OF struct6,
*        d(2) TYPE c,
*        e    TYPE i,
*      END OF struct6.
*
*struct6 = struct5.
*
*BREAK-POINT.
