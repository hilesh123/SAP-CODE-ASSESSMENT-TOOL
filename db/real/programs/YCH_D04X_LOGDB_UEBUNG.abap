REPORT  ych_d04x_logdb_uebung LINE-SIZE 83.
*       Logische Datenbank,  bung
*Hnweis==========================================================
* Analysieren Sie das nachfolgende Programm und erweitern Sie es
* bitte um Funktionen f r logische Datenbanken zun chst f r die
*  bung 1 und dann f r die  bung 2.
* Die konkrete Aufgabenstellung entnehmen Sie bitte aus dem
* Schulungsordner Kapitel 04:
*     bung 1 (LDB1) ab Seite 4-18 ab Aufgabe 1-1-1
*     bung 2 (LDB2) ab Seite 4-19 ab Aufgabe 2-1-1
*
* Ein kleiner Teil der Aufgaben ist bereits gel st.
* In den Programm-Eigenschaften wurde die logische Datendank F1S
* bereits zugewiesen.

*Datendefinitionen===============================================
*LDB-Schnittstelle
NODES:  spfli, sflight, sbook.

*Arbeitsfelder
DATA    free_seats TYPE sflight-seatsocc.

*Verarbeitungsanweisungen========================================
INITIALIZATION.
  carrid-sign   = 'I'.
  carrid-option = 'EQ'.
  carrid-low    = 'LH'.
  APPEND carrid.

  fldate-sign   = 'I'.
  fldate-option = 'BT'.
  fldate-low    = sy-datum - 30.
  fldate-high   = sy-datum.
  APPEND fldate.

*----------------------------------------------------------------
GET spfli.
  FORMAT COLOR COL_HEADING.
  WRITE:/ sy-vline,
          spfli-carrid,
          spfli-connid,

          AT sy-linsz sy-vline.
*----------------------------------------------------------------
GET sflight.
  FORMAT COLOR COL_NORMAL.
  WRITE:/ sy-vline,
          sflight-fldate,

          AT sy-linsz sy-vline.
*----------------------------------------------------------------
GET sbook.
  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
  WRITE:/ sy-vline,
          sbook-bookid,

          AT sy-linsz sy-vline.
