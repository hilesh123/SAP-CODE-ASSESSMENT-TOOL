REPORT ZDS400_BUF_EX1_CRT_DEL .

PARAMETERS:
 Create   RADIOBUTTON GROUP jtyp TYPE c,
 Delete   RADIOBUTTON GROUP jtyp TYPE c.

data: wa_zbuf1 like ZDS400_BUF1.
data: it_zbuf1 like standard table of ZDS400_BUF1.

data: ebeln like ZDS400_BUF1-ebeln.
data: eblcount type i.
data: posnr like ZDS400_BUF1-ebelp.
data: etenr like ZDS400_BUF1-etenr.

if delete = 'X'.
  delete from ZDS400_BUF1 client specified where mandt = sy-mandt.
endif.

if Create = 'X'.
  select count(*) from ZDS400_BUF1.
  if sy-dbcnt ne 0.
    write: 'Table ZDS400_BUF1 is not empty'.
    write: / 'No data will be created'.
    exit.
  endif.

  ebeln = '0000000000'.
  eblcount = 1.

  wa_zbuf1-mandt = sy-mandt.
  wa_zbuf1-datum = sy-datum.
  wa_zbuf1-matkl = 'WGRP'.
  wa_zbuf1-werks = 'PLNT'.
  wa_zbuf1-matnr = 'ITEM0000'.

  do 20 times.
    if eblcount < 10.
      ebeln+9(1) = eblcount.
    elseif eblcount < 100.
      ebeln+8(2) = eblcount.
    endif.
    wa_zbuf1-ebeln = ebeln.

    posnr = 10.
    do 5 times.
      wa_zbuf1-ebelp = posnr.
      etenr = 100.
      do 3 times.
        wa_zbuf1-etenr = etenr.
        append wa_zbuf1 to it_zbuf1.
        etenr = etenr + 100.
      enddo.
      posnr = posnr + 10.
    enddo.
    eblcount = eblcount + 1.

  enddo.
  INSERT ZDS400_BUF1 from table it_zbuf1.

endif.

COMMIT WORK.

write: 'FINISHED'.
