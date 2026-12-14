REPORT ZALL_ENTRIES.


TYPES: BEGIN OF ty_vbak,
         vbeln TYPE vbeln_va,
         erdat TYPE erdat,
         bnddt TYPE bnddt,
         spart TYPE spart,
         vkbur TYPE vkbur,
         auart TYPE auart,
       END OF ty_vbak.

DATA: it_vbak TYPE STANDARD TABLE OF ty_vbak,
      wa_vbak TYPE ty_vbak.

TYPES: BEGIN OF ty_vbap,
         vbeln TYPE vbeln_va,
         posnr TYPE posnr,
         matwa TYPE matwa,
         umziz TYPE umziz,
         abdat TYPE abdat,
       END OF ty_vbap.

DATA: it_vbap TYPE STANDARD TABLE OF ty_vbap,
      wa_vbap TYPE ty_vbap.

TYPES: BEGIN OF ty_final,
         vbeln TYPE vbeln_va,
         erdat TYPE erdat,
         bnddt TYPE bnddt,
         spart TYPE spart,
         vkbur TYPE vkbur,
         auart TYPE auart,
         posnr TYPE posnr,
         matwa TYPE matwa,
         umziz TYPE umziz,
         abdat TYPE abdat,
       END OF ty_final.

DATA: it_final TYPE STANDARD TABLE OF ty_final,
      wa_final TYPE ty_final.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME .
  SELECT-OPTIONS: s_vbeln FOR wa_final-vbeln,
                  s_erdat FOR wa_final-erdat.
SELECTION-SCREEN END OF BLOCK b1.

START-OF-SELECTION.
  PERFORM getdata.
  PERFORM display.

*&---------------------------------------------------------------------*
*& Form GETDATA - FOR ALL ENTRIES - Main Logic
*&---------------------------------------------------------------------*
FORM getdata.

  " STEP 1: 1st Table - VBAK - Sales Order Header
  SELECT vbeln erdat bnddt spart vkbur auart
    FROM vbak
    INTO TABLE it_vbak UP TO 50 ROWS
    WHERE vbeln IN s_vbeln
      AND erdat IN s_erdat.


  " STEP 2: FOR ALL ENTRIES - 2nd Table - VBAP - Sales Order Item
  IF it_vbak IS NOT INITIAL.
    SELECT vbeln posnr matwa umziz abdat
      FROM vbap
      INTO TABLE it_vbap
      FOR ALL ENTRIES IN it_vbak
      WHERE vbeln = it_vbak-vbeln.
  ENDIF.

  " STEP 3: Rendu Tables - Kalupu - Final Table lo - Veyyi
  LOOP AT it_vbap INTO wa_vbap.
    READ TABLE it_vbak INTO wa_vbak
      WITH KEY vbeln = wa_vbap-vbeln.
    IF sy-subrc = 0.
      wa_final-vbeln = wa_vbak-vbeln.
      wa_final-erdat = wa_vbak-erdat.
      wa_final-bnddt = wa_vbak-bnddt.
      wa_final-spart = wa_vbak-spart.
      wa_final-vkbur = wa_vbak-vkbur.
      wa_final-auart = wa_vbak-auart.
      wa_final-posnr = wa_vbap-posnr.
      wa_final-matwa = wa_vbap-matwa.
      wa_final-umziz = wa_vbap-umziz.
      wa_final-abdat = wa_vbap-abdat.
      APPEND wa_final TO it_final.
      CLEAR wa_final.
    ENDIF.
  ENDLOOP.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form DISPLAY
*&---------------------------------------------------------------------*
FORM display.
  LOOP AT it_final INTO wa_final.
    WRITE: / wa_final-vbeln,
             wa_final-erdat,
             wa_final-posnr,
             wa_final-matwa,
             wa_final-spart,
             wa_final-vkbur.
  ENDLOOP.
ENDFORM.
