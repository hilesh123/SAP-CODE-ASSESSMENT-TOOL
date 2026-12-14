REPORT     zch_ac9_dbview_zeitdaten.
*          DB-Zugriff, View (Zeitdaten)

*Datendefinitionen-----------------------------------------------
*DB-Schnittstelle
TYPES:     BEGIN OF     struk1,
           persnr(5)    TYPE  n,
           nachname(15) TYPE  c,
           gehalt(5)    TYPE  p DECIMALS 2,
           END OF       struk1.

DATA       itab         TYPE  TABLE OF struk1.
DATA       aber         LIKE  LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS datum    TYPE  s_date.

*Verarbeitungsanweisungen----------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT ychdbtab_person~persnr ychdbtab_person~nachname
         ychdbtab_gehalt~gehalt
         FROM ychdbtab_person
         INNER JOIN ychdbtab_gehalt
         ON ychdbtab_person~persnr = ychdbtab_gehalt~persnr
         INTO CORRESPONDING FIELDS OF TABLE itab
          WHERE ychdbtab_person~vondatum <= datum
            AND ychdbtab_person~bisdatum >= datum
            AND ychdbtab_gehalt~vondatum <= datum
            AND ychdbtab_gehalt~bisdatum >= datum.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ datum, ':  ',
            aber-persnr, aber-nachname, aber-gehalt.
  ENDLOOP.
