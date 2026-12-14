REPORT ZBWALEREMOTE .

if sy-sysid eq 'I4R'. " or sy-sysid(2) eq 'F3'.

exec sql.
  exec bwaleremote_800
endexec.

endif.
