REPORT YYYYYYYY.
*    tables: mvke, marc.
*    data: t_marc like marc occurs 0.
*    data: t_mvke like mvke occurs 0 with header line.
*
*    select * from marc into table t_marc where werks = '1300'.
*    select * from mvke into table t_mvke for all entries in t_marc
*    where matnr = t_marc-matnr
*    and   vkorg = '1000'
*    and   vtweg = '10'.
*
*    break-point.
*    loop at t_mvke.
*      t_mvke-vmsta = '13'.
*      t_mvke-vmstd = sy-datum.
*      modify t_mvke.
*    endloop.
*
*
*    break-point.
*
*    update mvke from table t_mvke.
*
*
 DATA: OBJCONT LIKE SOLISTI1 OCCURS 5 WITH HEADER LINE.
 DATA: RECLIST LIKE SOMLRECI1 OCCURS 5 WITH HEADER LINE.
 DATA: DOC_CHNG LIKE SODOCCHGI1.
 DATA: ENTRIES LIKE SY-TABIX.
 DATA: SADR7D LIKE SADR7D.
 TABLES: SADR7.
 TABLES: SADRUD.
 SELECT SINGLE * FROM SADR7 WHERE ADRNR = '0000002919'.
* fill the document
 DOC_CHNG-OBJ_NAME = 'URGENT'.
 DOC_CHNG-OBJ_DESCR = 'Read at once !'.
 DOC_CHNG-SENSITIVTY = 'P'.
 OBJCONT = 'Hey guys, time for lunch !!!'.
 APPEND OBJCONT.
 OBJCONT = 'Let.s get going !'.
 APPEND OBJCONT.
 DESCRIBE TABLE OBJCONT LINES ENTRIES.
 READ TABLE OBJCONT INDEX ENTRIES.
 DOC_CHNG-DOC_SIZE = ( ENTRIES - 1 ) * 255 + STRLEN( OBJCONT ).
* fill the receiver list
 RECLIST-RECEIVER = 'STADEL'.
 RECLIST-REC_TYPE = 'R'.
 RECLIST-EXPRESS = 'X'.
 APPEND RECLIST.
  RECLIST-RECEIVER = 'joachim.stadel@sap-ag.de'.
  RECLIST-REC_TYPE = 'U'.
*reclist-rec_type = 'R'.
*reclist-com_type = 'RML'.
*move-corresponding sadr7 to sadr7d.
*reclist-receiver = sadr7d.
* send the document
 APPEND RECLIST.
 CALL FUNCTION 'SO_NEW_DOCUMENT_SEND_API1'
      EXPORTING
           DOCUMENT_TYPE  = 'RAW'
           DOCUMENT_DATA  = DOC_CHNG
           PUT_IN_OUTBOX  = 'X'
      TABLES
           OBJECT_CONTENT = OBJCONT
           RECEIVERS      = RECLIST
      EXCEPTIONS
           TOO_MANY_RECEIVERS         = 1
           DOCUMENT_NOT_SENT          = 2
           OPERATION_NO_AUTHORIZATION = 4
           OTHERS                     = 99.
 CASE SY-SUBRC.
   WHEN 0.
     LOOP AT RECLIST.
       IF RECLIST-RETRN_CODE = 0.
         WRITE: / RECLIST-RECEIVER, ': Senden erfolgreich'.
       ELSE.
         WRITE: / RECLIST-RECEIVER, ': Senden nicht erfolgreich'.
       ENDIF.
     ENDLOOP.
   WHEN 1.
     WRITE: / 'Es wurden zu viele Empf nger angegeben !'.
   WHEN 2.
     WRITE: / 'Das Dokument wurde von keinem Empf nger erhalten !'.
   WHEN 4.
     WRITE: / 'Keine Berechtigung zum Senden !'.
   WHEN OTHERS.
     WRITE: / 'Unerwarteter Fehler aufgetreten !'.
 ENDCASE.
