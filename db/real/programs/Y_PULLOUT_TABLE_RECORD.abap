REPORT Y_PULLOUT_TABLE_RECORD.

data: it_prod type table of YPRODUCT_TABLE,
      wa_prod type YPRODUCT_TABLE.

select *
from YPRODUCT_TABLE
into table it_prod
  ORDER BY Y_PRODUCT_NUM ASCENDING.

if sy-subrc = 0.

  loop at it_prod into wa_prod.

    write:/'product number :',wa_prod-Y_PRODUCT_NUM,
          'product name:',wa_prod-Y_PRODUCT_NAME,
          'product type:',wa_prod-Y_PRODUCT_TYPE,
          'product prise:',wa_prod-Y_PRODUCT_PRISE,
          'product quantity:',wa_prod-Y_PRODUCT_QUANTITY,
          'product company:', wa_prod-Y_PRODUCT_COMPANY.
    endloop.

    else.
      write: 'no deatils found'.
      endif.
