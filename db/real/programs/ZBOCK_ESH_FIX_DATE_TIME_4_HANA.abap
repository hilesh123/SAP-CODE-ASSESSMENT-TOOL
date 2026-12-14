*&---------------------------------------------------------------------*
*& Report  ZBOCK_ESH_FIX_DATE_TIME_4_HANA
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
REPORT zbock_esh_fix_date_time_4_hana.

DATA lv_counter_temp             TYPE int4.
DATA lv_counter_sum              TYPE int4.

DATA lt_draw                TYPE TABLE OF draw.
DATA lt_mara                TYPE TABLE OF mara.
DATA lt_eina                TYPE TABLE OF eina.
DATA lt_klah                TYPE TABLE OF klah.
DATA lt_ekko                TYPE TABLE OF ekko.
DATA lt_ekkn                TYPE TABLE OF ekkn.
DATA lt_eban                TYPE TABLE OF eban.
DATA lt_afru                TYPE TABLE OF afru.
DATA lt_qmel                TYPE TABLE OF qmel.
DATA lt_vbak                TYPE TABLE OF qmel.
DATA lt_vbkd                TYPE TABLE OF vbkd.

FIELD-SYMBOLS <ls_draw>     LIKE draw.
FIELD-SYMBOLS <ls_mara>     LIKE mara.
FIELD-SYMBOLS <ls_eina>     LIKE eina.
FIELD-SYMBOLS <ls_klah>     LIKE klah.
FIELD-SYMBOLS <ls_ekko>     LIKE ekko.
FIELD-SYMBOLS <ls_eban>     LIKE eban.
FIELD-SYMBOLS <ls_ekkn>     LIKE ekkn.
FIELD-SYMBOLS <ls_afru>     LIKE afru.
FIELD-SYMBOLS <ls_qmel>     LIKE qmel.
FIELD-SYMBOLS <ls_vbkd>     LIKE vbkd.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
PARAMETERS p_draw     TYPE boole_d AS CHECKBOX.
PARAMETERS p_eina     TYPE boole_d AS CHECKBOX.
PARAMETERS p_mara     TYPE boole_d AS CHECKBOX.
PARAMETERS p_klah     TYPE boole_d AS CHECKBOX.
PARAMETERS p_ekko     TYPE boole_d AS CHECKBOX.
PARAMETERS p_ekkn     TYPE boole_d AS CHECKBOX.
PARAMETERS p_eban     TYPE boole_d AS CHECKBOX.
PARAMETERS p_afru     TYPE boole_d AS CHECKBOX.
PARAMETERS p_qmel     TYPE boole_d AS CHECKBOX.
PARAMETERS p_vbkd     TYPE boole_d AS CHECKBOX.
SELECTION-SCREEN END OF BLOCK b1.

SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE text-002.
PARAMETERS p_test     TYPE boole_d AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK b2.

START-OF-SELECTION.

  " handling for draw table
  IF p_draw EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM draw INTO TABLE lt_draw WHERE adatum = '        '.   "eight spaces instead of '00000000'

    LOOP AT lt_draw ASSIGNING <ls_draw>.
      IF <ls_draw>-adatum = '        '.
        CLEAR <ls_draw>-adatum.
        lv_counter_temp = lv_counter_temp + 1.
      ENDIF.
    ENDLOOP.

    MODIFY draw FROM TABLE lt_draw.
    IF sy-subrc EQ 0.
      WRITE: / 'DRAW Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.
  ENDIF.

  " handling for eina
  IF p_eina EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM eina INTO TABLE lt_eina WHERE erdat = '        '
                                             OR urzdt = '        '
                                             OR lifab = '        '
                                             OR lifbi = '        '.   "eight spaces instead of '00000000'

    LOOP AT lt_eina ASSIGNING <ls_eina>.
      IF <ls_eina>-erdat = '        '.
        CLEAR <ls_eina>-erdat.
      ENDIF.
      IF <ls_eina>-urzdt = '        '.
        CLEAR <ls_eina>-urzdt.
      ENDIF.
      IF <ls_eina>-lifab = '        '.
        CLEAR <ls_eina>-lifab.
      ENDIF.
      IF <ls_eina>-lifbi = '        '.
        CLEAR <ls_eina>-lifbi.
      ENDIF.
      lv_counter_temp = lv_counter_temp + 1.
    ENDLOOP.

    MODIFY eina FROM TABLE lt_eina.
    IF sy-subrc EQ 0.
      WRITE: / 'EINA Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.

  ENDIF.

  " handling for mara
  IF p_mara EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM mara INTO TABLE lt_mara WHERE laeda = '        '
                                             OR ersda = '        '
                                             OR datab = '        '
                                             OR liqdt = '        '
                                             OR mstde = '        '
                                             OR mstdv = '        '.   "eight spaces instead of '00000000'

    LOOP AT lt_mara ASSIGNING <ls_mara>.
      IF <ls_mara>-laeda = '        '.
        CLEAR <ls_mara>-laeda.
      ENDIF.
      IF <ls_mara>-ersda = '        '.
        CLEAR <ls_mara>-ersda.
      ENDIF.
      IF <ls_mara>-datab = '        '.
        CLEAR <ls_mara>-datab.
      ENDIF.
      IF <ls_mara>-liqdt = '        '.
        CLEAR <ls_mara>-liqdt.
      ENDIF.
      IF <ls_mara>-mstde = '        '.
        CLEAR <ls_mara>-mstde.
      ENDIF.
      IF <ls_mara>-mstdv = '        '.
        CLEAR <ls_mara>-mstdv.
      ENDIF.
      lv_counter_temp = lv_counter_temp + 1.
    ENDLOOP.

    MODIFY mara FROM TABLE lt_mara.
    IF sy-subrc EQ 0.
      WRITE: / 'MARA Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.

  ENDIF.

  " handling for klah
  IF p_klah EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM klah INTO TABLE lt_klah WHERE adatu = '        '
                                             OR vdatu = '        '
                                             OR vondt = '00010101'
                                             OR bisdt = '        '
                                             OR ausgd = '        '
                                             OR versd = '        '.   "eight spaces instead of '00000000'

    LOOP AT lt_klah ASSIGNING <ls_klah>.
      IF <ls_klah>-adatu = '        '.
        CLEAR <ls_klah>-adatu.
      ENDIF.
      IF <ls_klah>-vdatu = '        '.
        CLEAR <ls_klah>-vdatu.
      ENDIF.
      IF <ls_klah>-vondt = '00010101'.
        <ls_klah>-vondt = '19700101'. " because UTC Timezone conversion it must be a valid date
      ENDIF.
      IF <ls_klah>-bisdt = '        '.
        CLEAR <ls_klah>-bisdt.
      ENDIF.
      IF <ls_klah>-ausgd = '        '.
        CLEAR <ls_klah>-ausgd.
      ENDIF.
      IF <ls_klah>-versd = '        '.
        CLEAR <ls_klah>-versd.
      ENDIF.
      lv_counter_temp = lv_counter_temp + 1.
    ENDLOOP.

    MODIFY klah FROM TABLE lt_klah.
    IF sy-subrc EQ 0.
      WRITE: / 'KLAH Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.

  ENDIF.

  " handling for ekko
  IF p_ekko EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM ekko INTO TABLE lt_ekko WHERE aedat = '        '
                                             OR kdate = '        '
                                             OR bwbdt = '        '
                                             OR angdt = '        '
                                             OR bnddt = '        '.   "eight spaces instead of '00000000'


    LOOP AT lt_ekko ASSIGNING <ls_ekko>.
      IF <ls_ekko>-aedat = '        '.
        CLEAR <ls_ekko>-aedat.
      ENDIF.
      IF <ls_ekko>-kdate = '        '.
        CLEAR <ls_ekko>-kdate.
      ENDIF.
      IF <ls_ekko>-bwbdt = '        '.
        CLEAR <ls_ekko>-bwbdt.
      ENDIF.
      IF <ls_ekko>-angdt = '        '.
        CLEAR <ls_ekko>-angdt.
      ENDIF.
      IF <ls_ekko>-bnddt = '        '.
        CLEAR <ls_ekko>-bnddt.
      ENDIF.
      lv_counter_temp = lv_counter_temp + 1.
    ENDLOOP.

    MODIFY ekko FROM TABLE lt_ekko.
    IF sy-subrc EQ 0.
      WRITE: / 'EKKO Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.

  ENDIF.

  " handling for ekkn
  IF p_ekkn EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM ekkn INTO TABLE lt_ekkn WHERE aedat = '        '
                                             OR dabrz = '        '
                                             OR dateofservice = '        '.   "eight spaces instead of '00000000'


    LOOP AT lt_ekkn ASSIGNING <ls_ekkn>.
      IF <ls_ekkn>-aedat = '        '.
        CLEAR <ls_ekkn>-aedat.
      ENDIF.
      IF <ls_ekkn>-dabrz = '        '.
        CLEAR <ls_ekkn>-dabrz.
      ENDIF.
      IF <ls_ekkn>-dateofservice = '        '.
        CLEAR <ls_ekkn>-dateofservice.
      ENDIF.
      lv_counter_temp = lv_counter_temp + 1.
    ENDLOOP.

    MODIFY ekkn FROM TABLE lt_ekkn.
    IF sy-subrc EQ 0.
      WRITE: / 'EKKN Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.

  ENDIF.

  " handling for eban
  IF p_eban EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM eban INTO TABLE lt_eban WHERE erdat = '        '
                                             OR badat = '        '
                                             OR lfdat = '        '
                                             OR frgdt = '        '
                                             OR bedat = '        '
                                             OR bvdat = '        '
                                             OR dat01 = '        '
                                             OR ktpnr LT '0'.   "eight spaces instead of '00000000'


    LOOP AT lt_eban ASSIGNING <ls_eban>.
      IF <ls_eban>-erdat = '        '.
        CLEAR <ls_eban>-erdat.
      ENDIF.
      IF <ls_eban>-badat = '        '.
        CLEAR <ls_eban>-badat.
      ENDIF.
      IF <ls_eban>-lfdat = '        '.
        CLEAR <ls_eban>-lfdat.
      ENDIF.
      IF <ls_eban>-frgdt = '        '.
        CLEAR <ls_eban>-frgdt.
      ENDIF.
      IF <ls_eban>-bedat = '        '.
        CLEAR <ls_eban>-bedat.
      ENDIF.
      IF <ls_eban>-bvdat = '        '.
        CLEAR <ls_eban>-bvdat.
      ENDIF.
      IF <ls_eban>-dat01 = '        '.
        CLEAR <ls_eban>-dat01.
      ENDIF.
      IF <ls_eban>-ktpnr = '     '.
        CLEAR <ls_eban>-ktpnr.
      ENDIF.
      lv_counter_temp = lv_counter_temp + 1.
    ENDLOOP.

    MODIFY eban FROM TABLE lt_eban.
    IF sy-subrc EQ 0.
      WRITE: / 'EBAN Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.

  ENDIF.

  " handling for eban
  IF p_afru EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM afru INTO TABLE lt_afru WHERE ersda = '        '
                                             OR laeda = '        '
                                             OR budat = '        '
                                             OR isdd = '        '
                                             OR ierd = '        '
                                             OR isbd = '        '
                                             OR iebd = '        '
                                             OR isad = '        '
                                             OR iedd = '        '
                                             OR exerd = '        '
                                             OR pedd = '        ' "eight spaces instead of '00000000'
                                             OR isdz = '      '
                                             OR isbz = '      '
                                             OR iebz = '      '
                                             OR isaz = '      '
                                             OR iedz = '      '
                                             OR pedz = '      '. "six spaces instead of '000000'

    LOOP AT lt_afru ASSIGNING <ls_afru>.
      IF <ls_afru>-ersda = '        '.
        CLEAR <ls_afru>-ersda.
      ENDIF.
      IF <ls_afru>-laeda = '        '.
        CLEAR <ls_afru>-laeda.
      ENDIF.
      IF <ls_afru>-budat = '        '.
        CLEAR <ls_afru>-budat.
      ENDIF.
      IF <ls_afru>-isdd = '        '.
        CLEAR <ls_afru>-isdd.
      ENDIF.
      IF <ls_afru>-ierd = '        '.
        CLEAR <ls_afru>-ierd.
      ENDIF.
      IF <ls_afru>-isbd = '        '.
        CLEAR <ls_afru>-isbd.
      ENDIF.
      IF <ls_afru>-isad = '        '.
        CLEAR <ls_afru>-isad.
      ENDIF.
      IF <ls_afru>-iedd = '        '.
        CLEAR <ls_afru>-iedd.
      ENDIF.
      IF <ls_afru>-pedd = '        '.
        CLEAR <ls_afru>-pedd.
      ENDIF.
      IF <ls_afru>-exerd = '        '.
        CLEAR <ls_afru>-exerd.
      ENDIF.

      IF <ls_afru>-isdz = '      '.
        CLEAR <ls_afru>-isdz.
      ENDIF.
      IF <ls_afru>-isbz = '      '.
        CLEAR <ls_afru>-isbz.
      ENDIF.
      IF <ls_afru>-iebz = '      '.
        CLEAR <ls_afru>-iebz.
      ENDIF.
      IF <ls_afru>-isaz = '      '.
        CLEAR <ls_afru>-isaz.
      ENDIF.
      IF <ls_afru>-iedz = '      '.
        CLEAR <ls_afru>-iedz.
      ENDIF.
      IF <ls_afru>-pedz = '      '.
        CLEAR <ls_afru>-pedz.
      ENDIF.
      lv_counter_temp = lv_counter_temp + 1.
    ENDLOOP.

    MODIFY afru FROM TABLE lt_afru.
    IF sy-subrc EQ 0.
      WRITE: / 'AFRU Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.

  ENDIF.

  " handling for eban
  IF p_qmel EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM qmel INTO TABLE lt_qmel WHERE erdat = '        '
                                             OR aedat = '        '
                                             OR qmdat = '        '
                                             OR strmn = '        '
                                             OR ltrmn = '        '.   "eight spaces instead of '00000000'

    LOOP AT lt_qmel ASSIGNING <ls_qmel>.
      IF <ls_qmel>-erdat = '        '.
        CLEAR <ls_qmel>-erdat .
      ENDIF.
      IF <ls_qmel>-aedat = '        '.
        CLEAR <ls_qmel>-aedat.
      ENDIF.
      IF <ls_qmel>-qmdat = '        '.
        CLEAR <ls_qmel>-qmdat.
      ENDIF.
      IF <ls_qmel>-strmn = '        '.
        CLEAR <ls_qmel>-strmn.
      ENDIF.
      IF <ls_qmel>-ltrmn = '        '.
        CLEAR <ls_qmel>-ltrmn.
      ENDIF.
      lv_counter_temp = lv_counter_temp + 1.
    ENDLOOP.

    MODIFY qmel FROM TABLE lt_qmel.
    IF sy-subrc EQ 0.
      WRITE: / 'QMEL Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.

  ENDIF.

  " handling for eban
  IF p_vbkd EQ abap_true.
    CLEAR lv_counter_temp.
    SELECT * FROM vbkd INTO TABLE lt_vbkd WHERE bstdk = '        '
                                             OR bstdk_e = '        '.   "eight spaces instead of '00000000'

    LOOP AT lt_vbkd ASSIGNING <ls_vbkd>.
      IF <ls_vbkd>-bstdk = '        '.
        CLEAR <ls_vbkd>-bstdk .
      ENDIF.
      IF <ls_vbkd>-bstdk_e = '        '.
        CLEAR <ls_vbkd>-bstdk_e.
      ENDIF.
      lv_counter_temp = lv_counter_temp + 1.
    ENDLOOP.

    MODIFY vbkd FROM TABLE lt_vbkd.
    IF sy-subrc EQ 0.
      WRITE: / 'VBKD Entries changed: ', lv_counter_temp.
      lv_counter_sum = lv_counter_sum + lv_counter_temp.
    ENDIF.

  ENDIF.

  IF lv_counter_sum IS NOT INITIAL.
    WRITE: / 'Entries changed sum: ', lv_counter_sum, /.
    IF p_test EQ abap_true.
      ROLLBACK WORK.
      WRITE / 'Status: Rollbacked!'.
    ELSE.
      COMMIT WORK.
      WRITE / 'Staus: Saved!'.
    ENDIF.
  ELSE.
    WRITE /.
    WRITE / 'Nothing changed!'.
  ENDIF.
