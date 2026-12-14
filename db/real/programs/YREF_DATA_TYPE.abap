REPORT YREF_DATA_TYPE.

DATA: gv_num TYPE i VALUE 103.

DATA: gr_num TYPE REF TO i.

gr_num = REF #( gv_num ).

WRITE: / 'Original Value:', gv_num.
WRITE: / 'Reference Value:', gr_num->*.
