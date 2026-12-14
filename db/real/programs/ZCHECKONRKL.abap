*&---------------------------------------------------------------------*
*& Report  ZCHECKONRKL
*&
*&---------------------------------------------------------------------*
*& This program deletes obsolete object numbers that remain since > 4.5.
*& It is a workaround to avoid an update error in KP26 in 5.0 systems.
*& A Note will be issued for eliminating the cause of inconsistencies.
*& Internal Message 2494874 2004 is in process for the correction.
*&---------------------------------------------------------------------*

REPORT  ZCHECKONRKL.

PARAMETERS: test AS CHECKBOX DEFAULT 'X'.

TABLES: onr00, onrkl, cssl.

DATA: lt_onr00 LIKE onr00 OCCURS 0 WITH HEADER LINE,
      lt_onrkl LIKE onrkl OCCURS 0 WITH HEADER LINE,
      ls_cssl  LIKE cssl.

SELECT * FROM onrkl INTO TABLE lt_onrkl.

LOOP AT lt_onrkl.
  SELECT * FROM cssl INTO ls_cssl
                     WHERE kokrs = lt_onrkl-kokrs
                       AND kostl = lt_onrkl-kostl
                       AND lstar = lt_onrkl-lstar.
    EXIT.
  ENDSELECT.
  IF sy-subrc = 0.
    DELETE lt_onrkl.
  ELSE.
    WRITE:/ lt_onrkl-kokrs, '/', lt_onrkl-kostl, '/', lt_onrkl-lstar.
    lt_onr00-mandt = sy-mandt.
    lt_onr00-objnr = lt_onrkl-objnr.
    APPEND lt_onr00.
  ENDIF.
ENDLOOP.

IF lt_onrkl[] IS INITIAL.
  MESSAGE i191(bl).
  EXIT.
ENDIF.

CHECK test IS INITIAL.

DELETE onrkl FROM TABLE lt_onrkl.
DELETE onr00 FROM TABLE lt_onr00.

COMMIT WORK.
