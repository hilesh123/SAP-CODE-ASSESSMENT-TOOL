REPORT ZFDSADAFSAFDSFDSA .
INCLUDE FGBBGD00.
TABLES: GB03.
DATA: T_T000 LIKE T000 OCCURS 0 WITH HEADER LINE.
* list of nonexisting clients for which the files must be deleted.
DATA: BEGIN OF S_MANDTS OCCURS 50.
DATA: MANDT LIKE T000-MANDT,
      B_EXISTS(1).
DATA:  END  OF S_MANDTS.
* first five charactes of pool names
DATA: BEGIN OF NAME_SUF.
DATA: FIX(3) TYPE C VALUE 'GBT',
      MM(2).
DATA: END OF NAME_SUF.
* the next two characters of the pool names i.e. the application area
DATA: BEGIN OF APPLICATIONS_LIST OCCURS 50.
DATA: APPL LIKE GB03-VALUSER.
DATA: END OF APPLICATIONS_LIST.
* the last character 0,1,4,a,b,c,d,e,f,i,s,z
DATA: BEGIN OF LAST_CH OCCURS 50.
DATA: CH(1) TYPE C.
DATA: END OF LAST_CH.
*  find all clients
SELECT * FROM T000 CLIENT SPECIFIED
                 INTO TABLE T_T000.

* make list of affected clients
S_MANDTS-MANDT = '000'. APPEND S_MANDTS.
S_MANDTS-MANDT = '001'. APPEND S_MANDTS.
S_MANDTS-MANDT = '066'. APPEND S_MANDTS.
S_MANDTS-MANDT = '067'. APPEND S_MANDTS.

LOOP AT T_T000.
* check that the client is in the list of problem clients
    CHECK T_T000-MANDT = '000' OR
          T_T000-MANDT = '001' OR
          T_T000-MANDT = '066' OR
          T_T000-MANDT = '067'.
* client existing   > generation is enough, no deletion.
              READ   TABLE S_MANDTS WITH KEY MANDT = T_T000-MANDT.
              S_MANDTS-B_EXISTS = 'T'.
              MODIFY S_MANDTS INDEX SY-TABIX.
* the flag for the conversion to 3.0 (area code) has to be set
  G_MANDT = T_T000-MANDT.
  PERFORM E06_SET_AREA_CODE_USED(SAPFGBBB) USING G_MANDT '1'.
ENDLOOP.


* fill the list of applications
SELECT VALUSER INTO APPLICATIONS_LIST-APPL FROM GB03 .
    CHECK APPLICATIONS_LIST-APPL <> 'RL' AND
          APPLICATIONS_LIST-APPL <> 'RR' AND
          APPLICATIONS_LIST-APPL <> 'RS' AND
          APPLICATIONS_LIST-APPL <> 'RV'.
    APPEND APPLICATIONS_LIST.
ENDSELECT.
* fill the name terminations list.
* CAUTION: THE ORDER IS IMPORTANT
LAST_CH-CH = '0'. APPEND LAST_CH. LAST_CH-CH = 'Z'. APPEND LAST_CH.
LAST_CH-CH = 'D'. APPEND LAST_CH. LAST_CH-CH = 'B'. APPEND LAST_CH.
LAST_CH-CH = 'C'. APPEND LAST_CH. LAST_CH-CH = 'F'. APPEND LAST_CH.
LAST_CH-CH = 'E'. APPEND LAST_CH. LAST_CH-CH = 'A'. APPEND LAST_CH.
LAST_CH-CH = 'I'. APPEND LAST_CH. LAST_CH-CH = 'J'. APPEND LAST_CH.
LAST_CH-CH = 'S'. APPEND LAST_CH. LAST_CH-CH = '4'. APPEND LAST_CH.
LAST_CH-CH = '1'. APPEND LAST_CH.
* last step: for nonexisting clients: delete the files
LOOP AT S_MANDTS WHERE B_EXISTS <> 'T'.
     NAME_SUF-MM = S_MANDTS-MANDT+1(2).
     PERFORM DELETE_INCLUDES USING NAME_SUF.
ENDLOOP.
     PERFORM DELETE_ONE_INCLUDE USING 'FGBB3000'.
* generate the code (GBAAAAAA and GBTmmaa*'s) in existing clients
PERFORM GENERATE_CODE.
* end of the report

FORM DELETE_INCLUDES USING SUFIX.

DATA: BEGIN OF FILENAME.
DATA: SUFIX(5) TYPE C,
      APPL(2)  TYPE C,
      TERM(1)  TYPE C.
DATA: END OF FILENAME.
DATA: L_SUBRC LIKE SYST-SUBRC,
         FILE LIKE SYST-REPID.
FILENAME-SUFIX = SUFIX.
LOOP AT APPLICATIONS_LIST.
      FILENAME-APPL = APPLICATIONS_LIST-APPL.
         LOOP AT LAST_CH.

              FILENAME-TERM = LAST_CH-CH.
                FILE = FILENAME.
                CALL FUNCTION 'RS_DELETE_PROGRAM'
                   EXPORTING
                     PROGRAM            = FILE
                     SUPPRESS_POPUP     = 'X'
                   EXCEPTIONS
                     ENQUEUE_LOCK       = 1
                     OBJECT_NOT_FOUND   = 2
                     PERMISSION_FAILURE = 3
                     REJECT_DELETION    = 4
                     OTHERS             = 5.

         ENDLOOP.
ENDLOOP.

ENDFORM.

FORM DELETE_ONE_INCLUDE USING INCL_NAME.
DATA: L_SUBRC LIKE SYST-SUBRC,
         FILE LIKE SYST-REPID.
FILE = INCL_NAME.
CALL FUNCTION 'RS_DELETE_PROGRAM'
     EXPORTING
          PROGRAM            = FILE
          SUPPRESS_POPUP     = 'X'
     EXCEPTIONS
          ENQUEUE_LOCK       = 1
          OBJECT_NOT_FOUND   = 2
          PERMISSION_FAILURE = 3
          REJECT_DELETION    = 4
          OTHERS             = 5.
ENDFORM.
FORM GENERATE_CODE.
* Generate the GBAAAAAA pool. It must point only on the GBTMMAA0 pools
PERFORM GENERATE_ALL_APP_CODE(RGUGBR18).
* for the existing clients generate the coding:
LOOP AT S_MANDTS WHERE B_EXISTS =  'T'.
   G_MANDT = S_MANDTS-MANDT.
     SUBMIT  RGUGBR00 AND RETURN
               WITH P_USER    = '*'
               WITH P_EVENT   = '*'
               WITH X_MAINMD  = 'X'
               WITH X_TABLES  = 'X'
               WITH X_RULE    = 'X'
               WITH X_VALID   = 'X'
               WITH X_SUBST   = 'X'
               WITH X_SETS    = 'X'
               WITH X_RULE_U  = 'X'   "Used when called from rgugbr10
               WITH X_VAL_U   = ' '
               WITH X_SUBS_U  = ' '
               WITH X_SUBRT   = 'X'
               WITH X_SUBRTA  = ' '
               WITH X_NOMSG   = ' '
               WITH P_MANDT   = G_MANDT.
ENDLOOP.
ENDFORM.
