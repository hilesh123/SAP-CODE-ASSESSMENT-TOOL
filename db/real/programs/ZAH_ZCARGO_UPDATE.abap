*&---------------------------------------------------------------------*
*& Report  ZCARGO_UPDATE                                               *
*&                                                                     *
*&---------------------------------------------------------------------*
*& F llen der Felder CUSTNAME und DANGER_NO
*& This report can be run only after demos of unit 6 have been done!!
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zah_zcargo_update.

********************************************************************
* table ZCARGO must have been created before this program can be run
********************************************************************

*DATA: carrid       TYPE zcargo-carrid,
*      connid       TYPE zcargo-connid,
*      fldate       TYPE zcargo-fldate,
*      customid     TYPE zcargo-customid,
*      cargo_id     TYPE zcargo-cargo_id,
*      cargo_desc   TYPE zcargo-cargo_desc,
*      customer     TYPE zcargo-custname,
*      it_customers TYPE TABLE OF scustom-name,
*      danger_no    TYPE zcargo-zzdanger_no,
*      max_customid TYPE zcargo-customid.
*
*SELECT MAX( customid )
*  FROM zcargo
*  INTO max_customid.
*
*
*SELECT name
*  FROM scustom
*  INTO TABLE it_customers
*  UP TO max_customid ROWS.
*
*SELECT  carrid connid fldate customid cargo_id cargo_desc
*  FROM zcargo
*   INTO (carrid, connid, fldate, customid, cargo_id, cargo_desc).
*
*  CASE cargo_desc.
*    WHEN text-001. " Schrauben/Screws
*    WHEN text-002. " Cardboard/Pappe
*    WHEN text-003. " Papier/Paper
*      danger_no =  '3'.
*    WHEN text-004. " Kosmetika/Perfume
*    WHEN text-005. "Lebensmittel/Food
*      danger_no =  '5'.
*    WHEN text-006. " Spiele/Games
*    WHEN text-007. " Pflanzen/Plants
*    WHEN text-008. "Kleidung/Clothes
*      danger_no =  '8'.
*  ENDCASE.
*
*  READ TABLE it_customers
*    INDEX customid
*    INTO customer.
*
*  UPDATE zcargo
*    SET custname    = customer
*        zzdanger_no = danger_no
*    WHERE carrid    = carrid
*     AND  connid    = connid
*     AND  fldate    = fldate
*     AND  cargo_id  = cargo_id.
*  CLEAR danger_no.
*ENDSELECT.
*
*IF sy-subrc = 0.
*  WRITE 'Update of table ZCARGO succesful'(l01).
*ELSE.
*  WRITE 'Table ZCARGO could not be updated'(e01).
*ENDIF.
