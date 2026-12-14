
PROGRAM  ZCPMGRMS                      .


*&-----------------------------------------------------------------*
*&                 Form dynamic_keyfigures_S821                *
*&-----------------------------------------------------------------*

* Hinweis: Ersetzen Sie in den entsprechenden Zeilen, in denen S821
* aufgerufen wird, durch Ihre eigene Infostruktur.


FORM DYNAMIC_KEYFIGURES_S821 USING LIST_MERKMAL
                  CHANGING S000 STRUCTURE S821.

S000-ZSUBVLMNG = S000-ZUBBVLMNG  + S000-ZNBBVLMNG.

IF S000-ZSUBVLMNG NE 0 .
S000-ZUBGESPROZ =  100 *  ( S000-ZUBBVLMNG  / S000-ZSUBVLMNG ).
S000-ZNBGESPROZ =  100 *  ( S000-ZNBBVLMNG  / S000-ZSUBVLMNG ).
ELSE.
S000-ZUBGESPROZ =  0.
S000-ZNBGESPROZ =  0.
ENDIF.

ENDFORM.                    "dynmaic keyfigures S821
