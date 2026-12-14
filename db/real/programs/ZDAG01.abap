*&---------------------------------------------------------------------*
*& Report  ZDAG01                                                      *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zdag01                                  .

DATA: ls_caufv TYPE caufv,
      lt_caufv TYPE TABLE OF caufv,
      l_maufnr TYPE caufv-maufnr,
      l_prodnet TYPE caufv-prodnet.


SELECT-OPTIONS: r_aufnr FOR ls_caufv-aufnr,
                r_auart FOR ls_caufv-auart.
PARAMETERS: testmode TYPE flag.


SELECT * FROM caufv INTO TABLE lt_caufv
         WHERE aufnr IN r_aufnr
           AND auart IN r_auart
           AND maufnr <> space.



LOOP AT lt_caufv INTO ls_caufv.
  SELECT SINGLE * FROM caufv INTO ls_caufv
         WHERE aufnr = ls_caufv-lead_aufnr.
  IF sy-subrc <> 0.
    WRITE: / ls_caufv-aufnr, ls_caufv-lead_aufnr, ls_caufv-prodnet,
             ls_caufv-auart.
    UPDATE afko SET maufnr = l_maufnr prodnet = l_prodnet
           WHERE aufnr = ls_caufv-aufnr.
  ENDIF.
ENDLOOP.
