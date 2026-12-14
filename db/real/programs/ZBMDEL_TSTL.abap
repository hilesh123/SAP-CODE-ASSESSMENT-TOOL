*&---------------------------------------------------------------------*
*& Report  ZBMDEL_TSTL
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBMDEL_TSTL.
TABLES: TSTL.
PARAMETERS: PMANDT like TSTL-MANDT DEFAULT '800',
            PTALND like TSTL-TALND DEFAULT 'GB',
            PLFDNR like TSTL-LFDNR DEFAULT '1',
            DELETE TYPE C DEFAULT 'N'.

IF DELETE EQ 'Y'.
MOVE:       PMANDT to TSTL-MANDT,
            PTALND to TSTL-TALND,
            PLFDNR to TSTL-LFDNR.
DELETE TSTL.
WRITE: / 'Deleted: ', TSTL, 'SY-SUBRC: ', SY-SUBRC.
ENDIF.
