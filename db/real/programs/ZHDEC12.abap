REPORT ZHDEC12.
CLASS lcl_abc DEFINITION.
  PUBLIC SECTION.
  DATA x TYPE i.
  CLASS-data y type i.
  ENDCLASS.

  WRITE :/ 'welcome'.

*  WRITE :/ 'static attribute y =',y.


  WRITE :/ 'static attribute y =',lcl_abc=>y.

  lcl_abc=>y = 10.
  WRITE :/ 'static attribute y =',lcl_abc=>y.

  DATA ob type ref to lcl_abc.
  CREATE OBJECT ob.

  WRITE :/ 'instance attribute x =',ob->x.
  WRITE :/ 'static attribute x =',ob->y.

  DATA ob2 TYPE ref to lcl_abc.
  CREATE OBJECT ob2.
   WRITE :/ 'instance attribute ob2 x =',ob2->x.
  WRITE :/ 'static attribute x ob2 =',ob2->y.
