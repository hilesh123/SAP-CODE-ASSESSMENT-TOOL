*&---------------------------------------------------------------------*
*& Report  ZAH_STRUKTUR                                                *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zah_struktur.

TYPES:
  BEGIN OF ty_flug,
    belegte_plaetze(2) TYPE p,
    flugzeug_farbe(12),
  END OF ty_flug.

DATA:
  BEGIN OF wa_booking_info,
    carrid    TYPE sbook-carrid,
    connid    TYPE sbook-connid,
    fldate    TYPE sbook-fldate,
    bookid    TYPE sbook-bookid,
    smoker    TYPE sbook-smoker,
    agencynum TYPE sbook-agencynum,
    flug      TYPE ty_flug,
  END OF wa_booking_info.



SELECT SINGLE *
  FROM sbook
  INTO corresponding fields of wa_booking_info.


wa_booking_info-flug-belegte_plaetze = 12.
wa_booking_info-flug-flugzeug_farbe = 'Rot'.

IF sy-dbcnt = 1.
* IF sy-dbcnt EQ 1.
*if sy-subrc = 0.
*if not sy-subrc <> 0.

  WRITE:
    wa_booking_info-carrid,
    wa_booking_info-connid,
    wa_booking_info-fldate,
    wa_booking_info-bookid,
    wa_booking_info-smoker,
    wa_booking_info-agencynum,
    wa_booking_info-flug-belegte_plaetze,
    wa_booking_info-flug-flugzeug_farbe.
ENDIF.






** dynamische Variante
*SKIP 4.
*FIELD-SYMBOLS:
*  <fs_component> TYPE ANY.
*DO.
*  ASSIGN COMPONENT sy-index
*    OF STRUCTURE wa_booking_info TO <fs_component>.
*  IF sy-subrc NE 0.
*    EXIT.
*  ENDIF.
*  WRITE: <fs_component>.
*ENDDO.
