REPORT ZAL_ABAP message-id 26 line-size 255
no standard page heading.
* ZDPR_DE3.
PARAMETER DOWNLOAD(1) DEFAULT 'N' lower case. "N-svr,Y-clnt
PARAMETER EXECMODE(1) DEFAULT 'D' lower case. "D-dlg,B-btch
PARAMETER OUT_DIR(48) DEFAULT "output file dir
'D:\usr\sap\DE3\sys\global\FIM_Export' lower case.
PARAMETER IN_DIR(48) DEFAULT "input file dir
'D:\FIM_Upload' lower case.

PARAMETER $ZCEFLTR(2048) TYPE C.

PARAMETER $ZCEFL00(45) TYPE C.
PARAMETER $ZCEFL01(45) TYPE C.
PARAMETER $ZCEFL02(45) TYPE C.
PARAMETER $ZCEFL03(45) TYPE C.
PARAMETER $ZCEFL04(45) TYPE C.
PARAMETER $ZCEFL05(45) TYPE C.
PARAMETER $ZCEFL06(45) TYPE C.
PARAMETER $ZCEFL07(45) TYPE C.
PARAMETER $ZCEFL08(45) TYPE C.
PARAMETER $ZCEFL09(45) TYPE C.
PARAMETER $ZCEFL10(45) TYPE C.
PARAMETER $ZCEFL11(45) TYPE C.
PARAMETER $ZCEFL12(45) TYPE C.
PARAMETER $ZCEFL13(45) TYPE C.
PARAMETER $ZCEFL14(45) TYPE C.
PARAMETER $ZCEFL15(45) TYPE C.
PARAMETER $ZCEFL16(45) TYPE C.
PARAMETER $ZCEFL17(45) TYPE C.
PARAMETER $ZCEFL18(45) TYPE C.
PARAMETER $ZCEFL19(45) TYPE C.
PARAMETER $ZCEFL20(45) TYPE C.
PARAMETER $ZCEFL21(45) TYPE C.
PARAMETER $ZCEFL22(45) TYPE C.
PARAMETER $ZCEFL23(45) TYPE C.
PARAMETER $ZCEFL24(45) TYPE C.
PARAMETER $ZCEFL25(45) TYPE C.
PARAMETER $ZCEFL26(45) TYPE C.
PARAMETER $ZCEFL27(45) TYPE C.
PARAMETER $ZCEFL28(45) TYPE C.
PARAMETER $ZCEFL29(45) TYPE C.
PARAMETER $ZCEFL30(45) TYPE C.
PARAMETER $ZCEFL31(45) TYPE C.
PARAMETER $ZCEFL32(45) TYPE C.
PARAMETER $ZCEFL33(45) TYPE C.
PARAMETER $ZCEFL34(45) TYPE C.
PARAMETER $ZCEFL35(45) TYPE C.
PARAMETER $ZCEFL36(45) TYPE C.
PARAMETER $ZCEFL37(45) TYPE C.
PARAMETER $ZCEFL38(45) TYPE C.
PARAMETER $ZCEFL39(45) TYPE C.
PARAMETER $ZCEFL40(45) TYPE C.
PARAMETER $ZCEFL41(45) TYPE C.
PARAMETER $ZCEFL42(45) TYPE C.
PARAMETER $ZCEFL43(45) TYPE C.
PARAMETER $ZCEFL44(45) TYPE C.
IF NOT $ZCEFL00 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL00 $ZCEFL01 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL02 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL02 $ZCEFL03 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL04 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL04 $ZCEFL05 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL06 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL06 $ZCEFL07 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL08 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL08 $ZCEFL09 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL10 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL10 $ZCEFL11 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL12 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL12 $ZCEFL13 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL14 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL14 $ZCEFL15 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL16 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL16 $ZCEFL17 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL18 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL18 $ZCEFL19 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL20 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL20 $ZCEFL21 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL22 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL22 $ZCEFL23 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL24 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL24 $ZCEFL25 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL26 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL26 $ZCEFL27 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL28 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL28 $ZCEFL29 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL30 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL30 $ZCEFL31 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL32 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL32 $ZCEFL33 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL34 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL34 $ZCEFL35 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL36 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL36 $ZCEFL37 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL38 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL38 $ZCEFL39 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL40 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL40 $ZCEFL41 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL42 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL42 $ZCEFL43 INTO $ZCEFLTR.
ENDIF.
IF NOT $ZCEFL44 IS INITIAL.
  CONCATENATE $ZCEFLTR $ZCEFL44 INTO $ZCEFLTR.
ENDIF.
PARAMETER P_DF_VK(40) DEFAULT "ABAP data flow object key
'' lower case.
PARAMETER P_DI_GEN(40) DEFAULT "DI version that generated ABAP
'' lower case.

*** Machine generated ABAP. Do not modify.            ***
*** (C)Copyright Business Objects S.A.  All rights reserved. ***
*
* Date Time:
*    04/05/11 14:21:22
* SAP used for generated this ABAP:
*    Release: 702
*    Host   : de3tdc00.wdf.sap.corp
*
* ABAP Dataflow Name:
*    DF_EXTRACTOR_DPR_DE3
* ABAP program name in SAP:
*  ZDPR_DE3
* Generated ABAP file name:
*    DPR_DE3
INCLUDE LRSAPD00.
TYPE-POOLS: RSAP, RSAOT, RSFH, SRSC, ABAP.

DATA: begin of ITAB2 occurs 0,
PRCTR(10) TYPE C,
BALANCE(16) TYPE P DECIMALS 2,
TURNOVER(16) TYPE P DECIMALS 2,
RMVCT(3) TYPE C,
RACCT(10) TYPE C,
CURTYPE(2) TYPE C,
CURRUNIT(5) TYPE C,
FISCPER(7) TYPE C,
RBUKRS(4) TYPE C.
DATA: end of ITAB2.

DATA: begin of ITAB3 occurs 0,
PRCTR(10) TYPE C,
BALANCE(16) TYPE P DECIMALS 2,
TURNOVER(16) TYPE P DECIMALS 2,
RMVCT(3) TYPE C,
RACCT(10) TYPE C,
CURTYPE(2) TYPE C,
CURRUNIT(5) TYPE C,
FISCPER(7) TYPE C,
RBUKRS(4) TYPE C.
DATA: end of ITAB3.

data: append_flag(1) value ' ',
      cntbuf type i,
      delimleng type i.

CONSTANTS C_DF_VK(40) VALUE '142'.
CONSTANTS C_DI_GEN(40) VALUE '14.0.0.0'.
DATA WARN_MSG(50).


start-of-selection.




PERFORM FORM2.
PERFORM FORM4.
FREE ITAB3.
PERFORM FORM3.
FREE ITAB2.

end-of-selection.

CLEAR WARN_MSG.

IF NOT P_DF_VK IS INITIAL.
  IF P_DF_VK <> C_DF_VK.
     CONCATENATE '$$Warning$'
                 C_DF_VK
                 '$' INTO WARN_MSG.
  ENDIF.
ENDIF.
IF NOT P_DI_GEN IS INITIAL.
  IF P_DI_GEN <> C_DI_GEN.
     IF WARN_MSG IS INITIAL.
       CONCATENATE '$$Warning$$'
                   C_DI_GEN
                   INTO WARN_MSG.
     ELSE.
       CONCATENATE WARN_MSG
                   C_DI_GEN
                   INTO WARN_MSG.
     ENDIF.
  ENDIF.
ENDIF.

IF NOT WARN_MSG IS INITIAL.
  IF EXECMODE = 'D'.
    WRITE WARN_MSG.
    NEW-LINE.
  ELSE.
    MESSAGE S000 with WARN_MSG.
  ENDIF.
ENDIF.


write  '* Program Complete *'.
write  '(C)Copyright Business Objects S.A.  All rights reserved.'.

FORM FORM2.
DATA ALTMP10(10) TYPE C.
DATA ALTMP11(16) TYPE P DECIMALS 2.
DATA ALTMP12(16) TYPE P DECIMALS 2.
DATA ALTMP13(3) TYPE C.
DATA ALTMP14(10) TYPE C.
DATA ALTMP15(2) TYPE C.
DATA ALTMP16(5) TYPE C.
DATA ALTMP17(7) TYPE C.
DATA ALTMP18(4) TYPE C.



IF ( 1 = 1 ).
DATA: L_T_FIELDS TYPE SBIWA_T_FIELDS WITH HEADER LINE,
      L_T_SELECT TYPE SBIWA_T_SELECT WITH HEADER LINE,
      L_GENFLAG LIKE ROOSOURCE-GENFLAG,
      L_S_REQUEST TYPE RSAP_S_REQUEST,
      L_S_IDOC_PARAMETERS TYPE SBIWI_S_PARAMETERS,
      L_FUNCNAME LIKE TFDIR-FUNCNAME.
L_S_REQUEST-REQOBJTYPE = SBIWI_C_REQOBJTYPE-DAT.
L_S_REQUEST-IOBJECT = '0FI_GL_10'.
L_S_REQUEST-REQUNR = '0FI_GL_10'.
L_S_REQUEST-UPDMODE = SBIWA_C_UPDMODE_FULL.
L_S_REQUEST-IMMEDIATE = SBIWA_C_FLAG_OFF.
L_S_REQUEST-TRSPMODE  = RSFH_C_TFMETHODE-TEST.
L_S_REQUEST-DATAPAKID  = 0.
L_S_IDOC_PARAMETERS-MAXIMUM_SIZE = 100.
L_FUNCNAME = 'FAGL_GET_TT_DATA_LEAD'.
L_GENFLAG = 'X'.

DATA: L_T_SFIELDS TYPE TABLE OF STRING,
  L_SFIELDS TYPE STRING,
  L_T_SROWS TYPE TABLE OF STRING,
  L_SROWS TYPE STRING,
  COUNTER TYPE I,
  L_SELECTION TYPE STRING.
MOVE $ZCEFLTR TO L_SELECTION.
SPLIT L_SELECTION AT ';' INTO TABLE L_T_SROWS.

LOOP AT L_T_SROWS INTO L_SROWS.
  SPLIT L_SROWS AT ',' INTO TABLE L_T_SFIELDS.
  COUNTER = 0.
  LOOP AT L_T_SFIELDS INTO L_SFIELDS.
    ADD 1 TO COUNTER.
    IF COUNTER = 1. " FIELD
      MOVE L_SFIELDS TO L_T_SELECT-FIELDNM.
    ELSEIF COUNTER = 2. " INCLUDING / EXCLUDING
      MOVE L_SFIELDS TO L_T_SELECT-SIGN.
    ELSEIF COUNTER = 3. " OPTION
      MOVE L_SFIELDS TO L_T_SELECT-OPTION.
    ELSEIF COUNTER = 4. " LOW
      MOVE L_SFIELDS TO L_T_SELECT-LOW.
    ELSEIF COUNTER = 5. " HIGH
      MOVE L_SFIELDS TO L_T_SELECT-HIGH.
    ENDIF.
  ENDLOOP.
  APPEND L_T_SELECT.
ENDLOOP.
DATA: L_SUBRC LIKE SY-SUBRC.

L_T_FIELDS-FIELDNM = 'PRCTR'.
APPEND L_T_FIELDS.
L_T_FIELDS-FIELDNM = 'BALANCE'.
APPEND L_T_FIELDS.
L_T_FIELDS-FIELDNM = 'TURNOVER'.
APPEND L_T_FIELDS.
L_T_FIELDS-FIELDNM = 'RMVCT'.
APPEND L_T_FIELDS.
L_T_FIELDS-FIELDNM = 'RACCT'.
APPEND L_T_FIELDS.
L_T_FIELDS-FIELDNM = 'CURTYPE'.
APPEND L_T_FIELDS.
L_T_FIELDS-FIELDNM = 'CURRUNIT'.
APPEND L_T_FIELDS.
L_T_FIELDS-FIELDNM = 'FISCPER'.
APPEND L_T_FIELDS.
L_T_FIELDS-FIELDNM = 'RBUKRS'.
APPEND L_T_FIELDS.


PERFORM EXTRACTOR_INIT
    USING    L_T_FIELDS[]
         L_T_SELECT[]
         L_S_REQUEST
         L_S_IDOC_PARAMETERS
         SBIWA_C_FLAG_ON
         SBIWA_C_FLAG_OFF
         L_FUNCNAME
    CHANGING L_SUBRC.
DATA: 0FI_GL_10 TYPE FAGL_EXTSTRUCT_LEAD OCCURS 0 WITH HEADER LINE.
WHILE L_SUBRC = 0.
    PERFORM NEXT_EXTRACTOR_CALL
      TABLES    0FI_GL_10
                L_T_SELECT
               L_T_FIELDS
           USING     L_S_REQUEST
               L_S_IDOC_PARAMETERS
               L_FUNCNAME
               L_GENFLAG
           CHANGING  L_SUBRC.
LOOP AT 0FI_GL_10.
ALTMP10 = 0FI_GL_10-PRCTR.
ALTMP11 = 0FI_GL_10-BALANCE.
ALTMP12 = 0FI_GL_10-TURNOVER.
ALTMP13 = 0FI_GL_10-RMVCT.
ALTMP14 = 0FI_GL_10-RACCT.
ALTMP15 = 0FI_GL_10-CURTYPE.
ALTMP16 = 0FI_GL_10-CURRUNIT.
ALTMP17 = 0FI_GL_10-FISCPER.
ALTMP18 = 0FI_GL_10-RBUKRS.
 move ALTMP10 to ITAB3-PRCTR.
 move ALTMP11 to ITAB3-BALANCE.
 move ALTMP12 to ITAB3-TURNOVER.
 move ALTMP13 to ITAB3-RMVCT.
 move ALTMP14 to ITAB3-RACCT.
 move ALTMP15 to ITAB3-CURTYPE.
 move ALTMP16 to ITAB3-CURRUNIT.
 move ALTMP17 to ITAB3-FISCPER.
 move ALTMP18 to ITAB3-RBUKRS.
 append ITAB3.
ENDLOOP.
REFRESH 0FI_GL_10.
ENDWHILE.
ENDIF.
ENDFORM.

FORM FORM4.
SORT ITAB3 BY
  PRCTR
  BALANCE
  TURNOVER
  RMVCT
  RACCT
  CURTYPE
  CURRUNIT
  FISCPER
  RBUKRS.
delete adjacent duplicates from ITAB3 comparing all fields.

ITAB2[] = ITAB3[].
ENDFORM.

FORM FORM3.
data: outfile(128), ldfile(50).
ldfile = 'DPR_DE3'.
concatenate out_dir ldfile into outfile
  separated by '/'.
data  dlmtlen type i value '1'.
data xdlmtlen type i value '1'.
data:
  ht(1) type c,
  xht(1) type x,
  conv type ref to cl_abap_conv_in_ce.
xht = '7F'.
conv = cl_abap_conv_in_ce=>create(
  encoding = '4110'
  input = xht
).
call method conv->read(
  exporting n    = xdlmtlen
  importing data = ht
            len = dlmtlen
).
data return_code type i.
 perform write_delimited_file
           tables   ITAB2
           using    outfile
                    append_flag
                    ht
                    dlmtlen
                    download
           changing return_code.

  case return_code.
    when 1.
      IF EXECMODE = 'D'.
        WRITE: /5 'No line selected'.
      ELSE.
        MESSAGE E098.
      ENDIF.
    when 2.
      IF EXECMODE = 'D'.
        WRITE: /5 'Open File Error -- ', 25 OUTFILE.
      ELSE.
        MESSAGE  E107 WITH OUTFILE.
      ENDIF.
    when 3.
      IF EXECMODE = 'D'.
        WRITE: /5 'Data exceed length limit (8192) '.
      ELSE.
        MESSAGE  E000 WITH
             'Data exceed length limit (8192) '.
      ENDIF.
    when 4.
      IF EXECMODE = 'D'.
        WRITE: /5 'Call function WS_DOWNLOAD error'.
      ELSE.
        MESSAGE  E000 WITH
             'Call function WS_DOWNLOAD error'.
      ENDIF.
  endcase.
ENDFORM.

FORM SUBSTRING USING SRC BEG LEN CHANGING RET.

DATA: VA1 TYPE I.
DATA: VA2 TYPE I.
DATA: VA3 TYPE I.

VA3 = STRLEN( SRC ).

IF  BEG = 0.   VA1 = 0.
ELSE.
  IF  BEG < 0.
    VA1 = VA3 + BEG.
    IF  VA1 < 0.   VA1 = 0.
    ENDIF.
  ELSE.          VA1 = BEG - 1.
  ENDIF.
ENDIF.

IF  LEN < 0.   VA2 = 0.
ELSE.          VA2 = VA3 - VA1.
ENDIF.

IF  VA2 > LEN. VA2 = LEN.
ENDIF.

IF  VA2 < 1.   MOVE ''           TO RET.
ELSE.          MOVE SRC+VA1(VA2) TO RET.
ENDIF.

ENDFORM.

form write_delimited_file
           tables   datatab
           using    file
                    append
                    delimit
                    dlength
                    dwnload
          changing rc.

  data: type1,
        appd(1),
        temp(32),
        time1(8),
        date1(10),
        output(8192),
        rcount type i,
        offset type i,
        tablen type i,
        maxlen type i value '8192'.

  data: begin of clientab occurs 0,
             output(8192),
          end of clientab.

  field-symbols: <f>.
  field-symbols <delim1>.
  data delim2(16).
  data l_filename type string.

  appd = append.
  if appd is not initial.
     appd = 'X'.
  endif.
  move file to l_filename.
  describe table datatab lines tablen.


  if dwnload = 'Y'.
     clear clientab. refresh clientab.
     rcount = 0.
  else.
     if appd = space.
   open dataset file for output in text mode ENCODING UTF-8.
     else.
    open dataset file for appending in text mode ENCODING UTF-8.
     endif.
     if sy-subrc <> 0.
         rc = 2. exit.
     endif.
  endif.

  loop at datatab.
    clear: tablen, offset, output.
    do.
      assign component sy-index of
         structure datatab to <f>.
      if sy-subrc <> 0. exit. endif.
      if sy-index > 1.
         assign delimit(dlength) TO <delim1> CASTING TYPE C.
         delim2 = <delim1>.
         write delim2(dlength) to output+offset(dlength).
         add dlength to offset.
      endif.

      describe field <f> type type1.

      if type1 = 'I' or type1 = 'N'.
          type1 = 'P'.
      endif.

      case type1.
        when 'D'.
          if <f> = '00000000'.
             <f> = ' '.
          else.
             move <f> to time1.
             assign time1 to <f>.
          endif.
        when 'F'.
          if <f> = '0.0'.
            temp = '0.0'.
          else.
             write <f> to temp exponent 0.
          endif.
          condense temp no-gaps.
          translate temp using ',.'.
          assign temp to <f>.
        when 'P'.
          if <f> < 0.
             write '-' to output+offset(1).
             add 1 to offset.
             <f> = <f> * ( -1 ).
          endif.
          move <f> to temp.
          condense temp no-gaps.
          translate temp using ',.'.
          assign temp to <f>.
      endcase.

      sy-fdpos = strlen( <f> ).

      tablen = offset + sy-fdpos.
      if tablen > maxlen.
         rc = 3. exit.
      endif.
      write <f> to output+offset(sy-fdpos).
      add sy-fdpos to offset.
    enddo.

    if dwnload = 'Y'.
       clientab-output = output.
       append clientab.
       rcount = rcount + 1.
       if rcount >= 50.
          SY-BATCH = SPACE.
          CALL FUNCTION 'GUI_DOWNLOAD'
            EXPORTING
              FILENAME = l_filename
              FILETYPE = 'ASC'
              CODEPAGE = '4110'
              APPEND   = appd
              WRITE_FIELD_SEPARATOR = 'X'
*            IMPORTING
*              FILELENGTH =
            TABLES
              DATA_TAB = clientab
            EXCEPTIONS
              OTHERS = 1.
          if sy-subrc <> 0.
             rc = 4.
          endif.
          clear clientab. refresh clientab.
          rcount = 0. appd = 'A'.
       endif.
    else.
       transfer output to file.
    endif.
  endloop.

  if dwnload = 'Y'.
       SY-BATCH = SPACE.
       CALL FUNCTION 'GUI_DOWNLOAD'
         EXPORTING
           FILENAME = l_filename
           FILETYPE = 'ASC'
              CODEPAGE = '4110'
           APPEND   = appd
           WRITE_FIELD_SEPARATOR = 'X'
*         IMPORTING
*           FILELENGTH =
         TABLES
           DATA_TAB = clientab
         EXCEPTIONS
           OTHERS = 1.
          if sy-subrc <> 0.
             rc = 4.
          endif.
  else.
       close dataset file.
  endif.
endform.
FORM EXTRACTOR_INIT
     USING    I_T_FIELDS          TYPE SBIWA_T_FIELDS
              I_T_SELECT          TYPE SBIWA_T_SELECT
              I_S_REQUEST         TYPE RSAP_S_REQUEST
              I_S_IDOC_PARAMETERS TYPE SBIWI_S_PARAMETERS
              I_READ_ONLY         TYPE SBIWA_FLAG
              I_REMOTE_CALL       TYPE SBIWA_FLAG
              I_FNAME             LIKE TFDIR-FUNCNAME
     CHANGING I_SUBRC             LIKE SY-SUBRC.

  CALL FUNCTION I_FNAME
    EXPORTING
      I_REQUNR                     = I_S_REQUEST-REQUNR
      I_CHABASNM                   = I_S_REQUEST-IOBJECT
      I_ISOURCE                    = I_S_REQUEST-IOBJECT
      I_MAXSIZE                    = I_S_IDOC_PARAMETERS-MAXIMUM_SIZE
      I_INITFLAG                   = SBIWA_C_FLAG_ON
      I_UPDMODE                    = I_S_REQUEST-UPDMODE
      I_RLOGSYS                    = I_S_REQUEST-RCVPRN
      I_READ_ONLY                  = SBIWA_C_FLAG_ON
      I_REMOTE_CALL                = I_REMOTE_CALL
    TABLES
      I_T_SELECT                   = I_T_SELECT
      I_T_FIELDS                   = I_T_FIELDS
    EXCEPTIONS
      NO_MORE_DATA                 = 4
      ERROR_PASSED_TO_MESS_HANDLER = 8.
  I_SUBRC = SY-SUBRC.
ENDFORM.                    "EXTRACTOR_INIT
FORM NEXT_EXTRACTOR_CALL
              TABLES     I_T_DATA
                         I_T_SELECT STRUCTURE  RSSELECT
                         I_T_FIELDS STRUCTURE  RSFIELDSEL
               USING     I_S_REQUEST TYPE RSAP_S_REQUEST
                         I_S_IDOC_PARAMETERS TYPE SBIWI_S_PARAMETERS
                         I_FUNCNAME LIKE TFDIR-FUNCNAME
                         I_GENFLAG LIKE ROOSOURCE-GENFLAG
               CHANGING  I_SUBRC LIKE SY-SUBRC.

    CALL FUNCTION I_FUNCNAME
      EXPORTING
        I_REQUNR                     = I_S_REQUEST-REQUNR
      TABLES
        E_T_DATA                     = I_T_DATA
      EXCEPTIONS
        NO_MORE_DATA                 = 4
        ERROR_PASSED_TO_MESS_HANDLER = 8.
  I_SUBRC = SY-SUBRC.
  IF I_SUBRC <> 0.
    EXIT.
  ENDIF.


ENDFORM.                    "NEXT_EXTRACTOR_CALL
