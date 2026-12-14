Program YIDAPOOL."> IDA: Generated Subroutine Pool . Date 19981014 <
include yidacons.
include yidaotab.
tables: yis_detail.
data last_rang like CONST_RANGE_IDENT_INIT occurs 0 with header line.
data last_utyp like yit_r1mat-utype.
* database table for datatype ACC -----------------*
tables: yit_o1ACC1,
        yit_r1ACC1.
data:   tab_o1ACC like yit_o1ACC occurs 0
                  with header line.
data:   buffer_r1ACC like yit_r1ACC occurs 0
                  with header line.
data:   begin of buffer_o3ACC occurs 0.
          include structure yis_keyACC.
          include structure yis_otext.
data:   end   of buffer_o3ACC.
* database table for datatype ASS -----------------*
tables: yit_o1ASS1,
        yit_r1ASS1.
data:   tab_o1ASS like yit_o1ASS occurs 0
                  with header line.
data:   buffer_r1ASS like yit_r1ASS occurs 0
                  with header line.
data:   begin of buffer_o3ASS occurs 0.
          include structure yis_keyASS.
          include structure yis_otext.
data:   end   of buffer_o3ASS.
* database table for datatype BNK -----------------*
tables: yit_o1BNK1,
        yit_r1BNK1.
data:   tab_o1BNK like yit_o1BNK occurs 0
                  with header line.
data:   buffer_r1BNK like yit_r1BNK occurs 0
                  with header line.
data:   begin of buffer_o3BNK occurs 0.
          include structure yis_keyBNK.
          include structure yis_otext.
data:   end   of buffer_o3BNK.
* database table for datatype BOM -----------------*
tables: yit_o1BOM1,
        yit_r1BOM1.
data:   tab_o1BOM like yit_o1BOM occurs 0
                  with header line.
data:   buffer_r1BOM like yit_r1BOM occurs 0
                  with header line.
data:   begin of buffer_o3BOM occurs 0.
          include structure yis_keyBOM.
          include structure yis_otext.
data:   end   of buffer_o3BOM.
* database table for datatype CAT -----------------*
tables: yit_o1CAT1,
        yit_r1CAT1.
data:   tab_o1CAT like yit_o1CAT occurs 0
                  with header line.
data:   buffer_r1CAT like yit_r1CAT occurs 0
                  with header line.
data:   begin of buffer_o3CAT occurs 0.
          include structure yis_keyCAT.
          include structure yis_otext.
data:   end   of buffer_o3CAT.
* database table for datatype COE -----------------*
tables: yit_o1COE1,
        yit_r1COE1.
data:   tab_o1COE like yit_o1COE occurs 0
                  with header line.
data:   buffer_r1COE like yit_r1COE occurs 0
                  with header line.
data:   begin of buffer_o3COE occurs 0.
          include structure yis_keyCOE.
          include structure yis_otext.
data:   end   of buffer_o3COE.
* database table for datatype COS -----------------*
tables: yit_o1COS1,
        yit_r1COS1.
data:   tab_o1COS like yit_o1COS occurs 0
                  with header line.
data:   buffer_r1COS like yit_r1COS occurs 0
                  with header line.
data:   begin of buffer_o3COS occurs 0.
          include structure yis_keyCOS.
          include structure yis_otext.
data:   end   of buffer_o3COS.
* database table for datatype CRE -----------------*
tables: yit_o1CRE1,
        yit_r1CRE1.
data:   tab_o1CRE like yit_o1CRE occurs 0
                  with header line.
data:   buffer_r1CRE like yit_r1CRE occurs 0
                  with header line.
data:   begin of buffer_o3CRE occurs 0.
          include structure yis_keyCRE.
          include structure yis_otext.
data:   end   of buffer_o3CRE.
* database table for datatype DEB -----------------*
tables: yit_o1DEB1,
        yit_r1DEB1.
data:   tab_o1DEB like yit_o1DEB occurs 0
                  with header line.
data:   buffer_r1DEB like yit_r1DEB occurs 0
                  with header line.
data:   begin of buffer_o3DEB occurs 0.
          include structure yis_keyDEB.
          include structure yis_otext.
data:   end   of buffer_o3DEB.
* database table for datatype DOC -----------------*
tables: yit_o1DOC1,
        yit_r1DOC1.
data:   tab_o1DOC like yit_o1DOC occurs 0
                  with header line.
data:   buffer_r1DOC like yit_r1DOC occurs 0
                  with header line.
data:   begin of buffer_o3DOC occurs 0.
          include structure yis_keyDOC.
          include structure yis_otext.
data:   end   of buffer_o3DOC.
* database table for datatype EQU -----------------*
tables: yit_o1EQU1,
        yit_r1EQU1.
data:   tab_o1EQU like yit_o1EQU occurs 0
                  with header line.
data:   buffer_r1EQU like yit_r1EQU occurs 0
                  with header line.
data:   begin of buffer_o3EQU occurs 0.
          include structure yis_keyEQU.
          include structure yis_otext.
data:   end   of buffer_o3EQU.
* database table for datatype IPR -----------------*
tables: yit_o1IPR1,
        yit_r1IPR1.
data:   tab_o1IPR like yit_o1IPR occurs 0
                  with header line.
data:   buffer_r1IPR like yit_r1IPR occurs 0
                  with header line.
data:   begin of buffer_o3IPR occurs 0.
          include structure yis_keyIPR.
          include structure yis_otext.
data:   end   of buffer_o3IPR.
* database table for datatype MAT -----------------*
tables: yit_o1MAT1,
        yit_r1MAT1.
data:   tab_o1MAT like yit_o1MAT occurs 0
                  with header line.
data:   buffer_r1MAT like yit_r1MAT occurs 0
                  with header line.
data:   begin of buffer_o3MAT occurs 0.
          include structure yis_keyMAT.
          include structure yis_otext.
data:   end   of buffer_o3MAT.
* database table for datatype MPL -----------------*
tables: yit_o1MPL1,
        yit_r1MPL1.
data:   tab_o1MPL like yit_o1MPL occurs 0
                  with header line.
data:   buffer_r1MPL like yit_r1MPL occurs 0
                  with header line.
data:   begin of buffer_o3MPL occurs 0.
          include structure yis_keyMPL.
          include structure yis_otext.
data:   end   of buffer_o3MPL.
* database table for datatype NET -----------------*
tables: yit_o1NET1,
        yit_r1NET1.
data:   tab_o1NET like yit_o1NET occurs 0
                  with header line.
data:   buffer_r1NET like yit_r1NET occurs 0
                  with header line.
data:   begin of buffer_o3NET occurs 0.
          include structure yis_keyNET.
          include structure yis_otext.
data:   end   of buffer_o3NET.
* database table for datatype OBJ -----------------*
tables: yit_o1OBJ1,
        yit_r1OBJ1.
data:   tab_o1OBJ like yit_o1OBJ occurs 0
                  with header line.
data:   buffer_r1OBJ like yit_r1OBJ occurs 0
                  with header line.
data:   begin of buffer_o3OBJ occurs 0.
          include structure yis_keyOBJ.
          include structure yis_otext.
data:   end   of buffer_o3OBJ.
* database table for datatype ORD -----------------*
tables: yit_o1ORD1,
        yit_r1ORD1.
data:   tab_o1ORD like yit_o1ORD occurs 0
                  with header line.
data:   buffer_r1ORD like yit_r1ORD occurs 0
                  with header line.
data:   begin of buffer_o3ORD occurs 0.
          include structure yis_keyORD.
          include structure yis_otext.
data:   end   of buffer_o3ORD.
* database table for datatype PER -----------------*
tables: yit_o1PER1,
        yit_r1PER1.
data:   tab_o1PER like yit_o1PER occurs 0
                  with header line.
data:   buffer_r1PER like yit_r1PER occurs 0
                  with header line.
data:   begin of buffer_o3PER occurs 0.
          include structure yis_keyPER.
          include structure yis_otext.
data:   end   of buffer_o3PER.
* database table for datatype PRC -----------------*
tables: yit_o1PRC1,
        yit_r1PRC1.
data:   tab_o1PRC like yit_o1PRC occurs 0
                  with header line.
data:   buffer_r1PRC like yit_r1PRC occurs 0
                  with header line.
data:   begin of buffer_o3PRC occurs 0.
          include structure yis_keyPRC.
          include structure yis_otext.
data:   end   of buffer_o3PRC.
* database table for datatype PRO -----------------*
tables: yit_o1PRO1,
        yit_r1PRO1.
data:   tab_o1PRO like yit_o1PRO occurs 0
                  with header line.
data:   buffer_r1PRO like yit_r1PRO occurs 0
                  with header line.
data:   begin of buffer_o3PRO occurs 0.
          include structure yis_keyPRO.
          include structure yis_otext.
data:   end   of buffer_o3PRO.
* database table for datatype ROU -----------------*
tables: yit_o1ROU1,
        yit_r1ROU1.
data:   tab_o1ROU like yit_o1ROU occurs 0
                  with header line.
data:   buffer_r1ROU like yit_r1ROU occurs 0
                  with header line.
data:   begin of buffer_o3ROU occurs 0.
          include structure yis_keyROU.
          include structure yis_otext.
data:   end   of buffer_o3ROU.
* database table for datatype STN -----------------*
tables: yit_o1STN1,
        yit_r1STN1.
data:   tab_o1STN like yit_o1STN occurs 0
                  with header line.
data:   buffer_r1STN like yit_r1STN occurs 0
                  with header line.
data:   begin of buffer_o3STN occurs 0.
          include structure yis_keySTN.
          include structure yis_otext.
data:   end   of buffer_o3STN.
* database table for datatype STP -----------------*
tables: yit_o1STP1,
        yit_r1STP1.
data:   tab_o1STP like yit_o1STP occurs 0
                  with header line.
data:   buffer_r1STP like yit_r1STP occurs 0
                  with header line.
data:   begin of buffer_o3STP occurs 0.
          include structure yis_keySTP.
          include structure yis_otext.
data:   end   of buffer_o3STP.
* database table for datatype TPL -----------------*
tables: yit_o1TPL1,
        yit_r1TPL1.
data:   tab_o1TPL like yit_o1TPL occurs 0
                  with header line.
data:   buffer_r1TPL like yit_r1TPL occurs 0
                  with header line.
data:   begin of buffer_o3TPL occurs 0.
          include structure yis_keyTPL.
          include structure yis_otext.
data:   end   of buffer_o3TPL.
* database table for datatype WOR -----------------*
tables: yit_o1WOR1,
        yit_r1WOR1.
data:   tab_o1WOR like yit_o1WOR occurs 0
                  with header line.
data:   buffer_r1WOR like yit_r1WOR occurs 0
                  with header line.
data:   begin of buffer_o3WOR occurs 0.
          include structure yis_keyWOR.
          include structure yis_otext.
data:   end   of buffer_o3WOR.
* database table for datatype __1 -----------------*
tables: yit_o1__11,
        yit_r1__11.
data:   tab_o1__1 like yit_o1__1 occurs 0
                  with header line.
data:   buffer_r1__1 like yit_r1__1 occurs 0
                  with header line.
data:   begin of buffer_o3__1 occurs 0.
          include structure yis_key__1.
          include structure yis_otext.
data:   end   of buffer_o3__1.
*--------------------------------------------------*
* Form YPOOL_..: Special forms manually implemented*
*--------------------------------------------------*
"*deactiv"  include yidapf01.
*--------------------------------------------------*
* Form IREL_ACC : Insert Relationship DataType ACC *
*--------------------------------------------------*
Form IREL_ACC  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savACC like yit_r1ACC
                   occurs 0 with header line.
data:   tab_view1ACC1 like yit_o1ACC1
                   occurs 0 with header line.
Refresh tab_savACC.
loop at tab_ref.
  move-corresponding tab_ref to tab_savACC.
  tab_savACC-utype = utype.
  tab_savACC-ident = ident.
  append tab_savACC.
  move-corresponding tab_ref to tab_view1ACC1.
  tab_view1ACC1-flgnus = space.
  append tab_view1ACC1.
endloop. "at tab_ref.
insert yit_r1ACC client specified
                 from table tab_savACC.
update yit_o1ACC1 client specified
                  from table tab_view1ACC1.
clear sy-subrc.
endform. "IREL_ACC
*--------------------------------------------------*
* Form CREL_ACC : Change Relationship DataType ACC *
*--------------------------------------------------*
Form CREL_ACC  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savACC like yit_r1ACC
                   occurs 0 with header line.
Refresh tab_savACC.
loop at tab_ref.
  move-corresponding tab_ref to tab_savACC.
  tab_savACC-utype = utype.
  tab_savACC-ident = ident.
  append tab_savACC.
endloop. "at tab_ref.
if not tab_savACC[] is initial.
  update yit_r1ACC client specified
                   from table tab_savACC.
endif.
clear sy-subrc.
endform. "CREL_ACC
*--------------------------------------------------*
* Form DREL_ACC : Delete Relationship DataType ACC *
*--------------------------------------------------*
Form DREL_ACC  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savACC like yit_r1ACC
                   occurs 0 with header line,
        tab_savview1ACC1 like yit_o1ACC1
                         occurs 0 with header line,
        tab_allview1ACC1 like yit_o1ACC1
                         occurs 0 with header line.
Refresh tab_savACC.
loop at tab_ref.
  move-corresponding tab_ref to tab_savACC.
  tab_savACC-utype = utype.
  tab_savACC-ident = ident.
  append tab_savACC.
  move-corresponding tab_ref to tab_savview1ACC1.
  append tab_savview1ACC1.
endloop. "at tab_ref.
if not tab_savACC[] is initial.
  delete yit_r1ACC client specified
                   from table tab_savACC.
" view: all referenced data objects
  select * from yit_r1ACC1
  client specified
  into table tab_allview1ACC1.
" check left references : data object referenced ?
  loop at tab_savview1ACC1 into tab_allview1ACC1.
    read table tab_allview1ACC1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1ACC1
                       to yit_o1ACC1.
    yit_o1ACC1-flgnus = const_on.
    update yit_o1ACC1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_ACC
*--------------------------------------------------*
* Form SREL_ACC : Select Reference Data Type ACC   *
*--------------------------------------------------*
Form SREL_ACC  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYACC
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1ACC
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1ACC to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1ACC to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3ACC with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3ACC to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_ACC
*--------------------------------------------------*
* Form IORG_ACC : Insert Origin.Maint.Data Type ACC*
*--------------------------------------------------*
Form IORG_ACC  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savACC like yit_o1ACC
                 occurs 0 with header line.
data: tab_savACC_det like yit_o2ACC
                     occurs 0 with header line.
Refresh: tab_savACC, tab_savACC_det.
loop at tab_org.
  move-corresponding tab_org to tab_savACC.
  tab_savACC-flgnus = const_on.
  tab_savACC-flgman = const_on.
  append tab_savACC.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savACC_det.
  append tab_savACC_det.
endloop. "at tab_org2.
if not tab_savACC[] is initial.
  insert yit_o1ACC client specified
                   from table tab_savACC.
endif.
if not tab_savACC_det[] is initial.
  insert yit_o2ACC client specified
                   from table tab_savACC_det.
endif.
clear sy-subrc.
endform. "IORG_ACC
*--------------------------------------------------*
* Form CORG_ACC : Change Origin.Maint.Data Type ACC*
*--------------------------------------------------*
Form CORG_ACC  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savACC like yit_o1ACC
                 occurs 0 with header line.
data: tab_savACC_det like yit_o2ACC
                     occurs 0 with header line.
Refresh: tab_savACC, tab_savACC_det.
loop at tab_org.
  move-corresponding tab_org to tab_savACC.
  append tab_savACC.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savACC_det.
  append tab_savACC_det.
endloop. "at tab_org2.
if not tab_savACC[] is initial.
  update yit_o1ACC client specified
                   from table tab_savACC.
endif.
if not tab_savACC_det[] is initial.
  update yit_o2ACC client specified
                   from table tab_savACC_det.
endif.
clear sy-subrc.
endform. "CORG_ACC
*--------------------------------------------------*
* Form DORG_ACC : Delete Origin.Maint.Data Type ACC*
*--------------------------------------------------*
Form DORG_ACC  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savACC like yit_o1ACC
                 occurs 0 with header line.
data: tab_savACC_det like yit_o2ACC
                     occurs 0 with header line.
Refresh: tab_savACC, tab_savACC_det.
loop at tab_org.
  move-corresponding tab_org to tab_savACC.
  append tab_savACC.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savACC_det.
  append tab_savACC_det.
endloop. "at tab_org2.
if not tab_savACC[] is initial.
  delete yit_o1ACC client specified
                   from table tab_savACC.
endif.
if not tab_savACC_det[] is initial.
  delete yit_o2ACC client specified
                   from table tab_savACC_det.
endif.
clear sy-subrc.
endform. "CORG_ACC
*--------------------------------------------------*
* Form IREL_ASS : Insert Relationship DataType ASS *
*--------------------------------------------------*
Form IREL_ASS  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savASS like yit_r1ASS
                   occurs 0 with header line.
data:   tab_view1ASS1 like yit_o1ASS1
                   occurs 0 with header line.
Refresh tab_savASS.
loop at tab_ref.
  move-corresponding tab_ref to tab_savASS.
  tab_savASS-utype = utype.
  tab_savASS-ident = ident.
  append tab_savASS.
  move-corresponding tab_ref to tab_view1ASS1.
  tab_view1ASS1-flgnus = space.
  append tab_view1ASS1.
endloop. "at tab_ref.
insert yit_r1ASS client specified
                 from table tab_savASS.
update yit_o1ASS1 client specified
                  from table tab_view1ASS1.
clear sy-subrc.
endform. "IREL_ASS
*--------------------------------------------------*
* Form CREL_ASS : Change Relationship DataType ASS *
*--------------------------------------------------*
Form CREL_ASS  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savASS like yit_r1ASS
                   occurs 0 with header line.
Refresh tab_savASS.
loop at tab_ref.
  move-corresponding tab_ref to tab_savASS.
  tab_savASS-utype = utype.
  tab_savASS-ident = ident.
  append tab_savASS.
endloop. "at tab_ref.
if not tab_savASS[] is initial.
  update yit_r1ASS client specified
                   from table tab_savASS.
endif.
clear sy-subrc.
endform. "CREL_ASS
*--------------------------------------------------*
* Form DREL_ASS : Delete Relationship DataType ASS *
*--------------------------------------------------*
Form DREL_ASS  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savASS like yit_r1ASS
                   occurs 0 with header line,
        tab_savview1ASS1 like yit_o1ASS1
                         occurs 0 with header line,
        tab_allview1ASS1 like yit_o1ASS1
                         occurs 0 with header line.
Refresh tab_savASS.
loop at tab_ref.
  move-corresponding tab_ref to tab_savASS.
  tab_savASS-utype = utype.
  tab_savASS-ident = ident.
  append tab_savASS.
  move-corresponding tab_ref to tab_savview1ASS1.
  append tab_savview1ASS1.
endloop. "at tab_ref.
if not tab_savASS[] is initial.
  delete yit_r1ASS client specified
                   from table tab_savASS.
" view: all referenced data objects
  select * from yit_r1ASS1
  client specified
  into table tab_allview1ASS1.
" check left references : data object referenced ?
  loop at tab_savview1ASS1 into tab_allview1ASS1.
    read table tab_allview1ASS1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1ASS1
                       to yit_o1ASS1.
    yit_o1ASS1-flgnus = const_on.
    update yit_o1ASS1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_ASS
*--------------------------------------------------*
* Form SREL_ASS : Select Reference Data Type ASS   *
*--------------------------------------------------*
Form SREL_ASS  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYASS
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1ASS
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1ASS to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1ASS to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3ASS with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3ASS to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_ASS
*--------------------------------------------------*
* Form IORG_ASS : Insert Origin.Maint.Data Type ASS*
*--------------------------------------------------*
Form IORG_ASS  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savASS like yit_o1ASS
                 occurs 0 with header line.
data: tab_savASS_det like yit_o2ASS
                     occurs 0 with header line.
Refresh: tab_savASS, tab_savASS_det.
loop at tab_org.
  move-corresponding tab_org to tab_savASS.
  tab_savASS-flgnus = const_on.
  tab_savASS-flgman = const_on.
  append tab_savASS.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savASS_det.
  append tab_savASS_det.
endloop. "at tab_org2.
if not tab_savASS[] is initial.
  insert yit_o1ASS client specified
                   from table tab_savASS.
endif.
if not tab_savASS_det[] is initial.
  insert yit_o2ASS client specified
                   from table tab_savASS_det.
endif.
clear sy-subrc.
endform. "IORG_ASS
*--------------------------------------------------*
* Form CORG_ASS : Change Origin.Maint.Data Type ASS*
*--------------------------------------------------*
Form CORG_ASS  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savASS like yit_o1ASS
                 occurs 0 with header line.
data: tab_savASS_det like yit_o2ASS
                     occurs 0 with header line.
Refresh: tab_savASS, tab_savASS_det.
loop at tab_org.
  move-corresponding tab_org to tab_savASS.
  append tab_savASS.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savASS_det.
  append tab_savASS_det.
endloop. "at tab_org2.
if not tab_savASS[] is initial.
  update yit_o1ASS client specified
                   from table tab_savASS.
endif.
if not tab_savASS_det[] is initial.
  update yit_o2ASS client specified
                   from table tab_savASS_det.
endif.
clear sy-subrc.
endform. "CORG_ASS
*--------------------------------------------------*
* Form DORG_ASS : Delete Origin.Maint.Data Type ASS*
*--------------------------------------------------*
Form DORG_ASS  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savASS like yit_o1ASS
                 occurs 0 with header line.
data: tab_savASS_det like yit_o2ASS
                     occurs 0 with header line.
Refresh: tab_savASS, tab_savASS_det.
loop at tab_org.
  move-corresponding tab_org to tab_savASS.
  append tab_savASS.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savASS_det.
  append tab_savASS_det.
endloop. "at tab_org2.
if not tab_savASS[] is initial.
  delete yit_o1ASS client specified
                   from table tab_savASS.
endif.
if not tab_savASS_det[] is initial.
  delete yit_o2ASS client specified
                   from table tab_savASS_det.
endif.
clear sy-subrc.
endform. "CORG_ASS
*--------------------------------------------------*
* Form IREL_BNK : Insert Relationship DataType BNK *
*--------------------------------------------------*
Form IREL_BNK  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savBNK like yit_r1BNK
                   occurs 0 with header line.
data:   tab_view1BNK1 like yit_o1BNK1
                   occurs 0 with header line.
Refresh tab_savBNK.
loop at tab_ref.
  move-corresponding tab_ref to tab_savBNK.
  tab_savBNK-utype = utype.
  tab_savBNK-ident = ident.
  append tab_savBNK.
  move-corresponding tab_ref to tab_view1BNK1.
  tab_view1BNK1-flgnus = space.
  append tab_view1BNK1.
endloop. "at tab_ref.
insert yit_r1BNK client specified
                 from table tab_savBNK.
update yit_o1BNK1 client specified
                  from table tab_view1BNK1.
clear sy-subrc.
endform. "IREL_BNK
*--------------------------------------------------*
* Form CREL_BNK : Change Relationship DataType BNK *
*--------------------------------------------------*
Form CREL_BNK  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savBNK like yit_r1BNK
                   occurs 0 with header line.
Refresh tab_savBNK.
loop at tab_ref.
  move-corresponding tab_ref to tab_savBNK.
  tab_savBNK-utype = utype.
  tab_savBNK-ident = ident.
  append tab_savBNK.
endloop. "at tab_ref.
if not tab_savBNK[] is initial.
  update yit_r1BNK client specified
                   from table tab_savBNK.
endif.
clear sy-subrc.
endform. "CREL_BNK
*--------------------------------------------------*
* Form DREL_BNK : Delete Relationship DataType BNK *
*--------------------------------------------------*
Form DREL_BNK  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savBNK like yit_r1BNK
                   occurs 0 with header line,
        tab_savview1BNK1 like yit_o1BNK1
                         occurs 0 with header line,
        tab_allview1BNK1 like yit_o1BNK1
                         occurs 0 with header line.
Refresh tab_savBNK.
loop at tab_ref.
  move-corresponding tab_ref to tab_savBNK.
  tab_savBNK-utype = utype.
  tab_savBNK-ident = ident.
  append tab_savBNK.
  move-corresponding tab_ref to tab_savview1BNK1.
  append tab_savview1BNK1.
endloop. "at tab_ref.
if not tab_savBNK[] is initial.
  delete yit_r1BNK client specified
                   from table tab_savBNK.
" view: all referenced data objects
  select * from yit_r1BNK1
  client specified
  into table tab_allview1BNK1.
" check left references : data object referenced ?
  loop at tab_savview1BNK1 into tab_allview1BNK1.
    read table tab_allview1BNK1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1BNK1
                       to yit_o1BNK1.
    yit_o1BNK1-flgnus = const_on.
    update yit_o1BNK1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_BNK
*--------------------------------------------------*
* Form SREL_BNK : Select Reference Data Type BNK   *
*--------------------------------------------------*
Form SREL_BNK  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYBNK
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1BNK
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1BNK to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1BNK to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3BNK with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3BNK to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_BNK
*--------------------------------------------------*
* Form IORG_BNK : Insert Origin.Maint.Data Type BNK*
*--------------------------------------------------*
Form IORG_BNK  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savBNK like yit_o1BNK
                 occurs 0 with header line.
data: tab_savBNK_det like yit_o2BNK
                     occurs 0 with header line.
Refresh: tab_savBNK, tab_savBNK_det.
loop at tab_org.
  move-corresponding tab_org to tab_savBNK.
  tab_savBNK-flgnus = const_on.
  tab_savBNK-flgman = const_on.
  append tab_savBNK.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savBNK_det.
  append tab_savBNK_det.
endloop. "at tab_org2.
if not tab_savBNK[] is initial.
  insert yit_o1BNK client specified
                   from table tab_savBNK.
endif.
if not tab_savBNK_det[] is initial.
  insert yit_o2BNK client specified
                   from table tab_savBNK_det.
endif.
clear sy-subrc.
endform. "IORG_BNK
*--------------------------------------------------*
* Form CORG_BNK : Change Origin.Maint.Data Type BNK*
*--------------------------------------------------*
Form CORG_BNK  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savBNK like yit_o1BNK
                 occurs 0 with header line.
data: tab_savBNK_det like yit_o2BNK
                     occurs 0 with header line.
Refresh: tab_savBNK, tab_savBNK_det.
loop at tab_org.
  move-corresponding tab_org to tab_savBNK.
  append tab_savBNK.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savBNK_det.
  append tab_savBNK_det.
endloop. "at tab_org2.
if not tab_savBNK[] is initial.
  update yit_o1BNK client specified
                   from table tab_savBNK.
endif.
if not tab_savBNK_det[] is initial.
  update yit_o2BNK client specified
                   from table tab_savBNK_det.
endif.
clear sy-subrc.
endform. "CORG_BNK
*--------------------------------------------------*
* Form DORG_BNK : Delete Origin.Maint.Data Type BNK*
*--------------------------------------------------*
Form DORG_BNK  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savBNK like yit_o1BNK
                 occurs 0 with header line.
data: tab_savBNK_det like yit_o2BNK
                     occurs 0 with header line.
Refresh: tab_savBNK, tab_savBNK_det.
loop at tab_org.
  move-corresponding tab_org to tab_savBNK.
  append tab_savBNK.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savBNK_det.
  append tab_savBNK_det.
endloop. "at tab_org2.
if not tab_savBNK[] is initial.
  delete yit_o1BNK client specified
                   from table tab_savBNK.
endif.
if not tab_savBNK_det[] is initial.
  delete yit_o2BNK client specified
                   from table tab_savBNK_det.
endif.
clear sy-subrc.
endform. "CORG_BNK
*--------------------------------------------------*
* Form IREL_BOM : Insert Relationship DataType BOM *
*--------------------------------------------------*
Form IREL_BOM  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savBOM like yit_r1BOM
                   occurs 0 with header line.
data:   tab_view1BOM1 like yit_o1BOM1
                   occurs 0 with header line.
Refresh tab_savBOM.
loop at tab_ref.
  move-corresponding tab_ref to tab_savBOM.
  tab_savBOM-utype = utype.
  tab_savBOM-ident = ident.
  append tab_savBOM.
  move-corresponding tab_ref to tab_view1BOM1.
  tab_view1BOM1-flgnus = space.
  append tab_view1BOM1.
endloop. "at tab_ref.
insert yit_r1BOM client specified
                 from table tab_savBOM.
update yit_o1BOM1 client specified
                  from table tab_view1BOM1.
clear sy-subrc.
endform. "IREL_BOM
*--------------------------------------------------*
* Form CREL_BOM : Change Relationship DataType BOM *
*--------------------------------------------------*
Form CREL_BOM  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savBOM like yit_r1BOM
                   occurs 0 with header line.
Refresh tab_savBOM.
loop at tab_ref.
  move-corresponding tab_ref to tab_savBOM.
  tab_savBOM-utype = utype.
  tab_savBOM-ident = ident.
  append tab_savBOM.
endloop. "at tab_ref.
if not tab_savBOM[] is initial.
  update yit_r1BOM client specified
                   from table tab_savBOM.
endif.
clear sy-subrc.
endform. "CREL_BOM
*--------------------------------------------------*
* Form DREL_BOM : Delete Relationship DataType BOM *
*--------------------------------------------------*
Form DREL_BOM  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savBOM like yit_r1BOM
                   occurs 0 with header line,
        tab_savview1BOM1 like yit_o1BOM1
                         occurs 0 with header line,
        tab_allview1BOM1 like yit_o1BOM1
                         occurs 0 with header line.
Refresh tab_savBOM.
loop at tab_ref.
  move-corresponding tab_ref to tab_savBOM.
  tab_savBOM-utype = utype.
  tab_savBOM-ident = ident.
  append tab_savBOM.
  move-corresponding tab_ref to tab_savview1BOM1.
  append tab_savview1BOM1.
endloop. "at tab_ref.
if not tab_savBOM[] is initial.
  delete yit_r1BOM client specified
                   from table tab_savBOM.
" view: all referenced data objects
  select * from yit_r1BOM1
  client specified
  into table tab_allview1BOM1.
" check left references : data object referenced ?
  loop at tab_savview1BOM1 into tab_allview1BOM1.
    read table tab_allview1BOM1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1BOM1
                       to yit_o1BOM1.
    yit_o1BOM1-flgnus = const_on.
    update yit_o1BOM1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_BOM
*--------------------------------------------------*
* Form SREL_BOM : Select Reference Data Type BOM   *
*--------------------------------------------------*
Form SREL_BOM  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYBOM
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1BOM
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1BOM to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1BOM to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3BOM with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3BOM to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_BOM
*--------------------------------------------------*
* Form IORG_BOM : Insert Origin.Maint.Data Type BOM*
*--------------------------------------------------*
Form IORG_BOM  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savBOM like yit_o1BOM
                 occurs 0 with header line.
data: tab_savBOM_det like yit_o2BOM
                     occurs 0 with header line.
Refresh: tab_savBOM, tab_savBOM_det.
loop at tab_org.
  move-corresponding tab_org to tab_savBOM.
  tab_savBOM-flgnus = const_on.
  tab_savBOM-flgman = const_on.
  append tab_savBOM.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savBOM_det.
  append tab_savBOM_det.
endloop. "at tab_org2.
if not tab_savBOM[] is initial.
  insert yit_o1BOM client specified
                   from table tab_savBOM.
endif.
if not tab_savBOM_det[] is initial.
  insert yit_o2BOM client specified
                   from table tab_savBOM_det.
endif.
clear sy-subrc.
endform. "IORG_BOM
*--------------------------------------------------*
* Form CORG_BOM : Change Origin.Maint.Data Type BOM*
*--------------------------------------------------*
Form CORG_BOM  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savBOM like yit_o1BOM
                 occurs 0 with header line.
data: tab_savBOM_det like yit_o2BOM
                     occurs 0 with header line.
Refresh: tab_savBOM, tab_savBOM_det.
loop at tab_org.
  move-corresponding tab_org to tab_savBOM.
  append tab_savBOM.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savBOM_det.
  append tab_savBOM_det.
endloop. "at tab_org2.
if not tab_savBOM[] is initial.
  update yit_o1BOM client specified
                   from table tab_savBOM.
endif.
if not tab_savBOM_det[] is initial.
  update yit_o2BOM client specified
                   from table tab_savBOM_det.
endif.
clear sy-subrc.
endform. "CORG_BOM
*--------------------------------------------------*
* Form DORG_BOM : Delete Origin.Maint.Data Type BOM*
*--------------------------------------------------*
Form DORG_BOM  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savBOM like yit_o1BOM
                 occurs 0 with header line.
data: tab_savBOM_det like yit_o2BOM
                     occurs 0 with header line.
Refresh: tab_savBOM, tab_savBOM_det.
loop at tab_org.
  move-corresponding tab_org to tab_savBOM.
  append tab_savBOM.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savBOM_det.
  append tab_savBOM_det.
endloop. "at tab_org2.
if not tab_savBOM[] is initial.
  delete yit_o1BOM client specified
                   from table tab_savBOM.
endif.
if not tab_savBOM_det[] is initial.
  delete yit_o2BOM client specified
                   from table tab_savBOM_det.
endif.
clear sy-subrc.
endform. "CORG_BOM
*--------------------------------------------------*
* Form IREL_CAT : Insert Relationship DataType CAT *
*--------------------------------------------------*
Form IREL_CAT  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCAT like yit_r1CAT
                   occurs 0 with header line.
data:   tab_view1CAT1 like yit_o1CAT1
                   occurs 0 with header line.
Refresh tab_savCAT.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCAT.
  tab_savCAT-utype = utype.
  tab_savCAT-ident = ident.
  append tab_savCAT.
  move-corresponding tab_ref to tab_view1CAT1.
  tab_view1CAT1-flgnus = space.
  append tab_view1CAT1.
endloop. "at tab_ref.
insert yit_r1CAT client specified
                 from table tab_savCAT.
update yit_o1CAT1 client specified
                  from table tab_view1CAT1.
clear sy-subrc.
endform. "IREL_CAT
*--------------------------------------------------*
* Form CREL_CAT : Change Relationship DataType CAT *
*--------------------------------------------------*
Form CREL_CAT  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCAT like yit_r1CAT
                   occurs 0 with header line.
Refresh tab_savCAT.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCAT.
  tab_savCAT-utype = utype.
  tab_savCAT-ident = ident.
  append tab_savCAT.
endloop. "at tab_ref.
if not tab_savCAT[] is initial.
  update yit_r1CAT client specified
                   from table tab_savCAT.
endif.
clear sy-subrc.
endform. "CREL_CAT
*--------------------------------------------------*
* Form DREL_CAT : Delete Relationship DataType CAT *
*--------------------------------------------------*
Form DREL_CAT  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCAT like yit_r1CAT
                   occurs 0 with header line,
        tab_savview1CAT1 like yit_o1CAT1
                         occurs 0 with header line,
        tab_allview1CAT1 like yit_o1CAT1
                         occurs 0 with header line.
Refresh tab_savCAT.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCAT.
  tab_savCAT-utype = utype.
  tab_savCAT-ident = ident.
  append tab_savCAT.
  move-corresponding tab_ref to tab_savview1CAT1.
  append tab_savview1CAT1.
endloop. "at tab_ref.
if not tab_savCAT[] is initial.
  delete yit_r1CAT client specified
                   from table tab_savCAT.
" view: all referenced data objects
  select * from yit_r1CAT1
  client specified
  into table tab_allview1CAT1.
" check left references : data object referenced ?
  loop at tab_savview1CAT1 into tab_allview1CAT1.
    read table tab_allview1CAT1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1CAT1
                       to yit_o1CAT1.
    yit_o1CAT1-flgnus = const_on.
    update yit_o1CAT1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_CAT
*--------------------------------------------------*
* Form SREL_CAT : Select Reference Data Type CAT   *
*--------------------------------------------------*
Form SREL_CAT  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYCAT
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1CAT
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1CAT to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1CAT to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3CAT with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3CAT to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_CAT
*--------------------------------------------------*
* Form IORG_CAT : Insert Origin.Maint.Data Type CAT*
*--------------------------------------------------*
Form IORG_CAT  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savCAT like yit_o1CAT
                 occurs 0 with header line.
data: tab_savCAT_det like yit_o2CAT
                     occurs 0 with header line.
Refresh: tab_savCAT, tab_savCAT_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCAT.
  tab_savCAT-flgnus = const_on.
  tab_savCAT-flgman = const_on.
  append tab_savCAT.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCAT_det.
  append tab_savCAT_det.
endloop. "at tab_org2.
if not tab_savCAT[] is initial.
  insert yit_o1CAT client specified
                   from table tab_savCAT.
endif.
if not tab_savCAT_det[] is initial.
  insert yit_o2CAT client specified
                   from table tab_savCAT_det.
endif.
clear sy-subrc.
endform. "IORG_CAT
*--------------------------------------------------*
* Form CORG_CAT : Change Origin.Maint.Data Type CAT*
*--------------------------------------------------*
Form CORG_CAT  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savCAT like yit_o1CAT
                 occurs 0 with header line.
data: tab_savCAT_det like yit_o2CAT
                     occurs 0 with header line.
Refresh: tab_savCAT, tab_savCAT_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCAT.
  append tab_savCAT.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCAT_det.
  append tab_savCAT_det.
endloop. "at tab_org2.
if not tab_savCAT[] is initial.
  update yit_o1CAT client specified
                   from table tab_savCAT.
endif.
if not tab_savCAT_det[] is initial.
  update yit_o2CAT client specified
                   from table tab_savCAT_det.
endif.
clear sy-subrc.
endform. "CORG_CAT
*--------------------------------------------------*
* Form DORG_CAT : Delete Origin.Maint.Data Type CAT*
*--------------------------------------------------*
Form DORG_CAT  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savCAT like yit_o1CAT
                 occurs 0 with header line.
data: tab_savCAT_det like yit_o2CAT
                     occurs 0 with header line.
Refresh: tab_savCAT, tab_savCAT_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCAT.
  append tab_savCAT.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCAT_det.
  append tab_savCAT_det.
endloop. "at tab_org2.
if not tab_savCAT[] is initial.
  delete yit_o1CAT client specified
                   from table tab_savCAT.
endif.
if not tab_savCAT_det[] is initial.
  delete yit_o2CAT client specified
                   from table tab_savCAT_det.
endif.
clear sy-subrc.
endform. "CORG_CAT
*--------------------------------------------------*
* Form IREL_COE : Insert Relationship DataType COE *
*--------------------------------------------------*
Form IREL_COE  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCOE like yit_r1COE
                   occurs 0 with header line.
data:   tab_view1COE1 like yit_o1COE1
                   occurs 0 with header line.
Refresh tab_savCOE.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCOE.
  tab_savCOE-utype = utype.
  tab_savCOE-ident = ident.
  append tab_savCOE.
  move-corresponding tab_ref to tab_view1COE1.
  tab_view1COE1-flgnus = space.
  append tab_view1COE1.
endloop. "at tab_ref.
insert yit_r1COE client specified
                 from table tab_savCOE.
update yit_o1COE1 client specified
                  from table tab_view1COE1.
clear sy-subrc.
endform. "IREL_COE
*--------------------------------------------------*
* Form CREL_COE : Change Relationship DataType COE *
*--------------------------------------------------*
Form CREL_COE  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCOE like yit_r1COE
                   occurs 0 with header line.
Refresh tab_savCOE.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCOE.
  tab_savCOE-utype = utype.
  tab_savCOE-ident = ident.
  append tab_savCOE.
endloop. "at tab_ref.
if not tab_savCOE[] is initial.
  update yit_r1COE client specified
                   from table tab_savCOE.
endif.
clear sy-subrc.
endform. "CREL_COE
*--------------------------------------------------*
* Form DREL_COE : Delete Relationship DataType COE *
*--------------------------------------------------*
Form DREL_COE  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCOE like yit_r1COE
                   occurs 0 with header line,
        tab_savview1COE1 like yit_o1COE1
                         occurs 0 with header line,
        tab_allview1COE1 like yit_o1COE1
                         occurs 0 with header line.
Refresh tab_savCOE.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCOE.
  tab_savCOE-utype = utype.
  tab_savCOE-ident = ident.
  append tab_savCOE.
  move-corresponding tab_ref to tab_savview1COE1.
  append tab_savview1COE1.
endloop. "at tab_ref.
if not tab_savCOE[] is initial.
  delete yit_r1COE client specified
                   from table tab_savCOE.
" view: all referenced data objects
  select * from yit_r1COE1
  client specified
  into table tab_allview1COE1.
" check left references : data object referenced ?
  loop at tab_savview1COE1 into tab_allview1COE1.
    read table tab_allview1COE1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1COE1
                       to yit_o1COE1.
    yit_o1COE1-flgnus = const_on.
    update yit_o1COE1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_COE
*--------------------------------------------------*
* Form SREL_COE : Select Reference Data Type COE   *
*--------------------------------------------------*
Form SREL_COE  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYCOE
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1COE
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1COE to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1COE to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3COE with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3COE to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_COE
*--------------------------------------------------*
* Form IORG_COE : Insert Origin.Maint.Data Type COE*
*--------------------------------------------------*
Form IORG_COE  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savCOE like yit_o1COE
                 occurs 0 with header line.
data: tab_savCOE_det like yit_o2COE
                     occurs 0 with header line.
Refresh: tab_savCOE, tab_savCOE_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCOE.
  tab_savCOE-flgnus = const_on.
  tab_savCOE-flgman = const_on.
  append tab_savCOE.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCOE_det.
  append tab_savCOE_det.
endloop. "at tab_org2.
if not tab_savCOE[] is initial.
  insert yit_o1COE client specified
                   from table tab_savCOE.
endif.
if not tab_savCOE_det[] is initial.
  insert yit_o2COE client specified
                   from table tab_savCOE_det.
endif.
clear sy-subrc.
endform. "IORG_COE
*--------------------------------------------------*
* Form CORG_COE : Change Origin.Maint.Data Type COE*
*--------------------------------------------------*
Form CORG_COE  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savCOE like yit_o1COE
                 occurs 0 with header line.
data: tab_savCOE_det like yit_o2COE
                     occurs 0 with header line.
Refresh: tab_savCOE, tab_savCOE_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCOE.
  append tab_savCOE.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCOE_det.
  append tab_savCOE_det.
endloop. "at tab_org2.
if not tab_savCOE[] is initial.
  update yit_o1COE client specified
                   from table tab_savCOE.
endif.
if not tab_savCOE_det[] is initial.
  update yit_o2COE client specified
                   from table tab_savCOE_det.
endif.
clear sy-subrc.
endform. "CORG_COE
*--------------------------------------------------*
* Form DORG_COE : Delete Origin.Maint.Data Type COE*
*--------------------------------------------------*
Form DORG_COE  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savCOE like yit_o1COE
                 occurs 0 with header line.
data: tab_savCOE_det like yit_o2COE
                     occurs 0 with header line.
Refresh: tab_savCOE, tab_savCOE_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCOE.
  append tab_savCOE.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCOE_det.
  append tab_savCOE_det.
endloop. "at tab_org2.
if not tab_savCOE[] is initial.
  delete yit_o1COE client specified
                   from table tab_savCOE.
endif.
if not tab_savCOE_det[] is initial.
  delete yit_o2COE client specified
                   from table tab_savCOE_det.
endif.
clear sy-subrc.
endform. "CORG_COE
*--------------------------------------------------*
* Form IREL_COS : Insert Relationship DataType COS *
*--------------------------------------------------*
Form IREL_COS  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCOS like yit_r1COS
                   occurs 0 with header line.
data:   tab_view1COS1 like yit_o1COS1
                   occurs 0 with header line.
Refresh tab_savCOS.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCOS.
  tab_savCOS-utype = utype.
  tab_savCOS-ident = ident.
  append tab_savCOS.
  move-corresponding tab_ref to tab_view1COS1.
  tab_view1COS1-flgnus = space.
  append tab_view1COS1.
endloop. "at tab_ref.
insert yit_r1COS client specified
                 from table tab_savCOS.
update yit_o1COS1 client specified
                  from table tab_view1COS1.
clear sy-subrc.
endform. "IREL_COS
*--------------------------------------------------*
* Form CREL_COS : Change Relationship DataType COS *
*--------------------------------------------------*
Form CREL_COS  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCOS like yit_r1COS
                   occurs 0 with header line.
Refresh tab_savCOS.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCOS.
  tab_savCOS-utype = utype.
  tab_savCOS-ident = ident.
  append tab_savCOS.
endloop. "at tab_ref.
if not tab_savCOS[] is initial.
  update yit_r1COS client specified
                   from table tab_savCOS.
endif.
clear sy-subrc.
endform. "CREL_COS
*--------------------------------------------------*
* Form DREL_COS : Delete Relationship DataType COS *
*--------------------------------------------------*
Form DREL_COS  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCOS like yit_r1COS
                   occurs 0 with header line,
        tab_savview1COS1 like yit_o1COS1
                         occurs 0 with header line,
        tab_allview1COS1 like yit_o1COS1
                         occurs 0 with header line.
Refresh tab_savCOS.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCOS.
  tab_savCOS-utype = utype.
  tab_savCOS-ident = ident.
  append tab_savCOS.
  move-corresponding tab_ref to tab_savview1COS1.
  append tab_savview1COS1.
endloop. "at tab_ref.
if not tab_savCOS[] is initial.
  delete yit_r1COS client specified
                   from table tab_savCOS.
" view: all referenced data objects
  select * from yit_r1COS1
  client specified
  into table tab_allview1COS1.
" check left references : data object referenced ?
  loop at tab_savview1COS1 into tab_allview1COS1.
    read table tab_allview1COS1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1COS1
                       to yit_o1COS1.
    yit_o1COS1-flgnus = const_on.
    update yit_o1COS1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_COS
*--------------------------------------------------*
* Form SREL_COS : Select Reference Data Type COS   *
*--------------------------------------------------*
Form SREL_COS  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYCOS
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1COS
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1COS to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1COS to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3COS with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3COS to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_COS
*--------------------------------------------------*
* Form IORG_COS : Insert Origin.Maint.Data Type COS*
*--------------------------------------------------*
Form IORG_COS  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savCOS like yit_o1COS
                 occurs 0 with header line.
data: tab_savCOS_det like yit_o2COS
                     occurs 0 with header line.
Refresh: tab_savCOS, tab_savCOS_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCOS.
  tab_savCOS-flgnus = const_on.
  tab_savCOS-flgman = const_on.
  append tab_savCOS.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCOS_det.
  append tab_savCOS_det.
endloop. "at tab_org2.
if not tab_savCOS[] is initial.
  insert yit_o1COS client specified
                   from table tab_savCOS.
endif.
if not tab_savCOS_det[] is initial.
  insert yit_o2COS client specified
                   from table tab_savCOS_det.
endif.
clear sy-subrc.
endform. "IORG_COS
*--------------------------------------------------*
* Form CORG_COS : Change Origin.Maint.Data Type COS*
*--------------------------------------------------*
Form CORG_COS  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savCOS like yit_o1COS
                 occurs 0 with header line.
data: tab_savCOS_det like yit_o2COS
                     occurs 0 with header line.
Refresh: tab_savCOS, tab_savCOS_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCOS.
  append tab_savCOS.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCOS_det.
  append tab_savCOS_det.
endloop. "at tab_org2.
if not tab_savCOS[] is initial.
  update yit_o1COS client specified
                   from table tab_savCOS.
endif.
if not tab_savCOS_det[] is initial.
  update yit_o2COS client specified
                   from table tab_savCOS_det.
endif.
clear sy-subrc.
endform. "CORG_COS
*--------------------------------------------------*
* Form DORG_COS : Delete Origin.Maint.Data Type COS*
*--------------------------------------------------*
Form DORG_COS  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savCOS like yit_o1COS
                 occurs 0 with header line.
data: tab_savCOS_det like yit_o2COS
                     occurs 0 with header line.
Refresh: tab_savCOS, tab_savCOS_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCOS.
  append tab_savCOS.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCOS_det.
  append tab_savCOS_det.
endloop. "at tab_org2.
if not tab_savCOS[] is initial.
  delete yit_o1COS client specified
                   from table tab_savCOS.
endif.
if not tab_savCOS_det[] is initial.
  delete yit_o2COS client specified
                   from table tab_savCOS_det.
endif.
clear sy-subrc.
endform. "CORG_COS
*--------------------------------------------------*
* Form IREL_CRE : Insert Relationship DataType CRE *
*--------------------------------------------------*
Form IREL_CRE  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCRE like yit_r1CRE
                   occurs 0 with header line.
data:   tab_view1CRE1 like yit_o1CRE1
                   occurs 0 with header line.
Refresh tab_savCRE.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCRE.
  tab_savCRE-utype = utype.
  tab_savCRE-ident = ident.
  append tab_savCRE.
  move-corresponding tab_ref to tab_view1CRE1.
  tab_view1CRE1-flgnus = space.
  append tab_view1CRE1.
endloop. "at tab_ref.
insert yit_r1CRE client specified
                 from table tab_savCRE.
update yit_o1CRE1 client specified
                  from table tab_view1CRE1.
clear sy-subrc.
endform. "IREL_CRE
*--------------------------------------------------*
* Form CREL_CRE : Change Relationship DataType CRE *
*--------------------------------------------------*
Form CREL_CRE  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCRE like yit_r1CRE
                   occurs 0 with header line.
Refresh tab_savCRE.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCRE.
  tab_savCRE-utype = utype.
  tab_savCRE-ident = ident.
  append tab_savCRE.
endloop. "at tab_ref.
if not tab_savCRE[] is initial.
  update yit_r1CRE client specified
                   from table tab_savCRE.
endif.
clear sy-subrc.
endform. "CREL_CRE
*--------------------------------------------------*
* Form DREL_CRE : Delete Relationship DataType CRE *
*--------------------------------------------------*
Form DREL_CRE  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savCRE like yit_r1CRE
                   occurs 0 with header line,
        tab_savview1CRE1 like yit_o1CRE1
                         occurs 0 with header line,
        tab_allview1CRE1 like yit_o1CRE1
                         occurs 0 with header line.
Refresh tab_savCRE.
loop at tab_ref.
  move-corresponding tab_ref to tab_savCRE.
  tab_savCRE-utype = utype.
  tab_savCRE-ident = ident.
  append tab_savCRE.
  move-corresponding tab_ref to tab_savview1CRE1.
  append tab_savview1CRE1.
endloop. "at tab_ref.
if not tab_savCRE[] is initial.
  delete yit_r1CRE client specified
                   from table tab_savCRE.
" view: all referenced data objects
  select * from yit_r1CRE1
  client specified
  into table tab_allview1CRE1.
" check left references : data object referenced ?
  loop at tab_savview1CRE1 into tab_allview1CRE1.
    read table tab_allview1CRE1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1CRE1
                       to yit_o1CRE1.
    yit_o1CRE1-flgnus = const_on.
    update yit_o1CRE1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_CRE
*--------------------------------------------------*
* Form SREL_CRE : Select Reference Data Type CRE   *
*--------------------------------------------------*
Form SREL_CRE  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYCRE
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1CRE
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1CRE to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1CRE to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3CRE with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3CRE to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_CRE
*--------------------------------------------------*
* Form IORG_CRE : Insert Origin.Maint.Data Type CRE*
*--------------------------------------------------*
Form IORG_CRE  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savCRE like yit_o1CRE
                 occurs 0 with header line.
data: tab_savCRE_det like yit_o2CRE
                     occurs 0 with header line.
Refresh: tab_savCRE, tab_savCRE_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCRE.
  tab_savCRE-flgnus = const_on.
  tab_savCRE-flgman = const_on.
  append tab_savCRE.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCRE_det.
  append tab_savCRE_det.
endloop. "at tab_org2.
if not tab_savCRE[] is initial.
  insert yit_o1CRE client specified
                   from table tab_savCRE.
endif.
if not tab_savCRE_det[] is initial.
  insert yit_o2CRE client specified
                   from table tab_savCRE_det.
endif.
clear sy-subrc.
endform. "IORG_CRE
*--------------------------------------------------*
* Form CORG_CRE : Change Origin.Maint.Data Type CRE*
*--------------------------------------------------*
Form CORG_CRE  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savCRE like yit_o1CRE
                 occurs 0 with header line.
data: tab_savCRE_det like yit_o2CRE
                     occurs 0 with header line.
Refresh: tab_savCRE, tab_savCRE_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCRE.
  append tab_savCRE.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCRE_det.
  append tab_savCRE_det.
endloop. "at tab_org2.
if not tab_savCRE[] is initial.
  update yit_o1CRE client specified
                   from table tab_savCRE.
endif.
if not tab_savCRE_det[] is initial.
  update yit_o2CRE client specified
                   from table tab_savCRE_det.
endif.
clear sy-subrc.
endform. "CORG_CRE
*--------------------------------------------------*
* Form DORG_CRE : Delete Origin.Maint.Data Type CRE*
*--------------------------------------------------*
Form DORG_CRE  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savCRE like yit_o1CRE
                 occurs 0 with header line.
data: tab_savCRE_det like yit_o2CRE
                     occurs 0 with header line.
Refresh: tab_savCRE, tab_savCRE_det.
loop at tab_org.
  move-corresponding tab_org to tab_savCRE.
  append tab_savCRE.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savCRE_det.
  append tab_savCRE_det.
endloop. "at tab_org2.
if not tab_savCRE[] is initial.
  delete yit_o1CRE client specified
                   from table tab_savCRE.
endif.
if not tab_savCRE_det[] is initial.
  delete yit_o2CRE client specified
                   from table tab_savCRE_det.
endif.
clear sy-subrc.
endform. "CORG_CRE
*--------------------------------------------------*
* Form IREL_DEB : Insert Relationship DataType DEB *
*--------------------------------------------------*
Form IREL_DEB  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savDEB like yit_r1DEB
                   occurs 0 with header line.
data:   tab_view1DEB1 like yit_o1DEB1
                   occurs 0 with header line.
Refresh tab_savDEB.
loop at tab_ref.
  move-corresponding tab_ref to tab_savDEB.
  tab_savDEB-utype = utype.
  tab_savDEB-ident = ident.
  append tab_savDEB.
  move-corresponding tab_ref to tab_view1DEB1.
  tab_view1DEB1-flgnus = space.
  append tab_view1DEB1.
endloop. "at tab_ref.
insert yit_r1DEB client specified
                 from table tab_savDEB.
update yit_o1DEB1 client specified
                  from table tab_view1DEB1.
clear sy-subrc.
endform. "IREL_DEB
*--------------------------------------------------*
* Form CREL_DEB : Change Relationship DataType DEB *
*--------------------------------------------------*
Form CREL_DEB  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savDEB like yit_r1DEB
                   occurs 0 with header line.
Refresh tab_savDEB.
loop at tab_ref.
  move-corresponding tab_ref to tab_savDEB.
  tab_savDEB-utype = utype.
  tab_savDEB-ident = ident.
  append tab_savDEB.
endloop. "at tab_ref.
if not tab_savDEB[] is initial.
  update yit_r1DEB client specified
                   from table tab_savDEB.
endif.
clear sy-subrc.
endform. "CREL_DEB
*--------------------------------------------------*
* Form DREL_DEB : Delete Relationship DataType DEB *
*--------------------------------------------------*
Form DREL_DEB  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savDEB like yit_r1DEB
                   occurs 0 with header line,
        tab_savview1DEB1 like yit_o1DEB1
                         occurs 0 with header line,
        tab_allview1DEB1 like yit_o1DEB1
                         occurs 0 with header line.
Refresh tab_savDEB.
loop at tab_ref.
  move-corresponding tab_ref to tab_savDEB.
  tab_savDEB-utype = utype.
  tab_savDEB-ident = ident.
  append tab_savDEB.
  move-corresponding tab_ref to tab_savview1DEB1.
  append tab_savview1DEB1.
endloop. "at tab_ref.
if not tab_savDEB[] is initial.
  delete yit_r1DEB client specified
                   from table tab_savDEB.
" view: all referenced data objects
  select * from yit_r1DEB1
  client specified
  into table tab_allview1DEB1.
" check left references : data object referenced ?
  loop at tab_savview1DEB1 into tab_allview1DEB1.
    read table tab_allview1DEB1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1DEB1
                       to yit_o1DEB1.
    yit_o1DEB1-flgnus = const_on.
    update yit_o1DEB1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_DEB
*--------------------------------------------------*
* Form SREL_DEB : Select Reference Data Type DEB   *
*--------------------------------------------------*
Form SREL_DEB  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYDEB
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1DEB
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1DEB to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1DEB to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3DEB with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3DEB to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_DEB
*--------------------------------------------------*
* Form IORG_DEB : Insert Origin.Maint.Data Type DEB*
*--------------------------------------------------*
Form IORG_DEB  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savDEB like yit_o1DEB
                 occurs 0 with header line.
data: tab_savDEB_det like yit_o2DEB
                     occurs 0 with header line.
Refresh: tab_savDEB, tab_savDEB_det.
loop at tab_org.
  move-corresponding tab_org to tab_savDEB.
  tab_savDEB-flgnus = const_on.
  tab_savDEB-flgman = const_on.
  append tab_savDEB.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savDEB_det.
  append tab_savDEB_det.
endloop. "at tab_org2.
if not tab_savDEB[] is initial.
  insert yit_o1DEB client specified
                   from table tab_savDEB.
endif.
if not tab_savDEB_det[] is initial.
  insert yit_o2DEB client specified
                   from table tab_savDEB_det.
endif.
clear sy-subrc.
endform. "IORG_DEB
*--------------------------------------------------*
* Form CORG_DEB : Change Origin.Maint.Data Type DEB*
*--------------------------------------------------*
Form CORG_DEB  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savDEB like yit_o1DEB
                 occurs 0 with header line.
data: tab_savDEB_det like yit_o2DEB
                     occurs 0 with header line.
Refresh: tab_savDEB, tab_savDEB_det.
loop at tab_org.
  move-corresponding tab_org to tab_savDEB.
  append tab_savDEB.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savDEB_det.
  append tab_savDEB_det.
endloop. "at tab_org2.
if not tab_savDEB[] is initial.
  update yit_o1DEB client specified
                   from table tab_savDEB.
endif.
if not tab_savDEB_det[] is initial.
  update yit_o2DEB client specified
                   from table tab_savDEB_det.
endif.
clear sy-subrc.
endform. "CORG_DEB
*--------------------------------------------------*
* Form DORG_DEB : Delete Origin.Maint.Data Type DEB*
*--------------------------------------------------*
Form DORG_DEB  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savDEB like yit_o1DEB
                 occurs 0 with header line.
data: tab_savDEB_det like yit_o2DEB
                     occurs 0 with header line.
Refresh: tab_savDEB, tab_savDEB_det.
loop at tab_org.
  move-corresponding tab_org to tab_savDEB.
  append tab_savDEB.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savDEB_det.
  append tab_savDEB_det.
endloop. "at tab_org2.
if not tab_savDEB[] is initial.
  delete yit_o1DEB client specified
                   from table tab_savDEB.
endif.
if not tab_savDEB_det[] is initial.
  delete yit_o2DEB client specified
                   from table tab_savDEB_det.
endif.
clear sy-subrc.
endform. "CORG_DEB
*--------------------------------------------------*
* Form IREL_DOC : Insert Relationship DataType DOC *
*--------------------------------------------------*
Form IREL_DOC  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savDOC like yit_r1DOC
                   occurs 0 with header line.
data:   tab_view1DOC1 like yit_o1DOC1
                   occurs 0 with header line.
Refresh tab_savDOC.
loop at tab_ref.
  move-corresponding tab_ref to tab_savDOC.
  tab_savDOC-utype = utype.
  tab_savDOC-ident = ident.
  append tab_savDOC.
  move-corresponding tab_ref to tab_view1DOC1.
  tab_view1DOC1-flgnus = space.
  append tab_view1DOC1.
endloop. "at tab_ref.
insert yit_r1DOC client specified
                 from table tab_savDOC.
update yit_o1DOC1 client specified
                  from table tab_view1DOC1.
clear sy-subrc.
endform. "IREL_DOC
*--------------------------------------------------*
* Form CREL_DOC : Change Relationship DataType DOC *
*--------------------------------------------------*
Form CREL_DOC  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savDOC like yit_r1DOC
                   occurs 0 with header line.
Refresh tab_savDOC.
loop at tab_ref.
  move-corresponding tab_ref to tab_savDOC.
  tab_savDOC-utype = utype.
  tab_savDOC-ident = ident.
  append tab_savDOC.
endloop. "at tab_ref.
if not tab_savDOC[] is initial.
  update yit_r1DOC client specified
                   from table tab_savDOC.
endif.
clear sy-subrc.
endform. "CREL_DOC
*--------------------------------------------------*
* Form DREL_DOC : Delete Relationship DataType DOC *
*--------------------------------------------------*
Form DREL_DOC  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savDOC like yit_r1DOC
                   occurs 0 with header line,
        tab_savview1DOC1 like yit_o1DOC1
                         occurs 0 with header line,
        tab_allview1DOC1 like yit_o1DOC1
                         occurs 0 with header line.
Refresh tab_savDOC.
loop at tab_ref.
  move-corresponding tab_ref to tab_savDOC.
  tab_savDOC-utype = utype.
  tab_savDOC-ident = ident.
  append tab_savDOC.
  move-corresponding tab_ref to tab_savview1DOC1.
  append tab_savview1DOC1.
endloop. "at tab_ref.
if not tab_savDOC[] is initial.
  delete yit_r1DOC client specified
                   from table tab_savDOC.
" view: all referenced data objects
  select * from yit_r1DOC1
  client specified
  into table tab_allview1DOC1.
" check left references : data object referenced ?
  loop at tab_savview1DOC1 into tab_allview1DOC1.
    read table tab_allview1DOC1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1DOC1
                       to yit_o1DOC1.
    yit_o1DOC1-flgnus = const_on.
    update yit_o1DOC1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_DOC
*--------------------------------------------------*
* Form SREL_DOC : Select Reference Data Type DOC   *
*--------------------------------------------------*
Form SREL_DOC  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYDOC
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1DOC
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1DOC to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1DOC to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3DOC with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3DOC to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_DOC
*--------------------------------------------------*
* Form IORG_DOC : Insert Origin.Maint.Data Type DOC*
*--------------------------------------------------*
Form IORG_DOC  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savDOC like yit_o1DOC
                 occurs 0 with header line.
data: tab_savDOC_det like yit_o2DOC
                     occurs 0 with header line.
Refresh: tab_savDOC, tab_savDOC_det.
loop at tab_org.
  move-corresponding tab_org to tab_savDOC.
  tab_savDOC-flgnus = const_on.
  tab_savDOC-flgman = const_on.
  append tab_savDOC.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savDOC_det.
  append tab_savDOC_det.
endloop. "at tab_org2.
if not tab_savDOC[] is initial.
  insert yit_o1DOC client specified
                   from table tab_savDOC.
endif.
if not tab_savDOC_det[] is initial.
  insert yit_o2DOC client specified
                   from table tab_savDOC_det.
endif.
clear sy-subrc.
endform. "IORG_DOC
*--------------------------------------------------*
* Form CORG_DOC : Change Origin.Maint.Data Type DOC*
*--------------------------------------------------*
Form CORG_DOC  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savDOC like yit_o1DOC
                 occurs 0 with header line.
data: tab_savDOC_det like yit_o2DOC
                     occurs 0 with header line.
Refresh: tab_savDOC, tab_savDOC_det.
loop at tab_org.
  move-corresponding tab_org to tab_savDOC.
  append tab_savDOC.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savDOC_det.
  append tab_savDOC_det.
endloop. "at tab_org2.
if not tab_savDOC[] is initial.
  update yit_o1DOC client specified
                   from table tab_savDOC.
endif.
if not tab_savDOC_det[] is initial.
  update yit_o2DOC client specified
                   from table tab_savDOC_det.
endif.
clear sy-subrc.
endform. "CORG_DOC
*--------------------------------------------------*
* Form DORG_DOC : Delete Origin.Maint.Data Type DOC*
*--------------------------------------------------*
Form DORG_DOC  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savDOC like yit_o1DOC
                 occurs 0 with header line.
data: tab_savDOC_det like yit_o2DOC
                     occurs 0 with header line.
Refresh: tab_savDOC, tab_savDOC_det.
loop at tab_org.
  move-corresponding tab_org to tab_savDOC.
  append tab_savDOC.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savDOC_det.
  append tab_savDOC_det.
endloop. "at tab_org2.
if not tab_savDOC[] is initial.
  delete yit_o1DOC client specified
                   from table tab_savDOC.
endif.
if not tab_savDOC_det[] is initial.
  delete yit_o2DOC client specified
                   from table tab_savDOC_det.
endif.
clear sy-subrc.
endform. "CORG_DOC
*--------------------------------------------------*
* Form IREL_EQU : Insert Relationship DataType EQU *
*--------------------------------------------------*
Form IREL_EQU  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savEQU like yit_r1EQU
                   occurs 0 with header line.
data:   tab_view1EQU1 like yit_o1EQU1
                   occurs 0 with header line.
Refresh tab_savEQU.
loop at tab_ref.
  move-corresponding tab_ref to tab_savEQU.
  tab_savEQU-utype = utype.
  tab_savEQU-ident = ident.
  append tab_savEQU.
  move-corresponding tab_ref to tab_view1EQU1.
  tab_view1EQU1-flgnus = space.
  append tab_view1EQU1.
endloop. "at tab_ref.
insert yit_r1EQU client specified
                 from table tab_savEQU.
update yit_o1EQU1 client specified
                  from table tab_view1EQU1.
clear sy-subrc.
endform. "IREL_EQU
*--------------------------------------------------*
* Form CREL_EQU : Change Relationship DataType EQU *
*--------------------------------------------------*
Form CREL_EQU  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savEQU like yit_r1EQU
                   occurs 0 with header line.
Refresh tab_savEQU.
loop at tab_ref.
  move-corresponding tab_ref to tab_savEQU.
  tab_savEQU-utype = utype.
  tab_savEQU-ident = ident.
  append tab_savEQU.
endloop. "at tab_ref.
if not tab_savEQU[] is initial.
  update yit_r1EQU client specified
                   from table tab_savEQU.
endif.
clear sy-subrc.
endform. "CREL_EQU
*--------------------------------------------------*
* Form DREL_EQU : Delete Relationship DataType EQU *
*--------------------------------------------------*
Form DREL_EQU  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savEQU like yit_r1EQU
                   occurs 0 with header line,
        tab_savview1EQU1 like yit_o1EQU1
                         occurs 0 with header line,
        tab_allview1EQU1 like yit_o1EQU1
                         occurs 0 with header line.
Refresh tab_savEQU.
loop at tab_ref.
  move-corresponding tab_ref to tab_savEQU.
  tab_savEQU-utype = utype.
  tab_savEQU-ident = ident.
  append tab_savEQU.
  move-corresponding tab_ref to tab_savview1EQU1.
  append tab_savview1EQU1.
endloop. "at tab_ref.
if not tab_savEQU[] is initial.
  delete yit_r1EQU client specified
                   from table tab_savEQU.
" view: all referenced data objects
  select * from yit_r1EQU1
  client specified
  into table tab_allview1EQU1.
" check left references : data object referenced ?
  loop at tab_savview1EQU1 into tab_allview1EQU1.
    read table tab_allview1EQU1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1EQU1
                       to yit_o1EQU1.
    yit_o1EQU1-flgnus = const_on.
    update yit_o1EQU1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_EQU
*--------------------------------------------------*
* Form SREL_EQU : Select Reference Data Type EQU   *
*--------------------------------------------------*
Form SREL_EQU  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYEQU
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1EQU
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1EQU to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1EQU to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3EQU with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3EQU to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_EQU
*--------------------------------------------------*
* Form IORG_EQU : Insert Origin.Maint.Data Type EQU*
*--------------------------------------------------*
Form IORG_EQU  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savEQU like yit_o1EQU
                 occurs 0 with header line.
data: tab_savEQU_det like yit_o2EQU
                     occurs 0 with header line.
Refresh: tab_savEQU, tab_savEQU_det.
loop at tab_org.
  move-corresponding tab_org to tab_savEQU.
  tab_savEQU-flgnus = const_on.
  tab_savEQU-flgman = const_on.
  append tab_savEQU.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savEQU_det.
  append tab_savEQU_det.
endloop. "at tab_org2.
if not tab_savEQU[] is initial.
  insert yit_o1EQU client specified
                   from table tab_savEQU.
endif.
if not tab_savEQU_det[] is initial.
  insert yit_o2EQU client specified
                   from table tab_savEQU_det.
endif.
clear sy-subrc.
endform. "IORG_EQU
*--------------------------------------------------*
* Form CORG_EQU : Change Origin.Maint.Data Type EQU*
*--------------------------------------------------*
Form CORG_EQU  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savEQU like yit_o1EQU
                 occurs 0 with header line.
data: tab_savEQU_det like yit_o2EQU
                     occurs 0 with header line.
Refresh: tab_savEQU, tab_savEQU_det.
loop at tab_org.
  move-corresponding tab_org to tab_savEQU.
  append tab_savEQU.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savEQU_det.
  append tab_savEQU_det.
endloop. "at tab_org2.
if not tab_savEQU[] is initial.
  update yit_o1EQU client specified
                   from table tab_savEQU.
endif.
if not tab_savEQU_det[] is initial.
  update yit_o2EQU client specified
                   from table tab_savEQU_det.
endif.
clear sy-subrc.
endform. "CORG_EQU
*--------------------------------------------------*
* Form DORG_EQU : Delete Origin.Maint.Data Type EQU*
*--------------------------------------------------*
Form DORG_EQU  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savEQU like yit_o1EQU
                 occurs 0 with header line.
data: tab_savEQU_det like yit_o2EQU
                     occurs 0 with header line.
Refresh: tab_savEQU, tab_savEQU_det.
loop at tab_org.
  move-corresponding tab_org to tab_savEQU.
  append tab_savEQU.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savEQU_det.
  append tab_savEQU_det.
endloop. "at tab_org2.
if not tab_savEQU[] is initial.
  delete yit_o1EQU client specified
                   from table tab_savEQU.
endif.
if not tab_savEQU_det[] is initial.
  delete yit_o2EQU client specified
                   from table tab_savEQU_det.
endif.
clear sy-subrc.
endform. "CORG_EQU
*--------------------------------------------------*
* Form IREL_IPR : Insert Relationship DataType IPR *
*--------------------------------------------------*
Form IREL_IPR  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savIPR like yit_r1IPR
                   occurs 0 with header line.
data:   tab_view1IPR1 like yit_o1IPR1
                   occurs 0 with header line.
Refresh tab_savIPR.
loop at tab_ref.
  move-corresponding tab_ref to tab_savIPR.
  tab_savIPR-utype = utype.
  tab_savIPR-ident = ident.
  append tab_savIPR.
  move-corresponding tab_ref to tab_view1IPR1.
  tab_view1IPR1-flgnus = space.
  append tab_view1IPR1.
endloop. "at tab_ref.
insert yit_r1IPR client specified
                 from table tab_savIPR.
update yit_o1IPR1 client specified
                  from table tab_view1IPR1.
clear sy-subrc.
endform. "IREL_IPR
*--------------------------------------------------*
* Form CREL_IPR : Change Relationship DataType IPR *
*--------------------------------------------------*
Form CREL_IPR  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savIPR like yit_r1IPR
                   occurs 0 with header line.
Refresh tab_savIPR.
loop at tab_ref.
  move-corresponding tab_ref to tab_savIPR.
  tab_savIPR-utype = utype.
  tab_savIPR-ident = ident.
  append tab_savIPR.
endloop. "at tab_ref.
if not tab_savIPR[] is initial.
  update yit_r1IPR client specified
                   from table tab_savIPR.
endif.
clear sy-subrc.
endform. "CREL_IPR
*--------------------------------------------------*
* Form DREL_IPR : Delete Relationship DataType IPR *
*--------------------------------------------------*
Form DREL_IPR  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savIPR like yit_r1IPR
                   occurs 0 with header line,
        tab_savview1IPR1 like yit_o1IPR1
                         occurs 0 with header line,
        tab_allview1IPR1 like yit_o1IPR1
                         occurs 0 with header line.
Refresh tab_savIPR.
loop at tab_ref.
  move-corresponding tab_ref to tab_savIPR.
  tab_savIPR-utype = utype.
  tab_savIPR-ident = ident.
  append tab_savIPR.
  move-corresponding tab_ref to tab_savview1IPR1.
  append tab_savview1IPR1.
endloop. "at tab_ref.
if not tab_savIPR[] is initial.
  delete yit_r1IPR client specified
                   from table tab_savIPR.
" view: all referenced data objects
  select * from yit_r1IPR1
  client specified
  into table tab_allview1IPR1.
" check left references : data object referenced ?
  loop at tab_savview1IPR1 into tab_allview1IPR1.
    read table tab_allview1IPR1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1IPR1
                       to yit_o1IPR1.
    yit_o1IPR1-flgnus = const_on.
    update yit_o1IPR1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_IPR
*--------------------------------------------------*
* Form SREL_IPR : Select Reference Data Type IPR   *
*--------------------------------------------------*
Form SREL_IPR  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYIPR
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1IPR
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1IPR to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1IPR to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3IPR with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3IPR to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_IPR
*--------------------------------------------------*
* Form IORG_IPR : Insert Origin.Maint.Data Type IPR*
*--------------------------------------------------*
Form IORG_IPR  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savIPR like yit_o1IPR
                 occurs 0 with header line.
data: tab_savIPR_det like yit_o2IPR
                     occurs 0 with header line.
Refresh: tab_savIPR, tab_savIPR_det.
loop at tab_org.
  move-corresponding tab_org to tab_savIPR.
  tab_savIPR-flgnus = const_on.
  tab_savIPR-flgman = const_on.
  append tab_savIPR.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savIPR_det.
  append tab_savIPR_det.
endloop. "at tab_org2.
if not tab_savIPR[] is initial.
  insert yit_o1IPR client specified
                   from table tab_savIPR.
endif.
if not tab_savIPR_det[] is initial.
  insert yit_o2IPR client specified
                   from table tab_savIPR_det.
endif.
clear sy-subrc.
endform. "IORG_IPR
*--------------------------------------------------*
* Form CORG_IPR : Change Origin.Maint.Data Type IPR*
*--------------------------------------------------*
Form CORG_IPR  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savIPR like yit_o1IPR
                 occurs 0 with header line.
data: tab_savIPR_det like yit_o2IPR
                     occurs 0 with header line.
Refresh: tab_savIPR, tab_savIPR_det.
loop at tab_org.
  move-corresponding tab_org to tab_savIPR.
  append tab_savIPR.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savIPR_det.
  append tab_savIPR_det.
endloop. "at tab_org2.
if not tab_savIPR[] is initial.
  update yit_o1IPR client specified
                   from table tab_savIPR.
endif.
if not tab_savIPR_det[] is initial.
  update yit_o2IPR client specified
                   from table tab_savIPR_det.
endif.
clear sy-subrc.
endform. "CORG_IPR
*--------------------------------------------------*
* Form DORG_IPR : Delete Origin.Maint.Data Type IPR*
*--------------------------------------------------*
Form DORG_IPR  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savIPR like yit_o1IPR
                 occurs 0 with header line.
data: tab_savIPR_det like yit_o2IPR
                     occurs 0 with header line.
Refresh: tab_savIPR, tab_savIPR_det.
loop at tab_org.
  move-corresponding tab_org to tab_savIPR.
  append tab_savIPR.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savIPR_det.
  append tab_savIPR_det.
endloop. "at tab_org2.
if not tab_savIPR[] is initial.
  delete yit_o1IPR client specified
                   from table tab_savIPR.
endif.
if not tab_savIPR_det[] is initial.
  delete yit_o2IPR client specified
                   from table tab_savIPR_det.
endif.
clear sy-subrc.
endform. "CORG_IPR
*--------------------------------------------------*
* Form IREL_MAT : Insert Relationship DataType MAT *
*--------------------------------------------------*
Form IREL_MAT  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savMAT like yit_r1MAT
                   occurs 0 with header line.
data:   tab_view1MAT1 like yit_o1MAT1
                   occurs 0 with header line.
Refresh tab_savMAT.
loop at tab_ref.
  move-corresponding tab_ref to tab_savMAT.
  tab_savMAT-utype = utype.
  tab_savMAT-ident = ident.
  append tab_savMAT.
  move-corresponding tab_ref to tab_view1MAT1.
  tab_view1MAT1-flgnus = space.
  append tab_view1MAT1.
endloop. "at tab_ref.
insert yit_r1MAT client specified
                 from table tab_savMAT.
update yit_o1MAT1 client specified
                  from table tab_view1MAT1.
clear sy-subrc.
endform. "IREL_MAT
*--------------------------------------------------*
* Form CREL_MAT : Change Relationship DataType MAT *
*--------------------------------------------------*
Form CREL_MAT  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savMAT like yit_r1MAT
                   occurs 0 with header line.
Refresh tab_savMAT.
loop at tab_ref.
  move-corresponding tab_ref to tab_savMAT.
  tab_savMAT-utype = utype.
  tab_savMAT-ident = ident.
  append tab_savMAT.
endloop. "at tab_ref.
if not tab_savMAT[] is initial.
  update yit_r1MAT client specified
                   from table tab_savMAT.
endif.
clear sy-subrc.
endform. "CREL_MAT
*--------------------------------------------------*
* Form DREL_MAT : Delete Relationship DataType MAT *
*--------------------------------------------------*
Form DREL_MAT  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savMAT like yit_r1MAT
                   occurs 0 with header line,
        tab_savview1MAT1 like yit_o1MAT1
                         occurs 0 with header line,
        tab_allview1MAT1 like yit_o1MAT1
                         occurs 0 with header line.
Refresh tab_savMAT.
loop at tab_ref.
  move-corresponding tab_ref to tab_savMAT.
  tab_savMAT-utype = utype.
  tab_savMAT-ident = ident.
  append tab_savMAT.
  move-corresponding tab_ref to tab_savview1MAT1.
  append tab_savview1MAT1.
endloop. "at tab_ref.
if not tab_savMAT[] is initial.
  delete yit_r1MAT client specified
                   from table tab_savMAT.
" view: all referenced data objects
  select * from yit_r1MAT1
  client specified
  into table tab_allview1MAT1.
" check left references : data object referenced ?
  loop at tab_savview1MAT1 into tab_allview1MAT1.
    read table tab_allview1MAT1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1MAT1
                       to yit_o1MAT1.
    yit_o1MAT1-flgnus = const_on.
    update yit_o1MAT1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_MAT
*--------------------------------------------------*
* Form SREL_MAT : Select Reference Data Type MAT   *
*--------------------------------------------------*
Form SREL_MAT  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYMAT
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1MAT
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1MAT to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1MAT to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3MAT with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3MAT to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_MAT
*--------------------------------------------------*
* Form IORG_MAT : Insert Origin.Maint.Data Type MAT*
*--------------------------------------------------*
Form IORG_MAT  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savMAT like yit_o1MAT
                 occurs 0 with header line.
data: tab_savMAT_det like yit_o2MAT
                     occurs 0 with header line.
Refresh: tab_savMAT, tab_savMAT_det.
loop at tab_org.
  move-corresponding tab_org to tab_savMAT.
  tab_savMAT-flgnus = const_on.
  tab_savMAT-flgman = const_on.
  append tab_savMAT.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savMAT_det.
  append tab_savMAT_det.
endloop. "at tab_org2.
if not tab_savMAT[] is initial.
  insert yit_o1MAT client specified
                   from table tab_savMAT.
endif.
if not tab_savMAT_det[] is initial.
  insert yit_o2MAT client specified
                   from table tab_savMAT_det.
endif.
clear sy-subrc.
endform. "IORG_MAT
*--------------------------------------------------*
* Form CORG_MAT : Change Origin.Maint.Data Type MAT*
*--------------------------------------------------*
Form CORG_MAT  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savMAT like yit_o1MAT
                 occurs 0 with header line.
data: tab_savMAT_det like yit_o2MAT
                     occurs 0 with header line.
Refresh: tab_savMAT, tab_savMAT_det.
loop at tab_org.
  move-corresponding tab_org to tab_savMAT.
  append tab_savMAT.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savMAT_det.
  append tab_savMAT_det.
endloop. "at tab_org2.
if not tab_savMAT[] is initial.
  update yit_o1MAT client specified
                   from table tab_savMAT.
endif.
if not tab_savMAT_det[] is initial.
  update yit_o2MAT client specified
                   from table tab_savMAT_det.
endif.
clear sy-subrc.
endform. "CORG_MAT
*--------------------------------------------------*
* Form DORG_MAT : Delete Origin.Maint.Data Type MAT*
*--------------------------------------------------*
Form DORG_MAT  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savMAT like yit_o1MAT
                 occurs 0 with header line.
data: tab_savMAT_det like yit_o2MAT
                     occurs 0 with header line.
Refresh: tab_savMAT, tab_savMAT_det.
loop at tab_org.
  move-corresponding tab_org to tab_savMAT.
  append tab_savMAT.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savMAT_det.
  append tab_savMAT_det.
endloop. "at tab_org2.
if not tab_savMAT[] is initial.
  delete yit_o1MAT client specified
                   from table tab_savMAT.
endif.
if not tab_savMAT_det[] is initial.
  delete yit_o2MAT client specified
                   from table tab_savMAT_det.
endif.
clear sy-subrc.
endform. "CORG_MAT
*--------------------------------------------------*
* Form IREL_MPL : Insert Relationship DataType MPL *
*--------------------------------------------------*
Form IREL_MPL  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savMPL like yit_r1MPL
                   occurs 0 with header line.
data:   tab_view1MPL1 like yit_o1MPL1
                   occurs 0 with header line.
Refresh tab_savMPL.
loop at tab_ref.
  move-corresponding tab_ref to tab_savMPL.
  tab_savMPL-utype = utype.
  tab_savMPL-ident = ident.
  append tab_savMPL.
  move-corresponding tab_ref to tab_view1MPL1.
  tab_view1MPL1-flgnus = space.
  append tab_view1MPL1.
endloop. "at tab_ref.
insert yit_r1MPL client specified
                 from table tab_savMPL.
update yit_o1MPL1 client specified
                  from table tab_view1MPL1.
clear sy-subrc.
endform. "IREL_MPL
*--------------------------------------------------*
* Form CREL_MPL : Change Relationship DataType MPL *
*--------------------------------------------------*
Form CREL_MPL  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savMPL like yit_r1MPL
                   occurs 0 with header line.
Refresh tab_savMPL.
loop at tab_ref.
  move-corresponding tab_ref to tab_savMPL.
  tab_savMPL-utype = utype.
  tab_savMPL-ident = ident.
  append tab_savMPL.
endloop. "at tab_ref.
if not tab_savMPL[] is initial.
  update yit_r1MPL client specified
                   from table tab_savMPL.
endif.
clear sy-subrc.
endform. "CREL_MPL
*--------------------------------------------------*
* Form DREL_MPL : Delete Relationship DataType MPL *
*--------------------------------------------------*
Form DREL_MPL  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savMPL like yit_r1MPL
                   occurs 0 with header line,
        tab_savview1MPL1 like yit_o1MPL1
                         occurs 0 with header line,
        tab_allview1MPL1 like yit_o1MPL1
                         occurs 0 with header line.
Refresh tab_savMPL.
loop at tab_ref.
  move-corresponding tab_ref to tab_savMPL.
  tab_savMPL-utype = utype.
  tab_savMPL-ident = ident.
  append tab_savMPL.
  move-corresponding tab_ref to tab_savview1MPL1.
  append tab_savview1MPL1.
endloop. "at tab_ref.
if not tab_savMPL[] is initial.
  delete yit_r1MPL client specified
                   from table tab_savMPL.
" view: all referenced data objects
  select * from yit_r1MPL1
  client specified
  into table tab_allview1MPL1.
" check left references : data object referenced ?
  loop at tab_savview1MPL1 into tab_allview1MPL1.
    read table tab_allview1MPL1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1MPL1
                       to yit_o1MPL1.
    yit_o1MPL1-flgnus = const_on.
    update yit_o1MPL1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_MPL
*--------------------------------------------------*
* Form SREL_MPL : Select Reference Data Type MPL   *
*--------------------------------------------------*
Form SREL_MPL  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYMPL
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1MPL
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1MPL to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1MPL to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3MPL with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3MPL to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_MPL
*--------------------------------------------------*
* Form IORG_MPL : Insert Origin.Maint.Data Type MPL*
*--------------------------------------------------*
Form IORG_MPL  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savMPL like yit_o1MPL
                 occurs 0 with header line.
data: tab_savMPL_det like yit_o2MPL
                     occurs 0 with header line.
Refresh: tab_savMPL, tab_savMPL_det.
loop at tab_org.
  move-corresponding tab_org to tab_savMPL.
  tab_savMPL-flgnus = const_on.
  tab_savMPL-flgman = const_on.
  append tab_savMPL.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savMPL_det.
  append tab_savMPL_det.
endloop. "at tab_org2.
if not tab_savMPL[] is initial.
  insert yit_o1MPL client specified
                   from table tab_savMPL.
endif.
if not tab_savMPL_det[] is initial.
  insert yit_o2MPL client specified
                   from table tab_savMPL_det.
endif.
clear sy-subrc.
endform. "IORG_MPL
*--------------------------------------------------*
* Form CORG_MPL : Change Origin.Maint.Data Type MPL*
*--------------------------------------------------*
Form CORG_MPL  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savMPL like yit_o1MPL
                 occurs 0 with header line.
data: tab_savMPL_det like yit_o2MPL
                     occurs 0 with header line.
Refresh: tab_savMPL, tab_savMPL_det.
loop at tab_org.
  move-corresponding tab_org to tab_savMPL.
  append tab_savMPL.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savMPL_det.
  append tab_savMPL_det.
endloop. "at tab_org2.
if not tab_savMPL[] is initial.
  update yit_o1MPL client specified
                   from table tab_savMPL.
endif.
if not tab_savMPL_det[] is initial.
  update yit_o2MPL client specified
                   from table tab_savMPL_det.
endif.
clear sy-subrc.
endform. "CORG_MPL
*--------------------------------------------------*
* Form DORG_MPL : Delete Origin.Maint.Data Type MPL*
*--------------------------------------------------*
Form DORG_MPL  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savMPL like yit_o1MPL
                 occurs 0 with header line.
data: tab_savMPL_det like yit_o2MPL
                     occurs 0 with header line.
Refresh: tab_savMPL, tab_savMPL_det.
loop at tab_org.
  move-corresponding tab_org to tab_savMPL.
  append tab_savMPL.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savMPL_det.
  append tab_savMPL_det.
endloop. "at tab_org2.
if not tab_savMPL[] is initial.
  delete yit_o1MPL client specified
                   from table tab_savMPL.
endif.
if not tab_savMPL_det[] is initial.
  delete yit_o2MPL client specified
                   from table tab_savMPL_det.
endif.
clear sy-subrc.
endform. "CORG_MPL
*--------------------------------------------------*
* Form IREL_NET : Insert Relationship DataType NET *
*--------------------------------------------------*
Form IREL_NET  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savNET like yit_r1NET
                   occurs 0 with header line.
data:   tab_view1NET1 like yit_o1NET1
                   occurs 0 with header line.
Refresh tab_savNET.
loop at tab_ref.
  move-corresponding tab_ref to tab_savNET.
  tab_savNET-utype = utype.
  tab_savNET-ident = ident.
  append tab_savNET.
  move-corresponding tab_ref to tab_view1NET1.
  tab_view1NET1-flgnus = space.
  append tab_view1NET1.
endloop. "at tab_ref.
insert yit_r1NET client specified
                 from table tab_savNET.
update yit_o1NET1 client specified
                  from table tab_view1NET1.
clear sy-subrc.
endform. "IREL_NET
*--------------------------------------------------*
* Form CREL_NET : Change Relationship DataType NET *
*--------------------------------------------------*
Form CREL_NET  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savNET like yit_r1NET
                   occurs 0 with header line.
Refresh tab_savNET.
loop at tab_ref.
  move-corresponding tab_ref to tab_savNET.
  tab_savNET-utype = utype.
  tab_savNET-ident = ident.
  append tab_savNET.
endloop. "at tab_ref.
if not tab_savNET[] is initial.
  update yit_r1NET client specified
                   from table tab_savNET.
endif.
clear sy-subrc.
endform. "CREL_NET
*--------------------------------------------------*
* Form DREL_NET : Delete Relationship DataType NET *
*--------------------------------------------------*
Form DREL_NET  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savNET like yit_r1NET
                   occurs 0 with header line,
        tab_savview1NET1 like yit_o1NET1
                         occurs 0 with header line,
        tab_allview1NET1 like yit_o1NET1
                         occurs 0 with header line.
Refresh tab_savNET.
loop at tab_ref.
  move-corresponding tab_ref to tab_savNET.
  tab_savNET-utype = utype.
  tab_savNET-ident = ident.
  append tab_savNET.
  move-corresponding tab_ref to tab_savview1NET1.
  append tab_savview1NET1.
endloop. "at tab_ref.
if not tab_savNET[] is initial.
  delete yit_r1NET client specified
                   from table tab_savNET.
" view: all referenced data objects
  select * from yit_r1NET1
  client specified
  into table tab_allview1NET1.
" check left references : data object referenced ?
  loop at tab_savview1NET1 into tab_allview1NET1.
    read table tab_allview1NET1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1NET1
                       to yit_o1NET1.
    yit_o1NET1-flgnus = const_on.
    update yit_o1NET1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_NET
*--------------------------------------------------*
* Form SREL_NET : Select Reference Data Type NET   *
*--------------------------------------------------*
Form SREL_NET  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYNET
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1NET
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1NET to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1NET to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3NET with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3NET to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_NET
*--------------------------------------------------*
* Form IORG_NET : Insert Origin.Maint.Data Type NET*
*--------------------------------------------------*
Form IORG_NET  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savNET like yit_o1NET
                 occurs 0 with header line.
data: tab_savNET_det like yit_o2NET
                     occurs 0 with header line.
Refresh: tab_savNET, tab_savNET_det.
loop at tab_org.
  move-corresponding tab_org to tab_savNET.
  tab_savNET-flgnus = const_on.
  tab_savNET-flgman = const_on.
  append tab_savNET.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savNET_det.
  append tab_savNET_det.
endloop. "at tab_org2.
if not tab_savNET[] is initial.
  insert yit_o1NET client specified
                   from table tab_savNET.
endif.
if not tab_savNET_det[] is initial.
  insert yit_o2NET client specified
                   from table tab_savNET_det.
endif.
clear sy-subrc.
endform. "IORG_NET
*--------------------------------------------------*
* Form CORG_NET : Change Origin.Maint.Data Type NET*
*--------------------------------------------------*
Form CORG_NET  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savNET like yit_o1NET
                 occurs 0 with header line.
data: tab_savNET_det like yit_o2NET
                     occurs 0 with header line.
Refresh: tab_savNET, tab_savNET_det.
loop at tab_org.
  move-corresponding tab_org to tab_savNET.
  append tab_savNET.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savNET_det.
  append tab_savNET_det.
endloop. "at tab_org2.
if not tab_savNET[] is initial.
  update yit_o1NET client specified
                   from table tab_savNET.
endif.
if not tab_savNET_det[] is initial.
  update yit_o2NET client specified
                   from table tab_savNET_det.
endif.
clear sy-subrc.
endform. "CORG_NET
*--------------------------------------------------*
* Form DORG_NET : Delete Origin.Maint.Data Type NET*
*--------------------------------------------------*
Form DORG_NET  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savNET like yit_o1NET
                 occurs 0 with header line.
data: tab_savNET_det like yit_o2NET
                     occurs 0 with header line.
Refresh: tab_savNET, tab_savNET_det.
loop at tab_org.
  move-corresponding tab_org to tab_savNET.
  append tab_savNET.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savNET_det.
  append tab_savNET_det.
endloop. "at tab_org2.
if not tab_savNET[] is initial.
  delete yit_o1NET client specified
                   from table tab_savNET.
endif.
if not tab_savNET_det[] is initial.
  delete yit_o2NET client specified
                   from table tab_savNET_det.
endif.
clear sy-subrc.
endform. "CORG_NET
*--------------------------------------------------*
* Form IREL_OBJ : Insert Relationship DataType OBJ *
*--------------------------------------------------*
Form IREL_OBJ  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savOBJ like yit_r1OBJ
                   occurs 0 with header line.
data:   tab_view1OBJ1 like yit_o1OBJ1
                   occurs 0 with header line.
Refresh tab_savOBJ.
loop at tab_ref.
  move-corresponding tab_ref to tab_savOBJ.
  tab_savOBJ-utype = utype.
  tab_savOBJ-ident = ident.
  append tab_savOBJ.
  move-corresponding tab_ref to tab_view1OBJ1.
  tab_view1OBJ1-flgnus = space.
  append tab_view1OBJ1.
endloop. "at tab_ref.
insert yit_r1OBJ client specified
                 from table tab_savOBJ.
update yit_o1OBJ1 client specified
                  from table tab_view1OBJ1.
clear sy-subrc.
endform. "IREL_OBJ
*--------------------------------------------------*
* Form CREL_OBJ : Change Relationship DataType OBJ *
*--------------------------------------------------*
Form CREL_OBJ  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savOBJ like yit_r1OBJ
                   occurs 0 with header line.
Refresh tab_savOBJ.
loop at tab_ref.
  move-corresponding tab_ref to tab_savOBJ.
  tab_savOBJ-utype = utype.
  tab_savOBJ-ident = ident.
  append tab_savOBJ.
endloop. "at tab_ref.
if not tab_savOBJ[] is initial.
  update yit_r1OBJ client specified
                   from table tab_savOBJ.
endif.
clear sy-subrc.
endform. "CREL_OBJ
*--------------------------------------------------*
* Form DREL_OBJ : Delete Relationship DataType OBJ *
*--------------------------------------------------*
Form DREL_OBJ  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savOBJ like yit_r1OBJ
                   occurs 0 with header line,
        tab_savview1OBJ1 like yit_o1OBJ1
                         occurs 0 with header line,
        tab_allview1OBJ1 like yit_o1OBJ1
                         occurs 0 with header line.
Refresh tab_savOBJ.
loop at tab_ref.
  move-corresponding tab_ref to tab_savOBJ.
  tab_savOBJ-utype = utype.
  tab_savOBJ-ident = ident.
  append tab_savOBJ.
  move-corresponding tab_ref to tab_savview1OBJ1.
  append tab_savview1OBJ1.
endloop. "at tab_ref.
if not tab_savOBJ[] is initial.
  delete yit_r1OBJ client specified
                   from table tab_savOBJ.
" view: all referenced data objects
  select * from yit_r1OBJ1
  client specified
  into table tab_allview1OBJ1.
" check left references : data object referenced ?
  loop at tab_savview1OBJ1 into tab_allview1OBJ1.
    read table tab_allview1OBJ1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1OBJ1
                       to yit_o1OBJ1.
    yit_o1OBJ1-flgnus = const_on.
    update yit_o1OBJ1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_OBJ
*--------------------------------------------------*
* Form SREL_OBJ : Select Reference Data Type OBJ   *
*--------------------------------------------------*
Form SREL_OBJ  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYOBJ
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1OBJ
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1OBJ to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1OBJ to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3OBJ with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3OBJ to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_OBJ
*--------------------------------------------------*
* Form IORG_OBJ : Insert Origin.Maint.Data Type OBJ*
*--------------------------------------------------*
Form IORG_OBJ  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savOBJ like yit_o1OBJ
                 occurs 0 with header line.
data: tab_savOBJ_det like yit_o2OBJ
                     occurs 0 with header line.
Refresh: tab_savOBJ, tab_savOBJ_det.
loop at tab_org.
  move-corresponding tab_org to tab_savOBJ.
  tab_savOBJ-flgnus = const_on.
  tab_savOBJ-flgman = const_on.
  append tab_savOBJ.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savOBJ_det.
  append tab_savOBJ_det.
endloop. "at tab_org2.
if not tab_savOBJ[] is initial.
  insert yit_o1OBJ client specified
                   from table tab_savOBJ.
endif.
if not tab_savOBJ_det[] is initial.
  insert yit_o2OBJ client specified
                   from table tab_savOBJ_det.
endif.
clear sy-subrc.
endform. "IORG_OBJ
*--------------------------------------------------*
* Form CORG_OBJ : Change Origin.Maint.Data Type OBJ*
*--------------------------------------------------*
Form CORG_OBJ  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savOBJ like yit_o1OBJ
                 occurs 0 with header line.
data: tab_savOBJ_det like yit_o2OBJ
                     occurs 0 with header line.
Refresh: tab_savOBJ, tab_savOBJ_det.
loop at tab_org.
  move-corresponding tab_org to tab_savOBJ.
  append tab_savOBJ.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savOBJ_det.
  append tab_savOBJ_det.
endloop. "at tab_org2.
if not tab_savOBJ[] is initial.
  update yit_o1OBJ client specified
                   from table tab_savOBJ.
endif.
if not tab_savOBJ_det[] is initial.
  update yit_o2OBJ client specified
                   from table tab_savOBJ_det.
endif.
clear sy-subrc.
endform. "CORG_OBJ
*--------------------------------------------------*
* Form DORG_OBJ : Delete Origin.Maint.Data Type OBJ*
*--------------------------------------------------*
Form DORG_OBJ  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savOBJ like yit_o1OBJ
                 occurs 0 with header line.
data: tab_savOBJ_det like yit_o2OBJ
                     occurs 0 with header line.
Refresh: tab_savOBJ, tab_savOBJ_det.
loop at tab_org.
  move-corresponding tab_org to tab_savOBJ.
  append tab_savOBJ.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savOBJ_det.
  append tab_savOBJ_det.
endloop. "at tab_org2.
if not tab_savOBJ[] is initial.
  delete yit_o1OBJ client specified
                   from table tab_savOBJ.
endif.
if not tab_savOBJ_det[] is initial.
  delete yit_o2OBJ client specified
                   from table tab_savOBJ_det.
endif.
clear sy-subrc.
endform. "CORG_OBJ
*--------------------------------------------------*
* Form IREL_ORD : Insert Relationship DataType ORD *
*--------------------------------------------------*
Form IREL_ORD  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savORD like yit_r1ORD
                   occurs 0 with header line.
data:   tab_view1ORD1 like yit_o1ORD1
                   occurs 0 with header line.
Refresh tab_savORD.
loop at tab_ref.
  move-corresponding tab_ref to tab_savORD.
  tab_savORD-utype = utype.
  tab_savORD-ident = ident.
  append tab_savORD.
  move-corresponding tab_ref to tab_view1ORD1.
  tab_view1ORD1-flgnus = space.
  append tab_view1ORD1.
endloop. "at tab_ref.
insert yit_r1ORD client specified
                 from table tab_savORD.
update yit_o1ORD1 client specified
                  from table tab_view1ORD1.
clear sy-subrc.
endform. "IREL_ORD
*--------------------------------------------------*
* Form CREL_ORD : Change Relationship DataType ORD *
*--------------------------------------------------*
Form CREL_ORD  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savORD like yit_r1ORD
                   occurs 0 with header line.
Refresh tab_savORD.
loop at tab_ref.
  move-corresponding tab_ref to tab_savORD.
  tab_savORD-utype = utype.
  tab_savORD-ident = ident.
  append tab_savORD.
endloop. "at tab_ref.
if not tab_savORD[] is initial.
  update yit_r1ORD client specified
                   from table tab_savORD.
endif.
clear sy-subrc.
endform. "CREL_ORD
*--------------------------------------------------*
* Form DREL_ORD : Delete Relationship DataType ORD *
*--------------------------------------------------*
Form DREL_ORD  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savORD like yit_r1ORD
                   occurs 0 with header line,
        tab_savview1ORD1 like yit_o1ORD1
                         occurs 0 with header line,
        tab_allview1ORD1 like yit_o1ORD1
                         occurs 0 with header line.
Refresh tab_savORD.
loop at tab_ref.
  move-corresponding tab_ref to tab_savORD.
  tab_savORD-utype = utype.
  tab_savORD-ident = ident.
  append tab_savORD.
  move-corresponding tab_ref to tab_savview1ORD1.
  append tab_savview1ORD1.
endloop. "at tab_ref.
if not tab_savORD[] is initial.
  delete yit_r1ORD client specified
                   from table tab_savORD.
" view: all referenced data objects
  select * from yit_r1ORD1
  client specified
  into table tab_allview1ORD1.
" check left references : data object referenced ?
  loop at tab_savview1ORD1 into tab_allview1ORD1.
    read table tab_allview1ORD1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1ORD1
                       to yit_o1ORD1.
    yit_o1ORD1-flgnus = const_on.
    update yit_o1ORD1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_ORD
*--------------------------------------------------*
* Form SREL_ORD : Select Reference Data Type ORD   *
*--------------------------------------------------*
Form SREL_ORD  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYORD
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1ORD
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1ORD to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1ORD to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3ORD with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3ORD to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_ORD
*--------------------------------------------------*
* Form IORG_ORD : Insert Origin.Maint.Data Type ORD*
*--------------------------------------------------*
Form IORG_ORD  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savORD like yit_o1ORD
                 occurs 0 with header line.
data: tab_savORD_det like yit_o2ORD
                     occurs 0 with header line.
Refresh: tab_savORD, tab_savORD_det.
loop at tab_org.
  move-corresponding tab_org to tab_savORD.
  tab_savORD-flgnus = const_on.
  tab_savORD-flgman = const_on.
  append tab_savORD.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savORD_det.
  append tab_savORD_det.
endloop. "at tab_org2.
if not tab_savORD[] is initial.
  insert yit_o1ORD client specified
                   from table tab_savORD.
endif.
if not tab_savORD_det[] is initial.
  insert yit_o2ORD client specified
                   from table tab_savORD_det.
endif.
clear sy-subrc.
endform. "IORG_ORD
*--------------------------------------------------*
* Form CORG_ORD : Change Origin.Maint.Data Type ORD*
*--------------------------------------------------*
Form CORG_ORD  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savORD like yit_o1ORD
                 occurs 0 with header line.
data: tab_savORD_det like yit_o2ORD
                     occurs 0 with header line.
Refresh: tab_savORD, tab_savORD_det.
loop at tab_org.
  move-corresponding tab_org to tab_savORD.
  append tab_savORD.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savORD_det.
  append tab_savORD_det.
endloop. "at tab_org2.
if not tab_savORD[] is initial.
  update yit_o1ORD client specified
                   from table tab_savORD.
endif.
if not tab_savORD_det[] is initial.
  update yit_o2ORD client specified
                   from table tab_savORD_det.
endif.
clear sy-subrc.
endform. "CORG_ORD
*--------------------------------------------------*
* Form DORG_ORD : Delete Origin.Maint.Data Type ORD*
*--------------------------------------------------*
Form DORG_ORD  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savORD like yit_o1ORD
                 occurs 0 with header line.
data: tab_savORD_det like yit_o2ORD
                     occurs 0 with header line.
Refresh: tab_savORD, tab_savORD_det.
loop at tab_org.
  move-corresponding tab_org to tab_savORD.
  append tab_savORD.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savORD_det.
  append tab_savORD_det.
endloop. "at tab_org2.
if not tab_savORD[] is initial.
  delete yit_o1ORD client specified
                   from table tab_savORD.
endif.
if not tab_savORD_det[] is initial.
  delete yit_o2ORD client specified
                   from table tab_savORD_det.
endif.
clear sy-subrc.
endform. "CORG_ORD
*--------------------------------------------------*
* Form IREL_PER : Insert Relationship DataType PER *
*--------------------------------------------------*
Form IREL_PER  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savPER like yit_r1PER
                   occurs 0 with header line.
data:   tab_view1PER1 like yit_o1PER1
                   occurs 0 with header line.
Refresh tab_savPER.
loop at tab_ref.
  move-corresponding tab_ref to tab_savPER.
  tab_savPER-utype = utype.
  tab_savPER-ident = ident.
  append tab_savPER.
  move-corresponding tab_ref to tab_view1PER1.
  tab_view1PER1-flgnus = space.
  append tab_view1PER1.
endloop. "at tab_ref.
insert yit_r1PER client specified
                 from table tab_savPER.
update yit_o1PER1 client specified
                  from table tab_view1PER1.
clear sy-subrc.
endform. "IREL_PER
*--------------------------------------------------*
* Form CREL_PER : Change Relationship DataType PER *
*--------------------------------------------------*
Form CREL_PER  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savPER like yit_r1PER
                   occurs 0 with header line.
Refresh tab_savPER.
loop at tab_ref.
  move-corresponding tab_ref to tab_savPER.
  tab_savPER-utype = utype.
  tab_savPER-ident = ident.
  append tab_savPER.
endloop. "at tab_ref.
if not tab_savPER[] is initial.
  update yit_r1PER client specified
                   from table tab_savPER.
endif.
clear sy-subrc.
endform. "CREL_PER
*--------------------------------------------------*
* Form DREL_PER : Delete Relationship DataType PER *
*--------------------------------------------------*
Form DREL_PER  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savPER like yit_r1PER
                   occurs 0 with header line,
        tab_savview1PER1 like yit_o1PER1
                         occurs 0 with header line,
        tab_allview1PER1 like yit_o1PER1
                         occurs 0 with header line.
Refresh tab_savPER.
loop at tab_ref.
  move-corresponding tab_ref to tab_savPER.
  tab_savPER-utype = utype.
  tab_savPER-ident = ident.
  append tab_savPER.
  move-corresponding tab_ref to tab_savview1PER1.
  append tab_savview1PER1.
endloop. "at tab_ref.
if not tab_savPER[] is initial.
  delete yit_r1PER client specified
                   from table tab_savPER.
" view: all referenced data objects
  select * from yit_r1PER1
  client specified
  into table tab_allview1PER1.
" check left references : data object referenced ?
  loop at tab_savview1PER1 into tab_allview1PER1.
    read table tab_allview1PER1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1PER1
                       to yit_o1PER1.
    yit_o1PER1-flgnus = const_on.
    update yit_o1PER1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_PER
*--------------------------------------------------*
* Form SREL_PER : Select Reference Data Type PER   *
*--------------------------------------------------*
Form SREL_PER  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYPER
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1PER
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1PER to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1PER to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3PER with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3PER to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_PER
*--------------------------------------------------*
* Form IORG_PER : Insert Origin.Maint.Data Type PER*
*--------------------------------------------------*
Form IORG_PER  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savPER like yit_o1PER
                 occurs 0 with header line.
data: tab_savPER_det like yit_o2PER
                     occurs 0 with header line.
Refresh: tab_savPER, tab_savPER_det.
loop at tab_org.
  move-corresponding tab_org to tab_savPER.
  tab_savPER-flgnus = const_on.
  tab_savPER-flgman = const_on.
  append tab_savPER.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savPER_det.
  append tab_savPER_det.
endloop. "at tab_org2.
if not tab_savPER[] is initial.
  insert yit_o1PER client specified
                   from table tab_savPER.
endif.
if not tab_savPER_det[] is initial.
  insert yit_o2PER client specified
                   from table tab_savPER_det.
endif.
clear sy-subrc.
endform. "IORG_PER
*--------------------------------------------------*
* Form CORG_PER : Change Origin.Maint.Data Type PER*
*--------------------------------------------------*
Form CORG_PER  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savPER like yit_o1PER
                 occurs 0 with header line.
data: tab_savPER_det like yit_o2PER
                     occurs 0 with header line.
Refresh: tab_savPER, tab_savPER_det.
loop at tab_org.
  move-corresponding tab_org to tab_savPER.
  append tab_savPER.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savPER_det.
  append tab_savPER_det.
endloop. "at tab_org2.
if not tab_savPER[] is initial.
  update yit_o1PER client specified
                   from table tab_savPER.
endif.
if not tab_savPER_det[] is initial.
  update yit_o2PER client specified
                   from table tab_savPER_det.
endif.
clear sy-subrc.
endform. "CORG_PER
*--------------------------------------------------*
* Form DORG_PER : Delete Origin.Maint.Data Type PER*
*--------------------------------------------------*
Form DORG_PER  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savPER like yit_o1PER
                 occurs 0 with header line.
data: tab_savPER_det like yit_o2PER
                     occurs 0 with header line.
Refresh: tab_savPER, tab_savPER_det.
loop at tab_org.
  move-corresponding tab_org to tab_savPER.
  append tab_savPER.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savPER_det.
  append tab_savPER_det.
endloop. "at tab_org2.
if not tab_savPER[] is initial.
  delete yit_o1PER client specified
                   from table tab_savPER.
endif.
if not tab_savPER_det[] is initial.
  delete yit_o2PER client specified
                   from table tab_savPER_det.
endif.
clear sy-subrc.
endform. "CORG_PER
*--------------------------------------------------*
* Form IREL_PRC : Insert Relationship DataType PRC *
*--------------------------------------------------*
Form IREL_PRC  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savPRC like yit_r1PRC
                   occurs 0 with header line.
data:   tab_view1PRC1 like yit_o1PRC1
                   occurs 0 with header line.
Refresh tab_savPRC.
loop at tab_ref.
  move-corresponding tab_ref to tab_savPRC.
  tab_savPRC-utype = utype.
  tab_savPRC-ident = ident.
  append tab_savPRC.
  move-corresponding tab_ref to tab_view1PRC1.
  tab_view1PRC1-flgnus = space.
  append tab_view1PRC1.
endloop. "at tab_ref.
insert yit_r1PRC client specified
                 from table tab_savPRC.
update yit_o1PRC1 client specified
                  from table tab_view1PRC1.
clear sy-subrc.
endform. "IREL_PRC
*--------------------------------------------------*
* Form CREL_PRC : Change Relationship DataType PRC *
*--------------------------------------------------*
Form CREL_PRC  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savPRC like yit_r1PRC
                   occurs 0 with header line.
Refresh tab_savPRC.
loop at tab_ref.
  move-corresponding tab_ref to tab_savPRC.
  tab_savPRC-utype = utype.
  tab_savPRC-ident = ident.
  append tab_savPRC.
endloop. "at tab_ref.
if not tab_savPRC[] is initial.
  update yit_r1PRC client specified
                   from table tab_savPRC.
endif.
clear sy-subrc.
endform. "CREL_PRC
*--------------------------------------------------*
* Form DREL_PRC : Delete Relationship DataType PRC *
*--------------------------------------------------*
Form DREL_PRC  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savPRC like yit_r1PRC
                   occurs 0 with header line,
        tab_savview1PRC1 like yit_o1PRC1
                         occurs 0 with header line,
        tab_allview1PRC1 like yit_o1PRC1
                         occurs 0 with header line.
Refresh tab_savPRC.
loop at tab_ref.
  move-corresponding tab_ref to tab_savPRC.
  tab_savPRC-utype = utype.
  tab_savPRC-ident = ident.
  append tab_savPRC.
  move-corresponding tab_ref to tab_savview1PRC1.
  append tab_savview1PRC1.
endloop. "at tab_ref.
if not tab_savPRC[] is initial.
  delete yit_r1PRC client specified
                   from table tab_savPRC.
" view: all referenced data objects
  select * from yit_r1PRC1
  client specified
  into table tab_allview1PRC1.
" check left references : data object referenced ?
  loop at tab_savview1PRC1 into tab_allview1PRC1.
    read table tab_allview1PRC1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1PRC1
                       to yit_o1PRC1.
    yit_o1PRC1-flgnus = const_on.
    update yit_o1PRC1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_PRC
*--------------------------------------------------*
* Form SREL_PRC : Select Reference Data Type PRC   *
*--------------------------------------------------*
Form SREL_PRC  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYPRC
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1PRC
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1PRC to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1PRC to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3PRC with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3PRC to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_PRC
*--------------------------------------------------*
* Form IORG_PRC : Insert Origin.Maint.Data Type PRC*
*--------------------------------------------------*
Form IORG_PRC  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savPRC like yit_o1PRC
                 occurs 0 with header line.
data: tab_savPRC_det like yit_o2PRC
                     occurs 0 with header line.
Refresh: tab_savPRC, tab_savPRC_det.
loop at tab_org.
  move-corresponding tab_org to tab_savPRC.
  tab_savPRC-flgnus = const_on.
  tab_savPRC-flgman = const_on.
  append tab_savPRC.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savPRC_det.
  append tab_savPRC_det.
endloop. "at tab_org2.
if not tab_savPRC[] is initial.
  insert yit_o1PRC client specified
                   from table tab_savPRC.
endif.
if not tab_savPRC_det[] is initial.
  insert yit_o2PRC client specified
                   from table tab_savPRC_det.
endif.
clear sy-subrc.
endform. "IORG_PRC
*--------------------------------------------------*
* Form CORG_PRC : Change Origin.Maint.Data Type PRC*
*--------------------------------------------------*
Form CORG_PRC  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savPRC like yit_o1PRC
                 occurs 0 with header line.
data: tab_savPRC_det like yit_o2PRC
                     occurs 0 with header line.
Refresh: tab_savPRC, tab_savPRC_det.
loop at tab_org.
  move-corresponding tab_org to tab_savPRC.
  append tab_savPRC.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savPRC_det.
  append tab_savPRC_det.
endloop. "at tab_org2.
if not tab_savPRC[] is initial.
  update yit_o1PRC client specified
                   from table tab_savPRC.
endif.
if not tab_savPRC_det[] is initial.
  update yit_o2PRC client specified
                   from table tab_savPRC_det.
endif.
clear sy-subrc.
endform. "CORG_PRC
*--------------------------------------------------*
* Form DORG_PRC : Delete Origin.Maint.Data Type PRC*
*--------------------------------------------------*
Form DORG_PRC  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savPRC like yit_o1PRC
                 occurs 0 with header line.
data: tab_savPRC_det like yit_o2PRC
                     occurs 0 with header line.
Refresh: tab_savPRC, tab_savPRC_det.
loop at tab_org.
  move-corresponding tab_org to tab_savPRC.
  append tab_savPRC.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savPRC_det.
  append tab_savPRC_det.
endloop. "at tab_org2.
if not tab_savPRC[] is initial.
  delete yit_o1PRC client specified
                   from table tab_savPRC.
endif.
if not tab_savPRC_det[] is initial.
  delete yit_o2PRC client specified
                   from table tab_savPRC_det.
endif.
clear sy-subrc.
endform. "CORG_PRC
*--------------------------------------------------*
* Form IREL_PRO : Insert Relationship DataType PRO *
*--------------------------------------------------*
Form IREL_PRO  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savPRO like yit_r1PRO
                   occurs 0 with header line.
data:   tab_view1PRO1 like yit_o1PRO1
                   occurs 0 with header line.
Refresh tab_savPRO.
loop at tab_ref.
  move-corresponding tab_ref to tab_savPRO.
  tab_savPRO-utype = utype.
  tab_savPRO-ident = ident.
  append tab_savPRO.
  move-corresponding tab_ref to tab_view1PRO1.
  tab_view1PRO1-flgnus = space.
  append tab_view1PRO1.
endloop. "at tab_ref.
insert yit_r1PRO client specified
                 from table tab_savPRO.
update yit_o1PRO1 client specified
                  from table tab_view1PRO1.
clear sy-subrc.
endform. "IREL_PRO
*--------------------------------------------------*
* Form CREL_PRO : Change Relationship DataType PRO *
*--------------------------------------------------*
Form CREL_PRO  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savPRO like yit_r1PRO
                   occurs 0 with header line.
Refresh tab_savPRO.
loop at tab_ref.
  move-corresponding tab_ref to tab_savPRO.
  tab_savPRO-utype = utype.
  tab_savPRO-ident = ident.
  append tab_savPRO.
endloop. "at tab_ref.
if not tab_savPRO[] is initial.
  update yit_r1PRO client specified
                   from table tab_savPRO.
endif.
clear sy-subrc.
endform. "CREL_PRO
*--------------------------------------------------*
* Form DREL_PRO : Delete Relationship DataType PRO *
*--------------------------------------------------*
Form DREL_PRO  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savPRO like yit_r1PRO
                   occurs 0 with header line,
        tab_savview1PRO1 like yit_o1PRO1
                         occurs 0 with header line,
        tab_allview1PRO1 like yit_o1PRO1
                         occurs 0 with header line.
Refresh tab_savPRO.
loop at tab_ref.
  move-corresponding tab_ref to tab_savPRO.
  tab_savPRO-utype = utype.
  tab_savPRO-ident = ident.
  append tab_savPRO.
  move-corresponding tab_ref to tab_savview1PRO1.
  append tab_savview1PRO1.
endloop. "at tab_ref.
if not tab_savPRO[] is initial.
  delete yit_r1PRO client specified
                   from table tab_savPRO.
" view: all referenced data objects
  select * from yit_r1PRO1
  client specified
  into table tab_allview1PRO1.
" check left references : data object referenced ?
  loop at tab_savview1PRO1 into tab_allview1PRO1.
    read table tab_allview1PRO1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1PRO1
                       to yit_o1PRO1.
    yit_o1PRO1-flgnus = const_on.
    update yit_o1PRO1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_PRO
*--------------------------------------------------*
* Form SREL_PRO : Select Reference Data Type PRO   *
*--------------------------------------------------*
Form SREL_PRO  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYPRO
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1PRO
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1PRO to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1PRO to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3PRO with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3PRO to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_PRO
*--------------------------------------------------*
* Form IORG_PRO : Insert Origin.Maint.Data Type PRO*
*--------------------------------------------------*
Form IORG_PRO  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savPRO like yit_o1PRO
                 occurs 0 with header line.
data: tab_savPRO_det like yit_o2PRO
                     occurs 0 with header line.
Refresh: tab_savPRO, tab_savPRO_det.
loop at tab_org.
  move-corresponding tab_org to tab_savPRO.
  tab_savPRO-flgnus = const_on.
  tab_savPRO-flgman = const_on.
  append tab_savPRO.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savPRO_det.
  append tab_savPRO_det.
endloop. "at tab_org2.
if not tab_savPRO[] is initial.
  insert yit_o1PRO client specified
                   from table tab_savPRO.
endif.
if not tab_savPRO_det[] is initial.
  insert yit_o2PRO client specified
                   from table tab_savPRO_det.
endif.
clear sy-subrc.
endform. "IORG_PRO
*--------------------------------------------------*
* Form CORG_PRO : Change Origin.Maint.Data Type PRO*
*--------------------------------------------------*
Form CORG_PRO  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savPRO like yit_o1PRO
                 occurs 0 with header line.
data: tab_savPRO_det like yit_o2PRO
                     occurs 0 with header line.
Refresh: tab_savPRO, tab_savPRO_det.
loop at tab_org.
  move-corresponding tab_org to tab_savPRO.
  append tab_savPRO.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savPRO_det.
  append tab_savPRO_det.
endloop. "at tab_org2.
if not tab_savPRO[] is initial.
  update yit_o1PRO client specified
                   from table tab_savPRO.
endif.
if not tab_savPRO_det[] is initial.
  update yit_o2PRO client specified
                   from table tab_savPRO_det.
endif.
clear sy-subrc.
endform. "CORG_PRO
*--------------------------------------------------*
* Form DORG_PRO : Delete Origin.Maint.Data Type PRO*
*--------------------------------------------------*
Form DORG_PRO  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savPRO like yit_o1PRO
                 occurs 0 with header line.
data: tab_savPRO_det like yit_o2PRO
                     occurs 0 with header line.
Refresh: tab_savPRO, tab_savPRO_det.
loop at tab_org.
  move-corresponding tab_org to tab_savPRO.
  append tab_savPRO.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savPRO_det.
  append tab_savPRO_det.
endloop. "at tab_org2.
if not tab_savPRO[] is initial.
  delete yit_o1PRO client specified
                   from table tab_savPRO.
endif.
if not tab_savPRO_det[] is initial.
  delete yit_o2PRO client specified
                   from table tab_savPRO_det.
endif.
clear sy-subrc.
endform. "CORG_PRO
*--------------------------------------------------*
* Form IREL_ROU : Insert Relationship DataType ROU *
*--------------------------------------------------*
Form IREL_ROU  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savROU like yit_r1ROU
                   occurs 0 with header line.
data:   tab_view1ROU1 like yit_o1ROU1
                   occurs 0 with header line.
Refresh tab_savROU.
loop at tab_ref.
  move-corresponding tab_ref to tab_savROU.
  tab_savROU-utype = utype.
  tab_savROU-ident = ident.
  append tab_savROU.
  move-corresponding tab_ref to tab_view1ROU1.
  tab_view1ROU1-flgnus = space.
  append tab_view1ROU1.
endloop. "at tab_ref.
insert yit_r1ROU client specified
                 from table tab_savROU.
update yit_o1ROU1 client specified
                  from table tab_view1ROU1.
clear sy-subrc.
endform. "IREL_ROU
*--------------------------------------------------*
* Form CREL_ROU : Change Relationship DataType ROU *
*--------------------------------------------------*
Form CREL_ROU  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savROU like yit_r1ROU
                   occurs 0 with header line.
Refresh tab_savROU.
loop at tab_ref.
  move-corresponding tab_ref to tab_savROU.
  tab_savROU-utype = utype.
  tab_savROU-ident = ident.
  append tab_savROU.
endloop. "at tab_ref.
if not tab_savROU[] is initial.
  update yit_r1ROU client specified
                   from table tab_savROU.
endif.
clear sy-subrc.
endform. "CREL_ROU
*--------------------------------------------------*
* Form DREL_ROU : Delete Relationship DataType ROU *
*--------------------------------------------------*
Form DREL_ROU  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savROU like yit_r1ROU
                   occurs 0 with header line,
        tab_savview1ROU1 like yit_o1ROU1
                         occurs 0 with header line,
        tab_allview1ROU1 like yit_o1ROU1
                         occurs 0 with header line.
Refresh tab_savROU.
loop at tab_ref.
  move-corresponding tab_ref to tab_savROU.
  tab_savROU-utype = utype.
  tab_savROU-ident = ident.
  append tab_savROU.
  move-corresponding tab_ref to tab_savview1ROU1.
  append tab_savview1ROU1.
endloop. "at tab_ref.
if not tab_savROU[] is initial.
  delete yit_r1ROU client specified
                   from table tab_savROU.
" view: all referenced data objects
  select * from yit_r1ROU1
  client specified
  into table tab_allview1ROU1.
" check left references : data object referenced ?
  loop at tab_savview1ROU1 into tab_allview1ROU1.
    read table tab_allview1ROU1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1ROU1
                       to yit_o1ROU1.
    yit_o1ROU1-flgnus = const_on.
    update yit_o1ROU1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_ROU
*--------------------------------------------------*
* Form SREL_ROU : Select Reference Data Type ROU   *
*--------------------------------------------------*
Form SREL_ROU  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYROU
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1ROU
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1ROU to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1ROU to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3ROU with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3ROU to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_ROU
*--------------------------------------------------*
* Form IORG_ROU : Insert Origin.Maint.Data Type ROU*
*--------------------------------------------------*
Form IORG_ROU  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savROU like yit_o1ROU
                 occurs 0 with header line.
data: tab_savROU_det like yit_o2ROU
                     occurs 0 with header line.
Refresh: tab_savROU, tab_savROU_det.
loop at tab_org.
  move-corresponding tab_org to tab_savROU.
  tab_savROU-flgnus = const_on.
  tab_savROU-flgman = const_on.
  append tab_savROU.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savROU_det.
  append tab_savROU_det.
endloop. "at tab_org2.
if not tab_savROU[] is initial.
  insert yit_o1ROU client specified
                   from table tab_savROU.
endif.
if not tab_savROU_det[] is initial.
  insert yit_o2ROU client specified
                   from table tab_savROU_det.
endif.
clear sy-subrc.
endform. "IORG_ROU
*--------------------------------------------------*
* Form CORG_ROU : Change Origin.Maint.Data Type ROU*
*--------------------------------------------------*
Form CORG_ROU  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savROU like yit_o1ROU
                 occurs 0 with header line.
data: tab_savROU_det like yit_o2ROU
                     occurs 0 with header line.
Refresh: tab_savROU, tab_savROU_det.
loop at tab_org.
  move-corresponding tab_org to tab_savROU.
  append tab_savROU.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savROU_det.
  append tab_savROU_det.
endloop. "at tab_org2.
if not tab_savROU[] is initial.
  update yit_o1ROU client specified
                   from table tab_savROU.
endif.
if not tab_savROU_det[] is initial.
  update yit_o2ROU client specified
                   from table tab_savROU_det.
endif.
clear sy-subrc.
endform. "CORG_ROU
*--------------------------------------------------*
* Form DORG_ROU : Delete Origin.Maint.Data Type ROU*
*--------------------------------------------------*
Form DORG_ROU  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savROU like yit_o1ROU
                 occurs 0 with header line.
data: tab_savROU_det like yit_o2ROU
                     occurs 0 with header line.
Refresh: tab_savROU, tab_savROU_det.
loop at tab_org.
  move-corresponding tab_org to tab_savROU.
  append tab_savROU.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savROU_det.
  append tab_savROU_det.
endloop. "at tab_org2.
if not tab_savROU[] is initial.
  delete yit_o1ROU client specified
                   from table tab_savROU.
endif.
if not tab_savROU_det[] is initial.
  delete yit_o2ROU client specified
                   from table tab_savROU_det.
endif.
clear sy-subrc.
endform. "CORG_ROU
*--------------------------------------------------*
* Form IREL_STN : Insert Relationship DataType STN *
*--------------------------------------------------*
Form IREL_STN  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savSTN like yit_r1STN
                   occurs 0 with header line.
data:   tab_view1STN1 like yit_o1STN1
                   occurs 0 with header line.
Refresh tab_savSTN.
loop at tab_ref.
  move-corresponding tab_ref to tab_savSTN.
  tab_savSTN-utype = utype.
  tab_savSTN-ident = ident.
  append tab_savSTN.
  move-corresponding tab_ref to tab_view1STN1.
  tab_view1STN1-flgnus = space.
  append tab_view1STN1.
endloop. "at tab_ref.
insert yit_r1STN client specified
                 from table tab_savSTN.
update yit_o1STN1 client specified
                  from table tab_view1STN1.
clear sy-subrc.
endform. "IREL_STN
*--------------------------------------------------*
* Form CREL_STN : Change Relationship DataType STN *
*--------------------------------------------------*
Form CREL_STN  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savSTN like yit_r1STN
                   occurs 0 with header line.
Refresh tab_savSTN.
loop at tab_ref.
  move-corresponding tab_ref to tab_savSTN.
  tab_savSTN-utype = utype.
  tab_savSTN-ident = ident.
  append tab_savSTN.
endloop. "at tab_ref.
if not tab_savSTN[] is initial.
  update yit_r1STN client specified
                   from table tab_savSTN.
endif.
clear sy-subrc.
endform. "CREL_STN
*--------------------------------------------------*
* Form DREL_STN : Delete Relationship DataType STN *
*--------------------------------------------------*
Form DREL_STN  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savSTN like yit_r1STN
                   occurs 0 with header line,
        tab_savview1STN1 like yit_o1STN1
                         occurs 0 with header line,
        tab_allview1STN1 like yit_o1STN1
                         occurs 0 with header line.
Refresh tab_savSTN.
loop at tab_ref.
  move-corresponding tab_ref to tab_savSTN.
  tab_savSTN-utype = utype.
  tab_savSTN-ident = ident.
  append tab_savSTN.
  move-corresponding tab_ref to tab_savview1STN1.
  append tab_savview1STN1.
endloop. "at tab_ref.
if not tab_savSTN[] is initial.
  delete yit_r1STN client specified
                   from table tab_savSTN.
" view: all referenced data objects
  select * from yit_r1STN1
  client specified
  into table tab_allview1STN1.
" check left references : data object referenced ?
  loop at tab_savview1STN1 into tab_allview1STN1.
    read table tab_allview1STN1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1STN1
                       to yit_o1STN1.
    yit_o1STN1-flgnus = const_on.
    update yit_o1STN1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_STN
*--------------------------------------------------*
* Form SREL_STN : Select Reference Data Type STN   *
*--------------------------------------------------*
Form SREL_STN  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYSTN
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1STN
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1STN to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1STN to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3STN with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3STN to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_STN
*--------------------------------------------------*
* Form IORG_STN : Insert Origin.Maint.Data Type STN*
*--------------------------------------------------*
Form IORG_STN  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savSTN like yit_o1STN
                 occurs 0 with header line.
data: tab_savSTN_det like yit_o2STN
                     occurs 0 with header line.
Refresh: tab_savSTN, tab_savSTN_det.
loop at tab_org.
  move-corresponding tab_org to tab_savSTN.
  tab_savSTN-flgnus = const_on.
  tab_savSTN-flgman = const_on.
  append tab_savSTN.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savSTN_det.
  append tab_savSTN_det.
endloop. "at tab_org2.
if not tab_savSTN[] is initial.
  insert yit_o1STN client specified
                   from table tab_savSTN.
endif.
if not tab_savSTN_det[] is initial.
  insert yit_o2STN client specified
                   from table tab_savSTN_det.
endif.
clear sy-subrc.
endform. "IORG_STN
*--------------------------------------------------*
* Form CORG_STN : Change Origin.Maint.Data Type STN*
*--------------------------------------------------*
Form CORG_STN  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savSTN like yit_o1STN
                 occurs 0 with header line.
data: tab_savSTN_det like yit_o2STN
                     occurs 0 with header line.
Refresh: tab_savSTN, tab_savSTN_det.
loop at tab_org.
  move-corresponding tab_org to tab_savSTN.
  append tab_savSTN.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savSTN_det.
  append tab_savSTN_det.
endloop. "at tab_org2.
if not tab_savSTN[] is initial.
  update yit_o1STN client specified
                   from table tab_savSTN.
endif.
if not tab_savSTN_det[] is initial.
  update yit_o2STN client specified
                   from table tab_savSTN_det.
endif.
clear sy-subrc.
endform. "CORG_STN
*--------------------------------------------------*
* Form DORG_STN : Delete Origin.Maint.Data Type STN*
*--------------------------------------------------*
Form DORG_STN  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savSTN like yit_o1STN
                 occurs 0 with header line.
data: tab_savSTN_det like yit_o2STN
                     occurs 0 with header line.
Refresh: tab_savSTN, tab_savSTN_det.
loop at tab_org.
  move-corresponding tab_org to tab_savSTN.
  append tab_savSTN.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savSTN_det.
  append tab_savSTN_det.
endloop. "at tab_org2.
if not tab_savSTN[] is initial.
  delete yit_o1STN client specified
                   from table tab_savSTN.
endif.
if not tab_savSTN_det[] is initial.
  delete yit_o2STN client specified
                   from table tab_savSTN_det.
endif.
clear sy-subrc.
endform. "CORG_STN
*--------------------------------------------------*
* Form IREL_STP : Insert Relationship DataType STP *
*--------------------------------------------------*
Form IREL_STP  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savSTP like yit_r1STP
                   occurs 0 with header line.
data:   tab_view1STP1 like yit_o1STP1
                   occurs 0 with header line.
Refresh tab_savSTP.
loop at tab_ref.
  move-corresponding tab_ref to tab_savSTP.
  tab_savSTP-utype = utype.
  tab_savSTP-ident = ident.
  append tab_savSTP.
  move-corresponding tab_ref to tab_view1STP1.
  tab_view1STP1-flgnus = space.
  append tab_view1STP1.
endloop. "at tab_ref.
insert yit_r1STP client specified
                 from table tab_savSTP.
update yit_o1STP1 client specified
                  from table tab_view1STP1.
clear sy-subrc.
endform. "IREL_STP
*--------------------------------------------------*
* Form CREL_STP : Change Relationship DataType STP *
*--------------------------------------------------*
Form CREL_STP  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savSTP like yit_r1STP
                   occurs 0 with header line.
Refresh tab_savSTP.
loop at tab_ref.
  move-corresponding tab_ref to tab_savSTP.
  tab_savSTP-utype = utype.
  tab_savSTP-ident = ident.
  append tab_savSTP.
endloop. "at tab_ref.
if not tab_savSTP[] is initial.
  update yit_r1STP client specified
                   from table tab_savSTP.
endif.
clear sy-subrc.
endform. "CREL_STP
*--------------------------------------------------*
* Form DREL_STP : Delete Relationship DataType STP *
*--------------------------------------------------*
Form DREL_STP  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savSTP like yit_r1STP
                   occurs 0 with header line,
        tab_savview1STP1 like yit_o1STP1
                         occurs 0 with header line,
        tab_allview1STP1 like yit_o1STP1
                         occurs 0 with header line.
Refresh tab_savSTP.
loop at tab_ref.
  move-corresponding tab_ref to tab_savSTP.
  tab_savSTP-utype = utype.
  tab_savSTP-ident = ident.
  append tab_savSTP.
  move-corresponding tab_ref to tab_savview1STP1.
  append tab_savview1STP1.
endloop. "at tab_ref.
if not tab_savSTP[] is initial.
  delete yit_r1STP client specified
                   from table tab_savSTP.
" view: all referenced data objects
  select * from yit_r1STP1
  client specified
  into table tab_allview1STP1.
" check left references : data object referenced ?
  loop at tab_savview1STP1 into tab_allview1STP1.
    read table tab_allview1STP1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1STP1
                       to yit_o1STP1.
    yit_o1STP1-flgnus = const_on.
    update yit_o1STP1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_STP
*--------------------------------------------------*
* Form SREL_STP : Select Reference Data Type STP   *
*--------------------------------------------------*
Form SREL_STP  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYSTP
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1STP
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1STP to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1STP to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3STP with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3STP to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_STP
*--------------------------------------------------*
* Form IORG_STP : Insert Origin.Maint.Data Type STP*
*--------------------------------------------------*
Form IORG_STP  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savSTP like yit_o1STP
                 occurs 0 with header line.
data: tab_savSTP_det like yit_o2STP
                     occurs 0 with header line.
Refresh: tab_savSTP, tab_savSTP_det.
loop at tab_org.
  move-corresponding tab_org to tab_savSTP.
  tab_savSTP-flgnus = const_on.
  tab_savSTP-flgman = const_on.
  append tab_savSTP.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savSTP_det.
  append tab_savSTP_det.
endloop. "at tab_org2.
if not tab_savSTP[] is initial.
  insert yit_o1STP client specified
                   from table tab_savSTP.
endif.
if not tab_savSTP_det[] is initial.
  insert yit_o2STP client specified
                   from table tab_savSTP_det.
endif.
clear sy-subrc.
endform. "IORG_STP
*--------------------------------------------------*
* Form CORG_STP : Change Origin.Maint.Data Type STP*
*--------------------------------------------------*
Form CORG_STP  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savSTP like yit_o1STP
                 occurs 0 with header line.
data: tab_savSTP_det like yit_o2STP
                     occurs 0 with header line.
Refresh: tab_savSTP, tab_savSTP_det.
loop at tab_org.
  move-corresponding tab_org to tab_savSTP.
  append tab_savSTP.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savSTP_det.
  append tab_savSTP_det.
endloop. "at tab_org2.
if not tab_savSTP[] is initial.
  update yit_o1STP client specified
                   from table tab_savSTP.
endif.
if not tab_savSTP_det[] is initial.
  update yit_o2STP client specified
                   from table tab_savSTP_det.
endif.
clear sy-subrc.
endform. "CORG_STP
*--------------------------------------------------*
* Form DORG_STP : Delete Origin.Maint.Data Type STP*
*--------------------------------------------------*
Form DORG_STP  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savSTP like yit_o1STP
                 occurs 0 with header line.
data: tab_savSTP_det like yit_o2STP
                     occurs 0 with header line.
Refresh: tab_savSTP, tab_savSTP_det.
loop at tab_org.
  move-corresponding tab_org to tab_savSTP.
  append tab_savSTP.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savSTP_det.
  append tab_savSTP_det.
endloop. "at tab_org2.
if not tab_savSTP[] is initial.
  delete yit_o1STP client specified
                   from table tab_savSTP.
endif.
if not tab_savSTP_det[] is initial.
  delete yit_o2STP client specified
                   from table tab_savSTP_det.
endif.
clear sy-subrc.
endform. "CORG_STP
*--------------------------------------------------*
* Form IREL_TPL : Insert Relationship DataType TPL *
*--------------------------------------------------*
Form IREL_TPL  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savTPL like yit_r1TPL
                   occurs 0 with header line.
data:   tab_view1TPL1 like yit_o1TPL1
                   occurs 0 with header line.
Refresh tab_savTPL.
loop at tab_ref.
  move-corresponding tab_ref to tab_savTPL.
  tab_savTPL-utype = utype.
  tab_savTPL-ident = ident.
  append tab_savTPL.
  move-corresponding tab_ref to tab_view1TPL1.
  tab_view1TPL1-flgnus = space.
  append tab_view1TPL1.
endloop. "at tab_ref.
insert yit_r1TPL client specified
                 from table tab_savTPL.
update yit_o1TPL1 client specified
                  from table tab_view1TPL1.
clear sy-subrc.
endform. "IREL_TPL
*--------------------------------------------------*
* Form CREL_TPL : Change Relationship DataType TPL *
*--------------------------------------------------*
Form CREL_TPL  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savTPL like yit_r1TPL
                   occurs 0 with header line.
Refresh tab_savTPL.
loop at tab_ref.
  move-corresponding tab_ref to tab_savTPL.
  tab_savTPL-utype = utype.
  tab_savTPL-ident = ident.
  append tab_savTPL.
endloop. "at tab_ref.
if not tab_savTPL[] is initial.
  update yit_r1TPL client specified
                   from table tab_savTPL.
endif.
clear sy-subrc.
endform. "CREL_TPL
*--------------------------------------------------*
* Form DREL_TPL : Delete Relationship DataType TPL *
*--------------------------------------------------*
Form DREL_TPL  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savTPL like yit_r1TPL
                   occurs 0 with header line,
        tab_savview1TPL1 like yit_o1TPL1
                         occurs 0 with header line,
        tab_allview1TPL1 like yit_o1TPL1
                         occurs 0 with header line.
Refresh tab_savTPL.
loop at tab_ref.
  move-corresponding tab_ref to tab_savTPL.
  tab_savTPL-utype = utype.
  tab_savTPL-ident = ident.
  append tab_savTPL.
  move-corresponding tab_ref to tab_savview1TPL1.
  append tab_savview1TPL1.
endloop. "at tab_ref.
if not tab_savTPL[] is initial.
  delete yit_r1TPL client specified
                   from table tab_savTPL.
" view: all referenced data objects
  select * from yit_r1TPL1
  client specified
  into table tab_allview1TPL1.
" check left references : data object referenced ?
  loop at tab_savview1TPL1 into tab_allview1TPL1.
    read table tab_allview1TPL1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1TPL1
                       to yit_o1TPL1.
    yit_o1TPL1-flgnus = const_on.
    update yit_o1TPL1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_TPL
*--------------------------------------------------*
* Form SREL_TPL : Select Reference Data Type TPL   *
*--------------------------------------------------*
Form SREL_TPL  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYTPL
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1TPL
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1TPL to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1TPL to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3TPL with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3TPL to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_TPL
*--------------------------------------------------*
* Form IORG_TPL : Insert Origin.Maint.Data Type TPL*
*--------------------------------------------------*
Form IORG_TPL  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savTPL like yit_o1TPL
                 occurs 0 with header line.
data: tab_savTPL_det like yit_o2TPL
                     occurs 0 with header line.
Refresh: tab_savTPL, tab_savTPL_det.
loop at tab_org.
  move-corresponding tab_org to tab_savTPL.
  tab_savTPL-flgnus = const_on.
  tab_savTPL-flgman = const_on.
  append tab_savTPL.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savTPL_det.
  append tab_savTPL_det.
endloop. "at tab_org2.
if not tab_savTPL[] is initial.
  insert yit_o1TPL client specified
                   from table tab_savTPL.
endif.
if not tab_savTPL_det[] is initial.
  insert yit_o2TPL client specified
                   from table tab_savTPL_det.
endif.
clear sy-subrc.
endform. "IORG_TPL
*--------------------------------------------------*
* Form CORG_TPL : Change Origin.Maint.Data Type TPL*
*--------------------------------------------------*
Form CORG_TPL  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savTPL like yit_o1TPL
                 occurs 0 with header line.
data: tab_savTPL_det like yit_o2TPL
                     occurs 0 with header line.
Refresh: tab_savTPL, tab_savTPL_det.
loop at tab_org.
  move-corresponding tab_org to tab_savTPL.
  append tab_savTPL.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savTPL_det.
  append tab_savTPL_det.
endloop. "at tab_org2.
if not tab_savTPL[] is initial.
  update yit_o1TPL client specified
                   from table tab_savTPL.
endif.
if not tab_savTPL_det[] is initial.
  update yit_o2TPL client specified
                   from table tab_savTPL_det.
endif.
clear sy-subrc.
endform. "CORG_TPL
*--------------------------------------------------*
* Form DORG_TPL : Delete Origin.Maint.Data Type TPL*
*--------------------------------------------------*
Form DORG_TPL  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savTPL like yit_o1TPL
                 occurs 0 with header line.
data: tab_savTPL_det like yit_o2TPL
                     occurs 0 with header line.
Refresh: tab_savTPL, tab_savTPL_det.
loop at tab_org.
  move-corresponding tab_org to tab_savTPL.
  append tab_savTPL.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savTPL_det.
  append tab_savTPL_det.
endloop. "at tab_org2.
if not tab_savTPL[] is initial.
  delete yit_o1TPL client specified
                   from table tab_savTPL.
endif.
if not tab_savTPL_det[] is initial.
  delete yit_o2TPL client specified
                   from table tab_savTPL_det.
endif.
clear sy-subrc.
endform. "CORG_TPL
*--------------------------------------------------*
* Form IREL_WOR : Insert Relationship DataType WOR *
*--------------------------------------------------*
Form IREL_WOR  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savWOR like yit_r1WOR
                   occurs 0 with header line.
data:   tab_view1WOR1 like yit_o1WOR1
                   occurs 0 with header line.
Refresh tab_savWOR.
loop at tab_ref.
  move-corresponding tab_ref to tab_savWOR.
  tab_savWOR-utype = utype.
  tab_savWOR-ident = ident.
  append tab_savWOR.
  move-corresponding tab_ref to tab_view1WOR1.
  tab_view1WOR1-flgnus = space.
  append tab_view1WOR1.
endloop. "at tab_ref.
insert yit_r1WOR client specified
                 from table tab_savWOR.
update yit_o1WOR1 client specified
                  from table tab_view1WOR1.
clear sy-subrc.
endform. "IREL_WOR
*--------------------------------------------------*
* Form CREL_WOR : Change Relationship DataType WOR *
*--------------------------------------------------*
Form CREL_WOR  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savWOR like yit_r1WOR
                   occurs 0 with header line.
Refresh tab_savWOR.
loop at tab_ref.
  move-corresponding tab_ref to tab_savWOR.
  tab_savWOR-utype = utype.
  tab_savWOR-ident = ident.
  append tab_savWOR.
endloop. "at tab_ref.
if not tab_savWOR[] is initial.
  update yit_r1WOR client specified
                   from table tab_savWOR.
endif.
clear sy-subrc.
endform. "CREL_WOR
*--------------------------------------------------*
* Form DREL_WOR : Delete Relationship DataType WOR *
*--------------------------------------------------*
Form DREL_WOR  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_savWOR like yit_r1WOR
                   occurs 0 with header line,
        tab_savview1WOR1 like yit_o1WOR1
                         occurs 0 with header line,
        tab_allview1WOR1 like yit_o1WOR1
                         occurs 0 with header line.
Refresh tab_savWOR.
loop at tab_ref.
  move-corresponding tab_ref to tab_savWOR.
  tab_savWOR-utype = utype.
  tab_savWOR-ident = ident.
  append tab_savWOR.
  move-corresponding tab_ref to tab_savview1WOR1.
  append tab_savview1WOR1.
endloop. "at tab_ref.
if not tab_savWOR[] is initial.
  delete yit_r1WOR client specified
                   from table tab_savWOR.
" view: all referenced data objects
  select * from yit_r1WOR1
  client specified
  into table tab_allview1WOR1.
" check left references : data object referenced ?
  loop at tab_savview1WOR1 into tab_allview1WOR1.
    read table tab_allview1WOR1.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1WOR1
                       to yit_o1WOR1.
    yit_o1WOR1-flgnus = const_on.
    update yit_o1WOR1 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL_WOR
*--------------------------------------------------*
* Form SREL_WOR : Select Reference Data Type WOR   *
*--------------------------------------------------*
Form SREL_WOR  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEYWOR
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1WOR
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1WOR to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1WOR to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3WOR with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3WOR to tab_txt.
  append tab_txt.
endloop.
endform. "SREL_WOR
*--------------------------------------------------*
* Form IORG_WOR : Insert Origin.Maint.Data Type WOR*
*--------------------------------------------------*
Form IORG_WOR  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savWOR like yit_o1WOR
                 occurs 0 with header line.
data: tab_savWOR_det like yit_o2WOR
                     occurs 0 with header line.
Refresh: tab_savWOR, tab_savWOR_det.
loop at tab_org.
  move-corresponding tab_org to tab_savWOR.
  tab_savWOR-flgnus = const_on.
  tab_savWOR-flgman = const_on.
  append tab_savWOR.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savWOR_det.
  append tab_savWOR_det.
endloop. "at tab_org2.
if not tab_savWOR[] is initial.
  insert yit_o1WOR client specified
                   from table tab_savWOR.
endif.
if not tab_savWOR_det[] is initial.
  insert yit_o2WOR client specified
                   from table tab_savWOR_det.
endif.
clear sy-subrc.
endform. "IORG_WOR
*--------------------------------------------------*
* Form CORG_WOR : Change Origin.Maint.Data Type WOR*
*--------------------------------------------------*
Form CORG_WOR  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_savWOR like yit_o1WOR
                 occurs 0 with header line.
data: tab_savWOR_det like yit_o2WOR
                     occurs 0 with header line.
Refresh: tab_savWOR, tab_savWOR_det.
loop at tab_org.
  move-corresponding tab_org to tab_savWOR.
  append tab_savWOR.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savWOR_det.
  append tab_savWOR_det.
endloop. "at tab_org2.
if not tab_savWOR[] is initial.
  update yit_o1WOR client specified
                   from table tab_savWOR.
endif.
if not tab_savWOR_det[] is initial.
  update yit_o2WOR client specified
                   from table tab_savWOR_det.
endif.
clear sy-subrc.
endform. "CORG_WOR
*--------------------------------------------------*
* Form DORG_WOR : Delete Origin.Maint.Data Type WOR*
*--------------------------------------------------*
Form DORG_WOR  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_savWOR like yit_o1WOR
                 occurs 0 with header line.
data: tab_savWOR_det like yit_o2WOR
                     occurs 0 with header line.
Refresh: tab_savWOR, tab_savWOR_det.
loop at tab_org.
  move-corresponding tab_org to tab_savWOR.
  append tab_savWOR.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_savWOR_det.
  append tab_savWOR_det.
endloop. "at tab_org2.
if not tab_savWOR[] is initial.
  delete yit_o1WOR client specified
                   from table tab_savWOR.
endif.
if not tab_savWOR_det[] is initial.
  delete yit_o2WOR client specified
                   from table tab_savWOR_det.
endif.
clear sy-subrc.
endform. "CORG_WOR
*--------------------------------------------------*
* Form IREL___1 : Insert Relationship DataType __1 *
*--------------------------------------------------*
Form IREL___1  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_sav__1 like yit_r1__1
                   occurs 0 with header line.
data:   tab_view1__11 like yit_o1__11
                   occurs 0 with header line.
Refresh tab_sav__1.
loop at tab_ref.
  move-corresponding tab_ref to tab_sav__1.
  tab_sav__1-utype = utype.
  tab_sav__1-ident = ident.
  append tab_sav__1.
  move-corresponding tab_ref to tab_view1__11.
  tab_view1__11-flgnus = space.
  append tab_view1__11.
endloop. "at tab_ref.
insert yit_r1__1 client specified
                 from table tab_sav__1.
update yit_o1__11 client specified
                  from table tab_view1__11.
clear sy-subrc.
endform. "IREL___1
*--------------------------------------------------*
* Form CREL___1 : Change Relationship DataType __1 *
*--------------------------------------------------*
Form CREL___1  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_sav__1 like yit_r1__1
                   occurs 0 with header line.
Refresh tab_sav__1.
loop at tab_ref.
  move-corresponding tab_ref to tab_sav__1.
  tab_sav__1-utype = utype.
  tab_sav__1-ident = ident.
  append tab_sav__1.
endloop. "at tab_ref.
if not tab_sav__1[] is initial.
  update yit_r1__1 client specified
                   from table tab_sav__1.
endif.
clear sy-subrc.
endform. "CREL___1
*--------------------------------------------------*
* Form DREL___1 : Delete Relationship DataType __1 *
*--------------------------------------------------*
Form DREL___1  tables  tab_ref structure yis_tabref
                       tab_dummy
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data:   tab_sav__1 like yit_r1__1
                   occurs 0 with header line,
        tab_savview1__11 like yit_o1__11
                         occurs 0 with header line,
        tab_allview1__11 like yit_o1__11
                         occurs 0 with header line.
Refresh tab_sav__1.
loop at tab_ref.
  move-corresponding tab_ref to tab_sav__1.
  tab_sav__1-utype = utype.
  tab_sav__1-ident = ident.
  append tab_sav__1.
  move-corresponding tab_ref to tab_savview1__11.
  append tab_savview1__11.
endloop. "at tab_ref.
if not tab_sav__1[] is initial.
  delete yit_r1__1 client specified
                   from table tab_sav__1.
" view: all referenced data objects
  select * from yit_r1__11
  client specified
  into table tab_allview1__11.
" check left references : data object referenced ?
  loop at tab_savview1__11 into tab_allview1__11.
    read table tab_allview1__11.
    check not sy-subrc is initial.
"   no reference left : set unused-flag !
    move-corresponding tab_allview1__11
                       to yit_o1__11.
    yit_o1__11-flgnus = const_on.
    update yit_o1__11 client specified.
  endloop.
endif.
clear sy-subrc.
endform. "DREL___1
*--------------------------------------------------*
* Form SREL___1 : Select Reference Data Type __1   *
*--------------------------------------------------*
Form SREL___1  tables tab_ref structure yis_tabref
          tab_txt   structure yis_tabtxt
          rng_ident structure CONST_RANGE_IDENT_INIT
               using   p_utype like yit_r1mat-utype
                       p_incl_text.
data loctab like YIS_KEY__1
            occurs 0 with header line.
Clear tab_ref.
loop at buffer_r1__1
  where ident in rng_ident
  and   utype = p_utype.
  move-corresponding buffer_r1__1 to tab_ref.
  append tab_ref.
  check p_incl_text <> space.
  move-corresponding buffer_r1__1 to loctab.
  append loctab.
endloop.
check p_incl_text <> space.
check not loctab[] is initial.
refresh tab_txt. clear tab_txt.
sort loctab.
DELETE ADJACENT DUPLICATES FROM loctab.
loop at loctab.
  read table buffer_o3__1 with key loctab
                    binary search.
  check sy-subrc is initial.
  move-corresponding buffer_o3__1 to tab_txt.
  append tab_txt.
endloop.
endform. "SREL___1
*--------------------------------------------------*
* Form IORG___1 : Insert Origin.Maint.Data Type __1*
*--------------------------------------------------*
Form IORG___1  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_sav__1 like yit_o1__1
                 occurs 0 with header line.
data: tab_sav__1_det like yit_o2__1
                     occurs 0 with header line.
Refresh: tab_sav__1, tab_sav__1_det.
loop at tab_org.
  move-corresponding tab_org to tab_sav__1.
  tab_sav__1-flgnus = const_on.
  tab_sav__1-flgman = const_on.
  append tab_sav__1.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_sav__1_det.
  append tab_sav__1_det.
endloop. "at tab_org2.
if not tab_sav__1[] is initial.
  insert yit_o1__1 client specified
                   from table tab_sav__1.
endif.
if not tab_sav__1_det[] is initial.
  insert yit_o2__1 client specified
                   from table tab_sav__1_det.
endif.
clear sy-subrc.
endform. "IORG___1
*--------------------------------------------------*
* Form CORG___1 : Change Origin.Maint.Data Type __1*
*--------------------------------------------------*
Form CORG___1  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using   utype   like yit_r1mat-utype
                       ident   like yit_r1mat-ident.
data: tab_sav__1 like yit_o1__1
                 occurs 0 with header line.
data: tab_sav__1_det like yit_o2__1
                     occurs 0 with header line.
Refresh: tab_sav__1, tab_sav__1_det.
loop at tab_org.
  move-corresponding tab_org to tab_sav__1.
  append tab_sav__1.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_sav__1_det.
  append tab_sav__1_det.
endloop. "at tab_org2.
if not tab_sav__1[] is initial.
  update yit_o1__1 client specified
                   from table tab_sav__1.
endif.
if not tab_sav__1_det[] is initial.
  update yit_o2__1 client specified
                   from table tab_sav__1_det.
endif.
clear sy-subrc.
endform. "CORG___1
*--------------------------------------------------*
* Form DORG___1 : Delete Origin.Maint.Data Type __1*
*--------------------------------------------------*
Form DORG___1  tables tab_org  structure yis_taborg
                      tab_org2 structure yis_tabdet
               using  utype    like yit_r1mat-utype
                      ident    like yit_r1mat-ident.
data: tab_sav__1 like yit_o1__1
                 occurs 0 with header line.
data: tab_sav__1_det like yit_o2__1
                     occurs 0 with header line.
Refresh: tab_sav__1, tab_sav__1_det.
loop at tab_org.
  move-corresponding tab_org to tab_sav__1.
  append tab_sav__1.
endloop. "at tab_org.
loop at tab_org2.
  move-corresponding tab_org2 to tab_sav__1_det.
  append tab_sav__1_det.
endloop. "at tab_org2.
if not tab_sav__1[] is initial.
  delete yit_o1__1 client specified
                   from table tab_sav__1.
endif.
if not tab_sav__1_det[] is initial.
  delete yit_o2__1 client specified
                   from table tab_sav__1_det.
endif.
clear sy-subrc.
endform. "CORG___1
*--------------------------------------------------*
* Form DATA_BUFFER   : Prefetch of Data            *
*--------------------------------------------------*
FORM DATA_BUFFER
  TABLES  RNG_IDENT STRUCTURE CONST_RANGE_IDENT_INIT
  USING   P_Refresh
          P_UTYPE LIKE YIT_R1MAT-UTYPE.
  data:   locflag_refresh,
          locflag_read.
  locflag_refresh = P_Refresh.
  if locflag_refresh <> const_on.
    data: loc_rng like CONST_RANGE_IDENT_INIT
                  occurs 0 with header line.
    loc_rng[] = rng_ident[].
    import last_utyp last_rang from memory
                     id CONST_MEMID_BUFFER.
    if last_utyp = p_utype.
      loop at loc_rng.
        read table last_rang with key loc_rng
             binary search   transporting no fields.
        check sy-subrc is initial.
        delete loc_rng.
      endloop.
    endif.
    if not loc_rng[] is initial.
      locflag_refresh = const_on.
    endif.
  endif.
  if not rng_ident[] is initial.
    locflag_read = const_on.
  endif.
  if  locflag_refresh is initial
  and locflag_read    = const_on.   "allocate memory
    data locname_reftab like CONST_NAME_REFTAB.
    data locname_txttab like CONST_NAME_TXTTAB.
    locname_reftab  = CONST_NAME_REFTAB.
    locname_txttab  = CONST_NAME_TXTTAB.
  endif.
  REFRESH BUFFER_R1ACC.
  REFRESH BUFFER_O3ACC.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1ACC from memory
                     id CONST_YIT_R1ACC.
    import BUFFER_O3ACC from memory
                     id CONST_YIT_O3ACC.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1ACC  INTO TABLE BUFFER_R1ACC
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1ACC.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3ACC CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3ACC
      FOR ALL ENTRIES IN BUFFER_R1ACC WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1ACC-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1ACC-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1ACC-KEY_EXT3  .
      SORT BUFFER_O3ACC.
      export BUFFER_R1ACC to memory
                       id CONST_YIT_R1ACC.
      export BUFFER_O3ACC to memory
                       id CONST_YIT_O3ACC.
    endif.
  endif.
  REFRESH BUFFER_R1ASS.
  REFRESH BUFFER_O3ASS.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1ASS from memory
                     id CONST_YIT_R1ASS.
    import BUFFER_O3ASS from memory
                     id CONST_YIT_O3ASS.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1ASS  INTO TABLE BUFFER_R1ASS
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1ASS.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3ASS CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3ASS
      FOR ALL ENTRIES IN BUFFER_R1ASS WHERE
        KEY_EXT1 = BUFFER_R1ASS-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1ASS-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1ASS-KEY_EXT3  .
      SORT BUFFER_O3ASS.
      export BUFFER_R1ASS to memory
                       id CONST_YIT_R1ASS.
      export BUFFER_O3ASS to memory
                       id CONST_YIT_O3ASS.
    endif.
  endif.
  REFRESH BUFFER_R1BNK.
  REFRESH BUFFER_O3BNK.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1BNK from memory
                     id CONST_YIT_R1BNK.
    import BUFFER_O3BNK from memory
                     id CONST_YIT_O3BNK.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1BNK  INTO TABLE BUFFER_R1BNK
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1BNK.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3BNK CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3BNK
      FOR ALL ENTRIES IN BUFFER_R1BNK WHERE
        KEY_EXT1 = BUFFER_R1BNK-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1BNK-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1BNK-KEY_EXT3  .
      SORT BUFFER_O3BNK.
      export BUFFER_R1BNK to memory
                       id CONST_YIT_R1BNK.
      export BUFFER_O3BNK to memory
                       id CONST_YIT_O3BNK.
    endif.
  endif.
  REFRESH BUFFER_R1BOM.
  REFRESH BUFFER_O3BOM.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1BOM from memory
                     id CONST_YIT_R1BOM.
    import BUFFER_O3BOM from memory
                     id CONST_YIT_O3BOM.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1BOM  INTO TABLE BUFFER_R1BOM
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1BOM.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3BOM CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3BOM
      FOR ALL ENTRIES IN BUFFER_R1BOM WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1BOM-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1BOM-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1BOM-KEY_EXT3  .
      SORT BUFFER_O3BOM.
      export BUFFER_R1BOM to memory
                       id CONST_YIT_R1BOM.
      export BUFFER_O3BOM to memory
                       id CONST_YIT_O3BOM.
    endif.
  endif.
  REFRESH BUFFER_R1CAT.
  REFRESH BUFFER_O3CAT.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1CAT from memory
                     id CONST_YIT_R1CAT.
    import BUFFER_O3CAT from memory
                     id CONST_YIT_O3CAT.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1CAT  INTO TABLE BUFFER_R1CAT
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1CAT.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3CAT CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3CAT
      FOR ALL ENTRIES IN BUFFER_R1CAT WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT2 = BUFFER_R1CAT-KEY_EXT2  .
      SORT BUFFER_O3CAT.
      export BUFFER_R1CAT to memory
                       id CONST_YIT_R1CAT.
      export BUFFER_O3CAT to memory
                       id CONST_YIT_O3CAT.
    endif.
  endif.
  REFRESH BUFFER_R1COE.
  REFRESH BUFFER_O3COE.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1COE from memory
                     id CONST_YIT_R1COE.
    import BUFFER_O3COE from memory
                     id CONST_YIT_O3COE.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1COE  INTO TABLE BUFFER_R1COE
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1COE.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3COE CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3COE
      FOR ALL ENTRIES IN BUFFER_R1COE WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1COE-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1COE-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1COE-KEY_EXT3  AND
        KEY_EXT4 = BUFFER_R1COE-KEY_EXT4  .
      SORT BUFFER_O3COE.
      export BUFFER_R1COE to memory
                       id CONST_YIT_R1COE.
      export BUFFER_O3COE to memory
                       id CONST_YIT_O3COE.
    endif.
  endif.
  REFRESH BUFFER_R1COS.
  REFRESH BUFFER_O3COS.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1COS from memory
                     id CONST_YIT_R1COS.
    import BUFFER_O3COS from memory
                     id CONST_YIT_O3COS.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1COS  INTO TABLE BUFFER_R1COS
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1COS.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3COS CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3COS
      FOR ALL ENTRIES IN BUFFER_R1COS WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1COS-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1COS-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1COS-KEY_EXT3  AND
        KEY_EXT4 = BUFFER_R1COS-KEY_EXT4  .
      SORT BUFFER_O3COS.
      export BUFFER_R1COS to memory
                       id CONST_YIT_R1COS.
      export BUFFER_O3COS to memory
                       id CONST_YIT_O3COS.
    endif.
  endif.
  REFRESH BUFFER_R1CRE.
  REFRESH BUFFER_O3CRE.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1CRE from memory
                     id CONST_YIT_R1CRE.
    import BUFFER_O3CRE from memory
                     id CONST_YIT_O3CRE.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1CRE  INTO TABLE BUFFER_R1CRE
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1CRE.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3CRE CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3CRE
      FOR ALL ENTRIES IN BUFFER_R1CRE WHERE
        KEY_EXT1 = BUFFER_R1CRE-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1CRE-KEY_EXT2  .
      SORT BUFFER_O3CRE.
      export BUFFER_R1CRE to memory
                       id CONST_YIT_R1CRE.
      export BUFFER_O3CRE to memory
                       id CONST_YIT_O3CRE.
    endif.
  endif.
  REFRESH BUFFER_R1DEB.
  REFRESH BUFFER_O3DEB.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1DEB from memory
                     id CONST_YIT_R1DEB.
    import BUFFER_O3DEB from memory
                     id CONST_YIT_O3DEB.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1DEB  INTO TABLE BUFFER_R1DEB
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1DEB.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3DEB CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3DEB
      FOR ALL ENTRIES IN BUFFER_R1DEB WHERE
        KEY_EXT1 = BUFFER_R1DEB-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1DEB-KEY_EXT2  .
      SORT BUFFER_O3DEB.
      export BUFFER_R1DEB to memory
                       id CONST_YIT_R1DEB.
      export BUFFER_O3DEB to memory
                       id CONST_YIT_O3DEB.
    endif.
  endif.
  REFRESH BUFFER_R1DOC.
  REFRESH BUFFER_O3DOC.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1DOC from memory
                     id CONST_YIT_R1DOC.
    import BUFFER_O3DOC from memory
                     id CONST_YIT_O3DOC.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1DOC  INTO TABLE BUFFER_R1DOC
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1DOC.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3DOC CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3DOC
      FOR ALL ENTRIES IN BUFFER_R1DOC WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1DOC-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1DOC-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1DOC-KEY_EXT3  .
      SORT BUFFER_O3DOC.
      export BUFFER_R1DOC to memory
                       id CONST_YIT_R1DOC.
      export BUFFER_O3DOC to memory
                       id CONST_YIT_O3DOC.
    endif.
  endif.
  REFRESH BUFFER_R1EQU.
  REFRESH BUFFER_O3EQU.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1EQU from memory
                     id CONST_YIT_R1EQU.
    import BUFFER_O3EQU from memory
                     id CONST_YIT_O3EQU.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1EQU  INTO TABLE BUFFER_R1EQU
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1EQU.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3EQU CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3EQU
      FOR ALL ENTRIES IN BUFFER_R1EQU WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1EQU-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1EQU-KEY_EXT2  .
      SORT BUFFER_O3EQU.
      export BUFFER_R1EQU to memory
                       id CONST_YIT_R1EQU.
      export BUFFER_O3EQU to memory
                       id CONST_YIT_O3EQU.
    endif.
  endif.
  REFRESH BUFFER_R1IPR.
  REFRESH BUFFER_O3IPR.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1IPR from memory
                     id CONST_YIT_R1IPR.
    import BUFFER_O3IPR from memory
                     id CONST_YIT_O3IPR.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1IPR  INTO TABLE BUFFER_R1IPR
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1IPR.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3IPR CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3IPR
      FOR ALL ENTRIES IN BUFFER_R1IPR WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1IPR-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1IPR-KEY_EXT2  .
      SORT BUFFER_O3IPR.
      export BUFFER_R1IPR to memory
                       id CONST_YIT_R1IPR.
      export BUFFER_O3IPR to memory
                       id CONST_YIT_O3IPR.
    endif.
  endif.
  REFRESH BUFFER_R1MAT.
  REFRESH BUFFER_O3MAT.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1MAT from memory
                     id CONST_YIT_R1MAT.
    import BUFFER_O3MAT from memory
                     id CONST_YIT_O3MAT.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1MAT  INTO TABLE BUFFER_R1MAT
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1MAT.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3MAT CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3MAT
      FOR ALL ENTRIES IN BUFFER_R1MAT WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1MAT-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1MAT-KEY_EXT2  .
      SORT BUFFER_O3MAT.
      export BUFFER_R1MAT to memory
                       id CONST_YIT_R1MAT.
      export BUFFER_O3MAT to memory
                       id CONST_YIT_O3MAT.
    endif.
  endif.
  REFRESH BUFFER_R1MPL.
  REFRESH BUFFER_O3MPL.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1MPL from memory
                     id CONST_YIT_R1MPL.
    import BUFFER_O3MPL from memory
                     id CONST_YIT_O3MPL.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1MPL  INTO TABLE BUFFER_R1MPL
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1MPL.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3MPL CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3MPL
      FOR ALL ENTRIES IN BUFFER_R1MPL WHERE
        KEY_EXT1 = BUFFER_R1MPL-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1MPL-KEY_EXT2  .
      SORT BUFFER_O3MPL.
      export BUFFER_R1MPL to memory
                       id CONST_YIT_R1MPL.
      export BUFFER_O3MPL to memory
                       id CONST_YIT_O3MPL.
    endif.
  endif.
  REFRESH BUFFER_R1NET.
  REFRESH BUFFER_O3NET.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1NET from memory
                     id CONST_YIT_R1NET.
    import BUFFER_O3NET from memory
                     id CONST_YIT_O3NET.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1NET  INTO TABLE BUFFER_R1NET
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1NET.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3NET CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3NET
      FOR ALL ENTRIES IN BUFFER_R1NET WHERE
        KEY_EXT1 = BUFFER_R1NET-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1NET-KEY_EXT2  .
      SORT BUFFER_O3NET.
      export BUFFER_R1NET to memory
                       id CONST_YIT_R1NET.
      export BUFFER_O3NET to memory
                       id CONST_YIT_O3NET.
    endif.
  endif.
  REFRESH BUFFER_R1OBJ.
  REFRESH BUFFER_O3OBJ.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1OBJ from memory
                     id CONST_YIT_R1OBJ.
    import BUFFER_O3OBJ from memory
                     id CONST_YIT_O3OBJ.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1OBJ  INTO TABLE BUFFER_R1OBJ
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1OBJ.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3OBJ CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3OBJ
      FOR ALL ENTRIES IN BUFFER_R1OBJ WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1OBJ-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1OBJ-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1OBJ-KEY_EXT3  AND
        KEY_EXT4 = BUFFER_R1OBJ-KEY_EXT4  .
      SORT BUFFER_O3OBJ.
      export BUFFER_R1OBJ to memory
                       id CONST_YIT_R1OBJ.
      export BUFFER_O3OBJ to memory
                       id CONST_YIT_O3OBJ.
    endif.
  endif.
  REFRESH BUFFER_R1ORD.
  REFRESH BUFFER_O3ORD.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1ORD from memory
                     id CONST_YIT_R1ORD.
    import BUFFER_O3ORD from memory
                     id CONST_YIT_O3ORD.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1ORD  INTO TABLE BUFFER_R1ORD
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1ORD.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3ORD CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3ORD
      FOR ALL ENTRIES IN BUFFER_R1ORD WHERE
        KEY_EXT1 = BUFFER_R1ORD-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1ORD-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1ORD-KEY_EXT3  .
      SORT BUFFER_O3ORD.
      export BUFFER_R1ORD to memory
                       id CONST_YIT_R1ORD.
      export BUFFER_O3ORD to memory
                       id CONST_YIT_O3ORD.
    endif.
  endif.
  REFRESH BUFFER_R1PER.
  REFRESH BUFFER_O3PER.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1PER from memory
                     id CONST_YIT_R1PER.
    import BUFFER_O3PER from memory
                     id CONST_YIT_O3PER.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1PER  INTO TABLE BUFFER_R1PER
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1PER.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3PER CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3PER
      FOR ALL ENTRIES IN BUFFER_R1PER WHERE
        KEY_EXT1 = BUFFER_R1PER-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1PER-KEY_EXT2  .
      SORT BUFFER_O3PER.
      export BUFFER_R1PER to memory
                       id CONST_YIT_R1PER.
      export BUFFER_O3PER to memory
                       id CONST_YIT_O3PER.
    endif.
  endif.
  REFRESH BUFFER_R1PRC.
  REFRESH BUFFER_O3PRC.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1PRC from memory
                     id CONST_YIT_R1PRC.
    import BUFFER_O3PRC from memory
                     id CONST_YIT_O3PRC.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1PRC  INTO TABLE BUFFER_R1PRC
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1PRC.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3PRC CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3PRC
      FOR ALL ENTRIES IN BUFFER_R1PRC WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1PRC-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1PRC-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1PRC-KEY_EXT3  AND
        KEY_EXT4 = BUFFER_R1PRC-KEY_EXT4  .
      SORT BUFFER_O3PRC.
      export BUFFER_R1PRC to memory
                       id CONST_YIT_R1PRC.
      export BUFFER_O3PRC to memory
                       id CONST_YIT_O3PRC.
    endif.
  endif.
  REFRESH BUFFER_R1PRO.
  REFRESH BUFFER_O3PRO.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1PRO from memory
                     id CONST_YIT_R1PRO.
    import BUFFER_O3PRO from memory
                     id CONST_YIT_O3PRO.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1PRO  INTO TABLE BUFFER_R1PRO
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1PRO.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3PRO CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3PRO
      FOR ALL ENTRIES IN BUFFER_R1PRO WHERE
        KEY_EXT1 = BUFFER_R1PRO-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1PRO-KEY_EXT2  .
      SORT BUFFER_O3PRO.
      export BUFFER_R1PRO to memory
                       id CONST_YIT_R1PRO.
      export BUFFER_O3PRO to memory
                       id CONST_YIT_O3PRO.
    endif.
  endif.
  REFRESH BUFFER_R1ROU.
  REFRESH BUFFER_O3ROU.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1ROU from memory
                     id CONST_YIT_R1ROU.
    import BUFFER_O3ROU from memory
                     id CONST_YIT_O3ROU.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1ROU  INTO TABLE BUFFER_R1ROU
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1ROU.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3ROU CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3ROU
      FOR ALL ENTRIES IN BUFFER_R1ROU WHERE
        KEY_EXT1 = BUFFER_R1ROU-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1ROU-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1ROU-KEY_EXT3  AND
        KEY_EXT4 = BUFFER_R1ROU-KEY_EXT4  .
      SORT BUFFER_O3ROU.
      export BUFFER_R1ROU to memory
                       id CONST_YIT_R1ROU.
      export BUFFER_O3ROU to memory
                       id CONST_YIT_O3ROU.
    endif.
  endif.
  REFRESH BUFFER_R1STN.
  REFRESH BUFFER_O3STN.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1STN from memory
                     id CONST_YIT_R1STN.
    import BUFFER_O3STN from memory
                     id CONST_YIT_O3STN.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1STN  INTO TABLE BUFFER_R1STN
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1STN.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3STN CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3STN
      FOR ALL ENTRIES IN BUFFER_R1STN WHERE
        KEY_EXT1 = BUFFER_R1STN-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1STN-KEY_EXT2  .
      SORT BUFFER_O3STN.
      export BUFFER_R1STN to memory
                       id CONST_YIT_R1STN.
      export BUFFER_O3STN to memory
                       id CONST_YIT_O3STN.
    endif.
  endif.
  REFRESH BUFFER_R1STP.
  REFRESH BUFFER_O3STP.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1STP from memory
                     id CONST_YIT_R1STP.
    import BUFFER_O3STP from memory
                     id CONST_YIT_O3STP.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1STP  INTO TABLE BUFFER_R1STP
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1STP.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3STP CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3STP
      FOR ALL ENTRIES IN BUFFER_R1STP WHERE
        KEY_EXT1 = BUFFER_R1STP-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1STP-KEY_EXT2  .
      SORT BUFFER_O3STP.
      export BUFFER_R1STP to memory
                       id CONST_YIT_R1STP.
      export BUFFER_O3STP to memory
                       id CONST_YIT_O3STP.
    endif.
  endif.
  REFRESH BUFFER_R1TPL.
  REFRESH BUFFER_O3TPL.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1TPL from memory
                     id CONST_YIT_R1TPL.
    import BUFFER_O3TPL from memory
                     id CONST_YIT_O3TPL.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1TPL  INTO TABLE BUFFER_R1TPL
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1TPL.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3TPL CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3TPL
      FOR ALL ENTRIES IN BUFFER_R1TPL WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1TPL-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1TPL-KEY_EXT2  .
      SORT BUFFER_O3TPL.
      export BUFFER_R1TPL to memory
                       id CONST_YIT_R1TPL.
      export BUFFER_O3TPL to memory
                       id CONST_YIT_O3TPL.
    endif.
  endif.
  REFRESH BUFFER_R1WOR.
  REFRESH BUFFER_O3WOR.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1WOR from memory
                     id CONST_YIT_R1WOR.
    import BUFFER_O3WOR from memory
                     id CONST_YIT_O3WOR.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1WOR  INTO TABLE BUFFER_R1WOR
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1WOR.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3WOR CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3WOR
      FOR ALL ENTRIES IN BUFFER_R1WOR WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1WOR-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1WOR-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1WOR-KEY_EXT3  .
      SORT BUFFER_O3WOR.
      export BUFFER_R1WOR to memory
                       id CONST_YIT_R1WOR.
      export BUFFER_O3WOR to memory
                       id CONST_YIT_O3WOR.
    endif.
  endif.
  REFRESH BUFFER_R1__1.
  REFRESH BUFFER_O3__1.
  if locflag_refresh is initial
  and    locflag_read = const_on.
    import BUFFER_R1__1 from memory
                     id CONST_YIT_R1__1.
    import BUFFER_O3__1 from memory
                     id CONST_YIT_O3__1.
  elseif locflag_refresh = const_on
  and    locflag_read = const_on.
    SELECT * FROM YIT_R1__1  INTO TABLE BUFFER_R1__1
      where ident in rng_ident
      and   utype = p_utype.
    SORT BUFFER_R1__1.
    if  SY-SUBRC IS INITIAL.
      SELECT * FROM YIT_O3__1 CLIENT SPECIFIED into
      corresponding fields of TABLE BUffer_o3__1
      FOR ALL ENTRIES IN BUFFER_R1__1 WHERE
      LANGU   = SY-LANGU       AND  "Language-dep.
        KEY_EXT1 = BUFFER_R1__1-KEY_EXT1  AND
        KEY_EXT2 = BUFFER_R1__1-KEY_EXT2  AND
        KEY_EXT3 = BUFFER_R1__1-KEY_EXT3  .
      SORT BUFFER_O3__1.
      export BUFFER_R1__1 to memory
                       id CONST_YIT_R1__1.
      export BUFFER_O3__1 to memory
                       id CONST_YIT_O3__1.
    endif.
  endif.
  if locflag_refresh = const_on.
    REFRESH last_rang.
    clear   last_utyp.
  endif.
  if locflag_read = const_on.
    last_rang[] = rng_ident[].
    sort last_rang.
    last_utyp = p_utype.
  endif.
  export last_utyp last_rang to memory
                   id CONST_MEMID_BUFFER.
ENDFORM.
