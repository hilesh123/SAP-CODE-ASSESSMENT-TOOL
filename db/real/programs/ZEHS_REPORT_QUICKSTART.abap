*&---------------------------------------------------------------------*
*& Report  ZEHS_REPORT_QUICKSTART
*&
*&---------------------------------------------------------------------*
*&
*& Tool to start background processes manually.
*& This is for Demonstration and Education.
*&---------------------------------------------------------------------*

REPORT  ZEHS_REPORT_QUICKSTART.

*------------TABLES------------
TABLES: progdir.

*------------DATA------------
DATA:
  okcode TYPE sy-ucomm,   " OKcode for Dynpro Processing
  p_unam TYPE so_usr_nam, " Username for /tdag/cpr_task_emailprocess
  curr_year TYPE i,       " Current Year for parameters
  last_year TYPE i,       " Last Year for Parameters
  otherreport(255) type c. " Input Field for other Reports to start

***************
* Call starting screen
***************
CALL SCREEN 0001.


*----------------------------------------------------------------------*
*  MODULE user_command_0100 INPUT
*----------------------------------------------------------------------*
*   Module for processing the pushed Button
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.

  CASE okcode.
*--------------------
*--------SVT---------
*--------------------
    WHEN 'FILL'.
*     SVT fill
      SUBMIT rregch_fill with slstid = 'REACH' WITH init = '' WITH flg_chg = 'X' AND RETURN.
      MESSAGE s002(ZEHS_QUICKSTART) with 'SVT Fill' 'rregch_fill' .

    WHEN 'TRACK'.
*     SVT track
      SUBMIT rregch_vt WITH slstid  = 'REACH' WITH init = '' WITH delta = 'X' AND RETURN.
      MESSAGE s002(ZEHS_QUICKSTART) with 'SVT Track' 'rregch_vt' .

    WHEN 'CONDENSE'.
*     SVT condense
      curr_year = sy-datum(4).
      last_year = curr_year - 1.
      SUBMIT rregch_vt_condense_save WITH reg = 'REACH' with year = curr_year with year = last_year  AND RETURN.
      MESSAGE s002(ZEHS_QUICKSTART) with 'SVT Condense' 'rregch_vt_condense_save' .

*--------------------
*------REACH---------
*--------------------
    WHEN 'IRCM'.
*     send customer mails
      SUBMIT /tdag/cpr_task_emailprocess USING SELECTION-SET 'CUSTOMER' WITH p_unam = sy-uname AND RETURN.
      MESSAGE s002(ZEHS_QUICKSTART) with 'Import Reach Customer Mails' '/tdag/cpr_task_emailprocess' .

    WHEN 'IRSM'.
*     send supplier mails
      SUBMIT /tdag/cpr_task_emailprocess USING SELECTION-SET 'SUPPLIER' WITH p_unam = sy-uname  AND RETURN.
      MESSAGE s002(ZEHS_QUICKSTART) with 'Import Reach Supplier Mails' '/tdag/cpr_task_emailprocess' .

    WHEN 'RUEDC'.
*     U&E det.check
      SUBMIT /TDAG/CPR_WORKLIST_DETERMINATE WITH s_wls = 'REACH' WITH s_stat = 'INIT' AND RETURN.
      SUBMIT /TDAG/CPR_WORKLIST_EXECUTE WITH s_wls = 'REACH' WITH p_init = 'X' WITH p_error = 'X' AND RETURN.

      MESSAGE s002(ZEHS_QUICKSTART) with 'U&E determination check' '/TDAG/CPR_WORKLIST_DETERMINATE' .

    WHEN 'RUECC'.
*     U&E cov.check
      SUBMIT /TDAG/CPR_WORKLIST_DETERMINATE WITH s_wls = 'REACH' WITH s_stat = 'INIT' AND RETURN.
      SUBMIT /TDAG/CPR_WORKLIST_EXECUTE WITH s_wls = 'REACH' WITH p_init = 'X' WITH p_error = 'X' AND RETURN.

      MESSAGE s002(ZEHS_QUICKSTART) with 'U&E coverage check' '/TDAG/CPR_WORKLIST_EXECUTE' .

*--------------------
*--------Others------
*--------------------
    WHEN 'RCVDDISP'.
*     Report shipping dispatcher
      SUBMIT rcvddisp AND RETURN.
      MESSAGE s002(ZEHS_QUICKSTART) with 'Report shipping dispatcher' 'RVDDISP' .

    WHEN 'SOE'.
*     Send out emails
      SUBMIT RSCONN01 USING SELECTION-SET 'SAP&CONNECTINT' AND RETURN.
      MESSAGE s002(ZEHS_QUICKSTART) with 'Send out Emails' 'RSCONN01' .

    WHEN 'OTHER'.
*     Start other report
*     Kontrolle ob das Programm existiert und ob das Programm aus dem Tool heraus gestartet werden darf.
      IF NOT otherreport IS INITIAL.
        SELECT SINGLE * FROM progdir WHERE name = otherreport AND state = 'A'.
        if sy-subrc <> 0.
          MESSAGE s000(ZEHS_QUICKSTART)  with otherreport.
        else.
          if ( otherreport(4) = 'REHS' )       or
             ( otherreport(4) = 'ZEHS' )       or
             ( otherreport(6) = 'RREGCH' )     or
             ( otherreport(3) = 'RMC' )        or           "RMCBS039
             ( otherreport(9) = '/TDAG/CPX' ).        "test_sub_import
            SUBMIT (otherreport) VIA SELECTION-SCREEN AND RETURN.
            MESSAGE s002(ZEHS_QUICKSTART) with 'Other' otherreport .
          else.
            MESSAGE s001(ZEHS_QUICKSTART) with otherreport .
          endif.
        endif.
      endif.

*----------------------------------
*------- On Exit, Back and Cancel
*------- Leave Program.
*----------------------------------
    WHEN 'EXIT'.
      LEAVE PROGRAM.
  ENDCASE.

ENDMODULE.                    "user_command_0100 INPUT

*&---------------------------------------------------------------------*
*&      Module  STATUS_0001  OUTPUT
*&---------------------------------------------------------------------*
*       Only for activating buttons: Exit, Cancel and Back
*----------------------------------------------------------------------*
MODULE status_0001 OUTPUT.
  SET PF-STATUS '001'.
  set TITLEBAR 'TITLE'.
ENDMODULE.                 " STATUS_0001  OUTPUT
