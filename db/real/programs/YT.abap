*&---------------------------------------------------------------------*
*& Report  CNHTTST1                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
REPORT  CNHTTST1.

INCLUDE <CTLDEF>.
INCLUDE CNHTINCL.

DATA: H_HTML_CONTROL TYPE CNTL_HANDLE.
DATA: B_INIT TYPE C.
DATA: PROG_REPID LIKE SY-REPID.

DATA: URL(2048).
DATA: URLC(2048) VALUE
'http://aiokeh.wdf.sap-ag.de:1080/sapirexthelp/iwb_exthlp.asp?_loio=a9fc
4F35DFE82578E10000009B38F839&_SLOIO=E18E51341A06084DE10000009B38F83B&LAN
GUAGE=DE&RELEASE=45A&IWB_INDUSTRY=IDES&TMP_IWB_TASK=DISPLAY'.






SET SCREEN 100.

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

     B_INIT = 'x'.
     CALL FUNCTION 'HTMLCNTL_INIT'
          EXPORTING
               H_CONTROL                  = H_HTML_CONTROL
               REGISTER_EVENT_ON_NAVIGATE = 'x'
               CB_FORM_NAVIGATE_COMPLETE = 'ON_CONTROL_EVENT'.

     CALL FUNCTION 'HTMLCNTL_GO_HOME'
          EXPORTING
               H_CONTROL         = H_HTML_CONTROL
          EXCEPTIONS
               OTHERS            = 1.

     CALL FUNCTION 'HTMLCNTL_GET_CURRENT_URL'
          EXPORTING
               H_CONTROL         = H_HTML_CONTROL
          IMPORTING
               URL = URL.
   ENDIF.
ENDMODULE.                 " STATUS_0100  OUTPUT

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0100 INPUT.
  URL = URLC.



























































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
