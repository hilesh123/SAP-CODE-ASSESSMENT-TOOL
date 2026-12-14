* Die Kopiervorlage enth lt ein Selektionsbild, auf dem das K rzel
* einer Fluggesellschaft eingetragen werden kann. Zu dieser werden
* dann von der DB-Tabelle SBOOK alle Buchungen gelesen und hiervon die
* Schl sselfelder (CARRID, CONNID, FLDATE, BOOKID) ausgegeben.
* Ihre Aufgabe: Optimieren Sie Datenselektion und Ausgabe.
*
* Damit Sie Ihre Performance-Verbesserungen nachvollziehen k nnen,
* berechnet das Programm automatisch die f r Dateneselektion und
* Listenerstellung ben tigte Zeit.

REPORT  zah_wdh_select_vorlage.

* Die folgenden drei Datenobjekte sind f r Messung und Anzeige der
* ben tigten Zeit. An diesem Coding nichts  ndern!
* Do not change the following lines
DATA:
  gv_line TYPE sy-linno,
  gv_time TYPE i.

* Ab hier k nnen und sollten Sie Ver nderungen vornehmen:
* Implement your changes here:
DATA:
  gs_sbook TYPE sbook.
PARAMETERS:
  pa_car TYPE sbook-carrid VALUE CHECK DEFAULT 'AA'.

GET RUN TIME FIELD gv_time.
SELECT *
  FROM sbook
  INTO gs_sbook.
  IF gs_sbook-carrid = pa_car.
    WRITE:
      / gs_sbook-carrid,
        gs_sbook-connid,
        gs_sbook-fldate,
        gs_sbook-bookid.
  ENDIF.
ENDSELECT.


* Befehle zum Messen und Ausgeben der ben tigten Zeit.
* An diesem Coding nichts  ndern!
* Do not change the following lines
GET RUN TIME FIELD gv_time.
SKIP.
FORMAT COLOR COL_NEGATIVE.
gv_line = sy-linno - sy-srows + 2.
SCROLL LIST TO FIRST PAGE LINE gv_line.
WRITE: / 'Ben tigte Zeit in Mikrosekunden:'(001), gv_time.
