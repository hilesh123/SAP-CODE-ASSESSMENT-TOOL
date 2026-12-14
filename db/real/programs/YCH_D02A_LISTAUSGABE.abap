REPORT  ych_de1_listaufbereitung MESSAGE-ID ychmsg
                                 LINE-SIZE 100
                                 LINE-COUNT 20(1)
                                 NO STANDARD PAGE HEADING.
*       Listenaufbereitung, Befehle
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA           itab    TYPE TABLE OF ychstruk_flugauswert.
DATA           iber    LIKE LINE  OF itab.

*GUI-Schnittstelle
INCLUDE <list>.

SELECT-OPTIONS flugges FOR  iber-carrid DEFAULT 'LH'.
SELECT-OPTIONS flugnum FOR  iber-connid.

*Arbeitsfelder
CONSTANTS:     col1    TYPE i VALUE 01,
               col2    TYPE i VALUE 07,
               col3    TYPE i VALUE 16,
               col4    TYPE i VALUE 28,
               col5    TYPE i VALUE 46,
               col6    TYPE i VALUE 58,
               col7    TYPE i VALUE 88.

*Ereignisverarbeitung============================================
AT SELECTION-SCREEN.
* Pr fung
  SELECT SINGLE * FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF iber
         WHERE carrid IN flugges
           AND connid IN flugnum.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten'.
  ENDIF.
  NEW-PAGE LINE-SIZE 100 LINE-COUNT 20.

*----------------------------------------------------------------
START-OF-SELECTION.
* Eingabe
  SELECT carrid connid fldate planetype producer
         seatsmax seatsocc
         FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid IN flugges
           AND connid IN flugnum.

*Verarbeitung
  LOOP AT itab INTO iber.
    iber-prozent = iber-seatsocc * 100 / iber-seatsmax.
    iber-seatsfree = iber-seatsmax - iber-seatsocc.
    MODIFY itab FROM iber.
  ENDLOOP.
  SORT itab BY prozent fldate.

*Ausgabe
  LOOP AT itab INTO iber.
    NEW-LINE.
    WRITE: AT col1 sy-vline,
                   icon_ws_plane AS ICON,
           AT col2 sy-vline,
                   iber-carrid    COLOR COL_KEY NO-GAP,
                   iber-connid    COLOR COL_KEY,
           AT col3 sy-vline,
                   iber-fldate    COLOR COL_KEY,
           AT col4 sy-vline,
                   iber-planetype COLOR COL_NORMAL,
                   iber-producer  COLOR COL_NORMAL,
           AT col5 sy-vline,
                   iber-seatsmax  COLOR COL_NORMAL,
           AT col6 sy-vline,
                   iber-seatsocc  COLOR COL_NORMAL,
                   iber-prozent   COLOR COL_NORMAL.

    IF iber-prozent > 95.
      WRITE icon_green_light AS ICON.
    ELSEIF iber-prozent > 30.
      WRITE icon_yellow_light AS ICON.
    ELSE.
      WRITE icon_red_light AS ICON.
    ENDIF.
    IF iber-prozent < 15.
      WRITE sym_left_hand AS SYMBOL.
    ENDIF.

    WRITE: AT col7 sy-vline,
                   iber-seatsfree COLOR COL_NORMAL,
           AT sy-linsz sy-vline.
  ENDLOOP.
  ULINE.
  SCROLL LIST TO FIRST PAGE.
*----------------------------------------------------------------
TOP-OF-PAGE.
*  berschriften
  SET TITLEBAR 'TITEL' WITH 'Flugauslastung'(001).
  ULINE.
  FORMAT COLOR COL_HEADING.
  WRITE: AT 01   sy-vline, sy-datum,
         AT 46   'Flugdaten'(002),
         AT 88   'Blatt'(003), sy-pagno,
         AT sy-linsz sy-vline.
  ULINE.
  FORMAT COLOR COL_HEADING INTENSIFIED OFF.
  WRITE: AT col1 sy-vline,
         AT col2 sy-vline, 'Flugnr.'(004),
         AT col3 sy-vline, 'Flugdatum'(005),
         AT col4 sy-vline, 'Flugzeug'(006), ' Herst.'(007),
         AT col5 sy-vline, 'Kapazit t'(008),
         AT col6 sy-vline, ' Belegung'(009), ' Auslastung'(010),
         AT col7 sy-vline, '    Freie'(011),
         AT sy-linsz sy-vline.
  ULINE.
  SET LEFT SCROLL-BOUNDARY COLUMN col4.

END-OF-PAGE.
  ULINE.
