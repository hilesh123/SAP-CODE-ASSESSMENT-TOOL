REPORT ZDS400_APDX_SQL_CRT .

data: ret like sy-subrc.
data: it_zhead2 like standard table of ZDS400_HEAD2.
data: wa_zhead2 like ZDS400_HEAD2.
data: wa_zmat like ZDS400_MAT.
data: it_zmat like standard table of ZDS400_MAT.

ret = 0.

perform fill_zmat.
if ret ne 0.
  ROLLBACK WORK.
  exit.
endif.

perform fill_zatt.
if ret ne 0.
  ROLLBACK WORK.
  exit.
endif.

perform fill_zplnt.
if ret ne 0.
  ROLLBACK WORK.
  exit.
endif.

perform fill_zhead2.
if ret ne 0.
  ROLLBACK WORK.
  exit.
endif.

perform fill_zhead.
if ret ne 0.
  ROLLBACK WORK.
  exit.
endif.

perform fill_zpos.
if ret ne 0.
  ROLLBACK WORK.
  exit.
endif.

COMMIT WORK.

write: 'Testdaten wurden angelegt'.
*&---------------------------------------------------------------------*
*&      Form  fill_zhead2
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_zhead2.
  data: anz1 type i. "Zahl der verschiedenen Werte f r Bukrs
  data: anz2 type i. "Zahl der verschiedenen Erfasser

  data: ernam like ZDS400_HEAD2-ernam.
  data: ebeln like ZDS400_HEAD2-ebeln.
  data: bukrs like ZDS400_HEAD2-bukrs.

  data: count type i, eblcount type i.

*Vorbelegung: 500 Erfasser mit jeweils 100 Eintr gen => 50.000 K pfe
  anz1 = 100.
  anz2 = 500.

  select count(*) from ZDS400_HEAD2.
  if sy-dbcnt ne 0.
    write: 'Tabelle ZDS400_HEAD2 ist nicht leer'.
    write: / 'Es werden keine weiteren Daten angelegt'.
    ret = 1.
    exit.
  endif.

  ernam = 'ZDS400_000'.
  bukrs = '0000'.
  ebeln = '0000000000'.
  eblcount = 1.

  wa_zhead2-mandt = sy-mandt.

  do anz1 times.
    count = sy-index.
    if count < 10.
      bukrs+3(1) = count.
    elseif count < 100.
      bukrs+2(2) = count.
    elseif count < 1000.
      bukrs+1(3) = count.
    endif.
    wa_zhead2-bukrs = bukrs.

    do anz2 times.
      count = sy-index.
      if count < 10.
        ernam+9(1) = count.
      elseif count < 100.
        ernam+8(2) = count.
      elseif count < 1000.
        ernam+7(3) = count.
      endif.
      wa_zhead2-ernam = ernam.

      if eblcount < 10.
        ebeln+9(1) = eblcount.
      elseif eblcount < 100.
        ebeln+8(2) = eblcount.
      elseif eblcount < 1000.
        ebeln+7(3) = eblcount.
      elseif eblcount < 10000.
        ebeln+6(4) = eblcount.
      elseif eblcount < 100000.
        ebeln+5(5) = eblcount.
      elseif eblcount < 1000000.
        ebeln+4(6) = eblcount.
      endif.
      wa_zhead2-ebeln = ebeln.

      append wa_zhead2 to it_zhead2.
      eblcount = eblcount + 1.

*     nur ein Eintrag mit Initialwert f r FLAG
      if wa_zhead2-flag is initial.
        wa_zhead2-flag = 'X'.
      endif.

    enddo.
    clear wa_zhead2-flag.
    ernam = 'ZDS400_000'.
  enddo.
  INSERT ZDS400_HEAD2 from table it_zhead2.

ENDFORM.                    " fill_zhead2
*&---------------------------------------------------------------------*
*&      Form  fill_zhead
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_zhead.

  data: it_zhead like standard table of ZDS400_HEAD.
  data: wa_zhead like ZDS400_HEAD.
  data: count type i.

  wa_zhead-mandt = sy-mandt.
  wa_zhead-datum = sy-datum.

  select count(*) from ZDS400_HEAD.
  if sy-dbcnt ne 0.
    write: 'Tabelle ZDS400_HEAD ist nicht leer'.
    write: / 'Es werden keine weiteren Daten angelegt'.
    ret = 1.
    exit.
  endif.

  loop at it_zhead2 into wa_zhead2.
    if count ge 100.
      count = 0.
      wa_zhead-datum = sy-datum.
    endif.
    wa_zhead-datum = wa_zhead-datum + 1.
    wa_zhead-ebeln = wa_zhead2-ebeln.
    append wa_zhead to it_zhead.
  endloop.
  INSERT ZDS400_HEAD from table it_zhead.

ENDFORM.                    " fill_zhead
*&---------------------------------------------------------------------*
*&      Form  fill_zmat
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_zmat.
* lege Datens tze in ZDS400_MAT an.
  data: matnr like ZDS400_MAT-matnr.
  data: wgrp like ZDS400_MAT-wgrp.
  data: class like ZDS400_MAT-class.
  data: name like ZDS400_MAT-name.

  data: count type i.
  data: anz type i. " Zahl der Eintr ge

  select count(*) from ZDS400_MAT.
  if sy-dbcnt ne 0.
    write: 'Tabelle ZDS400_MAT ist nicht leer'.
    write: / 'Es werden keine weiteren Daten angelegt'.
    ret = 1.
    exit.
  endif.

  anz = 1000.

  wgrp = 'MC0000000'.
  matnr = 'ITEM_0000'.

  wa_zmat-mandt = sy-mandt.

  do anz times.
    if sy-index < 10.
      matnr+8(1) = sy-index.
    elseif sy-index < 100.
      matnr+7(2) = sy-index.
    elseif sy-index < 1000.
      matnr+6(3) = sy-index.
    elseif sy-index < 10000.
      matnr+5(4) = sy-index.
    endif.
    wa_zmat-matnr = matnr.

* Werte von WGRP noch festlegen.
    wa_zmat-wgrp = wgrp.

    class = 'C000'.
    count = count + 1.
    if count ge 100.
      count = 0.
    endif.
    if count < 10.
      class+3(1) = count.
    else.
      class+2(2) = count.
    endif.
    wa_zmat-class = class.

    name = matnr.
    wa_zmat-name = name.
    append wa_zmat to it_zmat.

  enddo.

  INSERT ZDS400_MAT from table it_zmat.
ENDFORM.                    " fill_zmat
*&---------------------------------------------------------------------*
*&      Form  fill_zatt
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_zatt.

  data: wa_zatt like ZDS400_ATT.
  data: it_zatt like standard table of ZDS400_ATT.
  data: plnt like ZDS400_ATT-plnt.
  data: class like ZDS400_ATT-class.

  data: anz1 type i. " Anzahl Eintr ge PLNT
  data: anz2 type i. " Anzahl Klassen pro PLNT

*Vorbelegungen
  anz1 = 20.
  anz2 = 999.

  select count(*) from ZDS400_ATT.
  if sy-dbcnt ne 0.
    write: 'Tabelle ZDS400_ATT ist nicht leer'.
    write: / 'Es werden keine weiteren Daten angelegt'.
    ret = 1.
    exit.
  endif.

  plnt = 'P000'.
  wa_zatt-mandt = sy-mandt.
  wa_zatt-datum = sy-datum.

  do anz1 times.
    if sy-index < 10.
      plnt+3(1) = sy-index.
    elseif sy-index < 100.
      plnt+2(2) = sy-index.
    elseif sy-index < 1000.
      plnt+1(3) = sy-index.
    endif.
    wa_zatt-plnt = plnt.

    class = 'C000'.
    do anz2 times.
      if sy-index < 10.
        class+3(1) = sy-index.
      elseif sy-index < 100.
        class+2(2) = sy-index.
      elseif sy-index < 1000.
        class+1(3) = sy-index.
      endif.
      wa_zatt-class = class.

      append wa_zatt to it_zatt.
    enddo.
  enddo.
  INSERT ZDS400_ATT from table it_ZATT.

ENDFORM.                    " fill_zatt
*&---------------------------------------------------------------------*
*&      Form  fill_zplnt
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_zplnt.
  data: wa_zplnt like ZDS400_PLNT.
  data: it_zplnt like standard table of ZDS400_PLNT.
  data: plnt like ZDS400_PLNT-plnt.
  data: anz1 type i. "Anzahl PLNT-Eintr ge

  wa_zplnt-mandt = sy-mandt.
  wa_zplnt-country = 'USA'.
  wa_zplnt-city = 'CHICAGO'.

  select count(*) from ZDS400_PLNT.
  if sy-dbcnt ne 0.
    write: 'Tabelle ZDS400_PLNT ist nicht leer'.
    write: / 'Es werden keine weiteren Daten angelegt'.
    ret = 1.
    exit.
  endif.

  anz1 = 999.
  plnt = 'P000'.
  do anz1 times.
    if sy-index < 10.
      plnt+3(1) = sy-index.
    elseif sy-index < 100.
      plnt+2(2) = sy-index.
    elseif sy-index < 1000.
      plnt+1(3) = sy-index.
    endif.
    wa_zplnt-plnt = plnt.
    append wa_zplnt to it_zplnt.
  enddo.
  INSERT ZDS400_PLNT from table it_zplnt.

ENDFORM.                    " fill_zplnt
*&---------------------------------------------------------------------*
*&      Form  fill_zpos
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_zpos.

  data: wa_zpos like ZDS400_POS.
  data: it_zpos like standard table of ZDS400_POS.
  data: ebelp like ZDS400_POS-ebelp.
  data: menge like ZDS400_POS-menge.

  data: anz1 type i. "Anzahl Positionen
  data: idx like sy-tabix.

  select count(*) from ZDS400_POS.
  if sy-dbcnt ne 0.
    write: 'Tabelle ZDS400_POS ist nicht leer'.
    write: / 'Es werden keine weiteren Daten angelegt'.
    ret = 1.
    exit.
  endif.

  anz1 = 10.
  idx = 1.
  wa_zpos-mandt = sy-mandt.

  loop at it_zhead2 into wa_zhead2.
    wa_zpos-ebeln = wa_zhead2-ebeln.
    do anz1 times.
      ebelp = 10 * sy-index.
      wa_zpos-ebelp = ebelp.
      menge = menge + 1.
      wa_zpos-menge = menge.

      read table it_zmat into wa_zmat index idx.
      if sy-subrc ne 0.
        idx = 1.
        read table it_zmat into wa_zmat index idx.
      endif.
      idx = idx + 1.
      wa_zpos-matnr = wa_zmat-matnr.

      append wa_zpos to it_zpos.
    enddo.
  endloop.
  INSERT ZDS400_POS from table it_zpos.

ENDFORM.                    " fill_zpos
