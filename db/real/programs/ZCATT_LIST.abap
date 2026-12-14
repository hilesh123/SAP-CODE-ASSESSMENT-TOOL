REPORT ZCATT_LIST.

* last change: P.D. 07.04.2003 S.R.

************************************************************************
* Program analyses the weekly ISP Report for CATTs which have to be
* started on the following Monday
************************************************************************



************************************************************************
*** CORE TRAINING SYSTEMS HAVE TO BE MAINTAINED AFTER EVERY CHANGE   ***
***                            CHAPTER 2                             ***
************************************************************************



************************************************************************
* 1. Declaration of variables
************************************************************************

TABLES:  ZTR_COUNTRY.
TABLES:  ZTR_CATTS.       "ztr_catts_system
TABLES:  ZTR_COURSES.
TABLES:  CATF,CATP.

DATA: SYSTEM_NEU(3),SYSTEM_ALT(3).

DATA: ZEILE_TXT    TYPE I.
DATA: CATT_COUNTER TYPE I.
DATA: OFFSET       TYPE I.
DATA: CATF_LFNR    TYPE I.

DATA: ZTR_COURSES_I LIKE ZTR_COURSES OCCURS 20 WITH HEADER LINE.
DATA: ZTR_CATTS_I   LIKE ZTR_CATTS   OCCURS 20 WITH HEADER LINE.

DATA: DUMMY(1),CC(2),KURS(10),BEGINDATUM(10),RE(2),ENDDATUM(10),
      KURSORT(30),RAUM(30),TRAINER(30),SYSTEM(15),TEILNEHMER(2).
DATA: BEGINDATUM_KON LIKE SYST-DATUM.
DATA: BEGINDATUM_HELP(8).
DATA: ZEILE(300).
DATA: CATTNR(20),PARAMKEY(10),HOSTNAME(8),RFCDEST(15),RFCCLIENT(3),
      RFCLANG(2),VARF1(15).
PARAMETERS  FNAME(60)  DEFAULT 'D:\CATT\CW??.TXT'.
PARAMETERS  RESPONS(20).
*PARAMETERS  SHOWALL AS CHECKBOX.
*PARAMETERS  CATTS AS CHECKBOX.


************************************************************************
* 2. Creation of ZTR_COURSES_I corresponding to ISP Report (CWxx.TXT)
************************************************************************

*Open file fname (= file CWxx.TXT)
OPEN DATASET FNAME FOR INPUT IN TEXT MODE ENCODING DEFAULT.

IF SY-SUBRC = 0.

* Creation of a counter named 'zeile_txt'  for the number of lines with
* initial value '0'
  ZEILE_TXT = 0.

** Print paragraph if checkbox 'showall' is set.
*  IF SHOWALL = 'X'.
*    WRITE: /.
*    WRITE: /.
*    WRITE: /'--------------------------------------------------'.
*    WRITE: /'***** ALL Courses in ISP              ************'.
*    WRITE: /'--------------------------------------------------'.
*    WRITE: /.
*    WRITE: /.
*    WRITE: / '---------------------------------------'.
*
*  ENDIF.





*Read one line of the file 'fname' and put it into variable 'zeile'.
*If the number of characters exceeds 300, the rest will be cut off.
  DO.
    READ DATASET FNAME INTO ZEILE.

* Change letters to capitals
    TRANSLATE ZEILE TO UPPER CASE.


    IF SY-SUBRC <> 0.
      EXIT.
    ENDIF.


    ZEILE_TXT = ZEILE_TXT + 1.
    IF ZEILE_TXT > 7.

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
                              teilnehmer
                              system.

* Fill the internal table ztr_courses_i with the data from zeile
      ZTR_COURSES_I-MACHINE   = SYSTEM(2).
      ZTR_COURSES_I-RELEASE   = RE(2).
      ZTR_COURSES_I-SYS       = SYSTEM+3(3).
      ZTR_COURSES_I-CLIE      = SYSTEM+8(3).
      ZTR_COURSES_I-COURSE    = KURS.
      ZTR_COURSES_I-COUNTRY   = CC.
      ZTR_COURSES_I-STARTDATE = BEGINDATUM.

* Entries in the ISP-report in the field release could be wrong.
* Replace the entry in release for the core training systems.
*******************************************************************
***       SYSTEMS HAVE TO BE MAINTAINED AFTER EVERY CHANGE      ***
*******************************************************************

      if ZTR_COURSES_I-SYS between 'I22' and 'I80'.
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



      APPEND ZTR_COURSES_I.

*      IF SHOWALL = 'X'.
*
*        WRITE: AT /1 '|',
*                   3(3) ZTR_COURSES_I-SYS,
*                   7 '|',
*                   9(7) KURS,
*                   16 '|',
*                   18(2) CC,
*                   21 '|',
*                   23(10) BEGINDATUM.
*      ENDIF.
    ENDIF.
  ENDDO.

*** Fehler beim lesen der Datei ***
ELSEIF SY-SUBRC <> 0.
  WRITE:'Konnte File ',FNAME,' nicht  ffnen'.
ENDIF.

CLOSE DATASET FNAME.

* The internal table ztr_courses_i has been filled with all data
* the data given in the ISP-report. The maximum number of characters in
* one line is 300. Characters above will be cut off. If the number of
* characters is less than 300, the rest will be added with spaces.
* The return in the text file will be recognized.
* The file fname has been closed.


* Print paragraph *

*WRITE: /.
*WRITE: /.
*WRITE: /'--------------------------------------------------'.
*WRITE: /'**********  CATTS 4 the TEACHSYSTEMS  ************'.
*WRITE: /'--------------------------------------------------'.
*WRITE: /.
*WRITE: /.

WRITE: /  'Mode',
          6 'Rl',
          9 'Sys',
          13 'Cli',
          17 'L',
          19 'Course',
          30 'Ct',
          33 'Start',
          44 'CATT',
          61 'Vs',
          64 'Responsible',
          76 'Status',
          83 'Comment'.


************************************************************************
***       3. Modify  ZTR_COURSES_i                      ***
************************************************************************

* Sort ZTR_COURSES_I
SORT ZTR_COURSES_I ASCENDING BY RELEASE SYS CLIE COUNTRY.


* Read content of ztr_catts into of ztr_catts_i
SELECT * FROM ZTR_CATTS INTO TABLE ZTR_CATTS_I.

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


  LOOP AT ZTR_CATTS_I WHERE RELEASE  = ZTR_COURSES_I-RELEASE AND
                             COURSE  = ZTR_COURSES_I-COURSE  AND
                             COUNTRY = ZTR_COURSES_I-COUNTRY.
  ENDLOOP.

* Yes - there is a special entry in ztr_catts_i with identical values in
* release+course+country
  IF SY-SUBRC = 0.

* Add entries of ztr_catts_i into ztr_courses_i
    ZTR_COURSES_I-LANGU        = ZTR_CATTS_I-LANGU.
    ZTR_COURSES_I-RESPONSIBLE  = ZTR_CATTS_I-RESPONSIBLE.
    ZTR_COURSES_I-VERSION      = ZTR_CATTS_I-VERSION.
    ZTR_COURSES_I-CATT         = ZTR_CATTS_I-CATT.
    MODIFY ZTR_COURSES_I.

* No - there is no special entry in ztr_catts_i with identical values in
* release+course+country
*** Allgemeiner Eintrag mit CO vorhanden ***
  ELSEIF SY-SUBRC <> 0.

* 3.2 Does an entry exist in table ztr_catts_i with country = 'CO'
* for the course given in ztr_courses_i

    LOOP AT ZTR_CATTS_I WHERE RELEASE  = ZTR_COURSES_I-RELEASE AND
                               COURSE  = ZTR_COURSES_I-COURSE  AND
                               COUNTRY = 'CO'.
    ENDLOOP.
    IF SY-SUBRC = 0.
* If 'COUNTRY' is CO
      SELECT SINGLE * FROM ZTR_COUNTRY
                   WHERE COUNTRY = ZTR_COURSES_I-COUNTRY.

* Take the language given in table ztr_country for that country.
* If there is no entry take 'E' and write 'Not defined' in the field
* responsible (CATT list)
      IF SY-SUBRC = 0.
        ZTR_COURSES_I-LANGU       = ZTR_COUNTRY-LANGU.
        ZTR_COURSES_I-RESPONSIBLE = ZTR_COUNTRY-RESPONSIBLE.
      ELSEIF SY-SUBRC <> 0.
        ZTR_COURSES_I-LANGU       = ZTR_CATTS-LANGU.
        ZTR_COURSES_I-RESPONSIBLE = 'Not defined'.
      ENDIF.
      ZTR_COURSES_I-VERSION     = ZTR_CATTS_I-VERSION.
      ZTR_COURSES_I-CATT        = ZTR_CATTS_I-CATT.
    ENDIF.

* 3.3 If there is an entry for 'CO'  with a given language in ZTR_CATTS
* take the language from ZTR_CATTS_I
    IF ZTR_CATTS_I-LANGU <> ' '.
      ZTR_COURSES_I-LANGU = ZTR_CATTS_I-LANGU.
    ENDIF.
  ENDIF.
  MODIFY ZTR_COURSES_I.
ENDLOOP.


* Save internal table ztr_courses_i to db.
DELETE FROM ZTR_COURSES WHERE SYS <> 'xxx'.
MODIFY ZTR_COURSES FROM TABLE ZTR_COURSES_I.



************************************************************************
***              4.    Create CATT List                        ***
************************************************************************

* Create List for all responsibles (Field responsible is initial)
IF RESPONS = ''.
  LOOP AT ZTR_COURSES_I WHERE MACHINE = 'XX' AND
                                  SYS <> ''  AND
                                 CATT <> ''.

* Print a new line before next system
*    SYSTEM_NEU = ZTR_COURSES_I-SYS.
*
*    IF SYSTEM_NEU <> SYSTEM_ALT.
**      ULINE.
*    ENDIF.

* Create lines for the Monday's CATT list
    WRITE:   /6 ZTR_COURSES_I-RELEASE,
             9 ZTR_COURSES_I-SYS,
             13 ZTR_COURSES_I-CLIE,
             17 ZTR_COURSES_I-LANGU,
             19 ZTR_COURSES_I-COURSE,
             30 ZTR_COURSES_I-COUNTRY,
             33 ZTR_COURSES_I-STARTDATE,
             44 ZTR_COURSES_I-CATT,
             61 ZTR_COURSES_I-VERSION,
             64 ZTR_COURSES_I-RESPONSIBLE.

    SYSTEM_ALT = SYSTEM_NEU.
  ENDLOOP.
*  ULINE.
ELSEIF RESPONS <> ''.


* Create List for special responsibles

  LOOP AT ZTR_COURSES_I WHERE SYS <> ''   AND
                                CATT <> '' AND
                              RESPONSIBLE = RESPONS.

* Print a new line before next system
*    SYSTEM_NEU = ZTR_COURSES_I-SYS.
*
*    IF SYSTEM_NEU <> SYSTEM_ALT.
**      ULINE.
*    ENDIF.
*
    WRITE:  /6 ZTR_COURSES_I-RELEASE,
             9 ZTR_COURSES_I-SYS,
             13 ZTR_COURSES_I-CLIE,
             17 ZTR_COURSES_I-LANGU,
             19 ZTR_COURSES_I-COURSE,
             30 ZTR_COURSES_I-COUNTRY,
             33 ZTR_COURSES_I-STARTDATE,
             44 ZTR_COURSES_I-CATT,
             61 ZTR_COURSES_I-VERSION,
             64 ZTR_COURSES_I-RESPONSIBLE.

    SYSTEM_ALT = SYSTEM_NEU.


  ENDLOOP.
*  ULINE.
ENDIF.
