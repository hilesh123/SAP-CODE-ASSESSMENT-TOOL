*&---------------------------------------------------------------------*
*& Report  ZDELETE_UNWANTED_RFCS                                       *
*& Deletes all RFC connections which do not belong to the physical     *
*& and logical IDES landscape - Exception: Connections to XE1          *
*& e.g. SM_DE3... will be deleted in Solman DT1 etc.                   *
*& Planned in LCT runs after each copy.                                *
*&---------------------------------------------------------------------*

REPORT  ZDELETE_UNWANTED_RFCS_2                   .


tables: RFCDES, RFCDOC, RFCATTRIB, RFCCHECK, RFCDESSECU.

data: zcount type i.
parameters:     test as checkbox.


data: begin of wa occurs 0,
      rfcdest type rfcdest,
      deleted(1),
      end of wa.
data: begin of wa_systems occurs 0,
      system type sysysid,
      end of wa_systems.
data: system like zlandscape_rfc_systems-sid,
      mshost like zlandscape_rfc_systems-mshost.

data: wa_logical_landscape type zlandscape_rfc_systems
           occurs 0 with header line,
      wa_system_landscape type zlandscape_rfc_systems
           occurs 0 with header line.

check sy-sysid <> 'ID3'.




* First get logical landscape
call function 'ZLANDSCAPE_GET_SYSTEM_GROUP'
  EXPORTING
    groupname                 = 'S_IDES_SOL_MAN'
    with_master_data          = 'X'
  TABLES
    rfc_data                  = wa_logical_landscape
  EXCEPTIONS
    no_system_group_available = 1
    no_host                   = 2
    landscape_does_not_exist  = 3
    others                    = 4.

if sy-subrc <> 0.
  message s398(00) with text-100.
  exit.
else.
* Then get fisical (system) landscape
  system = sy-sysid.
  call 'C_SAPGPARAM' id 'NAME'  field 'rdisp/mshost'
                      id 'VALUE' field mshost.


  call function 'ZLANDSCAPE_GET_SYSTEM_GROUP'
    EXPORTING
      SYSID                     = system
      HOST                      = mshost
    TABLES
      rfc_data                  = wa_system_landscape
    EXCEPTIONS
      no_system_group_available = 1
      no_host                   = 2
      landscape_does_not_exist  = 3
      others                    = 4.

  if sy-subrc <> 0.
    message s398(00) with text-100.
    exit.
  endif.
endif.

** Merge landscapes
loop at wa_logical_landscape.
  read table wa_system_landscape
      with key logsys  = wa_logical_landscape-logsys.
  if sy-subrc = 0.
    check wa_system_landscape-ZKEYFLAG <> 'X'.
    wa_systems = wa_system_landscape-sid.
    append wa_systems.
  endif.
endloop.

read table wa_systems index 1.

select rfcdest from rfcdes into wa
  where rfcdest like 'SM_%'.
  if wa ns '_XE1'.
  append wa.
  endif.
endselect.

loop at wa where RFCDEST+6(4) cs 'CLNT'.
  read table wa_systems with key system = wa-RFCDEST+3(3).
  if sy-subrc <> 0.
    wa-deleted = 'X'.
    if test <> 'X'.
      DELETE FROM RFCDES WHERE RFCDEST     = wa-RFCDEST.
      DELETE FROM RFCDOC WHERE RFCDEST     = wa-RFCDEST.
      DELETE FROM RFCATTRIB WHERE RFCDEST  = wa-RFCDEST.
      DELETE FROM RFCCHECK WHERE RFCDEST   = wa-RFCDEST.
      DELETE FROM RFCDESSECU WHERE RFCDEST = wa-RFCDEST.
    endif.
    modify wa.
    zcount = zcount + 1.
  endif.
endloop.

message i398(00) with zcount text-001 .

if zcount > 1.
  zcount = 0.
  loop at wa where deleted = 'X'.
    zcount = zcount + 1.
    write:  /1  zcount,
             20 wa-rfcdest.
  endloop.
endif.
