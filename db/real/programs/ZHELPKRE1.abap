REPORT ZHELPKRE1 .
TABLES: TMC7, TMC7T.


MOVE 'E' TO TMC7T-SPRAS.
MOVE '40' TO TMC7T-MCAPP.
MOVE '4001' TO TMC7T-MCANA.
MOVE 'Strategic' TO TMC7T-MCANATXT.

INSERT TMC7T.

* lete from tmc7 where mcapp = '40' and mcana = '4002'.
* lete from tmc7t where mcapp = '40' and mcana = '4002'.
