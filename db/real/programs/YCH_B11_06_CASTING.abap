REPORT  ych_b11_06_casting.
*       Feldsymbole mit Casting
*================================================================
DATA          datum  TYPE d.

TYPES:        BEGIN OF struk1,
                jahr(4)     TYPE n,
                monat(2)    TYPE n,
                tag(2)      TYPE n,
              END OF struk1.

TYPES:        BEGIN OF struk2,
                jhundert(2) TYPE n,
                jahr(2)     TYPE n,
                monat(2)    TYPE n,
                tag(2)      TYPE n,
              END OF struk2.

FIELD-SYMBOLS <fs1>   TYPE struk1.
FIELD-SYMBOLS <fs2>   TYPE struk2.


*================================================================
BREAK-POINT.

datum = sy-datum.

ASSIGN datum TO <fs1> CASTING.
WRITE:/ <fs1>-tag, <fs1>-monat, <fs1>-jahr.

ASSIGN datum TO <fs2> CASTING.
WRITE:/ <fs2>-tag, <fs2>-monat, <fs2>-jahr.
