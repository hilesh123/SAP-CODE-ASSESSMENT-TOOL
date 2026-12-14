report yides_showhtml .

* parameter
selection-screen begin of block p1 with frame title text-obj.
parameters:
  p_struc like sdokobject-objid
        " default 'AFFC4F35DFE82578E10000009B38F839', "Ides Node
          default 'e18e51341a06084de10000009b38f83b', "R/3 Node
  p_topic like sdokobject-objid
          default 'a9fc4f35dfe82578e10000009b38f839'. "IdesMainPic
selection-screen end of block p1.
selection-screen begin of block p2 with frame title text-con.
parameters:
  p_name1   like sdokpropty-name,
  p_value1  like sdokpropty-value,
  p_name2   like sdokpropty-name,
  p_value2  like sdokpropty-value,
  p_name3   like sdokpropty-name,
  p_value3  like sdokpropty-value,
  p_name4   like sdokpropty-name,
  p_value4  like sdokpropty-value,
  p_name5   like sdokpropty-name,
  p_value5  like sdokpropty-value,
  p_name6   like sdokpropty-name,
  p_value6  like sdokpropty-value,
  p_name7   like sdokpropty-name,
  p_value7  like sdokpropty-value,
  p_name8   like sdokpropty-name,
  p_value8  like sdokpropty-value,
  p_name9   like sdokpropty-name,
  p_value9  like sdokpropty-value,
  p_name0   like sdokpropty-name,
  p_value0  like sdokpropty-value.
selection-screen end of block p2.

* data
include yidesinclude_iexplorer_data.
*
constants: const_on value 'X'.
constants: const_report_id like sy-repid value 'YIDES_SHOWDOCU'.
*
data  p_url   like sdok_iface-url.
data  ok_code like sy-ucomm.
data  title   like sy-title.
* forms
include yidesinclude_iexplorer_forms.

* forms
include yidesinclude_showurl_forms.

* forms
include yidesinclude_showurl_moduls.

* macros
define overwrite_context.
  if not p_name&1 is initial.
    perform ie_overwrite_context using p_name&1 p_value&1.
  endif.
end-of-definition.

*==============================================================
end-of-selection.

* temporary: problems with kontext in actual system
  overwrite_context 0.
  overwrite_context 1.
  overwrite_context 2.
  overwrite_context 3.
  overwrite_context 4.
  overwrite_context 5.
  overwrite_context 6.
  overwrite_context 7.
  overwrite_context 8.
  overwrite_context 9.
* set url of KEN Object
  perform ie_url_info_object_set using p_struc
                                       p_topic.
  check sy-subrc is initial.
* call HTML Viewer
  title = text-tit.
  set screen '1010'.



*


