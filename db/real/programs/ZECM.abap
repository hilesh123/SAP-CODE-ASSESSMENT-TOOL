*****           Implementation of object type ZECM                 *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      CHANGENUMBER LIKE AENR-AENNR,
  END OF KEY,
      ZREF_DOC TYPE SWC_OBJECT OCCURS 0,
      ZREF_BOM TYPE SWC_OBJECT OCCURS 0,
      ZREF_MAT TYPE SWC_OBJECT OCCURS 0.
END_DATA OBJECT. " Do not change.. DATA is generated

GET_PROPERTY ZREF_DOC CHANGING CONTAINER.
tables: aeoi.
data: l_aeoi_ref type swc_object.
data: l_aeoi_refs type swc_object occurs 0 with header line.
data: begin of l_aeoi_key ,
        aennr like aeoi-aennr,
        aetyp like aeoi-aetyp,
        objkt like aeoi-objkt,
      end of l_aeoi_key.
refresh l_aeoi_refs.
select * from  aeoi
         where aennr = object-key-changenumber and
               AETYP = '31'.
  move-corresponding aeoi to l_aeoi_key.
  swc_create_object l_aeoi_ref 'ECO' l_aeoi_key.
  append l_aeoi_ref to l_aeoi_refs.
endselect.

swc_set_table container 'ZREF_DOC' l_aeoi_refs.
END_PROPERTY.

GET_PROPERTY ZREF_BOM CHANGING CONTAINER.
data: l_aeoi_ref type swc_object.
data: l_aeoi_refs type swc_object occurs 0 with header line.
data: begin of l_aeoi_key ,
        aennr like aeoi-aennr,
        aetyp like aeoi-aetyp,
        objkt like aeoi-objkt,
      end of l_aeoi_key.
refresh l_aeoi_refs.
select * from  aeoi
         where aennr = object-key-changenumber and
               AETYP = '02'.
  move-corresponding aeoi to l_aeoi_key.
  swc_create_object l_aeoi_ref 'ECO' l_aeoi_key.
  append l_aeoi_ref to l_aeoi_refs.
endselect.

swc_set_table container 'ZREF_BOM' l_aeoi_refs.
END_PROPERTY.

GET_PROPERTY ZREF_MAT CHANGING CONTAINER.
data: l_aeoi_ref type swc_object.
data: l_aeoi_refs type swc_object occurs 0 with header line.
data: begin of l_aeoi_key ,
        aennr like aeoi-aennr,
        aetyp like aeoi-aetyp,
        objkt like aeoi-objkt,
      end of l_aeoi_key.
refresh l_aeoi_refs.
select * from  aeoi
         where aennr = object-key-changenumber and
               AETYP = '41'.
  move-corresponding aeoi to l_aeoi_key.
  swc_create_object l_aeoi_ref 'ECO' l_aeoi_key.
  append l_aeoi_ref to l_aeoi_refs.
endselect.

swc_set_table container 'ZREF_MAT' l_aeoi_refs.
END_PROPERTY.

BEGIN_METHOD ZSTATUSCHECKREQUEST CHANGING CONTAINER.
data: jest_ins like JEST_UPD occurs 0 with header line,
      jest_upd like JEST_UPD occurs 0 with header line,
      JSTO_INS like  JSTO occurs 0 with header line,
      JSTO_UPD like  JSTO_UPD occurs 0 with header line,
      OBJ_DEL like  ONR00 occurs 0 with header line.

data: ECM_StatusObjNumber like ONR00-OBJNR.
data: BOM_StatusObjNumber like ONR00-OBJNR.
data: MAT_StatusObjNumber like ONR00-OBJNR.
data: DOC_StatusObjNumber like ONR00-OBJNR.

data: l_aeoi_ref type swc_object.
data: l_aeoi_refs type swc_object occurs 0 with header line.
data: begin of l_aeoi_key ,
        aennr like aeoi-aennr,
        aetyp like aeoi-aetyp,
        objkt like aeoi-objkt,
      end of l_aeoi_key.

*-> set "check request" to header
*--> ECR Header
SWC_GET_PROPERTY SELF 'StatusObjNumber' ECM_StatusObjNumber.
move: syst-mandt          to JEST_INS-mandt,
      ECM_StatusObjNumber to JEST_INS-objnr,
      'I0251'             to JEST_INS-stat,
      '001'               to JEST_INS-chgnr,
      'X'                 to JEST_INS-chgkz,
      'CDM'               to JEST_INS-obtyp.
append jest_ins.
*--> BOM
refresh l_aeoi_refs.
swc_get_table container 'ZREF_BOM' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
*  SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
*  exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' BOM_StatusObjNumber.
  move: syst-mandt          to JEST_INS-mandt,
        BOM_StatusObjNumber to JEST_INS-objnr,
        'I0259'             to JEST_INS-stat,
        '001'               to JEST_INS-chgnr,
        'X'                 to JEST_INS-chgkz,
        'CDO'               to JEST_INS-obtyp.
  append jest_ins.
endif.
*--> MAT
refresh l_aeoi_refs.
swc_get_table container 'ZREF_MAT' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
*  SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
*  exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' MAT_StatusObjNumber.
  move: syst-mandt          to JEST_INS-mandt,
        MAT_StatusObjNumber to JEST_INS-objnr,
        'I0259'             to JEST_INS-stat,
        '001'               to JEST_INS-chgnr,
        'X'                 to JEST_INS-chgkz,
        'CDO'               to JEST_INS-obtyp.
  append jest_ins.
endif.
*--> DOC
refresh l_aeoi_refs.
swc_get_table container 'ZREF_DOC' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
*  SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
*  exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' DOC_StatusObjNumber.
  move: syst-mandt          to JEST_INS-mandt,
        DOC_StatusObjNumber to JEST_INS-objnr,
        'I0259'             to JEST_INS-stat,
        '001'               to JEST_INS-chgnr,
        'X'                 to JEST_INS-chgkz,
        'CDO'               to JEST_INS-obtyp.
  append jest_ins.
endif.

*--> run FM
CALL FUNCTION 'STATUS_UPDATE' IN UPDATE TASK
       TABLES
            obj_del  = obj_del
            jsto_ins = jsto_ins
            jsto_upd = jsto_upd
            jest_ins = jest_ins
            jest_upd = jest_upd.

END_METHOD.

BEGIN_METHOD ZSTATUSCHANGEPOSSIBLE CHANGING CONTAINER.

wait up to 1 seconds.
*-> set "change possible" to items
data: jest_ins like JEST_UPD occurs 0 with header line,
      jest_upd like JEST_UPD occurs 0 with header line,
      JSTO_INS like  JSTO occurs 0 with header line,
      JSTO_UPD like  JSTO_UPD occurs 0 with header line,
      OBJ_DEL like  ONR00 occurs 0 with header line.

data: ECM_StatusObjNumber like ONR00-OBJNR.
data: BOM_StatusObjNumber like ONR00-OBJNR.
data: MAT_StatusObjNumber like ONR00-OBJNR.
data: DOC_StatusObjNumber like ONR00-OBJNR.

data: l_aeoi_ref type swc_object.
data: l_aeoi_refs type swc_object occurs 0 with header line.
data: begin of l_aeoi_key ,
        aennr like aeoi-aennr,
        aetyp like aeoi-aetyp,
        objkt like aeoi-objkt,
      end of l_aeoi_key.

*-----------------------------------------------------------------------
*--> jest_ins
*-----------------------------------------------------------------------
*--> ECR
SWC_GET_PROPERTY SELF 'StatusObjNumber' ECM_StatusObjNumber.
move: syst-mandt          to JEST_INS-mandt,
      ECM_StatusObjNumber to JEST_INS-objnr,
      'I0268'             to JEST_INS-stat,
      '001'               to JEST_INS-chgnr,
      'X'                 to JEST_INS-chgkz,
      'CDM'               to JEST_INS-obtyp.
append jest_ins.
*--> BOM
refresh l_aeoi_refs.
swc_get_table container 'ZREF_BOM' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
* SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
* exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' BOM_StatusObjNumber.
  move: syst-mandt          to JEST_INS-mandt,
        BOM_StatusObjNumber to JEST_INS-objnr,
        'I0260'             to JEST_INS-stat,
        '001'               to JEST_INS-chgnr,
        'X'                 to JEST_INS-chgkz,
        'CDO'               to JEST_INS-obtyp.
  append jest_ins.
endif.
*--> MAT
refresh l_aeoi_refs.
swc_get_table container 'ZREF_MAT' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
* SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
* exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' MAT_StatusObjNumber.
  move: syst-mandt          to JEST_INS-mandt,
        MAT_StatusObjNumber to JEST_INS-objnr,
        'I0260'             to JEST_INS-stat,
        '001'               to JEST_INS-chgnr,
        'X'                 to JEST_INS-chgkz,
        'CDO'               to JEST_INS-obtyp.
  append jest_ins.
endif.
*--> DOC
refresh l_aeoi_refs.
swc_get_table container 'ZREF_DOC' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
* SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
* exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' DOC_StatusObjNumber.
  move: syst-mandt          to JEST_INS-mandt,
        DOC_StatusObjNumber to JEST_INS-objnr,
        'I0260'             to JEST_INS-stat,
        '001'               to JEST_INS-chgnr,
        'X'                 to JEST_INS-chgkz,
        'CDO'               to JEST_INS-obtyp.
  append jest_ins.
endif.

*-----------------------------------------------------------------------
*--> jest_upd
*-----------------------------------------------------------------------
*--> ECR
SWC_GET_PROPERTY SELF 'StatusObjNumber' ECM_StatusObjNumber.
move: syst-mandt          to JEST_UPD-mandt,
      ECM_StatusObjNumber to JEST_UPD-objnr,
      'I0251'             to JEST_UPD-stat,
      '002'               to JEST_UPD-chgnr,
      'X'                 to JEST_UPD-chgkz,
      'CDM'               to JEST_UPD-obtyp,
      'X'                 to JEST_UPD-inact.
append jest_upd.
*--> BOM
refresh l_aeoi_refs.
swc_get_table container 'ZREF_BOM' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
* SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
* exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' BOM_StatusObjNumber.
  move: syst-mandt          to JEST_UPD-mandt,
        BOM_StatusObjNumber to JEST_UPD-objnr,
        'I0259'             to JEST_UPD-stat,
        '002'               to JEST_UPD-chgnr,
        'X'                 to JEST_UPD-chgkz,
        'CDO'               to JEST_UPD-obtyp,
        'X'                 to JEST_UPD-inact.
  append jest_UPD.
endif.
*--> MAT
refresh l_aeoi_refs.
swc_get_table container 'ZREF_MAT' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
* SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
* exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' MAT_StatusObjNumber.
  move: syst-mandt          to JEST_UPD-mandt,
        MAT_StatusObjNumber to JEST_UPD-objnr,
        'I0259'             to JEST_UPD-stat,
        '002'               to JEST_UPD-chgnr,
        'X'                 to JEST_UPD-chgkz,
        'CDO'               to JEST_UPD-obtyp,
        'X'                 to JEST_UPD-inact.
  append jest_UPD.
endif.
*--> DOC
refresh l_aeoi_refs.
swc_get_table container 'ZREF_DOC' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
* SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
* exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' DOC_StatusObjNumber.
  move: syst-mandt          to JEST_UPD-mandt,
        DOC_StatusObjNumber to JEST_UPD-objnr,
        'I0259'             to JEST_UPD-stat,
        '002'               to JEST_UPD-chgnr,
        'X'                 to JEST_UPD-chgkz,
        'CDO'               to JEST_UPD-obtyp,
        'X'                 to JEST_UPD-inact.
  append jest_UPD.
endif.

*--> run FM
CALL FUNCTION 'STATUS_UPDATE' IN UPDATE TASK
       TABLES
            obj_del  = obj_del
            jsto_ins = jsto_ins
            jsto_upd = jsto_upd
            jest_ins = jest_ins
            jest_upd = jest_upd.

END_METHOD.

BEGIN_METHOD ZSTATUSCONVERT CHANGING CONTAINER.
*-> set request checked, approve request, convert request to header
data: jest_ins like JEST_UPD occurs 0 with header line,
      jest_upd like JEST_UPD occurs 0 with header line,
      JSTO_INS like  JSTO occurs 0 with header line,
      JSTO_UPD like  JSTO_UPD occurs 0 with header line,
      OBJ_DEL like  ONR00 occurs 0 with header line.

data: ECM_StatusObjNumber like ONR00-OBJNR.
data: BOM_StatusObjNumber like ONR00-OBJNR.
data: MAT_StatusObjNumber like ONR00-OBJNR.
data: DOC_StatusObjNumber like ONR00-OBJNR.

data: l_aeoi_ref type swc_object.
data: l_aeoi_refs type swc_object occurs 0 with header line.
data: begin of l_aeoi_key ,
        aennr like aeoi-aennr,
        aetyp like aeoi-aetyp,
        objkt like aeoi-objkt,
      end of l_aeoi_key.

*-----------------------------------------------------------------------
*--> jest_ins
*-----------------------------------------------------------------------
*--> ECR
wait up to 1 seconds.
SWC_GET_PROPERTY SELF 'StatusObjNumber' ECM_StatusObjNumber.
move: syst-mandt          to JEST_INS-mandt,
      ECM_StatusObjNumber to JEST_INS-objnr,
      'I0252'             to JEST_INS-stat,
      '001'               to JEST_INS-chgnr,
      'X'                 to JEST_INS-chgkz,
      'CDM'               to JEST_INS-obtyp.
append jest_ins.
move: syst-mandt          to JEST_INS-mandt,
      ECM_StatusObjNumber to JEST_INS-objnr,
      'I0253'             to JEST_INS-stat,
      '001'               to JEST_INS-chgnr,
      'X'                 to JEST_INS-chgkz,
      'CDM'               to JEST_INS-obtyp.
append jest_ins.
move: syst-mandt          to JEST_INS-mandt,
      ECM_StatusObjNumber to JEST_INS-objnr,
      'I0254'             to JEST_INS-stat,
      '001'               to JEST_INS-chgnr,
      'X'                 to JEST_INS-chgkz,
      'CDM'               to JEST_INS-obtyp.
append jest_ins.
*--> BOM
refresh l_aeoi_refs.
swc_get_table container 'ZREF_BOM' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
* SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
* exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' BOM_StatusObjNumber.
  move: syst-mandt          to JEST_INS-mandt,
        BOM_StatusObjNumber to JEST_INS-objnr,
        'I0263'             to JEST_INS-stat,
        '001'               to JEST_INS-chgnr,
        'X'                 to JEST_INS-chgkz,
        'CDO'               to JEST_INS-obtyp.
  append jest_ins.
endif.
*--> MAT
refresh l_aeoi_refs.
swc_get_table container 'ZREF_MAT' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
* SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
* exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' MAT_StatusObjNumber.
  move: syst-mandt          to JEST_INS-mandt,
        MAT_StatusObjNumber to JEST_INS-objnr,
        'I0263'             to JEST_INS-stat,
        '001'               to JEST_INS-chgnr,
        'X'                 to JEST_INS-chgkz,
        'CDO'               to JEST_INS-obtyp.
  append jest_ins.
endif.
*--> DOC
refresh l_aeoi_refs.
swc_get_table container 'ZREF_DOC' l_aeoi_refs.
loop at l_aeoi_refs into l_aeoi_ref.
* SWC_GET_OBJECT_KEY l_aeoi_refs l_aeoi_key.
* exit.
endloop.
if sy-subrc = 0.
  SWC_GET_PROPERTY l_aeoi_ref 'StatusObjNumber' DOC_StatusObjNumber.
  move: syst-mandt          to JEST_INS-mandt,
        DOC_StatusObjNumber to JEST_INS-objnr,
        'I0263'             to JEST_INS-stat,
        '001'               to JEST_INS-chgnr,
        'X'                 to JEST_INS-chgkz,
        'CDO'               to JEST_INS-obtyp.
  append jest_ins.
endif.

*-----------------------------------------------------------------------
*--> jest_upd
*-----------------------------------------------------------------------
*--> ECR
SWC_GET_PROPERTY SELF 'StatusObjNumber' ECM_StatusObjNumber.
move: syst-mandt          to JEST_UPD-mandt,
      ECM_StatusObjNumber to JEST_UPD-objnr,
      'I0001'             to JEST_UPD-stat,
      '002'               to JEST_UPD-chgnr,
      'X'                 to JEST_UPD-chgkz,
      'CDM'               to JEST_UPD-obtyp,
      'X'                 to JEST_UPD-inact.
append jest_upd.

*--> run FM
CALL FUNCTION 'STATUS_UPDATE' IN UPDATE TASK
       TABLES
            obj_del  = obj_del
            jsto_ins = jsto_ins
            jsto_upd = jsto_upd
            jest_ins = jest_ins
            jest_upd = jest_upd.
END_METHOD.
