*&---------------------------------------------------------------------*
*& Report  ZBMT006B                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZBMT006B                                .
tables: T006B.
* deals with errors in CATTs recorded in German and later a user
* running the CATT logs on in English (e.g. user DDIC)
move 'EN'  to T006B-SPRAS.
MOVE 'ST'  to T006B-MSEHI.
MOVE 'ST'  to T006B-MSEH3.
MOVE '800' to T006B-MANDT.
INSERT T006B.
