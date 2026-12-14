REPORT ZGK_LO510_ZEITSTEMPEL .


* Bespiel zum Ver ndern von Bestellungen (Bestelldatum, Lieferdatum)
* f r den Kurs LO510.


* Wenn die Bestellungen und Wareneinbuchungen f r den CATT ZT_LO510_03
* im Master angelegt und die Datumsangaben mit diesem Report
* ge ndert w rden, m ssten nur noch die Namen der Eink ufergruppen
*  ber den CATT ge ndert werden.
*
* ME21: Belegdatum wird in EKKO,
*       Lieferdatum wird in EKET,
*       Sp t. WE-Datum in EKPO
*       gepflegt.
*
* MB1C: Belegdatum und Buchungsdatum wird in MKPF gepflegt.

tables: EKET,
        EKKO,
        EKPO,
        MKPF.


*  ndern Bestelldatum (alle Bestellungen)'

select * from EKKO where EBELN between '415101-01' and '415108-30'.


  EKKO-BEDAT = SY-DATUM.
  EKKO-AEDAT = SY-DATUM.

  MODIFY EKKO.

Endselect.

*  ndern Lieferdatum f r Bestellungen 415101-01 bis 415103-30 und
* 415105-01 und 415108-30.

select * from EKET where EBELN between '415101-01' and '415103-30'.
*    EKET-BEDAT = SY-DATUM.
  EKET-EINDT = SY-DATUM + '14'.
  EKET-SLFDT = SY-DATUM + '14'.
  modify EKET.
endselect.

select * from EKET where EBELN between '415105-01' and '415109-30'.
*    EKET-BEDAT = SY-DATUM.
  EKET-EINDT = SY-DATUM + '14'.
  EKET-SLFDT = SY-DATUM + '14'.

  modify EKET.
endselect.


*  ndern Lieferdatum f r Bestellungen 415104-01 bis 415104-30
* (1.Position)

select * from EKET where EBELN between '415104-01' and '415104-30' and
EBELP = 10.

*    EKET-BEDAT = SY-DATUM.
  EKET-EINDT = SY-DATUM.
  EKET-SLFDT = SY-DATUM.

  modify EKET.
endselect.

*  ndern Lieferdatum f r Bestellungen 415104-01 bis 415104-30
* (2.Position)

select * from EKET where EBELN between '415104-01' and '415104-30' and
EBELP = 20.

  EKET-EINDT = SY-DATUM - '14'.
  EKET-SLFDT = SY-DATUM - '14'.

  modify EKET.
endselect.

*  nderung Sp t. WE-Datum f r 415104-01 bis 415104-30
* (2. Position).

select * from EKPO where EBELN between '415104-01' and '415104-30' and
EBELP = 20.

  EKPO-LEWED = SY-DATUM - '3'.
  modify EKPO.
endselect.


*  ndern des Belegdatums und des Buchungsdatum f r Wareneinbuchung
* beispielhaft f r drei Materialbelege auf 2 Tage vor SY-DATUM.

select * from MKPF where MBLNR between '4900000306' and '4900000308'.

  MKPF-BLDAT = SY-DATUM - '2'.
  MKPF-BUDAT = SY-DATUM - '2'.

  modify MKPF.

endselect.

*
