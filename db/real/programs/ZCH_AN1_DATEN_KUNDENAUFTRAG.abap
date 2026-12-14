REPORT  ych_an1_daten_kundenauftrag MESSAGE-ID ychmsg
                                    LINE-SIZE 100
                                    NO STANDARD PAGE HEADING.
*       Kundenauftrag, Datenbeschaffung mittels View
*Datendefinitionen=============================================
*DB-Schnittstelle
DATA    itab  TYPE TABLE OF ychstruk_kdauf2.
DATA    aber  LIKE LINE OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS belegnr FOR aber-vbeln.

*Arbeitsfelder
DATA    alt   LIKE aber-vbeln.

*Verarbeitungsanweisungen======================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_kdauf2
         INTO CORRESPONDING FIELDS OF aber
         WHERE vbeln IN belegnr.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

START-OF-SELECTION.
*Eingabe
  SELECT *
         FROM ychview_kdauf2
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE vbeln IN belegnr.

*Ausgabe
  LOOP AT itab INTO aber.
    IF aber-vbeln NE alt.

*Kopfzeile mit Kundendaten
      ULINE.
      WRITE: 01 aber-vbeln,
             12 aber-kunnr,
             25 aber-name1, aber-ort01.
      SKIP.
      alt = aber-vbeln.
    ENDIF.

*Postenzeile mit Materialdaten
    NEW-LINE.
    WRITE: 01 aber-posnr,
           12 aber-matnr,
           25 aber-maktx,
              aber-kwmeng UNIT aber-vrkme,
              aber-vrkme.
  ENDLOOP.

TOP-OF-PAGE.
*Spalten berschrift
  ULINE.
  WRITE: 01 'Belegnr',
         12 'Kundennr',
         25 'Kundenname',
         61 'Kundenort'.
  NEW-LINE.
  WRITE: 01 'Posnr',
         12 'Materialnr',
         25 'Materialbezeichnung',
         75 'Auftragsmenge'.
