*&---------------------------------------------------------------------*
*& Report  ZBOM_01
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZBOM_01 MESSAGE-ID 29 LINE-SIZE 226 NO STANDARD PAGE HEADING.

*REPORT YCFMPE0013 MESSAGE-ID 29 LINE-SIZE 226 NO STANDARD PAGE HEADING.
*----------------------------------------------------------------------*
*  SYSTEM        : Production Planning                                 *
*  SUB SYSTEM    : BOM                                                 *
*  DESCRIPTION   : BOM EXPLOSION FOR ASSY & Material for SDLG          *
*  PROGRAM       : YCFMPE0013                                          *
*  Author        :                                        *
*  Create        :                                        *
*&---------------------------------------------------------------------*
* Copy from YCFM015

*----------------------------------------------------------------------*
*        Internal Table                    ZM006V,                            *
*----------------------------------------------------------------------*
TABLES: MBEW,MARC,STPU,EINA,EINE,LFA1,EORD,MARA,T001,T001W,
        MAST.
TABLES : STKO, STPO,STAS,MAKT,CRHD, CRCO,   CSSL.

TYPE-POOLS:SLIS.

*-- ALV
DATA:
GS_FCATLAYO TYPE SLIS_LAYOUT_ALV,
GS_FIELDCAT TYPE SLIS_FIELDCAT_ALV,
GT_FIELDCAT TYPE SLIS_T_FIELDCAT_ALV,
GT_SORT     TYPE  SLIS_T_SORTINFO_ALV,
GT_HEADER   TYPE  SLIS_T_LISTHEADER,
ALV_EVENT   TYPE SLIS_T_EVENT,
G_REPID     TYPE SY-REPID VALUE SY-REPID.

DATA: BEGIN OF SELPOOL.
        INCLUDE STRUCTURE CSTMAT.
DATA: END OF SELPOOL.

DATA: BEGIN OF STB OCCURS 1000.
        INCLUDE STRUCTURE STPOX.
DATA: END OF STB.

DATA: BEGIN OF MATCAT OCCURS 100.
        INCLUDE STRUCTURE CSCMAT.
DATA: END OF MATCAT.

DATA: BEGIN OF MAT01 OCCURS 0,
      MATNR LIKE MAST-MATNR,
      WERKS LIKE MAST-WERKS,
      STLAL LIKE MAST-STLAL,
      MEINS LIKE MARA-MEINS,
      END OF MAT01.

DATA: BEGIN OF INT01 OCCURS 1000,
      STLTY LIKE STB-STLTY,            "BOM Category
      STLAL LIKE MAST-STLAL,
      STLNR LIKE STB-STLNR,            "BOM no.
      STLKN LIKE STB-STLKN,            "BOM item no.
      STPOZ LIKE STB-STPOZ,            "BOM item counter
      STUFE LIKE STB-STUFE,            "Level
      POSNR LIKE STB-POSNR,            "Item
      SORTF LIKE STB-SORTF,            "Sort string (function gorup)
      MATNR LIKE MARA-MATNR,"STB-MATNR,            ""PARENT NO
      IDNRK LIKE STB-IDNRK,            "ITEM
      OJTXP LIKE STB-OJTXP,            "ITEM NAME
      DISPO LIKE MARC-DISPO,           "MRP controller
      MNGKO LIKE STB-MNGKO,            "QTY
      LABST LIKE MARD-LABST,           "ORIGINAL STOCK
      OLABST LIKE MARD-LABST,          "OTHER PLANT STOCK
      MEINS LIKE STB-MEINS,            "UOM
      AENNR LIKE STB-AENNR,            "ECN NO
      DISGR LIKE MARC-DISGR,           "MRP GROUP
      BESKZ LIKE MARC-BESKZ,           "Procurement type
      SOBSL LIKE STB-SOBSL,            "Special procurement type
      EKGRP LIKE MARC-EKGRP,           "Purchasing gorup
      DISLS LIKE MARC-DISLS,           "Lot size key
      MTVFP LIKE MARC-MTVFP,           "Availability check
      SANKA LIKE STB-SANKA,            "Cost relevancy
      EBORT LIKE STPU-EBORT,           "Tact no. (sub-item installation)
      LIFNR LIKE EORD-LIFNR,           "Vendor code
      NAME1 LIKE LFA1-NAME1,           "Vendor name
      TELF1 LIKE LFA1-TELF1,           "Telephone
      J_1KFREPRE LIKE LFA1-J_1KFREPRE, "Name
*      WAERS LIKE ZM006V-WAERS,         "Currency
*      NETPR LIKE ZM006V-NETPR,         "Net price
      STPRS LIKE MBEW-STPRS,           "Standard price
      WAERSS LIKE T001-WAERS,          "Currency
      DATUV LIKE STB-DATUV,            "Valid from
      NTGEW LIKE MARA-NTGEW,           "NET WEIGHT
      GEWEI LIKE MARA-GEWEI,           "UNIT
      NO    LIKE SY-TABIX,
      MARK,
      END OF INT01.
*---------------------------------------------------------------------*
*        Constant                                                     *
*---------------------------------------------------------------------*
DATA: N_PRICE     TYPE P DECIMALS 2,
      P_STPRS     TYPE P,
      NS          TYPE I,
      RS          TYPE I,
      LABST       LIKE MARD-LABST,
      IDX         LIKE SY-TABIX.

DATA: S_BASE TYPE I,
      PARENT-MATNR LIKE MAST-MATNR,
      CHILD-MATNR LIKE STPO-IDNRK,
      CHILD-WERKS LIKE MAST-WERKS,
      CHILD-STLAL LIKE MAST-STLAL,
      W_MAKTX LIKE MAKT-MAKTX,
      W_STD TYPE P DECIMALS 5,
      W_MAV TYPE P DECIMALS 5,
      W_MENGE TYPE P DECIMALS 3,
      W_LEVEL TYPE I,
      W_DOT(1),
      W_LVL(12),
      W_LVL1(12),
      W_LVL2(2),
      W_COL TYPE I,
      W_LFLAG,
      W_TTL LIKE MARD-LABST,
      WCNT TYPE I.

DATA: BEGIN OF ITAB OCCURS 100,
        CNT TYPE I,
        LEVEL TYPE I,
        LVL1 LIKE W_LVL1,
        WERKS LIKE MAST-WERKS,
        POSNR LIKE STPO-POSNR,
        IDNRK LIKE STPO-IDNRK,
        MENGE TYPE P DECIMALS 5,                              " req qty
        MEINS LIKE STPO-MEINS,
      END OF ITAB.

DATA: BEGIN OF ITAB1 OCCURS 100,
        WERKS LIKE MAST-WERKS,
        IDNRK LIKE STPO-IDNRK,
        UCOST TYPE P DECIMALS 5,
      END OF ITAB1.

DATA: BEGIN OF ITAB2 OCCURS 100,
        CNT   TYPE I,
        SUBCNT TYPE I,
        LEVEL TYPE I,
        LVL1  LIKE W_LVL1,
      STLTY LIKE STB-STLTY,            "BOM Category
      STLAL LIKE MAST-STLAL,
      STLNR LIKE STB-STLNR,            "BOM no.
      STLKN LIKE STB-STLKN,            "BOM item no.
      STPOZ LIKE STB-STPOZ,            "BOM item counter
      STUFE LIKE STB-STUFE,            "Level
      POSNR LIKE STB-POSNR,            "Item
      SORTF LIKE STB-SORTF,            "Sort string (function gorup)
      MATNR LIKE MARA-MATNR, "STB-MATNR,            ""PARENT NO
      IDNRK LIKE STB-IDNRK,            "ITEM
      OJTXP LIKE STB-OJTXP,            "ITEM NAME
      DISPO LIKE MARC-DISPO,           "MRP controller
      MNGKO LIKE STB-MNGKO,            "QTY
      LABST LIKE MARD-LABST,           "ORIGINAL STOCK
      OLABST LIKE MARD-LABST,          "OTHER PLANT STOCK
      MEINS LIKE STB-MEINS,            "UOM
      AENNR LIKE STB-AENNR,            "ECN NO
      DISGR LIKE MARC-DISGR,           "MRP GROUP
      BESKZ LIKE MARC-BESKZ,           "Procurement type
      SOBSL LIKE STB-SOBSL,            "Special procurement type
      EKGRP LIKE MARC-EKGRP,           "Purchasing gorup
      DISLS LIKE MARC-DISLS,           "Lot size key
      MTVFP LIKE MARC-MTVFP,           "Availability check
      SANKA LIKE STB-SANKA,            "Cost relevancy
      EBORT LIKE STPU-EBORT,           "Tact no. (sub-item installation)
      LIFNR LIKE EORD-LIFNR,           "Vendor code
      NAME1 LIKE LFA1-NAME1,           "Vendor name
      TELF1 LIKE LFA1-TELF1,           "Telephone
      J_1KFREPRE LIKE LFA1-J_1KFREPRE, "Name
*      WAERS LIKE ZM006V-WAERS,         "Currency
*      NETPR LIKE ZM006V-NETPR,         "Net price
      STPRS LIKE MBEW-STPRS,           "Standard price
      WAERSS LIKE T001-WAERS,          "Currency
      DATUV LIKE STB-DATUV,            "Valid from
      NTGEW LIKE MARA-NTGEW,           "NET WEIGHT
      GEWEI LIKE MARA-GEWEI,           "UNIT
      NO    LIKE SY-TABIX,
      END OF ITAB2.

*---------------------------------------------------------------------*
*        Selection parameter                                          *
*---------------------------------------------------------------------*
SELECTION-SCREEN SKIP 1.
SELECTION-SCREEN BEGIN OF BLOCK BLK1 WITH FRAME TITLE TEXT-030.
SELECT-OPTIONS:
   PM_MTNRV FOR MARA-MATNR NO INTERVALS MEMORY ID MAT.
PARAMETERS:
   PM_WERKS LIKE MARC-WERKS OBLIGATORY MEMORY ID WRK,
   PM_BESKZ LIKE MARC-BESKZ DEFAULT '*'.
SELECTION-SCREEN END OF BLOCK BLK1.

SELECTION-SCREEN BEGIN OF BLOCK BLK2 WITH FRAME TITLE TEXT-031.
PARAMETERS:
   PM_STLAL LIKE MAST-STLAL DEFAULT '01',
   PM_CAPID LIKE TC04-CAPID DEFAULT 'PP01',
   PM_DATUV LIKE STKO-DATUV DEFAULT SY-DATUM,
   PM_EMENG LIKE STKO-BMENG DEFAULT 1,
   PM_STLAN LIKE STZU-STLAN DEFAULT 1.
SELECTION-SCREEN END OF BLOCK BLK2.

SELECTION-SCREEN BEGIN OF BLOCK BLK3 WITH FRAME TITLE TEXT-038.
PARAMETERS:
   OWERKS LIKE MARD-WERKS.
SELECTION-SCREEN END OF BLOCK BLK3.




AT SELECTION-SCREEN  ON PM_WERKS.
  AUTHORITY-CHECK OBJECT 'ZPLANT'
                ID 'WERKS' FIELD PM_WERKS.
  IF SY-SUBRC <> 0.
    MESSAGE E299(ZP01)
           WITH 'No authorization with plant' PM_WERKS.
  ENDIF.


*----------------------------------------------------------------------*
START-OF-SELECTION.
  SET PF-STATUS '011'.
  SET TITLEBAR '011'.

*----------------------------------------------------------------------*
TOP-OF-PAGE.
  PERFORM TOP_LIST.
*----------------------------------------------------------------------*
END-OF-SELECTION.
  PERFORM BOM_EXPLOSION.
  PERFORM MAIN.
*  PERFORM list.
  PERFORM DISPLAY_LIST.

*&---------------------------------------------------------------------*
*&      Form  TOP_LIST
*&---------------------------------------------------------------------*
FORM TOP_LIST.
  FORMAT INTENSIFIED ON.
  WRITE: /1        TEXT-001,             "MATERIAL NO
          17       PM_MTNRV-LOW,
         /1        TEXT-002,             "DESCRIPTION
          17       SELPOOL-MAKTX,
         /1        TEXT-039,             "ORIGINAL PLANT
          17       PM_WERKS,
         /1        TEXT-040,             "OTHER PLANT
          17       OWERKS.

  FORMAT COLOR COL_HEADING.
  WRITE: /1(226)    SY-ULINE,
         /1         SY-VLINE,
          2(6)      TEXT-006,             "No.
          8         SY-VLINE,
          9(3)      TEXT-007,             "Level
          12        SY-VLINE,
          13(4)     TEXT-008,             "Item
          17        SY-VLINE,
          18(10)    TEXT-009,             "F/G (sort string)
          28        SY-VLINE,
          29(14)    TEXT-024,             "PARENT NO
          43        SY-VLINE,
          44(14)    TEXT-010,             "Component no
          58        SY-VLINE,
          59(30)    TEXT-011,             "Description
          89        SY-VLINE,
          90(4)     TEXT-032,             "MRP controller
          94        SY-VLINE,
          95(5)     TEXT-035,             "MRP GROUP
          100       SY-VLINE,
          101(9)    TEXT-012,             "Qty
          110       SY-VLINE,
          111(12)   TEXT-037,             "Original Stock
          123       SY-VLINE,
          124(12)   TEXT-036,             "Other plant stock
          136       SY-VLINE,
          137(2)    TEXT-013,             "Unit
          139       SY-VLINE,
          140(12)   TEXT-014,             "ECN no.
          152       SY-VLINE,
          153(1)    TEXT-015,             "Procurement type
          154       SY-VLINE,
          155(2)    TEXT-016,             "Special procurement type
          157       SY-VLINE,
          158(3)    TEXT-017,             "Purchasing group
          161       SY-VLINE,
          162(3)    TEXT-018,             "Lot size key
          165       SY-VLINE,
          166(3)    TEXT-023,             "Availability check
          169       SY-VLINE,
          170(2)    TEXT-019,             "Cost relevancy
          172       SY-VLINE,
          173(12)   TEXT-020,             "Tact no.
          185       SY-VLINE,
          186(10)   TEXT-025,             "Vendor code
          196       SY-VLINE,
          197(24)   TEXT-026,             "Vendor name
          221       SY-VLINE,
          222(4)    TEXT-042,             "ALTERNATIVE
          226       SY-VLINE,

        /1(226)  SY-ULINE.
ENDFORM.                    " TOP_LIST
*&---------------------------------------------------------------------*
*&      Form  MAIN
*&---------------------------------------------------------------------*
FORM MAIN.
  LOOP AT INT01.
*DETAIL INFO start.
*  PERFORM WEIGHT_SELECT.
    PERFORM SUB_ITEM.
    PERFORM MARC_BASIC.
    PERFORM MARD_STOCK.
*  PERFORM MBEW_COST.
    IF INT01-BESKZ <> 'E'.
      PERFORM NET_COSTING.
*   PERFORM VENDOR_INFORMATION.
      PERFORM VENDOR_DETAIL_INFORMATION.
    ENDIF.
*DETAIL INFO end
  ENDLOOP.

  IF PM_BESKZ <> '*'.
*Procurement type Check!
    PERFORM PROCUREMENT_CHECK.
  ENDIF.

  IF OWERKS <> ''.
*Other plant stock select
    PERFORM OTHER_PLANT_STOCK.
  ENDIF.

ENDFORM.                    " MAIN

*&---------------------------------------------------------------------*
*&      Form  SUB_ITEM
*&---------------------------------------------------------------------*
FORM SUB_ITEM.
  SELECT  SINGLE EBORT INTO STPU-EBORT FROM STPU
         WHERE  STLTY       = INT01-STLTY
         AND    STLNR       = INT01-STLNR
         AND    STLKN       = INT01-STLKN
         AND    STPOZ       = INT01-STPOZ
         AND    UPOSZ       = '0001' .
  IF SY-SUBRC = 0.
    INT01-EBORT = STPU-EBORT.
    MODIFY INT01.
  ENDIF.
ENDFORM.                    " SUB_ITEM
*&---------------------------------------------------------------------*
*&      Form  MARC_BASIC
*&---------------------------------------------------------------------*
FORM MARC_BASIC.
  SELECT  SINGLE DISGR BESKZ EKGRP DISLS MTVFP DISPO
          INTO (MARC-DISGR, MARC-BESKZ, MARC-EKGRP, MARC-DISLS,
                MARC-MTVFP, MARC-DISPO)
          FROM MARC
          WHERE  MATNR       = INT01-IDNRK
          AND    WERKS       = PM_WERKS .
  IF SY-SUBRC = 0.
    INT01-DISGR = MARC-DISGR.
    INT01-BESKZ = MARC-BESKZ.
    INT01-EKGRP = MARC-EKGRP.
    INT01-DISLS = MARC-DISLS.
    INT01-MTVFP = MARC-MTVFP.
    INT01-DISPO = MARC-DISPO.
    MODIFY INT01.
  ENDIF.
ENDFORM.                    " MARC_BASIC
*&---------------------------------------------------------------------*
*&      Form  MBEW_COST
*&---------------------------------------------------------------------*
FORM MBEW_COST.
*STANDARD PRICE SELECT
  SELECT  STPRS PEINH INTO (MBEW-STPRS, MBEW-PEINH) FROM MBEW
         WHERE  MATNR       = INT01-IDNRK
           AND  BWKEY       = PM_WERKS.
    IF SY-SUBRC = 0.
      INT01-STPRS = MBEW-STPRS / MBEW-PEINH.
      MODIFY INT01.
    ENDIF.
  ENDSELECT.

*STANDARD PRICE CURRENCY
  SELECT SINGLE LAND1 INTO T001W-LAND1 FROM  T001W
         WHERE  WERKS  = PM_WERKS.
  IF SY-SUBRC = 0.
    SELECT WAERS INTO T001-WAERS FROM  T001
           WHERE  LAND1  = T001W-LAND1
           AND    RCOMP  <> ''.
      IF SY-SUBRC = 0.
        INT01-WAERSS = T001-WAERS.
        MODIFY INT01.
      ENDIF.
    ENDSELECT.
  ENDIF.

ENDFORM.                    " MBEW_COST
*&---------------------------------------------------------------------*
*&      Form  LIST
*&---------------------------------------------------------------------*
FORM LIST.
  FORMAT INTENSIFIED OFF.

  LOOP AT INT01.
    NS = NS + 1.
    RS = NS MOD 2.
    IF RS = 0.
      FORMAT COLOR COL_NORMAL.
    ELSE.
      FORMAT COLOR OFF.
    ENDIF.

    WRITE: /1       SY-VLINE,
            2(6)    INT01-NO,
            8       SY-VLINE,
            9(3)    INT01-STUFE,               "Level
            12      SY-VLINE,
            13(4)   INT01-POSNR ,              "Item
            17      SY-VLINE,
            18(10)  INT01-SORTF ,              "F/G (Sort string)
            28      SY-VLINE,
            29(14)  INT01-MATNR COLOR COL_KEY, "Material no (PARENT)
            43      SY-VLINE,
            44(14)  INT01-IDNRK COLOR COL_KEY. "Component no
    SET LEFT SCROLL-BOUNDARY.
    WRITE:  58      SY-VLINE,
            59(30)  INT01-OJTXP,               "Description
            89      SY-VLINE,
            90(4)   INT01-DISPO,               "MRP controller
            94      SY-VLINE,
            95(5)   INT01-DISGR,                 "MRP GROUP
            100     SY-VLINE,
            101(9)  INT01-MNGKO COLOR COL_TOTAL, "Qty
            110     SY-VLINE,
            111(12) INT01-LABST COLOR COL_GROUP, "ORIGINAL STOCK
            123     SY-VLINE,
            124(12) INT01-OLABST COLOR COL_GROUP,"OTH. PLANT STOCK
            136     SY-VLINE,
            137(2)  INT01-MEINS,               "Unit
            139     SY-VLINE,
            140(12) INT01-AENNR,               "ECN no.
            152     SY-VLINE,
            153(1)  INT01-BESKZ,               "Procurement type
            154     SY-VLINE,
            155(2)  INT01-SOBSL,               "Special procurement type
            157     SY-VLINE,
            158(3)  INT01-EKGRP,               "Purchasing gourp
            161     SY-VLINE,
            162(3)  INT01-DISLS,               "Lot size key
            165     SY-VLINE,
            166(3)  INT01-MTVFP,               "Availabililty check
            169     SY-VLINE,
            170(2)  INT01-SANKA,               "Cost relevancy
            172     SY-VLINE,
            173(12) INT01-EBORT,               "Tact no.
            185     SY-VLINE,
            186(10) INT01-LIFNR,               "Vendor code
            196     SY-VLINE,
            197(24) INT01-NAME1,               "Vendor name
            221     SY-VLINE,
            222(4)  INT01-STLAL,
            226     SY-VLINE.

  ENDLOOP.
  WRITE: /1(226)     SY-ULINE.
ENDFORM.                    " LIST
*&---------------------------------------------------------------------*
*&      Form  PROCUREMENT_CHECK
*&---------------------------------------------------------------------*
FORM PROCUREMENT_CHECK.
  IF PM_BESKZ = 'e' OR  PM_BESKZ = 'E' .
    PERFORM IN_HOUSE.
  ENDIF.
  IF PM_BESKZ = 'f' OR PM_BESKZ = 'F'.
    PERFORM EXTERNAL.
  ENDIF.
  IF PM_BESKZ = 'x' OR PM_BESKZ = 'X'.
    PERFORM  BOTH.
  ENDIF.


ENDFORM.                    " PROCUREMENT_CHECK

*&---------------------------------------------------------------------*
*&      Form  IN_HOUSE
*&---------------------------------------------------------------------*
FORM IN_HOUSE.
  LOOP AT INT01 WHERE BESKZ <> 'E'.
    DELETE INT01.
  ENDLOOP.
ENDFORM.                    " IN_HOUSE

*&---------------------------------------------------------------------*
*&      Form  EXTERNAL
*&---------------------------------------------------------------------*
FORM EXTERNAL.
  LOOP AT INT01 WHERE BESKZ <> 'F'.
    DELETE INT01.
  ENDLOOP.
ENDFORM.                    " EXTERNAL

*&---------------------------------------------------------------------*
*&      Form  BOTH
*&---------------------------------------------------------------------*
FORM BOTH.
  LOOP AT INT01 WHERE BESKZ <> 'X'.
    DELETE INT01.
  ENDLOOP.
ENDFORM.                    " BOTH
*&---------------------------------------------------------------------*
*&      Form  NET_COSTING
*&---------------------------------------------------------------------*
FORM NET_COSTING.
  SELECT LIFNR FLIFN INTO (EORD-LIFNR, EORD-FLIFN) FROM  EORD
         WHERE  MATNR  = INT01-IDNRK
         AND    WERKS  = PM_WERKS
         AND    BDATU  >= PM_DATUV
         AND    LIFNR NOT LIKE 'C%'
         AND    NOTKZ  <> 'X'.
    IF SY-SUBRC = 0.
      IF EORD-FLIFN = 'X'.
        INT01-LIFNR = EORD-LIFNR.
        EXIT.
      ELSE.
        INT01-LIFNR = EORD-LIFNR.
      ENDIF.
    ENDIF.
  ENDSELECT.
  MODIFY INT01.
ENDFORM.                    " NET_COSTING

*&---------------------------------------------------------------------*
*&      Form  VENDOR_INFORMATION
*&---------------------------------------------------------------------*
FORM VENDOR_INFORMATION.

*  SELECT WAERS NETPR  INTO (ZM006V-WAERS, ZM006V-NETPR) FROM ZM006V
*         WHERE  MATNR  = INT01-IDNRK
*         AND    LIFNR  = INT01-LIFNR
*         AND    WERKS  = PM_WERKS.
*    IF SY-SUBRC = 0.
*      INT01-WAERS = ZM006V-WAERS.
*      INT01-NETPR = ZM006V-NETPR.
*      MODIFY INT01.
*    ENDIF.
*  ENDSELECT.
ENDFORM.                    " VENDOR_INFORMATION

*&---------------------------------------------------------------------*
*&      Form  VENDOR_DETAIL_INFORMATION
*&---------------------------------------------------------------------*
FORM VENDOR_DETAIL_INFORMATION.

  SELECT SINGLE NAME1 TELF1 J_1KFREPRE
               INTO (LFA1-NAME1, LFA1-TELF1, LFA1-J_1KFREPRE) FROM  LFA1
         WHERE  LIFNR  = INT01-LIFNR.
  IF SY-SUBRC = 0.
    INT01-NAME1 = LFA1-NAME1.
    INT01-TELF1 = LFA1-TELF1.
    INT01-J_1KFREPRE = LFA1-J_1KFREPRE.
    MODIFY INT01.
  ENDIF.
ENDFORM.                    " VENDOR_DETAIL_INFORMATION
*&---------------------------------------------------------------------*
*&      Form  BOM_EXPLOSION
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BOM_EXPLOSION.
*MATERIAL CHECK

  IF PM_STLAL = ''.
    LOOP AT PM_MTNRV.
      SELECT        * FROM  MAST
          WHERE  MATNR  = PM_MTNRV-LOW
          AND    WERKS  = PM_WERKS.
        IF SY-SUBRC = 0.
          MAT01-MATNR = PM_MTNRV-LOW.
          MAT01-WERKS = PM_WERKS.
          MAT01-STLAL = MAST-STLAL.
          APPEND MAT01.
        ENDIF.
      ENDSELECT.

    ENDLOOP.
  ELSE.
    LOOP AT PM_MTNRV.
      SELECT        * FROM  MAST
          WHERE  MATNR  = PM_MTNRV-LOW
          AND    WERKS  = PM_WERKS
          AND    STLAL  = PM_STLAL.
        IF SY-SUBRC = 0.
          MAT01-MATNR = PM_MTNRV-LOW.
          MAT01-WERKS = PM_WERKS.
          MAT01-STLAL = MAST-STLAL.
          APPEND MAT01.
        ENDIF.
      ENDSELECT.

    ENDLOOP.
  ENDIF.

* 2010.11.12 Add
  SORT MAT01.
  DELETE ADJACENT DUPLICATES FROM MAT01.
*

*2004.05.19 CHANGE
  LOOP AT MAT01.
    SELECT SINGLE MTART INTO MARA-MTART FROM  MARA
           WHERE  MATNR  = MAT01-MATNR.
    IF SY-SUBRC = 0.
      IF MARA-MTART = 'KMAT'.
        PERFORM LOCAL_FUNCTION_EXPLOSION.
      ELSE.
        PERFORM standard_function_explosion.
*        PERFORM BOM_EXPLOSION_ALTERNATIVE USING MAT01.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " BOM_EXPLOSION
*&---------------------------------------------------------------------*
*&      Form  MARD_STOCK
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM MARD_STOCK.
  CLEAR: LABST.
  SELECT SUM( LABST )  INTO LABST  FROM  MARD
         WHERE  MATNR  = INT01-IDNRK
         AND    WERKS  = PM_WERKS.
  IF SY-SUBRC = 0.
    INT01-LABST = LABST.
    MODIFY INT01.
  ENDIF.

ENDFORM.                    " MARD_STOCK
*&---------------------------------------------------------------------*
*&      Form  LOCAL_FUNCTION_EXPLOSION
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM LOCAL_FUNCTION_EXPLOSION.
  DATA: BEGIN OF STB_OLD OCCURS 1000.
          INCLUDE STRUCTURE STPOL.
  DATA: END OF STB_OLD.

  CLEAR: IDX.
  CALL FUNCTION 'Z_CS_BOM_EXPLOSION_MAT'
    EXPORTING
      CAPID                 = PM_CAPID
      DATUV                 = PM_DATUV
      EMENG                 = PM_EMENG
      MTNRV                 = MAT01-MATNR
      MEHRS                 = 'X'
      STLAN                 = PM_STLAN
      STLAL                 = MAT01-STLAL
      WERKS                 = PM_WERKS
    IMPORTING
      TOPMAT                = SELPOOL
    TABLES
      STB                   = STB_OLD
    EXCEPTIONS
      MATERIAL_NOT_FOUND    = 4
      NO_PLANT_DATA         = 8
      NO_BOM_FOUND          = 12
      NO_SUITABLE_BOM_FOUND = 16
      ALT_NOT_FOUND         = 24
      MISSING_AUTHORIZATION = 28.
  IF SY-SUBRC = 0.
    LOOP AT STB_OLD.
      IDX = IDX + 1.
      MOVE-CORRESPONDING STB_OLD TO INT01.
      INT01-NO = IDX.
      APPEND INT01.
    ENDLOOP.
  ELSE.
    EXIT.
  ENDIF.

ENDFORM.                    " LOCAL_FUNCTION_EXPLOSION
*&---------------------------------------------------------------------*
*&      Form  STANDARD_FUNCTION_EXPLOSION
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM STANDARD_FUNCTION_EXPLOSION.
  DATA TM_STB LIKE TABLE OF STB WITH HEADER LINE.
  DATA TM_MATCAT LIKE TABLE OF MATCAT WITH HEADER LINE.
  CLEAR: STB.
  REFRESH: STB,MATCAT.
  CLEAR: IDX.
  CALL FUNCTION 'CS_BOM_EXPL_MAT_V2'
    EXPORTING
      CAPID                 = PM_CAPID
      DATUV                 = PM_DATUV
      EMENG                 = PM_EMENG
      MTNRV                 = MAT01-MATNR
      MEHRS                 = 'X'
      STLAN                 = PM_STLAN
      STLAL                 = MAT01-STLAL
      WERKS                 = PM_WERKS
    IMPORTING
      TOPMAT                = SELPOOL
    TABLES
      STB                   = STB
      MATCAT                = MATCAT
    EXCEPTIONS
      MATERIAL_NOT_FOUND    = 4
      NO_PLANT_DATA         = 8
      NO_BOM_FOUND          = 12
      NO_SUITABLE_BOM_FOUND = 16
      ALT_NOT_FOUND         = 24
      MISSING_AUTHORIZATION = 28.

  IF SY-SUBRC = 0.
    LOOP AT MATCAT WHERE INDEX > 1.
      SELECT  * FROM  MAST
          WHERE  MATNR  = MATCAT-MATNR
          AND    WERKS  = MATCAT-PRWRK
          AND    STLAL  > '01'.
        IF SY-SUBRC = 0.
          REFRESH: TM_STB,TM_MATCAT.
          CALL FUNCTION 'CS_BOM_EXPL_MAT_V2'
            EXPORTING
              CAPID                 = PM_CAPID
              DATUV                 = PM_DATUV
              EMENG                 = PM_EMENG
              MTNRV                 = MATCAT-MATNR
*              MEHRS                 = 'X'
              STLAN                 = PM_STLAN
              STLAL                 = MAST-STLAL
              WERKS                 = MATCAT-PRWRK
            IMPORTING
              TOPMAT                = SELPOOL
            TABLES
              STB                   = TM_STB
              MATCAT                = TM_MATCAT
            EXCEPTIONS
              MATERIAL_NOT_FOUND    = 4
              NO_PLANT_DATA         = 8
              NO_BOM_FOUND          = 12
              NO_SUITABLE_BOM_FOUND = 16
              ALT_NOT_FOUND         = 24
              MISSING_AUTHORIZATION = 28.
          IF SY-SUBRC = 0.
            LOOP AT TM_STB.
              CLEAR STB.
              READ TABLE STB WITH KEY STLAN = TM_STB-STLAN
                                      STLAL = '01'
                                      STLNR = TM_STB-STLNR
                                      TTIDX = MATCAT-INDEX.

              IF SY-SUBRC = 0.
                 TM_STB-STUFE = STB-STUFE.
                 TM_STB-TTIDX = STB-TTIDX.
                 MODIFY TM_STB.
              ENDIF.
            ENDLOOP.
            APPEND LINES OF TM_STB TO STB.
          ENDIF.
        ENDIF.
      ENDSELECT.
    ENDLOOP.

    LOOP AT STB.
      IDX = IDX + 1.
      MOVE-CORRESPONDING STB TO INT01.
      READ TABLE MATCAT WITH KEY INDEX = STB-TTIDX
                        BINARY SEARCH.
      IF SY-SUBRC = 0.
        INT01-MATNR = MATCAT-MATNR.
      ENDIF.
      INT01-NO = IDX.
      APPEND INT01.
    ENDLOOP.

  ELSE.
    EXIT.
  ENDIF.

ENDFORM.                    " STANDARD_FUNCTION_EXPLOSION
*&---------------------------------------------------------------------*
*&      Form  OTHER_PLANT_STOCK
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM OTHER_PLANT_STOCK.

  LOOP AT INT01.
    CLEAR: LABST.
    SELECT SUM( LABST )  INTO LABST  FROM  MARD
           WHERE  MATNR  = INT01-IDNRK
           AND    WERKS  = OWERKS.
    IF SY-SUBRC = 0.
      INT01-OLABST = LABST.
      MODIFY INT01.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " OTHER_PLANT_STOCK
*&---------------------------------------------------------------------*
*&      Form  WEIGHT_SELECT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM WEIGHT_SELECT .

  SELECT SINGLE NTGEW GEWEI INTO (MARA-NTGEW,MARA-GEWEI) FROM  MARA
         WHERE  MATNR  = INT01-IDNRK.
  IF SY-SUBRC = 0.
    INT01-NTGEW = MARA-NTGEW.
    INT01-GEWEI = MARA-GEWEI.
    MODIFY INT01 TRANSPORTING NTGEW GEWEI.
  ENDIF.

ENDFORM.                    " WEIGHT_SELECT
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_LIST
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM DISPLAY_LIST .


  PERFORM BUILD_FIELD_CATALOG.
  PERFORM SET_LAYOUT.
  PERFORM SET_SORT.
  PERFORM SET_COMMENT.
  PERFORM APPEND_ALV_EVENT CHANGING ALV_EVENT.
  PERFORM DISPLAY.
ENDFORM.                    " DISPLAY_LIST
*&---------------------------------------------------------------------*
*&      Form  BUILD_FIELD_CATALOG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BUILD_FIELD_CATALOG .



  CLEAR GT_FIELDCAT[].

*
  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = 'X'.
  GS_FIELDCAT-FIELDNAME = 'NO'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-006.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.


*
  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = 'X'.
  GS_FIELDCAT-FIELDNAME = 'STUFE'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-007.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.


  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = 'X'.
  GS_FIELDCAT-FIELDNAME = 'POSNR'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-008.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.



  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = 'X'.
  GS_FIELDCAT-FIELDNAME = 'SORTF'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-009.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.



  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = 'X'.
  GS_FIELDCAT-FIELDNAME = 'MATNR'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-024.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.


  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = 'X'.
  GS_FIELDCAT-FIELDNAME = 'IDNRK'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-010.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'OJTXP'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-011.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.


  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'DISPO'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-032.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.


  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'DISGR'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-035.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'MNGKO'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-012.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'LABST'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-037.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'OLABST'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-036.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'MEINS'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-013.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'AENNR'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-014.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'BESKZ'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-015.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'SOBSL'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-016.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'EKGRP'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-017.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'DISLS'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-018.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'MTVFP'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-023.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'SANKA'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-019.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'EBORT'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-020.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.

  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'LIFNR'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-025.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.



  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'NAME1'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-026.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.



  CLEAR GS_FIELDCAT.
  GS_FIELDCAT-KEY       = ' '.
  GS_FIELDCAT-FIELDNAME = 'STLAL'.
  GS_FIELDCAT-REPTEXT_DDIC = TEXT-042.   "NO.
  APPEND GS_FIELDCAT TO GT_FIELDCAT.


ENDFORM.                    " BUILD_FIELD_CATALOG
*&---------------------------------------------------------------------*
*&      Form  SET_LAYOUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM SET_LAYOUT .

  GS_FCATLAYO-COLWIDTH_OPTIMIZE = 'X'.
  GS_FCATLAYO-ZEBRA             = 'X'.
  GS_FCATLAYO-BOX_FIELDNAME     = 'MARK'.

ENDFORM.                    " SET_LAYOUT
*&---------------------------------------------------------------------*
*&      Form  SET_SORT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM SET_SORT .

ENDFORM.                    " SET_SORT

*&---------------------------------------------------------------------*
*&      Form  set_comment
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM SET_COMMENT .

  DATA  :  LS_LINE      TYPE   SLIS_LISTHEADER.
  DATA  :  L_LIST(30),
           L_LINE(10),
           L_TEXT20(20),
           G_LINE LIKE SY-TABIX.

  CLEAR:   GT_HEADER, GT_HEADER[],
           LS_LINE.

  CLEAR    LS_LINE.
  LS_LINE-TYP      =    'H'.
  DESCRIBE TABLE INT01 LINES G_LINE.
  L_LINE = G_LINE.
  CONCATENATE SY-TITLE '[ Total' L_LINE 'Lines ]' INTO LS_LINE-INFO
              SEPARATED BY SPACE.
  APPEND   LS_LINE      TO     GT_HEADER.


  CLEAR    LS_LINE.


  LS_LINE-TYP = 'S'.
  CONCATENATE TEXT-001 PM_MTNRV-LOW INTO LS_LINE-INFO  SEPARATED BY SPACE.
  APPEND LS_LINE TO GT_HEADER.
  CLEAR : LS_LINE.


  LS_LINE-TYP = 'S'.
  CONCATENATE TEXT-039 PM_WERKS INTO LS_LINE-INFO  SEPARATED BY SPACE.
  APPEND LS_LINE TO GT_HEADER.
  CLEAR : LS_LINE.



  LS_LINE-TYP = 'S'.
  CONCATENATE TEXT-040 OWERKS INTO LS_LINE-INFO  SEPARATED BY SPACE.
  APPEND LS_LINE TO GT_HEADER.
  CLEAR : LS_LINE.



ENDFORM.                    " SET_COMMENT

*&---------------------------------------------------------------------*
*&      Form  top_of_page
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM TOP_OF_PAGE.

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      IT_LIST_COMMENTARY = GT_HEADER.


ENDFORM.                    " TOP_OF_PAGE

*&---------------------------------------------------------------------*
*&      Form  append_alv_event
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_ALV_EVENT  text
*----------------------------------------------------------------------*
FORM APPEND_ALV_EVENT  CHANGING P_ALV_EVENT  TYPE SLIS_T_EVENT .
*
  DATA LS_EVENTS TYPE SLIS_ALV_EVENT.
*  ls_events-name = 'PF_STATUS_SET'.
*  ls_events-form = 'PF-STATUS'.
*  APPEND ls_events TO p_alv_event.
*
*  ls_events-name = 'USER_COMMAND'.
*  ls_events-form = 'USER_COMMAND'.
*  APPEND ls_events TO p_alv_event.

  LS_EVENTS-NAME = 'TOP_OF_PAGE'.
  LS_EVENTS-FORM = 'TOP_OF_PAGE'.
  APPEND LS_EVENTS TO P_ALV_EVENT.
ENDFORM.                    " APPEND_ALV_EVENT

*&---------------------------------------------------------------------*
*&      Form  display
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM DISPLAY .

  G_REPID = SY-REPID.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      I_CALLBACK_PROGRAM       = G_REPID
      I_CALLBACK_USER_COMMAND  = 'USER_COMMAND'
      IS_LAYOUT                = GS_FCATLAYO
      IT_FIELDCAT              = GT_FIELDCAT[]
      IT_SORT                  = GT_SORT
*      i_grid_title             = lv_grid_ttl
      I_SAVE                   = 'A'              "change layout
      IT_EVENTS                = ALV_EVENT
    TABLES
      T_OUTTAB                 = INT01
    EXCEPTIONS
      PROGRAM_ERROR            = 1
      OTHERS                   = 2.


ENDFORM.                    " DISPLAY

FORM USER_COMMAND USING P_UCOMM    TYPE SY-UCOMM
                        P_SELFIELD TYPE SLIS_SELFIELD.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  BOM_EXPLOSION_ALTERNATIVE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BOM_EXPLOSION_ALTERNATIVE USING LS_MAST LIKE MAT01.
  CLEAR MARA.
  SELECT SINGLE * FROM MARA
                   WHERE MATNR = LS_MAST-MATNR.
  IF SY-SUBRC = 0 AND MARA-LVORM <> 'X'.
    PARENT-MATNR = LS_MAST-MATNR.
    CHILD-MATNR  = LS_MAST-MATNR.
    CHILD-WERKS  = LS_MAST-WERKS.
    CHILD-STLAL  = LS_MAST-STLAL.
    CLEAR ITAB.
    CLEAR ITAB-LEVEL.
    MOVE LS_MAST-WERKS TO ITAB-WERKS.
    MOVE LS_MAST-MATNR TO ITAB-IDNRK.
    MOVE MARA-MEINS TO ITAB-MEINS.
    WCNT = WCNT + 1.
    MOVE WCNT TO ITAB-CNT.
    APPEND ITAB.
    W_LEVEL = 1.
    PERFORM GETCHILD.
  ENDIF.

  SORT ITAB BY LEVEL DESCENDING.
  LOOP AT ITAB.
    CLEAR ITAB2.
    PERFORM GET_BOM.
  ENDLOOP.

ENDFORM.                    " BOM_EXPLOSION_ALTERNATIVE

** get child parts
FORM GETCHILD.
  SELECT * FROM STPO WHERE STLNR = MAST-STLNR
        ORDER BY POSNR.
    SELECT SINGLE * FROM STKO WHERE STLNR = STPO-STLNR
          AND STLAL = MAST-STLAL.
    SELECT SINGLE * FROM STAS WHERE STLNR = STPO-STLNR AND
          STLKN = STPO-STLKN AND
          STLAL = MAST-STLAL.
    IF SY-SUBRC EQ 0.
      CLEAR: W_DOT, W_LVL, W_LVL1.
      PERFORM MOV_DATA.
      CHILD-MATNR = STPO-IDNRK.
      W_LEVEL = W_LEVEL + 1.
      PERFORM SUBCHILD.
      W_LEVEL = W_LEVEL - 1.
    ENDIF.
  ENDSELECT.
ENDFORM.                    "GETCHILD

** get grand children parts
FORM SUBCHILD.
  SELECT SINGLE * FROM MAST WHERE MATNR = CHILD-MATNR
     AND WERKS = CHILD-WERKS.
  IF SY-SUBRC NE 0.
    EXIT.
  ENDIF.
  SELECT * FROM STPO WHERE STLNR = MAST-STLNR
        ORDER BY POSNR.
    SELECT SINGLE * FROM STKO WHERE STLNR = STPO-STLNR AND
      STLAL = MAST-STLAL.
    SELECT SINGLE * FROM STAS WHERE STLNR = STPO-STLNR AND
        STLKN = STPO-STLKN AND
        STLAL = STKO-STLAL.
    IF SY-SUBRC EQ 0.
      W_DOT = '.'.
      PERFORM MOV_DATA.
      CHILD-MATNR = STPO-IDNRK.
      W_LEVEL = W_LEVEL + 1.
      PERFORM SUBCHILD.
      W_LEVEL = W_LEVEL - 1.
      SHIFT W_LVL.
    ENDIF.
  ENDSELECT.
ENDFORM.                    "SUBCHILD

*&---------------------------------------------------------------------*
*&      Form  MOV_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM MOV_DATA.
  W_LVL2 = W_LEVEL.
  CONCATENATE W_DOT W_LVL INTO W_LVL.
  CONCATENATE W_LVL W_LVL2 INTO W_LVL1.
  MOVE W_LVL1 TO ITAB-LVL1.
  MOVE W_LEVEL TO ITAB-LEVEL.
  MOVE MAST-WERKS TO ITAB-WERKS.
  MOVE STPO-POSNR TO ITAB-POSNR.
  MOVE STPO-IDNRK TO ITAB-IDNRK.
  MOVE STPO-MEINS TO ITAB-MEINS.
  ITAB-MENGE = ( STPO-MENGE / STKO-BMENG ).
  WCNT = WCNT + 1.
  ITAB-CNT = WCNT.
  APPEND ITAB.
ENDFORM.                    "MOV_DATA

*&---------------------------------------------------------------------*
*&      Form  GET_BOM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM GET_BOM.
*  CLEAR: WMCOST.
  SELECT SINGLE * FROM MAST WHERE MATNR EQ ITAB-IDNRK AND
           WERKS = ITAB-WERKS.
  IF SY-SUBRC EQ 0.
    SELECT * FROM STPO WHERE STLTY = 'M' AND
           STLNR = MAST-STLNR AND
           DATUV LE SY-DATUM.
      SELECT SINGLE * FROM STKO WHERE STLTY = 'M' AND
              STLNR = STPO-STLNR AND
              STLAL = MAST-STLAL.
      SELECT SINGLE * FROM STAS WHERE STLNR = STPO-STLNR AND
              STLKN = STPO-STLKN AND
              STLAL = STKO-STLAL.
      IF SY-SUBRC EQ 0.
        MOVE-CORRESPONDING ITAB TO ITAB2.
        MOVE-CORRESPONDING STKO TO ITAB2.
        MOVE-CORRESPONDING STAS TO ITAB2.
        MOVE-CORRESPONDING STPO TO ITAB2.
        SELECT SINGLE MAKTX INTO ITAB2-OJTXP
                        FROM MAKT
                       WHERE MATNR = ITAB2-IDNRK
                         AND SPRAS = SY-LANGU.
        APPEND ITAB2.
        CLEAR INT01.
        MOVE-CORRESPONDING ITAB2 TO INT01.
        APPEND INT01.
      ENDIF.
    ENDSELECT.
  ENDIF.
ENDFORM.                    "GET_BOM
