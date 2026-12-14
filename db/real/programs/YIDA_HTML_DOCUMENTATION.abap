*&---------------------------------------------------------------------*
*& Report  YIDA_HTML_DOCUMENTATION                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
REPORT  YIDA_HTML_DOCUMENTATION.

INCLUDE <CTLDEF>.
INCLUDE CNHTINCL.

DATA: H_HTML_CONTROL TYPE CNTL_HANDLE.
DATA: B_INIT TYPE C.
DATA: PROG_REPID LIKE SY-REPID.

DATA: URL LIKE SDOK_IFACE-URL.
DATA FLAG_INI.
* LOIO IDES-node
DATA TOPIC_OBJECT_ID     LIKE  SDOKOBJECT-OBJID
                         VALUE 'a9fc4f35dfe82578e10000009b38f839'.
* LOIO Tree
DATA STRUCTURE_OBJECT_ID LIKE  SDOKOBJECT-OBJID
                         VALUE 'e18e51341a06084de10000009b38f83b'.
*
DATA OBJECT_CLASS  LIKE  SDOKOBJECT-CLASS   VALUE 'IWB_EXTHLP'.
DATA T_CONTEXT LIKE SDOKPROPTY OCCURS 0 WITH HEADER LINE.
DATA PLATFORM(100).
*



SET SCREEN 100.



*&---------------------------------------------------------------------*
INITIALIZATION.


*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE STATUS_0100 OUTPUT.
   SET PF-STATUS 'TESTHTM1'.
   SET TITLEBAR '001'.

   IF B_INIT IS INITIAL.
     CALL FUNCTION 'CONTROL_INIT'.
     PROG_REPID = SY-REPID.
     CALL FUNCTION 'HTMLCNTL_CREATE'
          EXPORTING
               OWNER_REPID           = PROG_REPID
               LINK_REPID            = PROG_REPID
               DYNNR                 = '0100'
               CONTAINER             = 'HTML_CONTAINER'
          CHANGING
               HANDLE                = H_HTML_CONTROL.
     H_HTML_CONTROL-PROGRAM = 'YIDA_HTML_DOCUMENTATION'.
     H_HTML_CONTROL-DYNNR   = '0100'.
     B_INIT = 'x'.
     CALL FUNCTION 'HTMLCNTL_INIT'
          EXPORTING
               H_CONTROL                  = H_HTML_CONTROL
               REGISTER_EVENT_ON_NAVIGATE = 'x'
               CB_FORM_NAVIGATE_COMPLETE = 'ON_CONTROL_EVENT'.
     CALL FUNCTION 'HTMLCNTL_GET_CURRENT_URL'
          EXPORTING
               H_CONTROL         = H_HTML_CONTROL
          IMPORTING
               URL = URL.
*   suppress dialog.
  ENDIF.
ENDMODULE.                 " STATUS_0100  OUTPUT

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0100 INPUT.
  IF FLAG_INI = SPACE.
    PERFORM GET_DESTINATION(SAPLSH10).
    PERFORM GET_SYS_PARAMS(SAPLSH10).
    PERFORM GET_PLATFORM(SAPLSH10) CHANGING PLATFORM.
    PERFORM BUILD_URL              TABLES   T_CONTEXT
                          USING    PLATFORM
                                   OBJECT_CLASS
                                   STRUCTURE_OBJECT_ID
                                   TOPIC_OBJECT_ID
                          CHANGING URL.
    FLAG_INI = 'X'.
    SY-UCOMM = 'HNAV'.
  ENDIF.
  CASE SY-UCOMM.
    WHEN 'BACK'.   "Beenden
*     if not b_init is initial.
*       call function 'HTMLCNTL_DESTROY'
*            changing
*                 h_control = h_html_control
*            exceptions
*                 others    = 1.
*       call function 'CONTROL_EXIT'.
*     endif.
      LEAVE TO SCREEN 0.

    WHEN 'HHOM'. " show the home page
      CALL FUNCTION 'HTMLCNTL_GO_HOME'
           EXPORTING
                H_CONTROL         = H_HTML_CONTROL.
      CALL FUNCTION 'HTMLCNTL_GET_CURRENT_URL'
          EXPORTING
               H_CONTROL         = H_HTML_CONTROL
          IMPORTING
               URL = URL.

    WHEN 'HBAK'.
      CALL FUNCTION 'HTMLCNTL_GO_BACK'
           EXPORTING
                H_CONTROL         = H_HTML_CONTROL.
      CALL FUNCTION 'HTMLCNTL_GET_CURRENT_URL'
          EXPORTING
               H_CONTROL         = H_HTML_CONTROL
          IMPORTING
               URL = URL.

    WHEN 'HFWD'.
      CALL FUNCTION 'HTMLCNTL_GO_FORWARD'
           EXPORTING
                H_CONTROL         = H_HTML_CONTROL.
      CALL FUNCTION 'HTMLCNTL_GET_CURRENT_URL'
          EXPORTING
               H_CONTROL         = H_HTML_CONTROL
          IMPORTING
               URL = URL.

    WHEN 'HRFR'.
      CALL FUNCTION 'HTMLCNTL_DO_REFRESH'
           EXPORTING
                H_CONTROL         = H_HTML_CONTROL.
      CALL FUNCTION 'HTMLCNTL_GET_CURRENT_URL'
          EXPORTING
               H_CONTROL         = H_HTML_CONTROL
          IMPORTING
               URL = URL.

    WHEN 'HNAV'.
      CALL FUNCTION 'HTMLCNTL_SHOW_URL'
           EXPORTING
                H_CONTROL         = H_HTML_CONTROL
                URL               = URL.

    WHEN OTHERS.
      CALL FUNCTION 'CONTROL_DISPATCH'
        EXPORTING FCODE = SY-UCOMM.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0100  INPUT

* Callback form for the event 'NavigateComplete'
callback on_control_event.
  CALL FUNCTION 'CONTROL_GET_EVENT_PARAM'
    EXPORTING
      H_CONTROL = H_HTML_CONTROL
      PARAM_ID = 0
    CHANGING
      RETURN = URL.

endcallback.



* SAPLSH10
FORM BUILD_URL          TABLES   P_CONTEXT
                                   STRUCTURE SDOKPROPTY
                        USING    P_PLATFORM
                                 P_OBJECT_CLASS
                                   LIKE  SDOKOBJECT-CLASS
                                 P_STRUCTURE_OBJECT_ID
                                   LIKE  SDOKOBJECT-OBJID
                                 P_TOPIC_OBJECT_ID
                                   LIKE  SDOKOBJECT-OBJID
                        CHANGING H_URL.
  DATA:  H_TYPE(1)        TYPE C,
         H_LANGUAGE       LIKE SY-LANGU,
         H_SERVER         LIKE SDOK_IFACE-URL,
         H_PATH           LIKE SDOK_IFACE-URL,
""         h_url            like sdok_iface-url,
         H_COMMANDLINE    LIKE SDOK_IFACE-URL,
         H_PROGRAM        LIKE SDOK_IFACE-URL,
         H_GUIPATH(1000)  TYPE C,
         H_GUIPATH_LENGTH LIKE SY-FDPOS,
         H_FIELD(1)       TYPE C,
         H_SLASH(1)       TYPE C VALUE '/',
         H_BACKSLASH(1)   TYPE C VALUE '\'.

  FIELD-SYMBOLS: <F_GUIPATH>.


*
  T_CONTEXT-NAME  = 'LANGUAGE'.
  T_CONTEXT-VALUE = SY-LANGU.
  APPEND T_CONTEXT.
  T_CONTEXT-NAME  = 'RELEASE'.
  T_CONTEXT-VALUE = SY-SAPRL.
  APPEND T_CONTEXT.
  T_CONTEXT-NAME  = 'IWB_INDUSTRY'.
  T_CONTEXT-VALUE = 'IDES'.
  APPEND T_CONTEXT.
*
* get context language for installed languages
* loop at p_context where name = c_io_attr_language.
*   h_language =  p_context-value.
* endloop.
  H_LANGUAGE =  SY-LANGU.

* get profil parameter
  PERFORM GET_PROFIL_PARAMETER(SAPLSH10) USING P_PLATFORM
                               CHANGING  H_TYPE
                                         H_LANGUAGE
                                         H_SERVER
                                         H_PATH.

  CASE H_TYPE.
* dynamicHelp without java
    WHEN '1'.
      PERFORM BUILD_URL_WIN32_NETHELP(SAPLSH10) TABLES   P_CONTEXT
                                      USING    H_TYPE
                                               P_OBJECT_CLASS
                                               P_STRUCTURE_OBJECT_ID
                                               P_TOPIC_OBJECT_ID
                                               H_LANGUAGE
                                      CHANGING H_URL.

* plainhtml http
    WHEN '2'.
      PERFORM BUILD_URL_WIN32_PLAINHTML(SAPLSH10) TABLES   P_CONTEXT
                                        USING    H_TYPE
                                                 P_OBJECT_CLASS
                                                 P_STRUCTURE_OBJECT_ID
                                                 P_TOPIC_OBJECT_ID
                                                 H_PATH
                                                 H_SERVER
                                                 H_LANGUAGE
                                                 H_SLASH
                                        CHANGING H_URL.

* plainhtml file
    WHEN '3'.
      PERFORM BUILD_URL_WIN32_PLAINHTML(SAPLSH10) TABLES   P_CONTEXT
                                        USING    H_TYPE
                                                 P_OBJECT_CLASS
                                                 P_STRUCTURE_OBJECT_ID
                                                 P_TOPIC_OBJECT_ID
                                                 H_PATH
                                                 H_SERVER
                                                 H_LANGUAGE
                                                 H_BACKSLASH
                                        CHANGING H_URL.

* htmlhelp  http
    WHEN '4'.
      PERFORM BUILD_URL_WIN32_HTMLHELP(SAPLSH10) TABLES   P_CONTEXT
                                       USING    H_TYPE
                                                P_OBJECT_CLASS
                                                P_STRUCTURE_OBJECT_ID
                                                P_TOPIC_OBJECT_ID
                                                H_PATH
                                                H_SERVER
                                                H_LANGUAGE
                                                H_SLASH
                                       CHANGING H_URL.

* htmlhelp  file
    WHEN '5'.
      PERFORM BUILD_URL_WIN32_HTMLHELP(SAPLSH10) TABLES   P_CONTEXT
                                       USING    H_TYPE
                                                P_OBJECT_CLASS
                                                P_STRUCTURE_OBJECT_ID
                                                P_TOPIC_OBJECT_ID
                                                H_PATH
                                                H_SERVER
                                                H_LANGUAGE
                                                H_BACKSLASH
                                       CHANGING H_URL.

* dynamicHelp with java                                         " *6i+
    WHEN '6'.
      PERFORM BUILD_URL_WIN32_NETHELP_JAVA(SAPLSH10) TABLES  P_CONTEXT
                                           USING   H_TYPE
                                                   P_OBJECT_CLASS
                                                   P_STRUCTURE_OBJECT_ID
                                                   P_TOPIC_OBJECT_ID
                                                   H_LANGUAGE
                                          CHANGING H_URL.
                                       " *6i-
  ENDCASE.
ENDFORM.
