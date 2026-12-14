***INCLUDE ZCCONVERTFORM .

TABLES: t005,
        zc009.

DATA:    loaded,
         BEGIN OF izc007 OCCURS 0,
           lenold TYPE i,
           zclangflag LIKE zc007-zclangflag,
           land1 LIKE zc007-land1,
           zcateg LIKE zc007-zcateg,
           zcoldval LIKE zc007-zcoldval,
           lennew TYPE i,
           zcnewval LIKE zc007-zcnewval,
         END OF izc007.

*---------------------------------------------------------------------*
*       FORM VAT_CODE                                                 *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  acountry                                                      *
*  -->  avalue                                                        *
*---------------------------------------------------------------------*
FORM vat_code USING acountry
              CHANGING avalue.
  DATA: lnum(20),
        lchar,
        llength TYPE i,
        lneed TYPE i,
        ldelta LIKE datatype-integer2,
        lzone  LIKE datatype-char0128.

  CHECK NOT avalue IS INITIAL.


  SELECT SINGLE * FROM t005 WHERE land1 EQ acountry.
  IF sy-subrc NE 0.
    CLEAR avalue.
    EXIT.
  ENDIF.

*remove the country
  llength = strlen( avalue ).
  DO llength TIMES VARYING lchar FROM avalue(1) NEXT avalue+1(1).
    IF '0123456789' CS lchar.
      CONCATENATE lnum lchar INTO lnum.
    ENDIF.
  ENDDO.
  llength = strlen( lnum ).

  lneed = t005-uinln - 2.

  IF lneed GT llength.
    ldelta = lneed - llength.
    CALL FUNCTION 'RANDOM_C'
         EXPORTING
              len_min   = ldelta
              len_max   = ldelta
              char_min  = 47
              char_max  = 56
         IMPORTING
              rnd_value = lzone.
    CONCATENATE lzone lnum INTO lnum.
  ENDIF.

  IF lneed LT llength.
    ldelta = llength - lneed.
    SHIFT lnum BY ldelta PLACES LEFT.
  ENDIF.

  CONCATENATE acountry lnum INTO avalue.

  CASE acountry.
    WHEN 'FR'.
      DATA:  check_number(8),
           faktor              TYPE i,
           rest                TYPE i,
           summe               TYPE i,
           wert(2)             TYPE c.

      check_number = avalue+4(8).
      DO 8 TIMES.
        faktor = 2 - sy-index MOD 2.
        wert = check_number(1) * faktor.
        summe = summe + wert(1) + wert+1(1).
        SHIFT check_number.
      ENDDO.
      rest = summe MOD 10.
      IF rest = 0.
        avalue+12(1) = 0.
      ELSE.
        avalue+12(1) = 10 - rest.
      ENDIF.
  ENDCASE.


ENDFORM.


*---------------------------------------------------------------------*
*       FORM transp_zone                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  a_country                                                     *
*  -->  a_zone                                                        *
*---------------------------------------------------------------------*
FORM transp_zone USING a_country
                 CHANGING avalue.
  CHECK NOT avalue IS INITIAL.
  IF avalue(1) CO 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.
    MOVE a_country(1) TO avalue(1).
  ENDIF.
ENDFORM.


*---------------------------------------------------------------------*
*       FORM street                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  acountry                                                      *
*  -->  avalue                                                        *
*---------------------------------------------------------------------*
FORM street USING acountry
            CHANGING avalue.

  DATA : lnum(5),
         ldescr(15),
         lstreet(30),
         llength TYPE i,
         lchar,
         ltabix LIKE sy-tabix,
         izone(30) OCCURS 0.

  CHECK NOT avalue IS INITIAL.

*Get the number.
  llength = strlen( avalue ).
  DO llength TIMES VARYING lchar FROM avalue(1) NEXT avalue+1(1).
    IF '0123456789' CA lchar.
      CONCATENATE lnum lchar INTO lnum.
    ENDIF.
  ENDDO.

*Get the street kind.
  SELECT nom
         INTO TABLE izone
         FROM zc010
         WHERE land1 EQ acountry
           AND flag NE space.
  IF sy-subrc EQ 0.
    CALL FUNCTION 'RANDOM_I4'
         EXPORTING
              rnd_min   = 1
              rnd_max   = sy-dbcnt
         IMPORTING
              rnd_value = ltabix.
    READ TABLE izone INTO ldescr INDEX ltabix.
  ENDIF.

*Get the street name.
  SELECT nom
         INTO TABLE izone
         FROM zc010
         WHERE land1 EQ acountry
           AND flag EQ space.
  IF sy-subrc EQ 0.
    CALL FUNCTION 'RANDOM_I4'
         EXPORTING
              rnd_min   = 1
              rnd_max   = sy-dbcnt
         IMPORTING
              rnd_value = ltabix.
    READ TABLE izone INTO lstreet INDEX ltabix.
  ENDIF.

*MIX everything.

  CASE acountry.
    WHEN 'DE'.                         "street+kind num
      CONCATENATE lstreet ldescr INTO avalue.
      CONCATENATE avalue lnum INTO avalue SEPARATED BY ' '.
    WHEN OTHERS.                       "num kind street.
      CONCATENATE lnum ldescr lstreet
                  INTO avalue SEPARATED BY ' '.
  ENDCASE.

ENDFORM.



*---------------------------------------------------------------------*
*       FORM phone_number                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  a_city                                                        *
*  -->  a_value                                                       *
*---------------------------------------------------------------------*
FORM phone_number USING a_city
           CHANGING a_value.
  DATA: lnum(30),
        l_zone LIKE datatype-char0128,
        ldelta LIKE datatype-integer2,
        lneed TYPE i,
        llength TYPE i.

  CHECK NOT a_value IS INITIAL.

  MOVE a_value TO lnum.
  CONDENSE lnum NO-GAPS.
  CLEAR a_value.

  SELECT SINGLE * FROM zc009 WHERE ort01 EQ a_city.
  CHECK sy-subrc EQ 0.

  lneed = zc009-lent1 + zc009-lent2.
  llength = strlen( lnum ).

  IF lneed EQ 0.
    MOVE zc009-telf1 TO a_value.
    EXIT.
  ENDIF.

  IF lneed GT llength.
    ldelta = lneed - llength.
    CALL FUNCTION 'RANDOM_C'
         EXPORTING
              len_min   = ldelta
              len_max   = ldelta
              char_min  = 47
              char_max  = 56
         IMPORTING
              rnd_value = l_zone.
    CONCATENATE l_zone lnum INTO lnum.
  ENDIF.

  IF lneed LT llength.
    ldelta = llength - lneed.
    SHIFT lnum BY ldelta PLACES LEFT.
  ENDIF.

  CONCATENATE zc009-telf1
              lnum(zc009-lent1)
              lnum+zc009-lent1(zc009-lent2)
              INTO a_value SEPARATED BY ' '.

ENDFORM.



*---------------------------------------------------------------------*
*       FORM read_table                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  a_tabname                                                     *
*  -->  a_fieldname                                                   *
*  -->  a_key1                                                        *
*  -->  a_value1                                                      *
*  -->  a_key2                                                        *
*  -->  a_value2                                                      *
*  -->  a_key3                                                        *
*  -->  a_value3                                                      *
*  -->  a_key4                                                        *
*  -->  a_value4                                                      *
*  -->  a_value                                                       *
*---------------------------------------------------------------------*
FORM read_table USING a_tabname a_fieldname
                      a_key1  a_value1
                      a_key2  a_value2
                      a_key3  a_value3
                      a_key4  a_value4
                CHANGING a_value.

  DATA: lt_field(72) OCCURS 0,
        lt_where(72) OCCURS 0 WITH HEADER LINE.

  APPEND a_fieldname TO lt_field.
  CONCATENATE a_key1 ' EQ ''' a_value1 ''''
              INTO lt_where.
  APPEND lt_where.

  IF NOT a_key2 IS INITIAL.
    CONCATENATE a_key2 ' EQ ''' a_value2 ''''
                INTO lt_where.
    CONCATENATE 'AND' lt_where
                INTO lt_where SEPARATED BY space.
    APPEND lt_where.
  ENDIF.

  IF NOT a_key3 IS INITIAL.
    CONCATENATE a_key3 ' EQ ''' a_value3 ''''
                INTO lt_where.
    CONCATENATE 'AND' lt_where
                INTO lt_where SEPARATED BY space.
    APPEND lt_where.
  ENDIF.

  IF NOT a_key4 IS INITIAL.
    CONCATENATE a_key4 ' EQ ''' a_value4 ''''
                INTO lt_where.
    CONCATENATE 'AND' lt_where
                INTO lt_where SEPARATED BY space.
    APPEND lt_where.
  ENDIF.

  CLEAR a_value.
  SELECT SINGLE (lt_field) INTO a_value
                              FROM (a_tabname)
                              WHERE (lt_where).

ENDFORM.


*---------------------------------------------------------------------*
*       FORM move_value                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  avalue                                                        *
*  -->  adummy                                                        *
*---------------------------------------------------------------------*
FORM move_value USING    adummy
                CHANGING avalue.
  IF adummy IS INITIAL.
    CLEAR avalue.
  ELSE.
    MOVE adummy TO avalue.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM load_zc007                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM load_zc007.
  REFRESH izc007.
  CLEAR izc007.
  SELECT *
         INTO CORRESPONDING FIELDS OF izc007
         FROM zc007
         WHERE zccnvset EQ zc003-zccnvset
           AND zcoldval NE space
           AND zcnewval NE space.
    izc007-lenold = strlen( izc007-zcoldval ).
    izc007-lennew = strlen( izc007-zcnewval ).
    APPEND izc007.
  ENDSELECT.
  SORT izc007
       BY lenold DESCENDING
          zclangflag DESCENDING
          land1
          zcoldval.
  MOVE 'X' TO loaded.
ENDFORM.


*---------------------------------------------------------------------*
*       FORM find_and_replace                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  acountry                                                      *
*  -->  azcateg                                                       *
*  -->  azcflag                                                       *
*  -->  completefield                                                 *
*  -->  stopafterfirst                                                *
*  -->  avalue                                                        *
*---------------------------------------------------------------------*
FORM find_and_replace USING acountry LIKE t005-land1
                            azcateg
                            azcflag
                            completefield
                            stopafterfirst
                      CHANGING avalue.
  DATA: lwords LIKE zc007-zcnewval OCCURS 0.
  FIELD-SYMBOLS: <old>,
                 <new>.

*Check if first execution of function
  IF loaded IS INITIAL.
    PERFORM load_zc007.
  ENDIF.

*read all correspondance table
  LOOP AT izc007.

*country
    CHECK acountry IS INITIAL OR
          izc007-land1 IS INITIAL OR
          acountry EQ izc007-land1.

*categ.
    CHECK azcateg IS INITIAL OR
          izc007-zcateg CA azcateg.

*language change over.
    CHECK izc007-zclangflag IS INITIAL OR
          NOT azcflag IS INITIAL.

*old and new values
    ASSIGN izc007-zcnewval(izc007-lennew) TO <new>.
    ASSIGN izc007-zcoldval(izc007-lenold) TO <old>.

*total replace ?
    IF completefield IS INITIAL.

*Replace string
      CHECK avalue CS <old>.
      READ TABLE lwords
           WITH KEY table_line = <old>
           BINARY SEARCH
           TRANSPORTING NO FIELDS.
      IF sy-subrc NE 0.
        INSERT <new> INTO lwords INDEX sy-tabix.
        REPLACE <old> WITH <new> INTO avalue.
        IF NOT stopafterfirst IS INITIAL.
          EXIT.
        ENDIF.
      ENDIF.

    ELSE.

*replace all field
      IF avalue EQ <old>.
        MOVE <new> TO avalue.
        EXIT.
      ENDIF.
    ENDIF.

  ENDLOOP.
ENDFORM.



*---------------------------------------------------------------------*
*       FORM MATCH_CODE                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  Afield                                                        *
*  -->  avalue                                                        *
*---------------------------------------------------------------------*
FORM match_code USING afield
                CHANGING avalue.
  MOVE afield TO avalue.
  TRANSLATE avalue TO UPPER CASE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM account_num                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  a_country                                                     *
*  -->  a_number                                                      *
*---------------------------------------------------------------------*
FORM account_num USING a_country
                 CHANGING a_number.

  DATA: l_length LIKE datatype-integer2,
        l_text   LIKE datatype-char0128.

  IF a_country NE t005-land1.
    SELECT SINGLE * FROM t005 WHERE land1 EQ a_country.
    IF sy-subrc NE 0.
      CLEAR a_number.
      EXIT.
    ENDIF.
  ENDIF.

  l_length = t005-lnbkn.

  CALL FUNCTION 'RANDOM_C'
       EXPORTING
            len_min   = l_length
            len_max   = l_length
            char_min  = 47
            char_max  = 56
       IMPORTING
            rnd_value = l_text.

  MOVE l_text TO a_number.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM account_key                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  a_country                                                     *
*  -->  a_bank                                                        *
*  -->  a_number                                                      *
*  -->  a_key                                                         *
*---------------------------------------------------------------------*
FORM account_key USING a_country
                       a_bank
                       a_number
                 CHANGING a_key.
  CLEAR a_key.

  IF a_country NE t005-land1.
    SELECT SINGLE * FROM t005 WHERE land1 EQ a_country.
    IF sy-subrc NE 0.
      EXIT.
    ENDIF.
  ENDIF.


  CASE a_country.
    WHEN 'FR'.
      DATA:  buchstabenumsetzung(54)   TYPE c
         VALUE 'A1B2C3D4E5F6G7H8I9J1K2L3M4N5O6P7Q8R9S2T3U4V5W6X7Y8Z9',
             refe1(13)       TYPE p,   " Rechenfeld
             schluessel(40)  TYPE c.   " BLZ + Kontonummer.

* ------ Schl ssel zusammensetzen --------------------------------------

      WRITE a_bank   TO schluessel(t005-lnblz).
      WRITE a_number TO schluessel+t005-lnblz(t005-lnbkn).
      TRANSLATE schluessel USING buchstabenumsetzung.

* ------ Pr fziffer berechnen ------------------------------------------
      refe1 = schluessel * 100.
      refe1 = refe1 MOD 97.
      refe1 = 97 - refe1.

      MOVE refe1 TO a_key.
  ENDCASE.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM random_bank                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  a_country                                                     *
*  -->  a_bank                                                        *
*---------------------------------------------------------------------*
FORM random_bank USING a_country
                 CHANGING a_bank.

  DATA: t_bankl LIKE bnka-bankl OCCURS 0,
        w_tabix LIKE sy-tabix.


  SELECT bankl FROM bnka INTO TABLE t_bankl
         WHERE banks EQ a_country.
  IF sy-subrc EQ 0.
    CALL FUNCTION 'RANDOM_I4'
         EXPORTING
              rnd_min   = 1
              rnd_max   = sy-dbcnt
         IMPORTING
              rnd_value = w_tabix.

    READ TABLE t_bankl INDEX w_tabix INTO a_bank.
  ELSE.
    CLEAR a_bank.
  ENDIF.

ENDFORM.

