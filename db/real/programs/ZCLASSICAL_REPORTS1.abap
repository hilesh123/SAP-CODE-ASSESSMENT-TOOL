REPORT ZCLASSICAL_REPORTS1 no standard page heading
line-count  49(4) line-size 140.

tables: mara,marc.
types: begin of ty_code,
     matnr type mara-matnr,
     mandt type mara-mandt,
     matkl type mara-matkl,
     pstat type marc-pstat,
     werks type marc-werks,
     mtart type mara-mtart,
  end of ty_code.

  data: it_code type table of ty_code,
        wa_code type ty_code.

  select-options: p_matnr for mara-matnr,
                  p_werks for marc-werks,
                  p_mtart for mara-mtart.

     initialization.
                  p_mtart = 'fert'.

     at selection-screen on p_werks.
       select single * from marc where werks = p_werks-low.

     if sy-subrc is initial.
       write:/ 'plant details not found'.
      endif.

       start-of-selection.
       select mara~matnr mara~mandt mara~matkl
              marc~pstat marc~werks mara~mtart

              from mara inner join marc on mara~matnr = marc~matnr
            into table it_code
                  where mara~matnr in p_matnr and
                        marc~werks in p_werks and
                        mara~mtart in p_mtart.
              if sy-subrc is not initial.
                write:/ 'data not found.'.
               endif.
         end-of-selection.

         loop at it_code into wa_code.
           write:/ sy-uline(140).

             write:/1 sy-vline, wa_code-matnr, 23 sy-vline, wa_code-mandt, 46
             sy-vline, wa_code-matkl, 69 sy-vline, wa_code-pstat, 92 sy-vline,
             wa_code-werks, 115 sy-vline, wa_code-mtart, 140 sy-vline.

          write:/ sy-uline(140).
        endloop.

        top-of-page.
        write:/ 'material details - demo'.
        write:/ sy-uline(140).
        write:/1 sy-vline,'material number', 23 sy-vline, 'client', 46 sy-vline,
               'material group', 69 sy-vline, 'maintainance status', 92 sy-vline,
               'plants', 115 sy-vline, 'material type', 140 sy-vline.

        write:/ sy-uline.

        end-of-page.
        skip.

        write:/ 'pageno#', sy-pagno.
