*&---------------------------------------------------------------------*
*& Report  YAK_405_05_WRITE                                            *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YAK_405_05_WRITE              .

* NO-GAP
WRITE:  'mit'(001), 'GAP'.
WRITE:  / 'NO' NO-GAP, 'GAP'.

ULINE.

** DD/MM/YYYY
*DATA DATE TYPE D VALUE '19980501'.
*WRITE / 'Datumsausgabe mit:'(002).
*WRITE: / 'dd/mm/yy:   ', DATE DD/MM/YY,
*       / 'mm/dd/yy:   ', DATE MM/DD/YY,
*       / 'dd/mm/yyyy: ', DATE DD/MM/YYYY,
*       / 'mm/dd/yyyy: ', DATE MM/DD/YYYY,
*       / 'ddmmyy:     ', DATE DDMMYY,
*       / 'mmddyy:     ', DATE MMDDYY.
*
** Date
*DATA DAT LIKE SY-DATUM VALUE '19980501'.
*WRITE: /, /'Ausgabe eines Datumsfeldes ohne Zusatz:'(004).
*WRITE: / 'type d:       ', DATE, / 'like sy-datum:', DAT.

ULINE.

** USING EDIT MASK
*WRITE: /'Ausgabe des Datumsfelds 19980501 mit'(003),
*       'USING EDIT MASK __-__-____ :'.
*WRITE /(10) DATE USING EDIT MASK '__-__-____'.

ULINE.

** LEFT-/RIGHT-JUSTIFIED
*DATA: CHAR(10) VALUE 'Hallo'.
*WRITE: /'Ausgabe eines CHAR-Feldes ...'(005).
*WRITE: /'... ohne'(006), 'RIGHT-JUSTIFIED:', CHAR.
*WRITE: /'... mit '(007), 'RIGHT-JUSTIFIED:', CHAR RIGHT-JUSTIFIED.
*
*DATA: INT TYPE I VALUE 42.
*WRITE: /, /'Ausgabe eines INT-Feldes ...'(008).
*WRITE: /'... ohne'(006), 'LEFT-JUSTIFIED:', INT.
*WRITE: /'... mit '(007), 'LEFT-JUSTIFIED:', INT LEFT-JUSTIFIED.
*WRITE: /'... mit '(007), 'CENTERED:      ', INT CENTERED.

ULINE.

** Position and length
*data: output(10) value '0123456789', pos type i value 14,
*      len type i value 6.
*write: 'Position und L nge einer Ausgabe:'(009).
*write: /'12(8):   ', 12(8) output.
*write: /'pos(len):', at pos(len) output.

ULINE.

** COLOR
*WRITE: /, /'farbige Ausgabe:'(010).
*WRITE: 'ROT'(011) COLOR COL_NEGATIVE, 'GELB'(012) COLOR COL_TOTAL,
*       'GR N'(013) COLOR COL_POSITIVE.

ULINE.

** CURRENCY
*TABLES SFLIGHT.
*DATA WA_SFLIGHT LIKE SFLIGHT.
*SELECT CARRID CONNID FLDATE PRICE CURRENCY FROM SFLIGHT
*       INTO CORRESPONDING FIELDS OF WA_SFLIGHT.
*       WRITE: / WA_SFLIGHT-CARRID,
*              WA_SFLIGHT-CONNID,
*              WA_SFLIGHT-FLDATE.
*       WRITE: WA_SFLIGHT-PRICE CURRENCY WA_SFLIGHT-CURRENCY,
*              WA_SFLIGHT-CURRENCY.
*ENDSELECT.
