*****************************************************************
* This report creates test data for the                         *
* US check reconciliation program RFEBCK00                      *
*****************************************************************
REPORT RFEBCKT0 MESSAGE-ID FB
                LINE-SIZE 132
                NO STANDARD PAGE HEADING.


*****************************************************************
*  Data Statements                                              *
*****************************************************************

DATA: BEGIN OF CHECKS OCCURS 100,
        REC(300) TYPE C,
      END OF CHECKS.


DATA: BEGIN OF HEAD.
        INCLUDE STRUCTURE CHECK_HEAD.
DATA: END OF HEAD.

DATA: BEGIN OF CKREC.
        INCLUDE STRUCTURE CHECK_REC.
DATA: END OF CKREC.

DATA: BEGIN OF TRAILER.
        INCLUDE STRUCTURE CHECK_TRL.
DATA: END OF TRAILER.

****************************************************************
*   Here you can see the UNIX file name that must be entered   *
*   on the selection screen when executing the program         *
*   RFEBCK00.  (/usr/sap/trans/etc/USCHECK)                    *
****************************************************************

PARAMETERS: FILE(50) TYPE C LOWER CASE
                            DEFAULT 'USCHECK'.

*****************************************************************
*  START-OF-SELECTION                                           *
*****************************************************************
START-OF-SELECTION.
  OPEN DATASET FILE FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
  IF SY-SUBRC NE 0.
    MESSAGE E002 WITH FILE.
  ENDIF.
  PERFORM HEAD1.
  PERFORM CHECK1.
  CLOSE DATASET FILE.

***************************************************************
*  Here you enter the header information from the file that   *
*  you would normally receive from the bank.                  *
*                                                             *
*  You must identify the bank number (head-bankl) and the     *
*  bank account number (head-accnr).                          *
***************************************************************

FORM HEAD1.
CLEAR HEAD.
  MOVE :
         '1'            TO HEAD-RECTP,
         '134329042'    TO HEAD-BANKL,
         '30050020'     TO HEAD-ACCNR.
  TRANSFER HEAD TO FILE.
ENDFORM.

***************************************************************
*  Here you enter the check information from the file that    *
*  you would normally receive from the bank.                  *
*                                                             *
*  You must identify the check number (ckrec-cknum) and       *
*  check amount (ckrec-amount).                               *
*                                                             *
*  Note:  When you enter the check amount, you must leave     *
*         the decimal point out.  If a chech is received      *
*         for $1000.00, it should be written as 100000 in     *
*         this program.                                       *
***************************************************************

FORM CHECK1.
* New Check #1
  CLEAR CKREC.
  MOVE : '5'             TO CKREC-RECTP,
         SY-DATUM        TO CKREC-VALUT,
         '20420'         TO CKREC-CKNUM,
         '100000'        TO CKREC-AMOUNT,
         SY-DATUM        TO CKREC-PDATE.
  TRANSFER CKREC TO FILE.

***************************************************************
*  If you want to create test data for more checks, you can   *
*  do so below.  Merely remove the asterisk and the line will *
*  no longer be a comment.                                    *
*                                                             *
*  Remember:                                                  *
*  You must identify the check number (ckrec-cknum) and       *
*  check amount (ckrec-amount).                               *
***************************************************************

* New Check #2
* clear ckrec.
* move : '5'             to ckrec-rectp,
*        sy-datum        to ckrec-valut,
*        '30004'         to ckrec-cknum,
*        '00000001000'   to ckrec-amount,
*        sy-datum        to ckrec-pdate.
* transfer ckrec to file.
* New Check #3
* clear ckrec.
* move : '5'            to ckrec-rectp,
*        sy-datum       to ckrec-valut,
*        '30005'         to ckrec-cknum,
*        '00000001000'   to ckrec-amount,
*        sy-datum       to ckrec-pdate.
* transfer ckrec to file.
ENDFORM.
