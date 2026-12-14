*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_AC_GC
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

INCLUDE YTEL05_ac_gctop                         .    " global Data
INCLUDE YTEL05_ac_gcf01.
INCLUDE YTEL05_ac_gcf02.
INCLUDE YTEL05_ac_gcf03.
INCLUDE YTEL05_ac_gcf04.
INCLUDE YTEL05_ac_gcf05.
INCLUDE YTEL05_ac_gcf06.





****************************************************************
START-OF-SELECTION.


* -- Kopftext ausgeben:
  PERFORM print_header.


  WHILE lv_flg_last_fetch = false.

* -- Abr.Plan.Pos. mit SES_YEAR <= p_year suchen:
    PERFORM get_old_locked_ses
      TABLES it_cacs_seshdm
             it_cacs_sesitm
      USING    p_year
      CHANGING lv_flg_last_fetch.

* -- Ergebnisse vorhanden?
    CHECK NOT it_cacs_seshdm IS INITIAL.
    CLEAR xnoresults.

* -- FFL_FROM/TO und FFL auslesen:
    PERFORM read_ffl_for_ses
      TABLES it_cacs_seshdm
             it_cacs_sesitm
       CHANGING lv_flg_error.

* -- Ergebniss ausgeben:
    PERFORM output_results_to_list
      TABLES it_cacs_seshdm
            it_cacs_sesitm.

  ENDWHILE.


* -- Fusstext ausgeben:
  PERFORM print_footer
    USING xnoresults.
