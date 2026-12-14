*&---------------------------------------------------------------------*
*& Report  ZAH_DEL_TASKS
*&
*& This report deletes tasks from a workbench request. The objects
*& themselves are not deleted.
*&---------------------------------------------------------------------*

REPORT  zah_del_tasks
  LINE-SIZE 250.
TABLES: e070, e07t, e071, tlock.
DATA: mark.
PARAMETERS:
  pa_req TYPE e070-trkorr MATCHCODE OBJECT zah_e070,
  pa_txt TYPE e07t-as4text MODIF ID dis.

************************************************************
AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    CASE screen-group1.
      WHEN 'DIS'.
        screen-input = 0.
        MODIFY SCREEN.
    ENDCASE.
  ENDLOOP.

  SELECT SINGLE as4text
    FROM e07t
    INTO pa_txt
    WHERE trkorr = e070-trkorr AND
          langu = sy-langu.

START-OF-SELECTION.
  SET PF-STATUS 'STAT'.

* Display request from selection-screen
  SELECT SINGLE *
    FROM e070
    WHERE trkorr = pa_req AND
    strkorr = space.
  WRITE: / e070-trkorr.

* Display objects that belong to the request directly
  SELECT *
    FROM e071
    WHERE trkorr = pa_req.
    WRITE: /10 e071-pgmid, e071-object, e071-obj_name.
  ENDSELECT.

  SKIP 1.

* Display tasks that belong to the request
  SELECT *
    FROM e070
    WHERE strkorr = pa_req.
    WRITE: /5 mark AS CHECKBOX, e070-trkorr,
      'Responsible:'(l01), e070-as4user.
    HIDE: e070-trkorr.

* Display objects that belong to the task
    SELECT *
      FROM e071
      WHERE trkorr = e070-trkorr.
      WRITE: /10 e071-pgmid, e071-object, e071-obj_name.
    ENDSELECT.
  ENDSELECT.
  CLEAR e070-trkorr.

************************************************************
AT SELECTION-SCREEN ON pa_req.
* Make sure request is there.
  SELECT SINGLE *
    FROM e070
    WHERE e070~trkorr = pa_req.
  IF sy-dbcnt = 0.
    MESSAGE e012(zah_nk) WITH pa_req.
  ENDIF.

************************************************************
AT USER-COMMAND.
  CASE sy-ucomm.

    WHEN 'DELETE'.
      DO.
        CLEAR mark.
        READ LINE sy-index FIELD VALUE mark.
        IF sy-subrc <> 0. EXIT. ENDIF.
        CHECK mark = 'X' AND NOT e070-trkorr IS INITIAL.

* remove object entries
        SELECT *
          FROM e071
          WHERE trkorr = e070-trkorr.
          DELETE e071.
        ENDSELECT.

* remove locks
        SELECT *
          FROM tlock
          WHERE trkorr = e070-trkorr.
          DELETE tlock.
        ENDSELECT.

* remove task
        DELETE FROM e070 WHERE trkorr = e070-trkorr.

      ENDDO.

* display refreshed list
      SUBMIT (sy-cprog) WITH pa_req = pa_req.

    WHEN 'SELECT_ALL'.
      DO.
        READ LINE sy-index.
        IF sy-subrc <> 0. EXIT. ENDIF.
        MODIFY CURRENT LINE FIELD VALUE mark FROM 'X'.
      ENDDO.

    WHEN 'DESELECT_ALL'.
      DO.
        READ LINE sy-index.
        IF sy-subrc <> 0. EXIT. ENDIF.
        MODIFY CURRENT LINE FIELD VALUE mark FROM space.
      ENDDO.
  ENDCASE.
