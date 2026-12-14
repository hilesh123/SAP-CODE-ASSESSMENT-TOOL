REPORT  zah_subquery.
DATA:
      gs_scarr TYPE scarr,
      gs_spfli TYPE spfli,
      gs_sflight TYPE sflight.

START-OF-SELECTION.
***********************************************************************
  SELECT *
  FROM spfli
  INTO gs_spfli
  WHERE carrid = (
  SELECT carrid FROM scarr WHERE carrname = 'Lufthansa' ).
    WRITE: / gs_spfli-carrid, gs_spfli-connid.
  ENDSELECT.

  ULINE.

***********************************************************************
*SELECT *
*  FROM spfli
*  INTO gs_spfli
*  WHERE carrid = (
*  select CARRID FROM scarr WHERE currcode = 'EUR' ).
*  "carrname = 'Lufthansa' ).
*  WRITE: / gs_spfli-carrid, gs_spfli-connid.
*ENDSELECT.
*

***********************************************************************
* ALL/ANY/SOME
*  SELECT *
*    FROM spfli
*    INTO gs_spfli
*    WHERE carrid = some (
*    SELECT carrid FROM scarr WHERE currcode = 'EUR' ).
*    "carrname = 'Lufthansa' ).
*    WRITE: / gs_spfli-carrid, gs_spfli-connid.
*  ENDSELECT.
*
*  ULINE.

***********************************************************************
** Durch das EXISTS ist es m glich, die treibende DB-Tabelle mit
** beliebigen Feldern der 2. DB-Tabelle zu verkn pfen.
** Ohne EXISTS steht die subquery nur als rechter Operator innerhalb
** eines Vergleichs zu einem einzelnen Feld der treibenden DB.
** Performance-Vorteil gege ber Join!
** Verneinung m glich
*  SELECT *
*    FROM scarr
*    INTO gs_scarr
*    WHERE EXISTS (
*      SELECT carrid FROM sbook WHERE
*        carrid = scarr~carrid AND
*        forcurkey = scarr~currcode
*    ).
*    WRITE: / gs_scarr-carrid, gs_scarr-carrname, gs_scarr-currcode.
*  ENDSELECT.
*
*  ULINE.
*
***********************************************************************
** Subquery in Kombination mit Aggregatfunktion
*** Nur die SFLIGHT-Eintr ge, f r die mind. 40 Raucher gebucht haben
*  SELECT carrid connid fldate seatsmax seatsocc seatsocc_b seatsocc_f
*   FROM sflight
*   INTO CORRESPONDING FIELDS OF gs_sflight
*   WHERE EXISTS (
*     SELECT COUNT( * )
*      FROM sbook
*      WHERE sflight~carrid = sbook~carrid AND
*            sflight~connid = sbook~connid AND
*            sflight~fldate = sbook~fldate
*            AND smoker = 'X'
*            HAVING COUNT( * ) > 40
*  ).
*    WRITE: / gs_sflight-carrid,
*            gs_sflight-connid,
*            gs_sflight-fldate,
*            gs_sflight-seatsmax,
*            gs_sflight-seatsocc,
*            gs_sflight-seatsocc_b,
*            gs_sflight-seatsocc_f.
*  ENDSELECT.
