*&---------------------------------------------------------------------*
*& Report  ZAH_ZCARGO_FILL
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zah_zcargo_fill.


********************************************************************
* table ZCARGO must have been created before this program can be run
********************************************************************


*TYPES: BEGIN OF cargo_type,
*        cargo_desc TYPE  zcargo-cargo_desc,
*        cargo_type TYPE  zcargo-cargo_type,
*        weight     TYPE  zcargo-weight,
*        wunit      TYPE  zcargo-wunit,
*       END OF  cargo_type.
*
*DATA:
*  it_zcargo   TYPE TABLE OF zcargo,
*  wa_zcargo   TYPE zcargo,
*
*  cargo_id    LIKE wa_zcargo-cargo_id,
*  n_entries   TYPE i,
*  n_ind       TYPE i VALUE 1,
*
*  it_cargo    TYPE STANDARD TABLE OF cargo_type,
*  wa_cargo    TYPE cargo_type.
*
*
*
*START-OF-SELECTION.
*  PERFORM fill_it_cargo
*    USING it_cargo.
*  DESCRIBE TABLE  it_cargo LINES n_entries.
*
*  SELECT carrid connid fldate customid
*    FROM sbook
*    INTO CORRESPONDING FIELDS OF TABLE it_zcargo
*    UP TO 20000 ROWS.
*  IF sy-subrc <> 0.
*    MESSAGE e115(bctrain).
*  ENDIF.
*
** Adding cargo details to it_zcargo
*  SORT it_zcargo.
*  LOOP AT it_zcargo INTO wa_zcargo.
*    AT NEW fldate.
*      CLEAR cargo_id.
*    ENDAT.
*    cargo_id = cargo_id + 1.
*
*    READ TABLE it_cargo INDEX n_ind INTO wa_cargo.
*    n_ind = n_ind + 1.
*    IF n_ind GT n_entries.
*      n_ind = 1.
*    ENDIF.
*
*    MOVE cargo_id            TO wa_zcargo-cargo_id.
*    MOVE wa_cargo-cargo_desc TO wa_zcargo-cargo_desc .
*    MOVE wa_cargo-cargo_type TO wa_zcargo-cargo_type.
*    MOVE wa_cargo-weight     TO wa_zcargo-weight.
*    MOVE wa_cargo-wunit      TO wa_zcargo-wunit.
*    MODIFY it_zcargo FROM wa_zcargo.
*
*  ENDLOOP.
*
** Fill DB table ZCARGO.
*  DELETE FROM zcargo WHERE carrid LIKE '%'.
*  INSERT zcargo FROM TABLE it_zcargo.
*  IF sy-subrc = 0.
*    WRITE: 'New entries in table ZCARGO'(110), sy-dbcnt.
*  ELSE.
*    WRITE: 'Table ZCARGO could not be filled'(e01).
*  ENDIF.
*
*
**----------------------------------------------------------------------
**
*FORM fill_it_cargo
*  USING p_it_cargo LIKE it_cargo.
*
*  DATA: l_wa TYPE cargo_type.
*
*  MOVE 'Screws'(001) TO l_wa-cargo_desc.
*  MOVE 'S'              TO l_wa-cargo_type.
*  MOVE '10.10'         TO l_wa-weight.
*  MOVE 'KG'            TO l_wa-wunit.
*  APPEND l_wa TO p_it_cargo.
*
*  MOVE 'Cardboard'(002) TO l_wa-cargo_desc.
*  MOVE ' '              TO l_wa-cargo_type.
*  MOVE '35.80'       TO l_wa-weight.
*  MOVE 'KG'           TO l_wa-wunit.
*  APPEND l_wa TO p_it_cargo.
*
*  MOVE  'Newspaper'(003) TO l_wa-cargo_desc.
*  MOVE  ' '          TO l_wa-cargo_type.
*  MOVE  '39.15'       TO l_wa-weight.
*  MOVE  'KG'           TO l_wa-wunit.
*  APPEND l_wa TO p_it_cargo.
*
*  MOVE 'Perfume'(004) TO l_wa-cargo_desc.
*  MOVE 'G'              TO l_wa-cargo_type.
*  MOVE '3.20'       TO l_wa-weight.
*  MOVE 'KG'           TO l_wa-wunit.
*  APPEND l_wa TO p_it_cargo.
*
*  MOVE 'Food'(005) TO l_wa-cargo_desc.
*  MOVE 'S'              TO l_wa-cargo_type.
*  MOVE '49.60'        TO l_wa-weight.
*  MOVE 'KG'           TO l_wa-wunit.
*  APPEND l_wa TO p_it_cargo.
*
*  MOVE 'Games'(006) TO l_wa-cargo_desc.
*  MOVE ' '           TO l_wa-cargo_type.
*  MOVE '21.23'      TO l_wa-weight.
*  MOVE 'KG'         TO l_wa-wunit.
*  APPEND l_wa TO p_it_cargo.
*
*  MOVE 'Plants'(007) TO l_wa-cargo_desc.
*  MOVE 'C'             TO l_wa-cargo_type.
*  MOVE '33.45'        TO l_wa-weight.
*  MOVE 'KG'           TO l_wa-wunit.
*  APPEND l_wa TO p_it_cargo.
*
*  MOVE 'Clothes'(008) TO l_wa-cargo_desc.
*  MOVE 'C'             TO l_wa-cargo_type.
*  MOVE '50.00'        TO l_wa-weight.
*  MOVE 'KG'           TO l_wa-wunit.
*  APPEND l_wa TO p_it_cargo.
*ENDFORM.                               " FILL_IT_CARGO
