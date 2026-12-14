REPORT zasterisk.

DATA  wa_scarr TYPE scarr.

PARAMETER  carrier TYPE scarr-carrid.


TRANSLATE carrier USING '*% %'.


SELECT carrid carrname
       FROM scarr
       INTO corresponding fields of wa_scarr
       WHERE carrid LIKE carrier.

  WRITE: / wa_scarr-carrid, wa_scarr-carrname.

ENDSELECT.
