*&---------------------------------------------------------------------*
*& Report  Z_CPE_QUOTATIONS_UPLOAD
*&
*&---------------------------------------------------------------------*
*& This reports deletes quotation table entries to avoid overload of database.
*&---------------------------------------------------------------------*

REPORT  z_cpe_quotations_delete.

* Selection Texts
* P_QSRC      Source of Quotation             --> from dictionary
* P_QTYPE	    Type of Quotation               --> from dictionary
* P_QNAME	    Quotation Name                  --> from dictionary
* P_DATE      Date till which database shall be deleted

************************************************************************
* Selection Screen
************************************************************************
PARAMETERS:
    p_qsrc              TYPE cpet_quotsrc,
    p_qtype             TYPE cpet_quottype,
    p_qname             TYPE cpet_quotname,
    p_date              TYPE cpet_quotdate OBLIGATORY.

************************************************************************
* Data Definition
************************************************************************

* read cpe customizing
DATA:
      ls_cpec_quotname TYPE cpec_quotname.

* quotation specified?
DATA: lv_quotation     TYPE char1.

************************************************************************
* Source Code
************************************************************************
CLEAR lv_quotation.

* check input
IF p_date > sy-datum.
  p_date = sy-datum - 180.
ENDIF.

IF p_qsrc IS NOT INITIAL.
  IF p_qtype IS INITIAL OR p_qname IS INITIAL.
    WRITE 'wrong input, source, type and name needed'.
    EXIT.
  ENDIF.
ENDIF.

IF p_qtype IS NOT INITIAL.
  IF p_qsrc IS INITIAL OR p_qname IS INITIAL.
    WRITE 'wrong input, source, type and name needed'.
    EXIT.
  ENDIF.
ENDIF.

IF p_qname IS NOT INITIAL.
  IF p_qsrc IS INITIAL OR p_qtype IS INITIAL.
    WRITE 'wrong input, source, type and name needed'.
    EXIT.
  ENDIF.
ENDIF.

IF p_qsrc  IS NOT INITIAL   AND
   p_qtype IS NOT INITIAL   AND
   p_qname IS NOT INITIAL.

  lv_quotation = 'X'.

ENDIF.

IF lv_quotation IS NOT INITIAL.
* read quotation customizing (uom, currency, ...) and check is maintained
  SELECT SINGLE * FROM cpec_quotname
                  INTO CORRESPONDING FIELDS OF ls_cpec_quotname
                  WHERE quotsrc  = p_qsrc     AND
                        quottype = p_qtype    AND
                        quotname = p_qname.
*check input
  IF sy-subrc <> 0.
    WRITE 'wrong input, combination of source, type and quotation name does not exist'.
    CLEAR lv_quotation.
    EXIT.
  ENDIF.
ENDIF.

* database update
IF lv_quotation IS INITIAL.
  DELETE FROM cped_pricequot WHERE quotdate LE p_date .
ELSE.
  DELETE FROM cped_pricequot WHERE quotsrc  = p_qsrc   AND
                                   quottype = p_qtype  AND
                                   quotname = p_qname  AND
                                   quotdate LE p_date.
ENDIF.

IF sy-subrc EQ 0.
  COMMIT WORK.
  WRITE: sy-dbcnt, ' deleted successfully'.
ELSE.
  WRITE 'NOT deleted successfully'.
ENDIF.
