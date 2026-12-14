*&---------------------------------------------------------------------*
*& Report  ZCARGO_UPDATE                                               *
*&                                                                     *
*&---------------------------------------------------------------------*
*& F llen der Felder CUSTOMID und DANGER_NO                            *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZCARGO_UPDATE            .

DATA: CARRID LIKE   ZCARGO-CARRID,
      CONNID LIKE   ZCARGO-CONNID,
      FLDATE LIKE   ZCARGO-FLDATE,
      CARGO_ID LIKE ZCARGO-CARGO_ID,
      CARGO_DESC LIKE ZCARGO-CARGO_DESC,
      CUSTOMER LIKE ZCARGO-CUSTNAME,
      DANGER_NO LIKE ZCARGO-DANGER_NO.

SELECT  CARRID CONNID FLDATE CARGO_ID CARGO_DESC
  FROM ZCARGO
   INTO (CARRID, CONNID, FLDATE, CARGO_ID, CARGO_DESC).

 CASE CARGO_DESC.
  WHEN 'KLEIDUNG'.
   DANGER_NO =  '           7'.
  WHEN 'PAPIER'.
   DANGER_NO =  '            '.
  WHEN 'SCHRAUBEN'.
   DANGER_NO = '            '.
  WHEN 'KOSMETIK'.
   DANGER_NO =  '            '.
  WHEN 'TIERE'.
   DANGER_NO =  '           5'.
  WHEN 'PFLANZEN' .
  DANGER_NO =  '            '.
  WHEN 'CHEMIKALIEN'.
   DANGER_NO =  '           2'.
 ENDCASE.

 SELECT SINGLE NAME FROM SCUSTOM  INTO (CUSTOMER)
   WHERE ID = CARGO_ID.
 UPDATE ZCARGO SET CUSTNAME = CUSTOMER
                   DANGER_NO = DANGER_NO
   WHERE CARRID =      CARRID
    AND     CONNID =      CONNID
    AND     FLDATE =      FLDATE
    AND     CARGO_ID =    CARGO_ID.

ENDSELECT.

IF SY-SUBRC = 0.
  WRITE 'UPDATE durchgef hrt'.
 ELSE.
WRITE 'FEHLER'.
ENDIF.
