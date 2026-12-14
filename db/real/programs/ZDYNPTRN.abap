REPORT ZDYNPTRN                        "Initial load for ZZJIMHQ1
       LINE-SIZE 94
       LINE-COUNT 62
       NO STANDARD PAGE HEADING.
*/******************************************************************/
*/*                                                                */
*/*     SAP standard tables                                        */
*/*                                                                */
*/******************************************************************/
TABLES: D020S,                         "Dynpro header
        D020T,                         "Dynpro title
        D021T,                         "Screen field keyword texts
        TRDIR,                         "Attribute table
        EUDB,                          "CUA data
        TSTC,                          "transaction data
        TITLE.                         "CUA titles
*/******************************************************************/
*/*                                                                */
*/*     Work tables to hold ABAP source etc, and dynpro            */
*/*     contents.                                                  */
*/*                                                                */
*/******************************************************************/
DATA: BEGIN OF H.                      "Header
        INCLUDE STRUCTURE D020S.
DATA: END OF H.
DATA: BEGIN OF H1 OCCURS 10,           "Header
      NAME(8)                TYPE C,
      NUMBER(4)              TYPE N.
        INCLUDE STRUCTURE D020S.
DATA: END OF H1.
DATA: BEGIN OF F OCCURS 250.           "Dynpro Fields
        INCLUDE STRUCTURE D021S.
DATA: END OF F.
DATA: BEGIN OF F1 OCCURS 500,          "Dynpro Fields
      NAME(8)                TYPE C,
      NUMBER(4)              TYPE N.
        INCLUDE STRUCTURE D021S.
DATA: END OF F1.
DATA: BEGIN OF M OCCURS 3.             "Match codes (if any)
        INCLUDE STRUCTURE D023S.
DATA: END OF M.
DATA: BEGIN OF E OCCURS 100.           "Dynpro Logic
        INCLUDE STRUCTURE D022S.
DATA: END OF E.
DATA: BEGIN OF E1 OCCURS 300,          "Dynpro Logic
      NAME(8)                TYPE C,
      NUMBER(4)              TYPE N.
        INCLUDE STRUCTURE D022S.
DATA: END OF E1.
DATA: BEGIN OF T   OCCURS 15,          "prog name and dynpro nrs
      NAME(8)      TYPE C,
      NUMBER(4)    TYPE N,
 END OF T.
DATA: BEGIN OF R   OCCURS 56,          "prog name and language
      NAME(8)      TYPE C,
      LANGUAGE(1)  TYPE C,
   END OF R.
DATA: BEGIN OF S OCCURS 3000,
      TXT(132)               TYPE C,
      END OF S.
DATA: BEGIN OF R1 OCCURS 50,           "for include programs
        NAME(8)              TYPE C,
        INSTANCE(3)          TYPE P,
      END OF R1.
DATA: BEGIN OF S1 OCCURS 3000,
      TXT(132)               TYPE C,
      END OF S1.
DATA: BEGIN OF U OCCURS 100,           "Text elements
      TXT(132)               TYPE C,
      END OF U.
DATA: BEGIN OF DIR.                    "ABAP Attributes
        INCLUDE STRUCTURE TRDIR.
DATA: END OF DIR.
DATA: BEGIN OF DTXT.                   "Dynpro field keyword texts
        INCLUDE STRUCTURE D021T.
DATA: END OF DTXT.

*/******************************************************************/
*/*                                                                */
*/*     This data contains all the components of the               */
*/*     CUA such as menus, statuses, Pfkeys                        */
*/*                                                                */
*/******************************************************************/
* Key of CUA tables in EUDB data set.
DATA BEGIN OF EU_KEY.
        INCLUDE STRUCTURE RSEU1_KEY.
DATA END OF EU_KEY.
* CUA Tables.
*     Functions
DATA BEGIN OF FUN OCCURS 500.
        INCLUDE STRUCTURE RSEU1_FUN.
DATA END OF FUN.
* dynamic function text                  "Rel 3.0
DATA BEGIN OF FDN OCCURS 1.
        INCLUDE STRUCTURE RSEU1_FDYN.
DATA END OF FDN.
* Icons                                  "Rel 3.0
DATA BEGIN OF FIN OCCURS 1.
        INCLUDE STRUCTURE RSEU1_ICON.
DATA END OF FIN.
*     Menus
DATA BEGIN OF MEN OCCURS 500.
        INCLUDE STRUCTURE RSEU1_MEN.
DATA END OF MEN.
*     Menus (texts)
DATA BEGIN OF MTX OCCURS 50.
        INCLUDE STRUCTURE RSEU1_TXM.
DATA END OF MTX.
* dynamic function texts                "Rel 3.0
DATA BEGIN OF MDN OCCURS 1.
        INCLUDE STRUCTURE RSEU1_MDYN.
DATA END OF MDN.
*     Action Bar
DATA BEGIN OF ACT OCCURS 10.
        INCLUDE STRUCTURE RSEU1_ACT.
DATA END OF ACT.
*     Push Buttons
DATA BEGIN OF BUT OCCURS 500.
        INCLUDE STRUCTURE RSEU1_BUT.
DATA END OF BUT.
*     PF-Keys
DATA BEGIN OF PFK OCCURS 500.
        INCLUDE STRUCTURE RSEU1_PFK.
DATA END OF PFK.
*     Symbol list                  "Rel 3.0
DATA BEGIN OF SYM OCCURS 500.
        INCLUDE STRUCTURE RSEU1_SYMB.
DATA END OF SYM.
*     Function sets
DATA BEGIN OF SET OCCURS 3000.
        INCLUDE STRUCTURE RSEU1_SET.
DATA END OF SET.
*     Status
DATA BEGIN OF STA OCCURS 100.
        INCLUDE STRUCTURE RSEU1_GEN.
DATA END OF STA.
*     Status Short text
DATA BEGIN OF STX OCCURS 100.
        INCLUDE STRUCTURE RSEU1_CTX.
DATA END OF STX.
*     short text for Menus, Menu lists, PF keys
DATA BEGIN OF DOC OCCURS 50.
        INCLUDE STRUCTURE RSEU1_ETM.
DATA END OF DOC.
*     Attributes for Pf keys (possibly also for lists)  Rel 3.0
DATA BEGIN OF ATT OCCURS 50.
        INCLUDE STRUCTURE RSEU1_HAT.
DATA END OF ATT.
*     Include-Menus
DATA BEGIN OF INC OCCURS 3.
        INCLUDE STRUCTURE RSEU1_INC.
DATA END OF INC.
* Last used numbers
DATA BEGIN OF LAST.
        INCLUDE STRUCTURE RSEU1_LST.
DATA END OF LAST.
DATA: BEGIN OF TIT OCCURS 100.
        INCLUDE STRUCTURE TITLE.
DATA: END OF TIT.

*/******************************************************************/
*/*                                                                */
*/*     Program data                                               */
*/*                                                                */
*/******************************************************************/
DATA: NUMBER(4)               TYPE N,
      OLDNUM(4)               TYPE N,
      FILESIZE                TYPE I,
      NR_OF_BYTES             TYPE I,
      I(3)                    TYPE P,
      J(3)                    TYPE P,
      CUA-FLAG(1)             TYPE C,
      CUA_RETURN(10)          TYPE C,
      DYNPRO_MESSAGE(160)     TYPE C,
      DYNPRO_LINE             TYPE P,
      DYNPRO_WORD(30)         TYPE C,
      NUM(3)                  TYPE N,
      DYNNAME(12)             TYPE C,
      FN1(128)                TYPE C,
      FN2(128)                TYPE C,
      FN3(128)                TYPE C,
      MAIN(1)                 TYPE C,
      FUNC(1)                 TYPE C,
      OLDNAME(8)              TYPE C,
      OLD-FUNC(8)             TYPE C,
      NEW-FUNC(8)             TYPE C,
      FOUND(1)                TYPE C,
      LANGUAGE                LIKE SY-LANGU,
      FIRST-TIME(1)           TYPE C VALUE 'Y',
      OK-CODE(5)              TYPE C,
      NAME(8)                 TYPE C.
DATA: BUFFER(1024).
DATA: WINSYS(3).
*/******************************************************************/
*/*                                                                */
*/*     Parameters                                                 */
*/*                                                                */
*/******************************************************************/
PARAMETERS:
      FUNCTION(1)       TYPE C OBLIGATORY,  "Function
      OBJECTS(1)        TYPE C DEFAULT 'B' OBLIGATORY,
      REPID(8)          TYPE C OBLIGATORY,  "ABAP name
      DSNAME(8)         TYPE C,        "Data set name
      INCLUDES(1)       TYPE C DEFAULT 'N', "Resolve Includes
      PATH(30)          TYPE C DEFAULT 'A:\',
      FLAG(1)           TYPE C NO-DISPLAY.   "See Note

*/***************************************************************/
*/*                                                             */
*/*          Check users workstation is running WINDOWS,        */
*/*          WINDOWS 95, or WINDOWS NT. OS/2 no good for        */
*/*          this application.                                  */
*/*                                                             */
*/***************************************************************/

CALL FUNCTION 'WS_QUERY'
     EXPORTING
          QUERY  = 'WS'
     IMPORTING
          RETURN = WINSYS.

*IF WINSYS NE 'WN'.
*  WRITE: 'Windows / Windows NT or Windows 95 is required'.
*  EXIT.
*ENDIF.
MOVE FUNCTION TO FUNC.
MOVE REPID TO R1-NAME.
MOVE 'Y' TO MAIN.
APPEND R1.
DESCRIBE TABLE R1 LINES I.
CASE FUNC.
  WHEN 'U'.                            "Upload required
    WHILE I NE 0.                                           "
      PERFORM EXECUTE-FUNCTION.
    ENDWHILE.
  WHEN 'D'.                            "Download required
    WHILE I NE 0.                                           "
      PERFORM EXECUTE-FUNCTION.
    ENDWHILE.
  WHEN OTHERS.
    WRITE: / 'Function not performed due to user request'.
ENDCASE.
*/******************************************************************/
*/*                                                                */
*/*       Table R contains ABAP names to up / download.            */
*/*       Loop through table R and perform up / download           */
*/*       for each program.                                        */
*/*                                                                */
*/*       Table R1 contains INCLUDE names found (if any)           */
*/*       As each                                                  */
*/*                                                                */
*/******************************************************************/
FORM EXECUTE-FUNCTION.
  LOOP AT R1.
    MOVE-CORRESPONDING R1 TO R.
    APPEND R.
  ENDLOOP.
  REFRESH R1.
  LOOP AT R.
    REFRESH : T, E1, H1, F1, S, U.
    PERFORM PROCESS.
    MOVE 'N' TO MAIN.
  ENDLOOP.
  REFRESH R.
  DESCRIBE TABLE R1 LINES I.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*     Build file names for UP/DOWNLOAD                           */
*/*                                                                */
*/*     3 files are generated per ABAP.                            */
*/*       1) ABAP    Path\PROGNAME.EEE (ABAP, Attr,Texts)          */
*/*          Logic   Path\PROGNAME.EEE (Dynpro Source Logic)       */
*/*          CUA     Path\PROGNAME.EEE (CUA components - keys etc) */
*/*       2) Header  Path\PROGNAME.HHH (Dynpro Header)             */
*/*       3) Fields  Path\PROGNAME.FFF (Dynpro Field definitions  )*/
*/*                                                                */
*/* ( If alternate file name specified -DSNAME- this will          */
*/*   be used instead. This is only valid for the main program.    */
*/*   INCLUDED programs will have file names as specified          */
*/*   above).                                                      */
*/*                                                                */
*/*  By using this scheme it saves the user from having to         */
*/*  be prompted for 3 file names.                                 */
*/*                                                                */
*/*  If you want multiple copies / versions on disk either         */
*/*  rename the old versions or specify a different directory in   */
*/*  the path parameter.                                           */
*/*                                                                */
*/******************************************************************/
FORM PROCESS.
  MOVE PATH TO FN1.
  CASE MAIN.
    WHEN 'Y'.
      IF DSNAME NE SPACE.
        WRITE DSNAME TO FN1+30(8).
      ELSE.
        WRITE R-NAME TO FN1+30(8).
      ENDIF.
    WHEN OTHERS.
      WRITE R-NAME TO FN1+30(8).
  ENDCASE.
  MOVE FN1 TO FN2.
  MOVE FN1 TO FN3.
  WRITE '.HHH' TO FN1+38(4).
  WRITE '.FFF' TO FN2+38(4).
  WRITE '.EEE' TO FN3+38(4).
  CONDENSE FN1 NO-GAPS.
  CONDENSE FN2 NO-GAPS.
  CONDENSE FN3 NO-GAPS.
  NAME      = R-NAME.
  CASE FUNC.
    WHEN 'D'.
      PERFORM DOWNLOAD_OBJECTS.
      CASE FLAG.
        WHEN ' '.             " If not being called by another program
          IF OBJECTS = 'B'
          OR OBJECTS = 'A'.
            WRITE: / 'ABAP :', R-NAME, 'has been unloaded'.
          ENDIF.
        WHEN OTHERS.
      ENDCASE.
      IF OBJECTS = 'B'
      OR OBJECTS = 'D'.
        DESCRIBE TABLE T LINES I.
        IF I = 0.
          IF FLAG = ' '.
            WRITE: / 'No Dynpros were found for unload function'.
          ENDIF.
        ELSE.
          IF FLAG = ' '.
            WRITE: / 'The following Dynpros have been unloaded : '.
            PERFORM LOOP_THROUGH_T.
          ENDIF.
        ENDIF.
      ENDIF.
    WHEN 'U'.
      PERFORM UPLOAD_OBJECTS.
      IF OBJECTS = 'B'
      OR OBJECTS = 'D'.
        DESCRIBE TABLE T LINES I.
        CASE I.
          WHEN 0.
          IF FLAG = ' '.
            WRITE:  / 'No Dynpros were found for restore function'.
          ENDIF.
        WHEN OTHERS.
          IF FLAG = ' '.
            WRITE: / 'The following Dynpros have been restored : '.
            PERFORM LOOP_THROUGH_T.
          ENDIF.
         ENDCASE.
      ENDIF.
      IF OBJECTS = 'B'
      OR OBJECTS = 'A'.
        IF FLAG = ' '.
          IF MAIN EQ 'Y'.
             CASE OLDNAME.
             WHEN SPACE.
               WRITE: / 'ABAP :', R-NAME, 'has been restored'.
             WHEN OTHERS.
              WRITE: / 'ABAP :', R-NAME, 'has been restored -',
                     'original name :', OLDNAME.
          ENDCASE.
          ELSE.
               WRITE: / 'ABAP :', R-NAME, 'has been restored'.
        ENDIF.
       ENDIF.
      ENDIF.
  ENDCASE.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*      print progname + dynpro nrs that have been processed.     */
*/*                                                                */
*/******************************************************************/
FORM LOOP_THROUGH_T.
  LOOP AT T.
    WRITE: / R-NAME, T-NUMBER.
  ENDLOOP.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*            Download Objects                                    */
*/*                                                                */
*/******************************************************************/
FORM DOWNLOAD_OBJECTS.
  CASE OBJECTS.
    WHEN 'A'.                          "ABAP source, docu, text, attr
      PERFORM UNLOAD_ABAP.             "ABAP source, texts, attr
      CASE INCLUDES.                   "Included file wanted
        WHEN 'Y'.
          PERFORM SCAN4-INCLUDES.
      ENDCASE.
      PERFORM UNLOAD_CUA.              "CUA stuff
      PERFORM DOWNLOAD_DATA.           "Download EEE file to PC
    WHEN 'B'.
      PERFORM UNLOAD_ABAP.             "ABAP source, texts, attr
      CASE INCLUDES.                   "Included file wanted
        WHEN 'Y'.
          PERFORM SCAN4-INCLUDES.
      ENDCASE.
      PERFORM UNLOAD_CUA.              "CUA stuff
      PERFORM BUILD_T.        "Build table of all dynpros in ABAP
      DESCRIBE TABLE T LINES I.
      CASE I.
        WHEN 0.            "if no dynpros exist then cannot download any
          PERFORM DOWNLOAD_DATA.       "Download EEE file to PC
        WHEN OTHERS.
          PERFORM UNLOAD_DYNPROS.      "Get Raw dynpros from SAP
          PERFORM UNLOAD_DYNPRO_COMPONENTS.  "Convert to table
          PERFORM DOWNLOAD_DATA.       "Download ABAP etc. to PC
          PERFORM DOWNLOAD_BIN_H1.     "Download dynpro header
          PERFORM DOWNLOAD_BIN_F1.     "Download dynpro fields
      ENDCASE.
    WHEN 'D'.                          "Dynpro Header, fields, logic
      PERFORM BUILD_T.        "Build table of all dynpros in ABAP
      DESCRIBE TABLE T LINES I.
      CASE I.
        WHEN 0.                        "if no dynpros cannot download
        WHEN OTHERS.
          PERFORM UNLOAD_DYNPROS.      "Download dynpros, etc.
          PERFORM UNLOAD_DYNPRO_COMPONENTS.    "Dynpro stuff to PC
          PERFORM DOWNLOAD_DATA.       "Download EEE file to PC
          PERFORM DOWNLOAD_BIN_F1.
          PERFORM DOWNLOAD_BIN_H1.
      ENDCASE.
  ENDCASE.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*  Split ABAP up into its component parts                        */
*/*                                                                */
*/*                           A) Program source (72)               */
*/*                           B) Texts          (132)              */
*/*                           C) Attributes     (117)              */
*/*                           D) CUA stuff      (Various)          */
*/*                                                                */
*/******************************************************************/
FORM UNLOAD_ABAP.
*/******************************************************************/
*/*                                                                */
*/*    Get ABAP language. Only required on download.               */
*/*                                                                */
*/******************************************************************/
  SELECT SINGLE * FROM TRDIR
    WHERE NAME EQ R-NAME.
  MOVE TRDIR-RLOAD TO R-LANGUAGE.
  READ REPORT R-NAME INTO S.           "Get source into table S
  MOVE '????SRCE' TO S-TXT.
  INSERT  S INDEX 1.
*/******************************************************************/
*/*                                                                */
*/*    Text elements, Numbered texts, headings, selection texts    */
*/*    Read text elements with logon language. If they don't       */
*/*    exist read with the value taken from TRDIR.                 */
*/*                                                                */
*/******************************************************************/
  READ TEXTPOOL R-NAME INTO U LANGUAGE SY-LANGU.
  IF SY-SUBRC NE 0.
  READ TEXTPOOL R-NAME INTO U LANGUAGE R-LANGUAGE.
  ENDIF.
  DESCRIBE TABLE U LINES I.
  CASE I.
    WHEN 0.
    WHEN OTHERS.
      MOVE '????TEXT' TO S-TXT.
      APPEND S.
      LOOP AT U.
        MOVE U-TXT TO S-TXT.
        APPEND S.
        DELETE U.
      ENDLOOP.
  ENDCASE.
*/******************************************************************/
*/*                                                                */
*/*    Retrieve Attributes from TRDIR and add to table S           */
*/*    Change language to logged on language                       */
*/*                                                                */
*/******************************************************************/
  MOVE '????ATTR' TO S-TXT.
  APPEND S.
  SELECT SINGLE * FROM TRDIR
         WHERE NAME EQ R-NAME.
  MOVE SY-LANGU TO TRDIR-RLOAD.
  MOVE-CORRESPONDING TRDIR TO DIR.
  MOVE DIR TO S-TXT.
  APPEND S.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*             retrieve CUA stuff and append to table S.          */
*/*                                                                */
*/******************************************************************/
FORM UNLOAD_CUA.
  MOVE R-NAME TO EU_KEY-NAME.          "Program name for CUA
  MOVE 'D' TO EU_KEY-SPRSL.            "CUA seems to want D as lang
* MOVE R-LANGUAGE TO EU_KEY-SPRSL.     "Language              "rel 2.2
*  IMPORT STA FUN MEN MTX ACT BUT PFK SET LAST INC STX DOC    "rel 2.2
  IMPORT STA STX FUN MEN MTX ACT BUT PFK SET LAST INC DOC     "rel 3.0
         ATT FDN MDN SYM FIN           "rel 3.0
          FROM DATABASE EUDB(CU) ID EU_KEY.
  IF SY-SUBRC NE 0.                    "No statuses
    EXIT.
  ENDIF.
* read titles in logged on language. If not present use
* language from TRDIR.
  SELECT * FROM TITLE WHERE PROGNAME   EQ R-NAME
                      AND   DDLANGUAGE EQ SY-LANGU.
    MOVE-CORRESPONDING TITLE TO TIT.
    APPEND TIT.
  ENDSELECT.
IF SY-SUBRC NE 0.
  SELECT * FROM TITLE WHERE PROGNAME   EQ R-NAME
                      AND   DDLANGUAGE EQ R-LANGUAGE.
    MOVE-CORRESPONDING TITLE TO TIT.
    APPEND TIT.
  ENDSELECT.
ENDIF.
  DESCRIBE TABLE STA LINES I.
  IF   I > 0.
    MOVE '????STAT' TO S-TXT.
    APPEND S.
    LOOP AT STA.
      MOVE STA TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE FUN LINES I.
  IF   I > 0.
    MOVE '????FUNC' TO S-TXT.
    APPEND S.
    LOOP AT FUN.
      MOVE FUN TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE MEN LINES I.
  IF   I > 0.
    MOVE '????MEN1' TO S-TXT.
    APPEND S.
    LOOP AT MEN.
      MOVE MEN TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE MTX LINES I.
  IF   I > 0.
    MOVE '????MTX1' TO S-TXT.
    APPEND S.
    LOOP AT MTX.
      MOVE MTX TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE ACT LINES I.
  IF   I > 0.
    MOVE '????ACTN' TO S-TXT.
    APPEND S.
    LOOP AT ACT.
      MOVE ACT TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE BUT LINES I.
  IF   I > 0.
    MOVE '????BUTN' TO S-TXT.
    APPEND S.
    LOOP AT BUT.
      MOVE BUT TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE PFK LINES I.
  IF   I > 0.
    MOVE '????PFKY' TO S-TXT.
    APPEND S.
    LOOP AT PFK.
      MOVE PFK TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE SET LINES I.
  IF   I > 0.
    MOVE '????SETS' TO S-TXT.
    APPEND S.
    LOOP AT SET.
      MOVE SET TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  IF LAST NE SPACE.
    MOVE '????LIST' TO S-TXT.
    APPEND S.
    MOVE LAST TO S-TXT.
    APPEND S.
  ENDIF.
  DESCRIBE TABLE INC LINES I.
  IF   I > 0.
    MOVE '????INCL' TO S-TXT.
    APPEND S.
    LOOP AT INC.
      MOVE INC TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE STX LINES I.
  IF   I > 0.
    MOVE '????STXT' TO S-TXT.
    APPEND S.
    LOOP AT STX.
      MOVE STX TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE DOC LINES I.
  IF   I > 0.
    MOVE '????DOCN' TO S-TXT.
    APPEND S.
    LOOP AT DOC.
      MOVE DOC TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE TIT LINES I.
  IF   I > 0.
    MOVE '????TITL' TO S-TXT.
    APPEND S.
    LOOP AT TIT.
      MOVE TIT TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
* Next 5 tables are rel 3.0 specific  (ATT, FDN, MDN, SYM, FIN)
  DESCRIBE TABLE ATT LINES I.
  IF   I > 0.
    MOVE '????VATT' TO S-TXT.
    APPEND S.
    LOOP AT ATT.
      MOVE ATT TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE FDN LINES I.
  IF   I > 0.
    MOVE '????VFDN' TO S-TXT.
    APPEND S.
    LOOP AT FDN.
      MOVE FDN TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE MDN LINES I.
  IF   I > 0.
    MOVE '????VMDN' TO S-TXT.
    APPEND S.
    LOOP AT MDN.
      MOVE MDN TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE SYM LINES I.
  IF   I > 0.
    MOVE '????VSYM' TO S-TXT.
    APPEND S.
    LOOP AT SYM.
      MOVE SYM TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
  DESCRIBE TABLE FIN LINES I.
  IF   I > 0.
    MOVE '????VFIN' TO S-TXT.
    APPEND S.
    LOOP AT FIN.
      MOVE FIN TO S-TXT.
      APPEND S.
    ENDLOOP.
  ENDIF.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*            Upload Objects.                                     */
*/*                                                                */
*/*  Note : When uploading an ABAP the change the original client  */
*/*         to the one you are logged on to. This is a throwback   */
*/*         to SAP R2 (IBM mainframe) where ABAP's were client     */
*/*         dependent except for those in client 0. In R3 - all    */
*/*         releases - ABAP's are no longer client dependent.      */
*/*                                                                */
*/******************************************************************/
FORM UPLOAD_OBJECTS.
  PERFORM UPLOAD_EEE.                  "ABAP,texts,attr dynpro logic
  IF OBJECTS = 'B'
  OR OBJECTS = 'D'.
    DESCRIBE TABLE E1 LINES I.
    IF I > 0.                          "Do dynpro components exist
      PERFORM UPLOAD_HHH.              "dynpro header
      PERFORM UPLOAD_FFF.              "dynpro fields.
      PERFORM RECONSTRUCT_DYNPROS.     "load + gen dynpros
    ENDIF.
  ENDIF.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*            Build table containing dynpro names and numbers     */
*/*                                                                */
*/******************************************************************/
FORM BUILD_T.
  SELECT * FROM D020S WHERE PROG EQ R-NAME.
    T-NUMBER = D020S-DNUM.
    T-NAME   = D020S-PROG.
    APPEND T.
  ENDSELECT.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*  Split dynpros into constituent parts.                         */
*/*                                                                */
*/******************************************************************/
FORM UNLOAD_DYNPROS.
  MOVE 'Y' TO FIRST-TIME.
  LOOP AT T.
    REFRESH: F, E.
    CLEAR: H, F, E.
    PERFORM BUILD_HHH.                 "Dynpro Header
    PERFORM BUILD_FFF.                 "Dynpro Fields
    PERFORM BUILD_EEE_DYNP.            "Dynpro Logic
  ENDLOOP.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*   Header    H length 284.                                      */
*/*                                                                */
*/******************************************************************/
FORM BUILD_HHH.
  MOVE T-NAME TO DYNNAME(8).
  MOVE T-NUMBER TO DYNNAME+8(4).
  IMPORT DYNPRO H F E M ID DYNNAME.
  MOVE T-NAME TO H1-NAME.
  MOVE T-NUMBER TO H1-NUMBER.
  MOVE-CORRESPONDING H TO H1.
  APPEND H1.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*   Fields    D021S Len 87.                                      */
*/*                                                                */
*/******************************************************************/
FORM BUILD_FFF.
  MOVE T-NAME TO F1-NAME.
  MOVE T-NUMBER TO F1-NUMBER.
  LOOP AT F.
    MOVE-CORRESPONDING F TO F1.
    APPEND F1.
    DELETE F.
  ENDLOOP.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*   Dynpro Logic  D022S          E                               */
*/*                                                                */
*/******************************************************************/
FORM BUILD_EEE_DYNP.
  MOVE T-NAME TO E1-NAME.
  MOVE T-NUMBER TO E1-NUMBER.
  LOOP AT E.
    MOVE-CORRESPONDING E TO E1.
    APPEND E1.
    DELETE E.
  ENDLOOP.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*        Unload Constituent parts of dynpro.                     */
*/*                                                                */
*/******************************************************************/
FORM UNLOAD_DYNPRO_COMPONENTS.
  MOVE '????LOGC' TO S-TXT.
  APPEND S.
  LOOP AT E1.
    MOVE E1 TO S-TXT.
    APPEND S.
    DELETE E1.
  ENDLOOP.
  FREE E1.
  LOOP AT T.
    MOVE 'N' TO FOUND.
    SELECT SINGLE * FROM D020T            "use logged on language
           WHERE  PROG EQ T-NAME
            AND   DYNR EQ T-NUMBER
            AND   LANG EQ SY-LANGU.
    IF SY-SUBRC NE 0.        "try original language.
    SELECT SINGLE * FROM D020T
           WHERE  PROG EQ T-NAME
            AND   DYNR EQ T-NUMBER
            AND   LANG EQ R-LANGUAGE.
  ENDIF.
    IF SY-SUBRC EQ 0.
      IF FOUND = 'N'.
        MOVE '????DTIT' TO S-TXT.
        APPEND S.
        MOVE 'Y' TO FOUND.
      ENDIF.
      MOVE T-NAME TO S-TXT.
      WRITE T-NUMBER TO S-TXT+8(4).
      WRITE D020T-DTXT TO S-TXT+12(60).
      APPEND S.
    ENDIF.
    MOVE 'N' TO FOUND.
    SELECT  * FROM D021T
           WHERE  PROG EQ T-NAME
            AND   DYNR EQ T-NUMBER
            AND   LANG EQ SY-LANGU.      "logged on language
      IF FOUND = 'N'.
        MOVE '????DTXT' TO S-TXT.
        APPEND S.
        MOVE 'Y' TO FOUND.
      ENDIF.
      MOVE-CORRESPONDING D021T TO DTXT.
      MOVE DTXT TO S-TXT.
      APPEND S.
    ENDSELECT.
    CASE SY-SUBRC.
    WHEN 0.
    WHEN OTHERS.            "try original language
    SELECT  * FROM D021T
           WHERE  PROG EQ T-NAME
            AND   DYNR EQ T-NUMBER
            AND   LANG EQ R-LANGUAGE.
      IF FOUND = 'N'.
        MOVE '????DTXT' TO S-TXT.
        APPEND S.
        MOVE 'Y' TO FOUND.
      ENDIF.
      MOVE-CORRESPONDING D021T TO DTXT.
      MOVE DTXT TO S-TXT.
      APPEND S.
    ENDSELECT.
   ENDCASE.
  ENDLOOP.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*     Build the original dynpro component tables.                */
*/*     Table H1 contains 1 entry for each dynpro. H1 contains     */
*/*     the header for the dynpro prefixed by the program name     */
*/*     and dynpro number.                                         */
*/*     By looping round this table we can re-build the F          */
*/*     (Fields) and E (Logic) components. By stripping off the    */
*/*     program name and dynpro number the original tables are     */
*/*     re-created. (Tables F1 and E1 also have a prefix of        */
*/*     Program name and dynpro nr).                               */
*/*     After the original set of tables has been re-created we    */
*/*     use R3 - Undocumented - SYSTEM-CALL to generate the screen */
*/*     and then get the next entry in table H1 to build the       */
*/*     next screen.                                               */
*/*                                                                */
*/*    NOTE : Abap statement GENERATE DYNPRO is                    */
*/*           not officially supported and is undocumented         */
*/*           as far as we mere users are concerned so this        */
*/*           might suddenly stop working !! (Jim Hawthorne)       */
*/*                                                                */
*/******************************************************************/
FORM RECONSTRUCT_DYNPROS.
  LOOP AT H1.
    CASE MAIN.
        PERFORM RECONSTRUCT_F.
        PERFORM RECONSTRUCT_E.
      WHEN 'Y'.
        IF H1-NAME NE REPID.
          MOVE H1-NAME TO OLDNAME.
        ENDIF.
        MOVE REPID TO H1-NAME.
    ENDCASE.
    MOVE-CORRESPONDING H1 TO H.
    MOVE H1-NAME TO H-PROG.
    MOVE H1-NAME TO DYNNAME(8).
    MOVE H1-NUMBER TO H-DNUM.
    WRITE H1-NUMBER TO DYNNAME+8(4).
    EXPORT DYNPRO H F E M ID DYNNAME.
*   SYSTEM-CALL GENERATE-SCREEN DYNNAME.          "Up to rel 2.2
    GENERATE DYNPRO H F E M ID DYNNAME "R 3.0
                        MESSAGE DYNPRO_MESSAGE
                        LINE    DYNPRO_LINE
                        WORD    DYNPRO_WORD.
    REFRESH: M, F, E.
    CLEAR: M, H, F, E.
  ENDLOOP.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*               Re-build Fields table                            */
*/*                                                                */
*/******************************************************************/
FORM RECONSTRUCT_F.
  LOOP AT F1  WHERE NAME EQ H1-NAME AND
              NUMBER EQ H1-NUMBER.
    MOVE-CORRESPONDING F1 TO F.
    APPEND F.
  ENDLOOP.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*               Re-build Logic table                             */
*/*                                                                */
*/******************************************************************/
FORM RECONSTRUCT_E.
  LOOP AT E1  WHERE NAME EQ H1-NAME AND
              NUMBER EQ H1-NUMBER.
    MOVE-CORRESPONDING E1 TO E.
    APPEND E.
  ENDLOOP.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*         scan for included files                                */
*/*                                                                */
*/******************************************************************/
FORM SCAN4-INCLUDES.
  IF FUNC = 'D'.    "Downloads - whole table needs to be scanned
    LOOP AT S.
      PERFORM SEARCH-FUNC.
    ENDLOOP.
  ENDIF.
 IF FUNC = 'U'.  "On upload scan line by line as we are re-building abap
    PERFORM SEARCH-FUNC.
  ENDIF.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*         scan for text INCLUDE xxxxxxxx                         */
*/*         reject INCLUDE STRUCTURE as structure not a valid      */
*/*         program name                                           */
*/*                                                                */
*/******************************************************************/
FORM SEARCH-FUNC.
  CONDENSE S-TXT.
  SEARCH S-TXT FOR '.INCLUDE .'.
  CASE SY-SUBRC.
    WHEN 0.
      IF S-TXT+8(9) NE 'STRUCTURE'.
    IF SY-FDPOS EQ 0.  "INCLUDE must be in pos 1 (by reason of condense)
          MOVE S-TXT+8(8) TO R1-NAME.
          APPEND R1.
        ENDIF.
      ENDIF.
  ENDCASE.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*          Download table S.                                     */
*/*                                                                */
*/******************************************************************/
FORM DOWNLOAD_DATA.
  CALL FUNCTION 'WS_DOWNLOAD'
       EXPORTING
            FILENAME = FN3
            FILETYPE = 'ASC'
       TABLES
            DATA_TAB = S.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*          Download Binary files H1                              */
*/*                                                                */
*/******************************************************************/
FORM DOWNLOAD_BIN_H1.
  DESCRIBE FIELD H1 LENGTH J.
  DESCRIBE TABLE H1 LINES I.
  NR_OF_BYTES = I * J.
  CALL FUNCTION 'WS_DOWNLOAD'
       EXPORTING
            FILENAME     = FN1
            FILETYPE     = 'BIN'
            BIN_FILESIZE = NR_OF_BYTES
       IMPORTING
            FILELENGTH   = FILESIZE
       TABLES
            DATA_TAB     = H1.
ENDFORM.

*/******************************************************************/
*/*                                                                */
*/*          Download Binary files F1                              */
*/*                                                                */
*/******************************************************************/
FORM DOWNLOAD_BIN_F1.
  DESCRIBE FIELD F1 LENGTH J.
  DESCRIBE TABLE F1 LINES I.
  NR_OF_BYTES = I * J.
  CALL FUNCTION 'WS_DOWNLOAD'
       EXPORTING
            FILENAME     = FN2
            FILETYPE     = 'BIN'
            BIN_FILESIZE = NR_OF_BYTES
       IMPORTING
            FILELENGTH   = FILESIZE
       TABLES
            DATA_TAB     = F1.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*          Upload data from file .EEE                            */
*/*                                                                */
*/******************************************************************/
FORM UPLOAD_EEE.
  MOVE 'Y' TO FIRST-TIME.
  CALL FUNCTION 'WS_UPLOAD'
       EXPORTING
            FILENAME   = FN3
            FILETYPE   = 'ASC'
       IMPORTING
            FILELENGTH = NR_OF_BYTES
       TABLES
            DATA_TAB   = S1.
  LOOP AT S1.
    IF S1-TXT(4) = '????'.
      MOVE S1-TXT(8) TO NEW-FUNC.
      IF FIRST-TIME = 'Y'.
        MOVE S1-TXT(8) TO OLD-FUNC.
        MOVE 'N' TO FIRST-TIME.
      ELSE.
        PERFORM STORE_COMPONENT.
        MOVE NEW-FUNC TO OLD-FUNC.
      ENDIF.
    ENDIF.
    IF S1-TXT(4) NE '????'.
      CASE OLD-FUNC.
        WHEN '????LOGC'.               "Dynpro Logic
          IF OBJECTS = 'B'
          OR OBJECTS = 'D'.
            PERFORM REBUILD-COMPONENT.
          ENDIF.
        WHEN '????DTIT'.               "Dynpro title (short text)
          IF OBJECTS = 'B'
          OR OBJECTS = 'D'.
            PERFORM REBUILD-COMPONENT.
          ENDIF.
        WHEN '????DTXT'.               "Dynpro fields keyword texts
          IF OBJECTS = 'B'
          OR OBJECTS = 'D'.
            PERFORM REBUILD-COMPONENT.
          ENDIF.
        WHEN OTHERS.
          IF OBJECTS = 'A'
          OR OBJECTS = 'B'.
            PERFORM REBUILD-COMPONENT.
          ENDIF.
      ENDCASE.
    ENDIF.
  ENDLOOP.
  PERFORM STORE_COMPONENT.         "last component still to be processed
  IF OBJECTS = 'A'
  OR OBJECTS = 'B'.
    PERFORM REBUILD-CUA.               "re-build CUA, statuses, pfk etc
  ENDIF.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*          Upload Dynpro headers (HHH) and fields (FFF)          */
*/*          titles and dynpro logic is contained in file .EEE     */
*/*          and has already been processed.                       */
*/*                                                                */
*/******************************************************************/
FORM UPLOAD_HHH.
  CALL FUNCTION 'WS_UPLOAD'
       EXPORTING
            FILENAME   = FN1
            FILETYPE   = 'BIN'
       IMPORTING
            FILELENGTH = NR_OF_BYTES
       TABLES
            DATA_TAB   = H1.
  LOOP AT H1.
    MOVE H1-NAME TO T-NAME.
    MOVE H1-NUMBER TO T-NUMBER.
    APPEND T.
  ENDLOOP.
ENDFORM.

*/******************************************************************/
*/*                                                                */
*/*           Upload Binary file F1 - Dynpro fields                */
*/*                                                                */
*/******************************************************************/
FORM UPLOAD_FFF.
  CALL FUNCTION 'WS_UPLOAD'
       EXPORTING
            FILENAME   = FN2
            FILETYPE   = 'BIN'
       IMPORTING
            FILELENGTH = NR_OF_BYTES
       TABLES
            DATA_TAB   = F1.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*  Re-construct data from file .EEE                              */
*/*                                                                */
*/******************************************************************/
FORM REBUILD-COMPONENT.
  CASE OLD-FUNC.
    WHEN '????LOGC'.                   "Dynpro LOGIC.
      MOVE S1-TXT TO E1.
      APPEND E1.
*/******************************************************************/
*/*                                                                */
*/*         Load ABAP Source code, CUA, pfkeys etc to int tables   */
*/*                                                                */
*/******************************************************************/
    WHEN '????SRCE'.
      MOVE S1-TXT TO S-TXT.
      APPEND S.
      CASE INCLUDES.                   "Included file wanted
        WHEN 'Y'.
          PERFORM SCAN4-INCLUDES.
      ENDCASE.
    WHEN '????STAT'.
      MOVE S1-TXT TO STA.
      APPEND STA.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????FUNC'.
      MOVE S1-TXT TO FUN.
      APPEND FUN.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????MEN1'.
      MOVE S1-TXT TO MEN.
      APPEND MEN.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????MTX1'.
      MOVE S1-TXT TO MTX.
      APPEND MTX.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????ACTN'.
      MOVE S1-TXT TO ACT.
      APPEND ACT.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????BUTN'.
      MOVE S1-TXT TO BUT.
      APPEND BUT.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????PFKY'.
      MOVE S1-TXT TO PFK.
      APPEND PFK.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????SETS'.
      MOVE S1-TXT TO SET.
      APPEND SET.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????LIST'.
      MOVE S1-TXT TO LAST.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????INCL'.
      MOVE S1-TXT TO INC.
      APPEND INC.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????STXT'.
      MOVE S1-TXT TO STX.
      APPEND STX.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????DOCN'.
      MOVE S1-TXT TO DOC.
      APPEND DOC.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????TITL'.
      MOVE S1-TXT TO TIT.
      APPEND TIT.
      MOVE 'Y' TO CUA-FLAG.
* next 5 tables (ATT FDN MDN SYM and FIN) are rel 3.0 specific
    WHEN '????VATT'.
      MOVE S1-TXT TO ATT.
      APPEND ATT.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????VFDN'.
      MOVE S1-TXT TO FDN.
      APPEND FDN.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????VMDN'.
      MOVE S1-TXT TO MDN.
      APPEND MDN.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????VSYM'.
      MOVE S1-TXT TO SYM.
      APPEND SYM.
      MOVE 'Y' TO CUA-FLAG.
    WHEN '????VFIN'.
      MOVE S1-TXT TO FIN.
      APPEND FIN.
      MOVE 'Y' TO CUA-FLAG.
*/******************************************************************/
*/*                                                                */
*/*         Load ABAP Text elements (Max length 132 - the system   */
*/*         allows 255 but this program handles 132 only)          */
*/*                                                                */
*/******************************************************************/
    WHEN '????TEXT'.
      MOVE S1-TXT TO U-TXT.
      APPEND U.
*/******************************************************************/
*/*                                                                */
*/*         Update ABAP's Attributes.                              */
*/*                                                                */
*/*   Ensure Attribute updated before dynpro text or language      */
*/*   may be wrong. If language field is blank then default        */
*/*   (logon) language will be used                                */
*/*                                                                */
*/******************************************************************/
    WHEN '????ATTR'.
      MOVE S1-TXT TO DIR.
      MOVE SY-MANDT TO NUM.
      MOVE NUM TO DIR-RMAND.           "Ensure uploaded to cor. client
      CASE MAIN.
        WHEN 'Y'.
          IF REPID NE DIR-NAME.
            MOVE DIR-NAME TO OLDNAME.
          ENDIF.
          MOVE REPID TO DIR-NAME.
      ENDCASE.
      PERFORM UPDATE_TRDIR.
    WHEN '????DTIT'.                   "Dynpro title
      CLEAR TRDIR.
      SELECT SINGLE * FROM TRDIR WHERE NAME EQ R-NAME.
      CASE MAIN.
        WHEN 'Y'.
          WRITE REPID TO D020T-PROG.
        WHEN OTHERS.
          WRITE S1-TXT(8) TO D020T-PROG.
      ENDCASE.
      WRITE S1-TXT+8(4) TO D020T-DYNR.
      IF TRDIR-RLOAD EQ SPACE.
        MOVE SY-LANGU TO TRDIR-RLOAD.
      ENDIF.
      MOVE TRDIR-RLOAD TO D020T-LANG.
      WRITE S1-TXT+12(60) TO D020T-DTXT.
      MODIFY D020T.
    WHEN '????DTXT'.
      MOVE S1-TXT TO DTXT.
      MOVE-CORRESPONDING DTXT TO D021T.
      CASE MAIN.
        WHEN 'Y'.
          WRITE REPID TO D021T-PROG.
        WHEN OTHERS.
          WRITE S1-TXT(8) TO D021T-PROG.
      ENDCASE.
      MODIFY D021T.
  ENDCASE.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*  Store re-constructed component of ABAP back on to the library */
*/*  Note that any attribute found has already been stored back    */
*/*  on TRDIR.                                                     */
*/*                                                                */
*/******************************************************************/
FORM STORE_COMPONENT.
  IF OBJECTS = 'B'
  OR OBJECTS = 'A'.
    CASE OLD-FUNC.                     "ABAP source.
*/******************************************************************/
*/*                                                                */
*/*     Store ABAP source code back into the library               */
*/*                                                                */
*/******************************************************************/
      WHEN '????SRCE'.
        CASE MAIN.
          WHEN 'Y'.
            INSERT REPORT REPID FROM S.
          WHEN OTHERS.
            INSERT REPORT R-NAME FROM S.
        ENDCASE.
        REFRESH S.
*/******************************************************************/
*/*                                                                */
*/*     Store ABAP Text Elements Back into Library                 */
*/*                                                                */
*/******************************************************************/
      WHEN '????TEXT'.
        CASE MAIN.
          WHEN 'Y'.
            INSERT TEXTPOOL REPID FROM U LANGUAGE  SY-LANGU.
          WHEN OTHERS.
            INSERT TEXTPOOL R-NAME FROM U LANGUAGE  SY-LANGU.
        ENDCASE.
        REFRESH U.
    ENDCASE.
  ENDIF.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*             Update Attributes                                  */
*/*                                                                */
*/******************************************************************/
FORM UPDATE_TRDIR.
  MOVE-CORRESPONDING DIR TO TRDIR.
  MODIFY TRDIR.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*   re-build the  CUA, update the title table (if any entries   */
*/*   exist) and update EUDB                                       */
*/*   Finally generate the CUA                                     */
*/*                                                                */
*/******************************************************************/
FORM REBUILD-CUA.
  IF CUA-FLAG = 'Y'.
    PERFORM LOAD_CUA USING R-NAME SY-LANGU.
    MOVE SY-LANGU TO TITLE-DDLANGUAGE.
    MOVE R-NAME TO TITLE-PROGNAME.
    LOOP AT TIT.
      MOVE-CORRESPONDING TIT TO TITLE.
      MODIFY TITLE.
    ENDLOOP.
  ENDIF.
ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*          Load the CUA                                          */
*/*                                                                */
*/******************************************************************/
FORM LOAD_CUA USING PROGRAM LANGUAGE.

  EU_KEY-NAME  = PROGRAM.
  EU_KEY-SPRSL = LANGUAGE.
  EU_KEY-SPRSL = 'D'.     "Seems sometimes to work only if D specified
  SELECT SINGLE * FROM EUDB WHERE RELID = 'CU'
                       AND   NAME  = PROGRAM
                       AND   SPRSL = EU_KEY-SPRSL
                       AND   SRTF2 = 0.
  IF SY-SUBRC NE 0.
    CLEAR EUDB.
    EUDB-LANGU = LANGUAGE.
    EUDB-AUTOR = SY-UNAME.
    EUDB-DATUM = SY-DATUM.
    EUDB-ZEIT  = SY-UZEIT.
    EUDB-RELID = 'CU'.
    EUDB-SRTF2 = 0.
    EUDB-NAME  = R-NAME.
  ELSE.
    EUDB-VAUTOR = SY-UNAME.
    EUDB-VDATUM = SY-DATUM.
    EUDB-VZEIT  = SY-UZEIT.
  ENDIF.
  MODIFY EUDB.
  PERFORM TEXTNR.
  SORT MTX.
* EXPORT STA STX FUN MEN MTX ACT BUT PFK SET INC LAST DOC    "rel 2.2
  EXPORT STA STX FUN MEN MTX ACT BUT PFK SET LAST INC DOC    "rel 3.0
          ATT FDN MDN SYM FIN          "rel 3.0
         TO DATABASE EUDB(CU) ID EU_KEY.

ENDFORM.
*/******************************************************************/
*/*                                                                */
*/*           Handle CUA texts                                     */
*/*                                                                */
*/******************************************************************/
FORM TEXTNR.
  DATA: NO TYPE I.
  LOOP AT MTX.
    CHECK MTX-TEXTNR NE MTX-CODE.
    MTX-TEXTNR = MTX-CODE.
    MODIFY MTX.
  ENDLOOP.

  LOOP AT FUN.
    CHECK FUN-TEXTNR = SPACE.
    IF FUN-NO = '01' AND FUN-CODE CN '>0123456789'.
      FUN-TEXTNR = FUN-CODE.
    ELSE.
      NO = LAST-TEXTNR + 1.
      UNPACK NO TO LAST-TEXTNR.
      FUN-TEXTNR = LAST-TEXTNR.
      FUN-TEXTNR(1) = '>'.
    ENDIF.
    MODIFY FUN.
  ENDLOOP.
ENDFORM.
