*&---------------------------------------------------------------------*
*& Report  ZDELETE99                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZDELETE99                               .

 tables: t682i, t682z, t682t.
 select * from t682i where kozgf = ' '.
   delete t682i.
 endselect.

 select * from t682z where kozgf = ' '.
   delete t682z.
 endselect.

 select * from t682t where kozgf = ' '.
   delete t682t.
 endselect.
