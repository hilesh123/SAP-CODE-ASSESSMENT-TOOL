REPORT Y_PULLOUT_SELECTED_FIELD.


parameters: p_id type YPRODUCT_TABLE-Y_PRODUCT_NUM.

data: wa_prod type YPRODUCT_TABLE.

select single *
  from YPRODUCT_TABLE
  into wa_prod
  where Y_PRODUCT_NUM = p_id.

  if sy-subrc = 0.
    write:/'id:',wa_prod-Y_PRODUCT_NUM.
    write:/'name:',wa_prod-Y_PRODUCT_NAME.
    write:/'type :',wa_prod-Y_PRODUCT_TYPE.
    write:/'prise :',wa_prod-Y_PRODUCT_PRISE.
    write:/'avalable:',wa_prod-Y_PRODUCT_QUANTITY.
    write:/'company :',wa_prod-Y_PRODUCT_COMPANY.


        else.
          write:'product not found'.
       ENDIF.
