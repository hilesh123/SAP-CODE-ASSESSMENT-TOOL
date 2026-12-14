*&---------------------------------------------------------------------*
*& Report  YREMMDELCLASSICRE                                           *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  yremmdelclassicre                       .

DATA:
  gt_viob01 TYPE STANDARD TABLE OF viob01,
  gt_viob02 TYPE STANDARD TABLE OF viob02,
  gt_viob03 TYPE STANDARD TABLE OF viob03,
  gt_vimi01 TYPE STANDARD TABLE OF vimi01,
  gt_vicn01 TYPE STANDARD TABLE OF vicn01,
  gt_viak03 TYPE STANDARD TABLE OF viak03,
  gt_viak25 TYPE STANDARD TABLE OF viak25,
  gt_viak05 TYPE STANDARD TABLE OF viak05,
  gt_viak23 TYPE STANDARD TABLE OF viak23,
  gt_viak24 TYPE STANDARD TABLE OF viak24,
  gt_viak04 TYPE STANDARD TABLE OF viak04,
  gt_viak21 TYPE STANDARD TABLE OF viak21,
  gt_viznrn TYPE STANDARD TABLE OF viznrn,
  gt_objnr  TYPE STANDARD TABLE OF j_objnr,
  gt_buskey TYPE STANDARD TABLE OF reca_bus_object,
  gt_relog  TYPE STANDARD TABLE OF yrelog,
  gt_viarobj
            type standard table of viarobj.

parameters:
  p_simul   as checkbox default 'X',
  p_break   as checkbox.

* In case YRELOG is not in the system yet:
* DB-Table, transparent, class 'A', Fields:
* Field            Data Element
* MANDT            MANDT
* GUID             GUID
* TABNAME          TABNAME1
* UNAME            UNAME
* LOGATE           DATE
* LOGTIME          TIME
* LOGTABIX         SYTABIX
* OPERATION                 Internal Type CHAR 1
* RECORD                    Internal Type String

INITIALIZATION.
* runs only if real estate extension is active
  INCLUDE ifre_check_re_ea_fin.

END-OF-SELECTION.
* Select VIOB01 - Business entity
  PERFORM select_data_be
  CHANGING   gt_viob01
             gt_viarobj
             gt_buskey.

* Select VIOB02 - Property
  PERFORM select_data_pr
  CHANGING   gt_viob02
             gt_viarobj
             gt_buskey.

* Select VIOB03 - Building
  PERFORM select_data_bu
  CHANGING   gt_viob03
             gt_viarobj
             gt_buskey.

* Select VIMI01 - Rental Object
  PERFORM select_data_ro
  CHANGING   gt_vimi01
             gt_viarobj
             gt_buskey.

* Select VICN01 - Contract
  PERFORM select_data_cn
  CHANGING   gt_vicn01
             gt_viarobj
             gt_buskey.

* Select VIAK03 - Settlement Unit and dependent tables
  PERFORM select_data_su
  USING      gt_viob01
  CHANGING   gt_viak03
             gt_viak25
             gt_viak05
             gt_viak23
             gt_viak24
             gt_viak04
             gt_viak21
             gt_viarobj
             gt_buskey.

* Select dependent data
  perform select_data_other
  using      gt_buskey
  changing   gt_viznrn.

* Log data of tables which have to be deleted
  PERFORM log_table USING gt_viob01  'VIOB01'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viob02  'VIOB02'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viob03  'VIOB03'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_vimi01  'VIMI01'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_vicn01  'VICN01'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viak03  'VIAK03'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viak25  'VIAK25'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viak05  'VIAK05'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viak23  'VIAK23'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viak24  'VIAK24'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viak04  'VIAK04'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viak21  'VIAK21'  'D'  CHANGING gt_relog.
  PERFORM log_table USING gt_viznrn  'VIZNRN'  'D'  CHANGING gt_relog.

* Log data of new table gt_viarobj
  PERFORM log_table USING gt_viarobj 'VIAROBJ' 'I'  CHANGING gt_relog.

* Break-point before writing data to database?
  if p_break <> space.
    break-point.
  endif.

* Write log-data and commit
  perform insert_table using p_simul 'YRELOG'  gt_relog.
  commit work.

* Insert archive table
  perform insert_table using p_simul 'VIAROBJ' gt_viarobj.

* Delete rest data
  perform delete_table using p_simul 'VIOB01'  gt_viob01.
  perform delete_table using p_simul 'VIOB02'  gt_viob02.
  perform delete_table using p_simul 'VIOB03'  gt_viob03.
  perform delete_table using p_simul 'VIMI01'  gt_vimi01.
  perform delete_table using p_simul 'VICN01'  gt_vicn01.
  perform delete_table using p_simul 'VIAK03'  gt_viak03.
  perform delete_table using p_simul 'VIAK25'  gt_viak25.
  perform delete_table using p_simul 'VIAK05'  gt_viak05.
  perform delete_table using p_simul 'VIAK23'  gt_viak23.
  perform delete_table using p_simul 'VIAK24'  gt_viak24.
  perform delete_table using p_simul 'VIAK04'  gt_viak04.
  perform delete_table using p_simul 'VIAK21'  gt_viak21.
  perform delete_table using p_simul 'VIZNRN'  gt_viznrn.

* Commit
  commit work.


*----------------------------------------------------------------------*
FORM select_data_be
*----------------------------------------------------------------------*
  CHANGING   pt_viob01   LIKE gt_viob01[]
             pt_viarobj  like gt_viarobj[]
             pt_buskey   LIKE gt_buskey[].

  CLASS cf_rebd_business_entity DEFINITION LOAD.

  FIELD-SYMBOLS:
    <ls_viob01> TYPE viob01.
  DATA:
    ls_be       TYPE rebd_business_entity,
    lo_be       TYPE REF TO if_rebd_business_entity,
    ls_viarobj  like line of pt_viarobj,
    ls_buskey   LIKE LINE OF pt_buskey.

* Business Entity
* Select all classic RE-Business Entities into table gt_viob01
  SELECT * FROM viob01 INTO TABLE pt_viob01
     WHERE creationtype IS null
     OR    creationtype = space.

  LOOP AT pt_viob01 ASSIGNING <ls_viob01>.
    MOVE-CORRESPONDING <ls_viob01> TO ls_be.

*   Simulate that the object is Aldebaran
    ls_be-creationtype = '2'.

*   Get instance
    lo_be = cf_rebd_business_entity=>find_by_detail(
             is_detail     = ls_be ).

*   Add keys to pt_buskey
    IF lo_be IS BOUND.
      ls_buskey = lo_be->get_busdetail( ).
      APPEND ls_buskey TO pt_buskey.
    ENDIF.

*   Append record to pt_viarobj
    move-corresponding ls_buskey to ls_viarobj.
    move-corresponding ls_be to ls_viarobj.
    ls_viarobj-derf = sy-datum.
    ls_viarobj-terf = sy-uzeit.
    append ls_viarobj to pt_viarobj.
  ENDLOOP.
ENDFORM.                    "select_data_Be


*----------------------------------------------------------------------*
FORM select_data_pr
*----------------------------------------------------------------------*
  CHANGING   pt_viob02   LIKE gt_viob02[]
             pt_viarobj  like gt_viarobj[]
             pt_buskey   LIKE gt_buskey[].

  CLASS cf_rebd_property DEFINITION LOAD.

  FIELD-SYMBOLS:
    <ls_viob02> TYPE viob02.
  DATA:
    ls_pr       TYPE rebd_property,
    lo_pr       TYPE REF TO if_rebd_property,
    ls_viarobj  like line of pt_viarobj,
    ls_buskey   LIKE LINE OF pt_buskey.

* Property
* Select all classic RE-Properties into table pt_VIOB02
  SELECT * FROM viob02 INTO TABLE pt_viob02
     WHERE creationtype IS null
     OR    creationtype = space.

  LOOP AT pt_viob02 ASSIGNING <ls_viob02>.
    MOVE-CORRESPONDING <ls_viob02> TO ls_pr.

*   Simulate that the object is Aldebaran
    ls_pr-creationtype = '2'.

*   Get instance
    lo_pr = cf_rebd_property=>find_by_detail(
             is_detail     = ls_pr ).

*   Add keys to pt_buskey
    IF lo_pr IS BOUND.
      ls_buskey = lo_pr->get_busdetail( ).
      APPEND ls_buskey TO pt_buskey.
    ENDIF.

*   Append record to pt_viarobj
    move-corresponding ls_buskey to ls_viarobj.
    move-corresponding ls_pr to ls_viarobj.
    ls_viarobj-derf = sy-datum.
    ls_viarobj-terf = sy-uzeit.
    append ls_viarobj to pt_viarobj.
  ENDLOOP.
ENDFORM.                    "select_data_pr

*----------------------------------------------------------------------*
FORM select_data_bu
*----------------------------------------------------------------------*
  CHANGING   pt_viob03   LIKE gt_viob03[]
             pt_viarobj  like gt_viarobj[]
             pt_buskey   LIKE gt_buskey[].

  CLASS cf_rebd_building DEFINITION LOAD.

  FIELD-SYMBOLS:
    <ls_viob03> TYPE viob03.
  DATA:
    ls_bu       TYPE rebd_building,
    lo_bu       TYPE REF TO if_rebd_building,
    ls_viarobj  like line of pt_viarobj,
    ls_buskey   LIKE LINE OF pt_buskey.

* Building
* Select all classic RE-Buildings into table gt_VIOB03
  SELECT * FROM viob03 INTO TABLE pt_viob03
     WHERE creationtype IS null
     OR    creationtype = space.

  LOOP AT pt_viob03 ASSIGNING <ls_viob03>.
    MOVE-CORRESPONDING <ls_viob03> TO ls_bu.

*   Simulate that the object is Aldebaran
    ls_bu-creationtype = '2'.

*   Get instance
    lo_bu = cf_rebd_building=>find_by_detail(
             is_detail     = ls_bu ).

*   Add keys to pt_buskey
    IF lo_bu IS BOUND.
      ls_buskey = lo_bu->get_busdetail( ).
      APPEND ls_buskey TO pt_buskey.
    ENDIF.

*   Append record to pt_viarobj
    move-corresponding ls_buskey to ls_viarobj.
    move-corresponding ls_bu to ls_viarobj.
    ls_viarobj-derf = sy-datum.
    ls_viarobj-terf = sy-uzeit.
    append ls_viarobj to pt_viarobj.
  ENDLOOP.
ENDFORM.                    "select_data_BU

*----------------------------------------------------------------------*
FORM select_data_ro
*----------------------------------------------------------------------*
  CHANGING   pt_vimi01   LIKE gt_vimi01[]
             pt_viarobj  like gt_viarobj[]
             pt_buskey   LIKE gt_buskey[].

  CLASS cf_rebd_rental_object DEFINITION LOAD.

  FIELD-SYMBOLS:
    <ls_vimi01> TYPE vimi01.
  DATA:
    ls_ro       TYPE rebd_rental_object,
    lo_ro       TYPE REF TO if_rebd_rental_object,
    ls_viarobj  like line of pt_viarobj,
    ls_buskey   LIKE LINE OF pt_buskey.

* Rental Object
* Select all classic RE-Rental Objects into table gt_VIMI01
  SELECT * FROM vimi01 INTO TABLE pt_vimi01
     WHERE creationtype IS null
     OR    creationtype = space.

  LOOP AT pt_vimi01 ASSIGNING <ls_vimi01>.
    MOVE-CORRESPONDING <ls_vimi01> TO ls_ro.

*   Simulate that the object is Aldebaran
    ls_ro-creationtype = '2'.

*   Get instance
    lo_ro = cf_rebd_rental_object=>find_by_detail(
             is_detail     = ls_ro ).

*   Add keys to pt_buskey
    IF lo_ro IS BOUND.
      ls_buskey = lo_ro->get_busdetail( ).
      APPEND ls_buskey TO pt_buskey.
    ENDIF.

*   Append record to pt_viarobj
    move-corresponding ls_buskey to ls_viarobj.
    move-corresponding ls_ro to ls_viarobj.
    ls_viarobj-derf = sy-datum.
    ls_viarobj-terf = sy-uzeit.
    append ls_viarobj to pt_viarobj.
  ENDLOOP.
ENDFORM.                    "select_data_RO

*----------------------------------------------------------------------*
FORM select_data_cn
*----------------------------------------------------------------------*
  CHANGING   pt_vicn01   LIKE gt_vicn01[]
             pt_viarobj  like gt_viarobj[]
             pt_buskey   LIKE gt_buskey[].

  CLASS cf_recn_contract DEFINITION LOAD.

  FIELD-SYMBOLS:
    <ls_vicn01> TYPE vicn01.
  DATA:
    ls_cn       TYPE recn_contract,
    lo_cn       TYPE REF TO if_recn_contract,
    ls_viarobj  like line of pt_viarobj,
    ls_buskey   LIKE LINE OF pt_buskey.

* Contract
* Select all classic RE-Contracts into table gt_VICN01
  SELECT * FROM vicn01 INTO TABLE pt_vicn01
     WHERE creationtype IS null
     OR    creationtype = space.

  LOOP AT pt_vicn01 ASSIGNING <ls_vicn01>.
    MOVE-CORRESPONDING <ls_vicn01> TO ls_cn.

*   Simulate that the object is Aldebaran
    ls_cn-creationtype = '2'.

*   Get instance
    lo_cn = cf_recn_contract=>find_by_detail(
             is_detail     = ls_cn ).

*   Add keys to pt_buskey
    IF lo_cn IS BOUND.
      ls_buskey = lo_cn->get_busdetail( ).
      APPEND ls_buskey TO pt_buskey.
    ENDIF.

*   Append record to pt_viarobj
    move-corresponding ls_buskey to ls_viarobj.
    move-corresponding ls_cn to ls_viarobj.
    ls_viarobj-derf = sy-datum.
    ls_viarobj-terf = sy-uzeit.
    append ls_viarobj to pt_viarobj.
  ENDLOOP.
ENDFORM.                    "select_data_CN

*----------------------------------------------------------------------*
FORM select_data_su
*----------------------------------------------------------------------*
  USING      pt_viob01   LIKE gt_viob01[]
  CHANGING   pt_viak03   LIKE gt_viak03[]
             pt_viak25   LIKE gt_viak25[]
             pt_viak05   LIKE gt_viak05[]
             pt_viak23   LIKE gt_viak23[]
             pt_viak24   LIKE gt_viak24[]
             pt_viak04   LIKE gt_viak04[]
             pt_viak21   LIKE gt_viak21[]
             pt_viarobj  like gt_viarobj[]
             pt_buskey   LIKE gt_buskey[].

  CLASS cf_resc_settl_unit    DEFINITION LOAD.
  CLASS cf_resc_costcollector DEFINITION LOAD.


FIELD-SYMBOLS:
<ls_viak03> TYPE viak03,
<ls_viak25> TYPE viak25.
  DATA:
    ls_su       TYPE resc_settl_unit,
    lo_su       TYPE REF TO if_resc_settl_unit,
    ls_cc       TYPE resc_settl_unit,
    lo_cc       TYPE REF TO if_resc_costcollector,
    ls_viarobj  like line of pt_viarobj,
    ls_buskey   LIKE LINE OF pt_buskey,
    lt_viak24   TYPE STANDARD TABLE OF viak24.

* Settlement Units
* Select all classic RE-Settlement Units into table gt_VIAK03
* For SUs in RE-Classic, SNKS is empty or begins with 'IA'
* (from Release 2.*)
  SELECT * FROM viak03 INTO TABLE pt_viak03
     WHERE snks IS null
     OR    snks = space
     OR    snks LIKE 'IA%'.

* Move data of settlement unit to pt_buskey -
* Generic methods don't work here, because they assume
* that the OBJNR of VIAK03-record is unique
  LOOP AT pt_viak03 ASSIGNING <ls_viak03>.
    CLEAR ls_buskey.
    ls_buskey-bukrs = <ls_viak03>-bukrs.
    ls_buskey-objnr = <ls_viak03>-snks.
    ls_buskey-intreno = <ls_viak03>-intreno.
    ls_buskey-imkey = <ls_viak03>-imkey.
    APPEND ls_buskey TO pt_buskey.

*   Append record to pt_viarobj
    move-corresponding ls_buskey to ls_viarobj.
    move-corresponding <ls_viak03> to ls_viarobj.
    append ls_viarobj to pt_viarobj.
  ENDLOOP.

* Data which is dependent from settlement units
* Leave form if no settlement unit found
  IF pt_viak03[] IS INITIAL.
    EXIT. " ---------------------------------------
  ENDIF.

* Get data for viak25 (business object with objnr)
  SELECT * FROM viak25 INTO TABLE pt_viak25
    FOR ALL ENTRIES IN pt_viak03
    WHERE bukrs = pt_viak03-bukrs
    AND   swenr = pt_viak03-swenr
    AND   snksl = pt_viak03-snksl
    AND   sempsl = pt_viak03-sempsl.

* Move data of costcollector to pt_buskey -
* Generic methods don't work here, because they assume
* that the OBJNR of SU-record (where CC belongs
* to) is unique
  LOOP AT pt_viak25 ASSIGNING <ls_viak25>.
    CLEAR ls_buskey.
    ls_buskey-bukrs = <ls_viak25>-bukrs.
    ls_buskey-objnr = <ls_viak25>-objnr.
    APPEND ls_buskey TO pt_buskey.
  ENDLOOP.

* Get data for viak05
  SELECT * FROM viak05 INTO TABLE pt_viak05
    FOR ALL ENTRIES IN pt_viak03
    WHERE bukrs = pt_viak03-bukrs
    AND   swenr = pt_viak03-swenr
    AND   snksl = pt_viak03-snksl
    AND   sempsl = pt_viak03-sempsl.

* Get data for viak23
  IF NOT pt_viak05[] IS INITIAL.
*   All which are refered from settlement units
    SELECT * FROM viak23 INTO TABLE pt_viak23
      FOR ALL ENTRIES IN pt_viak05
      WHERE bukrs    = pt_viak05-bukrs
      AND   swenrnka = pt_viak05-swenr
      AND   steilnme = pt_viak05-steilnme.
*   All which belongs to RE-classic business entities
    SELECT * FROM viak23 APPENDING TABLE pt_viak23
      FOR ALL ENTRIES IN pt_viob01
      WHERE bukrs    = pt_viob01-bukrs
      AND   swenrnka = pt_viob01-swenr.
  ENDIF.

* VIAK23 can be used in more than one settlement unit =>
* Sort data for pt_viak23 and delete duplicates
  SORT pt_viak23 BY bukrs swenrnka steilnme.
  DELETE ADJACENT DUPLICATES FROM pt_viak23
    COMPARING bukrs swenrnka steilnme.

* Get data for viak24
  IF NOT pt_viak23[] IS INITIAL.
*   All which belongs to "classic" participation groups
    SELECT * FROM viak24 INTO TABLE pt_viak24
      FOR ALL ENTRIES IN pt_viak23
      WHERE bukrs    = pt_viak23-bukrs
      AND   swenrnka = pt_viak23-swenrnka
      AND   steilnme = pt_viak23-steilnme.
*   And all which are cross business entity and belong
*   to BE's in classic participation groups
    SELECT * FROM viak24 INTO TABLE lt_viak24
      FOR ALL ENTRIES IN pt_viob01
      WHERE bukrs    = pt_viob01-bukrs
      AND   ( swenrnka = space
      OR      swenrnka = '00000000' )
      AND   swenr    = pt_viob01-swenr.
    APPEND LINES OF lt_viak24 TO pt_viak24.
  ENDIF.

* The at last selected cross-BE rental objects may are
* missing in pt_viak23
  IF NOT lt_viak24[] IS INITIAL.
    SORT lt_viak24 BY bukrs swenrnka steilnme.
    DELETE ADJACENT DUPLICATES FROM pt_viak24
      COMPARING bukrs swenrnka steilnme.
    SELECT * FROM viak23 APPENDING TABLE pt_viak23
      FOR ALL ENTRIES IN lt_viak24
      WHERE bukrs    = lt_viak24-bukrs
      AND   swenrnka = lt_viak24-swenrnka
      AND   steilnme = lt_viak24-steilnme.
  ENDIF.

* Get data for viak04
  SELECT * FROM viak04 INTO TABLE pt_viak04
    FOR ALL ENTRIES IN pt_viak03
    WHERE bukrs = pt_viak03-bukrs
    AND   swenr = pt_viak03-swenr
    AND   snksl = pt_viak03-snksl
    AND   sempsl = pt_viak03-sempsl.

* Get data for viak21
  SELECT * FROM viak21 INTO TABLE pt_viak21
    FOR ALL ENTRIES IN pt_viak03
    WHERE bukrs = pt_viak03-bukrs
    AND   swenr = pt_viak03-swenr
    AND   snksl = pt_viak03-snksl
    AND   sempsl = pt_viak03-sempsl.

ENDFORM.                    "select_data_SU

*----------------------------------------------------------------------*
FORM select_data_other
*----------------------------------------------------------------------*
  USING      pt_buskey   LIKE gt_buskey[]
  CHANGING   pt_viznrn   LIKE gt_viznrn[].

  data:
    ls_buskey   like line of pt_buskey,
    ls_viznrn   like line of pt_viznrn.

* Select VIZNRN-Data for IMKEY in pt_buskey
  select * from viznrn into table pt_viznrn
    for all entries in pt_buskey
    where imkey = pt_buskey-imkey.
  sort pt_viznrn by imkey.
  delete adjacent duplicates from pt_viznrn comparing imkey.
endform.                    " select_data_other
*----------------------------------------------------------------------*
FORM log_table
*----------------------------------------------------------------------*
  USING      pt_table    TYPE ANY TABLE
             pd_tabname  TYPE c
             pd_op       type c
  CHANGING   pt_relog    LIKE gt_relog[].

  FIELD-SYMBOLS:
    <ls_rec_tab> TYPE ANY,
    <ls_rec_log> TYPE ANY.
  DATA:
    ls_relog LIKE LINE OF pt_relog,
*   For Unicode transformation - see help
*   Unicode -> Zuweisungen an Feldsymbole, Casting
    BEGIN OF ls_buffer,
      alignment TYPE f,                    "Alignment
      c(8000)   TYPE c,                    "Table content
    END OF ls_buffer.

* Fill header
  ls_relog-tabname   = pd_tabname.
  ls_relog-uname     = sy-uname.
  ls_relog-logdate   = sy-datum.
  ls_relog-logtime   = sy-uzeit.
  ls_relog-operation = pd_op.

* Fill record-dependent data
  LOOP AT pt_table ASSIGNING <ls_rec_tab>.
    ls_relog-logtabix = sy-tabix.
    CALL FUNCTION 'GUID_CREATE'
      IMPORTING
        ev_guid_16 = ls_relog-guid.
*   Because of Unicode instead of
*-  ls_relog-record = <ls_rec_tab>.
    ASSIGN ls_buffer TO <ls_rec_log> CASTING TYPE (pd_tabname).
    <ls_rec_log> = <ls_rec_tab>.
    ASSIGN ls_buffer TO <ls_rec_log> CASTING TYPE c.
    ls_relog-record = <ls_rec_log>.
    APPEND ls_relog TO pt_relog.
  ENDLOOP.
ENDFORM.                    "LOG_TABLE

*----------------------------------------------------------------------*
FORM insert_table
*----------------------------------------------------------------------*
  using pd_simul type c
        pd_tabname type c
        pt_tab     type any table.

  data:
    ld_tabix type sytabix.

  describe table pt_tab lines ld_tabix.
  if pd_simul = space.
    insert (pd_tabname) from table pt_tab accepting duplicate keys.
  else.
    clear sy-dbcnt.
  endif.
  write: / pd_tabname, 20(10) ld_tabix, 'Records',
                       40(10) sy-dbcnt, 'Inserted'.
endform.                    " update_log

*----------------------------------------------------------------------*
FORM delete_table
*----------------------------------------------------------------------*
  using pd_simul   type c
        pd_tabname type c
        pt_tab     type any table.

  data:
    ld_tabix type sytabix.

  describe table pt_tab lines ld_tabix.
  if pd_simul = space.
    delete (pd_tabname) from table pt_tab.
  else.
    clear sy-dbcnt.
  endif.
  write: / pd_tabname, 20(10) ld_tabix, 'Records',
                       40(10) sy-dbcnt, 'Deleted'.
endform.                    " update_log
