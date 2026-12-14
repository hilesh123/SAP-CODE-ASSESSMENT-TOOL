REPORT  ych_b04_00_daten_kundenauftrag LINE-SIZE 100
                                       NO STANDARD PAGE HEADING.
*       Datenbeschaffung, Kundenauftragsdaten mittels View
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA           itab    TYPE TABLE OF ychstruk_kdauf2.
DATA           aber    LIKE LINE  OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS belegnr FOR  aber-vbeln.

*Arbeitsfelder
DATA           alt     LIKE aber-vbeln.

*Verarbeitungsanweisungen========================================
*Eingabe
AT SELECTION-SCREEN.
  SELECT * FROM ychview_kdauf2
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE spras =  'D'
           AND vbeln IN belegnr.

*Ausgabe
END-OF-SELECTION.
  LOOP AT itab INTO aber.
    IF aber-vbeln NE alt.
      ULINE.                           "Kopfzeile mit Kundendaten
      WRITE: 01 aber-vbeln,
             12 aber-kunnr,
             25 aber-name1, aber-ort01.
      SKIP.
      alt = aber-vbeln.
    ENDIF.

    NEW-LINE.                      "Postenzeile mit Materialdaten
    WRITE: 01 aber-posnr,
           12 aber-matnr,
           25 aber-maktx,
              aber-kwmeng UNIT aber-vrkme,
              aber-vrkme.
  ENDLOOP.

TOP-OF-PAGE.
  ULINE.
  WRITE: 01 'Belegnr.',
         12 'Kundennr',
         25 'Kundenname',
         61 'Kundenort'.
  NEW-LINE.
  WRITE: 01 'Posnr.',
         12 'Materialnr.',
         25 'Materialbezeichnung',
         75 'Auftragsmenge'.
