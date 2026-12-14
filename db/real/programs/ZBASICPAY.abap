*****           Implementation of object type ZBASICPAY            *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      EMPLOYEENUMBER LIKE PAKEY-PERNR,
      SUBTYPE LIKE PAKEY-SUBTY,
      OBJECTID LIKE PAKEY-OBJPS,
      LOCKINDICATOR LIKE PAKEY-SPRPS,
      VALIDITYEND LIKE PAKEY-ENDDA,
      VALIDITYBEGIN LIKE PAKEY-BEGDA,
      RECORDNUMBER LIKE PAKEY-SEQNR,
  END OF KEY,
      ANNSAL TYPE T5SPP-ANSAL,
      ENAME TYPE WSMAN_PT_BUFFER-NAME,
      EMAILADDRESS TYPE ADR6-SMTP_ADDR.
END_DATA OBJECT. " Do not change.. DATA is generated

GET_PROPERTY ANNSAL CHANGING CONTAINER.
data : p_0008 type table of p0008 with header line,
       begda type PAKEY-BEGDA,
       endda type PAKEY-ENDDA,
       PERNR TYPE PAKEY-PERNR.
MOVE OBJECT-KEY-EMPLOYEENUMBER TO PERNR.
MOVE OBJECT-KEY-VALIDITYEND TO ENDDA.
MOVE OBJECT-KEY-VALIDITYBEGIN TO BEGDA.
CALL FUNCTION 'HR_READ_INFOTYPE'
  EXPORTING
    PERNR                 = pernr
    INFTY                 = '0008'
   BEGDA                 = begda
   ENDDA                 = endda
* IMPORTING
*   SUBRC                 =
  TABLES
    INFTY_TAB             = p_0008
 EXCEPTIONS
   INFTY_NOT_FOUND       = 1
   OTHERS                = 2
          .
IF SY-SUBRC = 0.
READ TABLE P_0008 .
MOVE P_0008-ANSAL TO OBJECT-ANNSAL.
ENDIF.
  SWC_SET_ELEMENT CONTAINER 'AnnSal' OBJECT-ANNSAL.
END_PROPERTY.

GET_PROPERTY ENAME CHANGING CONTAINER.
data : p_0001 type table of p0001 with header line,
       begda type PAKEY-BEGDA,
       endda type PAKEY-ENDDA,
       PERNR TYPE PAKEY-PERNR.
MOVE OBJECT-KEY-EMPLOYEENUMBER TO PERNR.
MOVE OBJECT-KEY-VALIDITYEND TO ENDDA.
MOVE OBJECT-KEY-VALIDITYBEGIN TO BEGDA.
CALL FUNCTION 'HR_READ_INFOTYPE'
  EXPORTING
    PERNR                 = pernr
    INFTY                 = '0001'
   BEGDA                 = begda
   ENDDA                 = endda
* IMPORTING
*   SUBRC                 =
  TABLES
    INFTY_TAB             = p_0001
 EXCEPTIONS
   INFTY_NOT_FOUND       = 1
   OTHERS                = 2
          .
IF SY-SUBRC = 0.
READ TABLE P_0001 .
MOVE P_0001-ENAME TO OBJECT-ENAME.
ENDIF.
  SWC_SET_ELEMENT CONTAINER 'ENAME' OBJECT-ENAME.
END_PROPERTY.

GET_PROPERTY EMAILADDRESS CHANGING CONTAINER.
data : pernr type pernr_d.
DATA : P_0105 TYPE TABLE OF P0105 WITH HEADER LINE.
MOVE OBJECT-KEY-EMPLOYEENUMBER TO PERNR.

  CALL FUNCTION 'HR_READ_INFOTYPE'
    EXPORTING
      PERNR           = PERNR
      INFTY           = '0105'
    TABLES
      INFTY_TAB       = P_0105
    EXCEPTIONS
      INFTY_NOT_FOUND = 1
      OTHERS          = 2.

 READ TABLE P_0105 WITH KEY SUBTY = '0010'.
if sy-subrc eq 0.
  SWC_SET_ELEMENT CONTAINER 'EmailAddress' p_0105-usrid_long.
  endif.
END_PROPERTY.
