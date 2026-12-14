REPORT ZBERND01 Message-ID F2.
INCLUDE KREDTOPF.                 "Datendefinitionen Allg.+BukrsDaten
INCLUDE KREDTOPM.                 "Datendefinitionen EkorgDaten
INCLUDE KREDTOPB.                 "Top-Include Schnittstelle Betriebesta
INCLUDE IS01HK01.
INCLUDE MF02KJ1A.
INCLUDE: SAPCAMFL,       "ZAV-Flag
         MF02DTZA,       "ZAV Globale Daten
         MF02DFZA.       "ZAV-Form-Routinen f r Debitor/Kreditor




DATA: LT_LFA1 LIKE LFA1 OCCURS 0 WITH HEADER LINE.
SELECT-OPTIONS:   VENDOR FOR LFA1-LIFNR.
START-OF-SELECTION.
  SELECT * FROM LFA1 INTO TABLE LT_LFA1
     WHERE LIFNR IN VENDOR.
  IF SY-SUBRC <> 0.
    WRITE: / 'No vendors found'.
  ELSE.
    LOOP AT LT_LFA1.
      PERFORM ADDRESS_SAVE USING LT_LFA1.
    ENDLOOP.
  ENDIF.
*&---------------------------------------------------------------------*
*&      Form  ADDRESS_SAVE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LT_LFA1  text
*----------------------------------------------------------------------*
FORM ADDRESS_SAVE USING    P_LFA1 like LFA1.

* initialize CAM-Memory
  CALL FUNCTION 'ADDR_MEMORY_CLEAR'
       EXPORTING
            FORCE              = 'X'
       EXCEPTIONS
            UNSAVED_DATA_EXIST = 1
            INTERNAL_ERROR     = 2
            OTHERS             = 3
            .
  MOVE P_LFA1 TO LFA1.
  clear lfa1-adrnr.

  READ_ADDRESS-MASTER_TAB   = 'LFA1'.
  READ_ADDRESS-MASTER_FIELD = 'ADRNR'.
  READ_ADDRESS-KEY_CONTENT  = LFA1-LIFNR.
  READ_ADDRESS-NUMBER       = LFA1-ADRNR.
  CLEAR READ_PERSON.

  PERFORM ZAV_LESEN USING  READ_ADDRESS     READ_PERSON
                           C_TYPE_1         C_INIT
                           C_CONVERSION     C_MAINTAIN
                           C_NO_EXPORT      C_NO_REFERENCE.

  PERFORM ZAV_VERBUCHUNG USING C_NOT_IN_UPDATE_TASK.
  IF ZAV_ERROR <> 0.
    MESSAGE E804(F2) WITH VENDOR.
  ENDIF.

  UPDATE LFA1 SET ADRNR = LFA1-ADRNR WHERE LIFNR = P_LFA1-LIFNR.
  IF SY-SUBRC <> 0.
    MESSAGE E803(F2) WITH 'LFA1' P_LFA1-LIFNR.
  ENDIF.


  COMMIT WORK.

  WRITE: / 'Vendor', LFA1-LIFNR, '"repaired"...'.



ENDFORM.                    " ADDRESS_SAVE
