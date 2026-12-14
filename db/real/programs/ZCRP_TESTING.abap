REPORT ZCRP_TESTING.


**writing the logic of sum of two numbers
*
*parameters : P_int1 type num02,
*             p_int2 type num02.
**Data lv_sum type num03.
***sum of two numbers.
**lv_sum  = p_int1 + P_int2.
*
*data(lv_sum) = P_int1 + P_int2. "inline decaraltions
*write lv_sum.

*parameters p_kunnr type kna1-kunnr. "customer number
**data it_kna1 type table of kna1.
*
*select kunnr,land1,name1,name2 from kna1 into table @data(it_kna1) where kunnr = @p_kunnr.
*read table it_kna1 into data(wa_kna1) index 1 .
*if sy-subrc is initial.
*write : wa_kna1-kunnr,wa_kna1-land1,wa_kna1-name1,wa_kna1-name2.
*
*endif.


*types :ity_structure append inserting modify deleting .
*types: begin of ity_structure, "local structure
*cust_num type kna1-kunnr,
*land1 type kna1-land1,
*end of ity_structure .
*
*data: wa_structure type ity_structure,      "work area
*     it_table type standard table of ity_structure. "internal table

*******logic
*append
*wa_structure-cust_num = '1001'.
*wa_structure-land1   = 'in'.
*
*append wa_structure to it_table.
*clear wa_structure.
*
*wa_structure-cust_num = '1002'.
*wa_structure-land1   = 'us'.
*
*append wa_structure to it_table.
*clear wa_structure.
*
*wa_structure-cust_num = '1003'.
*wa_structure-land1   = 'in'.
*
*append wa_structure to it_table.
*clear wa_structure.
*
*wa_structure-cust_num = '1004'.
*wa_structure-land1   = 'in'.
*
*insert wa_structure into it_table index 2.
*clear wa_structure.
*
**modify
*wa_structure-land1 = 'us'.
*
*modify it_table from wa_structure index 2 transporting land1.
*
*
**delete
*
*delete it_table where land1 = 'in'. "based on condition were deleting and also we can delete index wise also like where index 2 or 3 or 4 or based on .
*
*
*
*
*
*
*
*"dispalying the data .
*
*loop at it_table into wa_structure.
*
*write:/
*wa_structure-cust_num , wa_structure-land1.
*
*endloop.


data lv_input type int2.
**if else condition
*if lv_input gt 15.
*write : 'first if condition ', lv_input.
*
*elseif lv_input ge 15.
*write : 'first elseif conditiion', lv_input.
*
*elseif lv_input = 15.
*write : 'second elseif condition ', lv_input.
*
*elseif lv_input = 13.
*write : 'Third elseif condition',  lv_input.
*
*else.
*write : 'else condition', lv_input.
*
*endif.


*do 10 times. "do enddo statement.
*lv_input = lv_input + 1.
*write:lv_input.
*
*enddo.

*do 12 times .
*check lv_input = 0.
*write : lv_input.
*enddo.
*
*while lv_input lt 15.     'while statement.
*write : lv_input.
*exit.
*endwhile.
*
*


case lv_input .

when 12.
write : lv_input.

when 15.
write : lv_input.

when others.
write : lv_input.

endcase .
