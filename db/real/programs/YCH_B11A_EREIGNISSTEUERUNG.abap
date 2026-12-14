REPORT  ych_b11a_ereignissteuerung MESSAGE-ID ychmsg.
*       Ereignisteuerung

*ANWENDUNG
*Datendefinitionen===============================================

*Objektdefinition================================================
DATA             einkauf TYPE REF TO ychcl_b11a_einkauf.
DATA             lager   TYPE REF TO ychcl_b11a_lager.
DATA             brot    TYPE REF TO ychcl_b11a_material.
DATA             butter  TYPE REF TO ychcl_b11a_material.
DATA             milch   TYPE REF TO ychcl_b11a_material.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
  CREATE OBJECT einkauf.
  CALL METHOD einkauf->anlegen
    EXPORTING xkostenstelle   = 'Einkauf'.

  CREATE OBJECT lager.
  CALL METHOD lager->anlegen
    EXPORTING xkostenstelle   = 'Lager'.

  CREATE OBJECT brot.
  CALL METHOD brot->anlegen
    EXPORTING xbezeichnung    = 'Brot'
              xanfangsbestand = 100
              xbestellpunkt   = 50.

  CREATE OBJECT butter.
  CALL METHOD butter->anlegen
    EXPORTING xbezeichnung    = 'Butter'
              xanfangsbestand = 200
              xbestellpunkt   = 120.

  CREATE OBJECT milch.
  CALL METHOD milch->anlegen
    EXPORTING xbezeichnung    = 'Milch'
              xanfangsbestand = 150
              xbestellpunkt   = 70.


  CALL METHOD brot->abgang EXPORTING xmenge = 60.
  CALL METHOD butter->abgang EXPORTING xmenge = 100.
  CALL METHOD milch->abgang EXPORTING xmenge = 90.

  CALL METHOD brot->zugang EXPORTING xmenge = 150.
  CALL METHOD butter->zugang EXPORTING xmenge = 360.
  CALL METHOD milch->zugang EXPORTING xmenge = 210.

  CALL METHOD lager->auflisten.
