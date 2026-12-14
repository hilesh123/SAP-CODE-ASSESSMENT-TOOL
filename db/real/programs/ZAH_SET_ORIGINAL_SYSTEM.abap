*&---------------------------------------------------------------------*
*& Report  ZAH_SET_ORIGINAL_SYSTEM                                     *
*&
*& sets the current system of development classes
*& as the original system and changes their transport layers
*&
*&---------------------------------------------------------------------*

REPORT  zah_set_original_system.
TABLES: tcetral.
DATA:
  mark           VALUE 'X',
  it_tdevc       TYPE TABLE OF tdevc,
  wa_tdevc       LIKE LINE OF it_tdevc,
  help_pdevclass TYPE tdevc-pdevclass,
  it_tadir TYPE  TABLE OF tadir,
  wa_tadir       LIKE LINE OF it_tadir,
  help_srcsystem TYPE tadir-srcsystem,
  gv_text        TYPE string.

SELECT-OPTIONS:
  so_devc  FOR wa_tdevc-devclass.

PARAMETERS:
  pa_layer TYPE tdevc-pdevclass,
  pa_sys   TYPE sy-sysid MODIF ID sys.


INITIALIZATION.
  so_devc-sign = 'I'.
  so_devc-option = 'BT'.
  so_devc-low = 'ZAH_BC*'.
  APPEND so_devc.

  CONCATENATE 'Z' sy-sysid INTO pa_layer.
  pa_sys = sy-sysid.

AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    IF screen-group1 = 'SYS'.
      screen-input = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

AT SELECTION-SCREEN ON pa_layer.
  SELECT SINGLE *
    FROM tcetral
    WHERE translayer = pa_layer.
  IF sy-subrc <> 0.
    CONCATENATE 'Transport layer'(tra) pa_layer 'does not exist'(nex)
      INTO gv_text SEPARATED BY space.
    MESSAGE gv_text TYPE 'E'.
  ENDIF.


START-OF-SELECTION.
  SET PF-STATUS 'LIST' EXCLUDING 'PICK'.

* Display list of transport layers of relevant dev. classes
  SELECT *
    FROM tdevc
    INTO TABLE it_tdevc
    WHERE devclass IN so_devc AND
          devclass NE '$TMP'.
  IF sy-dbcnt = 0.
    WRITE: 'No suitable entries found'(noe).
    SET PF-STATUS space.
    EXIT.
  ENDIF.
  LOOP AT it_tdevc
  INTO wa_tdevc.
    WRITE:
      / mark AS CHECKBOX, 'Package'(pac), wa_tdevc-devclass,
        'Old transport layer:'(otl), wa_tdevc-pdevclass COLOR COL_NEGATIVE,
        'New:'(new), pa_layer COLOR COL_POSITIVE.
    HIDE: wa_tdevc.
  ENDLOOP.

  SKIP 3.

* Display list of objects that belong to package
  SELECT *
    FROM tadir
    INTO TABLE it_tadir
    WHERE pgmid     = 'R3TR' AND
          devclass  IN so_devc.
  LOOP AT it_tadir
    INTO wa_tadir.
    WRITE:
      / mark AS CHECKBOX, wa_tadir-object, wa_tadir-obj_name,
        ': Altes Originalsystem:',
        wa_tadir-srcsystem COLOR COL_NEGATIVE,
        'New:'(new), ':', sy-sysid COLOR COL_POSITIVE.
    HIDE: wa_tadir.
  ENDLOOP.




AT USER-COMMAND.
  CASE sy-ucomm.
    WHEN 'DESELECT_ALL'.
      DO.
        READ LINE sy-index.
        IF sy-subrc <> 0. EXIT. ENDIF.
        MODIFY CURRENT LINE FIELD VALUE mark FROM space.
      ENDDO.

* Tick all checkboxes
    WHEN 'SELECT_ALL'.
      DO.
        READ LINE sy-index.
        IF sy-subrc <> 0. EXIT. ENDIF.
        MODIFY CURRENT LINE FIELD VALUE mark FROM 'X'.
      ENDDO.

    WHEN 'UPDATE'.
      WRITE: 'Folgende Ver nderungen wurden vorgenommen:'.
      ULINE.
* Change transport layers of all marked dev. classes
      DO.
        CLEAR: mark, wa_tdevc.
        READ LINE sy-index FIELD VALUE mark.
        IF sy-subrc <> 0. EXIT. ENDIF.
        CHECK mark = 'X' AND NOT wa_tdevc IS INITIAL.
        MODIFY CURRENT LINE
          FIELD FORMAT mark INPUT OFF
          FIELD VALUE mark FROM space.
        help_pdevclass = wa_tdevc-pdevclass.
        wa_tdevc-pdevclass = pa_layer.
        UPDATE tdevc FROM wa_tdevc.
        IF sy-subrc = 0.
          WRITE:
            / 'Package'(pac), wa_tdevc-devclass,
             'Old transport layer:'(otl),
             help_pdevclass COLOR COL_NEGATIVE,
             'New:'(new), pa_layer COLOR COL_POSITIVE.
        ELSE.
          MESSAGE a555(bc_global)
            WITH 'Update of table TDEVC failed'(fai).
        ENDIF.
      ENDDO.

      SKIP 3.

* Change original system of all objects in marked dev. classes
      DO.
        CLEAR: mark, wa_tadir.
        READ LINE sy-index FIELD VALUE mark.
        IF sy-subrc <> 0. EXIT. ENDIF.
        CHECK mark = 'X' AND NOT wa_tadir IS INITIAL.
        MODIFY CURRENT LINE
          FIELD FORMAT mark INPUT OFF
          FIELD VALUE mark FROM space.
        help_srcsystem = wa_tadir-srcsystem.
        wa_tadir-srcsystem = sy-sysid.
        UPDATE tadir FROM wa_tadir.
        IF sy-subrc = 0.
          WRITE:
            / wa_tadir-object, wa_tadir-obj_name,
              ': Altes Originalsystem:',
              help_srcsystem COLOR COL_NEGATIVE,
             'New:'(new), ':', sy-sysid COLOR COL_POSITIVE.
        ENDIF.
      ENDDO.

  ENDCASE.
