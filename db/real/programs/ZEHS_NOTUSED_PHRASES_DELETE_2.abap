*&---------------------------------------------------------------------*
*& Report  ZEHS_NOTUSED_PHRASES_DELETE_2
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZEHS_NOTUSED_PHRASES_DELETE_2.
* Joachim Buchert: added EC3
if sy-sysid <> 'IDT' and
   sy-sysid <> 'DE3' and
   sy-sysid <> 'DR3' and
   sy-sysid <> 'DL3' and
   sy-sysid <> 'DH3' and
   sy-sysid <> 'DY3' and
   sy-sysid <> 'EC3'.

  submit rc1phdel using selection-set 'EHS_DEL_PHR3'.

endif.
