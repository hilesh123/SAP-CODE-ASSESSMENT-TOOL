*&---------------------------------------------------------------------*
*& Report  YAK_OO_A_CLASS_FINAL                                        *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YAK_OO_A_CLASS_FINAL                .

TABLES SFLIGHT.

* Class definition
CLASS CL_FLIGHT DEFINITION.
* Public section
PUBLIC SECTION.

METHODS: SET_DATA IMPORTING IM_CARRID LIKE SFLIGHT-CARRID
                            IM_CONNID LIKE SFLIGHT-CONNID
                            IM_FLDATE LIKE SFLIGHT-FLDATE,
         GET_DATA EXPORTING EX_CARRID LIKE SFLIGHT-CARRID
                            EX_CONNID LIKE SFLIGHT-CONNID
                            EX_FLDATE LIKE SFLIGHT-FLDATE,
         WRITE_DATA.

* Private section.
PRIVATE SECTION.

DATA: CARRID LIKE SFLIGHT-CARRID,
      CONNID LIKE SFLIGHT-CONNID,
      FLDATE LIKE SFLIGHT-FLDATE.

ENDCLASS.

* Class implementation
CLASS CL_FLIGHT IMPLEMENTATION.

METHOD SET_DATA.
   CARRID = IM_CARRID.
   CONNID = IM_CONNID.
   FLDATE = IM_FLDATE.
ENDMETHOD.

METHOD GET_DATA.
   EX_CARRID = CARRID.
   EX_CONNID = CONNID.
   EX_FLDATE = FLDATE.
ENDMETHOD.

METHOD WRITE_DATA.
   WRITE: / 'Fluggesellschaft:'(001), 25 CARRID,
          / 'Flugverbindungsnummer:'(002), 25 CONNID,
          / 'Flugdatum'(003), 25 FLDATE, /.
ENDMETHOD.

ENDCLASS.

DATA: F1 TYPE REF TO CL_FLIGHT,
      F2 TYPE REF TO CL_FLIGHT.

* START-OF-SELECTION
START-OF-SELECTION.
   CREATE OBJECT F1.
   CREATE OBJECT F2.
*   CALL METHOD f1->write_data.
   CALL METHOD F2->SET_DATA EXPORTING IM_CARRID = 'LH'
                                      IM_CONNID = '400'
                                      IM_FLDATE = '19980926'.

* GET sflight
GET SFLIGHT.
   CALL METHOD F1->SET_DATA EXPORTING IM_CARRID = SFLIGHT-CARRID
                                      IM_CONNID = SFLIGHT-CONNID
                                      IM_FLDATE = SFLIGHT-FLDATE.
   STOP.

* END-OF-SELECTION
END-OF-SELECTION.
   CALL METHOD F1->WRITE_DATA.
   CALL METHOD F2->WRITE_DATA.
   F2 = F1.
   CALL METHOD F2->WRITE_DATA.
