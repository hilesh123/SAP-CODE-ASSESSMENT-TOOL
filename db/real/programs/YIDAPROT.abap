REPORT YIDACHCK.
* Macros general
INCLUDE YIDAMACR.
* Macro build_tab_compare
DEFINE BUILD_TAB_COMPARE.
TABLES: &1.
DATA    TAB_&1       LIKE &1    OCCURS 0 WITH HEADER LINE.
DATA    TAB_&1_PREV  LIKE &1    OCCURS 0 WITH HEADER LINE.
DATA    TAB_&1_DFIES LIKE DFIES OCCURS 0 WITH HEADER LINE.
DATA    KEYLEN_&1 LIKE SY-FLENG.
KEYSAF_PRE-TABNAME = '&1'.
KEYSAF_ACT-TABNAME  = '&1'.
IMPORT TAB_&1 FROM DATABASE YIT_SAFE(01) ID KEYSAF_PRE.
TAB_&1_PREV[] = TAB_&1[].
REFRESH TAB_&1.
IMPORT TAB_&1 FROM DATABASE YIT_SAFE(01) ID KEYSAF_ACT.
DFIES-TABNAME = '&1'.
CALL FUNCTION 'GET_FIELDTAB'
      EXPORTING
        TABNAME  = DFIES-TABNAME
      TABLES
        FIELDTAB = TAB_&1_DFIES.
LOOP AT TAB_&1_DFIES WHERE NOT KEYFLAG IS INITIAL.
  ADD TAB_&1_DFIES-LENG TO KEYLEN_&1.
ENDLOOP.
END-OF-DEFINITION.
* Macro define_tab_protocol
DEFINE DEFINE_TAB_PROTOCOL.
DATA    BEGIN OF TAB_PROTOCOL.
          INCLUDE STRUCTURE YIS_KEY&1.
DATA:     LINE      TYPE I,
          TEXT(128) TYPE C,
        END   OF TAB_PROTOCOL.
END-OF-DEFINITION.
* database
TABLES: YIT_DATYP,
        YIT_PROT,
        YIT_SAFE.
* data
TABLES: DFIES,
        YIS_KEYPROT.
DATA:   KEYSAF_PRE LIKE YIS_KEYSAF,
        KEYSAF_ACT LIKE YIS_KEYSAF.
DATA:   BEGIN OF TAB_DATYP OCCURS 0,
          DATYP LIKE YIT_DATYP-DATYP,
        END   OF  TAB_DATYP.
DATA:   BEGIN OF TAB_DATUM OCCURS 0,
          DATUM LIKE YIT_SAFE-DATUM,
        END   OF  TAB_DATUM.

DATA: BEGIN OF NAME_IMPORT_FORM,
          IMPOR(7) VALUE 'IMPORT_',
          DATYP LIKE YIT_DATYP-DATYP,
      END   OF NAME_IMPORT_FORM.

* letzte 2 Datuemer raussuchen
SELECT  DATUM COUNT( * ) FROM YIT_SAFE INTO (TAB_DATUM-DATUM, SY-TFILL)
WHERE RELID <> SPACE
GROUP BY DATUM
ORDER BY DATUM.
  APPEND TAB_DATUM.
ENDSELECT.
DESCRIBE TABLE TAB_DATUM LINES SY-TFILL.
*check  sy-tfill > 1.
WHILE SY-TFILL > 2.
  DELETE TAB_DATUM INDEX 1.
  DESCRIBE TABLE TAB_DATUM LINES SY-TFILL.
ENDWHILE.
READ TABLE TAB_DATUM INDEX 1 INTO KEYSAF_PRE-DATUM. "previous data vers
YIS_KEYPROT-DAT_PRE = KEYSAF_PRE-DATUM.
READ TABLE TAB_DATUM INDEX 2 INTO KEYSAF_ACT-DATUM. "actual data version
YIS_KEYPROT-DAT_ACT = KEYSAF_ACT-DATUM.
*
SELECT * FROM YIT_DATYP INTO CORRESPONDING FIELDS OF TABLE TAB_DATYP
WHERE DATYP <> SPACE.
LOOP AT TAB_DATYP INTO NAME_IMPORT_FORM-DATYP.
  PERFORM (NAME_IMPORT_FORM) IN PROGRAM YIDAPROT.
ENDLOOP.

* import_.... ---------------------------------------------------------

*---------------------------------------------------------------------*
* form import_BOM                                                     *
*---------------------------------------------------------------------*
FORM IMPORT_BOM.
* protocol table
DEFINE_TAB_PROTOCOL BOM.
* read original data of date previous and date actual from yit_safe
BUILD_TAB_COMPARE MAST.
BUILD_TAB_COMPARE STZU.
BUILD_TAB_COMPARE CLRK.
BUILD_TAB_COMPARE STPO.
BUILD_TAB_COMPARE STAS.
* read admin tab
BUILD_TAB_KEY BOM.
*
DATA: INDX_STZU LIKE SY-TABIX, INDX_STZU_PREV LIKE SY-TABIX.
FIELD-SYMBOLS: <FS>.
 ASSIGN TAB_STZU+0(KEYLEN_STZU) TO <FS>.
LOOP AT TAB_STZU.
  INDX_STZU = SY-TABIX.
  READ TABLE TAB_STZU_PREV WITH KEY <FS>.
  CHECK SY-SUBRC IS INITIAL.
  INDX_STZU_PREV = SY-TABIX.
  CHECK TAB_STZU = TAB_STZU_PREV.
  DELETE TAB_STZU INDEX INDX_STZU.
  DELETE TAB_STZU_PREV INDEX INDX_STZU_PREV.
ENDLOOP.


BREAK-POINT.
ENDFORM.

*---------------------------------------------------------------------*
* form import_CAT                                                     *
*---------------------------------------------------------------------*
form import_cat.
ENDFORM.

*---------------------------------------------------------------------*
* form import_COS                                                     *
*---------------------------------------------------------------------*
form import_cos.
ENDFORM.

*---------------------------------------------------------------------*
* form import_EQU                                                     *
*---------------------------------------------------------------------*
form import_equ.
ENDFORM.

*---------------------------------------------------------------------*
* form import_MAT                                                     *
*---------------------------------------------------------------------*
form import_mat.
ENDFORM.

*---------------------------------------------------------------------*
* form import_MPL                                                     *
*---------------------------------------------------------------------*
form import_mpl.
ENDFORM.

*---------------------------------------------------------------------*
* form import_OBJ                                                     *
*---------------------------------------------------------------------*
form import_obj.
ENDFORM.

*---------------------------------------------------------------------*
* form import_PER                                                     *
*---------------------------------------------------------------------*
form import_per.
ENDFORM.

*---------------------------------------------------------------------*
* form import_ROU                                                     *
*---------------------------------------------------------------------*
form import_rou.
ENDFORM.

*---------------------------------------------------------------------*
* form import_STN                                                     *
*---------------------------------------------------------------------*
form import_stn.
ENDFORM.

*---------------------------------------------------------------------*
* form import_STP                                                     *
*---------------------------------------------------------------------*
form import_stp.
ENDFORM.

*---------------------------------------------------------------------*
* form import_TPL                                                     *
*---------------------------------------------------------------------*
form import_tpl.
ENDFORM.

*---------------------------------------------------------------------*
* form import_WOR                                                     *
*---------------------------------------------------------------------*
form import_wor.
ENDFORM.
