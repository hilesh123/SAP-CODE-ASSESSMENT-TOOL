REPORT  zah_sflight00_for_update.
DATA:
  anzahl TYPE i VALUE 5000000,
  perc   TYPE i,
  remain TYPE i,
  text(3),
  wa_sflight00 TYPE sflight00.

SELECT SINGLE FOR UPDATE *
  FROM sflight00
  INTO wa_sflight00
  WHERE carrid = 'LH' AND
        connid = '0400' AND
        fldate = '20040128'.



DO anzahl TIMES.
  remain = ( sy-index - 1 ) MOD  ( anzahl / 5 ).
  IF remain = 0.
    perc = sy-index * 100 / anzahl.
    text = perc.
    text+2 = '%'.
    CALL FUNCTION 'SAPGUI_PROGRESS_INDICATOR'
         EXPORTING
              percentage = perc
              text       = text.
  ENDIF.
ENDDO.
