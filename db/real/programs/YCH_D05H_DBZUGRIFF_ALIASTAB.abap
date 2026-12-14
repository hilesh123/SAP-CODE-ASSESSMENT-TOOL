REPORT  ych_d05h_dbzugriff_aliastab.
*       Datenbeschaffung, Aliastabellen
*Datendefinitionen===============================================
*DB-Schnittstelle
TYPES:  BEGIN OF  struk,
        carrid    TYPE s_carr_id,
        connid    TYPE s_conn_id,
        cityfrom  TYPE s_from_cit,
        cityto    TYPE s_to_city,
        airpfrom  TYPE s_fromairp,
        airpto    TYPE s_toairp,
        namefrom  TYPE s_airpname,
        nameto    TYPE s_airpname,
        END OF    struk.
DATA    itab      TYPE TABLE OF struk.
DATA    aber      LIKE LINE OF itab.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
START-OF-SELECTION.
* Eingabe
  FREE itab.
  SELECT spfli~carrid   spfli~connid
         spfli~cityfrom spfli~cityto
         spfli~airpfrom spfli~airpto
         sairport1~name sairport2~name

         FROM spfli
         INNER JOIN sairport AS sairport1
           ON  sairport1~id = spfli~airpfrom
         INNER JOIN sairport AS sairport2
           ON  sairport2~id = spfli~airpto

         INTO (aber-carrid, aber-connid,
               aber-cityfrom, aber-cityto,
               aber-airpfrom, aber-airpto,
               aber-namefrom, aber-nameto).
    APPEND aber TO itab.
  ENDSELECT.


* Verarbeitung
  SORT itab BY carrid connid.

*----------------------------------------------------------------
END-OF-SELECTION.
*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-cityfrom, aber-cityto,
            aber-airpfrom, aber-airpto,
            aber-namefrom, aber-nameto.
  ENDLOOP.
