REPORT  ych_d08b_ialiste_hide_buffer MESSAGE-ID ychmsg LINE-SIZE 500.
*       Interaktive Liste, Demo HIDE-Buffer
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA:  itab0  TYPE TABLE OF scarr,
       aber0  LIKE LINE  OF itab0.

DATA:  itab1  TYPE TABLE OF spfli,
       aber1  LIKE LINE  OF itab1.

DATA:  itab2  TYPE TABLE OF sflight,
       aber2  LIKE LINE  OF itab2.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
*Eingabe
  SELECT * FROM scarr   INTO TABLE itab0.
  SELECT * FROM spfli   INTO TABLE itab1.
  SELECT * FROM sflight INTO TABLE itab2.

*Ausgabe Grundliste Stufe 0
  WRITE:/ 'Listebene', sy-lsind, '   (Grundliste)'.
  ULINE.

  LOOP AT itab0 INTO aber0.
    WRITE:/ 'WRITE:', aber0-carrid, aber0-carrname.
    WRITE:50 sy-vline, 'HIDE(aber0):', aber0.
    HIDE: aber0.
  ENDLOOP.

*================================================================
AT LINE-SELECTION.
  CASE sy-lsind.
*Ausgabe Verzweigungsliste Stufe 1
    WHEN 1.
      WRITE:/ 'Listebene', sy-lsind.
      WRITE:/ 'aus HIDE-Buffer Ebene:', sy-listi,
              ' zur ck in aber0: ', aber0.
      ULINE.

      LOOP AT itab1 INTO aber1 WHERE carrid = aber0-carrid.
        WRITE:/  'WRITE:', aber1-carrid, aber1-connid,
                 aber1-cityfrom, aber1-cityto.
        WRITE:50 sy-vline, 'HIDE(aber1):',
              aber1-MANDT,
              aber1-CARRID,
              aber1-CONNID,
              aber1-COUNTRYFR,
              aber1-CITYFROM,
              aber1-AIRPFROM,
              aber1-COUNTRYTO,
              aber1-CITYTO,
              aber1-AIRPTO,
              aber1-FLTIME,
              aber1-DEPTIME,
              aber1-ARRTIME,
              aber1-DISTANCE,
              aber1-DISTID,
              aber1-FLTYPE,
              aber1-PERIOD.
        HIDE: aber1.
      ENDLOOP.

*----------------------------------------------------------------
*Ausgabe Verzweigungsliste Stufe 2
    WHEN 2.
      WRITE:/ 'Listebene', sy-lsind.
      WRITE:/ 'aus HIDE-Buffer Ebene:', sy-listi,
              ' zur ck in aber1: ', aber1-MANDT,
              aber1-CARRID,
              aber1-CONNID,
              aber1-COUNTRYFR,
              aber1-CITYFROM,
              aber1-AIRPFROM,
              aber1-COUNTRYTO,
              aber1-CITYTO,
              aber1-AIRPTO,
              aber1-FLTIME,
              aber1-DEPTIME,
              aber1-ARRTIME,
              aber1-DISTANCE,
              aber1-DISTID,
              aber1-FLTYPE,
              aber1-PERIOD.
      ULINE.

      LOOP AT itab2 INTO aber2 WHERE carrid = aber1-carrid
                                 AND connid = aber1-connid.
        WRITE:/ 'WRITE:', aber2-carrid, aber2-connid, aber2-fldate,
                          aber2-seatsmax, aber2-seatsocc.
        WRITE:50 sy-vline, 'HIDE(aber2):',
              aber2-MANDT,
              aber2-CARRID,
              aber2-CONNID,
              aber2-FLDATE,
              aber2-PRICE,
              aber2-CURRENCY,
              aber2-PLANETYPE,
              aber2-SEATSMAX,
              aber2-SEATSOCC,
              aber2-PAYMENTSUM,
              aber2-SEATSMAX_B,
              aber2-SEATSOCC_B,
              aber2-SEATSMAX_F,
              aber2-SEATSOCC_F.
        HIDE: aber2.
      ENDLOOP.

*----------------------------------------------------------------
    WHEN OTHERS.
      WRITE:/ 'Listebene', sy-lsind.
      WRITE:/ 'aus HIDE-Buffer Ebene:', sy-listi,
              ' zur ck in aber2: ',
              aber2-MANDT,
              aber2-CARRID,
              aber2-CONNID,
              aber2-FLDATE,
              aber2-PRICE,
              aber2-CURRENCY,
              aber2-PLANETYPE,
              aber2-SEATSMAX,
              aber2-SEATSOCC,
              aber2-PAYMENTSUM,
              aber2-SEATSMAX_B,
              aber2-SEATSOCC_B,
              aber2-SEATSMAX_F,
              aber2-SEATSOCC_F.
      ULINE.
  ENDCASE.
