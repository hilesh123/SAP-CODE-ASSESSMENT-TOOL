REPORT ZFEBKAM0 MESSAGE-ID FB.
*-----------------------------------------------------------------------
*        Electronic Banking
*        Erzeugen von Testdaten f r elektronischen Kontoauszug
*-----------------------------------------------------------------------
*        Version von Hans-Bernd Meier: Testdaten f r FI110
*-----------------------------------------------------------------------
INCLUDE ZFEBKATI .

PARAMETERS: UMSFILE(40)  TYPE C
               DEFAULT '/tmp/umsatzm.txt' LOWER CASE
                         OBLIGATORY,
            AZFILE(40)   TYPE C
               DEFAULT '/tmp/auszugm.txt' LOWER CASE
                         OBLIGATORY,
            AZNUM(4)     TYPE C DEFAULT '1',
            AZNUM2(4)    TYPE C DEFAULT '40',
            DATUM(8)     TYPE C DEFAULT '09.07.96'.


*eject
************************************************************************
*        Hauptablauf  Anfang
************************************************************************

*       Auszugdatei erstellen
OPEN DATASET AZFILE FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.



*
*        Auszugss tze erzeugen
*

* Postgirokonto
  AUSZUG-BANK    = '26550001'.
  AUSZUG-KTONR   = '91005181'.
  AUSZUG-AZNUM   = AZNUM.
  AUSZUG-AZDAT   = DATUM.
  AUSZUG-INHAB   = 'Heinz-Oskar M ller-L denscheid'.
  AUSZUG-WAERS   = 'DEM'.
  AUSZUG-SUMSO   = '7000,00'.
  AUSZUG-SUMHA   = '600,00'.
  AUSZUG-SSALD   = '0,00'.
  AUSZUG-ESALD   = '6400,00'.

  APPEND AUSZUG.
  AUSZUG = IAUSZUG.

* Deutsche Bank
  AUSZUG-BANK    = '26550001'.
  AUSZUG-KTONR   = '91005181'.
  AUSZUG-AZNUM   = AZNUM + 1.
  AUSZUG-AZDAT   = DATUM.
  AUSZUG-INHAB   = 'Heinz-Oskar M ller-L denscheid'.
  AUSZUG-WAERS   = 'DEM'.
  AUSZUG-SUMSO   = '23451,00'.
  AUSZUG-SUMHA   = '33222,00'.
  AUSZUG-SSALD   = '107700,00'.
  AUSZUG-ESALD   = '-3238000,00'.

* APPEND AUSZUG.

  LOOP AT AUSZUG.
    TRANSFER AUSZUG TO AZFILE.
  ENDLOOP.

*       Auszugsdatei schlie en
  CLOSE DATASET AZFILE.

***********************************************************************
*       Umsatzdatei erstellen
  OPEN DATASET UMSFILE FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.

*        Umsatzs tze erzeugen

* Scheckeinreichung/Scheckgutschrift
  UMSATZ = IUMSATZ.

  UMSATZ-BANK    = '26550001'.
  UMSATZ-KTONR   = '91005181'.
  UMSATZ-AZNUM   = AZNUM.
  UMSATZ-VALUT   = DATUM.
  UMSATZ-BUDAT   = DATUM.

  UMSATZ-TSCHL   = '   '.
  UMSATZ-GCODE   = '070'.
  UMSATZ-WRBTR   = '6000,00'.

  UMSATZ-VWZ01   = 'Scheckeinreichung   '.


  APPEND UMSATZ.

* Debitoren-Gutschrift
  UMSATZ = IUMSATZ.

  UMSATZ-BANK    = '26550001'.
  UMSATZ-KTONR   = '91005181'.
  UMSATZ-AZNUM   = AZNUM.
  UMSATZ-VALUT   = DATUM.
  UMSATZ-BUDAT   = DATUM.

  UMSATZ-TSCHL   = '   '.
  UMSATZ-GCODE   = '051'.
  UMSATZ-WRBTR   = '970,00'.
  UMSATZ-VWZ01   = 'Rechnungnr 1800000044'.
  UMSATZ-VWZ02   = 'RechnDatum 01.07.96  '.

  APPEND UMSATZ.


* Scheckr cklauf Ausgangsscheck
  UMSATZ = IUMSATZ.

  UMSATZ-BANK    = '26550001'.
  UMSATZ-KTONR   = '91005181'.
  UMSATZ-AZNUM   = AZNUM.
  UMSATZ-VALUT   = DATUM.
  UMSATZ-BUDAT   = DATUM.

  UMSATZ-TSCHL   = '   '.
  UMSATZ-GCODE   = '001'.
  UMSATZ-WRBTR   = '-600,00'.

  UMSATZ-VWZ01   = 'Scheck 1500000001         '.

  APPEND UMSATZ.


  LOOP AT UMSATZ.
    TRANSFER UMSATZ TO UMSFILE.
  ENDLOOP.

*       lie en
  CLOSE DATASET UMSFILE.

***********************************************************************
***********************************************************************
***********************************************************************
FORM REFERENZ_SAETZE.

* Ausgangs berweisung
  UMSATZ-BANK    = '66010075'.
  UMSATZ-KTONR   = '179097-756'.
  UMSATZ-AZNUM   = AZNUM.
  UMSATZ-VALUT   = DATUM.
  UMSATZ-BUDAT   = DATUM.

  UMSATZ-TSCHL   = '   '.
  UMSATZ-GCODE   = '020'.
  UMSATZ-WRBTR   = '1111,00-'.

  UMSATZ-VWZ01   = '                          '.
  UMSATZ-VWZ02   = '                          '.
  UMSATZ-VWZ03   = '                          '.
  UMSATZ-VWZ04   = '                          '.
  UMSATZ-VWZ05   = '                          '.
  UMSATZ-VWZ06   = '                          '.
  UMSATZ-VWZ07   = '                          '.
  UMSATZ-VWZ08   = '                          '.
  UMSATZ-VWZ09   = '                          '.
  UMSATZ-VWZ10   = '                          '.
  UMSATZ-VWZ11   = '                          '.
  UMSATZ-VWZ12   = '                          '.
  UMSATZ-VWZ13   = '                          '.
  UMSATZ-VWZ14   = '                          '.

* UMSATZ-SCHNR   = '                '.

  APPEND UMSATZ.

* Lastschrift
  UMSATZ-BANK    = '66010075'.
  UMSATZ-KTONR   = '179097-756'.
  UMSATZ-AZNUM   = AZNUM.
  UMSATZ-VALUT   = DATUM.
  UMSATZ-BUDAT   = DATUM.

  UMSATZ-TSCHL   = '   '.
  UMSATZ-GCODE   = '004'.
  UMSATZ-WRBTR   = '-999,00'.

  UMSATZ-VWZ01   = 'Beleg 15000002851llhung   '.
  UMSATZ-VWZ02   = '0001 W hrung DM Zah       '.
  UMSATZ-VWZ03   = '00001    1____            '.
  UMSATZ-VWZ04   = '                          '.
  UMSATZ-VWZ05   = '                          '.
  UMSATZ-VWZ06   = '                          '.
  UMSATZ-VWZ07   = '                          '.
  UMSATZ-VWZ08   = '                          '.
  UMSATZ-VWZ09   = '                          '.
  UMSATZ-VWZ10   = '                          '.
  UMSATZ-VWZ11   = '                          '.
  UMSATZ-VWZ12   = '                          '.
  UMSATZ-VWZ13   = '                          '.
  UMSATZ-VWZ14   = '                          '.

* UMSATZ-SCHNR   = '                '.

  APPEND UMSATZ.
* Scheckr cklauf
  UMSATZ-BANK    = '66010075'.
  UMSATZ-KTONR   = '179097-756'.
  UMSATZ-AZNUM   = AZNUM.
  UMSATZ-VALUT   = DATUM.
  UMSATZ-BUDAT   = DATUM.

  UMSATZ-TSCHL   = '   '.
  UMSATZ-GCODE   = '001'.
  UMSATZ-WRBTR   = '-123,00'.

  UMSATZ-VWZ01   = 'Beleg 1500000282lllhung   '.
  UMSATZ-VWZ02   = '0001 W hrung DM Zah       '.
  UMSATZ-VWZ04   = '                          '.
  UMSATZ-VWZ05   = '                          '.
  UMSATZ-VWZ06   = '                          '.
  UMSATZ-VWZ07   = '                          '.
  UMSATZ-VWZ08   = '                          '.
  UMSATZ-VWZ09   = '                          '.
  UMSATZ-VWZ10   = '                          '.
  UMSATZ-VWZ11   = '                          '.
  UMSATZ-VWZ12   = '                          '.
  UMSATZ-VWZ13   = '                          '.
  UMSATZ-VWZ14   = '                          '.

  APPEND UMSATZ.

ENDFORM.
