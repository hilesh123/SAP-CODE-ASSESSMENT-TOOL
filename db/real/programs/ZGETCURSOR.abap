REPORT ZGETCURSOR.

data v3(10) type c.
data v1 type vbak-vbeln.
select-options s_vbeln for v1.
DATA V2(15) TYPE C.
types: begin of ty_vbak,
       vbeln type vbak-vbeln,
       audat type vbak-audat,
       kunnr type vbak-kunnr,
       end of ty_vbak.
data: wa_vbak type ty_vbak,
      it_vbak type table of ty_vbak.

types: begin of ty_vbap,
       vbeln type vbap-vbeln,
       posnr type vbap-posnr,
       kwmeng type vbap-kwmeng,
       meins type vbap-meins,
       netwr type vbap-netwr,
       end of ty_vbap.

data: wa_vbap type ty_vbap,
      it_vbap type table of ty_vbap.

types: begin of ty_kna1,
       kunnr type kna1-kunnr,
       name1 type kna1-name1,
       ort01 type kna1-ort01,
       end of ty_kna1.

data: wa_kna1 type ty_kna1,
      it_kna1 type table of ty_kna1.

select vbeln audat kunnr from vbak into table it_vbak where vbeln in
s_vbeln.
loop at it_vbak into wa_vbak.
  write:/ wa_vbak-vbeln, wa_vbak-audat, wa_vbak-kunnr.
endloop.

at line-selection.
  if sy-lsind = '1'.
    get cursor field v2 value v3.
    IF V2 = 'WA_VBAK-VBELN'.
CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
  EXPORTING
    INPUT         = v3
 IMPORTING
   OUTPUT        = v3.
 SELECT VBELN POSNR KWMENG MEINS NETWR FROM VBAP INTO TABLE
IT_VBAP WHERE VBELN = V3.
      LOOP AT IT_VBAP INTO WA_VBAP.
        WRITE:/ WA_VBAP-VBELN, WA_VBAP-POSNR, WA_VBAP-MEINS, WA_VBAP-KWMENG, WA_VBAP-NETWR.

      ENDLOOP.
    ELSEIF V2 = 'WA_VBAK-KUNNR'.
   CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
     EXPORTING
       INPUT         = v3
    IMPORTING
      OUTPUT        = v3.
 SELECT KUNNR NAME1 ORT01 FROM KNA1 INTO TABLE IT_KNA1 WHERE KUNNR
= V3.
      LOOP AT IT_KNA1 INTO WA_KNA1.
        WRITE:/ WA_KNA1-KUNNR, WA_KNA1-NAME1, WA_KNA1-ORT01.
      ENDLOOP.
    ENDIF.
  ENDIF.
             .

          .
