*&---------------------------------------------------------------------*
*& Report  YTEST                                                       *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YTEST                         .

*TABLES VIMI08.
*
*SELECT        * FROM  VIMI08     CLIENT SPECIFIED
*       WHERE  BUKRS       = '1000'
*       AND    SWENR       = '00000003'
*       AND    SMENR       = '00000002'
*       AND    SABRG       = '04'
*       AND    DGAB        = '19970201'.
*
*VIMI08-XEINHEIT = 'PER'.
*UPDATE VIMI08.
*endselect.
