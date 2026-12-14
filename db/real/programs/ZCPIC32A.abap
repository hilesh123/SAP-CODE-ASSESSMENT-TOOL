************************************************************************
*  Dieses ABAP-Programm ruft remote in einem R/2-System ein ABAP-      *
*  Programm auf, um Remote-Systemdaten anzufordern.                    *
************************************************************************

REPORT ZCPIC32A.

TABLES  CPICCONN.      " SAP-Logon-Daten
INCLUDE RSEBCASC.      " Konvertierungstabellen
INCLUDE RSCPICDF.      " CPI-C-Konstanten

PARAMETERS: DEST(8) DEFAULT 'K50'.

DATA: CONVID(8),                " Conversation-ID
      RL(4) TYPE X,             " L nge der im RBUFFER empfangenen Daten
      DI(4) TYPE X,             " Info  ber empfangene Daten
      SI(4) TYPE X,             " Info  ber Status
      RBUFFER(255),             " Empfangspuffer
      SBUFFER(30)               " Sendepuffer
        VALUE 'Bitte um Systeminfo !',
      CPIC_RC LIKE SY-SUBRC.    " Return-Code


CPICCONN-REQID   = 'CONN'.      " Request-ID
CPICCONN-REQTYPE = 'CPIC'.      " Verbindungstyp
CPICCONN-AMODE   = '1'.         " Modus
CPICCONN-IMODE   = ' '.         " Unused
CPICCONN-FILL1   = '  '.        " Unused
CPICCONN-MAND    = '004'.       " Mandant
CPICCONN-NAME    = 'R75C'.      " SAP-User im Remote-System
CPICCONN-CODE    = 'CPIC'.      " SAP-Passwort
CPICCONN-LANG    = SY-LANGU.    " Anmeldesprache
CPICCONN-KORR    = ' '.         " Unused
CPICCONN-PROG    = 'ZCPIC32P'.  " Partner-ABAP-Program
CPICCONN-MODN    = 'SYSINFO'.   " FORM-Routine


*---------------------------------------*
*  COMMUNICATION INIT                   *
*---------------------------------------*
SKIP.  FORMAT COLOR 1.
WRITE: / 'COMMUNICATION INIT :  SYMDEST =', DEST.

COMMUNICATION INIT
               DESTINATION DEST
               ID          CONVID
               RETURNCODE  CPIC_RC.

FORMAT COLOR 2.
WRITE: / 'RC =', CPIC_RC.
IF CPIC_RC NE CM_OK.  EXIT.  ENDIF.
WRITE: / ' ==>  CONVID =', CONVID.


*---------------------------------------*
*  COMMUNICATION ALLOCATE               *
*---------------------------------------*
SKIP.  FORMAT COLOR 1.
WRITE: / 'COMMUNICATION ALLOCATE :  CONVID =', CONVID.

COMMUNICATION ALLOCATE
               ID         CONVID
               RETURNCODE CPIC_RC.

FORMAT COLOR 2.
WRITE: / 'RC =', CPIC_RC.
IF CPIC_RC NE CM_OK.  EXIT.  ENDIF.


*---------------------------------------*
*  COMMUNICATION SEND  ( Logon-Daten )  *
*---------------------------------------*
SKIP.  FORMAT COLOR 1.
WRITE: / 'COMMUNICATION SEND (Logon-Daten) : '.
FORMAT COLOR 2.   WRITE CPICCONN.

TRANSLATE CPICCONN USING ASC_TO_EBC.

COMMUNICATION SEND
               ID         CONVID
               BUFFER     CPICCONN
               RETURNCODE CPIC_RC.

WRITE: / 'RC =', CPIC_RC.
IF CPIC_RC NE CM_OK.  EXIT.  ENDIF.


*---------------------------------------------*
*  COMMUNICATION RECEIVE  ( Logon-Response )  *
*---------------------------------------------*
SKIP.  FORMAT COLOR 1.
WRITE: / 'COMMUNICATION RECEIVE (Logon-Response) :'.

COMMUNICATION RECEIVE
               ID         CONVID
               BUFFER     RBUFFER
               RECEIVED   RL
               DATAINFO   DI
               STATUSINFO SI
               RETURNCODE CPIC_RC.

TRANSLATE RBUFFER USING EBC_TO_ASC.

FORMAT COLOR 2.
WRITE: /   RBUFFER,
       /2 'RL =', RL,
       /2 'SI =', SI,
       /2 'DI =', DI,
       /2 'RC =', CPIC_RC.
IF CPIC_RC NE CM_OK.  EXIT.  ENDIF.


*----------------------------------------------*
*  COMMUNICATION SEND  ( Systeminfo-Request )  *
*----------------------------------------------*
SKIP.  FORMAT COLOR 1.
WRITE: / 'COMMUNICATION SEND (Systeminfo-Request) :'.
FORMAT COLOR 2.
WRITE: / SBUFFER.

TRANSLATE SBUFFER USING ASC_TO_EBC.

COMMUNICATION SEND
               ID         CONVID
               BUFFER     SBUFFER
               RETURNCODE CPIC_RC.

WRITE: /2 'RC =', CPIC_RC.
IF CPIC_RC NE CM_OK.  EXIT.  ENDIF.


*-----------------------------------------*
*  COMMUNICATION RECEIVE  ( Systeminfo )  *
*-----------------------------------------*
SKIP.  FORMAT COLOR 1.
WRITE: / 'COMMUNICATION RECEIVE (Systeminfo) :'.

COMMUNICATION RECEIVE
               ID         CONVID
               BUFFER     RBUFFER
               RECEIVED   RL
               DATAINFO   DI
               STATUSINFO SI
               RETURNCODE CPIC_RC.

TRANSLATE RBUFFER USING EBC_TO_ASC.

FORMAT COLOR 2.
WRITE: /  'SYSID :', RBUFFER(8),
       17 'OPSYS :', RBUFFER+8(4),
       31 'DBSYS :', RBUFFER+12(4),
       47 'DCSYS :', RBUFFER+16(4),
       /2 'RL =', RL,
       /2 'SI =', SI,
       /2 'DI =', DI,
       /2 'RC =', CPIC_RC.
IF CPIC_RC NE CM_OK.  EXIT.  ENDIF.


*---------------------------------------*
*  COMMUNICATION DEALLOCATE             *
*---------------------------------------*
SKIP.  FORMAT COLOR 1.
WRITE: / 'COMMUNICATION DEALLOCATE'.

COMMUNICATION DEALLOCATE
               ID         CONVID
               RETURNCODE CPIC_RC.

FORMAT COLOR 2.
WRITE: / 'RC =', CPIC_RC.
