REPORT ZGRPBENEFITPRGM24.

TYPE-POOLS ZCUS .
DATA: cus_id type ZCUS_TY_CUSID,
      cus_name type ZCUS_TY_CUSNAME,
      cus_sal type ZCUS_TY_CUSSAL ,
      cus_add type ZCUS_TY_CUSADD.

cus_id = '01'.
cus_name = 'sneha'.
cus_sal = '2400'.
cus_add = 'hubli'.


cus_id = '02'.
cus_name = 'eva'.
cus_sal = '2400'.
cus_add = 'hubli'.

write:/'customer id:',cus_id,
/'customer name:',cus_name ,
/'customer salary:',cus_sal,
/'customer address:',cus_add.
