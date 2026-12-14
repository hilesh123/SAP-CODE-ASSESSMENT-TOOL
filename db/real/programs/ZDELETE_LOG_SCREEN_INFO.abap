*&---------------------------------------------------------------------*
*& Report  ZDELETE_LOG_SCREEN_INFO
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZDELETE_LOG_SCREEN_INFO.

data: zGroupname type ztarget_partner-groupname,
      zLtype     type ztarget_partnerg-ltype.
start-of-selection.

* CHECK , if MASTER-LANDSCAPE
  SELECT  single groupname
    INTO  zGroupname
    FROM  ZTARGET_PARTNER
    WHERE SID = sy-sysid
      AND MSHOST = sy-host.

  SELECT  single ltype
    INTO  zLtype
    FROM  ZTARGET_PARTNERG
    WHERE GROUPNAME = zGroupname.


* DELETEs nur dann,wenn das System nicht in einer Masterlandschaft ist !
  if zLtype <> 'M'.

* 1. DOKHL
     DELETE from dokhl
      WHERE  ID = 'TX'
        AND  OBJECT = 'ZLOGIN_SCREEN_INFO'
        AND  TYP = 'E'.

* 2. DOKIL
     DELETE from DOKIL
      WHERE  ID = 'TX'
        AND  OBJECT = 'ZLOGIN_SCREEN_INFO'
        AND  TYP = 'E'.

* 3. DOKCLU
     DELETE from DOKCLU
      WHERE  ID = 'TX'
        AND  OBJECT = 'ZLOGIN_SCREEN_INFO'
        AND  LANGU = 'E' AND TYP = 'E'.

*
     commit work.

  endif.
