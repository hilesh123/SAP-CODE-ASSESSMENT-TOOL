*&---------------------------------------------------------------------*
* Refer to note 418078 before using this report!!!                     *
*&---------------------------------------------------------------------*
* Valid releases: >= 4.5A                                              *
*&---------------------------------------------------------------------*
* Documentation:
* This report will delete AFPO-CUOBJ and RESB-CUOBJ of orders,
* when there is no entry for this CUOBJ in table INOB or IBIN.
* It further checks if for found entries in INOB with OBTAB = 'VBPS'
* or 'KMAT_NST' the corresponding entry in VBAP exists. If not the
* entry in INOB will be deleted for OBTAB = 'VBPS'. For OBTAB =
* 'KMAT_NST' only AFPO-/RESB-CUOBJ will be cleared.
*&---------------------------------------------------------------------*

REPORT  ppsfc072 LINE-SIZE 120 NO STANDARD PAGE HEADING.   "Version 6.2

TABLES: afpo, caufv, resb, inob, ibin, vbap.

* selection screen
SELECTION-SCREEN COMMENT /1(30) text1.
SELECTION-SCREEN ULINE.
SELECTION-SCREEN COMMENT /1(80) text2.
SELECTION-SCREEN ULINE.
PARAMETERS: testmode LIKE rc27x-flg_sel DEFAULT 'X'.
SELECTION-SCREEN COMMENT /1(80) text3.
SELECT-OPTIONS: r_orders FOR caufv-aufnr.
SELECTION-SCREEN SKIP 1.
SELECTION-SCREEN COMMENT /1(83) text5.
PARAMETERS: pp_order AS CHECKBOX DEFAULT 'X',
            pr_order AS CHECKBOX,
            network  AS CHECKBOX.
SELECTION-SCREEN ULINE.
SELECTION-SCREEN COMMENT /1(83) text4.
PARAMETERS: cor_inob LIKE rc27x-flg_sel DEFAULT ' '.
SELECTION-SCREEN ULINE.

INITIALIZATION.
* text on selection screen
  text1 = 'Report PPSFC072 (note 418078)'.
  CONCATENATE 'Always run in test mode first. Save output'
              'list of update mode.' INTO text2 SEPARATED BY space.
  text3 = 'Order range (* for all):'.
  CONCATENATE 'Delete INOB entries with OBTAB = VBPS or KMAT_NST,'
              'when sales order does not exist:'
               INTO text4 SEPARATED BY space.
  text5 = 'Select order type:'.

START-OF-SELECTION.
  DATA: lt_afpo        LIKE afpo OCCURS 0,
        ls_afpo        LIKE afpo,
        BEGIN OF lt_caufv OCCURS 0,
          aufnr        LIKE aufk-aufnr,
          rsnum        LIKE afko-rsnum,
        END OF lt_caufv,
        lt_resb        LIKE resb OCCURS 0,
        ls_resb        LIKE resb,
        BEGIN OF lt_cuobj OCCURS 0,
          cuobj        LIKE afpo-cuobj,
        END OF lt_cuobj,
        lt_ibin_found  LIKE lt_cuobj OCCURS 0,
        lt_inob_found  LIKE inob OCCURS 0 WITH HEADER LINE,
        l_cuobj       LIKE afpo-cuobj,
        l_count        LIKE sy-tabix,
        will(5)        TYPE c VALUE 'would',
        soe.
  RANGES: autyp_rng FOR aufk-autyp.


  WRITE: /'Report PPSFC072 (note 418078) to clear AFPO-/RESB-CUOBJ',
          'when configuration data is lost.'.

* check order type
  IF NOT pp_order IS INITIAL.
    WRITE /: 'Order type "Production order" selected'.
    APPEND 'IEQ10' TO autyp_rng.
  ENDIF.
  IF NOT pr_order IS INITIAL.
    WRITE /: 'Order type "Process order" selected'.
    APPEND 'IEQ40' TO autyp_rng.
  ENDIF.
  IF NOT network IS INITIAL.
    WRITE /: 'Order type "Network" selected'.
    APPEND 'IEQ20' TO autyp_rng.
  ENDIF.

* check release
  CHECK sy-saprl >= '45A'.

* select orders
  CHECK NOT r_orders IS INITIAL.
  CLEAR: l_cuobj.
* Get orders for given order type and range
  SELECT aufnr rsnum FROM caufv INTO TABLE lt_caufv
                     WHERE aufnr IN r_orders
                       AND autyp IN autyp_rng.
  IF NOT sy-subrc IS INITIAL.
    WRITE /: 'No orders found for given number range and order type'.
    EXIT.
  ENDIF.
* read cuobj from afpo
  SELECT * FROM afpo INTO TABLE lt_afpo
           FOR ALL ENTRIES IN lt_caufv
           WHERE aufnr = lt_caufv-aufnr
             AND cuobj NE l_cuobj.

* read cuobj from resb
  SELECT * FROM resb INTO TABLE lt_resb
           FOR ALL ENTRIES IN lt_caufv
           WHERE rsnum = lt_caufv-rsnum
             AND cuobj NE l_cuobj.

  IF testmode IS INITIAL.
    will = 'will'.
    CLEAR l_cuobj.
    FORMAT COLOR = 6 INTENSIFIED OFF.
    SKIP 1.
    WRITE: / 'Update mode'.
  ENDIF.
  FORMAT COLOR = 0 INTENSIFIED OFF.
  SKIP 1.

* copy cuobj from lt_afpo and lt_resb to lt_cuobj
  REFRESH lt_cuobj.
  LOOP AT lt_afpo INTO ls_afpo.
    APPEND ls_afpo-cuobj TO lt_cuobj.
  ENDLOOP.
  LOOP AT lt_resb INTO ls_resb.
    APPEND ls_resb-cuobj TO lt_cuobj.
  ENDLOOP.

* check if cuobj from lt_cuobj still exists in inob or ibin
  SORT lt_cuobj BY cuobj.
  DELETE  ADJACENT DUPLICATES FROM lt_cuobj.
  CLEAR l_count.
  IF NOT lt_cuobj[] IS INITIAL.
*   get all ibin entries for those cuobjs
    SELECT instance FROM ibin INTO TABLE lt_ibin_found
           FOR ALL ENTRIES IN lt_cuobj
           WHERE instance = lt_cuobj-cuobj.
    SORT lt_ibin_found BY cuobj.
*   get all inob entries for those cuobjs
    SELECT * FROM inob INTO TABLE lt_inob_found
           FOR ALL ENTRIES IN lt_cuobj
           WHERE cuobj = lt_cuobj-cuobj.
    SORT lt_inob_found BY cuobj.

    IF     NOT cor_inob IS INITIAL
       AND NOT lt_inob_found[] IS INITIAL.
*     check if owner for INOB-OBTAB = VBPS or KMAT_NST still exists
      PERFORM cor_inob TABLES lt_inob_found.
    ENDIF.

*   now delete all entries found in IBIN or INOB from lt_cuobj
    LOOP AT lt_cuobj.
      READ TABLE lt_ibin_found WITH KEY cuobj = lt_cuobj-cuobj
           TRANSPORTING NO FIELDS BINARY SEARCH.
      IF NOT sy-subrc IS INITIAL.
        READ TABLE lt_inob_found WITH KEY cuobj = lt_cuobj-cuobj
             TRANSPORTING NO FIELDS BINARY SEARCH.
      ENDIF.
      IF sy-subrc = 0.
        DELETE lt_cuobj.
      ENDIF.
    ENDLOOP.
  ENDIF.

  SKIP 1.
  IF lt_cuobj[] IS INITIAL.
    WRITE: / 'No inconsistencies found in tables AFPO and RESB'.
    EXIT.
  ENDIF.

* display afpo and resb entries, that will be updated
  FORMAT COLOR = 1 INTENSIFIED OFF.
  WRITE: /'Clear CUOBJ in tables AFPO and RESB:'.
  FORMAT COLOR = 0 INTENSIFIED OFF.
  WRITE: /'The following entries in tables AFPO and RESB do not have',
          'an entry in table INOB or IBIN for the field CUOBJ.'.
  WRITE: /'For those entries CUOBJ', will, 'be set to 0.',
          ' (SOE = X: sales order position exists)'.
  SKIP 1.
  WRITE: /'Table AFPO:'.
  WRITE: /'AUFNR        POSNR  KDAUF      KDPOS  SOE CUOBJ'.
  CLEAR l_count.
  LOOP AT lt_afpo INTO ls_afpo.
    READ TABLE lt_cuobj WITH KEY cuobj = ls_afpo-cuobj
      TRANSPORTING NO FIELDS BINARY SEARCH.
    IF sy-subrc = '0'.
      CLEAR soe.
      SELECT SINGLE * FROM vbap
             WHERE vbeln = ls_afpo-kdauf
               AND posnr = ls_afpo-kdpos.
      IF sy-subrc IS INITIAL.
        soe = 'X'.
      ENDIF.
      WRITE: / ls_afpo-aufnr, ls_afpo-posnr,' ', ls_afpo-kdauf,
               ls_afpo-kdpos, soe, ' ', ls_afpo-cuobj.
      ADD 1 TO l_count.
      IF testmode IS INITIAL.
        WRITE '-> 0'.
        UPDATE afpo SET cuobj = l_cuobj
                  WHERE aufnr = ls_afpo-aufnr
                    AND posnr = ls_afpo-posnr.
      ENDIF.
    ENDIF.
  ENDLOOP.
  IF testmode IS INITIAL.
    FORMAT COLOR = 6 INTENSIFIED OFF.
  ENDIF.
  WRITE: /'Entries in AFPO:', l_count.
  FORMAT COLOR = 0 INTENSIFIED OFF.

  SKIP 1.
  WRITE: / 'Table RESB:'.
  WRITE: / 'AUFNR        RSNUM      RSPOS RSART',
           'KDAUF      KDPOS  SOE CUOBJ'.
  CLEAR l_count.
  LOOP AT lt_resb INTO ls_resb.
    READ TABLE lt_cuobj WITH KEY cuobj = ls_resb-cuobj
      TRANSPORTING NO FIELDS BINARY SEARCH.
    IF sy-subrc = '0'.
      CLEAR soe.
      SELECT SINGLE * FROM vbap
             WHERE vbeln = ls_resb-kdauf
               AND posnr = ls_resb-kdpos.
      IF sy-subrc IS INITIAL.
        soe = 'X'.
      ENDIF.
      WRITE: / ls_resb-aufnr, ls_resb-rsnum, ls_resb-rspos,
               ls_resb-rsart, '    ', ls_resb-kdauf, ls_resb-kdpos,
               soe, ' ', ls_resb-cuobj.
      ADD 1 TO l_count.
      IF testmode IS INITIAL.
        WRITE '-> 0'.
        UPDATE resb SET cuobj = l_cuobj
                 WHERE rsnum = ls_resb-rsnum
                   AND rspos = ls_resb-rspos
                   AND rsart = ls_resb-rsart.
      ENDIF.
    ENDIF.
  ENDLOOP.
  IF testmode IS INITIAL.
    FORMAT COLOR = 6 INTENSIFIED OFF.
  ENDIF.
  WRITE: /'Entries in RESB:', l_count.

  IF testmode IS INITIAL.
*   update mode
    COMMIT WORK.
  ENDIF.


*---------------------------------------------------------------------*
*  FORM cor_inob
*---------------------------------------------------------------------*
* 1. Check if in table INOB the field OBJEK is correct
*    for the case OBTAB = 'VBPS'. This works correctly only, if the
*    object type has to be indeed VBPS and if only one entry exists
*    in table VBAP with the CUOBJ from table INOB. If no entry with
*    this CUOBJ exists, the INOB entry is deleted (in update mode).
* 2. Check if the root CUOBJ for INOB entries with
*    OBTAB = 'KMAT_NST' exists. If not, this INOB entry will be deleted.
*    If root exist, but not the corresponding VBAP entry, only AFPO-/
*    RESB_CUOBJ will be cleared.
*---------------------------------------------------------------------*
FORM cor_inob TABLES it_inob_found STRUCTURE inob.

  DATA: lt_inob_work  LIKE inob OCCURS 0 WITH HEADER LINE,
        lt_inob_del   LIKE inob OCCURS 0 WITH HEADER LINE,
        lt_inob_upd   LIKE inob OCCURS 0,
        lt_inob_root  LIKE lt_cuobj OCCURS 0 WITH HEADER LINE,
        lt_vbap       LIKE vbap OCCURS 0,
        lt_vbap_keys  LIKE kmat_nst OCCURS 0,
        ls_vbap       LIKE vbap,
        objekt        LIKE kmat_nst.

  FORMAT COLOR = 1.
  WRITE: /'Correct entries in table INOB:'.
  FORMAT COLOR = 0 INTENSIFIED OFF.

* 1. check for OBTAB = 'VBPS'
  CLEAR: lt_inob_work[],
         lt_inob_del[],
         lt_inob_upd[],
         lt_vbap_keys[].
  LOOP AT it_inob_found WHERE obtab = 'VBPS'.
    APPEND it_inob_found TO lt_inob_work.
  ENDLOOP.

  IF NOT lt_inob_work[] IS INITIAL.
*   get VBAPs
    LOOP AT lt_inob_work.
      objekt = lt_inob_work-objek.
      APPEND objekt TO lt_vbap_keys.
    ENDLOOP.
    SELECT * FROM vbap INTO TABLE lt_vbap
           FOR ALL ENTRIES IN lt_vbap_keys
           WHERE vbeln = lt_vbap_keys-vbeln
             AND posnr = lt_vbap_keys-posnr.
    SORT lt_vbap BY vbeln posnr.
    DELETE ADJACENT DUPLICATES FROM lt_vbap COMPARING vbeln posnr.
    LOOP AT lt_inob_work.
      objekt = lt_inob_work-objek.
*     check if corresponding VBAP entry exists
      READ TABLE lt_vbap BINARY SEARCH TRANSPORTING NO FIELDS
           WITH KEY vbeln = objekt-vbeln
                    posnr = objekt-posnr
                    cuobj = lt_inob_work-cuobj.
      IF sy-subrc = 0.
*       VBAP entry exists => ok
        DELETE lt_inob_work.
*     ELSE.
*       VBAP entry does not exist
      ENDIF.
    ENDLOOP.

    IF NOT lt_inob_work[] IS INITIAL.
      CLEAR lt_vbap[].
      SELECT * FROM vbap INTO TABLE lt_vbap
             FOR ALL ENTRIES IN lt_inob_work
             WHERE cuobj = lt_inob_work-cuobj.
      SORT lt_vbap BY cuobj.
      LOOP AT lt_inob_work.
        objekt = lt_inob_work-objek.
        READ TABLE lt_vbap INTO ls_vbap BINARY SEARCH
             WITH KEY cuobj = lt_inob_work-cuobj.
        IF sy-subrc = 0.
*         there is a different VBAP entry for this CUOBJ
          IF     ls_vbap-vbeln = objekt-vbeln
             AND ls_vbap-posnr = objekt-posnr.
*           should not happen (VBAP entry exists was handled before)
          ELSE.
*           update INOB-OBJEK
            WRITE: /'OBJEK wrong for CUOBJ', lt_inob_work-cuobj,
                    ', INOB-OBJEK', will, 'be updated to',
                    ls_vbap-vbeln, ls_vbap-posnr.
            CLEAR objekt.
            objekt-vbeln = ls_vbap-vbeln.
            objekt-posnr = ls_vbap-posnr.
            lt_inob_work-objek = objekt.
            APPEND lt_inob_work TO lt_inob_upd.
          ENDIF.
        ELSE.
*         delete INOB entry
          WRITE: /'No VBAP entry found for CUOBJ',lt_inob_work-cuobj,
                  ', INOB entry', will, 'be deleted'.
          APPEND lt_inob_work TO lt_inob_del.
          DELETE TABLE it_inob_found FROM lt_inob_work.
        ENDIF.
      ENDLOOP.
    ENDIF.

  ENDIF.


* 2. check for OBTAB = 'KMAT_NST'
  CLEAR: lt_inob_work[],
         lt_vbap_keys[].
  LOOP AT it_inob_found WHERE obtab = 'KMAT_NST'.
    APPEND it_inob_found TO lt_inob_work.
  ENDLOOP.
  IF NOT lt_inob_work[] IS INITIAL.
*   get roots
    SELECT cuobj FROM inob INTO TABLE lt_inob_root
           FOR ALL ENTRIES IN lt_inob_work
           WHERE cuobj = lt_inob_work-root.
    LOOP AT lt_inob_del.
*     remove those entries which were deleted in step 1
      DELETE lt_inob_root WHERE cuobj = lt_inob_del-cuobj.
    ENDLOOP.
    SORT lt_inob_root BY cuobj.
    DELETE ADJACENT DUPLICATES FROM lt_inob_root COMPARING cuobj.
    LOOP AT lt_inob_work.
*     check if root still exists
      READ TABLE lt_inob_root WITH KEY cuobj = lt_inob_work-root
           BINARY SEARCH TRANSPORTING NO FIELDS.
      IF sy-subrc <> 0.
*       root CUOBJ for this INOB entry does not exist any longer
*       ==> delete this INOB entry
        WRITE: /'For CUOBJ', lt_inob_work-cuobj,
                'no root CUOBJ =', lt_inob_work-root, 'found,',
                'INOB entry', will, 'be deleted'.
        DELETE TABLE it_inob_found FROM lt_inob_work.
        APPEND lt_inob_work TO lt_inob_del.
        DELETE lt_inob_work.
*     ELSE.
*       root exists => check in the next step if VBAP entry is correct
      ENDIF.
    ENDLOOP.

    IF NOT lt_inob_work[] IS INITIAL.
*     get VBAPs
      LOOP AT lt_inob_work.
        objekt = lt_inob_work-objek(16).
        APPEND objekt TO lt_vbap_keys.
      ENDLOOP.
      SELECT * FROM vbap INTO TABLE lt_vbap
             FOR ALL ENTRIES IN lt_vbap_keys
             WHERE vbeln = lt_vbap_keys-vbeln
               AND posnr = lt_vbap_keys-posnr.
      SORT lt_vbap BY vbeln posnr.
      DELETE ADJACENT DUPLICATES FROM lt_vbap COMPARING vbeln posnr.
      LOOP AT lt_inob_work.
        objekt = lt_inob_work-objek.
*       get root-cuobj
        READ TABLE lt_inob_root WITH KEY cuobj = lt_inob_work-root
             BINARY SEARCH.
*       check if corresponding VBAP entry exists with CUOBJ of root
        READ TABLE lt_vbap BINARY SEARCH TRANSPORTING NO FIELDS
             WITH KEY vbeln = objekt-vbeln
                      posnr = objekt-posnr
                      cuobj = lt_inob_root-cuobj.
        IF sy-subrc <> 0.
*         VBAP entry does not exist or CUOBJ is wrong
*         => we do not delete INOB then but only clear AFPO-/RESB-CUOBJ
          WRITE: /'No VBAP entry found for CUOBJ',lt_inob_work-cuobj,
                  ', AFPO-/RESB-CUOBJ', will, 'be cleared'.
          DELETE TABLE it_inob_found FROM lt_inob_work.
*       ELSE.
*         VBAP entry is ok
        ENDIF.
      ENDLOOP.
    ENDIF.

  ENDIF.


  IF testmode IS INITIAL.
    FORMAT COLOR = 6 INTENSIFIED OFF.
    IF NOT lt_inob_upd[] IS INITIAL.
*     update INOB entries
      UPDATE inob FROM TABLE lt_inob_upd.
      WRITE: / sy-dbcnt, 'inconsistent INOB entries u p d a t e d !'.
    ENDIF.
    IF NOT lt_inob_del[] IS INITIAL.
*     delete INOB entries
      DELETE inob FROM TABLE lt_inob_del.
      WRITE: / sy-dbcnt, 'inconsistent INOB entries d e l e t e d !'.
      LOOP AT lt_inob_del.
        DELETE FROM kssk
               WHERE objek = lt_inob_del-cuobj
                 AND klart = '300'.
        DELETE FROM ausp WHERE objek = lt_inob_del-cuobj.
      ENDLOOP.
    ENDIF.
    FORMAT COLOR = 0 INTENSIFIED OFF.
  ENDIF.


ENDFORM.                    "cor_inob
