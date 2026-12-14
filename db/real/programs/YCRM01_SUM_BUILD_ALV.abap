*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Modulpool         YCRM01_SUM_BUILD_ALV                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
* Change History of ALV Development                                    *
************************************************************************
* Program :   YCRM01_SUM_BUILD                                         *
* Author:     Lokesh Reddy (C5068355)                                  *
* Date:       26/09/2005                                               *
*                                                                      *
*  1) There is no change in the report logic. All the changes are      *
*     related to the output format
*  2) The following includes are copied and modified                   *
*       YCRM01_SUM_BUILDTOP  <--->          YCRM01_SUM_BUILDTOP_ALV    *
*       YCRM01_SUM_BUILDF01  <--->          YCRM01_SUM_BUILDF01_ALV    *
*       YCRM01_SUM_BUILDF05  <--->          YCRM01_SUM_BUILDF05_ALV    *
*                                                                      *
*  3) The output has been shown using Class CL_SALV_TABLE              *
*                                                                      *
************************************************************************

*****Start of Commening by C5068355 on 26.09.2005***********************

*INCLUDE YCRM01_SUM_BUILDTOP.

*****End of Commening by C5068355 on 26.09.2005*************************

*****Start of Coding by C5068355 on 26.09.2005**************************

*>> SAP-Note 931874
*INCLUDE YCRM01_SUM_BUILDTOP_ALV.
INCLUDE YCRM01_SUM_BUILD_ALVTOP.
*<< SAP-Note 931874

*****End of Coding by C5068355 on 26.09.2005****************************

* INCLUDE YCRM01_SUM_BUILDO01                     .                    *
* INCLUDE YCRM01_SUM_BUILDI01                     .                    *

*****Start of Commening by C5068355 on 26.09.2005***********************

*INCLUDE YCRM01_SUM_BUILDF01.

*****End of Commening by C5068355 on 26.09.2005*************************

*****Start of Coding by C5068355 on 26.09.2005**************************

*>> SAP-Note 931874
*INCLUDE YCRM01_SUM_BUILDF01_ALV.
INCLUDE YCRM01_SUM_BUILD_ALVF01.
*<< SAP-Note 931874

*****End of Coding by C5068355 on 26.09.2005****************************

*>> SAP-Note 931874
*INCLUDE YCRM01_SUM_BUILDF02.
*INCLUDE YCRM01_SUM_BUILDF03.
*
*INCLUDE YCRM01_SUM_BUILDF04.
INCLUDE YCRM01_SUM_BUILD_ALVF02.
INCLUDE YCRM01_SUM_BUILD_ALVF03.

INCLUDE YCRM01_SUM_BUILD_ALVF04.
*<< SAP-Note 931874

*****Start of Commening by C5068355 on 26.09.2005***********************

*INCLUDE YCRM01_SUM_BUILDF05.

*****End of Commening by C5068355 on 26.09.2005*************************

*****Start of Coding by C5068355 on 26.09.2005**************************

*>> SAP-Note 931874
*INCLUDE YCRM01_SUM_BUILDF05_ALV.
INCLUDE YCRM01_SUM_BUILD_ALVF05.
*<< SAP-Note 931874

*****End of Coding by C5068355 on 26.09.2005****************************
