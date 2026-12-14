REPORT zcatt_auto.



************************************************************************
* 1. Declaration of variables
************************************************************************


TABLES:  ztr_country.
TABLES:  ztr_catts.       "ztr_catts_system
TABLES:  ztr_courses.
TABLES:  catf,catp.

DATA: system_neu(3),system_alt(3).

DATA: catt_counter TYPE i.
DATA: offset       TYPE i.
DATA: catf_lfnr    TYPE i.

DATA: ztr_courses_i LIKE ztr_courses OCCURS 20 WITH HEADER LINE.
DATA: ztr_catts_i   LIKE ztr_catts   OCCURS 20 WITH HEADER LINE.

DATA: dummy(1),
      cc(2),
      kurs(10),
      begindatum(10),
      re(2),
      enddatum(10),
      kursort(30),
      raum(30),
      trainer(30),
      system(15),
      teilnehmer(2).

DATA: begindatum_kon LIKE syst-datum.

DATA: begindatum_help(8).

DATA: zeile(300).
DATA: zeile_txt    TYPE i.

DATA: cattnr(20),
      paramkey(10),
      hostname(8),
      rfcdest(15),
      rfcclient(3),
      rfclang(2),
      varf1(15).


* (quand on ecrit pas le TYPE, cela signifie par d faut le TYPE CHAR)
* Declaration of variable which corresponds to the ISP Report
* (e.g. CW13.TXT)
PARAMETERS  fname(60)  DEFAULT 'D:\EXCEL\CW30.TXT'.
PARAMETERS  respons(20).
PARAMETERS  showall AS CHECKBOX.
PARAMETERS  catts AS CHECKBOX.




************************************************************************
* 2. Creation of ZTR_COURSES_I corresponding to ISP Report (CWxx.TXT)
************************************************************************


*Open file fname (= file CWxx.TXT)
OPEN DATASET fname FOR INPUT IN TEXT MODE ENCODING DEFAULT.


*If file couldn't open:
IF sy-subrc <> 0.
  WRITE: 'File ',fname,' could not be opened'.


*If file could open:
ELSEIF sy-subrc = 0.

*Creation of a counter named 'zeile_txt'
  zeile_txt = 0.

*Read a line of the file 'fname' and put it into variable 'zeile'
  DO.
    READ DATASET fname INTO zeile.



    IF sy-subrc <> 0.
      EXIT.
    ENDIF.



    zeile_txt = zeile_txt + 1.
    IF zeile_txt > 7.

* Prendre les donn es d'une ligne du fichier fname txt et les r partir
*sous les  tiquettes suivantes  (dummy, cc, etc.)
      SPLIT zeile AT '|' INTO dummy
                              cc
                              kurs
                              re
                              begindatum
                              enddatum
                              kursort
                              raum
                              trainer
                              teilnehmer
                              system.

* R partition suivant le nom figurant sur l' tiquette dans une
*structure de table :

*      ztr_courses       corresponds to  l' tiquette
      ztr_courses_i-machine   = system(2).
      ztr_courses_i-release   = re(2).
      ztr_courses_i-sys       = system+3(3).
      ztr_courses_i-clie      = system+8(3).
      ztr_courses_i-course    = kurs.
      ztr_courses_i-country   = cc.
      ztr_courses_i-startdate = begindatum.


      APPEND ztr_courses_i.

    ENDIF.
  ENDDO.
ENDIF.
CLOSE DATASET fname.


*Voil , le contenu de mon fichier est maintenant dans  ZTR_course_i
*pour l'instant, cette table contient env. 300 formations
*(il faudra lui coller les CATTs, puis ne selectionner que les lignes
*avec CATTs)







************************************************************************
***       3. Modify  ZTR_COURSES_i                      ***
************************************************************************

*Sort ZTR_COURSES_I
SORT ztr_courses_i ASCENDING BY release sys clie country.


*Read content of ztr_catts into of ztr_catts_i
SELECT * FROM ztr_catts INTO TABLE ztr_catts_i.


*Add 'CATT' and 'AUTO' and *
LOOP AT ztr_courses_i.

* Existe-t-il ds ztr_catts_i une ligne o  il y a   la fois
*la bonne release + le bon cours + le meme country que dans txt
  LOOP AT ztr_catts_i WHERE release  = ztr_courses_i-release AND
                             course  = ztr_courses_i-course  AND
                             country = ztr_courses_i-country.
*                             country = ztr_courses_i-country AND
*                             auto    = ztr_courses_i-auto.


  endloop.

*If entry in ztr_catts_i (with release+course+country+auto)
    IF sy-subrc = 0.

*Add entries (of ztr_catts_i) into ztr_courses_i
      ztr_courses_i-langu        = ztr_catts_i-langu.
      ztr_courses_i-responsible  = ztr_catts_i-responsible.
      ztr_courses_i-version      = ztr_catts_i-version.
      ztr_courses_i-catt         = ztr_catts_i-catt.
      ztr_courses_i-auto         = ztr_catts_i-auto.
      MODIFY ztr_courses_i.

    ELSEIF sy-subrc <> 0.



*
      LOOP AT ztr_catts_i WHERE release  = ztr_courses_i-release AND
                                 course  = ztr_courses_i-course  AND
                                  country = 'CO'.
*                                 country = 'CO' AND
*                                 auto    = ztr_courses_i-auto.
      ENDLOOP.
*If 'COUNTRY' is CO
      IF sy-subrc = 0.

* Connection between ztr_country & ztr_courses_i
        SELECT SINGLE * FROM ztr_country
                      WHERE country = ztr_courses_i-country.


*** Gibt es zu diesem Eintrag einen L ndereintrag in ZTR_COUNTRY?
        IF sy-subrc = 0.
          ztr_courses_i-langu       = ztr_country-langu.
          ztr_courses_i-responsible = ztr_country-responsible.
        ELSEIF sy-subrc <> 0.
          ztr_courses_i-langu       = ztr_catts-langu.
          ztr_courses_i-responsible = 'Not defined'.
        ENDIF.
        ztr_courses_i-version     = ztr_catts_i-version.
        ztr_courses_i-catt        = ztr_catts_i-catt.
        ztr_courses_i-auto         = ztr_catts_i-auto.
      ENDIF.


*** Sprache aus der Tabelle ZTR_CATTS eintragen f r CO (falls vorhanden)
      IF ztr_catts-langu <> ' '.
        ztr_courses-langu = ztr_catts-langu.
      ENDIF.
    ENDIF.
    MODIFY ztr_courses_i.
  ENDLOOP.


*** Interne Tabelle ZTR_COURSES_I auf Datenbank schreiben ***
  DELETE FROM ztr_courses WHERE sys <> 'xxx'.
  MODIFY ztr_courses FROM TABLE ztr_courses_i.








************************************************************************
***     4.     Verteilen der CATTs auf die "AUTO-CATTs"              ***
************************************************************************
  IF catts = 'X' AND sy-sysid <> 'ID3'.

    catt_counter = '00'.
    LOOP AT ztr_courses_i WHERE machine = 'XX'
                          AND ( ( sys BETWEEN 'T72' AND 'T89' )
                          OR ( sys BETWEEN 'T09' AND 'T15' ) )
                          AND catt <> ''
                          AND catt <> 'ZT_LO060'
                          AND catt <> 'ZT_LO305'
                          AND catt <> 'ZT_AC510'
                          AND catt <> 'ZT_AC270'
                          AND catt <> 'ZT_LO725'
                          AND responsible = 'SAP WALLDORF'
                          AND auto = 'Y'.









      IF sy-subrc = 0.
        hostname = 'iwdf50xx'.
        hostname+6(02) = ztr_courses_i-sys+1(02).
        rfcdest        = 'ZT_TXX_4XX_L'.
        rfcdest+4(02)  = ztr_courses_i-sys+1(02).
        rfcdest+8(02)  = ztr_courses_i-clie+1(02).
        rfcdest+11(01) = ztr_courses_i-langu(01).
        rfcclient      = ztr_courses_i-clie(03).
        rfclang(02)    = ztr_courses_i-langu(01).

*** Auto-CATTs selektieren, die modifiziert werden soll *
        IF catt_counter < 6.
          cattnr = 'ZT_AUTO_01'.
        ELSEIF catt_counter >= 6 AND catt_counter < 12.
          cattnr = 'ZT_AUTO_02'.
        ELSEIF catt_counter >= 12 AND catt_counter < 18.
          cattnr = 'ZT_AUTO_03'.
        ELSEIF catt_counter >= 18 AND catt_counter < 24.
          cattnr = 'ZT_AUTO_04'.
        ELSEIF catt_counter >= 24 AND catt_counter < 30.
          cattnr = 'ZT_AUTO_05'.
        ELSEIF catt_counter >= 30 AND catt_counter < 36.
          cattnr = 'ZT_AUTO_06'.
        ELSEIF catt_counter >= 36 AND catt_counter < 42.
          cattnr = 'ZT_AUTO_07'.
        ELSEIF catt_counter >= 42 AND catt_counter < 48.
          cattnr = 'ZT_AUTO_08'.
        ELSEIF catt_counter >= 48 AND catt_counter < 54.
          cattnr = 'ZT_AUTO_09'.
        ELSEIF catt_counter >= 54 AND catt_counter < 60.
          cattnr = 'ZT_AUTO_10'.
        ELSEIF catt_counter >= 60.
          EXIT.
        ENDIF.


*CV???
        offset = ( catt_counter MOD 6 ) * 5.

* Interface f r RFC  berschreiben
* CV LFNR = Laufende Nummer
        catf_lfnr = 0002 + offset.
        SELECT * FROM catf WHERE ablnr = cattnr AND
                                 lfdnr = catf_lfnr.
          paramkey = catf-commt.
        ENDSELECT.
*CV Schnittstelle vom ZT_SM59_02 pflegen :
* 1. HOSTNAME in der Schnittstelle neu definieren *
        UPDATE catp SET paval   = hostname
                    WHERE ablnr = cattnr
                     AND  varid = paramkey
                     AND  refnr = 'ZT_SM59_02'
                     AND parna  = 'HOSTNAME'.

* 2. RFCCLIENT in der Schnittstelle neu definieren *
        UPDATE catp SET paval   = rfcclient
                    WHERE ablnr = cattnr
                     AND  varid = paramkey
                     AND  refnr = 'ZT_SM59_02'
                     AND parna  = 'RFCCLIENT'.

* 3. RFCDEST in der Schnittstelle neu definieren *
        UPDATE catp SET paval   = rfcdest
                    WHERE ablnr = cattnr
                     AND  varid = paramkey
                     AND  refnr = 'ZT_SM59_02'
                     AND parna  = 'RFCDEST'.


* 4. RFCLANG in der Schnittstelle neu definieren *
        UPDATE catp SET paval   = rfclang
                    WHERE ablnr = cattnr
                     AND  varid = paramkey
                     AND  refnr = 'ZT_SM59_02'
                     AND parna  = 'RFCLANG'.


* Parameter &LDS mit neuer RFC - Verbindung inizieren
        catf_lfnr = 0003 + offset.
        SELECT * FROM catf WHERE ablnr = cattnr AND
                                 lfdnr = catf_lfnr.
    catf-varf1+11(3)  = ztr_courses_i-sys(03). "'&LDS =  zt_txx_4xx_l '.
          catf-varf1+15(03) = ztr_courses_i-clie(03).
          catf-varf1+19(01) = ztr_courses_i-langu(01).
          MODIFY catf.
        ENDSELECT.

* Neuen CATT in Ablauf eintragen
        catf_lfnr = 0004 + offset.
        UPDATE catf SET refnr       = ztr_courses_i-catt
                        WHERE ablnr = cattnr AND
                              lfdnr = catf_lfnr.

        IF ztr_courses_i-version <> ' '.
          varf1        = '0401&I01xx'.
          varf1+8(02)  = ztr_courses_i-version(02).
          UPDATE catf SET varf1 = varf1
                          WHERE ablnr = cattnr AND
                                lfdnr = catf_lfnr.

        ENDIF.
      ENDIF.

      catt_counter = catt_counter + 1.
    ENDLOOP.
  ENDIF.




************************************************************************
***     5.    Verteilen der CATTs auf die "START-CATTs"              ***
************************************************************************
  IF catts = 'X' AND sy-sysid <> 'ID3'.

    catt_counter = '00'.
    LOOP AT ztr_courses_i WHERE machine = 'XX'
                          AND ( ( sys BETWEEN 'T72' AND 'T89' )
                          OR ( sys BETWEEN 'T09' AND 'T15' ) )
                          AND catt <> ''
                          AND catt <> 'ZT_LO060'
                          AND catt <> 'ZT_LO305'
                          AND catt <> 'ZT_AC510'
                          AND catt <> 'ZT_AC270'
                          AND catt <> 'ZT_LO725'
                          AND responsible = 'SAP WALLDORF'
                          AND auto = 'N'.


      IF sy-subrc = 0.
        hostname = 'iwdf50xx'.
        hostname+6(02) = ztr_courses_i-sys+1(02).
        rfcdest        = 'ZT_TXX_4XX_L'.
        rfcdest+4(02)  = ztr_courses_i-sys+1(02).
        rfcdest+8(02)  = ztr_courses_i-clie+1(02).
        rfcdest+11(01) = ztr_courses_i-langu(01).
        rfcclient      = ztr_courses_i-clie(03).
        rfclang(02)    = ztr_courses_i-langu(01).

*** Auto-CATTs selektieren, die modifiziert werden soll *
        IF catt_counter < 6.
          cattnr = 'ZT_START_01'.
        ELSEIF catt_counter >= 6 AND catt_counter < 12.
          cattnr = 'ZT_START_02'.
        ELSEIF catt_counter >= 12 AND catt_counter < 18.
          cattnr = 'ZT_START_03'.
        ELSEIF catt_counter >= 18 AND catt_counter < 24.
          cattnr = 'ZT_START_04'.
        ELSEIF catt_counter >= 24 AND catt_counter < 30.
          cattnr = 'ZT_START_05'.
        ELSEIF catt_counter >= 30 AND catt_counter < 36.
          cattnr = 'ZT_START_06'.
        ELSEIF catt_counter >= 36 AND catt_counter < 42.
          cattnr = 'ZT_START_07'.
        ELSEIF catt_counter >= 42 AND catt_counter < 48.
          cattnr = 'ZT_START_08'.
        ELSEIF catt_counter >= 48 AND catt_counter < 54.
          cattnr = 'ZT_START_09'.
        ELSEIF catt_counter >= 54 AND catt_counter < 60.
          cattnr = 'ZT_START_10'.
        ELSEIF catt_counter >= 60.
          EXIT.
        ENDIF.


*CV???
        offset = ( catt_counter MOD 6 ) * 5.

* Interface f r RFC  berschreiben
* CV LFNR = Laufende Nummer
        catf_lfnr = 0002 + offset.
        SELECT * FROM catf WHERE ablnr = cattnr AND
                                 lfdnr = catf_lfnr.
          paramkey = catf-commt.
        ENDSELECT.
*CV Schnittstelle vom ZT_SM59_02 pflegen :
* 1. HOSTNAME in der Schnittstelle neu definieren *
        UPDATE catp SET paval   = hostname
                    WHERE ablnr = cattnr
                     AND  varid = paramkey
                     AND  refnr = 'ZT_SM59_02'
                     AND parna  = 'HOSTNAME'.

* 2. RFCCLIENT in der Schnittstelle neu definieren *
        UPDATE catp SET paval   = rfcclient
                    WHERE ablnr = cattnr
                     AND  varid = paramkey
                     AND  refnr = 'ZT_SM59_02'
                     AND parna  = 'RFCCLIENT'.

* 3. RFCDEST in der Schnittstelle neu definieren *
        UPDATE catp SET paval   = rfcdest
                    WHERE ablnr = cattnr
                     AND  varid = paramkey
                     AND  refnr = 'ZT_SM59_02'
                     AND parna  = 'RFCDEST'.


* 4. RFCLANG in der Schnittstelle neu definieren *
        UPDATE catp SET paval   = rfclang
                    WHERE ablnr = cattnr
                     AND  varid = paramkey
                     AND  refnr = 'ZT_SM59_02'
                     AND parna  = 'RFCLANG'.


* Parameter &LDS mit neuer RFC - Verbindung inizieren
        catf_lfnr = 0003 + offset.
        SELECT * FROM catf WHERE ablnr = cattnr AND
                                 lfdnr = catf_lfnr.
    catf-varf1+11(3)  = ztr_courses_i-sys(03). "'&LDS =  zt_txx_4xx_l '.
          catf-varf1+15(03) = ztr_courses_i-clie(03).
          catf-varf1+19(01) = ztr_courses_i-langu(01).
          MODIFY catf.
        ENDSELECT.

* Neuen CATT in Ablauf eintragen
        catf_lfnr = 0004 + offset.
        UPDATE catf SET refnr       = ztr_courses_i-catt
                        WHERE ablnr = cattnr AND
                              lfdnr = catf_lfnr.

        IF ztr_courses_i-version <> ' '.
          varf1        = '0401&I01xx'.
          varf1+8(02)  = ztr_courses_i-version(02).
          UPDATE catf SET varf1 = varf1
                          WHERE ablnr = cattnr AND
                                lfdnr = catf_lfnr.

        ENDIF.
      ENDIF.

      catt_counter = catt_counter + 1.
    ENDLOOP.
  ENDIF.
