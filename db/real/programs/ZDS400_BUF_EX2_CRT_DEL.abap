REPORT ZDS400_BUF_EX2_CRT_DEL .

PARAMETERS:
 Create   RADIOBUTTON GROUP jtyp TYPE c,
 Delete   RADIOBUTTON GROUP jtyp TYPE c.

data: wa_zbuf like ZDS400_BUF.
data: it_zbuf like standard table of ZDS400_BUF.

data: ebeln like ZDS400_BUF-ebeln.
data: anz type i.
data: eblcount type i.
data: posnr like ZDS400_BUF-ebelp.

if delete = 'X'.
  delete from ZDS400_BUF client specified where mandt = sy-mandt.
endif.

if Create = 'X'.
  select count(*) from ZDS400_BUF.
  if sy-dbcnt ne 0.
    write: 'Table ZDS400_BUF is not empty'.
    write: / 'No data will be created'.
    exit.
  endif.

  ebeln = '0000000000'.
  eblcount = 1.
  anz = 50.

  wa_zbuf-mandt = sy-mandt.
  wa_zbuf-datum = sy-datum.

  do anz times.
    if eblcount < 10.
      ebeln+9(1) = eblcount.
    elseif eblcount < 100.
      ebeln+8(2) = eblcount.
    endif.
    wa_zbuf-ebeln = ebeln.

    posnr = 10.
    do 5 times.
      wa_zbuf-ebelp = posnr.
      append wa_zbuf to it_zbuf.
      posnr = posnr + 10.
    enddo.
    eblcount = eblcount + 1.

  enddo.
  INSERT ZDS400_BUF from table it_zbuf.

endif.

COMMIT WORK.

write: 'FINISHED'.
