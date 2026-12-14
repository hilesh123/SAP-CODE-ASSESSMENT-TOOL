REPORT  zah_table_content_copy.
* Kopiert den Inhalt einer Tabelle in eine strukturgleiche 2. Tabelle

DATA:
  d_ref_src TYPE REF TO data,
  client_dependent,
  client_field TYPE dd03l-fieldname,
  where_clause(80).

FIELD-SYMBOLS:
  <fs_source> TYPE ANY.
PARAMETERS:
  pa_src TYPE tabname16 DEFAULT 'SFLIGHT' OBLIGATORY,
  pa_tar TYPE tabname16 OBLIGATORY,
  pa_log AS CHECKBOX DEFAULT 'X',
  pa_clnt TYPE sflight-mandt VALUE CHECK DEFAULT sy-mandt,
  pa_del AS CHECKBOX DEFAULT 'X'.

INITIALIZATION.
  CONCATENATE 'SFLIGHT' sy-uname+6(2) INTO pa_tar.

AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    IF screen-name = 'PA_LOG'.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

AT SELECTION-SCREEN ON pa_src.
  PERFORM check_for_table_existence USING pa_src.

AT SELECTION-SCREEN ON pa_tar.
  PERFORM check_for_table_existence USING pa_tar.

AT SELECTION-SCREEN.
  PERFORM check_table_structures.

START-OF-SELECTION.
  CREATE DATA d_ref_src TYPE (pa_src).
  ASSIGN d_ref_src->* TO <fs_source>.

* check whether table is client specific
  SELECT SINGLE clidep
    FROM dd02l
    INTO client_dependent
    WHERE tabname = pa_src AND
          as4local = 'A'.
  IF sy-subrc = 0.
    SELECT SINGLE fieldname
      FROM dd03l
      INTO client_field
      WHERE tabname = pa_tar AND
            as4local = 'A' AND
            keyflag = 'X' AND
            datatype = 'CLNT'.
  ELSE.
    CLEAR client_dependent.
  ENDIF.

*delete all entries in target table if desired
  IF NOT pa_del IS INITIAL.
    IF client_dependent = 'X'.
      CONCATENATE client_field '=' pa_clnt
        INTO where_clause SEPARATED BY space.
      DELETE FROM (pa_tar)
        WHERE (where_clause).
    ELSE.
      DELETE FROM (pa_tar).
    ENDIF.
  ENDIF.

* copy all entries from source table to target table
  SELECT * FROM (pa_src)
    INTO CORRESPONDING FIELDS OF <fs_source>.
    IF client_dependent = 'X'.
      <fs_source>(3) = pa_clnt.
    ENDIF.
    MODIFY (pa_tar)
      CLIENT SPECIFIED
      FROM <fs_source>.

    IF sy-subrc <> 0.
      WRITE: 'The database operation caused an error'(e03).
      EXIT.
    ENDIF.
  ENDSELECT.

  CHECK NOT pa_log IS INITIAL.
  WRITE: / 'Number of copied datasets:'(l01), sy-dbcnt.


*---------------------------------------------------------------------*
FORM check_for_table_existence
  USING p_table TYPE tabname16.
  DATA:
    tabname TYPE dd02l-tabname,
    tabclass TYPE dd02l-tabclass.

  SELECT SINGLE tabname tabclass
    INTO (tabname, tabclass)
    FROM dd02l
    WHERE tabname = p_table AND
          as4local = 'A' AND
          tabclass IN ('TRANSP', 'CLUSTER', 'POOL').
  IF sy-dbcnt = 0.
    MESSAGE e000(zah_nk) WITH p_table 'does not exist'(e01).
  ENDIF.

ENDFORM.                    "check_for_table_existence
*---------------------------------------------------------------------*
FORM check_table_structures.
  DATA:
    it_fields_src TYPE TABLE OF dd03l,
    it_fields_tar LIKE it_fields_src,
    wa_field_src  LIKE LINE OF it_fields_src,
    wa_field_tar  LIKE LINE OF it_fields_src,
    lines         TYPE sy-dbcnt.

  SELECT *
    FROM dd03l
    INTO TABLE it_fields_src
    WHERE tabname = pa_src AND
          as4local = 'A'.
  lines = sy-dbcnt.

  SELECT *
    FROM dd03l
    INTO TABLE it_fields_tar
    WHERE tabname = pa_tar AND
          as4local = 'A'.
  IF sy-dbcnt < lines.
    MESSAGE e000(zah_nk) WITH 'Not enough fields in'(e04) pa_tar. "#EC*
  ENDIF.

  LOOP AT it_fields_src
    INTO wa_field_src.
    READ TABLE it_fields_tar
      INTO wa_field_tar
      WITH KEY fieldname = wa_field_src-fieldname.

    IF sy-subrc <> 0.
      MESSAGE e000(zah_nk)
        WITH 'Field missing in target table:'(e05) "#EC*
             wa_field_src-fieldname.
    ENDIF.

    IF wa_field_src-inttype <> wa_field_tar-inttype.
      MESSAGE e000(zah_nk)
        WITH 'Different types for field'(e06) "#EC*
             wa_field_src-fieldname.
    ENDIF.

    IF wa_field_src-intlen > wa_field_tar-intlen.
      MESSAGE e000(zah_nk)
        WITH 'Feld zu kurz in Zieltabelle:'(e07)"#EC*
          wa_field_src-fieldname.
    ENDIF.

  ENDLOOP.
ENDFORM.                    "check_table_structures
