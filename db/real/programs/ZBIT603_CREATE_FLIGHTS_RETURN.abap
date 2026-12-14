*&---------------------------------------------------------------------*
*& Report  ZBIT603_CREATE_FLIGHTS_RETURN                               *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZBIT603_CREATE_FLIGHTS_RETURN           .

DATA:
  wa_spfli TYPE spfli,
  wa_sflight TYPE sflight,
  wa_sflconn type sflconn,
  wa_sflconnpos type sflconnpos.


* 1. Eintrag NEW YORK - FRANKFURT

* 1. Verbindungen
SELECT SINGLE *
  FROM spfli
  INTO wa_spfli
  WHERE cityto = 'NEW YORK' AND
        cityfrom   = 'FRANKFURT'.

wa_spfli-airpfrom = 'JFK'.
wa_spfli-airpto   = 'FRA'.
wa_spfli-countryfr  = 'US'.
wa_spfli-countryto  = 'DE'.
wa_spfli-cityfrom = 'NEW YORK'.
wa_spfli-cityto   = 'FRANKFURT'.
wa_spfli-carrid = 'UA'.
wa_spfli-connid = '6000'.
wa_spfli-deptime = wa_spfli-deptime - 14400.
wa_spfli-arrtime = wa_spfli-arrtime - 14400.

modify spfli from wa_spfli.

*2. Fl ge
select single *
 from sflight
 into wa_Sflight
 where carrid = 'LH' and
       connid = '0400'.

 wa_sflight-carrid = wa_spfli-carrid.
 wa_sflight-connid = wa_spfli-connid.
 wa_sflight-seatsocc = 0.
 wa_sflight-price = wa_sflight-price + 200.
 wa_sflight-fldate = sy-datum + 3.

 modify sflight from wa_sflight.


* 3. m gliche Verbingungen
select single *
  from sflconn
  into wa_sflconn
  where agencynum = 00000110 and
        flconn = '0023'.

  wa_sflconn-flconn   = wa_spfli-connid.
  wa_sflconn-airpfrom = 'JFK'.
  wa_sflconn-airpto   = 'FRA'.
  wa_sflconn-deptime  = wa_spfli-deptime - 14400.
  wa_sflconn-arrtime  = wa_spfli-arrtime - 14400.
  wa_sflconn-distance = wa_sflconn-distance.
  wa_sflconn-distid   = wa_sflconn-distid.
  wa_sflconn-period   = wa_sflconn-period.
  wa_sflconn-countryfr = 'US'.
  wa_sflconn-countryto = 'DE'.
  wa_sflconn-cityfrom = 'NEW YORK'.
  wa_sflconn-cityto  =  'FRANKFURT'.


  modify sflconn from wa_sflconn.


* 4. Einfachverbindung - Pflege in SFLCONNPOS
select single *
  from sflconnpos
  into wa_sflconnpos
  where agencynum = 00000110 and
        flconn = '0023'.

  wa_sflconn-flconn = wa_spfli-connid.
  wa_sflconnpos-hop = 1.
  wa_sflconnpos-dayslater   = 0.
  wa_sflconnpos-carrid  = wa_spfli-carrid.
  wa_sflconnpos-connid  = wa_spfli-connid.

  modify sflconnpos from wa_sflconnpos.


* 2. Eintrag NEW YORK - FRANKFURT

SELECT SINGLE *
  FROM spfli
  INTO wa_spfli
  WHERE cityfrom = 'FRANKFURT' AND
        cityto   = 'NEW YORK'.

wa_spfli-airpfrom = 'JFK'.
wa_spfli-airpto   = 'FRA'.
wa_spfli-countryfr  = 'US'.
wa_spfli-countryto  = 'DE'.
wa_spfli-cityfrom = 'NEW YORK'.
wa_spfli-cityto   = 'FRANKFURT'.
wa_spfli-carrid = 'UA'.
wa_spfli-connid = '6001'.
wa_spfli-deptime = wa_spfli-deptime + 7200.
wa_spfli-arrtime = wa_spfli-arrtime + 7200.

modify spfli from wa_spfli.

*2. Fl ge
select single *
 from sflight
 into wa_Sflight
 where carrid = 'LH' and
       connid = '0400'.

 wa_sflight-carrid = wa_spfli-carrid.
 wa_sflight-connid = wa_spfli-connid.
 wa_sflight-seatsocc = 0.
 wa_sflight-price = wa_sflight-price + 100.
 wa_sflight-fldate = sy-datum + 3.

 modify sflight from wa_sflight.


* 3. m gliche Verbingungen
select single *
  from sflconn
  into wa_sflconn
  where agencynum = 00000110 and
        flconn = '0023'.

  wa_sflconn-cityfrom = 'NEW YORK'.
  wa_sflconn-cityto  =  'FRANKFURT'.
  wa_sflconn-airpfrom = 'JFK'.
  wa_sflconn-flconn   = wa_spfli-connid.
  wa_sflconn-airpto   = 'FRA'.
  wa_sflconn-deptime  = wa_spfli-deptime + 7200.
  wa_sflconn-arrtime  = wa_spfli-arrtime + 7200.
  wa_sflconn-distance = wa_sflconn-distance.
  wa_sflconn-distid   = wa_sflconn-distid.
  wa_sflconn-period   = wa_sflconn-period.
  wa_sflconn-countryfr = 'US'.
  wa_sflconn-countryto = 'DE'.

  modify sflconn from wa_sflconn.


* 4. Einfachverbindung - Pflege in SFLCONNPOS
select single *
  from sflconnpos
  into wa_sflconnpos
  where agencynum = 00000110 and
        flconn = '0023'.

  wa_sflconnpos-hop = 1.
  wa_sflconnpos-flconn   = wa_spfli-connid.
  wa_sflconnpos-dayslater   = 0.
  wa_sflconnpos-carrid  = wa_spfli-carrid.
  wa_sflconnpos-connid  = wa_spfli-connid.

  modify sflconnpos from wa_sflconnpos.

* 3. Eintrag NEW YORK - FRANKFURT

* 1. Verbindungen
SELECT SINGLE *
  FROM spfli
  INTO wa_spfli
  WHERE cityto = 'NEW YORK' AND
        cityfrom   = 'FRANKFURT'.

wa_spfli-airpfrom = 'JFK'.
wa_spfli-airpto   = 'FRA'.
wa_spfli-countryfr  = 'US'.
wa_spfli-countryto  = 'DE'.
wa_spfli-cityfrom = 'NEW YORK'.
wa_spfli-cityto   = 'FRANKFURT'.
wa_spfli-carrid = 'AA'.
wa_spfli-connid = '6002'.
wa_spfli-deptime = wa_spfli-deptime + 14400.
wa_spfli-arrtime = wa_spfli-arrtime + 14400.

modify spfli from wa_spfli.

*2. Fl ge
select single *
 from sflight
 into wa_Sflight
 where carrid = 'LH' and
       connid = '0400'.

 wa_sflight-carrid = wa_spfli-carrid.
 wa_sflight-connid = wa_spfli-connid.
 wa_sflight-seatsocc = 0.
 wa_sflight-price = wa_sflight-price + 200.
 wa_sflight-fldate = sy-datum + 3.

 modify sflight from wa_sflight.


* 3. m gliche Verbingungen
select single *
  from sflconn
  into wa_sflconn
  where agencynum = 00000110 and
        flconn = '0023'.

  wa_sflconn-flconn   = wa_spfli-connid.
  wa_sflconn-airpfrom = 'JFK'.
  wa_sflconn-airpto   = 'FRA'.
  wa_sflconn-deptime  = wa_spfli-deptime + 14400.
  wa_sflconn-arrtime  = wa_spfli-arrtime + 14400.
  wa_sflconn-distance = wa_sflconn-distance.
  wa_sflconn-distid   = wa_sflconn-distid.
  wa_sflconn-period   = wa_sflconn-period.
  wa_sflconn-countryfr = 'US'.
  wa_sflconn-countryto = 'DE'.
  wa_sflconn-cityfrom = 'NEW YORK'.
  wa_sflconn-cityto  =  'FRANKFURT'.


  modify sflconn from wa_sflconn.


* 4. Einfachverbindung - Pflege in SFLCONNPOS
select single *
  from sflconnpos
  into wa_sflconnpos
  where agencynum = 00000110 and
        flconn = '0023'.

  wa_sflconn-flconn = wa_spfli-connid.
  wa_sflconnpos-hop = 1.
  wa_sflconnpos-dayslater   = 0.
  wa_sflconnpos-carrid  = wa_spfli-carrid.
  wa_sflconnpos-connid  = wa_spfli-connid.

  modify sflconnpos from wa_sflconnpos.


* 4. Eintrag NEW YORK - FRANKFURT

SELECT SINGLE *
  FROM spfli
  INTO wa_spfli
  WHERE cityfrom = 'FRANKFURT' AND
        cityto   = 'NEW YORK'.

wa_spfli-airpfrom = 'JFK'.
wa_spfli-airpto   = 'FRA'.
wa_spfli-countryfr  = 'US'.
wa_spfli-countryto  = 'DE'.
wa_spfli-cityfrom = 'NEW YORK'.
wa_spfli-cityto   = 'FRANKFURT'.
wa_spfli-carrid = 'BA'.
wa_spfli-connid = '6003'.
wa_spfli-deptime = wa_spfli-deptime - 7200.
wa_spfli-arrtime = wa_spfli-arrtime - 7200.

modify spfli from wa_spfli.

*2. Fl ge
select single *
 from sflight
 into wa_Sflight
 where carrid = 'LH' and
       connid = '0400'.

 wa_sflight-carrid = wa_spfli-carrid.
 wa_sflight-connid = wa_spfli-connid.
 wa_sflight-seatsocc = 0.
 wa_sflight-price = wa_sflight-price + 100.
 wa_sflight-fldate = sy-datum + 3.

 modify sflight from wa_sflight.


* 3. m gliche Verbingungen
select single *
  from sflconn
  into wa_sflconn
  where agencynum = 00000110 and
        flconn = '0023'.

  wa_sflconn-airpfrom = 'JFK'.
  wa_sflconn-flconn   = wa_spfli-connid.
  wa_sflconn-airpto   = 'FRA'.
  wa_sflconn-deptime  = wa_spfli-deptime - 7200.
  wa_sflconn-arrtime  = wa_spfli-arrtime - 7200.
  wa_sflconn-distance = wa_sflconn-distance.
  wa_sflconn-distid   = wa_sflconn-distid.
  wa_sflconn-period   = wa_sflconn-period.
  wa_sflconn-countryfr = 'US'.
  wa_sflconn-countryto = 'DE'.
  wa_sflconn-cityfrom = 'NEW YORK'.
  wa_sflconn-cityto  =  'FRANKFURT'.


  modify sflconn from wa_sflconn.


* 4. Einfachverbindung - Pflege in SFLCONNPOS
select single *
  from sflconnpos
  into wa_sflconnpos
  where agencynum = 00000110 and
        flconn = '0023'.

  wa_sflconnpos-hop = 1.
  wa_sflconnpos-flconn   = wa_spfli-connid.
  wa_sflconnpos-dayslater   = 0.
  wa_sflconnpos-carrid  = wa_spfli-carrid.

  modify sflconnpos from wa_sflconnpos.
