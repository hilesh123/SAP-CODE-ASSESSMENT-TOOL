REPORT YIDASAFE.
* Macros general
INCLUDE YIDAMACR.
* Macros yidasafe only
DEFINE DEFINE_INTERNAL_TAB.
TABLES: &1.
DATA    TAB_&1 LIKE &1 OCCURS 0 WITH HEADER LINE.
IF NOT TAB_KEY[] IS INITIAL.
END-OF-DEFINITION.
DEFINE STORE_DATA_INTO_SAFE.
ENDIF.
YIS_KEYSAF-DATUM   = SY-DATUM.
YIS_KEYSAF-TABNAME = '&1'.
EXPORT TAB_&1 TO DATABASE YIT_SAFE(01) ID YIS_KEYSAF.
END-OF-DEFINITION.
*
TABLES: YIT_DATYP,
        YIT_SAFE.
TABLES: YIS_KEYSAF.
DATA:   BEGIN OF TAB_DATYP OCCURS 0,
          DATYP LIKE YIT_DATYP-DATYP,
        END   OF  TAB_DATYP.
DATA: BEGIN OF NAME_EXPORT_FORM,
          EXPOR(7) VALUE 'EXPORT_',
          DATYP LIKE YIT_DATYP-DATYP,
      END   OF NAME_EXPORT_FORM.
SELECT * FROM YIT_DATYP INTO CORRESPONDING FIELDS OF TABLE TAB_DATYP
WHERE DATYP <> SPACE.
LOOP AT TAB_DATYP INTO NAME_EXPORT_FORM-DATYP.
  PERFORM (NAME_EXPORT_FORM) IN PROGRAM YIDASAFE.
ENDLOOP.

* export_.... ---------------------------------------------------------

*---------------------------------------------------------------------*
* form export_BOM                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_BOM.
  BUILD_TAB_KEY BOM.
* mast:   matnr -> stlnr
  DEFINE_INTERNAL_TAB MAST.
  SELECT * FROM MAST  CLIENT SPECIFIED INTO TABLE TAB_MAST
  FOR ALL ENTRIES IN TAB_KEY
  WHERE MANDT = TAB_KEY-KEY_EXT1
  AND   WERKS = TAB_KEY-KEY_EXT2
  AND   MATNR = TAB_KEY-KEY_EXT3.
  STORE_DATA_INTO_SAFE MAST.
* stzu
  DEFINE_INTERNAL_TAB STZU.
  SELECT * FROM STZU  CLIENT SPECIFIED INTO TABLE TAB_STZU
  FOR ALL ENTRIES IN TAB_MAST
  WHERE MANDT = TAB_MAST-MANDT
  AND   STLNR = TAB_MAST-STLNR.
  STORE_DATA_INTO_SAFE STZU.
* clrk
  DEFINE_INTERNAL_TAB CLRK.
  SELECT * FROM CLRK  CLIENT SPECIFIED INTO TABLE TAB_CLRK
  FOR ALL ENTRIES IN TAB_MAST
  WHERE MANDT = TAB_MAST-MANDT
  AND   STLNR = TAB_MAST-STLNR.
  STORE_DATA_INTO_SAFE CLRK.
* stpo
  DEFINE_INTERNAL_TAB STPO.
  SELECT * FROM STPO  CLIENT SPECIFIED INTO TABLE TAB_STPO
  FOR ALL ENTRIES IN TAB_MAST
  WHERE MANDT = TAB_MAST-MANDT
  AND   STLNR = TAB_MAST-STLNR.
  STORE_DATA_INTO_SAFE STPO.
* stas
  DEFINE_INTERNAL_TAB STAS.
  SELECT * FROM STAS  CLIENT SPECIFIED INTO TABLE TAB_STAS
  FOR ALL ENTRIES IN TAB_MAST
  WHERE MANDT = TAB_MAST-MANDT
  AND   STLNR = TAB_MAST-STLNR.
  STORE_DATA_INTO_SAFE STAS.
ENDFORM.

*---------------------------------------------------------------------*
* form export_CAT                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_CAT.
  BUILD_TAB_KEY CAT.
* cata
  DEFINE_INTERNAL_TAB CATA.
  SELECT * FROM CATA  INTO TABLE TAB_CATA
  FOR ALL ENTRIES IN TAB_KEY
  WHERE ABLNR = TAB_KEY-KEY_EXT2.
  STORE_DATA_INTO_SAFE CATA.
* catg
  DEFINE_INTERNAL_TAB CATG.
  SELECT * FROM CATG  INTO TABLE TAB_CATG
  FOR ALL ENTRIES IN TAB_KEY
  WHERE ABLNR = TAB_KEY-KEY_EXT2.
  STORE_DATA_INTO_SAFE CATG.
* catp
  DEFINE_INTERNAL_TAB CATP.
  SELECT * FROM CATP  INTO TABLE TAB_CATP
  FOR ALL ENTRIES IN TAB_KEY
  WHERE ABLNR = TAB_KEY-KEY_EXT2.
  STORE_DATA_INTO_SAFE CATP.
* catf
  DEFINE_INTERNAL_TAB CATF.
  SELECT * FROM CATF  INTO TABLE TAB_CATF
  FOR ALL ENTRIES IN TAB_KEY
  WHERE ABLNR = TAB_KEY-KEY_EXT2.
  STORE_DATA_INTO_SAFE CATF.
ENDFORM.

*---------------------------------------------------------------------*
* form export_COS                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_COS.
ENDFORM.

*---------------------------------------------------------------------*
* form export_EQU                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_EQU.
ENDFORM.

*---------------------------------------------------------------------*
* form export_MAT                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_MAT.
  BUILD_TAB_KEY MAT.
* mara
  DEFINE_INTERNAL_TAB MARA.
  SELECT * FROM MARA  CLIENT SPECIFIED INTO TABLE TAB_MARA
  FOR ALL ENTRIES IN TAB_KEY
  WHERE MANDT = TAB_KEY-KEY_EXT1
  AND   MATNR = TAB_KEY-KEY_EXT2.
  STORE_DATA_INTO_SAFE MARA.
* marc
  DEFINE_INTERNAL_TAB MARC.
  SELECT * FROM MARC  CLIENT SPECIFIED INTO TABLE TAB_MARC
  FOR ALL ENTRIES IN TAB_KEY
  WHERE MANDT = TAB_KEY-KEY_EXT1
  AND   MATNR = TAB_KEY-KEY_EXT2.
  STORE_DATA_INTO_SAFE MARC.
* makt
  DEFINE_INTERNAL_TAB MAKT.
  SELECT * FROM MAKT  CLIENT SPECIFIED INTO TABLE TAB_MAKT
  FOR ALL ENTRIES IN TAB_KEY
  WHERE MANDT = TAB_KEY-KEY_EXT1
  AND   MATNR = TAB_KEY-KEY_EXT2.
  STORE_DATA_INTO_SAFE MAKT.
ENDFORM.

*---------------------------------------------------------------------*
* form export_MPL                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_MPL.
ENDFORM.

*---------------------------------------------------------------------*
* form export_OBJ                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_OBJ.
ENDFORM.

*---------------------------------------------------------------------*
* form export_PER                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_PER.
ENDFORM.

*---------------------------------------------------------------------*
* form export_ROU                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_ROU.
ENDFORM.

*---------------------------------------------------------------------*
* form export_STN                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_STN.
ENDFORM.

*---------------------------------------------------------------------*
* form export_STP                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_STP.
ENDFORM.

*---------------------------------------------------------------------*
* form export_TPL                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_TPL.
ENDFORM.

*---------------------------------------------------------------------*
* form export_WOR                                                     *
*---------------------------------------------------------------------*
FORM EXPORT_WOR.
ENDFORM.
