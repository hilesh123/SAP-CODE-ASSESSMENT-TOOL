REPORT Zfindset .

tables: setnode.
data: l_mandt type sy-mandt.

select * from setnode.
  select single mandt into l_mandt
         from setheader
         where setclass = setnode-subsetcls
           and subclass = setnode-subsetscls
           and setname  = setnode-subsetname.
  if sy-subrc <> 0 and setnode-subsetcls <> '&'.
    write: / setnode-subsetcls, setnode-subsetscls, setnode-subsetname.
  endif.
endselect.

