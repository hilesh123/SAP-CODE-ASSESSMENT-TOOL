REPORT ZB2SMS1A.
************************************************************************
* Function: SMS messaging for B2B                                      *
*                                                                      *
* Author..: Martin M ller (md service GmbH)                            *
* Date....: May 22nd 2000                                              *
*                                                                      *
************************************************************************
*
TABLES: ZSMSSTRUCT.
*
DATA: BEGIN OF MSG OCCURS 0.
        INCLUDE STRUCTURE ZSMSTEXT.
DATA: END OF MSG.
*
DATA: BEGIN OF ISMS OCCURS 0.
        INCLUDE STRUCTURE ZSMS2.
DATA: END OF ISMS.
*
DATA: MSG_TEXT(256).
DATA: COUNTER(4) TYPE N.
DATA: SUBRC      LIKE SY-SUBRC.                               "05072000
*
DATA: DEST LIKE RFCDES-RFCDEST VALUE 'CSN',
      USER(40),
      PASSWORD(40),
      STATUS(3),
      STATUSTEXT(128),
      RLENGTH TYPE I.
*
DATA: BEGIN OF RESPONSE OCCURS 0,
      LINE(120) TYPE C,
      END OF RESPONSE.
*
DATA: BEGIN OF RESPONSE_HEADERS OCCURS 0,
      LINE(80),
      END OF RESPONSE_HEADERS.
*******************************************************************
PARAMETERS: P_DEST_S LIKE RFCDES-RFCDEST DEFAULT 'Y15'.
*******************************************************************
END-OF-SELECTION.
*                                                           "24082000
  CHECK SY-DATUM(8) GE '20000828'.                          "24082000
*
  CALL FUNCTION 'Z_SMS_FOR_B2B'
       DESTINATION P_DEST_S
       TABLES
            P_MSG  = MSG
            P_ZSMS = ISMS.                                  "05072000
*
  IF SY-SUBRC > 0.
    WRITE: / TEXT-500, SY-SUBRC.
    EXIT.
  ENDIF.
*
  CLEAR: COUNTER.
  LOOP AT MSG.
    CLEAR: ZSMSSTRUCT.
    ADD 1 TO COUNTER.
    IF MSG-ZSMSNUMBER(2) = '00'.                            "28082000
      MSG-ZSMSNUMBER(2) = '+ '.                             "28082000
      CONDENSE MSG-ZSMSNUMBER.                              "28082000
    ELSEIF MSG-ZSMSNUMBER(1) = '0'.                         "28082000
      SHIFT MSG-ZSMSNUMBER RIGHT BY 2 PLACES.               "28082000
      MSG-ZSMSNUMBER(3) = '+49'.                            "28082000
    ENDIF.                                                  "28082000
    READ TABLE ISMS INDEX COUNTER.                          "05072000
    IF SY-SUBRC > 0.                                        "05072000
      CLEAR: ISMS.                                          "05072000
    ENDIF.                                                  "05072000
    ISMS-TELNR = MSG-ZSMSNUMBER.                            "28082000
    CLEAR: ZSMSSTRUCT-ZSMSID.
    ZSMSSTRUCT-ZSMSID(2)     = 'B2'.                        "24082000
    ZSMSSTRUCT-ZSMSID+2(8)   = SY-DATUM.                    "24082000
    ZSMSSTRUCT-ZSMSID+10(4)  = SY-UZEIT.                    "24082000
    ZSMSSTRUCT-ZSMSID+14(4)  = COUNTER.                     "24082000
    ZSMSSTRUCT-ZSMSID+18(20) = MSG-ZSMSNUMBER.              "24082000
    TRANSLATE ZSMSSTRUCT-ZSMSID USING ' _'.                 "24082000
    ZSMSSTRUCT-ZSMSNUMBER    = MSG-ZSMSNUMBER.
    ZSMSSTRUCT-ZSMSMESSAGE   = MSG-ZSMSMESSAGE.
    ZSMSSTRUCT-ZSMSTYPE      = 'IDE'.
*
    CALL FUNCTION 'SEND_SMS'
         DESTINATION DEST
         EXPORTING
              SMSID                       = ZSMSSTRUCT-ZSMSID
              SMSNUMBER                   = ZSMSSTRUCT-ZSMSNUMBER
              SMSMESSAGE                  = ZSMSSTRUCT-ZSMSMESSAGE
              SMSTYPE                     = ZSMSSTRUCT-ZSMSTYPE
         EXCEPTIONS
              SMS_FAILURE                 = 20
              PATH_NOT_FOUND              = 21
              INVALID_DATA                = 22.
*
    CHECK NOT ( ISMS IS INITIAL ).                            "05072000
    ISMS-ZSUBRC = SY-SUBRC.                                   "05072000
    CALL FUNCTION 'Z_UPDATE_ZSMS'                             "05072000
         DESTINATION P_DEST_S                                 "05072000
         EXPORTING                                            "05072000
              P_ZSMS = ISMS                                   "05072000
         IMPORTING                                            "05072000
              SUBRC  = SUBRC.                                 "05072000
*                                                             "05072000
    IF SUBRC > 0.                                             "05072000
      WRITE: / TEXT-501, SY-SUBRC.
    ENDIF.
  ENDLOOP.
*
* wait up to 20 seconds.
* submit zmme0002.
