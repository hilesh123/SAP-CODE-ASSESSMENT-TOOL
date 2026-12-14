REPORT zah_oben_unten.

*---------------------------------------------------------------------*
CLASS lcl_oben DEFINITION.

  PUBLIC SECTION.
    METHODS: oben_meth,
    constructor IMPORTING im_int TYPE i.
  PRIVATE SECTION.
    DATA: oben_attribut.
ENDCLASS.

*---------------------------------------------------------------------*
CLASS lcl_oben IMPLEMENTATION.
  METHOD oben_meth.
    WRITE:
    / 'Hier spricht die Methode von oben.'(sup),
    /  'Mein Attribut hat den Wert'(att), oben_attribut.
  ENDMETHOD.

  METHOD constructor.
  ENDMETHOD.
ENDCLASS.


*---------------------------------------------------------------------*
CLASS lcl_unten DEFINITION INHERITING FROM lcl_oben.
  PUBLIC SECTION.
    METHODS: oben_meth REDEFINITION,
      unten_meth.
ENDCLASS.

*
CLASS lcl_unten IMPLEMENTATION.
  METHOD oben_meth.
    WRITE:
      / 'Hier spricht die Methode, die oben definiert,',
        'aber unten  berschrieben.'.
  ENDMETHOD.

  METHOD unten_meth.
    WRITE:
      / 'Hier spricht die Methode, die nur unten definiert wurde.'(sub).
  ENDMETHOD.
ENDCLASS.

*---------------------------------------------------------------------*
START-OF-SELECTION.
  DATA: ref_oben TYPE REF TO lcl_oben,
    ref_unten TYPE REF TO lcl_unten.

  CREATE OBJECT ref_unten EXPORTING im_int = 7.
  ref_oben = ref_unten. "problemloser Upcast

  CALL METHOD ref_oben->oben_meth.

  ref_unten ?= ref_oben. "problematischer Downcast

  CALL METHOD ref_unten->unten_meth.
