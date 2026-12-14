*&---------------------------------------------------------------------*
*& Report  SAPBC405FOLD_F_END_OF_PAGE                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  SAPBC405FOLD_F_END_OF_PAGE NO STANDARD PAGE HEADING
                                   LINE-SIZE 50 LINE-COUNT 12(2).

DATA: WA_SPFLI LIKE SPFLI.


TOP-OF-PAGE.
* Creation of page heading
WRITE:  'ID'(001), 5 'CON'(002), 10 'Abflugsort'(003),
        31 'Ankunftszeit'(004),
       /'*********************************************'.


END-OF-PAGE.
* Creation of footnotes
ULINE.
WRITE 20 SY-DATUM.


START-OF-SELECTION.
* Selection and output of data
SELECT CARRID CONNID CITYFROM CITYTO
       INTO CORRESPONDING FIELDS OF WA_SPFLI FROM SPFLI.

   WRITE: / WA_SPFLI-CARRID, WA_SPFLI-CONNID, WA_SPFLI-CITYFROM,
            WA_SPFLI-CITYTO.

ENDSELECT.

* Creating a footnote on the last page
*END-OF-SELECTION.

*RESERVE 12 LINES.
