*&---------------------------------------------------------------------*
*& Report  ZCR555_DATA_GENERATOR                                       *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZCR555_DATA_GENERATOR                                       .

parameters: pa_no1(2) type n,
            pa_no2(2) type n,
            pa_stab type DD02D-DBTABNAME default 'ZCR550_00',
            pa_ttab type DD02D-DBTABNAME default 'ZCR555_R3_##'.

   data number type i.
   data tablename type DD02D-DBTABNAME.
   data targettable type table of ZCR555_r3_00.
   data sourcetable type table of ZCR550_00.
   data numberc(2) type n.
   tablename = pa_ttab.
   number = pa_no1.
   while number <= pa_no2.
    numberc = number.
    concatenate 'ZCR555_R3_' numberc into tablename.
   select * from (pa_stab) into table sourcetable.
   if sy-subrc = 0.
     move sourcetable to targettable.
     if sy-subrc = 0.
     modify (tablename) from table targettable.
     message a001(Zcr555) with tablename.
      endif.
    endif.
    number = numberc + 1.
   endwhile.
