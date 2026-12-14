REPORT     ych_ah4_liste_druckausgabe MESSAGE-ID ychmsg
                                      LINE-SIZE 90
                                      NO STANDARD PAGE HEADING.
*          Liste, Druckausgabe
*===========================================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE OF itab.

*GUI-Schnittstelle
INCLUDE    <list>.

PARAMETERS       flugges  LIKE aber-carrid DEFAULT 'LH'.
PARAMETERS       flugnum  LIKE aber-connid DEFAULT '400'.
SELECTION-SCREEN SKIP     1.
PARAMETERS       drucken  AS CHECKBOX.


*Arbeitsfelder
CONSTANTS: pos1    TYPE i VALUE 1,
           pos2    TYPE i VALUE 15,
           pos3    TYPE i VALUE 30,
           pos4    TYPE i VALUE 45,
           pos5    TYPE i VALUE 60.

*Druckschnittstelle
DATA:      druckparameter TYPE pri_params,
           gut(1)         TYPE c.

*===========================================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges AND connid = flugnum.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges AND connid = flugnum.

*Verarbeitung
  LOOP AT itab INTO aber.
    aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.

*Ausgabe
END-OF-SELECTION.
  IF drucken = 'X'. PERFORM druckausgabe_einschalten. ENDIF.
  LOOP AT itab INTO aber.
    NEW-LINE.
    WRITE: AT pos1 sy-vline,
                   aber-carrid   COLOR COL_KEY  NO-GAP,
                   aber-connid   COLOR COL_KEY,
                   icon_ws_plane AS ICON,
           AT pos2 sy-vline,
                   aber-fldate   COLOR COL_KEY,
           AT pos3 sy-vline,
                   aber-seatsmax COLOR COL_NORMAL,
           AT pos4 sy-vline,
                   aber-seatsocc COLOR COL_NORMAL,
           AT pos5 sy-vline.

    IF aber-prozent > 95.
      WRITE: aber-prozent         COLOR COL_POSITIVE,
             icon_green_light     AS ICON.
    ELSEIF aber-prozent > 15.
      WRITE: aber-prozent         COLOR COL_TOTAL,
             icon_yellow_light    AS ICON.
    ELSE.
      WRITE: aber-prozent         COLOR COL_NEGATIVE,
             icon_red_light       AS ICON,
             sym_left_hand        AS SYMBOL,
             text-001.
    ENDIF.

    WRITE: AT sy-linsz sy-vline.
  ENDLOOP.
  ULINE.
  IF drucken = 'X'.
    PERFORM druckausgabe_ausschalten.
    MESSAGE s000 WITH 'Druck erfolgreich durchgef hrt'.
  ENDIF.

*----------------------------------------------------------------
TOP-OF-PAGE.
  SET TITLEBAR 'TITEL'.
  ULINE.
  FORMAT COLOR COL_HEADING.
  WRITE: AT pos1 sy-vline,
                 'Flug-Nr.'(002),
         AT pos2 sy-vline,
                 'Flugdatum'(003),
         AT pos3 sy-vline,
                 'Kapazit t'(004),
         AT pos4 sy-vline,
                 'belegt'(005),
         AT pos5 sy-vline,
                 'Prozent'(006),
         AT sy-linsz sy-vline.
  ULINE.

*FORM-Routinen===================================================
FORM druckausgabe_einschalten.
  CALL FUNCTION 'GET_PRINT_PARAMETERS'
       EXPORTING
            copies                 = 1
            destination            = 'ZH1Z'
            immediately            = 'X'
            expiration             = 1
            line_count             = 40
            line_size              = 100
            list_text              = text-001
            no_dialog              = 'X'
            release                = 'X'
            report                 = 'EXAMPLE'
            user                   = sy-uname
       IMPORTING
            out_parameters         = druckparameter
            valid                  = gut
       EXCEPTIONS
            archive_info_not_found = 1
            invalid_print_params   = 2
            invalid_archive_params = 3
            OTHERS                 = 4.
  IF gut = 'X'.
    NEW-PAGE PRINT ON PARAMETERS druckparameter NO DIALOG.
  ENDIF.
ENDFORM.

*----------------------------------------------------------------
FORM druckausgabe_ausschalten.
  IF gut = 'X'.
    NEW-PAGE PRINT OFF.
  ENDIF.
ENDFORM.
