report ZES_VA01
       no standard page heading line-size 255.

*include bdcrecx1.
*----------------------------------------------------------------------*
*   data definition
*----------------------------------------------------------------------*
*       Batchinputdata of single transaction
DATA:   BDCDATA LIKE BDCDATA    OCCURS 0 WITH HEADER LINE.
*       messages of call transaction
DATA:   MESSTAB LIKE BDCMSGCOLL OCCURS 0 WITH HEADER LINE.

DATA:   ls_opt TYPE CTU_PARAMS.


*----------------------------------------------------------------------*
*        Start new screen                                              *
*----------------------------------------------------------------------*
FORM BDC_DYNPRO USING PROGRAM DYNPRO.
  CLEAR BDCDATA.
  BDCDATA-PROGRAM  = PROGRAM.
  BDCDATA-DYNPRO   = DYNPRO.
  BDCDATA-DYNBEGIN = 'X'.
  APPEND BDCDATA.
ENDFORM.

*----------------------------------------------------------------------*
*        Insert field                                                  *
*----------------------------------------------------------------------*
FORM BDC_FIELD USING FNAM FVAL.
    CLEAR BDCDATA.
    BDCDATA-FNAM = FNAM.
    BDCDATA-FVAL = FVAL.
    APPEND BDCDATA.
ENDFORM.

start-of-selection.

*perform open_group.

perform bdc_dynpro      using 'SAPLECATT_MAIN' '0100'.
perform bdc_field       using 'BDC_CURSOR'
                              'ECATT_VER-NAME'.
perform bdc_field       using 'BDC_OKCODE'
                              '=ECOB_EXEC'.
perform bdc_field       using 'RB_ECATT_SCRIPT'
                              'X'.
perform bdc_field       using 'ECATT_VER-NAME'
                              'ZES_VA01'.
perform bdc_field       using 'ECATT_VER-VERSION'
                              '1'.
perform bdc_dynpro      using 'SAPLECATT_EXECUTE' '0300'.
perform bdc_field       using 'BDC_OKCODE'
                              '=PST_START'.
perform bdc_field       using 'BDC_CURSOR'
                              'ETEXECDATA-INTERRUPT'.
perform bdc_field       using 'ETEXECDATA-INTERRUPT'
                              'S'.
perform bdc_field       using 'ETEXECDATA-DEBUG'
                              'N'.
perform bdc_field       using 'ETEXECDATA-DISPLAY_LOG'
                              'X'.
perform bdc_field       using 'ETEXECDATA-APL_LOG'
                              'X'.
perform bdc_dynpro      using 'SAPLECATT_LOG' '0205'.
perform bdc_field       using 'BDC_OKCODE'
                              '=LOG_END__T'.
perform bdc_dynpro      using 'SAPLECATT_MAIN' '0100'.
perform bdc_field       using 'BDC_OKCODE'
                              '/ETOC_EXIT_E'.
perform bdc_field       using 'BDC_CURSOR'
                              'ECATT_VER-NAME'.

*perform bdc_transaction using 'SECATT'.
CLEAR ls_OPT.
ls_opt-nobinpt  = 'X'.
ls_opt-dismode  = 'N'.
ls_opt-updmode  = 'S'.
ls_opt-racommit = 'X'.

CALL TRANSACTION 'SECATT' USING BDCDATA
                          MESSAGES INTO MESSTAB
                          OPTIONS FROM ls_opt.

CALL TRANSACTION 'SECATT' USING BDCDATA
                          MESSAGES INTO MESSTAB
                          OPTIONS FROM ls_opt.

CALL TRANSACTION 'SECATT' USING BDCDATA
                          MESSAGES INTO MESSTAB
                          OPTIONS FROM ls_opt.

CALL TRANSACTION 'SECATT' USING BDCDATA
                          MESSAGES INTO MESSTAB
                          OPTIONS FROM ls_opt.

COMMIT WORK AND WAIT.
*perform close_group.
