report ZGH_TESTXL no standard page heading line-size 255.

include bdcrecx1.

start-of-selection.

perform open_group.

perform bdc_dynpro      using 'SAPMP50A' '1000'.
perform bdc_field       using 'BDC_OKCODE'
                              '=DEL'.
perform bdc_field       using 'RP50G-PERNR'
                              '123'.
perform bdc_field       using 'RP50G-TIMR6'
                              'X'.
perform bdc_field       using 'RP50G-BEGDA'
                              '010202'.
perform bdc_field       using 'RP50G-ENDDA'
                              '050202'.
perform bdc_field       using 'BDC_CURSOR'
                              'RP50G-OBJPS'.
perform bdc_field       using 'RP50G-CHOIC'
                              '2001'.
perform bdc_field       using 'RP50G-SUBTY'
                              '0300'.
perform bdc_dynpro      using 'MP200000' '2002'.
perform bdc_field       using 'BDC_CURSOR'
                              'P2001-BEGDA'.
perform bdc_field       using 'BDC_OKCODE'
                              '=UPDL'.
perform bdc_field       using 'P2001-BEGDA'
                              '01.02.2002'.
perform bdc_field       using 'P2001-ENDDA'
                              '05.02.2002'.
perform bdc_transaction using 'PA30'.

perform close_group.
