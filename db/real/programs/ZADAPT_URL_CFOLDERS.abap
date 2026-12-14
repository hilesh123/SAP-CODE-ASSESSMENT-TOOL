*&---------------------------------------------------------------------*
*& Report  ZADAPT_URL_CFOLDERS
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZADAPT_URL_CFOLDERS.

DATA: lp_ui_app                  TYPE REF TO cl_cfx_ui_application,
      lp_system                  TYPE REF TO cl_cfx_system,
      l_absolute_base_url        TYPE string,
      rc                         type i.

data: wa_zzcopytest type zzcopytest.

* get master server
select * from zzcopytest into wa_zzcopytest
  where sys ne sy-sysid or server ne sy-host
    order by datum uhrzeit ascending.
endselect.

if sy-subrc = 0.

* get the application
  lp_ui_app = cl_cfx_ui_application=>get_instance( ).
* get system settings
  lp_system = lp_ui_app->get_system( ).

  CALL METHOD lp_system->get_settings_network
    IMPORTING
      e_absolute_base_url = l_absolute_base_url.

  write: / 'URL found:', l_absolute_base_url.

  replace wa_zzcopytest-server in l_absolute_base_url with sy-host.
  rc = sy-subrc.
  if sy-sysid = 'EC3' and sy-host = 'ciec3'.
    replace ':55080' in l_absolute_base_url with ':50080'.
    add sy-subrc to rc.
  endif.
  if rc eq 0.
    write: / 'New URL  :', l_absolute_base_url.
    CALL METHOD lp_system->set_settings_network
      EXPORTING
        i_absolute_base_url = l_absolute_base_url.
    if sy-subrc = 0.
      write: / 'successfully updated URL'.
    else.
      message 'Error updating URL' type 'E'.
    endif.
  else.
    write: / 'nothing to be changed'.
  endif.
else.
  message 'No Master host found' type 'E'.
endif.
