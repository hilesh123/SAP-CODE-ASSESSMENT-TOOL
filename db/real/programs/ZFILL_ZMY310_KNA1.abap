REPORT zfill_zmy310_kna1 .


*&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&*
* This report fills initially table ZMY310_KNA1. It has to be run by the
* instructor before the class MY310 (Drag&Relate) starts.
*&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&*

* Data declaration.
INCLUDE <icon>.
DATA wa       TYPE zmy310_kna1.
DATA ld_kunnr TYPE zmy310_kna1-kunnr.
DATA: itab_src TYPE STANDARD TABLE OF zmy310_kna1.

* Selection Screen
SELECTION-SCREEN: BEGIN OF BLOCK src WITH FRAME TITLE text-001.
PARAMETERS: s_client TYPE sy-mandt DEFAULT '400'.
SELECT-OPTIONS: s_kunnr FOR wa-kunnr DEFAULT '00000001' TO '00010000'.
SELECTION-SCREEN: END OF BLOCK src.

SELECTION-SCREEN: BEGIN OF BLOCK tgt WITH FRAME TITLE text-002.
SELECT-OPTIONS: t_client FOR wa-mandt NO INTERVALS.
SELECTION-SCREEN: END OF BLOCK tgt.

SET TITLEBAR 'TITLE' WITH s_client .

* Read data from KNA1 with specified client
SELECT * FROM kna1 CLIENT SPECIFIED INTO CORRESPONDING FIELDS OF wa
       WHERE mandt = s_client
         AND kunnr IN s_kunnr.

  DO 41 TIMES VARYING ld_kunnr FROM wa-kunnr00 NEXT wa-kunnr01.
    ld_kunnr = wa-kunnr.
  ENDDO.

  APPEND wa TO itab_src.

ENDSELECT.

*  Distribute the data to different clients
LOOP AT t_client.

  LOOP AT itab_src INTO wa.
    wa-mandt = t_client-low.
    MODIFY itab_src INDEX sy-tabix FROM wa TRANSPORTING mandt.
  ENDLOOP.

* Modifying Table ZMY310_KNA1
  MODIFY zmy310_kna1 CLIENT SPECIFIED FROM TABLE itab_src.

  IF sy-subrc < 1.
    WRITE: /
    'Modify database table ZMY310_KNA1 for client:'(003),
                  (6) wa-mandt, icon_green_light AS ICON.
    SKIP.
  ELSE.
    WRITE: /
   'Modify database table ZMY310_KNA1 for client:'(003),
                 (6) wa-mandt, icon_red_light AS ICON.
    SKIP.
  ENDIF.

ENDLOOP.

* Write new data
SELECT * FROM zmy310_kna1 CLIENT SPECIFIED INTO wa.

  ON CHANGE OF wa-mandt.
    ULINE.
  ENDON.

  WRITE: / wa-mandt, wa-kunnr,
                     wa-kunnr00.
ENDSELECT.
