REPORT ZBC410 .
TABLES: RSMPTEXTS.
DATA: BEGIN OF ITAB OCCURS 0.
      INCLUDE STRUCTURE EUDB.
DATA: END OF ITAB.
DATA: BEGIN OF I_RSM OCCURS 0.
      INCLUDE STRUCTURE RSMPTEXTS.
DATA: END OF I_RSM.

*select * from eudb into corresponding fields of   table itab
*     where ( name like 'SAPBC410S_UPDATE_AU%'
*          or name like 'SAPBC410S_CREATE_SBOO%'
*          or name like 'SAPBC410S_SBOOK_SU%'
*          or name like 'SAPBC410D_FIN%' ).
*write: / 'VORHER:'.
*loop at itab.
*    write: / itab-langu, itab-sprsl, itab-name.
*endloop.

*update eudb set langu = 'EN' where
*  ( name like 'SAPBC410S%' or name like 'SAPBC410D_FIN%' ).
*******************
SELECT * FROM RSMPTEXTS "nto table i_rsm
                                         where
  PROGNAME LIKE 'SAPBC410S_SCREEN_OBJECT_GUI%'.
WRITE: RSMPTEXTS-PROGNAME,
       RSMPTEXTS-SPRSL,
       RSMPTEXTS-OBJ_TYPE,
       RSMPTEXTS-OBJ_CODE,
       RSMPTEXTS-SUB_CODE,
       RSMPTEXTS-TEXTTYPE,
       RSMPTEXTS-TEXT,
       RSMPTEXTS-PATH.
ENDSELECT.
* or progname like 'SAPBC410S_CREATE_SBOO%'
* or progname like 'SAPBC410S_SBOOK_SU%'
* or progname like 'SAPBC410D_FIN%' ).
LOOP AT I_RSM.
    WRITE: / I_RSM-SPRSL, I_RSM-PROGNAME.
ENDLOOP.
*update rsmptexts set sprsl = 'EN' where
*      ( progname like 'SAPBC410S%' or progname like 'SAPBC410D_FIN%' ).
*loop at i_rsm.
*    write: / i_rsm-sprsl, i_rsm-progname.
*endloop.
