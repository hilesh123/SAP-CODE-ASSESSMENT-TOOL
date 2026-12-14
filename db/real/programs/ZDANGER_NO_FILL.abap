*&---------------------------------------------------------------------*
*& Report  DANGER_NO_FILL                                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*& F llen der beiden Tabellen ZDANGER_NO und ZDANGER_NOT zur Demo      *
*& zur F4-Hilfe                                                        *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  danger_no_FILL                  .

TYPES: BEGIN OF RECORDS,
         PATTERN(200),
       END OF RECORDS.

DATA: danger_no TYPE standard table of RECORDS with header line .
DATA: danger_not TYPE standard table of RECORDS with header line.

* F llen der Tabellen danger_no und danger_not

* Schreiben der Gefahrstoffnummern
danger_no-PATTERN = '00000000000000112'. APPEND danger_no.
danger_no-PATTERN = '00000000000000248'. APPEND danger_no.
danger_no-PATTERN = '00000000000000335'. APPEND danger_no.
danger_no-PATTERN = '00000000000000408'. APPEND danger_no.
danger_no-PATTERN = '00000000000000502'. APPEND danger_no.
danger_no-PATTERN = '00000000000000650'. APPEND danger_no.
danger_no-PATTERN = '00000000000000723'. APPEND danger_no.
danger_no-PATTERN = '00000000000000812'. APPEND danger_no.
danger_no-PATTERN = '00000000000000907'. APPEND danger_no.
danger_no-PATTERN = '00000000000001001'. APPEND danger_no.

INSERT danger_no FROM TABLE danger_no ACCEPTING DUPLICATE KEYS.
IF SY-SUBRC = 0.
  WRITE 'danger_no ist gef llt'.
ELSE.
  WRITE 'FEHLER'.
ENDIF.

* Schreiben der deutschen Texte
danger_not-PATTERN = '000000000000001DBENZIN'.
APPEND danger_not.
danger_not-PATTERN = '000000000000002DNITRO-GLYZERIN'.
APPEND danger_not.
danger_not-PATTERN = '000000000000003DURAN'.
APPEND danger_not.
danger_not-PATTERN = '000000000000004DPHOSPAT'.
APPEND danger_not.
danger_not-PATTERN = '000000000000005DLEBENDE TIERE'.
APPEND danger_not.
danger_not-PATTERN = '000000000000006DDYNAMIT'.
APPEND danger_not.
danger_not-PATTERN = '000000000000007DKORSISCHER K SE'.
APPEND danger_not.
danger_not-PATTERN = '000000000000008DGRIPPEVIREN'.
APPEND danger_not.
danger_not-PATTERN = '000000000000009DALTE SOCKEN'.
APPEND danger_not.
danger_not-PATTERN = '000000000000010DSCHIESSPULVER'.
APPEND danger_not.

* Schreiben der englischen Texte
danger_not-PATTERN = '000000000000001EPETROL'. APPEND
danger_not.
danger_not-PATTERN = '000000000000002ENITRO-GLYZERINE'.
APPEND
danger_not.
danger_not-PATTERN = '000000000000003EURANIUM'.
APPEND danger_not.
danger_not-PATTERN = '000000000000004EPHOSPAT'.
APPEND danger_not.
danger_not-PATTERN = '000000000000005ELIVING ANIMALS'.
APPEND danger_not.
danger_not-PATTERN = '000000000000006EDYNAMITE'.
APPEND danger_not.
danger_not-PATTERN = '000000000000007EKORSIC CHEESE'.
APPEND danger_not.
danger_not-PATTERN = '000000000000008EINFLUENCA VIRUS'.
APPEND
danger_not.
danger_not-PATTERN = '000000000000009EOLD SOCKS'.
APPEND danger_not.
danger_not-PATTERN = '000000000000010EBLACK POWDER'.
APPEND danger_not.

INSERT danger_not FROM TABLE danger_not ACCEPTING DUPLICATE KEYS.
IF SY-SUBRC = 0.
  WRITE 'danger_not ist gef llt'.
ELSE.
  WRITE 'FEHLER'.
ENDIF.
