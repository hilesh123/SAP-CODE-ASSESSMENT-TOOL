REPORT  ych_b07_00_form_routinen MESSAGE-ID ychmsg LINE-SIZE 150.
*       FORM-Routinen
*Datendefinitionen===============================================
DATA    n     TYPE i.
DATA    p(30) TYPE c.


*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
  n = 1. p = 'YCH_B07_05_FORM_OHNE'.          WRITE:/ p. HIDE: n.
  n = 2. p = 'YCH_B07_16_FORM_MIT'.           WRITE:/ p. HIDE: n.
  n = 3. p = 'YCH_B07_18_FORM_ITAB'.          WRITE:/ p. HIDE: n.
  n = 4. p = 'YCH_B07_20_FORM_REKURSIV'.      WRITE:/ p. HIDE: n.

AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  PERFORM n OF ych_b07_05_form_ohne
               ych_b07_16_form_mit
               ych_b07_18_form_itab
               ych_b07_20_form_rekursiv.

*FORM-Routinen===================================================
  INCLUDE ych_b07_05_form_ohne.
  INCLUDE ych_b07_16_form_mit.
  INCLUDE ych_b07_18_form_itab.
  INCLUDE ych_b07_20_form_rekursiv.
