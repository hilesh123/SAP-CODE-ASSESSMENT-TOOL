*&---------------------------------------------------------------------*
*& Report  ZATABWD_RMWE                                                *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT ZATABWD.

* Structures
DATA: LS_TABWD TYPE TABWD,
      LS_TABWD_VID TYPE TABWD_VID,
      LS_TABWD_VIT TYPE TABWD_VIT.

* Tables
DATA: LT_TABWD TYPE TABLE OF TABWD,
      LT_TABWD_VID TYPE TABLE OF TABWD_VID,
      LT_TABWD_VIT TYPE TABLE OF TABWD_VIT.

* Write Header information
write: / 'This reports creates control information'.
write: / 'for component FI-AA for use with MIGO'.
write: /.

* RMWE:
* =====

* Gutschrift. aus Wareneingang
LS_TABWD_VID = 'RMWERMWE000000100000'.
LS_TABWD_VIT-VORGID = LS_TABWD_VID.
LS_TABWD_VIT-VOTEXT = 'Gutschrift. aus Wareneingang'.
LS_TABWD_VIT-SPRAS = 'D'.
LS_TABWD-TCODE = LS_TABWD_VID.
LS_TABWD-BWASL = '105'.
APPEND LS_TABWD_VID TO LT_TABWD_VID.
APPEND LS_TABWD_VIT TO LT_TABWD_VIT.
APPEND LS_TABWD TO LT_TABWD.

LS_TABWD_VIT-SPRAS = 'E'.

LS_TABWD_VIT-VOTEXT = 'Credit memo, goods receipt (crr. year)'.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.





* Gutschrift. aus Wareneingang (Folgejahr)

LS_TABWD_VID = 'RMWERMWE000000110000'.

LS_TABWD_VIT-VORGID = LS_TABWD_VID.

LS_TABWD_VIT-VOTEXT = 'Gutschrift. aus Wareneingang (Folgejahr)'.

LS_TABWD_VIT-SPRAS = 'D'.

LS_TABWD-TCODE = LS_TABWD_VID.

LS_TABWD-BWASL = '160'.

APPEND LS_TABWD_VID TO LT_TABWD_VID.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.

APPEND LS_TABWD TO LT_TABWD.

LS_TABWD_VIT-SPRAS = 'E'.

LS_TABWD_VIT-VOTEXT = 'Credit memo, goods receipt (prior year)'.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.





* Gutschrift. aus Wareneingang (verbunden)

LS_TABWD_VID = 'RMWERMWE100000100000'.

LS_TABWD_VIT-VORGID = LS_TABWD_VID.

LS_TABWD_VIT-VOTEXT = 'Gutschrift. aus Wareneingang (verbunden)'.

LS_TABWD_VIT-SPRAS = 'D'.

LS_TABWD-TCODE = LS_TABWD_VID.

LS_TABWD-BWASL = '106'.

APPEND LS_TABWD_VID TO LT_TABWD_VID.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.

APPEND LS_TABWD TO LT_TABWD.

LS_TABWD_VIT-SPRAS = 'E'.

LS_TABWD_VIT-VOTEXT = 'Credit memo, goods receipt (aff., crr. year)'.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.



* Gutschrift. aus Wareneingang (verbunden, Folgejahr)

LS_TABWD_VID = 'RMWERMWE100000110000'.

LS_TABWD_VIT-VORGID = LS_TABWD_VID.

LS_TABWD_VIT-VOTEXT

     = 'Gutschrift aus Wareneingang (verbunden, Folgejahr)'.

LS_TABWD_VIT-SPRAS = 'D'.

LS_TABWD-TCODE = LS_TABWD_VID.

LS_TABWD-BWASL = '161'.

APPEND LS_TABWD_VID TO LT_TABWD_VID.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.

APPEND LS_TABWD TO LT_TABWD.

LS_TABWD_VIT-SPRAS = 'E'.

LS_TABWD_VIT-VOTEXT = 'Credit memo, goods receipt (aff., prior year)'.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.



* RMWA:

* =====



* Zugang. Warenentnahme aus Lager (verbunden)

LS_TABWD_VID = 'RMWARMWA100000000000'.

LS_TABWD_VIT-VORGID = LS_TABWD_VID.

LS_TABWD_VIT-VOTEXT = 'Zugang. Warenentnahme aus Lager (verbunden)'.

LS_TABWD_VIT-SPRAS = 'D'.

LS_TABWD-TCODE = LS_TABWD_VID.

LS_TABWD-BWASL = '122'.

APPEND LS_TABWD_VID TO LT_TABWD_VID.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.

APPEND LS_TABWD TO LT_TABWD.

LS_TABWD_VIT-SPRAS = 'E'.

LS_TABWD_VIT-VOTEXT = 'Acquisition from stock (aff., crr. year)'.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.



* Gutschrift. aus Warenentnahme

LS_TABWD_VID = 'RMWARMWA000000100000'.

LS_TABWD_VIT-VORGID = LS_TABWD_VID.

LS_TABWD_VIT-VOTEXT = 'Gutschrift. aus Warenentnahme Lager'.

LS_TABWD_VIT-SPRAS = 'D'.

LS_TABWD-TCODE = LS_TABWD_VID.

LS_TABWD-BWASL = '105'.

APPEND LS_TABWD_VID TO LT_TABWD_VID.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.

APPEND LS_TABWD TO LT_TABWD.

LS_TABWD_VIT-SPRAS = 'E'.

LS_TABWD_VIT-VOTEXT = 'Credit memo, acq. from stock (crr. year)'.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.





* Gutschrift. aus Warenentnahme Lager (Folgejahr)

LS_TABWD_VID = 'RMWARMWA000000110000'.

LS_TABWD_VIT-VORGID = LS_TABWD_VID.

LS_TABWD_VIT-VOTEXT = 'Gutschrift. aus Warenentnahme Lager (Folgejahr)'.

LS_TABWD_VIT-SPRAS = 'D'.

LS_TABWD-TCODE = LS_TABWD_VID.

LS_TABWD-BWASL = '160'.

APPEND LS_TABWD_VID TO LT_TABWD_VID.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.

APPEND LS_TABWD TO LT_TABWD.

LS_TABWD_VIT-SPRAS = 'E'.

LS_TABWD_VIT-VOTEXT = 'Credit memo, acq. from stock (prior year)'.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.





* Gutschrift. aus Warenentnahme Lager (verbunden)

LS_TABWD_VID = 'RMWARMWA100000100000'.

LS_TABWD_VIT-VORGID = LS_TABWD_VID.

LS_TABWD_VIT-VOTEXT = 'Gutschrift. aus Warenentnahme Lager (verbunden)'.

LS_TABWD_VIT-SPRAS = 'D'.

LS_TABWD-TCODE = LS_TABWD_VID.

LS_TABWD-BWASL = '106'.

APPEND LS_TABWD_VID TO LT_TABWD_VID.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.

APPEND LS_TABWD TO LT_TABWD.

LS_TABWD_VIT-SPRAS = 'E'.

LS_TABWD_VIT-VOTEXT = 'Credit memo, acq. from stock (aff., crr. year)'.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.





* Gutschrift. aus Warenentnahme Lager (verbunden, Folgejahr)

LS_TABWD_VID = 'RMWARMWA100000110000'.

LS_TABWD_VIT-VORGID = LS_TABWD_VID.

LS_TABWD_VIT-VOTEXT

     = 'Gutschrift aus Warenentnahme (verbunden Folgejahr)'.

LS_TABWD_VIT-SPRAS = 'D'.

LS_TABWD-TCODE = LS_TABWD_VID.

LS_TABWD-BWASL = '161'.

APPEND LS_TABWD_VID TO LT_TABWD_VID.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.

APPEND LS_TABWD TO LT_TABWD.

LS_TABWD_VIT-SPRAS = 'E'.

LS_TABWD_VIT-VOTEXT = 'Credit memo, acq. from stock (aff., prior year)'.

APPEND LS_TABWD_VIT TO LT_TABWD_VIT.



*



MODIFY TABWD_VID FROM TABLE LT_TABWD_VID.

WRITE:/ SY-DBCNT, 'entries were created or updated in table TABWD_VID'.



MODIFY TABWD_VIT FROM TABLE LT_TABWD_VIT.

WRITE:/ SY-DBCNT, 'entries were created or updated in table TABWD_VIT'.



MODIFY TABWD FROM TABLE LT_TABWD.

WRITE:/ SY-DBCNT, 'entries were created or updated in table TABWD'.

COMMIT WORK.

                         .
