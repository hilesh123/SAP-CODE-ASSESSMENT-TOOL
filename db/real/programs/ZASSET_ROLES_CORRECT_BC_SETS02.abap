*&---------------------------------------------------------------------*
*& Report  ZASSET_ROLES_CORRECT_BC_SETS02
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zasset_roles_correct_bc_sets02.

DATA lv_bln TYPE xfeld.

**********************************************************************
* Determine if EAM Roles Switch EAM_SFWS_UI1_AROLES is switched ON,
* if switched OFF exit from this report
**********************************************************************

CALL METHOD cl_eam_switch_check=>eam_sfws_ui1_aroles
  RECEIVING
    rv_active = lv_bln.

IF lv_bln EQ ''.

  WRITE 'Asset Roles Switch is not ON therefore BC sets cannot be activated '.

  EXIT.

ENDIF.

**************************************************************************
* Correct Customizing entries if switch EAM_SFWS_UI1_AROLES is switched ON
**************************************************************************

**********************************************************************
* Correct Switch BC set EP-PCT-EAM_EA_01-IOCI_ORGU-C

DATA lt_ioci_orgu TYPE TABLE OF ioci_orgu.
DATA ls_ioci_orgu LIKE LINE OF lt_ioci_orgu.

CLEAR ls_ioci_orgu.

ls_ioci_orgu-auart = 'PM01'.
ls_ioci_orgu-iwerk = '0001'.
ls_ioci_orgu-oci_number = 0.
ls_ioci_orgu-katalogid = 'SAP-Produktkatalog'.
APPEND  ls_ioci_orgu TO lt_ioci_orgu.

CLEAR ls_ioci_orgu.

ls_ioci_orgu-auart = 'PM01'.
ls_ioci_orgu-iwerk = '0001'.
ls_ioci_orgu-oci_number = 1.
ls_ioci_orgu-katalogid = 'SAP_CCM'.
APPEND  ls_ioci_orgu TO lt_ioci_orgu.

CLEAR ls_ioci_orgu.

ls_ioci_orgu-auart = 'PM01'.
ls_ioci_orgu-iwerk = '0001'.
ls_ioci_orgu-oci_number = 5.
ls_ioci_orgu-katalogid = 'SAP_CCM'.
APPEND  ls_ioci_orgu TO lt_ioci_orgu.

***Correction of Switch BC EP-PCT-EAM_EA_01-IOCI_ORGU-C complete******
**********************************************************************

**********************************************************************
* Correct Switch BC set EP-PCT-EAM_EA_01-IOCI_FUNCM-C

DATA lt_ioci_funcm TYPE TABLE OF ioci_funcm.
DATA ls_ioci_funcm LIKE LINE OF lt_ioci_funcm.

CLEAR ls_ioci_funcm.

ls_ioci_funcm-katalog = 'SAP_CCM'.
ls_ioci_funcm-tmw3c = 1.
ls_ioci_funcm-funcname = 'IOCI_DESCRIPTION_W'.
APPEND ls_ioci_funcm TO lt_ioci_funcm.

CLEAR ls_ioci_funcm.

ls_ioci_funcm-katalog = 'SAP_CCM'.
ls_ioci_funcm-tmw3c = 2.
ls_ioci_funcm-funcname = 'IOCI_CONVERT_OLD_MAT_NO_W'.
APPEND ls_ioci_funcm TO lt_ioci_funcm.

CLEAR ls_ioci_funcm.

ls_ioci_funcm-katalog = 'SAP_CCM'.
ls_ioci_funcm-tmw3c = 3.
ls_ioci_funcm-funcname = 'IOCI_SET_ITEM_CAT_W'.
APPEND ls_ioci_funcm TO lt_ioci_funcm.

***Correction of Switch BC EP-PCT-EAM_EA_01-IOCI_FUNCM-C complete******
**********************************************************************

**********************************************************************
* Correct Switch BC set EP-PCT-EAM_EA_01-IOCI_FCONV-C

DATA lt_ioci_fconv TYPE TABLE OF ioci_fconv.

DATA ls_ioci_fconv LIKE LINE OF lt_ioci_fconv.

CLEAR ls_ioci_fconv.

ls_ioci_fconv-katalog ='SAP_CCM'.
ls_ioci_fconv-tmw3c = 1.
ls_ioci_fconv-fieldname = 'RIHFCOM_XL-MATNR'.
ls_ioci_fconv-fieldvalue = 'NEW_ITEM-MATNR'.
ls_ioci_fconv-valuetyp = '1'.
APPEND ls_ioci_fconv TO lt_ioci_fconv.

CLEAR ls_ioci_fconv.

ls_ioci_fconv-katalog ='SAP_CCM'.
ls_ioci_fconv-tmw3c = 2.
ls_ioci_fconv-fieldname = 'RIHFCOM_XL-KTEXT'.
ls_ioci_fconv-fieldvalue = 'NEW_ITEM-DESCRIPTION'.
ls_ioci_fconv-valuetyp = '1'.
APPEND ls_ioci_fconv TO lt_ioci_fconv.

CLEAR ls_ioci_fconv.

ls_ioci_fconv-katalog ='SAP_CCM'.
ls_ioci_fconv-tmw3c = 3.
ls_ioci_fconv-fieldname = 'RIHFCOM_XL-MENGE'.
ls_ioci_fconv-fieldvalue = 'NEW_ITEM-QUANTITY'.
ls_ioci_fconv-valuetyp = '1'.
APPEND ls_ioci_fconv TO lt_ioci_fconv.

CLEAR ls_ioci_fconv.

ls_ioci_fconv-katalog ='SAP_CCM'.
ls_ioci_fconv-tmw3c = 4.
ls_ioci_fconv-fieldname = 'RIHFCOM_XL-MEINH'.
ls_ioci_fconv-fieldvalue = 'NEW_ITEM-UNIT'.
ls_ioci_fconv-valuetyp = '1'.
APPEND ls_ioci_fconv TO lt_ioci_fconv.

CLEAR ls_ioci_fconv.

ls_ioci_fconv-katalog ='SAP_CCM'.
ls_ioci_fconv-tmw3c = 7.
ls_ioci_fconv-fieldname = 'RIHFCOM_XL-IDNLF'.
ls_ioci_fconv-fieldvalue = 'NEW_ITEM-VENDORMAT'.
ls_ioci_fconv-valuetyp = '1'.
APPEND ls_ioci_fconv TO lt_ioci_fconv.

CLEAR ls_ioci_fconv.

ls_ioci_fconv-katalog ='SAP_CCM'.
ls_ioci_fconv-tmw3c = 8.
ls_ioci_fconv-fieldname = 'RIHFCOM_XL-SERVICE'.
ls_ioci_fconv-fieldvalue = 'NEW_ITEM-SERVICE'.
ls_ioci_fconv-valuetyp = '1'.
APPEND ls_ioci_fconv TO lt_ioci_fconv.

CLEAR ls_ioci_fconv.

ls_ioci_fconv-katalog ='SAP_CCM'.
ls_ioci_fconv-tmw3c = 9.
ls_ioci_fconv-fieldname = 'RIHFCOM_XL-MATKL'.
ls_ioci_fconv-fieldvalue = 'NEW_ITEM-MATGROUP'.
ls_ioci_fconv-valuetyp = '1'.
APPEND ls_ioci_fconv TO lt_ioci_fconv.

CLEAR ls_ioci_fconv.

ls_ioci_fconv-katalog ='SAP_CCM'.
ls_ioci_fconv-tmw3c = 10.
ls_ioci_fconv-fieldname = 'RIHFCOM_XL-PREIS'.
ls_ioci_fconv-fieldvalue = 'NEW_ITEM-PRICE'.
ls_ioci_fconv-valuetyp = '1'.
APPEND ls_ioci_fconv TO lt_ioci_fconv.

***Correction of Switch BC EP-PCT-EAM_EA_01-IOCI_FCONV-C complete******
**********************************************************************

**********************************************************************
* Correct Switch BC set EP-PCT-EAM_EA_01-IOCI_FCON2-C

DATA lt_ioci_fcon2 TYPE TABLE OF ioci_fcon2.
DATA ls_ioci_fcon2 LIKE LINE OF lt_ioci_fcon2.

CLEAR ls_ioci_fcon2.

ls_ioci_fcon2-katalog = 'SAP_CCM'.
ls_ioci_fcon2-tmw3c = 0.
ls_ioci_fcon2-fieldnamehtml = 'NEW_ITEM-UNIT'.
ls_ioci_fcon2-fieldvaluehtml = 'ea'.
ls_ioci_fcon2-fieldvaluesap  = 'ST'.
APPEND ls_ioci_fcon2 TO lt_ioci_fcon2.

CLEAR ls_ioci_fcon2.

ls_ioci_fcon2-katalog = 'SAP_CCM'.
ls_ioci_fcon2-tmw3c = 1.
ls_ioci_fcon2-fieldnamehtml = 'NEW_ITEM-UNIT'.
ls_ioci_fcon2-fieldvaluehtml = 'CT'.
ls_ioci_fcon2-fieldvaluesap  = 'CAR'.
APPEND ls_ioci_fcon2 TO lt_ioci_fcon2.

CLEAR ls_ioci_fcon2.

ls_ioci_fcon2-katalog = 'SAP_CCM'.
ls_ioci_fcon2-tmw3c = 2.
ls_ioci_fcon2-fieldnamehtml = 'NEW_ITEM-CAT'.
ls_ioci_fcon2-fieldvaluehtml = 'C'.
ls_ioci_fcon2-fieldvaluesap  = 'N'.
APPEND ls_ioci_fcon2 TO lt_ioci_fcon2.

***Correction of Switch EP-PCT-EAM_EA_01-IOCI_FCON2-C Complete****
**********************************************************************

**********************************************************************
*     Modify all Customizing Entries
**********************************************************************

* Modify entries for EP-PCT-EAM_EA_01-IOCI_ORGU-C
MODIFY    ioci_orgu       FROM TABLE    lt_ioci_orgu.

* Modify entries for EP-PCT-EAM_EA_01-IOCI_FUNCM-C
MODIFY    ioci_funcm      FROM TABLE    lt_ioci_funcm.

* Modify entries for EP-PCT-EAM_EA_01-IOCI_FCONV-C
MODIFY    ioci_fconv      FROM TABLE    lt_ioci_fconv.

* Modify entries for EP-PCT-EAM_EA_01-IOCI_FCON2-C
MODIFY    ioci_fcon2      FROM TABLE    lt_ioci_fcon2.
