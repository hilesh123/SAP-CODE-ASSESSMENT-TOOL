REPORT ZDEMO_PRACTICING_EXAMPLES.


types : BEGIN OF vbak,
        VBELN TYPE  VBELN_VA,
        ERDAT type  ERDAT,
        ERZET type  ERZET,
        ERNAM  type ERNAM,
        ANGDT   type ANGDT_V,
        END OF vbak.

 data : it_vbak type TABLE OF vbak.
 data : wa_vbak type vbak.
*data : v_count TYPE i.
 data : it_vbak_tmp TYPE TABLE OF vbak.



* select SINGLE vbeln erdat erzet ernam angdt FROM vbak INTO wa_vbak WHERE vbeln = vbeln_va.
*
*   IF sy-subrc = 0.
*
*     write : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.
*
*   ENDIF.
*

*   SELECT SINGLE * from vbak into wa_vbak where vbeln = vbeln_va.
*
*     IF sy-subrc = 0.
*
*     write : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.
*
*   ENDIF.
*





*  wa_vbak-VBELN = 'sale'.
*  wa_vbak-ERDAT = '2nd dec'.
*  wa_vbak-ERZET = '13:30'.
*  wa_vbak-ERNAM = 'rajj'.
*  wa_vbak-ANGDT = '??'.
*
*   APPEND wa_vbak to it_vbak_tmp.
*
*   wa_vbak-VBELN = 'sale1'.
*   wa_vbak-ERDAT = '22nd dec'.
*   wa_vbak-ERZET = '14:30'.
*   wa_vbak-ERNAM = 'raj'.
*   wa_vbak-ANGDT = '?'.
*
*
*  APPEND wa_vbak to it_vbak_tmp.

* select fiels and records  from table vbak

SELECT vbeln erdat erzet ernam angdt UP TO 5 rows FROM vbak into TABLE it_vbak.

  IF sy-subrc eq 0.


   LOOP at it_vbak into wa_vbak.

    WRITE : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.

    ENDLOOP.

*count of enteries total in table

*DESCRIBE TABLE it_vbak LINES v_count.
*
*write : / 'no of enteries in it', v_count.

    uline.

** ascending /descending order

SORT it_vbak  ASCENDING by erzet .

IF sy-subrc eq 0.

LOOP AT it_vbak into wa_vbak.

   WRITE : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.

ENDLOOP.



  ENDIF.
  uline.




*  reading a record

*  SORT it_vbak.
*
*  READ TABLE it_vbak into wa_vbak INDEX 3.
*
*    WRITE : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.
*


READ TABLE it_vbak into wa_vbak with key ernam = 'cura' binary search.


 WRITE : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.
 uline.


* ranges

 LOOP AT it_vbak INTO wa_vbak from 1 to 3.


    WRITE : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.


 ENDLOOP.
 uline.

 DELETE it_vbak index 5.

 LOOP AT it_vbak into wa_vbak .

  WRITE : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.

 ENDLOOP.












*APPEND LINES OF It_vbak FROM 3 TO 4 To it_vbak_tmp.
*
*  IF sy-subrc eq 0.
*
*   LOOP at it_vbak_tmp into wa_vbak.
*
*    WRITE : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.
*
*    ENDLOOP.
*
*
*  ENDIF.
*
*  uline.
*
*   wa_vbak-VBELN = 'sale2'.
*   wa_vbak-ERDAT = '22nddec'.
*   wa_vbak-ERZET = '15:30'.
*   wa_vbak-ERNAM = 'raj1'.
*   wa_vbak-ANGDT = '?/'.
*
* insert LINES OF it_vbak FROM 2 TO 3 INTO it_vbak_tmp index 3.
*
*  IF sy-subrc eq 0.
*
*    LOOP at it_vbak_tmp into wa_vbak.
*
*    WRITE : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.
*
*    ENDLOOP.
*
*
*
*    WRITE : / wa_vbak-vbeln ,wa_vbak-erdat,wa_vbak-erzet,wa_vbak-ernam,wa_vbak-angdt.
*
*
*  ENDIF.
*
  ENDIF.
