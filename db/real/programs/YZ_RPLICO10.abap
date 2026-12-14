*&---------------------------------------------------------------------*
*& Report  YZ_RPLICO10                                                 *
*&                                                                     *
*&---------------------------------------------------------------------*
*& Anpassungen
*&---------------------------------------------------------------------*
*& 01 XYA   17.09.1998    nderungen f r Vorf hrung HR-Vertrieb
*&                       MS Excel + MS Word - Aufruf  ber OLE - Treiber
*& 02 ...
*&---------------------------------------------------------------------*

* ==================================================================== *
*  MS Excel + MS Word - Aufruf  ber OLE - Treiber                      *
* ==================================================================== *
* 46C
* AHRK054349 09.08.1999 Korrektur des Anzeigen von Fotos
* 4.5a
* PH4K007936 23.06.1998 texts calls revised
* R45K000876 30.07.1998 deletes the data of the previous pernr
*                       for all infotypes
* 4.0 Komplett  berarbeitet nicht zeilenweise notiert
*                                                                      *
*&---------------------------------------------------------------------*

REPORT yz_rplico10 MESSAGE-ID rp.

TABLES: pernr, prelq, sscrfields.                           "#EC *

TABLES: prelp.                                              "#EC *

* All standard Infotypes

INFOTYPES: 0000 MODE n,                 "Events
           0001 MODE n,                 "Organizational Assignment
           0002 MODE n,                 "Personal Data
           0003 MODE n,                 "Payroll Status
           0004 MODE n,                 "Challenge
           0005 MODE n,                 "Leave Entitlement
           0006 MODE n,                 "Addresses
           0007 MODE n,                 "Planned Working Time
           0008 MODE n,                 "Basic Pay
           0009 MODE n,                 "Bank Details
           0010 MODE n,                 "Capital Formation
           0011 MODE n,                 "Ext. Bank Transfers
           0012 MODE n,                 "Fiscal Data  D
           0013 MODE n,                 "Social Insurance  D
           0014 MODE n,                 "Recur. Payments/Deds.
           0015 MODE n,                 "Additional Payments
           0016 MODE n,                 "Contract Elements
           0017 MODE n,                 "Travel Privileges
           0019 MODE n,                 "Monitoring of Dates
           0020 MODE n,                 "DUEVO
           0021 MODE n,                 "Family/Related Person
           0022 MODE n,                 "Education
           0023 MODE n,                 "Other/Previous ERs
           0024 MODE n,                 "Qualifications
           0025 MODE n,                 "Appraisals
           0026 MODE n,                 "Company Insurance
           0027 MODE n,                 "Cost Distribution
           0028 MODE n,                 "Int. Medical Service
           0029 MODE n,                 "Workers' Compensation
           0030 MODE n,                 "Powers of Attorney
           0031 MODE n,                 "Reference Pers. Nos.
           0032 MODE n,                 "Internal Control
           0033 MODE n,                 "Statistics
           0034 MODE n,                 "Corporate Function
           0035 MODE n,                 "Company Instructions
           0036 MODE n,                 "Social Insurance  CH
           0037 MODE n,                 "Insurance
           0038 MODE n,                 "Fiscal Data  CH
           0039 MODE n,                 "Add. Org. Assign.  CH
           0040 MODE n,                 "Objects on Loan
           0041 MODE n,                 "Date Specifications
           0042 MODE n,                 "Fiscal Data  A
           0043 MODE n,                 "Family Allowance  A
           0044 MODE n,                 "Social Insurance  A
           0045 MODE n,                 "Company Loans
           0046 MODE n,                 "Company Pension Fund
           0048 MODE n,                 "Residence Status
           0049 MODE n,                 "Red. Hrs/Bad Weather
           0050 MODE n,                 "Time Recording Info.
           0051 MODE n,                 "ASB/SPI Data
           0052 MODE n,                 "Wage Maintenance
           0053 MODE n,                 "Company Pension
           0054 MODE n,                 "Works Councils
           0055 MODE n,                 "Previous Employer  A
           0056 MODE n,                 "Sickness Certs.  A
           0057 MODE n,                 "Membership Fees
           0058 MODE n,                 "Commuter Lump Sum  A
           0059 MODE n,                 "Social Insurance  NL
           0060 MODE n,                 "Fiscal Data  NL
           0061 MODE n,                 "Social Insurance  E
           0062 MODE n,                 "Fiscal Data  E
           0063 MODE n,                 "Social Ins. Funds  NL
           0064 MODE n,                 "Social Insurance  F
           0065 MODE n,                 "Tax Data  GB
           0066 MODE n,                 "Garnishment Order CA
           0067 MODE n,                 "Garnishment Debt CA
           0068 MODE n,                 "Garnishment Adjustment CA
           0069 MODE n,                 "National Ins.  GB
           0070 MODE n,                 "Court Orders  GB
           0071 MODE n,                 "Pension Funds  GB
           0072 MODE n,                 "Fiscal Data  DK
           0073 MODE n,                 "Private Pension  DK
           0074 MODE n,                 "Vacation/sh  DK
           0075 MODE n,                 "ATP Pension  DK
           0076 MODE n,                 "Worker's Comp.  NA
           0077 MODE n,                 "Additional Pers. Data
           0078 MODE n,                 "Loan Payments
           0079 MODE n,                 "SI Additional Ins.  D
           0080 MODE n,                 "Maternity Protection
           0081 MODE n,                 "Military Service
           0082 MODE n,                 "Additional Abs. Data
           0083 MODE n,                 "Leave Compensation
           0084 MODE n,                 "SSP Control  GB
           0085 MODE n,                  "SSP SSP(1)L Form Data GB
           0086 MODE n,                  "SSP/SMP Exclusions GB
           0088 MODE n,                  "SMP Record GB
           0090 MODE n,                  "Zusatzeinkommen E
           0092 MODE n,                  "Dienstalter E
           0093 MODE n,                  "Vorarbeitgeber D
           0094 MODE n,                  "Aufenthaltsstatus NA
           0098 MODE n,                  "Gewinnbeteiligung FR
           0100 MODE n,                  "Sozialvers. B
           0101 MODE n,                  "Steuerdaten B
           0102 MODE n,                  "Grievances NA
           0103 MODE n,                  "Schuldverschrei.Kauf
           0104 MODE n,                  "Schuldverschreib.Art
           0105 MODE n,                  "Kommunikation
           0106 MODE n,                  "Familie/Bezugspers B
           0107 MODE n,                  "Arbeitszeit        B
           0108 MODE n,                  "Daten zur Person   B
           0109 MODE n,                  "Vertragsbest.teile B
           0110 MODE n,                  "Pensionen NL
           0111 MODE n,                  "Pf.D Pf ndung/Abtret
           0112 MODE n,                  "Pf.D Forderung
           0113 MODE n,                  "Pf.D Zinsangaben
           0114 MODE n,                  "Pf.D Pf nd. Betrag
           0115 MODE n,                  "Pf.D Lohnanteile
           0116 MODE n,                  "Pf.D  berweisung
           0117 MODE n,                  "Pf. Ausgleich D
           0118 MODE n,                  "Kindergeldberechtigung OeD D
           0119 MODE n,                  "Festsetzung Kindergeld OeD D
           0120 MODE n,                  "Beweg berufl Vors CH
           0121 MODE n,                  "RefPernr Priorit t
           0122 MODE n,                  "KG-Zuschlag
           0125 MODE n,                  "Pf ndung Belgien
           0126 MODE n,                  "Zusatzversorgung D
           0127 MODE n,                  "Pendlerverkehr (NL)
           0128 MODE n,                  "Mitteilungen
           0130 MODE n,                  "Pr fverfahren
           0131 MODE n,                  "Pf.A Pf ndung/Abtret
           0132 MODE n,                  "Pf.A Forderung
           0133 MODE n,                  "Pf.A Zinsangaben
           0134 MODE n,                  "Pf.A Pf ndb. Betrag
           0135 MODE n,                  "Pf.A Sonderbedingung
           0136 MODE n,                  "Pf.A  berweisung
           0137 MODE n,                  "Pf. Ausgleich A
           0138 MODE n,                  "Familie/Bezugsp. B
           0139 MODE n,                  "Bewerbernr des MA
           0140 MODE n,                  "SI Basic Data     JP
           0141 MODE n,                  "SI Premium Data   JP
           0142 MODE n,                  "Residence tax     JP
           0143 MODE n,                  "Life ins. deduc.  JP
           0144 MODE n,                  "Propertyaccum.sav.JP
           0145 MODE n,                  "Personnel Tax Sta. JP
           0146 MODE n,                  "Y.E.A. data       JP
           0147 MODE n,                  "Pers. Appraisals  JP
           0148 MODE n,                  "Family            JP
           0149 MODE n,                  "Taxes (SA)
           0150 MODE n,                  "Social Insurance(SA)
           0151 MODE n,                  "External Insur.(SA)
           0161 MODE n,                  "IRS Limits USA
           0162 MODE n,                  "Ins. Y.E.T.A.data JP
           0165 MODE n,                  "Ins. Y.E.T.A.data JP
           0167 MODE n,                  "Gesundheitspl ne
           0168 MODE n,                  "Versicherungspl ne
           0169 MODE n,                  "Verm gensbildung
           0170 MODE n,                  "Vorsorgepl ne
           0171 MODE n,                  "AG Leistungsdaten
           0172 MODE n,                  "Forderungen Vorsorgepl ne
           0177 MODE n,                  "WBEAA (NL)
           0179 MODE n,                  "Tax Singapore
           0181 MODE n,                  "Addtional funds SG
           0182 MODE n,                  "Alternat. Names Asia
           0183 MODE n,                  "Awards
           0184 MODE n,                  "Resume Texte
           0185 MODE n,                  "ID Data Asia
           0186 MODE n,                  "CPF
           0188 MODE n,                  "WBEAA (NL)
           0189 MODE n,                  "Bauwirtschaft Sozialkas.
           0190 MODE n,                  "Bauwirtschaft Vorarbeitgeber
           0191 MODE n,                  "Bauwirtschaft Aufwendungen
           0192 MODE n,                  "Bauwirtschaft Zuordnung
           0194 MODE n,                  "Garnishment Document
           0195 MODE n,                  "Garnishment Order
           0196 MODE n,                  "Spez. Regelungen  NL
           0197 MODE n,                  "Spez. Regelungen  NL
           0198 MODE n,                  "Spez. Regelungen  NL
           0199 MODE n,                  "Addl. Tax Deduction
           0207 MODE n,                  "Residence Tax Area
           0208 MODE n,                  "Work Tax Area
           0209 MODE n,                  "Unemployment State
           0210 MODE n,                  "Withh. Info. W4/W5 US
           0211 MODE n,                  "Cobra
           0212 MODE n,                  "Cobra Health Plans
           0213 MODE n,                  "Additional Family Info
           0215 MODE n,                  "CP: Transaction Data
           0216 MODE n,                  "Garnish. Adjustment
           0217 MODE n,                  "Code Insee  F
           0218 MODE n,                  "Pensioner Fund No.  F
           0219 MODE n,                  "Ext. Organizations
           0220 MODE n,                  "Superannuation Aust.
           0221 MODE n,                  "Manual Check
           0222 MODE n,                  "Company Cars      GB
           0224 MODE n,                  "Canadian Taxation
           0225 MODE n,                  "Comp. Car Unavail. GB
           0227 MODE n,                  "TFN Australia
           0230 MODE n,                  "Supp. To p0008  PSG
           0231 MODE n,                  "Supp. To p0001  PSG
           0232 MODE n,                  "Child Allowance  D
           0233 MODE n,                  "Social Economic Bal.
           0234 MODE n,                  "Add. Withh. Info.  US
           0235 MODE n,                  "Other Taxes  US
           0236 MODE n,                  "Credit Plans
           0237 MODE n,                  "Supp. To p0052  PSG
           0241 MODE n,                  "Tax Data Indonesia
           0242 MODE n,                  "Jamsostek Insurance Indonesia
           0261 MODE n,                  "Loading Leave Aust.
           0264 MODE n,                  "Family  NL
           0265 MODE n,                  "Special Regulations
           0266 MODE n,                  "Supp. to P0027  PSG
           0267 MODE n,                  "One Time Pay. Off-Cy.
           0268 MODE n,                  "Company Loans     JP
           0269 MODE n,                  "ADP File Number
           0270 MODE n,                  "COBRA Payments
           0272 MODE n,                  "Garnishment (F)
           0273 MODE n,                  "Taxes - SE
           0274 MODE n,                  "Insurances - SE
           0275 MODE n,                  "Garnishments - SE
           0276 MODE n,                  "OPIS - SE
           0277 MODE n,                  "Exceptions - SE
           0278 MODE n,                  "Exceptions - SE
           0279 MODE n,                  "Exceptions - SE
           0280 MODE n,                  "Exceptions - SE
           0281 MODE n,                  "Exceptions - SE
           0283 MODE n,                  "Archived Objects
           0288 MODE n,                  "Family CH
           0303 MODE n,                  "Premium Reduction  NL
           0304 MODE n,                  "Addl. Basic Pay
           0309 MODE n,                  "IRD Nbr New Zealand
           0310 MODE n,                  "Superannuation NZ
           0311 MODE n,                  "Leave Balance Adj
           0312 MODE n,                  "Leave History Adj
           0313 MODE n,                  "Tax New Zealand
           0315 MODE n,                  "CATS: Sender Information
           0317 MODE n,                  "Spec. Provisions NL
           0318 MODE n,                  "Family view Indonesia
           0319 MODE n,                  "Private Insurances Indonesia
           0352 MODE n,                  "Additional family information
           0353 MODE n,                  "Income Tax Taiwan
           0354 MODE n,                  "Labor Insurance TW
           0355 MODE n,                  "Health insurance TW
           0356 MODE n,                  "Empl. Stab. Fund /TW
           0357 MODE n,                  "Saving plan TW
           0358 MODE n,                  "EE welfare fund TW
           0367 MODE n,                  "Membership view Indonesia
           0369 MODE n,                  "Datos IMSS
           0370 MODE n,                  "Cr dito INFONAVIT
           0371 MODE n,                  "Previous Jobs Wages
           0373 MODE n,                  "Loan repay plan JP
           0375 MODE n,                  "HCE information
           0376 MODE n,                  "Medical Data
           0377 MODE n,                  "Miscellaneous Plans
           0378 MODE n,                  "Benefits events
           0380 MODE n,                  "Compensation history
           0381 MODE n,                  "Comp. Eligibility
           0388 MODE n,                  "Union due Ded.  JP
           0402 MODE n,                  "Payroll results
           0403 MODE n,                  "Payroll results
           0404 MODE n,                  "Union due Ded.  JP
           2001 MODE n,                  "Absences
           2002 MODE n,                  "Attendances
           2003 MODE n,                  "Substitutions
           2004 MODE n,                  "Availability
           2005 MODE n,                  "Overtime
           2006 MODE n,                  "Absence Quotas
           2007 MODE n,                  "Attendance Quotas
           2010 MODE n,                  "EE Remuneration Info
           2011 MODE n,                  "Time Events
           2012 MODE n,                  "Balance Revisions
           2050 MODE n,                  "Annual Calendar
           2051 MODE n,                  "Monthly Calendar
           2052 MODE n.                  "Weekly Calendar


CONSTANTS:  felder TYPE i VALUE 20.     "Maximal 20 Felder ausw hlbar

DATA: pnnnn LIKE prelp OCCURS 0 WITH HEADER LINE.

* Die aufgef hrten Felder werden aus der Infotypauswahl gel scht.
DATA: excl_ps0000(220) VALUE 'MASSN/MASSG/STAT1/STAT3'.
DATA: excl_ps0001(220) VALUE 'JUPER/SNAME/OTYPE'.
DATA: excl_ps0002(220).

DATA: excl_ps0006(220).

DATA: excl_ps0007(220).


* Breite Datentabelle f r das TableControl
DATA: data_tab LIKE hrdatatab OCCURS 20 WITH HEADER LINE.

* Reihenfolge der Texte festlegen und Langtexte
DATA: BEGIN OF titel OCCURS 20,
        stelle TYPE i,
        feldname LIKE dynpread-fieldname,
        langtext LIKE hrdatatab-langtext1,
        tabname   LIKE dntab-tabname,
        field     LIKE dntab-fieldname,
      END OF titel.

DATA: fieldnames2 LIKE hrfieldnam OCCURS 20 WITH HEADER LINE.

* Beschaffung der einzelnen Felder der Infotypen
DATA: nametab LIKE dntab OCCURS 30 WITH HEADER LINE.

DATA: BEGIN OF fieldtab OCCURS 50,
        feldname LIKE dynpread-fieldname,
        fieldtext LIKE dntab-fieldtext,
      END OF fieldtab.

* Tabelle f r die Feldauswahl
DATA: BEGIN OF hr_choice_tab_in OCCURS 50,
        fieldtext LIKE dntab-fieldtext,                     "Position 1
        fieldname LIKE dynpread-fieldname,
        tabname   LIKE dntab-tabname,
        field     LIKE dntab-fieldname,
      END OF hr_choice_tab_in.

* Tabelle mit den ausgew hlten Feldern
DATA: selecttab LIKE hr_choice_tab_in OCCURS 20 WITH HEADER LINE.

DATA: feld LIKE rsparams-low.

* Datentabelle, die entsprechend der Vorgabe von TITEL gef llt wird.
DATA: BEGIN OF daten OCCURS 100,
        zeile TYPE i,
        stelle TYPE i,
        daten LIKE hrdatatab-langtext1,
      END OF daten.

* Tabelle mit den benutzten Infotypen (Mode N auf Y umschl sseln)
DATA: BEGIN OF used_infotypes OCCURS 5,
        infty LIKE p0000-infty,
      END OF used_infotypes.

DATA: not_standard LIKE used_infotypes OCCURS 0 WITH HEADER LINE.

FIELD-SYMBOLS: <datain> TYPE ANY,
               <header> TYPE ANY,
               <f> TYPE ANY,
               <infty_ptr> TYPE ANY.                        "R45K000876

DATA: zeile TYPE i,
      stelle TYPE i,
      returncode LIKE sy-subrc,
      position TYPE i,
      statistik(93),
      stichtag LIKE sy-title,
      alter TYPE i,
      dummy(60),
      betrag LIKE p0008-ansal,
      this_report LIKE sy-repid,
      additional_options(128),
      hsnmr(6),
      loopflag(1) TYPE c,
      molga LIKE t512t-molga,
      hilf(5).

DATA: picture VALUE space.
DATA: ityp(10).                                             "R45K000876


INCLUDE <icon>.

* =====================================================================
SELECTION-SCREEN BEGIN OF BLOCK general_entries
                 WITH FRAME TITLE text-101.
SELECT-OPTIONS fields FOR feld NO-DISPLAY.
SELECTION-SCREEN PUSHBUTTON /1(24) name USER-COMMAND flds.
SELECTION-SCREEN END OF BLOCK general_entries.
* Parameter um MS Word oder MS Excel direkt aufzurufen.
* In diesem Fall erfolgt keine Darstellung im TC.
*arameters: word_dir no-display,                            "XYA
*           excel_di no-display,                            "XYA
*           mailuser no-display,                            "XYA
*           wordfile like rlgrap-filename no-display.       "XYA
PARAMETERS: word_dir,                                       "XYA
            excel_di,                                       "XYA
            mailuser,                                       "XYA
            wordfile LIKE rlgrap-filename.                  "XYA

TABLES: t511,                                               "XYA
        t512t.                                              "XYA
* MuSchu
TABLES: t511p, rp50d.                                       "XXB
*--- Initial Values zur Daten bergabe an Formroutine
DATA: BEGIN OF COMMON PART initial_values.
DATA initial_values LIKE pinit OCCURS 10 WITH HEADER LINE.
DATA: END OF COMMON PART.
* MuSchu

DATA:      sw_ind_bew(1) TYPE c,                            "XYA
           temp_lgart    LIKE t512w-lgart.                  "XYA
CONSTANTS: yes(1)        TYPE c VALUE '1',                  "XYA
           no(1)         TYPE c VALUE '0'.                  "XYA

DATA: BEGIN OF ppbwla OCCURS 20.                            "XYA
        INCLUDE STRUCTURE pbwla.                            "XYA
DATA: END OF ppbwla.                                        "XYA
* =====================================================================

* =====================================================================
INITIALIZATION.

CONCATENATE: 'TITL2/NAMZU/VORSW/VORS2/RUFNM/KNZNM/VNAMC/'
             'GBLND/GBORT/NATI2/nati3/sprsl/konfe/famst/famdt/'
             'nacon/permo/gbpas/fnamk/lnamk/fnamr/lnamr/'
             'nabik/nabir/nickk/nickr/gbjhr/gbmon/gbtag/nchmc'
             into excl_ps0002.

CONCATENATE:  'ANSSA/NAME2/ORT02/ENTKM/WKWNG/BUSRT/'
              'LOCAT/STRDS/ENTK2/COM01/NUM01/'
              'com02/num02/com03/num03/com04/num04/com05/'
              'num05/com06/num06/indrl/rctvc/'
              'or2kk/conkk/or1kk/hsnmr/posta/railw'
              into excl_ps0006.

CONCATENATE: 'MOSTD/WOSTD/ARBST/WKWDY/JRSTD/TEILK/MINTA/'
             'MAXTA/MINWO/MAXWO/MINMO/'
             'maxmo/minja/maxja/dysch/kztim'
             into excl_ps0007.

  PERFORM get_additional_fields
          TABLES fieldtab hr_choice_tab_in.
  PERFORM get_table_fields
          TABLES fieldtab hr_choice_tab_in
          USING 'PS0000' excl_ps0000.
  PERFORM get_table_fields
          TABLES fieldtab hr_choice_tab_in
          USING 'PS0001' excl_ps0001.
  PERFORM get_table_fields
          TABLES fieldtab hr_choice_tab_in
          USING 'PS0002' excl_ps0002.
  PERFORM get_table_fields
          TABLES fieldtab hr_choice_tab_in
          USING 'PS0006' excl_ps0006.
  PERFORM get_table_fields
          TABLES fieldtab hr_choice_tab_in
          USING 'PS0007' excl_ps0007.
  PERFORM check_pictures_available USING picture.
  PERFORM get_table_fields                                  "XYA
          TABLES fieldtab hr_choice_tab_in                  "XYA
          USING 'PS0008' space.                             "XYA

  PERFORM get_table_fields
          TABLES fieldtab hr_choice_tab_in
          USING 'PS0014' space.

* Mutterschutz "Kindergeldbrief"                            XXB
  PERFORM get_table_fields
          TABLES fieldtab hr_choice_tab_in
          USING 'PS0021' space.
  PERFORM get_table_fields
          TABLES fieldtab hr_choice_tab_in
          USING 'PS0118' space.
* zus tzliches Feld f r die Feldauswahl
  fieldtab-feldname = 'KINDERGELDBETRAG'.
  fieldtab-fieldtext = text-z02.
  APPEND fieldtab.
  hr_choice_tab_in-fieldtext = fieldtab-fieldtext.
  hr_choice_tab_in-fieldname = fieldtab-feldname.
  hr_choice_tab_in-tabname   = 'T511P'.
  hr_choice_tab_in-field     = 'BETRG'.
  APPEND hr_choice_tab_in.
  fieldtab-feldname = 'KINDERGELDWAEHRUNG'.
  fieldtab-fieldtext = text-z03.
  APPEND fieldtab.
  hr_choice_tab_in-fieldtext = fieldtab-fieldtext.
  hr_choice_tab_in-fieldname = fieldtab-feldname.
  hr_choice_tab_in-tabname   = 'T511P'.
  hr_choice_tab_in-field     = 'WAERS'.
  APPEND hr_choice_tab_in.
  fieldtab-feldname = 'BEGINN_KINDERGELD'.
  fieldtab-fieldtext = text-z04.
  APPEND fieldtab.
  hr_choice_tab_in-fieldtext = fieldtab-fieldtext.
  hr_choice_tab_in-fieldname = fieldtab-feldname.
  hr_choice_tab_in-tabname   = 'P0118'.
  hr_choice_tab_in-field     = 'BEGDA'.
  APPEND hr_choice_tab_in.
* Mutterschutz "Mutterschutzschreiben I und II               XXB
  PERFORM get_table_fields
        TABLES fieldtab hr_choice_tab_in
        USING 'PS0080' space.
  fieldtab-feldname = 'Beginn_Mutterschutz'.
  fieldtab-fieldtext = text-Z05.
  APPEND fieldtab.
  hr_choice_tab_in-fieldtext = text-z05.
  hr_choice_tab_in-fieldname = 'Beginn_Mutterschutz'.
  hr_choice_tab_in-tabname   = 'Beginn_Mutterschutz'.
  hr_choice_tab_in-field     = 'Beginn_Mutterschutz'.
  APPEND hr_choice_tab_in.

  fieldtab-feldname = 'Ende_Mutterschutz'.
  fieldtab-fieldtext = text-Z06.
  APPEND fieldtab.
  hr_choice_tab_in-fieldtext = text-z06.
  hr_choice_tab_in-fieldname = 'Ende_Mutterschutz'.
  hr_choice_tab_in-tabname   = 'Ende_Mutterschutz'.
  hr_choice_tab_in-field     = 'Ende_Mutterschutz'.
  APPEND hr_choice_tab_in.

hr_choice_tab_in-fieldtext = text-008.  "Pa bild
hr_choice_tab_in-fieldname = 'BILD-PICTURE'.
    hr_choice_tab_in-tabname   = 'BILD'.
    hr_choice_tab_in-field     = 'BILD'.
    APPEND hr_choice_tab_in.





  fieldtab-feldname = 'mutm. Entbindungsdatum'.
  fieldtab-fieldtext = text-Z07.
  APPEND fieldtab.
  fieldtab-feldname = 'tats. Entbindungsdatum'.
  fieldtab-fieldtext = text-Z08.
  APPEND fieldtab.
* Mutterschutz                                               XXB

*  Beginn Massnahme                                         "XYA
  fieldtab-feldname = 'BEGINN_MASSNAHME'.                   "XYA
  fieldtab-fieldtext = text-z01.                            "XYA
  APPEND fieldtab.                                          "XYA
  hr_choice_tab_in-fieldtext = fieldtab-fieldtext.          "XYA
  hr_choice_tab_in-fieldname = fieldtab-feldname.           "XYA
  hr_choice_tab_in-tabname   = 'P0000'.                     "XYA
  hr_choice_tab_in-field     = 'BEGDA'.                     "XYA
  APPEND hr_choice_tab_in.                                  "XYA
  IF NOT ( picture IS INITIAL ).
    hr_choice_tab_in-fieldtext = text-008.  "Pa bild
    hr_choice_tab_in-fieldname = 'BILD-PICTURE'.
    hr_choice_tab_in-tabname   = 'BILD'.
    hr_choice_tab_in-field     = 'BILD'.
    APPEND hr_choice_tab_in.
*   Auf 'BILD-PICTURE' wird im FB abgefragt
  ENDIF.

  zeile = 1.
  pnptimed = 'D'.
* =====================================================================

* =====================================================================
AT SELECTION-SCREEN OUTPUT.
  name+4(20) = text-100.
  DESCRIBE TABLE fields LINES sy-tfill.
  IF sy-tfill > 0.
    WRITE icon_display_more AS ICON TO name+0(4).
  ELSE.
    WRITE icon_enter_more AS ICON TO name+0(4).
  ENDIF.
* =====================================================================

* =====================================================================
AT SELECTION-SCREEN.
  IF sscrfields-ucomm = 'FLDS'.
    PERFORM display_fields.
  ENDIF.
  DESCRIBE TABLE fields LINES sy-tfill.
  IF ( ( sscrfields-ucomm = 'ONLI' ) AND ( sy-tfill IS INITIAL ) )
    OR ( ( sscrfields-ucomm = 'PRIN' ) AND ( sy-tfill IS INITIAL ) ).
    PERFORM display_fields.
  ENDIF.
* =====================================================================

* =====================================================================
START-OF-SELECTION.

  rp_set_data_interval 'ALL' pn-begda pn-endda.

* F r Submit (At Selection-Screen wird dann nicht prozessiert)
  DESCRIBE TABLE fields LINES sy-tfill.
  IF sy-tfill IS INITIAL.
    PERFORM display_fields.
  ENDIF.

  pn-endda = pn-begda.
* Select-Options werden manchmal basisseitig sortiert !
  READ TABLE fields INDEX 1.
  IF ( '0123456789' CS fields-high+6(1)  AND
       fields-high+5(2) <> space )
     OR ( '0123456789' CS fields-high+2(1) AND
       fields-high <> space ).
    SORT fields BY high.
  ENDIF.

* Es werden nur die Felder ausgew hlt, die gef llt werdn sollen.
* Die Tabelle Titel enth lt die zu selektierenden Felder.
* Stelle beschreibt die Spalte.
  LOOP AT fields.
*   Alte Varianten m ssen auch ber cksichtigt werden.
    READ TABLE hr_choice_tab_in WITH KEY                    "#EC *
                     tabname = fields-low                   "#EC *
                     field   = fields-high+10.              "#EC *
    IF sy-subrc = 0.
      titel-feldname = hr_choice_tab_in-fieldname.
      titel-langtext = hr_choice_tab_in-fieldtext.
      titel-tabname  = hr_choice_tab_in-tabname.
      titel-field    = hr_choice_tab_in-field.
      titel-stelle = stelle.
      APPEND titel.
      stelle = stelle + 1.
    ELSE.
      CONCATENATE fields-low '-' fields-high+10
        INTO titel-feldname.
      titel-langtext = fields-high+10.
      titel-stelle = stelle.
      APPEND titel.
      stelle = stelle + 1.
    ENDIF.
*   Benutzte Infotypen merken
    IF fields-low+1(4) <> space AND
      '0123456789' CS fields-low+1(1) AND
      '0123456789' CS fields-low+2(1) AND
      '0123456789' CS fields-low+3(1) AND
      '0123456789' CS fields-low+4(1).
      used_infotypes-infty = fields-low+1(4).
    ELSE.
      CASE fields-high+10(35).
        WHEN 'LEBALTER'.
          used_infotypes-infty = '0002'.
        WHEN 'GESAMT    '.
          used_infotypes-infty = '0008'.
        WHEN OTHERS.
          CLEAR used_infotypes-infty.
      ENDCASE.
    ENDIF.
    IF NOT ( used_infotypes-infty IS INITIAL ).
      COLLECT used_infotypes.
    ENDIF.
  ENDLOOP.

* Nur verwendete Infotypen m ssen von der log. Datenbank
* gef llt werden.
  LOOP AT used_infotypes.
    READ TABLE $rinfo$ WITH KEY number = used_infotypes-infty.
    IF sy-subrc = 0.
      $rinfo$-mode = 'Y'.
      MODIFY $rinfo$ INDEX sy-tabix.
    ELSE.
*     Infotyp nicht im Standard enthalten
      not_standard-infty = used_infotypes-infty.
      APPEND not_standard.
    ENDIF.
  ENDLOOP.

  DESCRIBE TABLE not_standard LINES sy-tfill.
  IF sy-tfill > 0.
    PERFORM create_corresponding_tables TABLES not_standard.
  ENDIF.

GET pernr.
* Datenbeschaffung: In der Tabelle Titel stehen die ausgew hlten
* Feldnamen. In die Tabelle Daten werden, die zu den Feldnamen
* geh rigen Daten abgelegt.
* Beispiel: Titel-Feldname = 'P0001-ENAME' dann wird in DATEN-DATEN
* der ENAME des Mitarbeiters abgelegt.
  LOOP AT used_infotypes.
*   Feststellen ob ein Provide oder ein Loop verwendet werden mu
*   Zeitbindung auswerten.
    PERFORM check582a IN PROGRAM rpaqf0pn
            USING used_infotypes-infty loopflag.
    CASE used_infotypes-infty.
      WHEN '0006'.
        rp_provide_from_last p0006 '1'  pn-begda pn-endda.
      WHEN '0008'.
        rp_provide_from_last p0008 '0'   pn-begda pn-endda.
      WHEN OTHERS.
        READ TABLE $rinfo$ WITH KEY number = used_infotypes-infty.
        IF sy-subrc = 0.               "Infotype is filled with GET
        ELSE.
          rp_read_infotype used_infotypes-infty
                           pernr-pernr
                           pnnnn
                           pn-begda
                           pn-endda.
        ENDIF.
        CONCATENATE 'P' used_infotypes-infty INTO dummy.
        ASSIGN (dummy) TO <header>.
        CONCATENATE dummy '[]' INTO dummy.
        ASSIGN (dummy) TO <f>.
*        pnnnn[] = <f>.
        CALL METHOD CL_HR_PNNNN_TYPE_CAST=>PNNNN_TO_PRELP_TAB
          EXPORTING
            PNNNN_TAB = <f>
          IMPORTING
            PRELP_TAB = pnnnn[].
        IF loopflag = 'X'.
*         Zeitbindung 3. Es kann mehrere Werte gleichzeitig geben.
*         Es wird jedoch nur der erste benutzt !
          LOOP AT pnnnn WHERE begda <= pn-endda               "XJFKALR
                        AND   endda >= pn-begda.              "XJFKALR
            EXIT.                      "erster Wert
          ENDLOOP.
          IF sy-subrc <> 0.
*             Fehlerbehandlung
            CLEAR <header>.
          ELSE.
*            <header> = pnnnn.
          CALL METHOD CL_HR_PNNNN_TYPE_CAST=>PRELP_TO_PNNNN
              EXPORTING
                PRELP = pnnnn
              IMPORTING
                PNNNN = <header>.
          ENDIF.
        ELSE.
          rp_provide_from_last pnnnn space pn-begda pn-endda.
          IF pnp-sw-found <> '1' OR
             pnp-sw-auth-skipped-record = '1'.
*           Fehlermeldung Infotyp nicht vorhanden.
*           bzw. keine Berechtigung
          ELSE.
*            <header> = pnnnn.
            CALL METHOD CL_HR_PNNNN_TYPE_CAST=>PRELP_TO_PNNNN
              EXPORTING
                PRELP = pnnnn
              IMPORTING
                PNNNN = <header>.
          ENDIF.
        ENDIF.
    ENDCASE.
  ENDLOOP.

  sw_ind_bew = no.                                          "XYA
  CLEAR temp_lgart.                                         "XYA

  LOOP AT titel.
    MOVE-CORRESPONDING titel TO daten.
    CLEAR daten-daten.
    ASSIGN (titel-feldname) TO <datain>.
    CASE titel-feldname.
*     Farbbilder werden direkt auf dem PC abgelegt.
*     Z.Zt wird nur die Endung .JPG unterst tzt
      WHEN 'BILD-PICTURE'.
        PERFORM get_picture_from_archlink
                USING daten-daten
                      pernr-pernr.
        CONCATENATE additional_options ' PICTURE;'
                    INTO additional_options.
      WHEN 'P0000-STAT2'.
        PERFORM get_status_indicator_text IN PROGRAM rplico90
                USING daten-daten
                      '2'
                      <datain>.        "<DATAIN> = P0001-STAT2
      WHEN 'P0001-WERKS'.              "Personalbereich
        PERFORM get_personnel_area_text IN PROGRAM rplico90
                USING daten-daten
                      <datain>.        "<DATAIN> = P0001-WERKS
      WHEN 'P0001-BTRTL'.              "Personalteilbereich
        PERFORM get_personnel_subarea_text IN PROGRAM rplico90
                USING daten-daten
                      p0001-werks
                      p0001-btrtl.
      WHEN 'P0001-BUKRS'.              "Buchungskreis
        PERFORM get_company_code_text IN PROGRAM rplico90
                USING daten-daten
                      <datain>.        "<DATAIN> = P0001-BUKRS
      WHEN 'P0001-KOSTL'.              "Kostenstelle
        PERFORM get_cost_center_text IN PROGRAM rplico90
                USING daten-daten
                      p0001-bukrs
                      p0001-gsber
                      p0001-begda
                      p0001-endda                           "PH4K007936
                      p0001-kostl.
      WHEN 'P0001-PERSG'.              "Mitarbeitergruppe
        PERFORM get_employee_subgroup_text IN PROGRAM rplico90
                USING daten-daten
                      <datain>.        "<DATAIN> = P0001-PERSG
      WHEN 'P0001-PERSK'.              "Mitarbeiterkreis
        PERFORM get_employee_group_text IN PROGRAM rplico90
                USING daten-daten
                      <datain>.        "<DATAIN> = P0001-PERSK
      WHEN 'P0001-ORGEH'.              "Organisationseinheit
        PERFORM get_organizational_unit_text IN PROGRAM rplico90
                USING daten-daten
                      pn-begda
                      pn-endda
                      <datain>.        "<DATAIN> = P0001-ORGEH
      WHEN 'P0001-ANSVH'.              "Anstellungsverh ltnis
        PERFORM get_employment_contract_text IN PROGRAM rplico90
                USING daten-daten
                      '01'
                      <datain>         "<DATAIN> = P0001-ANSVH
                      p0001-werks
                      p0001-btrtl.
      WHEN 'P0001-ABKRS'.              "Abrechnungskreis
        PERFORM get_payroll_area_text IN PROGRAM rplico90
                USING daten-daten
                      <datain>.        "<DATAIN> = P0001-ABKRS
      WHEN 'P0001-STELL'.              "Stellenschl ssel
        PERFORM get_job_key_text IN PROGRAM rplico90
                USING daten-daten
                      <datain>
                      pn-endda.        "<DATAIN> = P0001-STELL
      WHEN 'P0001-PLANS'.              "Planstellenschl ssel
        PERFORM get_job_workkey_text IN PROGRAM rplico90
                USING daten-daten
                      <datain>
                       pn-endda.       "<DATAIN> = P0001-PLANS
      WHEN 'P0001-GSBER'.              "Gesch ftsbereich
        PERFORM get_business_area_description IN PROGRAM rplico90
                USING daten-daten
                      <datain>.        "<DATAIN> = P0001-GSBER
      WHEN 'P0001-SACHA'.              "Sachbe. Abrechnung
        PERFORM get_administrator_name IN PROGRAM rplico90
                USING daten-daten
                      p0001-sbmod
                      p0001-sacha.
      WHEN 'P0001-SACHP'.              "Sachbe. Stammdaten
        PERFORM get_administrator_name IN PROGRAM rplico90
                USING daten-daten
                      p0001-sbmod
                      p0001-sachp.
      WHEN 'P0001-SACHZ'.              "Sachbe. Zeiterfassung
        PERFORM get_administrator_name(rplico90)
          USING daten-daten p0001-sbmod p0001-sachz.
      WHEN 'P0002-ANZKD'.              "Anzahl Kinder
        SHIFT <datain> LEFT DELETING LEADING space.
        WRITE <datain> TO daten-daten LEFT-JUSTIFIED.
      WHEN 'P0002-NATIO'.              "Nationalit t
        PERFORM get_natio_text(rplico90)
          USING daten-daten <datain>.          "<DATAIN> = P0002-NATIO
      WHEN 'P0002-KONFE'.              "Konfession
        PERFORM get_religion_key(rplico90)
          USING daten-daten <datain>.  "<DATAIN> = P0002-KONFE
      WHEN 'P0002-ANRED'.              "Anredeschl ssel
        PERFORM get_title_text(rplico90)
          USING daten-daten <datain>.  "<DATAIN> = P0002-ANRED
      WHEN 'P0002-GESCH'.              "Geschlecht
        PERFORM get_sex_sign(rplico90)
          USING daten-daten <datain>.  "<DATAIN> = P0002-GESCH
*     WHEN 'P0002-GBDAT'.              "Geburtsdatum            "ALR
*       WRITE <datain> TO daten-daten DD/MM/YYYY.               "ALR
      WHEN 'P0002-FAMST'.              "Familienstand
        PERFORM get_marital_status_text(rplico90)
          USING daten-daten <datain>.  "<DATAIN> = P0002-FAMST
      WHEN 'LEBALTER'.                 "Alter des Mitarbeiters
        PERFORM lebensalter IN PROGRAM rplico90
                USING hilf
                      p0002-gbdat
                      pn-begda.
        alter = hilf.
        daten-daten+0(5) = alter.
      WHEN 'DIENSTALT'.                "Dienstalter
        PERFORM get_service_years(rplico90) USING
          daten-daten pernr-pernr pn-begda.
        WRITE daten-daten+52(8) TO daten-daten+0(8).
        CLEAR daten-daten+52(8).
      WHEN 'P0006-LAND1'.              "L nderschl ssel
        PERFORM  get_country_text(rplico90)               "XJFKNew
          USING daten-daten p0006-land1.
      WHEN 'P0006-STRAS'.
        WRITE p0006-hsnmr TO hsnmr NO-ZERO.
        CONCATENATE p0006-stras hsnmr p0006-posta INTO daten-daten
                    SEPARATED BY ' '.
        CONDENSE daten-daten.
      WHEN 'P0007-EMPCT'.
        WRITE <datain> TO daten-daten+0(8).
        position = strlen( daten-daten ) + 1.
        MOVE '%' TO daten-daten+position(1).
      WHEN 'GESAMT   '.                "Gesamtbetrag Basisbe.
        PERFORM gesamt_p0008(rplico90)
          USING betrag pernr-pernr pn-begda pn-endda.
*       WRITE betrag TO daten-daten+0(11)                       "ALR
*             CURRENCY p0008-waers.                             "ALR
        daten-daten+0(11) = betrag.                             "ALR
      WHEN 'PRELQ-HIREDATE'.           "Hiredate
        PERFORM hiredate(rplico90)
          USING <datain> '0000 0001 0041' pernr-pernr.
*       WRITE <datain> TO daten-daten DD/MM/YYYY.                "ALR
        daten-daten = <datain>.                                  "ALR
      WHEN 'PRELQ-FIREDATE'.           "Firedate
        PERFORM firedate IN PROGRAM rplico90
                USING <datain> space pernr-pernr.
        IF <datain> IS INITIAL.
          <datain> = space.
        ELSE.
*         WRITE <datain> TO daten-daten DD/MM/YYYY.              "ALR
          daten-daten = <datain>.                                "ALR
        ENDIF.

*     Mutterschutz                                           XXB
      WHEN 'P0021-FGBDT'.
        DATA: BEGIN OF ltx_p0021 OCCURS 5.
                INCLUDE STRUCTURE p0021.
        DATA: END OF ltx_p0021.

        CALL FUNCTION 'HR_READ_INFOTYPE'
             EXPORTING
                  pernr     = pernr-pernr
                  infty     = '0021'
             TABLES
                  infty_tab = ltx_p0021.

        write ltx_p0021-fgbdt TO daten-daten DD/MM/YYYY.

      WHEN 'P0021-FAVOR'.
        WRITE ltx_p0021-favor TO daten-daten.

      WHEN 'P0021-FASEX'.
        WRITE ltx_p0021-fasex TO daten-daten.
*     Bestimmung des Datums f r den Mutterschutzfall
      WHEN 'P0118-BEGDA'.
        WRITE p0118-begda TO daten-daten.
*     Bestimmung der H he des Kindergeldes
      WHEN 'KINDERGELDBETRAG'.
        DATA konst(5) TYPE c.
        IF ltx_p0021-objps = '01' OR
           ltx_p0021-objps = '02'.
          konst = 'OKKG1'.
        ELSEIF ltx_p0021-objps = '03'.
          konst = 'OKKG3'.
        ELSE.
          konst = 'OKKG4'.
        ENDIF.
        SELECT        * FROM  t511p
               WHERE  molga  = '01'
               AND    konst  = konst
               AND    endda  > p0118-begda
               AND    begda  < p0118-begda.
          MOVE  t511p-betrg TO daten-daten.
*         WRITE t511p-betrg TO DATEN-DATEN.
          EXIT.
        ENDSELECT.
      WHEN 'KINDERGELDWAEHRUNG'.
        SELECT        * FROM  t511p
               WHERE  molga  = '01'
               AND    konst  = konst
               AND    endda  > p0118-begda
               AND    begda  < p0118-begda.
          WRITE t511p-waers TO daten-daten.
          EXIT.
        ENDSELECT.
      WHEN 'BEGINN_KINDERGELD'.
        WRITE p0118-begda TO daten-daten.

* Mutterschutz "Mutterschutzschreiben I und II               XXB
      when 'Beginn_Mutterschutz'.
         tables: Pa2001.
         select * from pa2001 where awart = '0500' and
                                    pernr = pernr-pernr.
           write pa2001-begda TO daten-daten.
           exit.
         endselect.
      when 'Ende_Mutterschutz'.
         select * from pa2001 where awart = '0500' and
                                    pernr = pernr-pernr.

           write pa2001-endda TO daten-daten.
           exit.
         endselect.
      WHEN 'P0080-TEBDT'.
*        break bornscheuer.
**
**  fieldtab-feldname = 'Beginn Mutterschutz'.
**  fieldtab-fieldtext = text-Z05.
**  APPEND fieldtab.
**  fieldtab-feldname = 'Ende Mutterschutz'.
**  fieldtab-fieldtext = text-Z06.
**  APPEND fieldtab.
**  fieldtab-feldname = 'mutm. Entbindungsdatum'.
**  fieldtab-fieldtext = text-Z07.
**  APPEND fieldtab.
**  fieldtab-feldname = 'tats. Entbindungsdatum'.
**  fieldtab-fieldtext = text-Z08.
**  APPEND fieldtab.

*   Mutterschutz                                           XXB

      WHEN 'BEGINN_MASSNAHME'.
        WRITE p0000-begda TO daten-daten.
*       Bestimmung des Datums falls direkt gerufen ...XXB.
        IF sy-uname = 'BORNSCHEUER' OR
           sy-uname = 'MERTEN'      or
           sy-uname = 'FRANSEWITZ'  or
           sy-uname = 'SCHULZ'      AND
           p0008-begda > p0000-begda.

          WRITE p0008-begda TO daten-daten.
        ENDIF.

*      WHEN 'P0014-BETRG'.
*      WHEN 'P0014-WAERS'.

      WHEN OTHERS.
        CASE titel-feldname(9).                             "XYA
          WHEN 'P0008-LGA'.                                 "XYA
            temp_lgart = <datain>.
            PERFORM lgart_text
                    USING temp_lgart
                          daten-daten(20).
          WHEN 'P0008-BET'.                                 "XYA
            PERFORM ind_bew_basisbezuege
                    USING pernr-pernr
                          pn-begda
                          pn-endda
                          temp_lgart
                          betrag.
            daten-daten+0(11) = betrag.
          WHEN OTHERS.                                      "XYA
            daten-daten = <datain>.
        ENDCASE.
    ENDCASE.

    daten-zeile = zeile.
    APPEND daten.
  ENDLOOP.
  IF sy-subrc = 0.
    zeile = zeile + 1.
  ENDIF.

* begin of R45K000876
  LOOP AT used_infotypes.
    CONCATENATE 'P' used_infotypes-infty INTO ityp.
    ASSIGN (ityp) TO <infty_ptr>.
    CLEAR <infty_ptr>.
  ENDLOOP.
* end of R45K000876

END-OF-SELECTION.
* =====================================================================

* Auf dunkle Parameter reagieren.
  IF NOT ( word_dir IS INITIAL ).
*  MS Word direkt aufrufen, die Darstellung im TC entf llt
    CONCATENATE additional_options 'START_WORD'
                INTO additional_options.
  ENDIF.
  IF NOT ( excel_di IS INITIAL ).
* MS Excel direkt aufrufen, die Darstellung im TC entf llt
    CONCATENATE additional_options 'START_EXCEL'
                INTO additional_options.
  ENDIF.
  IF NOT ( mailuser IS INITIAL ).
* MS Excel direkt aufrufen, die Darstellung im TC entf llt
    CONCATENATE additional_options ' MAILUSER:' mailuser ';'
                INTO additional_options.
  ENDIF.

  zeile = zeile - 1.

* Daten von der langen Tabelle DATEN in eine Breite Struktur DATA_TAB
* in der richtigen Reihenfolge transformieren.
  DO zeile TIMES.
    stelle = 1.
    LOOP AT daten WHERE zeile = sy-index.
      ASSIGN COMPONENT stelle OF STRUCTURE data_tab TO <f>.
      <f> = daten-daten.
      stelle = stelle + 1.
    ENDLOOP.
    APPEND data_tab.
  ENDDO.
*  berschriftentabelle aufbauen
  LOOP AT titel.
    CLEAR fieldnames2.
    SEARCH titel-feldname FOR '-'.
    IF sy-subrc = 0 AND sy-fdpos <= 10.
      fieldnames2-field2 = titel-feldname+0(sy-fdpos).
      stelle = sy-fdpos + 1.
      fieldnames2-field3 = titel-feldname+stelle(10).
    ENDIF.
    IF titel-langtext <> fieldnames2-field3.
      fieldnames2-field = titel-langtext.
    ENDIF.
    APPEND fieldnames2.
  ENDLOOP.
  DESCRIBE TABLE data_tab LINES sy-tfill.
  WRITE sy-tfill TO statistik LEFT-JUSTIFIED.
  CONCATENATE statistik text-033 text-034 INTO statistik.
  this_report = sy-repid.
  WRITE pn-begda TO stichtag DD/MM/YYYY.
  CONCATENATE text-105 stichtag
              INTO stichtag SEPARATED BY space.

  CALL FUNCTION 'DISPLAY_BASIC_LIST'
       EXPORTING
            basic_list_title    = sy-title
            file_name           = 'SAPDATA'
            head_line1          = sy-title
            head_line2          = stichtag
            foot_note1          = statistik
            current_report      = this_report
            additional_options  = additional_options
            word_document       = wordfile
            application         = 'HR'
       TABLES
            data_tab            = data_tab
            fieldname_tab       = fieldnames2
       EXCEPTIONS
            no_data_tab_entries = 1
            OTHERS              = 2.

  CASE sy-subrc.
    WHEN 0.
    WHEN 1.
      MESSAGE i050(pn).
    WHEN OTHERS.
      MESSAGE e016(rp) WITH text-e01.  "Fehler im Ausgabebaustein
  ENDCASE.

* =====================================================================
*    F O R M - R o u t i n e n
* =====================================================================

* ===== GET_Infty_Fields ==============================================
* Beschaffen der Langtexte f r die Felder der Infotypen.
* Table_Name ist der Infotypname 'Pnnnn'.
* DELETE_TABLE_ENTRIES ist eine Konstante, die die zu l schenden
*   Felder der Infotypen enth lt. Aufbau: 'BUKRS/WERKS' -> Das heist
*   diese Felder werden aus dem Infotyp gel scht.

FORM get_table_fields
     TABLES fieldtab STRUCTURE fieldtab
            hr_choice_tab_in STRUCTURE hr_choice_tab_in
     USING table_name delete_table_entries.
  PERFORM feldzuweisung USING table_name .
  WHILE delete_table_entries <> space.
    hilf = delete_table_entries+0(5).
    READ TABLE nametab WITH KEY fieldname = hilf.
    IF sy-subrc = 0.                             "XXB
      DELETE nametab INDEX sy-tabix.
    ENDIF.
    SHIFT delete_table_entries BY 6 PLACES.
  ENDWHILE.
* Nur Struktur Pxxxx bekannt. Falls PSxxxx PS durch P ersetzen.
* Wichtig f r ASSIGN
  LOOP AT nametab.
    IF nametab-tabname+0(2) = 'PS'.
      SHIFT nametab-tabname LEFT DELETING LEADING 'P'.
      nametab-tabname+0(1) = 'P'.
      MODIFY nametab INDEX sy-tabix.
    ENDIF.
    CONCATENATE nametab-tabname '-' nametab-fieldname
                INTO fieldtab-feldname.
    fieldtab-fieldtext = nametab-fieldtext.
    APPEND fieldtab.
    hr_choice_tab_in-fieldtext = nametab-fieldtext.
    hr_choice_tab_in-fieldname = fieldtab-feldname.
    hr_choice_tab_in-tabname   = nametab-tabname.
    hr_choice_tab_in-field     = nametab-fieldname.
    APPEND hr_choice_tab_in.
  ENDLOOP.
ENDFORM.                               "GET_infty_Fields
* =====================================================================

* =========== Get_Additional_Fields ===================================
*  bereschrift f r besondere Felder besorgen
FORM get_additional_fields
     TABLES fieldtab STRUCTURE fieldtab
            hr_choice_tab_in STRUCTURE hr_choice_tab_in.
  DATA: key_fieldname(10).
*  bereschrift f r die Personalnummer besorgen
  CALL FUNCTION 'NAMETAB_GET'
       EXPORTING
            langu               = sy-langu
            only                = ' '
            tabname             = 'PERNR'
       TABLES
            nametab             = nametab
       EXCEPTIONS
            internal_error      = 01
            table_has_no_fields = 02
            table_not_activ     = 03.

  IF sy-subrc <> 0.
    EXIT.
  ENDIF.

  READ TABLE nametab WITH KEY fieldname = 'PERNR'.
  IF sy-subrc = 0.
    CONCATENATE nametab-tabname '-' nametab-fieldname
                INTO fieldtab-feldname.
    fieldtab-fieldtext = nametab-fieldtext.
    APPEND fieldtab.
    hr_choice_tab_in-fieldtext = nametab-fieldtext.
    hr_choice_tab_in-fieldname = fieldtab-feldname.
    hr_choice_tab_in-tabname   = nametab-tabname.
    hr_choice_tab_in-field     = nametab-fieldname.
    APPEND hr_choice_tab_in.
  ENDIF.
*  bereschrift f r Hiredate+Firedate  besorgen
  CALL FUNCTION 'NAMETAB_GET'
       EXPORTING
            langu               = sy-langu
            only                = ' '
            tabname             = 'PRELQ'
       TABLES
            nametab             = nametab
       EXCEPTIONS
            internal_error      = 01
            table_has_no_fields = 02
            table_not_activ     = 03.

  IF sy-subrc <> 0.
    EXIT.
  ENDIF.

  DO 2 TIMES.
    IF sy-index = 1. key_fieldname = 'HIREDATE'. ENDIF.
    IF sy-index = 2. key_fieldname = 'FIREDATE'. ENDIF.
    READ TABLE nametab WITH KEY fieldname = key_fieldname.
    IF sy-subrc = 0.
      CONCATENATE nametab-tabname '-' nametab-fieldname
                  INTO fieldtab-feldname.
      fieldtab-fieldtext = nametab-fieldtext.
      APPEND fieldtab.
      hr_choice_tab_in-fieldtext = nametab-fieldtext.
      hr_choice_tab_in-fieldname = fieldtab-feldname.
      hr_choice_tab_in-tabname   = nametab-tabname.
      hr_choice_tab_in-field     = nametab-fieldname.
      APPEND hr_choice_tab_in.
    ENDIF.
  ENDDO.
*  P0008 Gesamtbetrag hinzuf gen
  fieldtab-feldname = 'GESAMT'.
  fieldtab-fieldtext = text-005.
  APPEND fieldtab.
  hr_choice_tab_in-fieldtext = fieldtab-fieldtext.
  hr_choice_tab_in-fieldname = fieldtab-feldname.
  hr_choice_tab_in-tabname   = ' '.    "Gesamtbetrag !
  hr_choice_tab_in-field     = 'GESAMT   '.  "Gesamtbetrag !
  APPEND hr_choice_tab_in.
*  P0002 Lebensalter hinzuf gen
  fieldtab-feldname = 'LEBALTER  '.
  fieldtab-fieldtext = text-006.
  APPEND fieldtab.
  hr_choice_tab_in-fieldtext = fieldtab-fieldtext.
  hr_choice_tab_in-fieldname = fieldtab-feldname.
  hr_choice_tab_in-tabname   = ' '.    "Alter !
  hr_choice_tab_in-field     = 'LEBALTER'.      "Alter !
  APPEND hr_choice_tab_in.
* P0002 Dienstalter hinzuf gen
  fieldtab-feldname = 'DIENSTALT '.
  fieldtab-fieldtext = text-007.
  APPEND fieldtab.
  hr_choice_tab_in-fieldtext = fieldtab-fieldtext.
  hr_choice_tab_in-fieldname = fieldtab-feldname.
  hr_choice_tab_in-tabname   = ' '.    "Dienstalter !
  hr_choice_tab_in-field     = 'DIENSTALT'.   "Dienstalter !
  APPEND hr_choice_tab_in.
ENDFORM.                               "GET_Pernr_Longtxt
* ====================================================================

* ======================== Feldzuweisung ==============================
FORM feldzuweisung USING value(tabellenname).

  CALL FUNCTION 'NAMETAB_GET'
       EXPORTING
            langu               = sy-langu
            only                = ' '
            tabname             = tabellenname
       TABLES
            nametab             = nametab
       EXCEPTIONS
            internal_error      = 01
            table_has_no_fields = 02
            table_not_activ     = 03.

  IF sy-subrc <> 0.
    REFRESH nametab.
  ENDIF.

ENDFORM.
* =====================================================================

* =====================================================================
*     FORM Display_Fields
* Popup mit den ausgew hlten Feldern hochbringen. Wird eine Variante
* aufgerufen, so m ssen die gespeicherten Felder in die Selecttab
* aufgenommen werden.
* =====================================================================
FORM display_fields.
  DATA: my_tabix LIKE sy-tabix,
        field_position(02) TYPE n.                          "XJFK047107
* Abgespeicherte Varianten ber cksichtigen.
* Hierf r wird  ber die Select-options Fields geloopt. Dort sind
* die Tabellen und Feldnamen Felder hinterlegt. Diese Felder sind
* dann bereits ausgew hlt.
  CLEAR selecttab. REFRESH selecttab.
  LOOP AT fields.
    my_tabix = sy-tabix.
    READ TABLE hr_choice_tab_in WITH KEY                    "#EC *
                      tabname = fields-low                  "#EC *
                      field   = fields-high+10.             "#EC *
    IF sy-subrc = 0.
      MOVE-CORRESPONDING hr_choice_tab_in TO selecttab.
      APPEND selecttab.
    ELSE.
      DELETE fields INDEX my_tabix.
    ENDIF.
  ENDLOOP.

  sy-tfill = 0.
  WHILE sy-tfill = 0.
    CALL FUNCTION 'HR_FIELD_CHOICE'
         EXPORTING
              maxfields                 = felder
              titel1 =
                 text-001 "'Ausw hlbare Felder'
              titel2 =
                 text-002 "'Ausgew hlte Felder'
              popuptitel                = text-003  "'HR Feldauswahl'
         IMPORTING
              return_code               = returncode
         TABLES
              fieldtabin                = hr_choice_tab_in
              selfields                 = selecttab
         EXCEPTIONS
              no_tab_field_input        = 01
              to_many_selfields_entries = 02.

    IF sy-subrc <> 0.
      EXIT.
    ENDIF.
    DESCRIBE TABLE selecttab LINES sy-tfill.
    IF returncode = 4 AND sy-tfill = 0.
      LEAVE PROGRAM.
    ENDIF.
    IF sy-tfill = 0 AND sy-subrc = 0.  "Kein Feld Ausgew hlt
      MESSAGE i016 WITH text-040.
*   Kein Feld Ausgew hlt
    ELSE.
      CLEAR fields. REFRESH fields.
      LOOP AT selecttab.
        fields-option = 'BT'.
        fields-low    = selecttab-tabname.
        fields-high+0(2) = 'ZZ'.
        field_position = sy-tabix.                          "XJFK047107
        fields-high+5(2) = field_position.                  "XJFK047107
*       fields-high+5(2) = sy-tabix.                      "XJFK047107
        fields-high+10  = selecttab-field.
        fields-sign = 'I'.
        APPEND fields.
        IF selecttab-tabname = 'P0008'
          AND selecttab-field = 'GESAMT'.

        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDWHILE.
  CLEAR returncode.
ENDFORM.
* =====================================================================

*&---------------------------------------------------------------------*
*&      Form  GET_PICTURE_FROM_ARCHLINK
*&---------------------------------------------------------------------*
*   Lesen eines Pa bildes zu der entsprechenden Personalnummer         *
*   Das Pa bild wird unter der Personalnummer auf dem
*   PC in dem Directory D:\xxxxxxxx.JPG abgelegt
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_picture_from_archlink USING object
                               value(persnr).

  DATA: connections LIKE toav0 OCCURS 5 WITH HEADER LINE.

  DATA: objectid LIKE sapb-sapobjid,
        path_and_file LIKE sapb-sappfad,
        return_code TYPE i.

  CHECK sy-batch IS INITIAL.

  objectid+0(8) = persnr.
  objectid+8(4) = '0002'.              "Infotyp 0002
  objectid+12(1) = '*'.
  path_and_file = 'C:\'.
  path_and_file+3(8) = persnr.
  path_and_file+11(4) = '.JPG'.

* Feststellen ob das File bereits existiert. Nur wenn es nicht
* vorhanden ist wird es auf dem PC abgestellt.

  CALL FUNCTION 'WS_QUERY'
       EXPORTING
            filename       = path_and_file
            query          = 'FE'
*           WINID          = ' '
       IMPORTING
            return         = return_code
       EXCEPTIONS
            inv_query      = 1
            no_batch       = 2
            frontend_error = 3
            OTHERS         = 4.

  IF sy-subrc <> 0. EXIT. ENDIF.
  object = objectid.
  IF return_code = 0.                  "File does nt exists

    CALL FUNCTION 'ARCHIV_GET_CONNECTIONS'
         EXPORTING
              objecttype    = 'PREL'
              object_id     = objectid
              client        = sy-mandt
*             ARCHIV_ID     =
*             ARC_DOC_ID    =
*             DOCUMENTTYPE  =
*             FROM_AR_DATE  =
*             UNTIL_AR_DATE =
*             DOCUMENTCLASS =
*        IMPORTING
*             COUNT         =
         TABLES
              connections   = connections
         EXCEPTIONS
              nothing_found = 1
              OTHERS        = 2.

    IF sy-subrc <> 0. EXIT. ENDIF.
    SORT connections BY ar_date DESCENDING.
    READ TABLE connections INDEX 1.

    CALL FUNCTION 'ARCHIVOBJECT_GET_CLIENT'
         EXPORTING
              archiv_doc_id            = connections-arc_doc_id
*             ARCHIV_DOC_INDEX         = ' '
              archiv_id                = connections-archiv_id
              path                     = path_and_file
*             SIGN                     = ' '
              doc_type                 = 'JPG'
*        IMPORTING
*             REPATH                   =
*             COUNT                    =
*             FILE_NAMES               =
         EXCEPTIONS
              error_archiv             = 1
              error_communicationtable = 2
              error_kernel             = 3
              OTHERS                   = 4.

    IF sy-subrc <> 0.
*     Kein Bild vorhanden.
      CLEAR object.
    ENDIF.
  ENDIF.

ENDFORM.                               " GET_PICTURE_FROM_ARCHLINK
* =====================================================================

*&---------------------------------------------------------------------*
*&      Form  CHECK_PICTURES_AVAILABLE
*&---------------------------------------------------------------------*
*   Diese Routine  berpr ft ob Archiveintr ge vom                      *
*   Typ PREL, Format HRICOLFOTO vorhanden sind.
*   Unter dieser Bezeichnung werden die Pa bilder abgelegt.
*   Wird ein entsprechender Eintrag gefunden, so wird das
*   Feld Pa bild mit in die Feldauswahl aufgenommen
*----------------------------------------------------------------------*
*  -->  Picture
*  <--  Picture
*----------------------------------------------------------------------*
FORM check_pictures_available USING picture.

  TABLES: toahr.                                            "#EC *

  SELECT * FROM toahr
           WHERE sap_object = 'PREL'
           AND   ar_object  = 'HRICOLFOTO'.
*   Bilder sind vorhanden -> Damit kann das Feld Pa bild
*   angeboten werden.
    picture = 'X'.
    EXIT.
  ENDSELECT.
  IF sy-subrc <> 0.
    picture = space.
  ENDIF.

ENDFORM.                               " CHECK_PICTURES_AVAILABLE
* =====================================================================

*&---------------------------------------------------------------------*
*&      Form  CREATE_CORRESPONDING_TABLES
*&--------------------------------------------------------------------*
*  If you use infotypes which are not included in the standard
*  infotype definition the corresponding tables structures
*  must be created.
*  Important: it is not possible to add more than 36 not standard
*             infotypes.
*  -> that's no limitation, because you can only choose 20 fields !
*----------------------------------------------------------------------*
*      -->P_NOT_STANDARD  text                                         *
*----------------------------------------------------------------------*
FORM create_corresponding_tables TABLES not_standard
                                 STRUCTURE not_standard.
  DATA: progname LIKE sy-repid.
  DATA: BEGIN OF repcode OCCURS 10,
          line(72),
        END OF repcode.

  repcode-line = 'REPORT NEW_INFOTYPE_DATA.'.
  APPEND repcode.
  repcode-line = 'FORM DATA_DECLARATIONS.'.
  APPEND repcode.
  LOOP AT not_standard.
    CONCATENATE 'P' not_standard-infty INTO repcode-line.
    CONCATENATE 'DATA: ' repcode-line 'LIKE' repcode-line
                'OCCURS 10 WITH HEADER LINE.'
                INTO repcode-line SEPARATED BY space.
    APPEND repcode.
  ENDLOOP.
  repcode-line = 'ENDFORM.'.
  APPEND repcode.

  GENERATE SUBROUTINE POOL repcode NAME progname.
  PERFORM data_declarations IN PROGRAM (progname).



ENDFORM.                               " CREATE_CORRESPONDING_TABLES
*&---------------------------------------------------------------------*
*&      Form  IND_BEW_BASISBEZUEGE                          "XYA
*&---------------------------------------------------------------------*
FORM ind_bew_basisbezuege USING $pernr $begda $endda $lgart $betrg.

  CLEAR $betrg.

  IF  sw_ind_bew EQ no.
    CALL FUNCTION 'RP_FILL_WAGE_TYPE_TABLE'
         EXPORTING
             appli                        = 'E'
             begda                        = $begda
             endda                        = $endda
             infty                        = '0008'
*              OBJPS                        = P0008-OBJPS
             pernr                        = $pernr
*              SUBTY                        = P0008-SUBTY
         TABLES
*              PP0001                       = P0001
*              PP0008                       = P0008
             ppbwla                       = ppbwla       "output
         EXCEPTIONS
             error_at_indirect_evaluation = 1.

    IF sy-subrc <>  0.
      REFRESH ppbwla.
      CLEAR ppbwla.
      sw_ind_bew = yes.
      EXIT.
    ENDIF.

    LOOP AT ppbwla.
      SELECT * FROM t511                                    "#EC *
               WHERE lgart = ppbwla-lgart
               AND   molga = ppbwla-molga
               AND   begda <= ppbwla-endda
               AND   endda >= ppbwla-begda.
        EXIT.
      ENDSELECT.
      CHECK sy-subrc = 0.
      IF ppbwla-opken = 'A'.
        ppbwla-betrg = ppbwla-betrg * ( -1 ).
        MODIFY ppbwla.
      ENDIF.
    ENDLOOP.
  ENDIF.

  CHECK $lgart NE space.

  LOOP AT ppbwla WHERE lgart EQ $lgart.
    $betrg = ppbwla-betrg.
    EXIT.
  ENDLOOP.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  LGART_TEXT                                    "XYA
*&---------------------------------------------------------------------*
FORM lgart_text USING $lgart $text.

  SELECT SINGLE * FROM t512t WHERE sprsl EQ sy-langu
                             AND   molga EQ '01'
                             AND   lgart EQ $lgart.
  IF  sy-subrc NE 0.
    $text = $lgart.
  ELSE.
    $text = t512t-lgtxt.
  ENDIF.

ENDFORM.
