*****           Implementation of object type YBUS2002             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      NUMBER LIKE CNDOK-AUFNR,
  END OF KEY,
      NETWORKNUMBEREXTERN(255),
      SALESORDERNUMBEREXTERN(255),
      PROJECTKEYEXTERN(255).
END_DATA OBJECT. " Do not change.. DATA is generated

GET_PROPERTY NETWORKNUMBEREXTERN CHANGING CONTAINER.
  OBJECT-NETWORKNUMBEREXTERN = object-key-number.
  if OBJECT-NETWORKNUMBEREXTERN <> space.
  do.
      if OBJECT-NETWORKNUMBEREXTERN+0(1) = '0'
      or OBJECT-NETWORKNUMBEREXTERN+0(1) = ' '.
        shift OBJECT-NETWORKNUMBEREXTERN left by 1 places.
      else.
        exit.
      endif.
    enddo.
  endif.
  SWC_SET_ELEMENT CONTAINER 'NetworkNumberExtern'
       OBJECT-NETWORKNUMBEREXTERN.
END_PROPERTY.

GET_PROPERTY SALESORDERNUMBEREXTERN CHANGING CONTAINER.
  select single kdauf from aufk into object-SALESORDERNUMBEREXTERN
     where aufnr = object-key-number.
  if object-SALESORDERNUMBEREXTERN <> space.
    do.
      if object-SALESORDERNUMBEREXTERN+0(1) = '0'
      or object-SALESORDERNUMBEREXTERN+0(1) = ' '.
        shift object-SALESORDERNUMBEREXTERN left by 1 places.
      else.
        exit.
      endif.
    enddo.
  endif.
  swc_set_element container 'SALESORDERNUMBEREXTERN'
                             OBJECT-SALESORDERNUMBEREXTERN.
END_PROPERTY.

GET_PROPERTY PROJECTKEYEXTERN CHANGING CONTAINER.
  data loc_posnr like prps-pspnr.
  data loc_pronr like prhi-psphi.
  data loc_proid like proj-pspid.
  clear object-projectkeyextern.
  select single pspel from aufk into loc_posnr
       where aufnr = object-key-number.
  if not loc_posnr is initial.
    select psphi from prhi into loc_pronr
      where posnr = loc_posnr.
        exit.
    endselect.
    if not loc_pronr is initial.
      select single pspid from proj into loc_proid
      where pspnr = loc_pronr.
      if not loc_proid is initial.
        write loc_proid to object-projectkeyextern
        using edit mask '==ABPSN'.
      endif.
    endif.
  endif.
  swc_set_element container 'ProjectKeyExtern' object-projectkeyextern.
END_PROPERTY.

BEGIN_METHOD DISPLAYORDERBOM CHANGING CONTAINER.
*
  data bdcdata_tab like table of bdcdata with header line.
  data loc_applic  like rc29l-capid.
  data loc_subrc   like sy-subrc.
  tables: aufk.
  data: begin of wa,
          kdauf like aufk-kdauf,
          kdpos like aufk-kdpos,
        end of wa.
*
  select single kdauf kdpos from aufk into wa
    where aufnr = object-key-number.
*
  set parameter id 'ANR' field object-key-number.
  get parameter id 'CSA' field loc_applic.
*
  clear bdcdata_tab.
  bdcdata_tab-program  = 'SAPLCSSO'.
  bdcdata_tab-dynpro   = '0300'.
  bdcdata_tab-dynbegin = 'X'.
  append bdcdata_tab.
  clear bdcdata_tab-dynbegin.
  bdcdata_tab-fnam     = 'BDC_OKCODE'.
  bdcdata_tab-fval     = 'SOSB'.
  append bdcdata_tab.
  bdcdata_tab-fnam     = 'RC29L-VBELN'.
  bdcdata_tab-fval     = wa-kdauf..
  append bdcdata_tab.
  bdcdata_tab-fnam     = 'RC29L-VBPOS'.
  bdcdata_tab-fval     = wa-kdpos.
  append bdcdata_tab.
  get parameter id 'CSA' field loc_applic.
  bdcdata_tab-fnam     = 'RC29L-CAPID'.
  bdcdata_tab-fval     = loc_applic.
  append bdcdata_tab.
  call transaction 'CSAB'
  using bdcdata_tab
  update 'A'
  mode 'E'.
*
end_method.
