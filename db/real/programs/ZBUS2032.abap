*****           Implementation of object type ZZBUS2032            *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      SALESDOCUMENT LIKE VBAK-VBELN,
  END OF KEY,
      RESPONSIBLEAGENT TYPE WFSYST-AGENT,
      CUSTOMERDATAAGENT TYPE WFSYST-AGENT,
      _KNVV LIKE KNVV.
END_DATA OBJECT. " Do not change.. DATA is generated


GET_PROPERTY RESPONSIBLEAGENT CHANGING CONTAINER.
* Strategy to get a ResponsibleAgent:
* 1. Select partner 'ZM'/persnr of order header from VBPA. If not found:
* 2. Select partner 'VE'/persnr of order header from VBPA. If not found:
* 3. Select partner 'ZM'/persnr of customer master / KNVP. If not found:
* 4. Use Attribute Order.Creator (user) as ResponsibleAgent

TABLES VBPA.
DATA:
      AGENT                 LIKE SWHACTOR,
      CUSTOMER              TYPE SWC_OBJECT,
      CUSTOMER_NO           LIKE VBAK-KUNNR,
      SALES_ORGANISATION    TYPE SWC_OBJECT,
      SALES_ORGANISATION_NO LIKE VBAK-VKORG,
      DISTRIBUTION_CHANNEL  LIKE VBAK-VTWEG,
      SALES_DIVISION        LIKE VBAK-SPART.
*
* 1. Select partner 'ZM'/pernr of order header from VBPA:
  AGENT-OTYPE = 'P '.    "better use constants org_objtype_pers/RSWUINCL
  SELECT SINGLE PERNR FROM VBPA CLIENT SPECIFIED
        INTO AGENT-OBJID
        WHERE MANDT = SY-MANDT
        AND VBELN = OBJECT-KEY-SALESDOCUMENT
        AND POSNR = '000000'       "pos 00 == order header
        AND PARVW = 'ZM'.          "'ZM': zust.Mitarb/responsible agent
    IF SY-SUBRC NE 0.
*      customer/order has no partner 'ZM': zust.Mitarb/responsible agent
*      then try 'VE': Vertriebsbeauftragter/sales representative
        SELECT SINGLE PERNR FROM VBPA CLIENT SPECIFIED
        INTO AGENT-OBJID
            WHERE MANDT = SY-MANDT
            AND VBELN = OBJECT-KEY-SALESDOCUMENT
            AND POSNR = '000000'               "pos 00 == order header
            AND PARVW = 'VE'.
        IF SY-SUBRC NE 0.
*          no partner ZM,VE in customer order: use customer master
*          get CustomerOrder attributes for accessing table KNVP:
*          customer:
           SWC_GET_PROPERTY SELF     'SoldToParty' CUSTOMER.
           SWC_GET_PROPERTY CUSTOMER 'CustomerNo'  CUSTOMER_NO.
*          sales_organisation:
           SWC_GET_PROPERTY SELF 'SalesOrganization' SALES_ORGANISATION.
           SWC_GET_PROPERTY
           SALES_ORGANISATION 'SalesOrganization' SALES_ORGANISATION_NO.
*          distribution_channel:
           SWC_GET_PROPERTY SELF    'DistributionChannel'
               DISTRIBUTION_CHANNEL.
*          sales_division:
           SWC_GET_PROPERTY SELF     'Division' SALES_DIVISION.

           SELECT SINGLE PERNR FROM KNVP CLIENT SPECIFIED
                   INTO AGENT-OBJID
                   WHERE MANDT = SY-MANDT
                   AND KUNNR = CUSTOMER_NO
                   AND VKORG = SALES_ORGANISATION_NO
                   AND VTWEG = DISTRIBUTION_CHANNEL
                   AND SPART = SALES_DIVISION
                   AND PARVW = 'ZM'     "responsible customer agent
                   AND PARZA = 0.       "hard coded: use first partner
               IF SY-SUBRC NE 0.
*          no partner ZM in knvp/customer master: use order creator/user
                   AGENT-OTYPE = 'US'.   "see constants in RSWUINCL
                   SWC_GET_PROPERTY SELF  'CreatedBy'  AGENT-OBJID.
                   IF SY-SUBRC NE 0. EXIT. ENDIF.
              ENDIF. "no partner ZM in knvp/customer master
          ENDIF.  "no partner 'VE' in customer order
       ENDIF.  "no partner 'ZM' in customer order
*   now move agent to the object attribute and put in into the container
    OBJECT-RESPONSIBLEAGENT = AGENT.
   SWC_SET_ELEMENT CONTAINER 'ResponsibleAgent' OBJECT-RESPONSIBLEAGENT.
END_PROPERTY.

GET_PROPERTY CUSTOMERDATAAGENT CHANGING CONTAINER.
DATA:
      AGENT                 LIKE SWHACTOR,
      CUSTOMER              TYPE SWC_OBJECT,
      CUSTOMER_NO           LIKE VBAK-KUNNR,
      SALES_ORGANISATION    TYPE SWC_OBJECT,
      SALES_ORGANISATION_NO LIKE VBAK-VKORG,
      DISTRIBUTION_CHANNEL  LIKE VBAK-VTWEG,
      SALES_DIVISION        LIKE VBAK-SPART.

* check, if CustomerDataAgent is already available:
*    swc_get_element container     'CustomerDataAgent' agent.
*    check sy-subrc <> 0 and agent-objid is initial.

* get CustomerOrder attributes for accessing database table KNVP:
*   customer:
    SWC_GET_PROPERTY SELF     'SoldToParty' CUSTOMER.
    SWC_GET_PROPERTY CUSTOMER 'CustomerNo'  CUSTOMER_NO.
*   sales_organisation:
    SWC_GET_PROPERTY SELF     'SalesOrganization' SALES_ORGANISATION.
    SWC_GET_PROPERTY
           SALES_ORGANISATION 'SalesOrganization' SALES_ORGANISATION_NO.
*   distribution_channel:
    SWC_GET_PROPERTY SELF    'DistributionChannel' DISTRIBUTION_CHANNEL.
*   sales_division:
    SWC_GET_PROPERTY SELF     'Division' SALES_DIVISION.

    AGENT-OTYPE = 'P '.
    SELECT SINGLE PERNR FROM KNVP CLIENT SPECIFIED
        INTO AGENT-OBJID
        WHERE MANDT = SY-MANDT
        AND KUNNR = CUSTOMER_NO
        AND VKORG = SALES_ORGANISATION_NO
        AND VTWEG = DISTRIBUTION_CHANNEL
        AND SPART = SALES_DIVISION
        AND PARVW = 'Y2'     "partner type "responsible for cust.master
        AND PARZA = 0.       "hard coded: use partner in first line
    IF SY-SUBRC NE 0. EXIT. ENDIF.
*
    OBJECT-CUSTOMERDATAAGENT = AGENT.
    SWC_SET_ELEMENT
        CONTAINER 'CustomerDataAgent' OBJECT-CUSTOMERDATAAGENT.
END_PROPERTY.

TABLES KNVV.
*
GET_TABLE_PROPERTY KNVV.
DATA SUBRC LIKE SY-SUBRC.
* Fill TABLES KNVV to enable Object Manager Access to Table Properties
  PERFORM SELECT_TABLE_KNVV USING SUBRC.
  IF SUBRC NE 0.
    EXIT_OBJECT_NOT_FOUND.
  ENDIF.
END_PROPERTY.
*
* Use Form also for other(virtual) Properties to fill TABLES KNVV
FORM SELECT_TABLE_KNVV USING SUBRC LIKE SY-SUBRC.
DATA:
      CUSTOMER              TYPE SWC_OBJECT,
      CUSTOMER_NO           LIKE VBAK-KUNNR,
      SALES_ORGANISATION    TYPE SWC_OBJECT,
      SALES_ORGANISATION_NO LIKE VBAK-VKORG,
      DISTRIBUTION_CHANNEL  LIKE VBAK-VTWEG,
      SALES_DIVISION        LIKE VBAK-SPART.
* Note: We select customer group etc from table KNVV, since 1st order
* from customer has no customer group (because customer master is
* copied from template customer 100027)
* later optimization: first check if customer group in VBAK is not 00
* and not 99 (customer master just created and not completed ==> order
* has default (=wrong) customer gruoup inherited from customer master
* ==> read customer master and ignore order.CustomerGroup)

* get CustomerOrder attributes for accessing database table KNVP:
*   customer:
    SWC_GET_PROPERTY SELF     'SoldToParty' CUSTOMER.
    SWC_GET_PROPERTY CUSTOMER 'CustomerNo'  CUSTOMER_NO.
*   sales_organisation:
    SWC_GET_PROPERTY SELF     'SalesOrganization' SALES_ORGANISATION.
    SWC_GET_PROPERTY
           SALES_ORGANISATION 'SalesOrganization' SALES_ORGANISATION_NO.
*   distribution_channel:
    SWC_GET_PROPERTY SELF    'DistributionChannel' DISTRIBUTION_CHANNEL.
*   sales_division:
    SWC_GET_PROPERTY SELF     'Division' SALES_DIVISION.
* Select single * from KNVV, if OBJECT-_KNVV is initial
* HW: read from database every time, since attribute is not refreshed!
* cf. loop in workflow 96000006 over Bus2032.customerGroup
*  if object-_knvv-mandt is initial
*  and object-_knvv-kunnr is initial
*  and object-_knvv-vkorg is initial
*  and object-_knvv-vtweg is initial
*  and object-_knvv-spart is initial.
    SELECT SINGLE * FROM KNVV CLIENT SPECIFIED
        WHERE MANDT = SY-MANDT
        AND KUNNR = CUSTOMER_NO
        AND VKORG = SALES_ORGANISATION_NO
        AND VTWEG = DISTRIBUTION_CHANNEL
        AND SPART = SALES_DIVISION.
    SUBRC = SY-SUBRC.
    IF SUBRC NE 0. EXIT. ENDIF.
    OBJECT-_KNVV = KNVV.
*  else.
*    subrc = 0.
*    knvv = object-_knvv.
*  endif.
ENDFORM.

BEGIN_METHOD Z20_EDIT CHANGING CONTAINER.
  SET PARAMETER ID 'AUN' FIELD OBJECT-KEY-SALESDOCUMENT.
  CALL TRANSACTION 'VA02' AND SKIP FIRST SCREEN.
END_METHOD.

BEGIN_METHOD DEA_CALL_TRANS_CV04N CHANGING CONTAINER.


  SET PARAMETER ID 'CV2' FIELD 'ZPD'.
  CALL TRANSACTION 'CV04N' AND SKIP FIRST SCREEN.
END_METHOD.

BEGIN_METHOD CREATE_SO_REF_QUO CHANGING CONTAINER.
DATA:
      IV_VBELN TYPE VBAK-VBELN,
      EV_SO TYPE VBAK-Vgbel.
  SWC_GET_ELEMENT CONTAINER 'IV_VBELN' IV_VBELN.

select single  vgbel from vbak into ev_so where vbeln =  iv_vbeln.
*CALL FUNCTION 'ZCREATE_SO_REF_QUOTATION'
* EXPORTING
*   IV_VBELN       = IV_VBELN
* IMPORTING
*   EV_SO          = EV_SO
*          .

SWC_SET_ELEMENT CONTAINER 'EV_SO' EV_SO.


END_METHOD.
