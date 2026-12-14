*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*----------------------------------------------------------------------*
* This is an example how to use the function modules of the function   *
* group ARCH. This example program reads archive files.                *
*----------------------------------------------------------------------*

REPORT  YTEL01_arch05_doc.

* under construction......

*TABLES: FILEPATH, FILENAME, FILENAMECI, ARC_BUFFER.
*
** the handle for the archiv operations
*DATA: HANDLE LIKE SY-TABIX,
*       IDENTITY(10).
*PARAMETERS: DOCUMENT LIKE  ADMI_RUN-DOCUMENT.
*
** open existing archive files for read
*CALL FUNCTION 'ARCHIVE_OPEN_FOR_READ'
*     EXPORTING
*          OBJECT             = 'EXAMPLE'
*          ARCHIVE_DOCUMENT   = DOCUMENT
*     IMPORTING
*          ARCHIVE_HANDLE     = HANDLE
*     EXCEPTIONS
*          INTERNAL_ERROR     = 01
*          NO_FILES_AVAILABLE = 02
*          OBJECT_NOT_FOUND   = 03
*          OPEN_ERROR         = 04.
*IF SY-SUBRC NE 0.
*  WRITE: / 'Keine Datei ge ffnet'(001).
*  STOP.
*ENDIF.
*
** loop to get the next object from the archiv files
*DO.
*  CALL FUNCTION 'ARCHIVE_GET_NEXT_OBJECT'
*       EXPORTING
*            ARCHIVE_HANDLE          = HANDLE
*       IMPORTING
*            OBJECT_ID               = FILEPATH-PATHINTERN
*       EXCEPTIONS
*            END_OF_FILE             = 01
*            INTERNAL_ERROR          = 02
*            OPEN_ERROR              = 03
*            WRONG_ACCESS_TO_ARCHIVE = 04.
*  IF SY-SUBRC NE 0.
*    EXIT.
*  ENDIF.
*
*  WRITE: / TEXT-002,
*           FILEPATH-PATHINTERN.
*
** loop to get the next record from the object
*  DO.
*    CALL FUNCTION 'ARCHIVE_GET_NEXT_RECORD'
*         EXPORTING
*              ARCHIVE_HANDLE          = HANDLE
*         IMPORTING
*              RECORD                  = ARC_BUFFER-SEGMENT
*              RECORD_STRUCTURE        = ARC_BUFFER-RNAME
*         EXCEPTIONS
*              END_OF_OBJECT           = 01
*              INTERNAL_ERROR          = 02
*              WRONG_ACCESS_TO_ARCHIVE = 03.
*    IF SY-SUBRC NE 0.
*      EXIT.
*    ENDIF.
*
** use record
*    MOVE ARC_BUFFER-RNAME TO IDENTITY.
*    CASE IDENTITY.
*      WHEN 'FILEPATH'.
*        FILEPATH = ARC_BUFFER-SEGMENT.
*        WRITE: / FILEPATH-PATHINTERN.
*      WHEN 'FILENAME'.
*        FILENAME = ARC_BUFFER-SEGMENT.
*        WRITE: /5 FILENAME-MANDT, FILENAME-FILEINTERN.
*      WHEN 'FILENAMECI'.
*        FILENAMECI = ARC_BUFFER-SEGMENT.
*        WRITE: /5 FILENAMECI-FILEINTERN.
*    ENDCASE.
*  ENDDO.
*  ULINE.
*ENDDO.
*
** close the archiv files
*CALL FUNCTION 'ARCHIVE_CLOSE_FILE'
*     EXPORTING
*          ARCHIVE_HANDLE = HANDLE.
