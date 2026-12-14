*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Modulpool         YTEL05_SUM_BUILD_ALV                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
* Change History of ALV Development                                    *
************************************************************************
* Program :   YTEL05_SUM_BUILD                                         *
* Author:     Lokesh Reddy (C5068355)                                  *
* Date:       26/09/2005                                               *
*                                                                      *
*  1) There is no change in the report logic. All the changes are      *
*     related to the output format
*  2) The following includes are copied and modified                   *
*       YTEL05_SUM_BUILDTOP  <--->          YTEL05_SUM_BUILDTOP_ALV    *
*       YTEL05_SUM_BUILDF01  <--->          YTEL05_SUM_BUILDF01_ALV    *
*       YTEL05_SUM_BUILDF05  <--->          YTEL05_SUM_BUILDF05_ALV    *
*                                                                      *
*  3) The output has been shown using Class CL_SALV_TABLE              *
*                                                                      *
************************************************************************

*****Start of Commening by C5068355 on 26.09.2005***********************

*INCLUDE YTEL05_SUM_BUILDTOP.

*****End of Commening by C5068355 on 26.09.2005*************************

*****Start of Coding by C5068355 on 26.09.2005**************************

*>> SAP-Note 931874
*INCLUDE YTEL05_SUM_BUILDTOP_ALV.
INCLUDE YTEL05_SUM_BUILD_ALVTOP.
*<< SAP-Note 931874

*****End of Coding by C5068355 on 26.09.2005****************************

* INCLUDE YTEL05_SUM_BUILDO01                     .                    *
* INCLUDE YTEL05_SUM_BUILDI01                     .                    *

*****Start of Commening by C5068355 on 26.09.2005***********************

*INCLUDE YTEL05_SUM_BUILDF01.

*****End of Commening by C5068355 on 26.09.2005*************************

*****Start of Coding by C5068355 on 26.09.2005**************************

*>> SAP-Note 931874
*INCLUDE YTEL05_SUM_BUILDF01_ALV.
INCLUDE YTEL05_SUM_BUILD_ALVF01.
*<< SAP-Note 931874

*****End of Coding by C5068355 on 26.09.2005****************************

*>> SAP-Note 931874
*INCLUDE YTEL05_SUM_BUILDF02.
*INCLUDE YTEL05_SUM_BUILDF03.
*
*INCLUDE YTEL05_SUM_BUILDF04.
INCLUDE YTEL05_SUM_BUILD_ALVF02.
INCLUDE YTEL05_SUM_BUILD_ALVF03.

INCLUDE YTEL05_SUM_BUILD_ALVF04.
*<< SAP-Note 931874

*****Start of Commening by C5068355 on 26.09.2005***********************

*INCLUDE YTEL05_SUM_BUILDF05.

*****End of Commening by C5068355 on 26.09.2005*************************

*****Start of Coding by C5068355 on 26.09.2005**************************

*>> SAP-Note 931874
*INCLUDE YTEL05_SUM_BUILDF05_ALV.
INCLUDE YTEL05_SUM_BUILD_ALVF05.
*<< SAP-Note 931874

*****End of Coding by C5068355 on 26.09.2005****************************
