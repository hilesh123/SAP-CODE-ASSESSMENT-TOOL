report yides_infobase_warehouse_step2 .
*
*
parameters: p_dest  like rfcdisplay-rfcdest    default 'AIN',
            p_htyp  like YIt_INFOBASE_T-HTYPE  default '01'.
*
tables: YIT_languages.
*
tables: YIT_AHIERARCHY.
*
data:   itab_h like YIT_AHIERARCHY occurs 0 with header line.
*
tables: yit_acomponentlo.
data:   itab_c like yit_acomponentlo occurs 0 with header line.
*
tables: yit_infobase_k.
data:   begin of itab_k              occurs 0,
          LOIO_ID like yit_infobase_k-LOIO_ID,
          UTYP    like yit_infobase_k-UTYP,
          INUM    like yit_infobase_k-INUM,
        end of   itab_k.
tables: yit_infobase_t.
data:   itab_t like yit_infobase_t occurs 0 with header line.
*
tables: yit_infobase_a.
data:   itab_a like yit_infobase_a occurs 0 with header line.
data:   begin of itab_a_key,
          UTYP    like yit_infobase_a-UTYP,
          INUM    like yit_infobase_a-INUM,
        end of   itab_a_key.
*
data:   begin of itab_result         occurs 0,
          UTYPE      like yit_infobase_a-UTYP,
          Ident      like yit_infobase_a-Ident,
          ACOMPONENT like yit_acomponentlo-ACOMPONENT,
        end of   itab_result.
*
data:   itab_context      like sdokpropty     occurs 0 with header line.
data:   itab_contents     like sdokhier       occurs 0 with header line.
data    extension         like iwextend-id.
data    extension_release like iwextend-rel.
data    itab_extensions   like iwextend       occurs 0.
data    info_object       like sdokobject.

* database selects -----------------------------------------------------
end-of-selection.

* database hierarchy definition
select * from YIT_AHIERARCHY   into table itab_h
  where HTYP = p_htyp.
* database hierarchy components (nodes)
select * from yit_acomponentlo
  into table itab_c for all entries in itab_h
  where (      hTYP       = itab_h-htyp  "  only components of hierarchy
          and  ACOMPONENT = itab_h-node  )
  and   infoware <> space                "  if warehouse is active
  and   sloio    <> space.               "  if structure_id maintained
* database : processes inum<->ident
select * from yit_infobase_a
  into table itab_a.
sort itab_a.
* database : knowledge warehouse<->processes (LOIO)
select * from yit_infobase_k into corresponding fields of table itab_k.
sort itab_k.

* parameters for knowledge warehouse call ------------------------------

call function 'IO_C_REFERENCE_EXTENSION_GET'
     importing
          extension          = extension
          extension_release  = extension_release
     tables
          extensions         = itab_extensions
     exceptions
          no_extension_found = 1
          others             = 2.
itab_context-name  = 'LANGUAGE'.
itab_context-value = 'D'.      " <=== Master Language is GERMAN !!! ====
append itab_context.
itab_context-name  = 'RELEASE'.
if extension_release <> space.
  itab_context-value = extension_release.
else.
  itab_context-value = sy-saprl.
endif.
append itab_context.
itab_context-name  = 'IWB_COUNTRY'.
itab_context-value = space.
append itab_context.
itab_context-name  = 'IWB_INDUSTRY'.
if extension <> space.
  itab_context-value = extension.
else.
  itab_context-value = 'IDES'.
endif.
append itab_context.
info_object-class  = 'IWB_STRUCT'.

* knowledge warehouse calls --------------------------------------------

refresh itab_t.
loop at itab_c.
* processes of one hierarchy node (component)
  info_object-objid = itab_c-sloio.
  refresh itab_contents.
  clear   itab_contents.
  call function 'YIDES_STRUCT_OBJECT_CONTENTS' destination p_dest
         exporting
            structure_object = info_object
            resolve_include  = 'X'
         tables
            context          = itab_context
            contents         = itab_contents.
  itab_t-htype = p_htyp.
  clear itab_t-LINUM.
  loop at itab_contents where class = 'IWB_EXTHLP'.
    read table itab_k with key itab_contents-OBJID binary search.
    check sy-subrc is initial.
*   internal tab  treenodes with processes
    itab_t-hfold = itab_c-ACOMPONENT.
    itab_t-utyp  = itab_k-UTYP.
    itab_t-inum  = itab_k-inum.
    add 1 to itab_t-LINUM.
    append itab_t.
*   result log
    itab_a_key-utyp        = itab_k-UTYP.
    itab_a_key-inum        = itab_k-inum.
    clear itab_a.
    read table itab_a with key itab_a_key binary search.
    itab_result-UTYPe      = itab_k-UTYP.
    itab_result-ident      = itab_a-Ident.
    itab_result-acomponent = itab_c-ACOMPONENT.
    append itab_result.
*
  endloop.
endloop.

* databas updates : treenodes with processes

if not itab_t[] is initial.
  delete yit_infobase_t from table itab_t.
  insert yit_infobase_t from table itab_t.
else.
  clear sy-dbcnt.
endif.
message s900(yi) with sy-dbcnt text-m01.
leave program.

* log output --------------------------------------------------

* values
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
"uline.
