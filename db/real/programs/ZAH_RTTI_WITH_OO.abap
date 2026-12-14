REPORT  ZAH_RTTI_WITH_OO.

CLASS oben DEFINITION.
ENDCLASS.                    "oben DEFINITION

*
CLASS unten1 DEFINITION INHERITING FROM oben.
ENDCLASS.                    "unten1 DEFINITION

*
CLASS unten2 DEFINITION INHERITING FROM oben.
ENDCLASS.                    "unten2 DEFINITION

DATA:
      r_unten1 TYPE REF TO unten1,
      r_unten2 TYPE REF TO unten2,
      r_oben TYPE REF TO oben.


START-OF-SELECTION.
CREATE OBJECT r_unten1.

r_oben = r_unten1.
IF ( cl_abap_classdescr=>get_class_name( p_object = r_unten2 ) =
cl_abap_classdescr=>get_class_name( p_object = r_oben ) ).
  r_unten2 ?= r_oben.
ENDIF.

*Alternative f r Testen auf Typvertr glichkeit:
DATA:  r_descr TYPE REF TO cl_abap_classdescr.
r_descr ?= cl_abap_typedescr=>describe_by_object_ref( r_oben ).
IF r_descr->get_relative_name( ) = 'UNTEN2'.
  r_unten2 ?= r_oben.
ENDIF.
