REPORT ZCG02_BDC
       NO STANDARD PAGE HEADING LINE-SIZE 255.

INCLUDE BDCRECXY.

PARAMETERS: SUBID TYPE RCGSELSCR-SUBID.

DATA: B_SUBID TYPE BDCDATA-FVAL.
DATA MESSTAB TYPE TABLE OF BDCMSGCOLL.


START-OF-SELECTION.

  MOVE SUBID TO B_SUBID.


*perform open_group.
perform bdc_dynpro      using 'SAPLC100WB' '0100'.
perform bdc_field       using 'BDC_OKCODE'
                              '=&WBCHIS'.
perform bdc_dynpro      using 'SAPLC100WB' '0100'.
perform bdc_field       using 'BDC_OKCODE'
                              '=PEXE'.
perform bdc_field       using 'BDC_CURSOR'
                              'RCGSELSCR-SUBID'.
perform bdc_field       using 'RCGSELSCR-SUBID'
                              B_SUBID.
perform bdc_field       using 'RCGSELSCR-NAMLANGU'
                              'EN'.
perform bdc_field       using 'RCGSELSCR-NUMLANGU'
                              'EN'.
perform bdc_field       using 'RCGSELSCR-FRMLANGU'
                              'EN'.
perform bdc_field       using 'RCGSELSCR-MATLANGU'
                              'EN'.
perform bdc_dynpro      using 'SAPLC100WB' '0100'.
perform bdc_field       using 'BDC_OKCODE'
                              '=TRSL'.
perform bdc_dynpro      using 'SAPLC100WB' '0100'.
perform bdc_field       using 'BDC_OKCODE'
                              '=TB01'.
perform bdc_field       using 'BDC_CURSOR'
                              'RCGRIIOT-IDENT(01)'.

  CALL TRANSACTION 'CG02' USING BDCDATA
                       MODE   'E'
                       UPDATE 'A'
                       MESSAGES INTO MESSTAB.

*perform bdc_transaction using 'CG02'.

*perform close_group.
