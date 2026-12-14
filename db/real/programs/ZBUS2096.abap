*****           Implementation of object type ZBUS2096             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      SALESDOCUMENT LIKE VBAK-VBELN,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated
BEGIN_METHOD RUNBILLINGBLOCKREPORT CHANGING CONTAINER.

data: vkorg like vbak-vkorg,
      vtweg like vbak-vtweg,
      spart like vbak-spart,
      ernam like vbak-ernam,
      kunnr like vbak-kunnr.

swc_get_property self 'SalesOrg' vkorg.
swc_get_property self 'DistributionChannel' vtweg.
swc_get_property self 'Division' spart.
swc_get_property self 'createdBy' ernam.
swc_get_property self 'SoldToParty' kunnr.

submit SDFAKSPE with kunnr between kunnr and kunnr
                with vkorg eq vkorg
                with vtweg between vtweg and vtweg
                with spart between spart and spart
                with ernam between ernam and ernam
*                with vbeln between object-key-salesdocument and
*                                   object-key-salesdocument
                and return.

END_METHOD.

BEGIN_METHOD WAITSTEP CHANGING CONTAINER.

  wait up to 3 seconds.

END_METHOD.






