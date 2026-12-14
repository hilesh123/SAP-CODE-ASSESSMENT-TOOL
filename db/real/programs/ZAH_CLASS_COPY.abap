REPORT  zah_class_copy.

DATA:
      key_source TYPE seoclskey,
      key_target LIKE key_source,
      CNT        TYPE n LENGTH 2,
      gv_answer,
      gv_created TYPE I.

PARAMETERS:
pa_cls1 TYPE seoclskey-clsname DEFAULT 'CL_TRUCK' VALUE CHECK,
pa_cls2 TYPE seoclskey-clsname DEFAULT 'ZCL_TRUCK',
pa_cnt TYPE p LENGTH 2 OBLIGATORY,
pa_devc TYPE tdevc-devclass DEFAULT '$TMP' VALUE CHECK.

START-OF-SELECTION.
key_source-clsname = pa_cls1.

DO pa_cnt TIMES.
  key_target-clsname = pa_cls2.
  WRITE: sy-INDEX TO CNT.
  IF sy-INDEX < 10.
    CONCATENATE key_target-clsname '0' CNT INTO key_target-clsname.
  ELSE.
    CONCATENATE key_target-clsname CNT INTO key_target-clsname.
  ENDIF.

  CALL FUNCTION 'SEO_CLASS_COPY'
  EXPORTING
    clskey      = key_source
    new_clskey  = key_target
  CHANGING
    devclass    = pa_devc
  EXCEPTIONS
    OTHERS = 5.
  IF sy-subrc <> 0.
    WRITE: / 'Erzeugung fehlgeschlagen:'(fai), key_target.
  ELSE.
    WRITE: / 'Erzeugt:'(cre), key_target.
    ADD 1 TO gv_created.
  ENDIF.
ENDDO.

IF gv_created > 0.
  WRITE: / 'Anzahl der erzeugten Klassen:'(cla), gv_created LEFT-justified,
  / 'Bitte aktivieren!'(act).
ENDIF.

AT SELECTION-SCREEN ON pa_cnt.
IF pa_cnt > 25.
  MESSAGE e001(00) WITH 'Not more than 25 copies possible'(nom).
ENDIF.
