report yides_infobase_warehouse_step1 .
*
*----------------------------------------------------------------------*
*- Preparation
*    Info Objects must be defined by maintaining the technical name.
*    This info is part of database table yit_infobase_k.
*- Ides_infobase_warehouse_step1
*    Report yides_infobase_warehouse_step1 fills in the object ident
*    (LOIO). This info is read from knowledge warehouse (rfc call).
*- Ides_infobase_warehouse_step2
*    Report yides_infobase_warehouse_step2 allocates the info objects
*    to the applicaton components.
*    Applicaton components are defined in table yit_acomponent.
*----------------------------------------------------------------------*
*
SELECTION-SCREEN BEGIN OF BLOCK block WITH FRAME.
  parameters: p_dest    like rfcdisplay-rfcdest    default 'AIN'.
  parameters: p_txtupd  AS CHECKBOX                default ' '.
SELECTION-SCREEN END   OF BLOCK block.
*
tables: YIS_TECH_NAMES,
        YIS_INFO_OBJECT_data1,
        YIS_INFO_OBJECT_data2.
data:   itab_TECHNICAL_NAMES   like YIS_TECH_NAMES
                               occurs 0 with header line,
        itab_INFO_OBJECT_DATA1 like YIS_INFO_OBJECT_data1
                               occurs 0 with header line,
        itab_INFO_OBJECT_DATA2 like YIS_INFO_OBJECT_data2
                               occurs 0 with header line.
*
tables: yit_infobase_k.
data:   itab_k like yit_infobase_k occurs 0 with header line.
*
tables: yit_infobase_l.
data:   itab_l like yit_infobase_l occurs 0 with header line.
*
tables: yit_infobase_a.
data:   itab_a like yit_infobase_a occurs 0 with header line.
data:   begin of itab_a_key,
          UTYP    like yit_infobase_a-UTYP,
          INUM    like yit_infobase_a-INUM,
        end of   itab_a_key.
*
data    info_object       like sdokobject.
*
data loc_tabix like sy-tabix.
data loc_count like sy-tabix.


* database selects -----------------------------------------------------

end-of-selection.
* database
select * from yit_infobase_k into table itab_k.
select * from yit_infobase_a into table itab_a.
sort: itab_k,
      itab_a.

* build up technical names table ---------------------------------------

loop at itab_a.
  itab_a_key = itab_a.
  read table itab_k with key itab_a_key binary search.
  check sy-subrc is initial.
  if itab_k-prop08 is initial and not itab_a-IDENT is initial.
    concatenate itab_a-IDENT '_000' into itab_k-prop08.
    modify itab_k index sy-tabix.
  endif.
  if not itab_k-prop08 is initial.
    itab_TECHNICAL_NAMES-prop08 = itab_k-prop08.
    append itab_TECHNICAL_NAMES.
  endif.
endloop.

* get information from knowledge warehouse -----------------------------

call function 'YIDES_INFO_OBJECTS_DATA' destination p_dest
          TABLES
              TECHNICAL_NAMES   = itab_TECHNICAL_NAMES
              INFO_OBJECT_DATA1 = itab_INFO_OBJECT_DATA1
              INFO_OBJECT_DATA2 = itab_INFO_OBJECT_DATA2.

* release filter (highest release --------------------------------------

data:
begin of loc_f1,
  loio_id like itab_INFO_OBJECT_DATA2-loio_id,
  langu   like itab_INFO_OBJECT_DATA2-langu,
end   of loc_f1,
loc_f2 like loc_f1.

sort itab_INFO_OBJECT_DATA2 by loio_id   ascending
                               langu     ascending
                               crea_time descending.
loop at itab_INFO_OBJECT_DATA2 into loc_f2.
  if loc_f1 <> loc_f2.
    loc_f1 = loc_f2.
  else.
    delete itab_INFO_OBJECT_DATA2.
  endif.
endloop.

* analyse and update data got from warehouse --------------------------

clear loc_count.
loop at itab_k.
* loio_id for online docu call
  loc_tabix = sy-tabix.
  read table itab_INFO_OBJECT_DATA1 with key itab_k-prop08
                                    binary search.
  if not sy-subrc is initial.
    clear itab_k-PROP08.
    clear itab_k-LOIO_ID.
    modify itab_k index loc_tabix.
    check 1 = 2.                  "--------------------> loop at itab_k
  endif.
  itab_k-LOIO_ID = itab_INFO_OBJECT_DATA1-LOIO_ID.
  modify itab_k index loc_tabix.
  add 1 to loc_count.
* language versions
  itab_l-utyp = itab_k-utyp.
  itab_l-inum = itab_k-inum.
  read table itab_INFO_OBJECT_DATA2 transporting no fields
    with key itab_INFO_OBJECT_DATA1-LOIO_ID binary search.
  check sy-subrc is initial.      "--------------------> loop at itab_k
  loc_tabix = sy-tabix.
  do.
    read table itab_INFO_OBJECT_DATA2 index loc_tabix
                         transporting LOIO_ID langu descript.
    if not sy-subrc is initial.
      exit.
    endif.
    if (   itab_INFO_OBJECT_DATA2-LOIO_ID
         = itab_INFO_OBJECT_DATA1-LOIO_ID ).
      add 1 to loc_tabix.
      check itab_INFO_OBJECT_DATA2-descript <> space.
      itab_l-langu = itab_INFO_OBJECT_DATA2-langu.
      itab_l-TITEL = itab_INFO_OBJECT_DATA2-descript.
      append itab_l.
    else.
      exit.                  "--------------------> EXIT loop at itab_k
    endif.
  enddo.
endloop.

* database update ------------------------------------------------------

* Update KnowledgeWarehouse data
update yit_infobase_k from table itab_k.
message s900(yi) with text-m01 loc_count text-m02.
* Insert new language dependent information (title)
insert yit_infobase_l from table itab_l ACCEPTING DUPLICATE KEYS.
* Update of (existing) language dependent information
if not p_txtupd is initial.
  update yit_infobase_l from table itab_l.
endif.
leave program.

*
* log output --------------------------------------------------
* value output
"leave to list-processing.
"new-page.
"sort itab_result by utype ident acomponent.
"loop at itab_result.
"  write / itab_result-utype      under text-001.
"  write   itab_result-ident      under text-002.
"  write   itab_result-acomponent under text-003.
"endloop.
* ListColumns
"TOP-OF-PAGE.
"new-line.
"write text-001.
"write text-002.
"write text-003.
uline.
