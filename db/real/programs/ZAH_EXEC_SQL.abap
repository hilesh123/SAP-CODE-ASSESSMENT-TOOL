REPORT  zah_exec_sql.
*PARAMETERS:
*  pa_car TYPE spfli-carrid,
*  pa_con TYPE spfli-connid,
*  pa_tab TYPE databrowse-tablename.
*
DATA:
  wa_mdt TYPE sy-mandt,
  wa_car TYPE spfli-carrid,
  wa_con TYPE spfli-connid,
  wa_dat TYPE sflight-fldate,
  wa_pilot(25),

  wa_spfli TYPE spfli,
  it_spfli TYPE TABLE OF spfli.


*SQL: QL (Query Language)
* auf Gro -/Kleinschreibung achten!
EXEC sql.
  select MANDT, CARRID, CONNID
    from SPFLI
    into :wa_mdt, :wa_car, :wa_con
    where MANDT = :sy-mandt and
          CARRID = 'AA'
ENDEXEC.
WRITE: wa_mdt, wa_car, wa_con.


*SQL: DDL (Data Definition Language).
*EXEC sql.
*  alter table ZAH_SFLIGHT
*    add PILOT char(25)

*  drop table QCM8ZAH_SFLIGHT
*  sp_rename QCMZAH_SFLIGHT, ZAH_SFLIGHT
*ENDEXEC.


*EXEC sql.
*  select MANDT, CARRID, CONNID, FLDATE, PILOT
*    from ZAH_SFLIGHT
*    into :wa_mdt, :wa_car, :wa_con, :wa_dat, :wa_pilot
*ENDEXEC.
*
*WRITE: wa_mdt, wa_car, wa_con, wa_dat.
