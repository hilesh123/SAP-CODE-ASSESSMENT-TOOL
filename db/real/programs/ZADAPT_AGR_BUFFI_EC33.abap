*&---------------------------------------------------------------------*
*& Report  ZADAPT_AGR_BUFFI
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZADAPT_AGR_BUFFI.

data: wa_buffi type agr_buffi,
      rep type c.

constants: string1 type string value 'portal-deb',
           rep1    type string value 'cl1-portalbi2',
           string2 type string value 'EC-DE',
           rep2    type string value 'cl1-ec',
           string4 type string value 'idttdc00',
           rep4    type string value 'ciec3',
           string5 type string value 'trans_EC3\tmp\EPCDI\CAD',
           rep5    type string value 'EPCDI\CAD',
           string6 type string value 'rc-de',
           rep6    type string value 'cl1-rc',
           string3 type string value 'mii-de',
           rep3    type string value 'cl1-mii'.

select * from agr_buffi client specified into wa_buffi.
  rep = space.
  if     wa_buffi-url cs string1.
    write: / 'OLD:', wa_buffi-mandt, wa_buffi-agr_name, wa_buffi-url.
    replace string1 in wa_buffi-url with rep1.
    rep = 'X'.
  elseif wa_buffi-url cs string2.
    write: / 'OLD:', wa_buffi-mandt, wa_buffi-agr_name, wa_buffi-url.
    replace string2 in wa_buffi-url with rep2.
    rep = 'X'.
  elseif wa_buffi-url cs string3.
    write: / 'OLD:', wa_buffi-mandt, wa_buffi-agr_name, wa_buffi-url.
    replace string3 in wa_buffi-url with rep3.
    rep = 'X'.

elseif wa_buffi-url cs string4.
    write: / 'OLD:', wa_buffi-mandt, wa_buffi-agr_name, wa_buffi-url.
    replace string4 in wa_buffi-url with rep4.
    rep = 'X'.

elseif wa_buffi-url cs string5.
    write: / 'OLD:', wa_buffi-mandt, wa_buffi-agr_name, wa_buffi-url.
    replace string5 in wa_buffi-url with rep5.
    rep = 'X'.

elseif wa_buffi-url cs string6.
    write: / 'OLD:', wa_buffi-mandt, wa_buffi-agr_name, wa_buffi-url.
    replace string6 in wa_buffi-url with rep6.
    rep = 'X'.


  endif.

  if rep = 'X'.
    modify agr_buffi client specified from wa_buffi.
    write: / 'NEW:', wa_buffi-mandt, wa_buffi-agr_name, wa_buffi-url.
    if sy-subrc eq 0.
      write: 'Successfully modified'.
    else.
      write: 'Error modifying'.
    endif.
  endif.
endselect.
