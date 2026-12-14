REPORT ZCLASSICAL_REPORTS
no standard page heading
line-count 49(4) line-size 140.

tables: kna1, vbak.
types: begin of ty_code,
         vbeln type vbak-vbeln,
         erdat type vbak-erdat,
         kunnr type vbak-kunnr,
         posnr type vbap-posnr,
         matnr type vbap-matnr,
         meins type vbap-meins,
         kwmeng type vbap-kwmeng,
         netwr type vbap-netwr,
       end of ty_code.

data: wa_code type ty_code,
      it_code type table of ty_code.

select-options: so_kunnr for kna1-kunnr,
                so_vbeln for vbak-vbeln,
                so_erdat for vbak-erdat.


      initialization.

      concatenate sy-datum+0(4) sy-datum+4(2) '01' into so_erdat-low.
      so_erdat-high = sy-datum.

      append so_erdat.

      at selection-screen on so_kunnr.
        select single * from kna1 where kunnr = so_kunnr.

          if sy-subrc is not initial.
            write:/ 'customer doesnt exists.'.
          endif.

       start-of-selection.
          select vbak~vbeln vbak~erdat  vbak~kunnr
                  vbap~posnr  vbap~matnr  vbap~meins
                  vbap~kwmeng  vbap~netwr

            from vbak
            inner join vbap on vbak~vbeln = vbap~vbeln
            into table it_code
            where  vbak~vbeln in so_vbeln and
                    vbak~erdat in so_erdat and
                    vbak~kunnr in so_kunnr.

            if sy-subrc is not initial.
              write:/ 'no data found for the selection criteria'.
              endif.

              end-of-selection.

   loop at it_code into wa_code.
     write:/ sy-uline(140).


     write:/1 sy-vline, wa_code-vbeln, 14 sy-vline, wa_code-erdat, 26
     sy-vline, wa_code-kunnr, 38 sy-vline, wa_code-posnr, 50
     sy-vline, wa_code-matnr, 80 sy-vline, wa_code-meins, 87
     sy-vline, wa_code-kwmeng, 109 sy-vline, wa_code-netwr, 140 sy-vline.

     write:/ sy-uline(140).
     endloop.

     top-of-page.
     write:/ 'sales details - event demo'.

     write:/ sy-uline(140).
     write:/1 sy-vline,'sales details', 14 sy-vline, 'date', 26
      sy-vline, 'customer', 38 sy-vline, 'item', 50
      sy-vline, 'material', 80 sy-vline, 'uom', 87
      sy-vline, 'quantity', 109 sy-vline, 'prize', 140 sy-vline.

     write:/ sy-uline(140).

     end-of-page.

     skip.
     write:/'page no# ', sy-pagno.
