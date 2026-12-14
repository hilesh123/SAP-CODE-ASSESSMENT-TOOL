REPORT ZB2SMS1C.
************************************************************************
* Function: Paging for B2B                                             *
*                                                                      *
* Author..: Martin M ller (md service GmbH)                            *
* Date....: June 13th 2000                                             *
*                                                                      *
************************************************************************
*
DATA: BEGIN OF MSG OCCURS 0.
        INCLUDE STRUCTURE ZSMSTEXT.
DATA: END OF MSG.
*
DATA: BEGIN OF ISMS OCCURS 0.
        INCLUDE STRUCTURE ZSMS.
DATA: END OF ISMS.
*
DATA: MSG_TEXT(256).
DATA: COUNTER(4) TYPE N.
DATA: Z_NUMBER LIKE MSG-ZSMSNUMBER.                           "20062000
DATA: REST(10).                                               "20062000
DATA: SUBRC    LIKE SY-SUBRC.                                 "05072000
*
DATA: DEST LIKE RFCDES-RFCDEST VALUE 'SAPHTTP',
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
*
  DATA: BEGIN OF URL,
          URL1(40) VALUE 'http://www.skytel.com/destineer/ss_pagin',
          URL2(40) VALUE 'g.cgi?cmd=send&to=55555555555&msg=xxxxx ',
          URL3(20) VALUE '                ',
        END OF URL.
*******************************************************************
PARAMETERS: P_DEST_S LIKE RFCDES-RFCDEST DEFAULT 'Y15'.
*******************************************************************
END-OF-SELECTION.
*
  CALL FUNCTION 'Z_SMS_FOR_B2B'
       DESTINATION P_DEST_S
       EXPORTING
            SEPARATOR = '&'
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
    MSG_TEXT = URL.
    ADD 1 TO COUNTER.                                         "05072000
    READ TABLE ISMS INDEX COUNTER.                            "05072000
    IF SY-SUBRC > 0.                                          "05072000
      CLEAR: ISMS.                                            "05072000
    ENDIF.                                                    "05072000
    CLEAR: Z_NUMBER.                                          "20062000
    IF MSG-ZSMSNUMBER(3)    = '877'           AND             "20062000
       MSG-ZSMSNUMBER+10(1) = ','.                            "20062000
      SPLIT MSG-ZSMSNUMBER AT ',' INTO Z_NUMBER REST.         "20062000
    ELSE.                                                     "20062000
      Z_NUMBER = MSG-ZSMSNUMBER.                              "20062000
    ENDIF.                                                    "20062000
    REPLACE '55555555555' WITH Z_NUMBER           INTO MSG_TEXT."2006
    CONDENSE MSG_TEXT NO-GAPS.
    DO 40 TIMES.
      REPLACE ' '       WITH '%20'                INTO MSG-ZSMSMESSAGE.
    ENDDO.
    DO 40 TIMES.
      REPLACE '%20%20'  WITH '  '                 INTO MSG-ZSMSMESSAGE.
    ENDDO.
    REPLACE '         ' WITH
            '%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20'
                                                  INTO MSG-ZSMSMESSAGE.
    REPLACE 'xxxxx'     WITH MSG-ZSMSMESSAGE      INTO MSG_TEXT.
*
    CALL FUNCTION 'HTTP_GET'
         EXPORTING
              ABSOLUTE_URI                = MSG_TEXT
              RFC_DESTINATION             = DEST
              USER                        = USER
              PASSWORD                    = PASSWORD
              PROXY                       = 'PROXY:8080'
         IMPORTING
              STATUS_CODE                 = STATUS
              STATUS_TEXT                 = STATUSTEXT
              RESPONSE_ENTITY_BODY_LENGTH = RLENGTH
         TABLES
              RESPONSE_ENTITY_BODY        = RESPONSE
              RESPONSE_HEADERS            = RESPONSE_HEADERS
         EXCEPTIONS                                           "05072000
              CONNECT_FAILED              = 10                "05072000
              TIMEOUT                     = 11                "05072000
              INTERNAL_ERROR              = 12                "05072000
              TCPIP_ERROR                 = 13                "05072000
              DATA_ERROR                  = 14.               "05072000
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
