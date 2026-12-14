report yides_showurl .

* parameter
selection-screen begin of block p1 with frame title text-url.
parameters:
  p_url          like sdok_iface-url.
selection-screen end of block p1.
selection-screen begin of block p2 with frame title text-ur1.
parameters:
  p_langu1       like sy-langu,
  p_url1         like p_url,
  p_langu2       like sy-langu,
  p_url2         like p_url,
  p_langu3       like sy-langu,
  p_url3         like p_url.
selection-screen end of block p2.
selection-screen begin of block p3 with frame title text-adp.
parameters:
  p_extern       type c as checkbox.
selection-screen end of block p3.


* data
include yidesinclude_iexplorer_data.
constants: const_on value 'X'.
constants: const_report_id like sy-repid value 'YIDES_SHOWURL'.
data  ok_code  like sy-ucomm.
data  title    like sy-title.

* forms
include yidesinclude_iexplorer_forms.
* forms
include yidesinclude_showurl_forms.
* forms
include yidesinclude_showurl_moduls.


*===================================================================
end-of-selection.

* language dependant
if     p_langu1 = sy-langu and p_url1 <> space.
  p_url = p_url1.
elseif p_langu2 = sy-langu and p_url2 <> space.
  p_url = p_url2.
elseif p_langu3 = sy-langu and p_url3 <> space.
  p_url = p_url3.
else.
" purl = p_url.
endif.
*
check p_url <> space.
* set url
perform ie_url_direct_set using p_url.
* call HTML Viewer
if not p_extern is initial.
  sema_extern = 1.
else.
  clear sema_extern.
  perform set_title.
endif.
set screen '1010'.
*
*

