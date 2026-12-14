REPORT  ych_dj2_ialiste_hide_buffer MESSAGE-ID ychmsg LINE-SIZE 500.
*       Interaktive Liste, Demo HIDE-Buffer
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA:  itab1  TYPE TABLE OF scarr,
       aber1  LIKE LINE  OF itab1.

DATA:  itab2  TYPE TABLE OF spfli,
       aber2  LIKE LINE  OF itab2.

DATA:  itab3  TYPE TABLE OF sflight,
       aber3  LIKE LINE  OF itab3.

*Verarbeitungsanweisungen========================================
LOAD-OF-PROGRAM.
  SELECT * FROM scarr   INTO TABLE itab1.
  SELECT * FROM spfli   INTO TABLE itab2.
  SELECT * FROM sflight INTO TABLE itab3.

END-OF-SELECTION.
  WRITE:/ 'Listebene', sy-lsind, '   (Grundliste)'.
  ULINE.

  LOOP AT itab1 INTO aber1.
    WRITE:/ 'WRITE:', aber1-carrid, aber1-carrname.
    WRITE:50 sy-vline, 'HIDE(aber1):', aber1.
    HIDE: aber1.
  ENDLOOP.

*================================================================
AT LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      WRITE:/ 'Listebene', sy-lsind.
      WRITE:/ 'aus HIDE-Buffer Ebene:', sy-listi,
              ' zur ck in aber1: ', aber1.
      ULINE.

      LOOP AT itab2 INTO aber2 WHERE carrid = aber1-carrid.
        WRITE:/  'WRITE:', aber2-carrid, aber2-connid,
                 aber2-cityfrom, aber2-cityto.
        WRITE:50 sy-vline, 'HIDE(aber2):',
               aber2-MANDT,
               aber2-CARRID,
               aber2-CONNID,
               aber2-COUNTRYFR,
               aber2-CITYFROM,
               aber2-AIRPFROM,
               aber2-COUNTRYTO,
               aber2-CITYTO,
               aber2-AIRPTO,
               aber2-FLTIME,
               aber2-DEPTIME,
               aber2-ARRTIME,
               aber2-DISTANCE,
               aber2-DISTID,
               aber2-FLTYPE,
               aber2-PERIOD.
        HIDE: aber2.
      ENDLOOP.

*----------------------------------------------------------------
    WHEN 2.
      WRITE:/ 'Listebene', sy-lsind.
      WRITE:/ 'aus HIDE-Buffer Ebene:', sy-listi,
              ' zur ck in aber2: ', aber2-MANDT,
               aber2-CARRID,
               aber2-CONNID,
               aber2-COUNTRYFR,
               aber2-CITYFROM,
               aber2-AIRPFROM,
               aber2-COUNTRYTO,
               aber2-CITYTO,
               aber2-AIRPTO,
               aber2-FLTIME,
               aber2-DEPTIME,
               aber2-ARRTIME,
               aber2-DISTANCE,
               aber2-DISTID,
               aber2-FLTYPE,
               aber2-PERIOD.
      ULINE.

      LOOP AT itab3 INTO aber3 WHERE carrid = aber2-carrid
                                 AND connid = aber2-connid.
        WRITE:/ 'WRITE:', aber3-carrid, aber3-connid, aber3-fldate,
                          aber3-seatsmax, aber3-seatsocc.
        WRITE:50 sy-vline, 'HIDE(aber3):',
               aber3-MANDT,
               aber3-CARRID,
               aber3-CONNID,
               aber3-FLDATE,
               aber3-PRICE,
               aber3-CURRENCY,
               aber3-PLANETYPE,
               aber3-SEATSMAX,
               aber3-SEATSOCC,
               aber3-PAYMENTSUM,
               aber3-SEATSMAX_B,
               aber3-SEATSOCC_B,
               aber3-SEATSMAX_F,
               aber3-SEATSOCC_F.
        HIDE: aber3.
      ENDLOOP.

*----------------------------------------------------------------
    WHEN OTHERS.
      WRITE:/ 'Listebene', sy-lsind.
      WRITE:/ 'aus HIDE-Buffer Ebene:', sy-listi,
              ' zur ck in aber3: ', aber3-MANDT,
               aber3-CARRID,
               aber3-CONNID,
               aber3-FLDATE,
               aber3-PRICE,
               aber3-CURRENCY,
               aber3-PLANETYPE,
               aber3-SEATSMAX,
               aber3-SEATSOCC,
               aber3-PAYMENTSUM,
               aber3-SEATSMAX_B,
               aber3-SEATSOCC_B,
               aber3-SEATSMAX_F,
               aber3-SEATSOCC_F.
      ULINE.
  ENDCASE.
