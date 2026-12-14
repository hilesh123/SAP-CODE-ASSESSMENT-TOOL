REPORT zcatt_auto.

************************************************************************
* Program to fill the AUTO-CATTs and the START-CATTs with the allocated
* courses given in the ISP-report
* Last changed by S.R. on 26.04.2004
************************************************************************


************************************************************************
*** CORE TRAINING SYSTEMS HAVE TO BE MAINTAINED AFTER EVERY CHANGE   ***
***                      CHAPTER 2, 4, AND 5                         ***
************************************************************************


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
DATA: rfcservice   TYPE string.

DATA: ztr_courses_i LIKE ztr_courses OCCURS 20 WITH HEADER LINE.
DATA: ztr_catts_i   LIKE ztr_catts   OCCURS 20 WITH HEADER LINE.

*DATA: dummy(1),
*cc(2),
*      kurs(10),
*     begindatum(10),
*      re(2),
*      enddatum(10),
*      kursort(30),
*      raum(30),
*      trainer(30),
*      system(15),
*      teilnehmer(2).

DATA: DUMMY(1),CC(2),KURS(10),BEGINDATUM(10),RE(2),ENDDATUM(10),
      KURSORT(30),RAUM(30),TRAINER(30),STUD(6), SYSTEM(15).


DATA: begindatum_kon LIKE syst-datum.

DATA: begindatum_help(8).

DATA: zeile(300).
DATA: zeile_txt    TYPE i.

DATA: cattnr(20),
      paramkey(10),
      hostname(22),
      rfcdest(15),
      rfcclient(3),
      rfclang(2),
      varf1(15).



* Declaration of parameters which corresponds to the ISP Report
* (e.g. CW30.TXT)
PARAMETERS  FNAME(60)  DEFAULT '\\iwdf52r7\SAPMNT\Excel\S.A.Report.txt'.
PARAMETERS  respons(20)    DEFAULT 'SAP WALLDORF'.
*PARAMETERS  showall AS CHECKBOX.
PARAMETERS  catts AS CHECKBOX  DEFAULT 'X'.




************************************************************************
* 2. Creation of ZTR_COURSES_I corresponding to ISP Report (CWxx.TXT)
************************************************************************


*Open file fname (= file CWxx.TXT)
OPEN DATASET fname FOR INPUT IN TEXT MODE ENCODING DEFAULT.


*If file couldn't be opened:
IF sy-subrc <> 0.
  WRITE: 'File ',fname,' could not be opened'.
  EXIT.

*If file could be opened:
ELSEIF sy-subrc = 0.

* Creation of a counter named 'zeile_txt'  for the number of lines with
* initial value '0'
  zeile_txt = 0.

*Read one line of the file 'fname' and put it into variable 'zeile'.
*If the number of characters exceeds 300, the rest will be cut off.
  DO.
    READ DATASET fname INTO zeile.

* Change letters to capitals
    TRANSLATE ZEILE TO UPPER CASE.


    IF sy-subrc <> 0.
      EXIT.
    ENDIF.



    zeile_txt = zeile_txt + 1.
    IF zeile_txt > 1.

* Split the line zeile at '|' into the fields: dummy, cc,...
      SPLIT ZEILE AT '|' INTO dummy
                              cc
                              kurs
                              re
                              begindatum
                              enddatum
                              kursort
                              raum
                              trainer
                              stud
                              system.

* Fill the internal table ztr_courses_i with the data from zeile
      ZTR_COURSES_I-MACHINE   = SYSTEM(2).
      ZTR_COURSES_I-RELEASE   = RE(2).
      ZTR_COURSES_I-SYS       = SYSTEM+3(3).
      ZTR_COURSES_I-CLIE      = SYSTEM+8(3).
      ZTR_COURSES_I-COURSE    = KURS.
      ZTR_COURSES_I-COUNTRY   = CC.
      ZTR_COURSES_I-STARTDATE = BEGINDATUM.
      ZTR_COURSES_I-STUD      = STUD+3(2).

* Entries in the ISP-report in the field release could be wrong.
* Replace the entry for release for the core training systems.


      if ZTR_COURSES_I-SYS between 'I19' and 'I99'.
        ZTR_COURSES_I-RELEASE = '47'.
      endif.

      if ZTR_COURSES_I-SYS between 'T09' and 'T16'
      or ZTR_COURSES_I-SYS between 'T51' and 'T58'
      or ZTR_COURSES_I-SYS between 'T62' and 'T66'
      or ZTR_COURSES_I-SYS between 'T72' and 'T89'.
        ZTR_COURSES_I-RELEASE = '4C'.
      endif.

      if ZTR_COURSES_I-SYS between 'T22' and 'T50'.
        ZTR_COURSES_I-RELEASE = '46'.
      endif.

      if ZTR_COURSES_I-SYS between 'O1O' and 'O9O'.
        ZTR_COURSES_I-RELEASE = '4C'.
      endif.

      if ZTR_COURSES_I-SYS between 'O61' and 'O63'.
        ZTR_COURSES_I-RELEASE = '47'.
      endif.

      if ZTR_COURSES_I-SYS = 'TTR'.
        ZTR_COURSES_I-RELEASE = '47'.
      endif.



      APPEND ztr_courses_i.

    ENDIF.
  ENDDO.
ENDIF.
CLOSE DATASET fname.


* The internal table ztr_courses_i has been filled with all data
* the data given in the ISP-report. The maximum number of characters in
* one line is 300. Characters above will be cut off. If the number of
* characters is less than 300, the rest will be added with spaces.
* The return in the text file will be recognized.
* The file fname has been closed.


************************************************************************
***       3. Modify  ZTR_COURSES_i                      ***
************************************************************************

*Sort ZTR_COURSES_I
SORT ztr_courses_i ASCENDING BY release sys clie country.


*Read content of ztr_catts into of ztr_catts_i
SELECT * FROM ztr_catts INTO TABLE ztr_catts_i.


* Add CATTs to table ztr_courses_i.
LOOP AT ztr_courses_i.


* Language:
* 3.1 If there is a special entry for the country in ZTR_CATT_I
* take language and responsible from there.
* 3.2 If there is no special entry but an entry 'CO', take the language
* given in table ZTR_COUNTRY_I for the country in ZTR_COURSES_I.
* 3.3 If there is an entry for 'CO'  with a given language in ZTR_CATTS
* take the language from ZTR_CATTS_I

* 3.1 Does an entry exist in table ztr_catts_i for the
* country given in ztr_courses_i
  LOOP AT ztr_catts_i WHERE release  = ztr_courses_i-release AND
                             course  = ztr_courses_i-course  AND
                             country = ztr_courses_i-country.

  endloop.

* Yes - there is a special entry in ztr_catts_i with identical values in
* release+course+country
  IF sy-subrc = 0.

* Add entries of ztr_catts_i into ztr_courses_i
    ztr_courses_i-langu        = ztr_catts_i-langu.
    ztr_courses_i-responsible  = ztr_catts_i-responsible.
    ztr_courses_i-version      = ztr_catts_i-version.
    ztr_courses_i-catt         = ztr_catts_i-catt.
    ztr_courses_i-auto         = ztr_catts_i-auto.
    MODIFY ztr_courses_i.

* No - there is no special entry in ztr_catts_i with identical values in
* release+course+country
  ELSEIF sy-subrc <> 0.


* 3.2 Does an entry exist in table ztr_catts_i with country = 'CO'
* for the course given in ztr_courses_i

    LOOP AT ztr_catts_i WHERE release  = ztr_courses_i-release AND
                               course  = ztr_courses_i-course  AND
                                country = 'CO'.
    ENDLOOP.
*If 'COUNTRY' is CO
    IF sy-subrc = 0.

* Connection between ztr_country & ztr_courses_i
      SELECT SINGLE * FROM ztr_country
                    WHERE country = ztr_courses_i-country.


* Take the language given in table ztr_country for that country.
* If there is no entry take 'E' and write 'Not defined' in the field
* responsible (CATT list)
      IF sy-subrc = 0.
        ztr_courses_i-langu       = ztr_country-langu.
        ztr_courses_i-responsible = ztr_country-responsible.
      ELSEIF sy-subrc <> 0.
        ztr_courses_i-langu       = 'E'.
        ztr_courses_i-responsible = 'Not defined'.
      ENDIF.
      ztr_courses_i-version     = ztr_catts_i-version.
      ztr_courses_i-catt        = ztr_catts_i-catt.
      ztr_courses_i-auto         = ztr_catts_i-auto.
    ENDIF.

* 3.3 If there is an entry for 'CO'  with a given language in ZTR_CATTS
* take the language from ZTR_CATTS_I
    IF ZTR_CATTS_I-LANGU <> ' '.
      ZTR_COURSES_I-LANGU = ZTR_CATTS_I-LANGU.
    ENDIF.

  ENDIF.
  MODIFY ztr_courses_i.
ENDLOOP.


* Save internal table ztr_courses_i to db.
DELETE FROM ztr_courses WHERE sys <> 'xxx'.
MODIFY ztr_courses FROM TABLE ztr_courses_i.



************************************************************************
***                 4.    Filling the "AUTO-CATTs"                   ***
************************************************************************
IF catts = 'X' AND sy-sysid <> 'ID3'.

* Selection criteria: Systems, Responsible, AUTO = Y
  catt_counter = '00'.

* case respons.
* when 'SAP WALLDORF'.
* write / 'WALLDORF'.
* when 'HUGO'.
* write / 'HUGO'.
* endcase.
* exit.

  case respons.
    when 'SAP WALLDORF'.

      LOOP AT ztr_courses_i WHERE machine = 'XX'
                            AND ( ( sys BETWEEN 'I22' AND 'I99' ) )
*or ( sys = 'I70' ) )
                            AND catt <> ''
                            AND responsible = 'SAP WALLDORF'
                            AND auto = 'Y'.

        IF sy-subrc = 0.


* Exception I41 and I42 for new naming convention of hostnames like
*I41tdc00 (Sevil Rende: 18.03.2004)

          if ( ZTR_COURSES_I-SYS between 'I19' and 'I40' )
          or ( ZTR_COURSES_I-SYS between 'I44' and 'I99' ).
            hostname = 'iwdf40xx'.
            hostname+6(02) = ztr_courses_i-sys+1(02).
            rfcservice = '00'.
          endif.

          if ZTR_COURSES_I-SYS between 'I41' and 'I43'.
            hostname = 'ixxtdc00'.
            hostname+1(02) = ztr_courses_i-sys+1(02).
            rfcservice = '50'.
          endif.

* Define variable rfcdest
          rfcdest        = 'ZT_IXX_XXX_L'.
          rfcdest+3(03)  = ztr_courses_i-sys(03).
          rfcdest+7(03)  = ztr_courses_i-clie(03).
          rfcdest+11(01) = ztr_courses_i-langu(01).
          rfcclient      = ztr_courses_i-clie(03).
          rfclang(02)    = ztr_courses_i-langu(01).

* Select AUTO-CATTs which should be modified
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


*
          offset = ( catt_counter MOD 6 ) * 5.

* Select the ZT_SM59_08 in order to maintain the interface
* LFNR = serial number of lines in the CATT ZT_AUTO_##
          catf_lfnr = 0002 + offset.
          SELECT * FROM catf WHERE ablnr = cattnr AND
                                   lfdnr = catf_lfnr.
            paramkey = catf-commt.
          ENDSELECT.
* Maintain the interface of the ZT_SM59_08(1-4):
* 1. Maintain the import parameter HOSTNAME
          UPDATE catp SET paval   = hostname
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'HOSTNAME'.

* 2. Maintain the import parameter RFCCLIENT
          UPDATE catp SET paval   = rfcclient
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'RFCCLIENT'.

* 3. Maintain the import parameter RFCDEST
          UPDATE catp SET paval   = rfcdest
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'RFCDEST'.


* 4. Maintain the import parameter RFCLANG
          UPDATE catp SET paval   = rfclang
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'RFCLANG'.


* 5. Maintain the import parameter RFCSERVICE (S.R. 18.03.2004)
          UPDATE catp SET paval   = rfcservice
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'RFCSERVICE'.



* Maintain variable &LDS with the new RFC - connection
          catf_lfnr = 0003 + offset.
          SELECT * FROM catf WHERE ablnr = cattnr AND
                                   lfdnr = catf_lfnr.
    catf-varf1+11(3)  = ztr_courses_i-sys(03). "'&LDS =  zt_ixx_8xx_l '.
            catf-varf1+15(03) = ztr_courses_i-clie(03).
            catf-varf1+19(01) = ztr_courses_i-langu(01).
            MODIFY catf.
          ENDSELECT.

* Replace the ZT_DUMMY by the new CATT in ZT_AUTO_##
          catf_lfnr = 0004 + offset.
          UPDATE catf SET refnr       = ztr_courses_i-catt
                          WHERE ablnr = cattnr AND
                                lfdnr = catf_lfnr.


* Maintain the interface of the CATT (version  CO, GB, DE...)
          catf_lfnr = 0004 + offset.
          SELECT * FROM catf WHERE ablnr = cattnr AND
                                   lfdnr = catf_lfnr.
            paramkey = catf-commt.

            IF ztr_courses_i-version <> ' '.
              catp-ablnr = cattnr.
              catp-varid = paramkey.
              catp-refnr = ztr_courses_i-catt.
              catp-parna = 'I01'.
              catp-patyp = 'I'.
              catp-paval = ztr_courses_i-version(02).

              INSERT into catp values catp.
              MODIFY catp.
            ENDIF.
          ENDSELECT.

        ENDIF.

        catt_counter = catt_counter + 1.
      ENDLOOP.


  endcase.
********************************************************************

  case respons.
    when 'SAP USA'.
      catt_counter = '00'.

      LOOP AT ztr_courses_i WHERE machine = 'XY'
                            AND ( ( sys BETWEEN 'I22' AND 'I99' ) )
*or ( sys = 'I70' ) )
                            AND catt <> ''
                            AND responsible = 'SAP USA'
                            AND auto = 'Y'.

        IF sy-subrc = 0.


* Exception I41 and I42 for new naming convention of hostnames like
*I41tdc00 (Sevil Rende: 18.03.2004)


          if ( ZTR_COURSES_I-SYS between 'I68' and 'I69' )
          or ( ZTR_COURSES_I-SYS between 'I91' and 'I99' ).
            hostname = 'atphl2xx.phl.sap.corp'.
            hostname+6(02) = ztr_courses_i-sys+1(02).
            hostname+8(13) = '.phl.sap.corp'.
            rfcservice = '00'.
          endif.

          if ZTR_COURSES_I-SYS between 'I41' and 'I43'.
            hostname = 'ixxtdc00'.
            hostname+1(02) = ztr_courses_i-sys+1(02).
            rfcservice = '50'.
          endif.

*          if ( ZTR_COURSES_I-SYS between 'I19' and 'I40' )
*          or ( ZTR_COURSES_I-SYS between 'I44' and 'I99' ).
*            hostname = 'iwdf40xx'.
*            hostname+6(02) = ztr_courses_i-sys+1(02).
*            rfcservice = '00'.
*          endif.
*
*          if ZTR_COURSES_I-SYS between 'I41' and 'I43'.
*            hostname = 'ixxtdc00'.
*            hostname+1(02) = ztr_courses_i-sys+1(02).
*            rfcservice = '50'.
*          endif.


***********************************************************************


* Define variable rfcdest
          rfcdest        = 'ZT_IXX_XXX_L'.
          rfcdest+3(03)  = ztr_courses_i-sys(03).
          rfcdest+7(03)  = ztr_courses_i-clie(03).
          rfcdest+11(01) = ztr_courses_i-langu(01).
          rfcclient      = ztr_courses_i-clie(03).
          rfclang(02)    = ztr_courses_i-langu(01).

* Select AUTO-CATTs which should be modified
          IF catt_counter < 6.
            cattnr = 'ZT_AUTO_US_01'.
          ELSEIF catt_counter >= 6 AND catt_counter < 12.
            cattnr = 'ZT_AUTO_US_02'.
          ELSEIF catt_counter >= 12 AND catt_counter < 18.
            cattnr = 'ZT_AUTO_US_03'.
          ELSEIF catt_counter >= 18 AND catt_counter < 24.
            cattnr = 'ZT_AUTO_US_04'.
          ELSEIF catt_counter >= 24 AND catt_counter < 30.
            cattnr = 'ZT_AUTO_US_05'.
          ELSEIF catt_counter >= 30 AND catt_counter < 36.
            cattnr = 'ZT_AUTO_US_06'.
          ELSEIF catt_counter >= 36 AND catt_counter < 42.
            cattnr = 'ZT_AUTO_US_07'.
          ELSEIF catt_counter >= 42 AND catt_counter < 48.
            cattnr = 'ZT_AUTO_US_08'.
          ELSEIF catt_counter >= 48 AND catt_counter < 54.
            cattnr = 'ZT_AUTO_US_09'.
          ELSEIF catt_counter >= 54 AND catt_counter < 60.
            cattnr = 'ZT_AUTO_US_10'.
          ELSEIF catt_counter >= 60.
            EXIT.
          ENDIF.


*
          offset = ( catt_counter MOD 6 ) * 5.

* Select the ZT_SM59_08 in order to maintain the interface
* LFNR = serial number of lines in the CATT ZT_AUTO_##
          catf_lfnr = 0002 + offset.
          SELECT * FROM catf WHERE ablnr = cattnr AND
                                   lfdnr = catf_lfnr.
            paramkey = catf-commt.
          ENDSELECT.
* Maintain the interface of the ZT_SM59_08(1-4):
* 1. Maintain the import parameter HOSTNAME
          UPDATE catp SET paval   = hostname
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'HOSTNAME'.

* 2. Maintain the import parameter RFCCLIENT
          UPDATE catp SET paval   = rfcclient
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'RFCCLIENT'.

* 3. Maintain the import parameter RFCDEST
          UPDATE catp SET paval   = rfcdest
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'RFCDEST'.


* 4. Maintain the import parameter RFCLANG
          UPDATE catp SET paval   = rfclang
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'RFCLANG'.


* 5. Maintain the import parameter RFCSERVICE (S.R. 18.03.2004)
          UPDATE catp SET paval   = rfcservice
                      WHERE ablnr = cattnr
                       AND  varid = paramkey
                       AND  refnr = 'ZT_SM59_08'
                       AND parna  = 'RFCSERVICE'.



* Maintain variable &LDS with the new RFC - connection
          catf_lfnr = 0003 + offset.
          SELECT * FROM catf WHERE ablnr = cattnr AND
                                   lfdnr = catf_lfnr.
    catf-varf1+11(3)  = ztr_courses_i-sys(03). "'&LDS =  zt_ixx_8xx_l '.
            catf-varf1+15(03) = ztr_courses_i-clie(03).
            catf-varf1+19(01) = ztr_courses_i-langu(01).
            MODIFY catf.
          ENDSELECT.

* Replace the ZT_DUMMY by the new CATT in ZT_AUTO_##
          catf_lfnr = 0004 + offset.
          UPDATE catf SET refnr       = ztr_courses_i-catt
                          WHERE ablnr = cattnr AND
                                lfdnr = catf_lfnr.


* Maintain the interface of the CATT (version  CO, GB, DE...)
          catf_lfnr = 0004 + offset.
          SELECT * FROM catf WHERE ablnr = cattnr AND
                                   lfdnr = catf_lfnr.
            paramkey = catf-commt.

            IF ztr_courses_i-version <> ' '.
              catp-ablnr = cattnr.
              catp-varid = paramkey.
              catp-refnr = ztr_courses_i-catt.
              catp-parna = 'I01'.
              catp-patyp = 'I'.
              catp-paval = ztr_courses_i-version(02).

              INSERT into catp values catp.
              MODIFY catp.
            ENDIF.
          ENDSELECT.

        ENDIF.

        catt_counter = catt_counter + 1.
      ENDLOOP.


  endcase.





ENDIF.

************************************************************************
***     5.    Filling the "START-CATTs"              ***
************************************************************************
IF catts = 'X' AND sy-sysid <> 'ID3'.


* Selection criteria: Systems, Responsible, AUTO = N
  catt_counter = '00'.
  LOOP AT ztr_courses_i WHERE machine = 'XX'
                        AND ( ( sys BETWEEN 'I22' AND 'I99' ) )
*or ( sys = 'I70' ) )
                        AND catt <> ''
                        AND responsible = 'SAP WALLDORF'
                        AND auto = 'N'.


    IF sy-subrc = 0.

* Exception I41 and I42 for new naming convention of hostnames like
*I41tdc00 (Sevil Rende: 18.03.2004)

      if ( ZTR_COURSES_I-SYS between 'I19' and 'I40' )
      or ( ZTR_COURSES_I-SYS between 'I43' and 'I99' ).
        hostname = 'iwdf40xx'.
        hostname+6(02) = ztr_courses_i-sys+1(02).
        rfcservice = '00'.
      endif.

      if ZTR_COURSES_I-SYS between 'I41' and 'I42'.
        hostname = 'ixxtdc00'.
        hostname+1(02) = ztr_courses_i-sys+1(02).
        rfcservice = '50'.
      endif.



* Define variable rfcdest
      rfcdest        = 'ZT_XXX_XXX_L'.
      rfcdest+3(03)  = ztr_courses_i-sys(03).
      rfcdest+7(03)  = ztr_courses_i-clie(03).
      rfcdest+11(01) = ztr_courses_i-langu(01).
      rfcclient      = ztr_courses_i-clie(03).
      rfclang(02)    = ztr_courses_i-langu(01).

* Select START-CATTs which should be modified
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

* Select the ZT_SM59_08 in order to maintain the interface
* LFNR = serial number of lines in the CATT ZT_START_##
      catf_lfnr = 0002 + offset.
      SELECT * FROM catf WHERE ablnr = cattnr AND
                               lfdnr = catf_lfnr.
        paramkey = catf-commt.
      ENDSELECT.

* Maintain the interface of the ZT_SM59_08 (1-4):
* 1. Maintain the import parameter HOSTNAME
      UPDATE catp SET paval   = hostname
                  WHERE ablnr = cattnr
                   AND  varid = paramkey
                   AND  refnr = 'ZT_SM59_08'
                   AND parna  = 'HOSTNAME'.

* 2. Maintain the import parameter RFCCLIENT
      UPDATE catp SET paval   = rfcclient
                  WHERE ablnr = cattnr
                   AND  varid = paramkey
                   AND  refnr = 'ZT_SM59_08'
                   AND parna  = 'RFCCLIENT'.

* 3. Maintain the import parameter RFCDEST
      UPDATE catp SET paval   = rfcdest
                  WHERE ablnr = cattnr
                   AND  varid = paramkey
                   AND  refnr = 'ZT_SM59_08'
                   AND parna  = 'RFCDEST'.

* 4. Maintain the import parameter RFCLANG
      UPDATE catp SET paval   = rfclang
                  WHERE ablnr = cattnr
                   AND  varid = paramkey
                   AND  refnr = 'ZT_SM59_08'
                   AND parna  = 'RFCLANG'.

* 5. Maintain the import parameter RFCSERVICE (S.R. 18.03.2004)
      UPDATE catp SET paval   = rfcservice
                  WHERE ablnr = cattnr
                   AND  varid = paramkey
                   AND  refnr = 'ZT_SM59_08'
                   AND parna  = 'RFCSERVICE'.



* Maintain variable &LDS with the new RFC - connection
      catf_lfnr = 0003 + offset.
      SELECT * FROM catf WHERE ablnr = cattnr AND
                               lfdnr = catf_lfnr.
    catf-varf1+11(3)  = ztr_courses_i-sys(03). "'&LDS =  zt_ixx_8xx_l '.
        catf-varf1+15(03) = ztr_courses_i-clie(03).
        catf-varf1+19(01) = ztr_courses_i-langu(01).
        MODIFY catf.
      ENDSELECT.

* Replace the ZT_DUMMY by the new CATT in ZT_START_##
      catf_lfnr = 0004 + offset.
      UPDATE catf SET refnr       = ztr_courses_i-catt
                      WHERE ablnr = cattnr AND
                            lfdnr = catf_lfnr.

* Maintain the interface of the CATT (version  CO, GB, DE...)
      catf_lfnr = 0004 + offset.
      SELECT * FROM catf WHERE ablnr = cattnr AND
                               lfdnr = catf_lfnr.
        paramkey = catf-commt.

        IF ztr_courses_i-version <> ' '.
          catp-ablnr = cattnr.
          catp-varid = paramkey.
          catp-refnr = ztr_courses_i-catt.
          catp-parna = 'I01'.
          catp-patyp = 'I'.
          catp-paval = ztr_courses_i-version(02).

          INSERT into catp values catp.
          MODIFY catp.
        ENDIF.
      ENDSELECT.

    ENDIF.

    catt_counter = catt_counter + 1.
  ENDLOOP.

ENDIF.

* Write message to the screen
write: / 'The AUTO-CATTs and the START-CATTs have been filled',
       /  'with the data given in ',fname,''.
