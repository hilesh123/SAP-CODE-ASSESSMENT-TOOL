* 4.6a
* XULAHRK044933 23031999  include function avera
* 4.0C
* XDOAHRK003754 10031998  Calcmolga = 99
* XDOAHRK000071 20011998  RPCFDC19 added
* YLHAHRK000132 13011998  Accruals included/TemSe data disabled
* XDOAHRK000070 18121997  include RPCEDX09 disabled
* XDOALRK066230 03121997  include rpcfdp09 added
* 4.0A
* ALRK028351 4.0A TODO: COMMON PART 25.07.1997
* XDOALRK013773 11061997  line-size expanded
* XDOALRK009801 26051997  new payroll log included
* QIHALRK005318 25041997  include RPCLIM09 new
* 3.1I
*               01071997  RPCALCX9 copied to HHKCALC0, lines marked 'HK'
* 3.1h
* XDOP30K130807 11021997  includes RPCBU200, RPCBU300, RPCBU400,
*                         RPCBU700, RPCTSDX0 substituded by RPCBU209,
*                         RPCBU309, RPCBU409, RPCBU709, RPCTSDX9
* XAIP30K129058 03021997  RPCPRA00 moved to international include
* xdop30k106690 11111996  new

*==========>  PAYROLL-ACCOUNTING-BASIC-PROGRAM - HONG KONG  <==========*
REPORT HHKCALC0 LINE-SIZE 132
                MESSAGE-ID PN                             "HK 10.7.1997
                USING DATABASE PNP.

* Country-Version Payroll T500L
* Attention: calcmolga changes in RPCINIX9: calcmolga = 99 !!!
DATA: CALCMOLGA LIKE T500L-MOLGA VALUE '27'.                       "xdo

TABLES: PERNR.

INCLUDE RPCPLOG0.

DATA: BEGIN OF COMMON PART  INFTY_TIME_EVAL ."ALRK028393
*ATA: BEGIN OF COMMON PART 'INFTY_TIME_EVAL'."ALRK028393
INCLUDE RPCIFT00.         " Infotypes general
DATA: END OF COMMON PART.

DATA: BEGIN OF COMMON PART INFTY_MASTER_DATA."ALRK028393
*ata: begin of common part 'INFTY_MASTER_DATA'."ALRK028393
  INCLUDE RPCIFT01.       " Infotypes general
DATA: END OF COMMON PART.

  INCLUDE PCIFTHK0.       " Infotypes Hong Kong
  INCLUDE RPCFDP09.        "selection screen def.
*---------------------------------------------------------------------*
*  Data-Definitions                                                   *
*---------------------------------------------------------------------*
INCLUDE RPCFTB00.         " ATAB-Tables general
  INCLUDE PCFTBHK0.       " ATAB-Tables Hong Kong                  "HK
* include rpcftbz0.       " ATAB-Tabels modifications

DATA: BEGIN OF COMMON PART SCHEMA."ALRK028393
*ata: begin of common part 'SCHEMA'."ALRK028393
INCLUDE RPC2PS00.         " Cluster of generated schemas
INCLUDE RPC2PT00.         " Cluster of generated schemas texts
DATA: END OF COMMON PART.

DATA:   BEGIN OF COMMON PART PAYROLL_RESULTS_1."ALRK028393
*ata:   begin of common part 'PAYROLL_RESULTS_1'."ALRK028393
* include pc2rxhk2.        " PCL2-Data Cluster RG general           "xdo
INCLUDE RPC2RX19.        " PCL2-Data Cluster RG general           "xdo
* include rpc2rxx0.         " PCL2-Data Cluster HK special country
INCLUDE PC2RXHK0.         " PCL2-Data Cluster HK - Hong Kong
DATA:   END OF COMMON PART.

INCLUDE PC2HZHK0.        " PCL2-Data Cluster HZ - Hong Kong

DATA:   BEGIN OF COMMON PART  PAYROLL_RESULTS_2 ."ALRK028393
*ATA:   BEGIN OF COMMON PART 'PAYROLL_RESULTS_2'."ALRK028393
INCLUDE RPC2RX02.         " PCL2-Data Cluster RG common with Cl. B2
DATA:   END OF COMMON PART.

INCLUDE RPPPXD00.         " Data-Definitions PCL1(2)-Buffer

DATA:   BEGIN OF COMMON PART BUFFER."ALRK028393
*ata:   begin of common part 'BUFFER'."ALRK028393
INCLUDE RPPPXD10.         " Data-Definitions PCL1(2)-Buffer
DATA:   END OF COMMON PART.

INCLUDE UP50QDAT.         " COMMON PART PSOPER for update task

DATA:   BEGIN OF COMMON PART CLUSTER_DIRECTORY."ALRK028393
*ata:   begin of common part 'CLUSTER_DIRECTORY'."ALRK028393
INCLUDE RPC2CD09.                                                  "xdo
DATA:   END OF COMMON PART.

INCLUDE RPCFDC10.         " internal table IT COMMON PART RPCALC_IT
INCLUDE RPCFDC30.         " field-symbols

DATA: BEGIN OF COMMON PART  OPERATION ."ALRK028393
*ATA: BEGIN OF COMMON PART 'OPERATION'."ALRK028393
INCLUDE RPCFOP00.
DATA: END OF COMMON PART.

DATA: BEGIN OF COMMON PART  TIME_RESULTS_1 ."ALRK028393
*ATA: BEGIN OF COMMON PART 'TIME_RESULTS_1'."ALRK028393
INCLUDE RPC2B201.
DATA: END OF COMMON PART.

DATA: BEGIN OF COMMON PART  DATA_TIME_EVAL ."ALRK028393
*ATA: BEGIN OF COMMON PART 'DATA_TIME_EVAL'."ALRK028393
INCLUDE RPTDAT00.         " common part otables, additional fields
DATA: END OF COMMON PART.

INCLUDE RPCEDD99.         " Parameter def. for CEDT                "xdo
INCLUDE RPCMF000.         " memory cluster f0 (form)
INCLUDE RPC4F100.
INCLUDE RPCFVP09.
*include rpcfdi00.         " RF-Interface Data
INCLUDE RPCFDC19.
INCLUDE RPCFDC09.         " Data general                           "xdo
INCLUDE PCFDCHK1.      " Hide parameters for export results to HZ   "HK

INCLUDE RPC1PC00.         " personal Calendar
INCLUDE RPC2ZL01.         " Key of Cluster Zl
INCLUDE PCFVPHK0.         " PCL2-Data spec.country prev.month
INCLUDE PCFDCHK0.         " Global data definitions Hong Kong       "HK
INCLUDE RPCFDA09.         " Accruals (Data)

DATA: BEGIN OF COMMON PART LOAN."ALRK028393
*ata: begin of common part 'LOAN'."ALRK028393
  INCLUDE RPCFDL00.       "data definition loan
DATA: END OF COMMON PART.

*INCLUDE RPCDVA00.        " Holiday (tables)
*INCLUDE RPCDDL00.        " Data LOAN new Cluster DL (tables)
INCLUDE RPCDL100.         " Data single incentive wages (tables)
INCLUDE RPCDG100.         " Data group incentive wages (tables)
INCLUDE RPCFPABS.
INCLUDE RPCLEC00.         " Daten Urlaubsabgeltung
*INCLUDE RPRDZ100.        " Data ZEIT for movement to 5.0
*INCLUDE RPCDTS00.        " PCL2-Data travelling expensens (tables)
*INCLUDE RPCDTE00.        " PCL2-Data travelling expensens (tables)
*INCLUDE RPRIDPRE.        " Data travelling expensens
*INCLUDE MP55RT00.        " Data travelling expensens
*INCLUDE RPC2SP00.        " PCL2-Data supplemental pay
*INCLUDE RPCSPD00.        " Data supplemental pay
*INCLUDE ZPCDATZ0.        " Data modifications

INCLUDE RPCFDCX4.         " data def. for arrears func.
INCLUDE RPCDBE00.         " Benefits general data

*---------------------------------------------------------------------*
*  Import/Export (memory)                                             *
*---------------------------------------------------------------------*
INCLUDE RPPPXI10.         " Import/Export (memory)

*---------------------------------------------------------------------*
*  Parameter for TemSe                                                *
*---------------------------------------------------------------------*
*include rpctsp00.
*include rpctsp01.

*---------------------------------------------------------------------*
*  Datenbeschreibung f r TemSe                                        *
*---------------------------------------------------------------------*
*include rpctsdx9.                                       "XDOP30K130807

*---------------------------------------------------------------------*
*  AT SELECTION SCREEN                                                *
*---------------------------------------------------------------------*
*include rpctsp02.         " AT SELECTION SCREEN

*---------------------------------------------------------------------*
*  Main-Routines                                                      *
*---------------------------------------------------------------------*
INCLUDE RPCHRT09.         " MAIN-ROUTINE: ASLOOP general
*include cpchrhk9.         " MAIN-ROUTINE: ASLOOP general
* include rpchrtx9.         " MAIN-ROUTINE: ASLOOP special country
INCLUDE PCHRTHK9.         " MAIN-ROUTINE: ASLOOP - Hong Kong        "HK
* include rpcasfx0.         " Functions for special country
*INCLUDE PCASFHK0.         " Functions for Hong Kong                "HK
INCLUDE ZCASFHK0.          "<<< SAPHK AF 30 Nov 99

* Memory import/export routines
INCLUDE PRMEMHK1.         " Data definition for memory import/export"HK
INCLUDE PCMEMHK0.         " memory import/export routines

INCLUDE RPCACC09.        " Accruals functions
* HK MPF/ORSO Contribution includes.
INCLUDE PCMCSHK1.         " Data definition for HK MPF/ORSO Contrib."HK
INCLUDE PCMCSHK0.         " Functions for HK MPF/ORSO Contribution. "HK
INCLUDE PCMCSHK2.         " Common Forms for HK MPF/ORSO Contrib.   "HK
INCLUDE PCMCSHK3.         " Operations for HK MPF/ORSO Contribution."HK

* HK MPF/ORSO Entitlement includes.
INCLUDE PCMESHK1.         " Data definition for HK MPF/ORSO Entitle."HK
INCLUDE PCMESHK0.         " Functions for HK MPF/ORSO Entitlement.  "HK
INCLUDE PCMESHK2.         " Common Forms for HK MPF/ORSO Entitle.   "HK

* HK EOY Payment includes.
INCLUDE PCMEPHK0.         " Data definition for Hong Kong EOY.      "HK
INCLUDE PCMEPHK1.         " Function for Hong Kong EOY.             "HK
INCLUDE PCMEPHK2.         " Operations for Hong Kong EOY.           "HK
INCLUDE PCMEPHK3.         " Common Forms for Hong Kong EOY.         "HK

* Tax functions for Hong Kong
INCLUDE PRMTFHK1.         " Tax functions (data declarations)       "HK
INCLUDE PCMTFHK0.         " Tax functions - p0345, hktax, hktxe     "HK
INCLUDE PCMTOHK1.         " Tax operations - trssi                  "HK

* USA Limits on deductions functionality
*nclude rpcftbu2.         " USA specific table definitions         "HK
*nclude rpcfdcu2.         " USA Data definition                    "HK
*nclude rpcmasu2.         " USA SPECIFIC FUNCTIONS                 "HK
*nclude rpctabu2.         " Routines to read USA specific tables   "HK

*                         " (Include will be generated)
INCLUDE RPCASI00.         " fill AS and initialization fields
INCLUDE RPCINI09.         " initialization general
* include rpcinix9.         " initialization for special country
INCLUDE PCINIHK9.         " initialization for Hong Kong           "HK
INCLUDE RPCEOSX0.         " EOS international
* include rpcrefx0.         " CLEARS und REFRESHS for special country
INCLUDE PCREFHK0.         " CLEARS und REFRESHS for Hong Kong      "HK
*                         " REFRESH's und CLEAR's - Period
INCLUDE RPCRPB00.         " Begin
* include rpcrp0x0.         " country special
INCLUDE PCRP0HK0.         " Hong Kong
INCLUDE RPCRPE00.         " End
*                         " REFRESH's und CLEAR's - Recalc
INCLUDE RPCRRB00.         " Begin
* include rpcrr0x0.         " country special
INCLUDE PCRR0HK0.         " Hong Kong
INCLUDE RPCRRE00.         " End

*include rpcmasu2.         "  us LIMITS
*---------------------------------------------------------------------*
*  SELECTION DATA                                                     *
*---------------------------------------------------------------------*
INCLUDE RPCGET00.         " SELECT general Data
INCLUDE RPCGETX9.         " SELECT Data International (general)    "xdo
* include rpcgetx0.       " SELECT Data for special country
* include zpcgetz0.       " SELECT Data modifications

*---------------------------------------------------------------------*
*  Modules for functions (AS)                                         *
*---------------------------------------------------------------------*
INCLUDE RPCMAS09.         " general modules AS-FUNCTIONS I         "xdo
INCLUDE RPCMAS19.         " general modules AS-FUNCTIONS II        "xdo
* include rpcmasx9.         " Modules AS-FUNCTIONS special country
INCLUDE PCMASHK9.         " Modules AS-FUNCTIONS - Hong Kong       "HK
* include rpcmasx0.       " Modules AS-FUNCTIONS for special country
INCLUDE RPCMIW00.         " modules AS-FUNCTIONS incentive wages
INCLUDE RPCMAODD.         " public service germany not active
INCLUDE RPCMA109.         " SUB-Routines RPCMASxx                  "xdo
INCLUDE RPCISS00.         " SUB-Routines / individual shift schedule
INCLUDE RPCABS10.         " SUB-Routines / absence valuation
INCLUDE RPCABSX0.         " Country-spec. abs. rout.; X --> T500L-RPLND!
INCLUDE RPCLEC10.         " Funktion Urlaubsabgeltung
* include rpclec1d.       " Funktion Urlaubsabgeltung deaktiv
INCLUDE RPCZA100.         " TIME-Modules AS-FUNCTIONS 1
* include rprza200.       " TIME-Modules AS-FUNCTIONS 2
* include rprza300.       " TIME-Modules AS-FUNCTIONS 3
* include rprmard1.       " Travelling expenses interface --> L + G
* include rprmard2.       " Travelling expenses interface --> RF
* include rprmard3.       " Travelling expenses interface --> RF differ.
* include rpcspr00.       " Supplemental pay
* include rprmad00.       " ModuleS AS-FUNCTIONS for LOAN

*---------------------------------------------------------------------*
* Loan
*---------------------------------------------------------------------*
INCLUDE RPCMAL00.         "loan activated

*---------------------------------------------------------------------*
* Arrears
*---------------------------------------------------------------------*
INCLUDE RPCARR09.       " priorities active                        "xdo
*include rpcarrx0.       " country specifics for arrears
INCLUDE PCARRHK0.       " country specifics for arrears

*---------------------------------------------------------------------*
*  Modules Benefits                                                   *
*---------------------------------------------------------------------*
INCLUDE RPCMBE00.         " Benefits international version

*---------------------------------------------------------------------*
* Limit on deduction
*---------------------------------------------------------------------*
INCLUDE RPCLIM09.       " Limits active

*---------------------------------------------------------------------*
*  Modules 'wage maintenance'                                         *
*---------------------------------------------------------------------*
INCLUDE RPCWMA00.         " WM  active

*---------------------------------------------------------------------*
*  Modules for control of rules (PC02)                                *
*---------------------------------------------------------------------*
INCLUDE RPCRGL00.         " RULES, Pnnnn-RULES (PREL-Infotypes)

*---------------------------------------------------------------------*
*  Modules for operations (PE02)                                      *
*---------------------------------------------------------------------*
INCLUDE RPCBOF00.         " operations                             "xdo
INCLUDE PCBOFHK0.         " OPERATIONS BEGIN-WHILE for Hong Kong
* include rpcboe00.       " OPERATIONS END-WHILE
INCLUDE RPCBU109.         " OPERATIONS SUB-Routines 1              "xdo
INCLUDE RPCBU209.         " OPERATIONS SUB-Routines 2    "XDOP30K130807
INCLUDE RPCBU309.         " OPERATIONS SUB-Routines 3                "!
INCLUDE RPCBU409.         " OPERATIONS SUB-Routines 4                "!
INCLUDE RPCBU500.         " OPERATIONS SUB-Routines 5 travelling expens.
INCLUDE RPCBU600.         " OPERATIONS SUB-Routines   incentive wages
*include rpcbu709.         " OPERATIONS SUB-Routines 7 interface RF   "!
INCLUDE RPCBUM00.         " OPERATION MEANV
INCLUDE h99cavera.         "function AVERA   "XULAHRK044933
*include rpcburx0.         " OPERATIONS SUB-Routines special country
INCLUDE PCBURHK0.         " OPERATIONS SUB-Routines - Hong Kong    "HK
INCLUDE RPCBURZ0.         " OPERATIONS modifications


INCLUDE RPCBUA09.         " Accruals operations
*---------------------------------------------------------------------*
*  Modules NET-calculation for a special country                      *
*---------------------------------------------------------------------*

* HK Payroll Common Functions includes.
INCLUDE PCMCFHK0.      " Common Functions for Hongkong Payroll   "HK

* HK Payroll Termination Payments includes.
* include prmtphk1.    " Date definition for HK Termination payments "HK
INCLUDE PCMTPHK0.      " Function for Hongkong Termination payments "HK
INCLUDE PCMTPHK1.      " Operation for Hongkong Termination payments "HK
INCLUDE PRMTPHK0.      " Common Forms for HK Termination payments "HK

* include rprmsvx0.       " e.g. social insurance routines
* include rpcmsvx0.       " Functions social insurance
* include rpcmsvx1.       " Operations social insurance

* include rprmstx0.       " e.g. taxe routines
* include rpcmstx0.       " Functions taxe
* include rpcmstx1.       " Operations taxe

*---------------------------------------------------------------------*
*  Automatical generation of wage types                               *
*---------------------------------------------------------------------*
* include rprtlg00.       " T510S-CONTROL 1. Teil
* include rprtlr00.       " T510S-CONTROL 2. Teil (BDE)

*---------------------------------------------------------------------*
*  SUB-Routines                                                       *
*---------------------------------------------------------------------*
INCLUDE RPCUP109.         " SUB-Routines 1
INCLUDE RPCPR109.         " PRINT 1 DATA PCL2
* include rpcpr1x0.         " PRINT 1 DATA PCL2 for special country
INCLUDE PCPR1HK0.         " PRINT 1 DATA PCL2 for Hong Kong
*INCLUDE RPCPRA00.         " PRINT DATA PCL2 for Arrears  "XAIP30K129058
* INCLUDE RPRPR1X1.       " PRINT 1 e.g. for TAXE etc.
* INCLUDE ZPCPR1Z0.       " PRINT 1 modifications
INCLUDE RPCPR200.         " PRINT 2 DATA general
INCLUDE RPCPR210.         " PRINT 2 for exports of time-tables
* INCLUDE RPRPR300.       " PRINT 3 dynamical test-routines
* INCLUDE RPRPRR00.       " PRINT 3 Sub-routines RPRPR300
INCLUDE RPCPR400.         " PRINT 4 Persoenlicher Kalender
INCLUDE RPCPR500.                                                  "xdo

INCLUDE RPCTAB09.         " READ ATAB-tables general               "xdo
* INCLUDE RPCTABX0.       " READ ATAB-tables for special country
* INCLUDE ZPCTABZ0.       " READ ATAB-tables modifications

* INCLUDE RPRMPK00.       " personal calendar
* INCLUDE RPRMPK10.       " personal calendar
* INCLUDE RPRMPK20.       " personal calendar

INCLUDE RPCTOP00.         " TOP-OF-PAGE   GENERAL CONTROL
* INCLUDE ZPCTOPZ0.       " TOP-OF-PAGE   modifications
* include rpctopx0.         " TOP-OF-PAGE   special country
INCLUDE PCTOPHK0.         " TOP-OF-PAGE   Hong Kong                "HK
* INCLUDE RPRTOPXR.       " TOP-OF-PAGE   travelling expensens

INCLUDE RPCTOF00.         " HEADER TABLES PCL2
INCLUDE RPCTOF10.         " OTHER HEADER
* INCLUDE RPRTOFX0.       " HEADER TABLES PCL2 special country
* INCLUDE RPRTOFXR.       " TOP-OF-PAGE travelling expensens
* INCLUDE ZPCTOFZ0.       " TOP-OF-PAGE modifications

INCLUDE RPCPOS00.         " POSITION GENERAL
* include rpcposx0.         " POSITION for special country
INCLUDE PCPOSHK0.         " POSITION for Hong Kong
* INCLUDE RPRPOSR0.       " POSITION travelling expensens

* INCLUDE RPMTAG00.       " Sub-routines: last day in month

* INCLUDE ZPCLIBZ0.       " Sub-routines for modifications

*---------------------------------------------------------------------*
* Subroutines for external call of RPCEDTx0                           *
*---------------------------------------------------------------------*
*include rpcedx09.         " ext.call of CEDTx0                     "xdo

*---------------------------------------------------------------------*
* Subroutines CD-Manager and Cluster buffer                           *
*---------------------------------------------------------------------*
INCLUDE RPCMGR09.         " Cluster Directory Manager              "xdo
INCLUDE RPPPXM00.         " Module PCL1(2)-buffer
INCLUDE RPPPDR00.         " DELETE_REQUEST

*---------------------------------------------------------------------*
* Data definition and subroutine for Features (Merkmale)              *
*---------------------------------------------------------------------*
INCLUDE RPUMKC00.
INCLUDE RPCLG000.
*&---------------------------------------------------------------------*
*&      Form  FUBENTR_1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM FUBENTR_1.
  call function 'HR_BEN_PAY_TRANS_EXTERNAL_DATA'
       exporting
            pernr         = pernr-pernr
            aper          = aper
            as            = as
            calc_currency = calc_currency
       importing
            subrc         = ben_subrc
       tables
            pp0170        = p0170
            it            = it
            bentab        = bentab
            obentab       = obentab
            error_table   = ben_error_table.
*
  if ben_subrc ne 0.
    call function 'HR_BEN_PAY_HANDLE_ERROR'
         tables
              error_table = ben_error_table.
  endif.
*


ENDFORM.                    " FUBENTR
