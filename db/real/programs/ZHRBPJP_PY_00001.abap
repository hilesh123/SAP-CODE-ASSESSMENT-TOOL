*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PY_00001
*&
*&---------------------------------------------------------------------*
*& ####################
*& ###    #YUTAKA TAKAJITSUKO
*& ####  #2003/12/19
*& ####  #
*& ####  #
*&---------------------------------------------------------------------*
*& ####&
*&    #########################
*&    ################
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2003/12/19              Y.TAKAJITSUKO
*& #001  2004/08/03  VISK900098  C.KAGUCHI ############
*&                                         ##########
*& #002  2004/08/30  VISK900157  S.HABU    #############
*&                                         ############
*& #003  2004/08/30  VISK900098  Y.MACHIDA ######
*& #004  2005/02/24  VISK900497  A.HANZAWA #############
*&                                         ######
*& #005  2005/10/17  VISK900748  Y.ISHII   ########
*& #101  2005/10/01  VISK900691  Y.ISHII   Unicode##
*&---------------------------------------------------------------------*
REPORT ZHRBPJP_PY_00001 NO STANDARD PAGE HEADING
                        LINE-SIZE 170
                        LINE-COUNT 58.

************************************************************************
* ## INCLUDE ##
************************************************************************

** ##########
INCLUDE : RPCFTB00,          "##########
          RPPPXD00,          "PCL1 PCL2 ######/######
          RPC2CD09,          "##### - #### CD
          RPPPXD10,          "PCL1#PCL2################
          RPC2RJJ0,          "####RJ#######
          RPC2YJJ1.          "####YJ##### (###)

************************************************************************
*  ######
************************************************************************

*&---------------------------------*
* ####### ##
*----------------------------------*

***** START(#003) DEL: 2004/08/30 Y.MACHIDA
*INFOTYPES : 0000 MODE N,                   " #######
*            0001 MODE N,                   " ####
*            0002,                          " #######
*            0027,                          " ########
*            0388.                          " #######
***** E N D(#003) DEL: 2004/08/30 Y.MACHIDA

***** START(#003) ADD: 2004/08/30 Y.MACHIDA
INFOTYPES : 0000,                          " #######
            0001,                          " ####
            0002,                          " #######
            0027,                          " ########
            0388.                          " #######
***** E N D(#003) ADD: 2004/08/30 Y.MACHIDA

*&---------------------------------*
* ######## ##
*----------------------------------*
TABLES : PERNR.                            " HR #######
NODES  : PERAS.

*&---------------------------------*
* ###### ###
*----------------------------------*
* ####
TYPES: BEGIN OF TYP_COMMON,
         PERNR      TYPE PERNR-PERNR,            " #####
         ENAME      TYPE P0001-ENAME,            " ##
         PAYDT      TYPE PC202-PAYDT,            " ###
         GESCH      TYPE P0002-GESCH,            " ##
         GBDAT      TYPE P0002-GBDAT,            " ####
         HIRDT      TYPE SY-DATUM,               " ###
         FIRDT      TYPE P0000-BEGDA,            " ###
         BUKRS      TYPE P0001-BUKRS,            " #####
         BUTXT      TYPE T001-BUTXT,             " #######
         KOSTL      TYPE P0001-KOSTL,            " #####
         LTEXT      TYPE CSKT-LTEXT,             " #######
         ORGEH      TYPE P0001-ORGEH,            " ######
         STEXT      TYPE HRP1000-STEXT,          " ########
         WERKS      TYPE P0001-WERKS,            " ####
         NAME1      TYPE T500P-NAME1,            " ######
         BTRTL      TYPE P0001-BTRTL,            " ######
         BTEXT      TYPE T001P-BTEXT,            " ########
         PERSG      TYPE P0001-PERSG,            " #####
         PTEXT      TYPE T501T-PTEXT,            " #######
         PERSK      TYPE P0001-PERSK,            " ####
         SIKYU      TYPE T503T-PTEXT,            " ######
         UMEID      TYPE C,                      " #####
         UMTXT      TYPE T5J04-STEXT,            " #######
         DEDID      TYPE C,                      " #######
       END   OF TYP_COMMON.

*######
TYPES: BEGIN OF TYP_RT_KYUYO,
         RT001B(11)   TYPE P,             " ##/#
         RT001A       TYPE PC207-ANZHL,   " ##
         RT002B(11)   TYPE P,             " ##/#
         RT002A       TYPE PC207-ANZHL,   " ##
         RT003B(11)   TYPE P,             " ##/#
         RT003A       TYPE PC207-ANZHL,   " ##
         RT004B(11)   TYPE P,             " ##/#
         RT004A       TYPE PC207-ANZHL,   " ##
         RT005B(11)   TYPE P,             " ##/#
         RT005A       TYPE PC207-ANZHL,   " ##
         RT006B(11)   TYPE P,             " ##/#
         RT006A       TYPE PC207-ANZHL,   " ##
         RT007B(11)   TYPE P,             " ##/#
         RT007A       TYPE PC207-ANZHL,   " ##
         RT008B(11)   TYPE P,             " ##/#
         RT008A       TYPE PC207-ANZHL,   " ##
         RT009B(11)   TYPE P,             " ##/#
         RT009A       TYPE PC207-ANZHL,   " ##
         RT010B(11)   TYPE P,             " ##/#
         RT010A       TYPE PC207-ANZHL,   " ##
         RT011B(11)   TYPE P,             " ##/#
         RT011A       TYPE PC207-ANZHL,   " ##
         RT012B(11)   TYPE P,             " ##/#
         RT012A       TYPE PC207-ANZHL,   " ##
         RT013B(11)   TYPE P,             " ##/#
         RT013A       TYPE PC207-ANZHL,   " ##
         RT014B(11)   TYPE P,             " ##/#
         RT014A       TYPE PC207-ANZHL,   " ##
         RT015B(11)   TYPE P,             " ##/#
         RT015A       TYPE PC207-ANZHL,   " ##
         RT016B(11)   TYPE P,             " ##/#
         RT016A       TYPE PC207-ANZHL,   " ##
         RT017B(11)   TYPE P,             " ##/#
         RT017A       TYPE PC207-ANZHL,   " ##
         RT018B(11)   TYPE P,             " ##/#
         RT018A       TYPE PC207-ANZHL,   " ##
         RT019B(11)   TYPE P,             " ##/#
         RT019A       TYPE PC207-ANZHL,   " ##
         RT020B(11)   TYPE P,             " ##/#
         RT020A       TYPE PC207-ANZHL,   " ##
         RT021B(11)   TYPE P,             " ##/#
         RT021A       TYPE PC207-ANZHL,   " ##
         RT022B(11)   TYPE P,             " ##/#
         RT022A       TYPE PC207-ANZHL,   " ##
         RT023B(11)   TYPE P,             " ##/#
         RT023A       TYPE PC207-ANZHL,   " ##
         RT024B(11)   TYPE P,             " ##/#
         RT024A       TYPE PC207-ANZHL,   " ##
         RT025B(11)   TYPE P,             " ##/#
         RT025A       TYPE PC207-ANZHL,   " ##
         RT026B(11)   TYPE P,             " ##/#
         RT026A       TYPE PC207-ANZHL,   " ##
         RT027B(11)   TYPE P,             " ##/#
         RT027A       TYPE PC207-ANZHL,   " ##
         RT028B(11)   TYPE P,             " ##/#
         RT028A       TYPE PC207-ANZHL,   " ##
         RT029B(11)   TYPE P,             " ##/#
         RT029A       TYPE PC207-ANZHL,   " ##
         RT030B(11)   TYPE P,             " ##/#
         RT030A       TYPE PC207-ANZHL,   " ##
         RT031B(11)   TYPE P,             " ##/#
         RT031A       TYPE PC207-ANZHL,   " ##
         RT032B(11)   TYPE P,             " ##/#
         RT032A       TYPE PC207-ANZHL,   " ##
         RT033B(11)   TYPE P,             " ##/#
         RT033A       TYPE PC207-ANZHL,   " ##
         RT034B(11)   TYPE P,             " ##/#
         RT034A       TYPE PC207-ANZHL,   " ##
         RT035B(11)   TYPE P,             " ##/#
         RT035A       TYPE PC207-ANZHL,   " ##
         RT036B(11)   TYPE P,             " ##/#
         RT036A       TYPE PC207-ANZHL,   " ##
         RT037B(11)   TYPE P,             " ##/#
         RT037A       TYPE PC207-ANZHL,   " ##
         RT038B(11)   TYPE P,             " ##/#
         RT038A       TYPE PC207-ANZHL,   " ##
         RT039B(11)   TYPE P,             " ##/#
         RT039A       TYPE PC207-ANZHL,   " ##
         RT040B(11)   TYPE P,             " ##/#
         RT040A       TYPE PC207-ANZHL,   " ##
         RT041B(11)   TYPE P,             " ##/#
         RT041A       TYPE PC207-ANZHL,   " ##
         RT042B(11)   TYPE P,             " ##/#
         RT042A       TYPE PC207-ANZHL,   " ##
         RT043B(11)   TYPE P,             " ##/#
         RT043A       TYPE PC207-ANZHL,   " ##
         RT044B(11)   TYPE P,             " ##/#
         RT044A       TYPE PC207-ANZHL,   " ##
         RT045B(11)   TYPE P,             " ##/#
         RT045A       TYPE PC207-ANZHL,   " ##
         RT046B(11)   TYPE P,             " ##/#
         RT046A       TYPE PC207-ANZHL,   " ##
         RT047B(11)   TYPE P,             " ##/#
         RT047A       TYPE PC207-ANZHL,   " ##
         RT048B(11)   TYPE P,             " ##/#
         RT048A       TYPE PC207-ANZHL,   " ##
         RT049B(11)   TYPE P,             " ##/#
         RT049A       TYPE PC207-ANZHL,   " ##
         RT050B(11)   TYPE P,             " ##/#
         RT050A       TYPE PC207-ANZHL,   " ##
         RT051B(11)   TYPE P,             " ##/#
         RT051A       TYPE PC207-ANZHL,   " ##
         RT052B(11)   TYPE P,             " ##/#
         RT052A       TYPE PC207-ANZHL,   " ##
         RT053B(11)   TYPE P,             " ##/#
         RT053A       TYPE PC207-ANZHL,   " ##
         RT054B(11)   TYPE P,             " ##/#
         RT054A       TYPE PC207-ANZHL,   " ##
         RT055B(11)   TYPE P,             " ##/#
         RT055A       TYPE PC207-ANZHL,   " ##
         RT056B(11)   TYPE P,             " ##/#
         RT056A       TYPE PC207-ANZHL,   " ##
         RT057B(11)   TYPE P,             " ##/#
         RT057A       TYPE PC207-ANZHL,   " ##
         RT058B(11)   TYPE P,             " ##/#
         RT058A       TYPE PC207-ANZHL,   " ##
         RT059B(11)   TYPE P,             " ##/#
         RT059A       TYPE PC207-ANZHL,   " ##
         RT060B(11)   TYPE P,             " ##/#
         RT060A       TYPE PC207-ANZHL,   " ##
         RT061B(11)   TYPE P,             " ##/#
         RT061A       TYPE PC207-ANZHL,   " ##
         RT062B(11)   TYPE P,             " ##/#
         RT062A       TYPE PC207-ANZHL,   " ##
         RT063B(11)   TYPE P,             " ##/#
         RT063A       TYPE PC207-ANZHL,   " ##
         RT064B(11)   TYPE P,             " ##/#
         RT064A       TYPE PC207-ANZHL,   " ##
         RT065B(11)   TYPE P,             " ##/#
         RT065A       TYPE PC207-ANZHL,   " ##
         RT066B(11)   TYPE P,             " ##/#
         RT066A       TYPE PC207-ANZHL,   " ##
         RT067B(11)   TYPE P,             " ##/#
         RT067A       TYPE PC207-ANZHL,   " ##
         RT068B(11)   TYPE P,             " ##/#
         RT068A       TYPE PC207-ANZHL,   " ##
         RT069B(11)   TYPE P,             " ##/#
         RT069A       TYPE PC207-ANZHL,   " ##
         RT070B(11)   TYPE P,             " ##/#
         RT070A       TYPE PC207-ANZHL,   " ##
         RT071B(11)   TYPE P,             " ##/#
         RT071A       TYPE PC207-ANZHL,   " ##
         RT072B(11)   TYPE P,             " ##/#
         RT072A       TYPE PC207-ANZHL,   " ##
         RT073B(11)   TYPE P,             " ##/#
         RT073A       TYPE PC207-ANZHL,   " ##
         RT074B(11)   TYPE P,             " ##/#
         RT074A       TYPE PC207-ANZHL,   " ##
         RT075B(11)   TYPE P,             " ##/#
         RT075A       TYPE PC207-ANZHL,   " ##
         RT076B(11)   TYPE P,             " ##/#
         RT076A       TYPE PC207-ANZHL,   " ##
         RT077B(11)   TYPE P,             " ##/#
         RT077A       TYPE PC207-ANZHL,   " ##
         RT078B(11)   TYPE P,             " ##/#
         RT078A       TYPE PC207-ANZHL,   " ##
         RT079B(11)   TYPE P,             " ##/#
         RT079A       TYPE PC207-ANZHL,   " ##
         RT080B(11)   TYPE P,             " ##/#
         RT080A       TYPE PC207-ANZHL,   " ##
         RT081B(11)   TYPE P,             " ##/#
         RT081A       TYPE PC207-ANZHL,   " ##
         RT082B(11)   TYPE P,             " ##/#
         RT082A       TYPE PC207-ANZHL,   " ##
         RT083B(11)   TYPE P,             " ##/#
         RT083A       TYPE PC207-ANZHL,   " ##
         RT084B(11)   TYPE P,             " ##/#
         RT084A       TYPE PC207-ANZHL,   " ##
         RT085B(11)   TYPE P,             " ##/#
         RT085A       TYPE PC207-ANZHL,   " ##
         RT086B(11)   TYPE P,             " ##/#
         RT086A       TYPE PC207-ANZHL,   " ##
         RT087B(11)   TYPE P,             " ##/#
         RT087A       TYPE PC207-ANZHL,   " ##
         RT088B(11)   TYPE P,             " ##/#
         RT088A       TYPE PC207-ANZHL,   " ##
         RT089B(11)   TYPE P,             " ##/#
         RT089A       TYPE PC207-ANZHL,   " ##
         RT090B(11)   TYPE P,             " ##/#
         RT090A       TYPE PC207-ANZHL,   " ##
         RT091B(11)   TYPE P,             " ##/#
         RT091A       TYPE PC207-ANZHL,   " ##
         RT092B(11)   TYPE P,             " ##/#
         RT092A       TYPE PC207-ANZHL,   " ##
         RT093B(11)   TYPE P,             " ##/#
         RT093A       TYPE PC207-ANZHL,   " ##
         RT094B(11)   TYPE P,             " ##/#
         RT094A       TYPE PC207-ANZHL,   " ##
         RT095B(11)   TYPE P,             " ##/#
         RT095A       TYPE PC207-ANZHL,   " ##
         RT096B(11)   TYPE P,             " ##/#
         RT096A       TYPE PC207-ANZHL,   " ##
         RT097B(11)   TYPE P,             " ##/#
         RT097A       TYPE PC207-ANZHL,   " ##
         RT098B(11)   TYPE P,             " ##/#
         RT098A       TYPE PC207-ANZHL,   " ##
         RT099B(11)   TYPE P,             " ##/#
         RT099A       TYPE PC207-ANZHL,   " ##
         RT100B(11)   TYPE P,             " ##/#
         RT100A       TYPE PC207-ANZHL,   " ##
         RT101B(11)   TYPE P,             " ##/#
         RT101A       TYPE PC207-ANZHL,   " ##
         RT102B(11)   TYPE P,             " ##/#
         RT102A       TYPE PC207-ANZHL,   " ##
         RT103B(11)   TYPE P,             " ##/#
         RT103A       TYPE PC207-ANZHL,   " ##
         RT104B(11)   TYPE P,             " ##/#
         RT104A       TYPE PC207-ANZHL,   " ##
         RT105B(11)   TYPE P,             " ##/#
         RT105A       TYPE PC207-ANZHL,   " ##
         RT106B(11)   TYPE P,             " ##/#
         RT106A       TYPE PC207-ANZHL,   " ##
         RT107B(11)   TYPE P,             " ##/#
         RT107A       TYPE PC207-ANZHL,   " ##
         RT108B(11)   TYPE P,             " ##/#
         RT108A       TYPE PC207-ANZHL,   " ##
         RT109B(11)   TYPE P,             " ##/#
         RT109A       TYPE PC207-ANZHL,   " ##
         RT110B(11)   TYPE P,             " ##/#
         RT110A       TYPE PC207-ANZHL,   " ##
         RT111B(11)   TYPE P,             " ##/#
         RT111A       TYPE PC207-ANZHL,   " ##
         RT112B(11)   TYPE P,             " ##/#
         RT112A       TYPE PC207-ANZHL,   " ##
         RT113B(11)   TYPE P,             " ##/#
         RT113A       TYPE PC207-ANZHL,   " ##
         RT114B(11)   TYPE P,             " ##/#
         RT114A       TYPE PC207-ANZHL,   " ##
         RT115B(11)   TYPE P,             " ##/#
         RT115A       TYPE PC207-ANZHL,   " ##
         RT116B(11)   TYPE P,             " ##/#
         RT116A       TYPE PC207-ANZHL,   " ##
         RT117B(11)   TYPE P,             " ##/#
         RT117A       TYPE PC207-ANZHL,   " ##
         RT118B(11)   TYPE P,             " ##/#
         RT118A       TYPE PC207-ANZHL,   " ##
         RT119B(11)   TYPE P,             " ##/#
         RT119A       TYPE PC207-ANZHL,   " ##
         RT120B(11)   TYPE P,             " ##/#
         RT120A       TYPE PC207-ANZHL,   " ##
         RT121B(11)   TYPE P,             " ##/#
         RT121A       TYPE PC207-ANZHL,   " ##
         RT122B(11)   TYPE P,             " ##/#
         RT122A       TYPE PC207-ANZHL,   " ##
         RT123B(11)   TYPE P,             " ##/#
         RT123A       TYPE PC207-ANZHL,   " ##
         RT124B(11)   TYPE P,             " ##/#
         RT124A       TYPE PC207-ANZHL,   " ##
         RT125B(11)   TYPE P,             " ##/#
         RT125A       TYPE PC207-ANZHL,   " ##
         RT126B(11)   TYPE P,             " ##/#
         RT126A       TYPE PC207-ANZHL,   " ##
         RT127B(11)   TYPE P,             " ##/#
         RT127A       TYPE PC207-ANZHL,   " ##
         RT128B(11)   TYPE P,             " ##/#
         RT128A       TYPE PC207-ANZHL,   " ##
         RT129B(11)   TYPE P,             " ##/#
         RT129A       TYPE PC207-ANZHL,   " ##
         RT130B(11)   TYPE P,             " ##/#
         RT130A       TYPE PC207-ANZHL,   " ##
         RT131B(11)   TYPE P,             " ##/#
         RT131A       TYPE PC207-ANZHL,   " ##
         RT132B(11)   TYPE P,             " ##/#
         RT132A       TYPE PC207-ANZHL,   " ##
         RT133B(11)   TYPE P,             " ##/#
         RT133A       TYPE PC207-ANZHL,   " ##
         RT134B(11)   TYPE P,             " ##/#
         RT134A       TYPE PC207-ANZHL,   " ##
         RT135B(11)   TYPE P,             " ##/#
         RT135A       TYPE PC207-ANZHL,   " ##
         RT136B(11)   TYPE P,             " ##/#
         RT136A       TYPE PC207-ANZHL,   " ##
         RT137B(11)   TYPE P,             " ##/#
         RT137A       TYPE PC207-ANZHL,   " ##
         RT138B(11)   TYPE P,             " ##/#
         RT138A       TYPE PC207-ANZHL,   " ##
         RT139B(11)   TYPE P,             " ##/#
         RT139A       TYPE PC207-ANZHL,   " ##
         RT140B(11)   TYPE P,             " ##/#
         RT140A       TYPE PC207-ANZHL,   " ##
         RT141B(11)   TYPE P,             " ##/#
         RT141A       TYPE PC207-ANZHL,   " ##
         RT142B(11)   TYPE P,             " ##/#
         RT142A       TYPE PC207-ANZHL,   " ##
         RT143B(11)   TYPE P,             " ##/#
         RT143A       TYPE PC207-ANZHL,   " ##
         RT144B(11)   TYPE P,             " ##/#
         RT144A       TYPE PC207-ANZHL,   " ##
         RT145B(11)   TYPE P,             " ##/#
         RT145A       TYPE PC207-ANZHL,   " ##
         RT146B(11)   TYPE P,             " ##/#
         RT146A       TYPE PC207-ANZHL,   " ##
         RT147B(11)   TYPE P,             " ##/#
         RT147A       TYPE PC207-ANZHL,   " ##
         RT148B(11)   TYPE P,             " ##/#
         RT148A       TYPE PC207-ANZHL,   " ##
         RT149B(11)   TYPE P,             " ##/#
         RT149A       TYPE PC207-ANZHL,   " ##
         RT150B(11)   TYPE P,             " ##/#
         RT150A       TYPE PC207-ANZHL,   " ##
         RT151B(11)   TYPE P,             " ##/#
         RT151A       TYPE PC207-ANZHL,   " ##
         RT152B(11)   TYPE P,             " ##/#
         RT152A       TYPE PC207-ANZHL,   " ##
         RT153B(11)   TYPE P,             " ##/#
         RT153A       TYPE PC207-ANZHL,   " ##
         RT154B(11)   TYPE P,             " ##/#
         RT154A       TYPE PC207-ANZHL,   " ##
         RT155B(11)   TYPE P,             " ##/#
         RT155A       TYPE PC207-ANZHL,   " ##
         RT156B(11)   TYPE P,             " ##/#
         RT156A       TYPE PC207-ANZHL,   " ##
         RT157B(11)   TYPE P,             " ##/#
         RT157A       TYPE PC207-ANZHL,   " ##
         RT158B(11)   TYPE P,             " ##/#
         RT158A       TYPE PC207-ANZHL,   " ##
         RT159B(11)   TYPE P,             " ##/#
         RT159A       TYPE PC207-ANZHL,   " ##
         RT160B(11)   TYPE P,             " ##/#
         RT160A       TYPE PC207-ANZHL,   " ##
         RT161B(11)   TYPE P,             " ##/#
         RT161A       TYPE PC207-ANZHL,   " ##
         RT162B(11)   TYPE P,             " ##/#
         RT162A       TYPE PC207-ANZHL,   " ##
         RT163B(11)   TYPE P,             " ##/#
         RT163A       TYPE PC207-ANZHL,   " ##
         RT164B(11)   TYPE P,             " ##/#
         RT164A       TYPE PC207-ANZHL,   " ##
         RT165B(11)   TYPE P,             " ##/#
         RT165A       TYPE PC207-ANZHL,   " ##
         RT166B(11)   TYPE P,             " ##/#
         RT166A       TYPE PC207-ANZHL,   " ##
         RT167B(11)   TYPE P,             " ##/#
         RT167A       TYPE PC207-ANZHL,   " ##
         RT168B(11)   TYPE P,             " ##/#
         RT168A       TYPE PC207-ANZHL,   " ##
         RT169B(11)   TYPE P,             " ##/#
         RT169A       TYPE PC207-ANZHL,   " ##
         RT170B(11)   TYPE P,             " ##/#
         RT170A       TYPE PC207-ANZHL,   " ##
         RT171B(11)   TYPE P,             " ##/#
         RT171A       TYPE PC207-ANZHL,   " ##
         RT172B(11)   TYPE P,             " ##/#
         RT172A       TYPE PC207-ANZHL,   " ##
         RT173B(11)   TYPE P,             " ##/#
         RT173A       TYPE PC207-ANZHL,   " ##
         RT174B(11)   TYPE P,             " ##/#
         RT174A       TYPE PC207-ANZHL,   " ##
         RT175B(11)   TYPE P,             " ##/#
         RT175A       TYPE PC207-ANZHL,   " ##
         RT176B(11)   TYPE P,             " ##/#
         RT176A       TYPE PC207-ANZHL,   " ##
         RT177B(11)   TYPE P,             " ##/#
         RT177A       TYPE PC207-ANZHL,   " ##
         RT178B(11)   TYPE P,             " ##/#
         RT178A       TYPE PC207-ANZHL,   " ##
         RT179B(11)   TYPE P,             " ##/#
         RT179A       TYPE PC207-ANZHL,   " ##
         RT180B(11)   TYPE P,             " ##/#
         RT180A       TYPE PC207-ANZHL,   " ##
         RT181B(11)   TYPE P,             " ##/#
         RT181A       TYPE PC207-ANZHL,   " ##
         RT182B(11)   TYPE P,             " ##/#
         RT182A       TYPE PC207-ANZHL,   " ##
         RT183B(11)   TYPE P,             " ##/#
         RT183A       TYPE PC207-ANZHL,   " ##
         RT184B(11)   TYPE P,             " ##/#
         RT184A       TYPE PC207-ANZHL,   " ##
         RT185B(11)   TYPE P,             " ##/#
         RT185A       TYPE PC207-ANZHL,   " ##
         RT186B(11)   TYPE P,             " ##/#
         RT186A       TYPE PC207-ANZHL,   " ##
         RT187B(11)   TYPE P,             " ##/#
         RT187A       TYPE PC207-ANZHL,   " ##
         RT188B(11)   TYPE P,             " ##/#
         RT188A       TYPE PC207-ANZHL,   " ##
         RT189B(11)   TYPE P,             " ##/#
         RT189A       TYPE PC207-ANZHL,   " ##
         RT190B(11)   TYPE P,             " ##/#
         RT190A       TYPE PC207-ANZHL,   " ##
         RT191B(11)   TYPE P,             " ##/#
         RT191A       TYPE PC207-ANZHL,   " ##
         RT192B(11)   TYPE P,             " ##/#
         RT192A       TYPE PC207-ANZHL,   " ##
         RT193B(11)   TYPE P,             " ##/#
         RT193A       TYPE PC207-ANZHL,   " ##
         RT194B(11)   TYPE P,             " ##/#
         RT194A       TYPE PC207-ANZHL,   " ##
         RT195B(11)   TYPE P,             " ##/#
         RT195A       TYPE PC207-ANZHL,   " ##
         RT196B(11)   TYPE P,             " ##/#
         RT196A       TYPE PC207-ANZHL,   " ##
         RT197B(11)   TYPE P,             " ##/#
         RT197A       TYPE PC207-ANZHL,   " ##
         RT198B(11)   TYPE P,             " ##/#
         RT198A       TYPE PC207-ANZHL,   " ##
         RT199B(11)   TYPE P,             " ##/#
         RT199A       TYPE PC207-ANZHL,   " ##
         RT200B(11)   TYPE P,             " ##/#
         RT200A       TYPE PC207-ANZHL,   " ##
END OF TYP_RT_KYUYO.

* #######
TYPES: BEGIN OF TYP_PART_NENCHO,
         TXTID      TYPE PC265-TXTID,            " ####(####)
         TXTYT      TYPE T5J87-TXTYT,            " ######
         YEAID      TYPE PC265-YEAID,            " ######
         TD1ID      TYPE PC265-TD1ID,            " ###(##)
         TD2ID      TYPE PC265-TD2ID,            " ###(##)
         TD3ID      TYPE PC265-TD3ID,            " ##/#(##)
         TD4ID      TYPE PC265-TD4ID,            " ####(##)
         HGFNM      TYPE N,                      " #######
         OTHNM(2)   TYPE N,                      " #######
         OLDNM(2)   TYPE N,                      " ######
         DOFNM(2)   TYPE N,                      " ########
         TFUNM(2)   TYPE N,                      " ######
         ISFNM(2)   TYPE N,                      " #########
         TSFNM(2)   TYPE N,                      " #########
         DTSNM(2)   TYPE N,                      " ##########
       END   OF TYP_PART_NENCHO.

* ######
TYPES: BEGIN OF TYP_PART_BANK,
         BANKL      TYPE PC209-BANKL,            " #####
         BANKA      TYPE BNKA-BANKA,             " #######
         BRNCH      TYPE BNKA-BRNCH,             " ########
         BKONT      TYPE PC209-BKONT,            " ######
         BKOTX(20)  TYPE C,                      " ########
         BANKN      TYPE PC209-BANKN,            " ####
         EMFTX      TYPE PC209-EMFTX,            " ####
         BETRG(11)  TYPE P,                      " #####
       END   OF TYP_PART_BANK.

* ##########
TYPES: BEGIN OF TYP_KYUYO.
INCLUDE TYPE TYP_COMMON.              " ####
INCLUDE TYPE TYP_RT_KYUYO.            " ######
TYPES: END   OF TYP_KYUYO.


* ########
TYPES: BEGIN OF TYP_NENCHO.
INCLUDE TYPE TYP_COMMON.             " ####
INCLUDE TYPE TYP_PART_NENCHO.        " ######
INCLUDE TYPE TYP_RT_KYUYO.           " ######
TYPES: END   OF TYP_NENCHO.

* ########
TYPES: BEGIN OF TYP_BANK.
INCLUDE TYPE TYP_COMMON.             " ####
INCLUDE TYPE TYP_PART_BANK.          " ######
TYPES: END   OF TYP_BANK.

***** Start(#001) DEL: 2004/08/03 C.KAGUCHI
* ######DL####
*TYPES: BEGIN OF TYP_BASE,
*         OUTLV(3)  TYPE  N,            " ###
*         RENBN(2)  TYPE  N,            " ##
*         LGART     TYPE  T512W-LGART,  " #######
*         UNTWT     TYPE  N,            " ##(#######)
*         FUGOU     TYPE  N,            " ##
*         OUTNM(40) TYPE  C,            " #####
*       END   OF TYP_BASE.
***** E n d(#001) DEL: 2004/08/03 C.KAGUCHI
***** Start(#001) ADD: 2004/08/03 C.KAGUCHI
* ######DL####
TYPES: BEGIN OF TYP_BASE,
         OUTLV  TYPE  ZHRBPJPT_CALDL-ZZOUTLV,    " ###
         RENBN  TYPE  ZHRBPJPT_CALDL-ZZRENBN,    " ##
         LGART  TYPE  ZHRBPJPT_CALDL-ZZLGART,    " #######
         UNTWT  TYPE  ZHRBPJPT_CALDL-ZZUNTWT,    " ##(#######)
         FUGOU  TYPE  ZHRBPJPT_CALDL-ZZFUGOU,    " ##
         OUTNM  TYPE  ZHRBPJPT_CALDL-ZZOUTNM,    " #####
        END   OF TYP_BASE.
***** E n d(#001) ADD: 2004/08/03 C.KAGUCHI

* ########
TYPES: BEGIN OF TYP_P0027 ,
         KOSTL  TYPE  P0001-KOSTL,     " #####
         KPRXX  TYPE  P0027-KPR01,     " ##### (%)
       END   OF TYP_P0027 .

* #######
TYPES: BEGIN OF TYP_ERROR,
         PERNR  TYPE PERNR-PERNR,      " #####
         ENAME  TYPE P0001-ENAME,      " ##
       END OF TYP_ERROR.

*&---------------------------------*
* ##### ###
*----------------------------------*
* ####
SELECTION-SCREEN BEGIN OF BLOCK B_PARA1 WITH FRAME TITLE WK_TIT1.

SELECTION-SCREEN BEGIN OF LINE.
*--- ######## ---*
PARAMETERS: P_GETU USER-COMMAND RB
                   RADIOBUTTON GROUP GR1
                   DEFAULT 'X'.
SELECTION-SCREEN POSITION 5.
SELECTION-SCREEN COMMENT (16) FOR FIELD P_GETU.

*--- ########## ---*
SELECTION-SCREEN POSITION 28.
PARAMETERS: P_GETU_M RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 30.
SELECTION-SCREEN COMMENT (20) FOR FIELD P_GETU_M.

*--- ###### ---*
SELECTION-SCREEN POSITION 55.
PARAMETERS: P_NEN RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 57.
SELECTION-SCREEN COMMENT (12) FOR FIELD P_NEN.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
*--- ######## ---*
PARAMETERS: P_TEIK RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 5.
SELECTION-SCREEN COMMENT (16) FOR FIELD P_TEIK.

*--- ########## ---*

SELECTION-SCREEN POSITION 28.
PARAMETERS: P_TEIK_M RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 30.
SELECTION-SCREEN COMMENT (20) FOR FIELD P_TEIK_M.


*--- ######(####) ---*
SELECTION-SCREEN POSITION 55.
PARAMETERS: P_NEN_M RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 57.
SELECTION-SCREEN COMMENT (18) FOR FIELD P_NEN_M.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
*--- ######## ---*

PARAMETERS: P_RIN RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 5.
SELECTION-SCREEN COMMENT (16) FOR FIELD P_RIN.

*--- ########## ---*
SELECTION-SCREEN POSITION 28.
PARAMETERS: P_RIN_M RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 30.
SELECTION-SCREEN COMMENT (20) FOR FIELD P_RIN_M.

*--- ######(#####) ---*
SELECTION-SCREEN POSITION 55.
PARAMETERS: P_NEN_K RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 57.
SELECTION-SCREEN COMMENT (20) FOR FIELD P_NEN_K.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.

*--- ####### ---*
PARAMETERS: P_TAI RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 5.
SELECTION-SCREEN COMMENT (14) FOR FIELD P_TAI.

*--- ######### ---*
SELECTION-SCREEN POSITION 28.
PARAMETERS: P_TAI_M RADIOBUTTON GROUP GR1.
SELECTION-SCREEN POSITION 30.
SELECTION-SCREEN COMMENT (18) FOR FIELD P_TAI_M.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK B_PARA1.

***** START(#005) ADD: 2005/10/17 Y.ISHII
* ######
SELECTION-SCREEN BEGIN OF BLOCK B_PARA3 WITH FRAME TITLE WK_TIT4.
SELECTION-SCREEN BEGIN OF LINE.
*--- ######
PARAMETERS: P_SO_ON AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN POSITION 10.
SELECTION-SCREEN COMMENT (45) TEXT-001 FOR FIELD P_SO_ON.
SELECTION-SCREEN END OF LINE.
*--- ##
SELECT-OPTIONS: SO_COMDT FOR SY-DATUM NO-EXTENSION OBLIGATORY.
SELECTION-SCREEN END OF BLOCK B_PARA3.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII

* ####
SELECTION-SCREEN BEGIN OF BLOCK B_PARA2 WITH FRAME TITLE WK_TIT2.
*# ###### #
SELECTION-SCREEN BEGIN OF LINE.

PARAMETERS : P_PTRN RADIOBUTTON GROUP PR.
SELECTION-SCREEN COMMENT (12) FOR FIELD P_PTRN.
SELECTION-SCREEN POSITION 20.

***** Start(#001) DEL: 2004/08/03 C.KAGUCHI
**--- ###### ---*
*SELECTION-SCREEN  COMMENT  22(20)  FOR FIELD  P_OUTPT.
*PARAMETERS: P_OUTPT(4)  TYPE C.
*SELECTION-SCREEN  END OF LINE.
*SELECTION-SCREEN BEGIN OF LINE.
** #####
*SELECTION-SCREEN POSITION 20.
*SELECTION-SCREEN  COMMENT  22(20)  FOR FIELD  P_BUKRS.
*PARAMETERS:  P_BUKRS    TYPE T001-BUKRS
*                        MEMORY ID BUK.
*SELECTION-SCREEN  END OF LINE.
***** E n d(#001) DEL: 2004/08/03 C.KAGUCHI

***** Start(#001) ADD: 2004/08/03 C.KAGUCHI
* #####
SELECTION-SCREEN  COMMENT  22(20)  FOR FIELD  P_BUKRS.
PARAMETERS:  P_BUKRS    TYPE T001-BUKRS
                        MEMORY ID BUK.
SELECTION-SCREEN  END OF LINE.
*--- ###### ---*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN POSITION 20.
SELECTION-SCREEN  COMMENT  22(20)  FOR FIELD  P_OUTPT.
PARAMETERS: P_OUTPT(4)  TYPE C.
SELECTION-SCREEN  END OF LINE.
***** E n d(#001) ADD: 2004/08/03 C.KAGUCHI

**--- ####### ---*
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS : P_WGTYP RADIOBUTTON GROUP PR.
SELECTION-SCREEN COMMENT (18) FOR FIELD P_WGTYP.
SELECTION-SCREEN  COMMENT  22(17)  FOR FIELD  P_LGART.
SELECT-OPTIONS: P_LGART FOR T512W-LGART NO INTERVALS.
SELECTION-SCREEN  END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN POSITION 20.
*--- ########### ---*
SELECTION-SCREEN  COMMENT  22(20)  FOR FIELD  P_UNTWT.
PARAMETERS: P_UNTWT   TYPE C.
SELECTION-SCREEN  END OF LINE.
SELECTION-SCREEN END OF BLOCK B_PARA2.
***** Start(#002) DEL: 2004/08/30 S.HABU
*SELECTION-SCREEN BEGIN OF BLOCK B_PARA3 WITH FRAME TITLE WK_TIT3.
** ########
*PARAMETERS : P_CLASS TYPE NUM1 DEFAULT 1.
*SELECTION-SCREEN END OF BLOCK B_PARA3.
***** E n d(#002) DEL: 2004/08/30 S.HABU
*&---------------------------------*
* ###### ###
*----------------------------------*
*      ##########
DATA : TAB_KYUYO         TYPE STANDARD TABLE OF TYP_KYUYO
       INITIAL SIZE 5000,
*      ########
       TAB_NENCHO        TYPE STANDARD TABLE OF TYP_NENCHO
       INITIAL SIZE 5000,
*      ########
       TAB_BANK          TYPE STANDARD TABLE OF TYP_BANK
       INITIAL SIZE 5000,
*      ######DL####
       TAB_BASE     TYPE STANDARD TABLE OF TYP_BASE
       INITIAL SIZE 100,
*      ######DL####
       TAB_TMP_BASE TYPE STANDARD TABLE OF TYP_BASE
       INITIAL SIZE 100,
*      ########
       TAB_P0027         TYPE STANDARD TABLE OF TYP_P0027
       INITIAL SIZE 25,
*      #######
       TAB_LGART         TYPE STANDARD TABLE OF T512W-LGART
       INITIAL SIZE 20,
*      ######
       TAB_ERROR         TYPE STANDARD TABLE OF TYP_ERROR
       INITIAL SIZE 100,
*      #######
       TAB_PHIFI    TYPE STANDARD TABLE OF PHIFI INITIAL SIZE 100.


*&---------------------------------*
* ### ###
*----------------------------------*
*      ##########
DATA : STR_KYUYO       TYPE  TYP_KYUYO,
*      ########
       STR_NECHO       TYPE  TYP_NENCHO,
*      ########
       STR_BANK        TYPE  TYP_BANK,
*      #####
       STR_COMMON      TYPE  TYP_COMMON,
*      ######DL####
       STR_BASE        TYPE  TYP_BASE,
*      #####
       STR_TMP_BASE    TYPE TYP_BASE,
*      ########
       STR_P0027       TYPE  TYP_P0027,
*      ########
       STR_LGART       TYPE  T512W-LGART,
*      ######
       STR_ERROR       TYPE TYP_ERROR.
*&---------------------------------*
* ## ###
*----------------------------------*
DATA : WK_BUKRS         TYPE  T001-BUKRS ,     " #####
***** START(#004) DEL: 2005/02/24 A.HANZAWA
*       WK_SRTFDLOW      TYPE  PCL2-SRTFD,      " PCLx ##(LOW)
*       WK_SRTFDHIGH     TYPE  PCL2-SRTFD,      " PCLx ##(HIGH)
***** START(#004) DEL: 2005/02/24 A.HANZAWA
       WK_CURRENCY      TYPE  P DECIMALS 3,    " ########
       WK_ERRMSG(80)    TYPE  C,               " ########
       WK_PROCESS(20)   TYPE  C,               " ####
       WK_ITEM(16)      TYPE  C,               " ##########
       WK_SUBRC         TYPE  SY-SUBRC,        " #######
       WK_OUTNM         TYPE  T512T-LGTXT,     " ####
***** START(#004) ADD: 2005/02/24 A.HANZAWA
       GV_SRTFD         TYPE  PCL2-SRTFD.      " PCLx ##
***** E N D(#004) ADD: 2005/02/24 A.HANZAWA
*&---------------------------------*
* ###### ###
*----------------------------------*
DATA : CNT_PERNR    TYPE  I,                   " #######
       CNT_NUM      TYPE  I.                   " ####

*&---------------------------------*
* ##### ###
*----------------------------------*
DATA : FLG_ITEM      TYPE  C,                  " ########
       FLG_PAGE      TYPE  C,                  " #######
       FLG_ERROR     TYPE  C.                  " #########

*&---------------------------------*
* ## ###
*----------------------------------*
CONSTANTS:
  CNS_MONEY           TYPE T512W-LGART
                              VALUE '/559', " ############
  CNS_I               TYPE C  VALUE 'I',    " RANGE##SIGN#
  CNS_EQ(2)           TYPE C  VALUE 'EQ',   " RANGE##OPTION#
  CNS_CLASS(04)       TYPE N  VALUE '1234', " ########
  CNS_P_UNTWT(3)      TYPE N  VALUE '123',  " ##(#######)
  CNS_HEAD01(10)      TYPE C  VALUE '#####',
  CNS_HEAD02(10)      TYPE C  VALUE '#####',
  CNS_ERROR_HEAD(22)  TYPE C  VALUE '###########',
  CNS_CURRENCY        TYPE TCURR-TCURR
                              VALUE 'JPY  ',
  CNS_F4_OUTPT        TYPE DFIES-FIELDNAME
                              VALUE 'OUTPT',
  CNS_F4_UNTWT        TYPE DFIES-FIELDNAME
                              VALUE 'UNTWT',
  CNS_MSG_TXT01(14)   TYPE C  VALUE '#######',
  CNS_P_BUKRS(5)      TYPE C  VALUE 'BUKRS',
  CNS_P_OUTPT(5)      TYPE C  VALUE 'OUTPT',
  CNS_UNTWT(5)        TYPE C  VALUE 'UNTWT',
  CNS_TEXT(4)         TYPE C  VALUE 'TEXT',
  CNS_LANGU           TYPE C  VALUE 'J',
  CNS_LENGTH          TYPE N  VALUE '4',   " ########
  CNS_LENGTH_1        TYPE N  VALUE '1',   " ########
  CNS_LENGTH_30(2)    TYPE N  VALUE '30',  " ########
  CNS_CODE(6)         TYPE C  VALUE '###',
  CNS_CONTENTS(4)     TYPE C  VALUE '##',
  CNS_CHAR(4)         TYPE C  VALUE 'CHAR',
  CNS_PATTERN(8)      TYPE C  VALUE '####',
  CNS_PTRN_TXT(12)    TYPE C  VALUE '######',
  CNS_BUKRS(10)       TYPE C  VALUE '#####',
  CNS_TXT01(30)       TYPE C  VALUE '##(#######)###' ,
  CNS_TXT02(30)       TYPE C  VALUE '##(#######)###' ,
  CNS_TXT03(30)       TYPE C  VALUE '##(#######)##' ,
  CNS_USR_ABK         TYPE USR05-PARID
                              VALUE 'ABK',
  CNS_TIT1(8)         TYPE C  VALUE '####',
  CNS_TIT2(12)        TYPE C  VALUE '####',
***** Start(#002) DEL: 2004/08/30 S.HABU
*  CNS_TIT3(10)        TYPE C  VALUE '#####',
***** E n d(#002) DEL: 2004/08/30 S.HABU
***** START(#005) ADD: 2005/10/17 Y.ISHII
  CNS_TIT4(12)        TYPE C  VALUE '######',
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
  CNS_ALV_BUF         TYPE C  VALUE 'X',
  CNS_ALV_SAVE        TYPE C  VALUE 'A',
  CNS_A               TYPE C  VALUE 'A',  " #####(##)
  CNS_B               TYPE C  VALUE 'B',  " #####(##)
  CNS_C               TYPE C  VALUE 'C',
  CNS_HIGHDATE        TYPE SY-DATUM
                              VALUE '99991231',
  CNS_LOWDATE         TYPE SY-DATUM
                              VALUE '18000101',
  CNS_T512T(5)        TYPE C  VALUE 'T512T',
  CNS_LGTXT(5)        TYPE C  VALUE 'LGTXT',
  CNS_LGART(5)        TYPE C  VALUE 'LGART',
  CNS_HGFNM_1         TYPE N  VALUE '1',  " #####
  CNS_HGFNM_0         TYPE N  VALUE '0',  " #####(#)
  CNS_YTT_DP1ID_1     TYPE C  VALUE '1',  " #####
  CNS_YTT_DP2ID_1     TYPE C  VALUE '1',  " ####
  CNS_YTT_DP2ID_2     TYPE C  VALUE '2',  " ######
  CNS_YTT_DP2ID_3     TYPE C  VALUE '3',  " ####
  CNS_YTT_DP3ID_1     TYPE C  VALUE '1',  " ######
  CNS_YTT_DP3ID_2     TYPE C  VALUE '2',  " ######
  CNS_YTT_DP3ID_3     TYPE C  VALUE '3',  " #########
  CNS_X               TYPE C  VALUE 'X',
  CNS_PLVAR       TYPE HRP1000-PLVAR
                              VALUE '01', " #######
  CNS_ISTAT       TYPE HRP1000-ISTAT
                              VALUE '1',  " #####
  CNS_SPRSL           TYPE C  VALUE 'J',  " ##
  CNS_RENBN           TYPE C  VALUE '1',
  CNS_FUGOU           TYPE C  VALUE '1',
  CNS_BKONT_01        TYPE PC209-BKONT
                              VALUE '01', " ##
  CNS_BKONT_02        TYPE PC209-BKONT
                              VALUE '02', " ##
  CNS_BKONT_04        TYPE PC209-BKONT
                              VALUE '04', " ##
  CNS_BKONT_09        TYPE PC209-BKONT
                              VALUE '09', " ######
  CNS_SRTFD_Y2(2)     TYPE C  VALUE 'Y2',
  CNS_SRTFD_Y1(2)     TYPE C  VALUE 'Y1',
  CNS_MOL_JPN         TYPE T500L-MOLGA
                              VALUE '22', " ### ##
  CNS_OK_ONLI         TYPE SY-UCOMM
                              VALUE 'ONLI', " ##
  CNS_RADIO_ON(1)     TYPE C  VALUE 'X',
  CNS_JAPAN           TYPE T005-LAND1 VALUE 'JP ',
  CNS_ITEM_KYUYO(12)  TYPE C  VALUE 'STR_KYUYO-RT',
  CNS_ITEM_NENCHO(12) TYPE C  VALUE 'STR_NECHO-RT',
  CNS_PAYTY           TYPE PC261A-PAYTY
                              VALUE 'A',  " #######
  CNS_PAYID_TEISHO    TYPE PC261A-PAYID
                              VALUE 'S',  " #######(####)
  CNS_PAYID_RINSHO    TYPE PC261A-PAYID
                              VALUE 'N',  " #######(####)
  CNS_PAYID_RETIRE    TYPE PC261A-PAYID
                              VALUE 'R',  " #######(##)
  CNS_RELID_YJ        TYPE PCL2-RELID
                              VALUE 'YJ', "####YJ#####
  CNS_BETRG           TYPE TYP_BASE-UNTWT
                              VALUE '1',  "##(#######)###
  CNS_ANZHL           TYPE TYP_BASE-UNTWT
                              VALUE '2',  " ##(#######)###
  CNS_BETPE           TYPE TYP_BASE-UNTWT
                              VALUE '3',  " ##(#######)##
  CNS_PLUS            TYPE TYP_BASE-FUGOU
                              VALUE '1',  " ##(##)
  CNS_MINUS           TYPE TYP_BASE-FUGOU
                              VALUE '2',  " ##(##)
  CNS_MULTIPLY        TYPE TYP_BASE-FUGOU
                              VALUE '3',  " ##(##)
  CNS_DIVIDE          TYPE TYP_BASE-FUGOU
                              VALUE '4',  " ##(##)
  CNS_INFTY_NENCHO    TYPE T582A-INFTY
                              VALUE '0145', " #######(####)
  CNS_INFTY_FAMILY    TYPE T582A-INFTY
                              VALUE '0148', " #######(##)
  CNS_SUBTY_FUYOU     TYPE P0148-SUBTY
                              VALUE '1   ', " #####(##)
  CNS_TXT_T01(20)     TYPE C  VALUE '########',
  CNS_TXT_T02(20)     TYPE C  VALUE '##########',
  CNS_TXT_T03(20)     TYPE C  VALUE '########',
  CNS_TXT_T04(20)     TYPE C  VALUE '##########',
  CNS_TXT_T05(20)     TYPE C  VALUE '########',
  CNS_TXT_T06(20)     TYPE C  VALUE '##########',
  CNS_TXT_T07(20)     TYPE C  VALUE '#######',
  CNS_TXT_T08(20)     TYPE C  VALUE '#########',
  CNS_TXT_T09(20)     TYPE C  VALUE '######',
  CNS_TXT_T10(20)     TYPE C  VALUE '######(##)',
  CNS_TXT_T11(20)     TYPE C  VALUE '######(###)',
  CNS_TXT_FUTU(4)     TYPE C  VALUE '##',
  CNS_TXT_TOZA(4)     TYPE C  VALUE '##',
  CNS_TXT_CHOCHIKU(4) TYPE C  VALUE '##',
  CNS_TXT_OTHER(12)   TYPE C  VALUE '######'.

***** START(#004) ADD: 2005/02/24 A.HANZAWA
CONSTANTS: GC_NEN(2)  TYPE C  VALUE '#',
           GC_TUKI(2) TYPE C  VALUE '#'.
***** E N D(#004) ADD: 2005/02/24 A.HANZAWA
* #########
FIELD-SYMBOLS : <FS_ITEM> TYPE ANY.
************************************************************************
* ##############
************************************************************************
INCLUDE: RPPPXM00,          " R/3 PCL1 PCL2 ###########
         ZHRBPJPIN_00001.   " ########

************************************************************************
*  #####
************************************************************************
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
INITIALIZATION.
*
  WK_TIT1   = CNS_TIT1.          " ###########
  WK_TIT2   = CNS_TIT2.          " ###########
***** Start(#002) DEL: 2004/08/30 S.HABU
*  WK_TIT3   = CNS_TIT3.          " ###########
***** E n d(#002) DEL: 2004/08/30 S.HABU
***** START(#005) ADD: 2005/10/17 Y.ISHII
  WK_TIT4   = CNS_TIT4.          " ###########
***** E N D(#005) ADD: 2005/10/17 Y.ISHII

* ############
  CALL FUNCTION 'CURRENCY_CONVERTING_FACTOR'
    EXPORTING
      CURRENCY = CNS_CURRENCY
    IMPORTING
      FACTOR   = WK_CURRENCY.

* ##########(##########)
  GET PARAMETER ID CNS_USR_ABK FIELD PNPXABKR.

***** START(#005) ADD: 2005/10/17 Y.ISHII
* ######## ##
  IF PNPXABKR IS NOT INITIAL.
    PERFORM SET_COMMON_DATE USING PNPXABKR
                                  PNPPABRP
                                  PNPPABRJ.
  ENDIF.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII

***** Start(#001) DEL: 2004/08/03 C.KAGUCHI
*  INCLUDE : ZHRBPJPIN_00004.  " ######DL######
***** E n d(#001) DEL: 2004/08/03 C.KAGUCHI

* ALV###
  TYPE-POOLS: SLIS.
  DATA: TAB_FIELDCAT          TYPE SLIS_T_FIELDCAT_ALV,
                                                 " ALV######
        TAB_EVENTS            TYPE SLIS_T_EVENT,
                                                 " ALV######
        TAB_LIST_TOP_OF_PAGE  TYPE SLIS_T_LISTHEADER.
  " ALV######

  INCLUDE : ZHRBPJPIN_00003.  " ########

*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
  IF SSCRFIELDS-UCOMM = CNS_OK_ONLI      " ########
  OR SSCRFIELDS-UCOMM = SPACE .            " #######
*   #########
    PERFORM CHECK_PARAM.
*
    CLEAR : SY-UCOMM .
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_OUTPT.
* #######
  PERFORM HELP_PATTERN USING P_OUTPT.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_LGART-LOW.
* #######
  PERFORM HELP_VIEW USING P_LGART-LOW.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_LGART-HIGH.
* #######
  PERFORM HELP_VIEW USING P_LGART-HIGH.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_UNTWT.
* #######
  PERFORM HELP_UNTWT USING P_UNTWT.

***** START(#005) ADD: 2005/10/17 Y.ISHII
AT SELECTION-SCREEN OUTPUT.
* ######
  PERFORM SET_INPUT_STAT.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.
* SAP#######
  SET PARAMETER ID CNS_USR_ABK FIELD PNPXABKR.

* ##############
  IF  NOT  P_PTRN  IS  INITIAL .
*   ######DL######
    PERFORM GET_CALC.
  ENDIF.

* #######
  IF  P_NEN    =  CNS_RADIO_ON
  OR  P_NEN_M  =  CNS_RADIO_ON
  OR  P_NEN_K  =  CNS_RADIO_ON .
***** START(#004) DEL: 2005/02/24 A.HANZAWA
*    WK_SRTFDLOW+8(6)  = PN-BEGDA+0(6).            " ####(LOW)
*    WK_SRTFDHIGH+8(6) = PN-ENDDA+0(6).            " ####(HIGH)
***** E N D(#004) DEL: 2005/02/24 A.HANZAWA

***** START(#004) ADD: 2005/02/24 A.HANZAWA
    GV_SRTFD+8(6) = PN-PAPER.
***** E N D(#004) ADD: 2005/02/24 A.HANZAWA
  ENDIF.
*----- ALV#########
  PERFORM BUILD_CATALOG.

  IF  P_GETU_M <> CNS_RADIO_ON
  AND P_TEIK_M <> CNS_RADIO_ON
  AND P_RIN_M  <> CNS_RADIO_ON
  AND P_TAI_M  <> CNS_RADIO_ON.
    PERFORM BUILD_CATALOG_KYUYO.              " ######ALV####
  ENDIF.
*&---------------------------------------------------------------------*
*  #############
*----------------------------------------------------------------------*

***** START(#003) ADD: 2004/08/30 Y.MACHIDA
  PN-BEGDA = CNS_LOWDATE.                     "#####
  PN-ENDDA = CNS_HIGHDATE.                    "#####
***** E N D(#003) ADD: 2004/08/30 Y.MACHIDA

* HR###### ##
GET PERAS.

***** START(#003) DEL: 2004/08/30 Y.MACHIDA
*  RP_READ_INFOTYPE PERNR-PERNR                  " #####
*                   0000                         " #######
*                   P0000                        " ######
*                   CNS_LOWDATE                  " ###
*                   CNS_HIGHDATE.                " ###
*
*  RP_READ_INFOTYPE PERNR-PERNR                  " #####
*                   0001                         " #######
*                   P0001                        " ######
*                   CNS_LOWDATE                  " ###
*                   CNS_HIGHDATE.                " ###
***** START(#003) DEL: 2004/08/30 Y.MACHIDA

* ################
  IF  P_GETU  =  CNS_RADIO_ON .
*   ##########
    PERFORM GET_RT USING SPACE                  " #######
                         SPACE.                 " ######
  ENDIF.

* ################
  IF  P_GETU_M  =  CNS_RADIO_ON .
*   ##########
    PERFORM GET_BT USING SPACE                  " #######
                         SPACE.                 " ######
  ENDIF.

* ################
  IF  P_TEIK  =  CNS_RADIO_ON .
*   ##########
    PERFORM GET_RT_OTHER USING CNS_PAYTY          " #######
                               CNS_PAYID_TEISHO.  " ######
  ENDIF.

* ##################
  IF  P_TEIK_M  =  CNS_RADIO_ON .
*   ############
    PERFORM GET_BT_OTHER USING CNS_PAYTY          " #######
                               CNS_PAYID_TEISHO.  " ######
  ENDIF.

* ################
  IF  P_RIN  =  CNS_RADIO_ON .
*   ##########
    PERFORM GET_RT_OTHER USING CNS_PAYTY          " #######
                               CNS_PAYID_RINSHO.  " ######
  ENDIF.

* ##################
  IF  P_RIN_M  =  CNS_RADIO_ON .
*   ############
    PERFORM GET_BT_OTHER USING CNS_PAYTY          " #######
                               CNS_PAYID_RINSHO.  " ######
  ENDIF.

* ###############
  IF  P_TAI  =  CNS_RADIO_ON .
*   #########
    PERFORM GET_RT_OTHER USING CNS_PAYTY          " #######
                               CNS_PAYID_RETIRE.  " ######
  ENDIF.

* #################
  IF  P_TAI_M  =  CNS_RADIO_ON .
*   ###########
    PERFORM GET_BT_OTHER USING CNS_PAYTY          " #######
                               CNS_PAYID_RETIRE.  " ######
  ENDIF.

* ##############
  IF  P_NEN    =  CNS_RADIO_ON .
*   ########
    PERFORM GET_YJ USING SPACE.
  ENDIF.

* ######(##)########
  IF  P_NEN_M  =  CNS_RADIO_ON .
*   ########
    PERFORM GET_YJ USING CNS_SRTFD_Y1.
  ENDIF.

* ######(###)########
  IF  P_NEN_K  =  CNS_RADIO_ON .
*   ########
    PERFORM GET_YJ USING CNS_SRTFD_Y2.
  ENDIF.

  CNT_PERNR = CNT_PERNR + 1.

*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.

  IF CNT_PERNR IS INITIAL.
*   ############
    MESSAGE E001(ZHRBPJP)
       INTO WK_ERRMSG .
    WRITE: /001 WK_ERRMSG.
  ELSE.


*   #########
    IF  P_GETU  =  CNS_RADIO_ON
    OR  P_RIN   =  CNS_RADIO_ON
    OR  P_TEIK  =  CNS_RADIO_ON
    OR  P_TAI   =  CNS_RADIO_ON .
*       ALV####
*       #####
      PERFORM ALV_GRID_DISPLAY TABLES TAB_KYUYO.

    ENDIF.

*   #######
    IF  P_GETU_M  =  CNS_RADIO_ON
    OR  P_TEIK_M  =  CNS_RADIO_ON
    OR  P_RIN_M   =  CNS_RADIO_ON
    OR  P_TAI_M   =  CNS_RADIO_ON .
*       ALV####
*       #####
      PERFORM ALV_GRID_DISPLAY TABLES TAB_BANK.
    ENDIF.

*   #######
    IF  P_NEN    =  CNS_RADIO_ON
    OR  P_NEN_K  =  CNS_RADIO_ON
    OR  P_NEN_M  =  CNS_RADIO_ON .
*       ALV####
*       #####
      PERFORM ALV_GRID_DISPLAY TABLES TAB_NENCHO.
    ENDIF.
  ENDIF.
************************************************************************
* TOP-OF-PAGE
************************************************************************
TOP-OF-PAGE.
  PERFORM WRITE_HEADER.
  SKIP 1.
* ##################
  IF CNT_PERNR <> 0 AND
     FLG_PAGE <> CNS_X .
    WRITE: /001 CNS_ERROR_HEAD .
    SKIP 1 .
    WRITE: /001 SY-ULINE(54).
    FORMAT COLOR COL_HEADING INTENSIFIED ON.
    WRITE:  /001 CNS_HEAD01 ,
             015 CNS_HEAD02 ,
             054 SPACE .
    FORMAT COLOR OFF.
    WRITE: /001 SY-ULINE(54).
  ENDIF.
************************************************************************
*  ######
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  CHECK_PARAM
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
FORM CHECK_PARAM.
*

  REFRESH: TAB_LGART ,                         " #######
           TAB_BASE .                          " ######DL####

  CLEAR:   STR_LGART,                          " #######
           STR_BASE,                           " ######DL#
           WK_PROCESS.                         " ALV#####

  IF P_PTRN = CNS_RADIO_ON .
*       ######### ####
    PERFORM CHECK_PATTERN.
  ELSE.
*       ########## ####
    PERFORM CHECK_WAGETYPE.
  ENDIF.

* ##############
***** Start(#002) DEL: 2004/08/30 S.HABU
*  IF P_CLASS NA CNS_CLASS.
*    SET CURSOR FIELD 'P_CLASS'.
*    MESSAGE E600(ZHRBPJP_PD).
**   ######1#4#########
*  ENDIF.
***** E n d(#002) DEL: 2004/08/30 S.HABU


* ################
  IF  P_GETU  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T01.                   " ########
  ENDIF.

* ################
  IF  P_GETU_M  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T02.                   " ##########
  ENDIF.

* ################
  IF  P_TEIK  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T03.                   " ########
  ENDIF.

* ##################
  IF  P_TEIK_M  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T04.                   " ##########
  ENDIF.

* ################
  IF  P_RIN  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T05.                   " ########
  ENDIF.

* ##################
  IF  P_RIN_M  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T06.                   " ##########
  ENDIF.

* ###############
  IF  P_TAI  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T07.                   " #######
  ENDIF.

* #################
  IF  P_TAI_M  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T08.                   " #########
  ENDIF.

* ##############
  IF  P_NEN    =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T09.                   " ######
  ENDIF.

* ######(##)########
  IF  P_NEN_M  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T10.                   " ######(##)
  ENDIF.

* ######(###)########
  IF  P_NEN_K  =  CNS_RADIO_ON .
    WK_PROCESS = CNS_TXT_T11.                   " ######(###)
  ENDIF.
*
ENDFORM.                    " CHECK_PARAM
*&---------------------------------------------------------------------*
*&      Form  GET_CALC
*&---------------------------------------------------------------------*
*       ######DL######
*----------------------------------------------------------------------*
FORM GET_CALC.
*
  DATA: LWK_OUTLV(3)  TYPE  N.              " ###
*
  CLEAR   : TAB_BASE,                       " ######DL####
            TAB_TMP_BASE.                   " ####DL TBL ####
  REFRESH : TAB_BASE,
            TAB_TMP_BASE.

***** Start(#001) DEL: 2004/08/03 C.KAGUCHI
*  LOOP AT TAB_CALC INTO STR_CALC WHERE BUKRS = WK_BUKRS
*                                 AND   OUTPT = P_OUTPT.
**
*    STR_TMP_BASE-OUTLV = STR_CALC-OUTLV.    " ###
*    STR_TMP_BASE-RENBN = STR_CALC-RENBN.    " ##
*    STR_TMP_BASE-LGART = STR_CALC-LGART.    " #######
*    STR_TMP_BASE-UNTWT = STR_CALC-UNTWT.    " ##(#######)
*    STR_TMP_BASE-FUGOU = STR_CALC-FUGOU.    " ##
*    STR_TMP_BASE-OUTNM = STR_CALC-OUTNM.    " #####
**
*    APPEND STR_TMP_BASE TO TAB_TMP_BASE.
*    CLEAR: STR_TMP_BASE.
*  ENDLOOP.
***** E n d(#001) DEL: 2004/08/03 C.KAGUCHI
***** Start(#001) ADD: 2004/08/03 C.KAGUCHI
  SELECT ZZOUTLV ZZRENBN ZZLGART ZZUNTWT ZZFUGOU ZZOUTNM
                                 FROM ZHRBPJPT_CALDL
                                 INTO TABLE TAB_TMP_BASE
                                 WHERE ZZBUKRS = WK_BUKRS
                                 AND   ZZOUTPT = P_OUTPT.
***** E n d(#001) ADD: 2004/08/03 C.KAGUCHI

* ###(### > ##)
  SORT TAB_TMP_BASE BY OUTLV ASCENDING
                       RENBN ASCENDING.

* ##############
  LOOP AT TAB_TMP_BASE INTO STR_BASE.
    AT NEW OUTLV.
      LWK_OUTLV = LWK_OUTLV + 1.
    ENDAT.
    STR_BASE-OUTLV = LWK_OUTLV.
    APPEND STR_BASE TO TAB_BASE.
    CLEAR: STR_BASE.
  ENDLOOP.

* ###(### > ##)
  SORT TAB_BASE BY OUTLV ASCENDING          " ###
                   RENBN ASCENDING.         " ##

ENDFORM.                    " GET_CALC
*&---------------------------------------------------------------------*
*&      Form  GET_RT
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->$_IN_PAYTY : #######
*      -->$_IN_PAYID : ######
*----------------------------------------------------------------------*
FORM GET_RT USING $_IN_PAYTY TYPE PC261A-PAYTY
                  $_IN_PAYID TYPE PC261A-PAYID .
*
  CLEAR: FLG_ERROR.
* #########
  CD-KEY-PERNR = PERNR-PERNR.                  " #######
  RP-IMP-C2-CU.                                " rgdir####
  IF RP-IMP-CD-SUBRC <> 0.
    REJECT.                                    " ######
  ENDIF.

***** START(#003) DEL: 2004/08/30 Y.MACHIDA
* LOOP AT RGDIR WHERE PAYDT+0(6) BETWEEN PN-BEGDA+0(6) AND PN-ENDDA+0(6)
*               AND   PAYTY = $_IN_PAYTY
*               AND   PAYID = $_IN_PAYID.
***** E N D(#003) DEL: 2004/08/30 Y.MACHIDA

***** START(#004) DEL: 2005/02/24 A.HANZAWA
***** START(#003) ADD: 2004/08/30 Y.MACHIDA
* LOOP AT RGDIR WHERE PAYDT+0(6) BETWEEN PN-BEGPS+0(6) AND PN-ENDPS+0(6)
*               AND   PAYTY = $_IN_PAYTY
*               AND   PAYID = $_IN_PAYID.
***** E N D(#003) DEL: 2004/08/30 Y.MACHIDA
***** E N D(#004) DEL: 2002/02/24 A.HANZAWA

***** START(#004) ADD: 2005/02/24 A.HANZAWA
  LOOP AT RGDIR WHERE FPPER = PN-PAPER
                AND   PAYTY = $_IN_PAYTY
                AND   PAYID = $_IN_PAYID.
***** E N D(#004) ADD: 2002/02/24 A.HANZAWA

*   ########################
    CHECK RGDIR-FPPER = RGDIR-INPER.
*   ####RJ##########
    RP-REF-C2-RJ.
    RP-INIT-BUFFER.
*   ####RJ####
    RX-KEY-PERNR = PERNR-PERNR.                " #####
    UNPACK RGDIR-SEQNR TO RX-KEY-SEQNO.        " #######
    RP-IMP-C2-RJ.
    IF RP-IMP-RJ-SUBRC <> 0.
      CONTINUE.                                " ######
    ENDIF.
*   ######
    PERFORM GET_COMMON .
*   ######
    PERFORM EDIT_RT_OUTPT USING CNS_ITEM_KYUYO.

    MOVE-CORRESPONDING STR_COMMON TO STR_KYUYO .

*  ############
    IF FLG_ERROR = CNS_X.

      CLEAR: STR_ERROR .
      STR_ERROR-PERNR = STR_COMMON-PERNR .
      STR_ERROR-ENAME = STR_COMMON-ENAME .
      APPEND STR_ERROR TO TAB_ERROR .

    ENDIF.

    APPEND STR_KYUYO TO TAB_KYUYO.
  ENDLOOP.                                     " loop at rgdir
  CHECK SY-SUBRC <> 0.
  REJECT.                                      " ######

ENDFORM.                    " GET_RT
*&---------------------------------------------------------------------*
*&      Form  GET_COMMON
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM GET_COMMON .

***** START(#005) ADD: 2005/10/17 Y.ISHII
  DATA : LV_BEGDA TYPE SY-DATUM,    " ####
         LV_ENDDA TYPE SY-DATUM,    " ####
         LV_DATBI TYPE SY-DATUM.    " ############
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
*
  CLEAR : STR_COMMON,               " ####
          STR_KYUYO ,               " ######
          STR_NECHO ,               " ######
          STR_BANK  .               " ######

***** START(#005) ADD: 2005/10/17 Y.ISHII
* ######
  IF P_SO_ON IS INITIAL.
*--- #########
    LV_BEGDA = VERSC-PAYDT.
    LV_ENDDA = VERSC-PAYDT.
  ELSE.
*--- #########
    IF SO_COMDT-HIGH IS INITIAL.
      LV_BEGDA = SO_COMDT-LOW.
      LV_ENDDA = SO_COMDT-LOW.
    ELSE.
      LV_BEGDA = SO_COMDT-LOW.
      LV_ENDDA = SO_COMDT-HIGH.
    ENDIF.
  ENDIF.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII

* #####
  STR_COMMON-PERNR = PERNR-PERNR .

* #####
  STR_COMMON-PAYDT = VERSC-PAYDT .

* ############
  CLEAR: P0002.
***** START(#005) DEL: 2005/10/17 Y.ISHII
*  LOOP AT P0002 WHERE BEGDA <= STR_COMMON-PAYDT
*                AND   ENDDA >= STR_COMMON-PAYDT.
***** E N D(#005) DEL: 2005/10/17 Y.ISHII
***** START(#005) ADD: 2005/10/17 Y.ISHII
  SORT P0002 BY BEGDA DESCENDING.
  LOOP AT P0002 WHERE BEGDA <= LV_ENDDA
                AND   ENDDA >= LV_BEGDA.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    STR_COMMON-GESCH = P0002-GESCH .                   " ####
    STR_COMMON-GBDAT = P0002-GBDAT .                   " ####
***** START(#005) ADD: 2005/10/17 Y.ISHII
    CONCATENATE P0002-NACHN
                P0002-VORNA
           INTO STR_COMMON-ENAME                       " ##
                SEPARATED BY SPACE.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
  ENDIF.

  REFRESH: TAB_PHIFI.

** ##########
  CALL FUNCTION 'RP_HIRE_FIRE'
    EXPORTING
      BEG       = CNS_LOWDATE
      END       = CNS_HIGHDATE
    IMPORTING
      HIRE_DATE = STR_COMMON-HIRDT
      FIRE_DATE = STR_COMMON-FIRDT
    TABLES
      PPHIFI    = TAB_PHIFI
      PP0000    = P0000
      PP0001    = P0001.

* ########################
  CLEAR: P0001.
***** START(#005) DEL: 2005/10/17 Y.ISHII
*  LOOP AT P0001 WHERE BEGDA <= STR_COMMON-PAYDT
*                AND   ENDDA >= STR_COMMON-PAYDT .
***** E N D(#005) DEL: 2005/10/17 Y.ISHII
***** START(#005) ADD: 2005/10/17 Y.ISHII
  SORT P0001 BY BEGDA DESCENDING.
  LOOP AT P0001 WHERE BEGDA <= LV_ENDDA
                AND   ENDDA >= LV_BEGDA.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    STR_COMMON-BUKRS = P0001-BUKRS .                " #####
    STR_COMMON-ORGEH = P0001-ORGEH .                " ######
    STR_COMMON-WERKS = P0001-WERKS .                " ####
    STR_COMMON-BTRTL = P0001-BTRTL .                " ######
***** START(#005) DEL: 2005/10/17 Y.ISHII
*    STR_COMMON-ENAME = P0001-ENAME .                " #####
***** E N D(#005) DEL: 2005/10/17 Y.ISHII
    STR_COMMON-PERSG = P0001-PERSG .                " #####
    STR_COMMON-PERSK = P0001-PERSK .                " ####
  ENDIF.

* #####
  CLEAR : P0027 ,
          STR_P0027,
          TAB_P0027.
  REFRESH : TAB_P0027 .
***** START(#005) DEL: 2005/10/17 Y.ISHII
*  LOOP AT P0027 WHERE BEGDA <= STR_COMMON-PAYDT
*                AND   ENDDA >= STR_COMMON-PAYDT .
***** E N D(#005) DEL: 2005/10/17 Y.ISHII
***** START(#005) ADD: 2005/10/17 Y.ISHII
  SORT P0027 BY BEGDA DESCENDING.
  LOOP AT P0027 WHERE BEGDA <= LV_ENDDA
                AND   ENDDA >= LV_BEGDA.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
    DO 25 TIMES
       VARYING STR_P0027-KOSTL FROM P0027-KST01 NEXT P0027-KST02
       VARYING STR_P0027-KPRXX FROM P0027-KPR01 NEXT P0027-KPR02 .
*     ####################
      CHECK NOT STR_P0027-KOSTL IS INITIAL
      AND   NOT STR_P0027-KPRXX IS INITIAL .
      APPEND STR_P0027 TO TAB_P0027.
    ENDDO.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    IF TAB_P0027[] IS INITIAL.
      STR_COMMON-KOSTL = P0001-KOSTL .              " #####
***** START(#005) ADD: 2005/10/17 Y.ISHII
      LV_DATBI = P0001-BEGDA.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
    ELSE.
*     ###########
      SORT TAB_P0027 BY KPRXX DESCENDING.
*     ###################
      CLEAR: STR_P0027.
      READ TABLE TAB_P0027 INDEX 1 INTO STR_P0027.
      STR_COMMON-KOSTL = STR_P0027-KOSTL .           " #####
***** START(#005) ADD: 2005/10/17 Y.ISHII
      LV_DATBI = P0027-BEGDA.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
    ENDIF.
  ELSE.
    STR_COMMON-KOSTL = P0001-KOSTL .                " #####
***** START(#005) ADD: 2005/10/17 Y.ISHII
    LV_DATBI = P0001-BEGDA.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
  ENDIF.

* #########

  SELECT SINGLE BUTXT FROM T001 INTO STR_COMMON-BUTXT
                      WHERE BUKRS = P0001-BUKRS.

* #########

  SELECT LTEXT FROM CSKT INTO  STR_COMMON-LTEXT
                         WHERE SPRAS  = SY-LANGU
                         AND   KOSTL  = STR_COMMON-KOSTL
***** START(#005) DEL: 2005/10/17 Y.ISHII
*                         AND   DATBI >= STR_COMMON-PAYDT .
***** E N D(#005) DEL: 2005/10/17 Y.ISHII
***** START(#005) ADD: 2005/10/17 Y.ISHII
                         AND   DATBI >= LV_DATBI .
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
    EXIT.
  ENDSELECT.
  IF SY-SUBRC <> 0.
    CLEAR : STR_COMMON-LTEXT.
  ENDIF.

** #########
  CALL FUNCTION 'ZHRBPJPFM_PD_00001'
    EXPORTING
***** Start(#002) ADD: 2004/08/30 S.HABU
      BUKRS                = P0001-BUKRS         "#####
***** E n d(#002) ADD: 2004/08/30 S.HABU
      PLVAR                = CNS_PLVAR           " #######
      OBJID                = P0001-ORGEH
      ISTAT                = CNS_ISTAT           " #####
***** START(#005) DEL: 2005/10/17 Y.ISHII
*      DATUM                = STR_COMMON-PAYDT
***** E N D(#005) DEL: 2005/10/17 Y.ISHII
***** START(#005) ADD: 2005/10/17 Y.ISHII
      DATUM                = P0001-BEGDA
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
***** Start(#002) DEL: 2004/08/30 S.HABU
*      CLASS                = P_CLASS             " ####
***** E n d(#002) DEL: 2004/08/30 S.HABU
    IMPORTING
      TEXT                 = STR_COMMON-STEXT    " ####
    EXCEPTIONS
***** Start(#002) DEL: 2004/08/30 S.HABU
*      OUTSIDE_OF_THE_RANGE       = 1
***** E n d(#002) DEL: 2004/08/30 S.HABU
***** Start(#002) ADD: 2004/08/30 S.HABU
      ACQUISITION_FAILURE_OF_CLASS = 1
***** E n d(#002) ADD: 2004/08/30 S.HABU
      OBJID_DOES_NOT_EXIST         = 2
      OTHERS                       = 3.

* ##########

  SELECT SINGLE NAME1 FROM T500P INTO STR_COMMON-NAME1
                                 WHERE PERSA = P0001-WERKS.

* ############
  CLEAR : T001P.
  SELECT SINGLE BTEXT FROM T001P INTO STR_COMMON-BTEXT
                                 WHERE WERKS = P0001-WERKS
                                 AND   BTRTL = P0001-BTRTL.

* ###########

  SELECT SINGLE PTEXT FROM T501T INTO STR_COMMON-PTEXT
                                 WHERE SPRSL = SY-LANGU
                                 AND   PERSG = P0001-PERSG.

* ##########

  SELECT SINGLE PTEXT FROM T503T INTO STR_COMMON-SIKYU
                                 WHERE SPRSL = SY-LANGU
                                 AND   PERSK = P0001-PERSK.

* ##############
  CLEAR : P0388.
***** START(#005) DEL: 2005/10/17 Y.ISHII
*  LOOP AT P0388 WHERE BEGDA <= STR_COMMON-PAYDT
*                AND   ENDDA >= STR_COMMON-PAYDT .
***** E N D(#005) DEL: 2005/10/17 Y.ISHII
***** START(#005) ADD: 2005/10/17 Y.ISHII
  SORT P0388 BY BEGDA DESCENDING.
  LOOP AT P0388 WHERE BEGDA <= LV_ENDDA
                AND   ENDDA >= LV_BEGDA.
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    STR_COMMON-UMEID = P0388-UMEID.                 " #####
    STR_COMMON-DEDID = P0388-DEDID.                 " #######
    SELECT SINGLE STEXT FROM T5J04 INTO STR_COMMON-UMTXT
                                   WHERE SPRSL = SY-LANGU
                                   AND   UMEID = P0388-UMEID.
  ENDIF.

ENDFORM.                    " GET_COMMON
*&---------------------------------------------------------------------*
*&      Form  EDIT_RT_OUTPT
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      -->$_IN_ITEM : ##
*----------------------------------------------------------------------*
FORM EDIT_RT_OUTPT USING $_IN_ITEM .
*
  CLEAR : WK_ITEM.                                " ###

  WK_ITEM = $_IN_ITEM .
* #########
  DATA: LWK_LGART     TYPE T512T-LGART,
        LWK_ITEM(11)  TYPE P DECIMALS 2,
        LWK_MINUS(24) TYPE C,
        LWK_OUTNM(40) TYPE C.
*
  SORT RT BY LGART ASCENDING.
*
  LOOP AT TAB_BASE INTO STR_BASE .

    LWK_OUTNM  = STR_BASE-OUTNM.                 " ####
    AT NEW OUTLV.
*
      CLEAR: LWK_ITEM,                           " ####
             FLG_ITEM.                           " #######
*     #####
      WK_ITEM+12(3) = STR_BASE-OUTLV.
    ENDAT.
*   ############
    IF WK_SUBRC = 0.
*     ####
      PERFORM CALCULATE CHANGING LWK_ITEM.
    ELSE.
      FLG_ERROR = CNS_X.
    ENDIF.

    LWK_LGART = STR_BASE-LGART.                  " #######

    AT END OF OUTLV.
      IF WK_SUBRC = 0.
*     ########0########
      ELSE.
        CLEAR: WK_SUBRC,
               LWK_ITEM.
      ENDIF.
*     #############
      IF LWK_ITEM < 0.
        LWK_MINUS = LWK_ITEM.
        PERFORM GD_RP_MINUS_EDIT_J USING LWK_MINUS LWK_MINUS.
        LWK_ITEM = LWK_MINUS.
      ENDIF.

*     ##/#
      IF FLG_ITEM = CNS_X.
        WK_ITEM+15(1) = CNS_B.
*     ##
      ELSE.
        WK_ITEM+15(1) = CNS_A.
      ENDIF.

      ASSIGN (WK_ITEM) TO <FS_ITEM>.
      <FS_ITEM> = LWK_ITEM.

    ENDAT.
  ENDLOOP.
*
ENDFORM.                    " EDIT_RT_OUTPT
*&---------------------------------------------------------------------*
*&      Form  GET_BT
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      -->$_IN_PAYTY : #######
*      -->$_IN_PAYID : ######
*----------------------------------------------------------------------*
FORM GET_BT USING $_IN_PAYTY TYPE PC261A-PAYTY
                  $_IN_PAYID TYPE PC261A-PAYID .
* #########
  CD-KEY-PERNR = PERNR-PERNR.                  " #######
  RP-IMP-C2-CU.                                " RGDIR####
  IF RP-IMP-CD-SUBRC <> 0.
    REJECT.                                    " ######
  ENDIF.

***** START(#003) DEL: 2004/08/30 Y.MACHIDA
* LOOP AT RGDIR WHERE PAYDT+0(6) BETWEEN PN-BEGDA+0(6) AND PN-ENDDA+0(6)
*               AND   PAYTY = $_IN_PAYTY
*               AND   PAYID = $_IN_PAYID.
***** E N D(#003) DEL: 2004/08/30 Y.MACHIDA

***** START(#004) DEL: 2005/02/24 A.HANZAWA
***** START(#003) ADD: 2004/08/30 Y.MACHIDA
* LOOP AT RGDIR WHERE PAYDT+0(6) BETWEEN PN-BEGPS+0(6) AND PN-ENDPS+0(6)
*               AND   PAYTY = $_IN_PAYTY
*               AND   PAYID = $_IN_PAYID.
***** E N D(#003) ADD: 2004/08/30 Y.MACHIDA
***** E N D(#004) DEL: 2002/02/24 A.HANZAWA

***** START(#004) ADD: 2005/02/24 A.HANZAWA
  LOOP AT RGDIR WHERE FPPER = PN-PAPER
                AND   PAYTY = $_IN_PAYTY
                AND   PAYID = $_IN_PAYID.
***** E N D(#004) ADD: 2002/02/24 A.HANZAWA

*   ########################
    CHECK RGDIR-FPPER = RGDIR-INPER.
*   ####RJ##########
    RP-REF-C2-RJ.
    RP-INIT-BUFFER.
*   ####RJ####
    RX-KEY-PERNR = PERNR-PERNR.                " #####
    UNPACK RGDIR-SEQNR TO RX-KEY-SEQNO.        " #######
    RP-IMP-C2-RJ.
    IF RP-IMP-RJ-SUBRC <> 0.
      CONTINUE.                                " ######
    ENDIF.
*   ######
    PERFORM GET_COMMON .

    PERFORM EDIT_BT_OUTPT .

  ENDLOOP.                                     " LOOP AT RGDIR
  CHECK SY-SUBRC <> 0.
  REJECT.                                      " ######

ENDFORM.                    " GET_BT
*&---------------------------------------------------------------------*
*&      Form  EDIT_BT_OUTPT
*&---------------------------------------------------------------------*
*       ########(##############)
*----------------------------------------------------------------------*
FORM EDIT_BT_OUTPT .
*
  DATA: LWK_FLG_APPEND TYPE C.

  LOOP AT TAB_BASE INTO STR_BASE .
    LOOP AT BT WHERE LGART = STR_BASE-LGART.
      CLEAR: STR_BANK.
*     ##(#######)####
      IF  STR_BASE-UNTWT  =  CNS_BETRG .            " ##
        STR_BANK-BETRG  =  BT-BETRG * WK_CURRENCY . " #####
      ENDIF.
      STR_BANK-BANKL  =  BT-BANKL .                 " #####
      STR_BANK-BKONT  =  BT-BKONT .                 " ######
      STR_BANK-BANKN  =  BT-BANKN .                 " ####
      STR_BANK-EMFTX  =  BT-EMFTX .                 " ####
*     ##################
      SELECT SINGLE BANKA BRNCH FROM BNKA
                         INTO (STR_BANK-BANKA , STR_BANK-BRNCH)
                         WHERE BANKS = CNS_JAPAN
                         AND   BANKL = BT-BANKL.
      CASE BT-BKONT .                               " ########
        WHEN CNS_BKONT_01 .
          STR_BANK-BKOTX = CNS_TXT_FUTU .           " ##
        WHEN CNS_BKONT_02 .
          STR_BANK-BKOTX = CNS_TXT_TOZA .           " ##
        WHEN CNS_BKONT_04 .
          STR_BANK-BKOTX = CNS_TXT_CHOCHIKU .       " ##
        WHEN CNS_BKONT_09 .
          STR_BANK-BKOTX = CNS_TXT_OTHER .          " ######
      ENDCASE.
      MOVE-CORRESPONDING STR_COMMON TO STR_BANK .
      APPEND STR_BANK TO TAB_BANK.
      LWK_FLG_APPEND = CNS_X.
    ENDLOOP.
  ENDLOOP.
* ####################
  CHECK LWK_FLG_APPEND IS INITIAL.
  CLEAR: STR_BANK.
  MOVE-CORRESPONDING STR_COMMON TO STR_BANK .
  APPEND STR_BANK TO TAB_BANK.
*
ENDFORM.                    " EDIT_BT_OUTPT
*&---------------------------------------------------------------------*
*&      Form  GET_RT_OTHER
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      -->$_IN_PAYTY : #######
*      -->$_IN_PAYID : ######
*----------------------------------------------------------------------*
FORM GET_RT_OTHER USING $_IN_PAYTY TYPE PC261A-PAYTY
                        $_IN_PAYID TYPE PC261A-PAYID .

* #########
  CD-KEY-PERNR = PERNR-PERNR.                  " #######
  RP-IMP-C2-CU.                                " RGDIR####
  IF RP-IMP-CD-SUBRC <> 0.
    REJECT.                                    " ######
  ENDIF.

***** START(#003) DEL: 2004/08/30 Y.MACHIDA
* LOOP AT RGDIR WHERE PAYDT+0(6) BETWEEN PN-BEGDA+0(6) AND PN-ENDDA+0(6)
*               AND   PAYTY = $_IN_PAYTY        " #######
*               AND   PAYID = $_IN_PAYID        " ######
*               AND   INPER = '000000'.         " ########
***** E N D(#003) DEL: 2004/08/30 Y.MACHIDA

***** START(#004) DEL: 2005/02/24 A.HANZAWA
***** START(#003) ADD: 2004/08/30 Y.MACHIDA
* LOOP AT RGDIR WHERE PAYDT+0(6) BETWEEN PN-BEGPS+0(6) AND PN-ENDPS+0(6)
*               AND   PAYTY = $_IN_PAYTY        " #######
*               AND   PAYID = $_IN_PAYID        " ######
*               AND   INPER = '000000'.         " ########
***** E N D(#003) ADD: 2004/08/30 Y.MACHIDA
***** E N D(#004) DEL: 2002/02/24 A.HANZAWA

***** START(#004) ADD: 2005/02/24 A.HANZAWA
  LOOP AT RGDIR WHERE PAYDT+0(6) = PN-PAPER
                AND   PAYTY = $_IN_PAYTY        " #######
                AND   PAYID = $_IN_PAYID        " ######
                AND   INPER = '000000'.         " ########
***** E N D(#004) ADD: 2002/02/24 A.HANZAWA

*   ####RJ##########
    RP-REF-C2-RJ.
    RP-INIT-BUFFER.
*   ####RJ####
    RX-KEY-PERNR = PERNR-PERNR.                " #####
    UNPACK RGDIR-SEQNR TO RX-KEY-SEQNO.        " #######
    RP-IMP-C2-RJ.
    IF RP-IMP-RJ-SUBRC <> 0.
      CONTINUE.                                " ######
    ENDIF.
*   ######
    PERFORM GET_COMMON .

    PERFORM EDIT_RT_OUTPT USING CNS_ITEM_KYUYO.

    MOVE-CORRESPONDING STR_COMMON TO STR_KYUYO .
    APPEND STR_KYUYO TO TAB_KYUYO.
  ENDLOOP.                                     " LOOP AT RGDIR
  CHECK SY-SUBRC <> 0.
  REJECT.                                      " ######

ENDFORM.                    " GET_RT_OTHER
*&---------------------------------------------------------------------*
*&      Form  GET_BT_OTHER
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
*      -->$_IN_PAYTY : #######
*      -->$_IN_PAYID : ######
*----------------------------------------------------------------------*
FORM GET_BT_OTHER USING $_IN_PAYTY TYPE PC261A-PAYTY
                        $_IN_PAYID TYPE PC261A-PAYID .

* #########
  CD-KEY-PERNR = PERNR-PERNR.                  " #######
  RP-IMP-C2-CU.                                " RGDIR####
  IF RP-IMP-CD-SUBRC <> 0.
    REJECT.                                    " ######
  ENDIF.

***** START(#003) DEL: 2004/08/30 Y.MACHIDA
* LOOP AT RGDIR WHERE PAYDT+0(6) BETWEEN PN-BEGDA+0(6) AND PN-ENDDA+0(6)
*               AND   PAYTY = $_IN_PAYTY          " #######
*               AND   PAYID = $_IN_PAYID          " ######
*               AND   INPER = '000000'.           " ########
***** E N D(#003) DEL: 2004/08/30 Y.MACHIDA

***** START(#004) DEL: 2005/02/24 A.HANZAWA
***** START(#003) ADD: 2004/08/30 Y.MACHIDA
* LOOP AT RGDIR WHERE PAYDT+0(6) BETWEEN PN-BEGPS+0(6) AND PN-ENDPS+0(6)
*               AND   PAYTY = $_IN_PAYTY          " #######
*               AND   PAYID = $_IN_PAYID          " ######
*               AND   INPER = '000000'.           " ########
***** E N D(#003) ADD: 2004/08/30 Y.MACHIDA
***** E N D(#004) DEL: 2005/02/24 A.HANZAWA

***** START(#004) ADD: 2005/02/24 A.HANZAWA
  LOOP AT RGDIR WHERE PAYDT+0(6) = PN-PAPER
                AND   PAYTY = $_IN_PAYTY        " #######
                AND   PAYID = $_IN_PAYID        " ######
                AND   INPER = '000000'.         " ########
***** E N D(#004) ADD: 2002/02/24 A.HANZAWA

*   ####RJ##########
    RP-REF-C2-RJ.
    RP-INIT-BUFFER.
*   ####RJ####
    RX-KEY-PERNR = PERNR-PERNR.                " #####
    UNPACK RGDIR-SEQNR TO RX-KEY-SEQNO.        " #######
    RP-IMP-C2-RJ.
    IF RP-IMP-RJ-SUBRC <> 0.
      CONTINUE.                                " ######
    ENDIF.
*   ######
    PERFORM GET_COMMON .

    PERFORM EDIT_BT_OUTPT .

  ENDLOOP.                                     " LOOP AT RGDIR
  CHECK SY-SUBRC <> 0.
  REJECT.                                      " ######

ENDFORM.                    " GET_BT_OTHER
*&---------------------------------------------------------------------*
*&      Form  GET_YJ
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->$_IN_SRTFD : ######
*----------------------------------------------------------------------*
FORM GET_YJ USING $_IN_SRTFD .

***** START(#004) DEL: 2005/02/24 A.HANZAWA
*  WK_SRTFDLOW+0(8)   = PERNR-PERNR.              " #####
*  WK_SRTFDLOW+14(2)  = $_IN_SRTFD.
*  WK_SRTFDHIGH+0(8)  = PERNR-PERNR.              " #####
*  WK_SRTFDHIGH+14(2) = $_IN_SRTFD.
***** E N D(#004) DEL: 2005/02/24 A.HANZAWA

***** START(#004) ADD: 2005/02/24 A.HANZAWA
  GV_SRTFD+0(8)   = PERNR-PERNR.
  GV_SRTFD+14(2) = $_IN_SRTFD.
***** E N D(#004) ADD: 2005/02/24 A.HANZAWA

* #####YJ######
***** START(#004) DEL: 2005/02/24 A.HANZAWA
*  SELECT * FROM PCL2 WHERE RELID = CNS_RELID_YJ
*                     AND  SRTFD BETWEEN WK_SRTFDLOW AND WK_SRTFDHIGH
*                     ORDER BY SRTFD ASCENDING.
***** E N D(#004) DEL: 2005/02/24 A.HANZAWA

***** START(#004) ADD: 2005/02/24 A.HANZAWA
  SELECT * FROM PCL2 WHERE RELID = CNS_RELID_YJ
                     AND  SRTFD = GV_SRTFD
                     ORDER BY SRTFD ASCENDING.
***** E N D(#004) ADD: 2005/02/24 A.HANZAWA

    CLEAR : STR_NECHO.
    YJ-KEY = PCL2-SRTFD.                           "####
    RP-IMP-C2-YJ.
    IF RP-IMP-YJ-SUBRC <> 0.
      CONTINUE.
    ENDIF.
*   ######
    PERFORM GET_COMMON .
*   ######
    PERFORM GET_YTT .

    PERFORM EDIT_RT_OUTPT USING CNS_ITEM_NENCHO.

    MOVE-CORRESPONDING STR_COMMON TO STR_NECHO .
    APPEND STR_NECHO TO TAB_NENCHO.
  ENDSELECT.
  IF SY-SUBRC <> 0.
    REJECT.
  ENDIF.

ENDFORM.                    " GET_YJ
*&---------------------------------------------------------------------*
*&      Form  GET_YTT
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM GET_YTT.

* ######################(##)####(##)#
* ##/#(##)#####(##)###
  LOOP AT YTT WHERE INFTY = CNS_INFTY_NENCHO .
    STR_NECHO-TXTID = YTT-TXTID .               " ####
    STR_NECHO-YEAID = YTT-YEAID .               " ######
    STR_NECHO-TD1ID = YTT-TD1ID .               " ###(##)
    STR_NECHO-TD2ID = YTT-TD2ID .               " ###(##)
    STR_NECHO-TD3ID = YTT-TD3ID .               " ##/#(##)
    STR_NECHO-TD4ID = YTT-TD4ID .               " ####(##)
*   ########
    SELECT SINGLE TXTYT FROM T5J87 INTO STR_NECHO-TXTYT
                        WHERE LANGU = SY-LANGU
                        AND   TXTYP = STR_NECHO-TXTID .

  ENDLOOP.

* #######
  LOOP AT YTT WHERE INFTY = CNS_INFTY_FAMILY
              AND   SUBTY = CNS_SUBTY_FUYOU.
    EXIT.
  ENDLOOP.
  IF SY-SUBRC = 0.
    STR_NECHO-HGFNM = CNS_HGFNM_1.
  ELSE.
    STR_NECHO-HGFNM = CNS_HGFNM_0.
  ENDIF.

* #######
  LOOP AT YTT WHERE SUBTY <> CNS_SUBTY_FUYOU
              AND   DP1ID =  CNS_YTT_DP1ID_1.
    STR_NECHO-OTHNM = STR_NECHO-OTHNM + 1 .
  ENDLOOP.

* ######
  LOOP AT YTT WHERE DP2ID =  CNS_YTT_DP2ID_1.
    STR_NECHO-OLDNM = STR_NECHO-OLDNM + 1 .
  ENDLOOP.

* ########
  LOOP AT YTT WHERE DP2ID =  CNS_YTT_DP2ID_2.
    STR_NECHO-DOFNM = STR_NECHO-DOFNM + 1 .
  ENDLOOP.

* ######
  LOOP AT YTT WHERE DP2ID =  CNS_YTT_DP2ID_3.
    STR_NECHO-TFUNM = STR_NECHO-TFUNM + 1 .
  ENDLOOP.

* #########
  LOOP AT YTT WHERE DP3ID =  CNS_YTT_DP3ID_1.
    STR_NECHO-ISFNM = STR_NECHO-ISFNM + 1 .
  ENDLOOP.

* #########
  LOOP AT YTT WHERE DP3ID =  CNS_YTT_DP3ID_2.
    STR_NECHO-TSFNM = STR_NECHO-TSFNM + 1 .
  ENDLOOP.

* ###########
  LOOP AT YTT WHERE DP3ID =  CNS_YTT_DP3ID_3.
    STR_NECHO-DTSNM = STR_NECHO-DTSNM + 1 .
  ENDLOOP.


ENDFORM.                    " GET_YTT
*&---------------------------------------------------------------------*
*&      Form  SET_HEAD
*&---------------------------------------------------------------------*
*       #####(##)
*----------------------------------------------------------------------*
*      -->$_IN_ITEM     : ##
*      -->$_IN_WK_OUTNM : ####
*      -->$_IN_WK_LGART : #######
*----------------------------------------------------------------------*
FORM SET_HEAD USING $_IN_ITEM
                    $_IN_WK_OUTNM
                    $_IN_WK_LGART.
* #########
  DATA: LWK_NAME(40) TYPE C.

  IF $_IN_WK_OUTNM IS INITIAL.
*   #############
    SELECT SINGLE LGTXT FROM T512T INTO T512T-LGTXT
                                   WHERE SPRSL = SY-LANGU
                                   AND   MOLGA = CNS_MOL_JPN
                                   AND   LGART = $_IN_WK_LGART.
    IF SY-SUBRC = 0.
      LWK_NAME = T512T-LGTXT.
    ENDIF.
  ELSE.
    LWK_NAME = $_IN_WK_OUTNM .
  ENDIF.
  PERFORM CATALOG_KYUYO USING  $_IN_ITEM
                               LWK_NAME
                               FLG_ITEM .
*
ENDFORM.                    " SET_HEAD
*&---------------------------------------------------------------------*
*&      Form  HELP_VIEW
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      -->$_IN_LGART  #######
*----------------------------------------------------------------------*
FORM HELP_VIEW USING    $_IN_LGART.

* ########
  TYPES : BEGIN OF LTYP_VALUETAB,
            VALUE(40) TYPE C,
          END OF LTYP_VALUETAB.
  TYPES : BEGIN OF LTYP_T512W,
            MOLGA TYPE T512W-MOLGA,
            LGART TYPE T512W-LGART,
          END OF LTYP_T512W.

  DATA : LTAB_FIELDTAB  TYPE STANDARD TABLE OF DFIES
                        INITIAL SIZE 100,
         LTAB_RETURNTAB TYPE STANDARD TABLE OF DDSHRETVAL
                        INITIAL SIZE 100,
         LTAB_VALUETAB  TYPE STANDARD TABLE OF LTYP_VALUETAB
                        INITIAL SIZE 100,
         LTAB_T512W     TYPE STANDARD TABLE OF LTYP_T512W
                        INITIAL SIZE 1000.
*##########
  DATA : LSTR_FIELDTAB  TYPE DFIES,
         LSTR_RETURNTAB TYPE DDSHRETVAL,
         LSTR_VALUETAB  TYPE LTYP_VALUETAB,
         LSTR_T512W     TYPE LTYP_T512W.
*#########
  DATA : LWK_DYNPPROG   TYPE SY-REPID,
         LWK_DYNPNR     TYPE SY-DYNNR.

  REFRESH : LTAB_FIELDTAB,
            LTAB_RETURNTAB,
            LTAB_VALUETAB.

  SELECT MOLGA LGART FROM T512W INTO TABLE LTAB_T512W
         WHERE MOLGA = CNS_MOL_JPN
           AND ENDDA = CNS_HIGHDATE.

  LOOP AT LTAB_T512W INTO LSTR_T512W.
    SELECT SINGLE * FROM T512T WHERE SPRSL = SY-LANGU
                                 AND MOLGA = LSTR_T512W-MOLGA
                                 AND LGART = LSTR_T512W-LGART.
    IF SY-SUBRC = 0.
      LSTR_VALUETAB-VALUE = T512T-LGART.
      APPEND LSTR_VALUETAB TO LTAB_VALUETAB.
      LSTR_VALUETAB-VALUE = T512T-LGTXT.
      APPEND LSTR_VALUETAB TO LTAB_VALUETAB.
    ENDIF.
  ENDLOOP.

  LSTR_FIELDTAB-TABNAME    = CNS_T512T.                     " T512T
  LSTR_FIELDTAB-FIELDNAME  = CNS_LGART.                     " LGART
  APPEND LSTR_FIELDTAB TO LTAB_FIELDTAB.
  LSTR_FIELDTAB-TABNAME    = CNS_T512T.                     " T512T
  LSTR_FIELDTAB-FIELDNAME  = CNS_LGTXT.                     " LGTXT
  APPEND LSTR_FIELDTAB TO LTAB_FIELDTAB.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
*     DDIC_STRUCTURE         = ' '
      RETFIELD               = 'LGART'
*     PVALKEY                = ' '
      DYNPPROG               = LWK_DYNPPROG
      DYNPNR                 = LWK_DYNPNR
*     DYNPROFIELD            = ' '
*     STEPL                  = 0
*     WINDOW_TITLE           =
*     VALUE                  = ' '
*     VALUE_ORG              = 'C'
*     MULTIPLE_CHOICE        = ' '
*     DISPLAY                = ' '
*     CALLBACK_PROGRAM       = ' '
*     CALLBACK_FORM          = ' '
    TABLES
      VALUE_TAB              = LTAB_VALUETAB
      FIELD_TAB              = LTAB_FIELDTAB
      RETURN_TAB             = LTAB_RETURNTAB
*     DYNPFLD_MAPPING        =
    EXCEPTIONS
      PARAMETER_ERROR        = 1
      NO_VALUES_FOUND        = 2
      OTHERS                 = 3.

  IF SY-SUBRC = 0.
    LOOP AT LTAB_RETURNTAB INTO LSTR_RETURNTAB.
      $_IN_LGART = LSTR_RETURNTAB-FIELDVAL.
      EXIT.
    ENDLOOP.
  ENDIF.

ENDFORM.                    " HELP_VIEW
*&---------------------------------------------------------------------*
*&      Form  BUILD_CATALOG
*&---------------------------------------------------------------------*
*       ALV#########
*----------------------------------------------------------------------*
FORM BUILD_CATALOG .
* ##########(ALV)
  PERFORM CATALOG_COMMON USING TAB_FIELDCAT[].

* ######
  IF  P_GETU_M  =  CNS_RADIO_ON OR
      P_TEIK_M  =  CNS_RADIO_ON OR
      P_RIN_M   =  CNS_RADIO_ON OR
      P_TAI_M   =  CNS_RADIO_ON.
*   ###########(ALV)
    PERFORM CATALOG_BANK USING TAB_FIELDCAT[].
  ENDIF.

* ####
  IF  P_NEN    =  CNS_RADIO_ON OR
      P_NEN_M  =  CNS_RADIO_ON OR
      P_NEN_K  =  CNS_RADIO_ON .
*   ###########(ALV)
    PERFORM CATALOG_NENCHO USING TAB_FIELDCAT[].
  ENDIF.

ENDFORM.                    " BUILD_CATALOG
*&---------------------------------------------------------------------*
*&      Form  ALV_GRID_DISPLAY
*&---------------------------------------------------------------------*
*       ALV####
*----------------------------------------------------------------------*
*      -->$_IN_CNS_TAB  ######
*----------------------------------------------------------------------*
FORM ALV_GRID_DISPLAY  TABLES    $_IN_CNS_TAB .
*#########
  DATA: LWK_ERROR TYPE I.
*
  PERFORM EVENTTAB_BUILD USING TAB_EVENTS[].

***** START(#003) DEL: 2004/08/30 Y.MACHIDA
*  PERFORM COMMENT_BUILD  USING TAB_LIST_TOP_OF_PAGE[]
*                               WK_PROCESS
*                               PN-BEGDA
*                               PN-ENDDA.
***** E N D(#003) DEL: 2004/08/30 Y.MACHIDA

***** START(#004) DEL: 2005/02/24 A.HANZAWA
***** START(#003) ADD: 2004/08/30 Y.MACHIDA
*  PERFORM COMMENT_BUILD  USING TAB_LIST_TOP_OF_PAGE[]
*                               WK_PROCESS
*                               PN-BEGPS
*                               PN-ENDPS.
***** E N D(#003) ADD: 2004/08/30 Y.MACHIDA
***** E N D(#004) DEL: 2005/02/24 A.HANZAWA

***** START(#004) ADD: 2005/02/24 A.HANZAWA
  PERFORM COMMENT_BUILD  USING TAB_LIST_TOP_OF_PAGE[]
                               WK_PROCESS
                               PN-BEGPS
                               PN-ENDPS
                               PN-PAPER.
***** E N D(#004) ADD: 2005/02/24 A.HANZAWA

*  ALV##
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      I_CALLBACK_PROGRAM = SY-REPID
      IT_FIELDCAT        = TAB_FIELDCAT
      I_BUFFER_ACTIVE    = CNS_ALV_BUF
      IT_EVENTS          = TAB_EVENTS[]
      I_SAVE             = CNS_ALV_SAVE  " A = All => Standard &User
    TABLES
      T_OUTTAB           = $_IN_CNS_TAB.

  SORT TAB_ERROR BY PERNR.

* #######################
  LOOP AT TAB_ERROR INTO STR_ERROR .
    FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
    WRITE: /001 STR_ERROR-PERNR ,
            015 STR_ERROR-ENAME .
    CLEAR: STR_ERROR.
  ENDLOOP.

  FORMAT COLOR OFF.

  DESCRIBE TABLE TAB_ERROR LINES LWK_ERROR.

  IF NOT LWK_ERROR IS INITIAL.
    FLG_PAGE = CNS_X.
    NEW-PAGE.
  WRITE: / DIVIDE,                  " **********************************
         / MSG_NG,                  " #####
           LWK_ERROR,
           KEN,                     " #
         / DIVIDE.                  " **********************************
    WRITE:35  SPACE.                  "DUMMY
  ENDIF.
*
ENDFORM.                    " ALV_GRID_DISPLAY
*&---------------------------------------------------------------------*
*&      Form  HELP_PATTERN
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*      -->$_IN_P_OUTPT  #####:######
*----------------------------------------------------------------------*
FORM HELP_PATTERN  USING    $_IN_P_OUTPT.
* ########
  TYPES : BEGIN OF LTYP_VALUETAB,
            VALUE(40) TYPE C,
          END OF LTYP_VALUETAB.

***** Start(#001) ADD: 2004/08/03 C.KAGUCHI
  TYPES : BEGIN OF LTYP_CALC,
            BUKRS TYPE ZHRBPJPT_CALDL-ZZBUKRS,
            OUTPT TYPE ZHRBPJPT_CALDL-ZZOUTPT,
          END OF LTYP_CALC.
***** E n d(#001) ADD: 2004/08/03 C.KAGUCHI

  DATA : LTAB_FIELDTAB  TYPE STANDARD TABLE OF DFIES
                        INITIAL SIZE 100,
         LTAB_RETURNTAB TYPE STANDARD TABLE OF DDSHRETVAL
                        INITIAL SIZE 100,
         LTAB_VALUETAB  TYPE STANDARD TABLE OF LTYP_VALUETAB
                        INITIAL SIZE 100,
***** Start(#001) DEL: 2004/08/03 C.KAGUCHI
*         LTAB_CALC      TYPE STANDARD TABLE OF TYP_CALC
*                        INITIAL SIZE  30.
***** E n d(#001) DEL: 2004/08/03 C.KAGUCHI
***** Start(#001) ADD: 2004/08/03 C.KAGUCHI
         LTAB_CALC      TYPE STANDARD TABLE OF LTYP_CALC
                        INITIAL SIZE  30.
***** E n d(#001) ADD: 2004/08/03 C.KAGUCHI

*##########
  DATA : LSTR_FIELDTAB  TYPE DFIES,
         LSTR_RETURNTAB TYPE DDSHRETVAL,
         LSTR_VALUETAB  TYPE LTYP_VALUETAB,
***** Start(#001) DEL: 2004/08/03 C.KAGUCHI
*         LSTR_CALC      TYPE TYP_CALC.
***** E n d(#001) DEL: 2004/08/03 C.KAGUCHI
***** Start(#001) ADD: 2004/08/03 C.KAGUCHI
         LSTR_CALC      TYPE LTYP_CALC.
***** E n d(#001) ADD: 2004/08/03 C.KAGUCHI

*#########
  DATA : LWK_DYNPPROG   TYPE SY-REPID,
         LWK_DYNPNR     TYPE SY-DYNNR.

  REFRESH : LTAB_FIELDTAB,
            LTAB_RETURNTAB,
            LTAB_VALUETAB.

***** Start(#001) DEL: 2004/08/03 C.KAGUCHI
*  LTAB_CALC[] = TAB_CALC[].
*  DELETE ADJACENT DUPLICATES FROM LTAB_CALC COMPARING BUKRS OUTPT.
***** E n d(#001) DEL: 2004/08/03 C.KAGUCHI
***** Start(#001) ADD: 2004/08/03 C.KAGUCHI
  SELECT DISTINCT ZZBUKRS ZZOUTPT FROM ZHRBPJPT_CALDL
                                  INTO TABLE LTAB_CALC.
***** E n d(#001) ADD: 2004/08/03 C.KAGUCHI

  SORT LTAB_CALC BY BUKRS
                    OUTPT.

  LOOP AT LTAB_CALC INTO LSTR_CALC.
    LSTR_VALUETAB-VALUE = LSTR_CALC-BUKRS.
    APPEND LSTR_VALUETAB TO LTAB_VALUETAB.
    LSTR_VALUETAB-VALUE = LSTR_CALC-OUTPT.
    APPEND LSTR_VALUETAB TO LTAB_VALUETAB.
  ENDLOOP.

  LSTR_FIELDTAB-FIELDNAME  = CNS_P_BUKRS.
  LSTR_FIELDTAB-INTTYPE    = CNS_C.
  LSTR_FIELDTAB-INTLEN     = CNS_LENGTH.
  LSTR_FIELDTAB-LANGU      = CNS_LANGU.
  LSTR_FIELDTAB-OUTPUTLEN  = CNS_LENGTH.
  LSTR_FIELDTAB-DATATYPE   = CNS_CHAR.
  LSTR_FIELDTAB-SCRTEXT_S  = CNS_BUKRS.
  LSTR_FIELDTAB-SCRTEXT_M  = CNS_BUKRS.
  LSTR_FIELDTAB-SCRTEXT_L  = CNS_BUKRS.

  APPEND LSTR_FIELDTAB TO LTAB_FIELDTAB.

  LSTR_FIELDTAB-FIELDNAME  = CNS_P_OUTPT.
  LSTR_FIELDTAB-INTTYPE    = CNS_C.
  LSTR_FIELDTAB-INTLEN     = CNS_LENGTH.
  LSTR_FIELDTAB-OUTPUTLEN  = CNS_LENGTH.
  LSTR_FIELDTAB-LANGU      = CNS_LANGU.
  LSTR_FIELDTAB-DATATYPE   = CNS_CHAR.
  LSTR_FIELDTAB-SCRTEXT_S  = CNS_PATTERN.
  LSTR_FIELDTAB-SCRTEXT_M  = CNS_PATTERN.
  LSTR_FIELDTAB-SCRTEXT_L  = CNS_PATTERN.
  APPEND LSTR_FIELDTAB TO LTAB_FIELDTAB.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
*     DDIC_STRUCTURE         = ' '
      RETFIELD               = CNS_F4_OUTPT
*     PVALKEY                = ' '
      DYNPPROG               = LWK_DYNPPROG
      DYNPNR                 = LWK_DYNPNR
*     DYNPROFIELD            = ' '
*     STEPL                  = 0
*     WINDOW_TITLE           =
*     VALUE                  = ' '
*     VALUE_ORG              = 'C'
*     MULTIPLE_CHOICE        = ' '
*     DISPLAY                = ' '
*     CALLBACK_PROGRAM       = ' '
*     CALLBACK_FORM          = ' '
    TABLES
      VALUE_TAB              = LTAB_VALUETAB
      FIELD_TAB              = LTAB_FIELDTAB
      RETURN_TAB             = LTAB_RETURNTAB
*     DYNPFLD_MAPPING        =
    EXCEPTIONS
      PARAMETER_ERROR        = 1
      NO_VALUES_FOUND        = 2
      OTHERS                 = 3.

  IF SY-SUBRC = 0.
    LOOP AT LTAB_RETURNTAB INTO LSTR_RETURNTAB.
      $_IN_P_OUTPT = LSTR_RETURNTAB-FIELDVAL.
      EXIT.
    ENDLOOP.
  ENDIF.

ENDFORM.                    " HELP_PATTERN
*&---------------------------------------------------------------------*
*&      Form  CALCULATE
*&---------------------------------------------------------------------*
*      #######
*----------------------------------------------------------------------*
*      <--$_OT_WK_ITEM  ####
*----------------------------------------------------------------------*
FORM CALCULATE CHANGING $_OT_WK_ITEM.
*
  LOOP AT RT WHERE LGART = STR_BASE-LGART.
    CATCH SYSTEM-EXCEPTIONS ARITHMETIC_ERRORS = 1.
*     ##(#######)####
      CASE STR_BASE-UNTWT.
        WHEN  CNS_BETRG.                                   " ##
*         ##/######## ##
          FLG_ITEM =  CNS_X.
*         ####
          CASE STR_BASE-FUGOU .                  " ##
            WHEN CNS_PLUS .                                " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM + RT-BETRG * WK_CURRENCY .
            WHEN CNS_MINUS .                               " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM - RT-BETRG * WK_CURRENCY .
            WHEN CNS_MULTIPLY .                            " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM * RT-BETRG * WK_CURRENCY .
            WHEN CNS_DIVIDE .                              " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM / ( RT-BETRG * WK_CURRENCY  ).
          ENDCASE.
        WHEN  CNS_ANZHL.                                   " ##
*         ####
          CASE STR_BASE-FUGOU .                  " ##
            WHEN CNS_PLUS .                                " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM + RT-ANZHL .
            WHEN CNS_MINUS .                               " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM - RT-ANZHL .
            WHEN CNS_MULTIPLY .                            " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM * RT-ANZHL .
            WHEN CNS_DIVIDE .                              " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM / RT-ANZHL .

          ENDCASE.
        WHEN  CNS_BETPE.                                   " #
*         ##/######## ##
          FLG_ITEM =  CNS_X.
*         ####
          CASE STR_BASE-FUGOU .                  " ##
            WHEN CNS_PLUS .                                " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM + RT-BETPE * WK_CURRENCY .
            WHEN CNS_MINUS .                               " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM - RT-BETPE * WK_CURRENCY .
            WHEN CNS_MULTIPLY .                            " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM * RT-BETPE * WK_CURRENCY .
            WHEN CNS_DIVIDE .                              " ##
              $_OT_WK_ITEM = $_OT_WK_ITEM / ( RT-BETPE * WK_CURRENCY  ).

          ENDCASE.
      ENDCASE.
    ENDCATCH.

    IF SY-SUBRC <> 0.
      WK_SUBRC = SY-SUBRC.
      FLG_ERROR = CNS_X.
    ENDIF.

  ENDLOOP.
*
ENDFORM.                    " CALCULATE
*&---------------------------------------------------------------------*
*&      Form  HELP_UNTWT
*&---------------------------------------------------------------------*
*       #################
*----------------------------------------------------------------------*
*      -->$_IN_P_UNTWT  ##(#######)
*----------------------------------------------------------------------*
FORM HELP_UNTWT  USING    $_IN_P_UNTWT.
* ########
  TYPES : BEGIN OF LTYP_VALUETAB,
            VALUE(40) TYPE C,
          END OF LTYP_VALUETAB.

  TYPES : BEGIN OF LTYP_UNTWT,   " ###########
            UNTWT     TYPE C,
            TEXT(30)  TYPE C,
          END OF LTYP_UNTWT.

  DATA : LTAB_FIELDTAB  TYPE STANDARD TABLE OF DFIES
                        INITIAL SIZE 100,
         LTAB_RETURNTAB TYPE STANDARD TABLE OF DDSHRETVAL
                        INITIAL SIZE 100,
         LTAB_VALUETAB  TYPE STANDARD TABLE OF LTYP_VALUETAB
                        INITIAL SIZE 100,
         LTAB_UNTWT     TYPE STANDARD TABLE OF LTYP_UNTWT
                        INITIAL SIZE 10.


*##########
  DATA : LSTR_FIELDTAB  TYPE DFIES,
         LSTR_RETURNTAB TYPE DDSHRETVAL,
         LSTR_VALUETAB  TYPE LTYP_VALUETAB,
         LSTR_UNTWT     TYPE LTYP_UNTWT.

*#########
  DATA : LWK_DYNPPROG   TYPE SY-REPID,
         LWK_DYNPNR     TYPE SY-DYNNR.

  REFRESH : LTAB_FIELDTAB,
            LTAB_RETURNTAB,
            LTAB_VALUETAB.

  CLEAR: LSTR_FIELDTAB,
         LSTR_UNTWT.
*  #########
  LSTR_UNTWT-UNTWT =  CNS_BETRG.         " ##
  LSTR_UNTWT-TEXT  =  CNS_TXT01.
  APPEND LSTR_UNTWT TO LTAB_UNTWT.
  CLEAR LSTR_UNTWT.
*
  LSTR_UNTWT-UNTWT =  CNS_ANZHL.         " ##
  LSTR_UNTWT-TEXT  =  CNS_TXT02.
  APPEND LSTR_UNTWT TO LTAB_UNTWT.
  CLEAR LSTR_UNTWT.
*
  LSTR_UNTWT-UNTWT =  CNS_BETPE.         " #
  LSTR_UNTWT-TEXT  =  CNS_TXT03.
  APPEND LSTR_UNTWT TO LTAB_UNTWT.
  CLEAR LSTR_UNTWT.

* #####
  LOOP AT LTAB_UNTWT INTO LSTR_UNTWT.
    LSTR_VALUETAB-VALUE = LSTR_UNTWT-UNTWT.
    APPEND LSTR_VALUETAB TO LTAB_VALUETAB.
    LSTR_VALUETAB-VALUE = LSTR_UNTWT-TEXT.
    APPEND LSTR_VALUETAB TO LTAB_VALUETAB.
  ENDLOOP.

*  #######
  CLEAR: LSTR_FIELDTAB.
  LSTR_FIELDTAB-FIELDNAME  = CNS_UNTWT.
  LSTR_FIELDTAB-INTTYPE    = CNS_C.
  LSTR_FIELDTAB-INTLEN     = CNS_LENGTH_1.
  LSTR_FIELDTAB-LANGU      = CNS_LANGU.
  LSTR_FIELDTAB-OUTPUTLEN  = CNS_LENGTH_1.
  LSTR_FIELDTAB-DATATYPE   = CNS_CHAR.
  LSTR_FIELDTAB-SCRTEXT_S  = CNS_CODE.
  LSTR_FIELDTAB-SCRTEXT_M  = CNS_CODE.
  LSTR_FIELDTAB-SCRTEXT_L  = CNS_CODE.

  APPEND LSTR_FIELDTAB TO LTAB_FIELDTAB.
*
  CLEAR: LSTR_FIELDTAB.
  LSTR_FIELDTAB-FIELDNAME  = CNS_TEXT.
  LSTR_FIELDTAB-INTTYPE    = CNS_C.
  LSTR_FIELDTAB-INTLEN     = CNS_LENGTH_30.
  LSTR_FIELDTAB-OUTPUTLEN  = CNS_LENGTH_30.
  LSTR_FIELDTAB-LANGU      = CNS_LANGU.
  LSTR_FIELDTAB-DATATYPE   = CNS_CHAR.
  LSTR_FIELDTAB-SCRTEXT_S  = CNS_CONTENTS.
  LSTR_FIELDTAB-SCRTEXT_M  = CNS_CONTENTS.
  LSTR_FIELDTAB-SCRTEXT_L  = CNS_CONTENTS.
  APPEND LSTR_FIELDTAB TO LTAB_FIELDTAB.

*
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
*     DDIC_STRUCTURE         = ' '
      RETFIELD               = CNS_F4_UNTWT
*     PVALKEY                = ' '
      DYNPPROG               = LWK_DYNPPROG
      DYNPNR                 = LWK_DYNPNR
*     DYNPROFIELD            = ' '
*     STEPL                  = 0
*     WINDOW_TITLE           =
*     VALUE                  = ' '
*     VALUE_ORG              = 'C'
*     MULTIPLE_CHOICE        = ' '
*     DISPLAY                = ' '
*     CALLBACK_PROGRAM       = ' '
*     CALLBACK_FORM          = ' '
    TABLES
      VALUE_TAB              = LTAB_VALUETAB
      FIELD_TAB              = LTAB_FIELDTAB
      RETURN_TAB             = LTAB_RETURNTAB
*     DYNPFLD_MAPPING        =
    EXCEPTIONS
      PARAMETER_ERROR        = 1
      NO_VALUES_FOUND        = 2
      OTHERS                 = 3.

  IF SY-SUBRC = 0.
    LOOP AT LTAB_RETURNTAB INTO LSTR_RETURNTAB.
      $_IN_P_UNTWT = LSTR_RETURNTAB-FIELDVAL.
      EXIT.
    ENDLOOP.
  ENDIF.
ENDFORM.                    " HELP_UNTWT
*&---------------------------------------------------------------------*
*&      Form  CHECK_PATTERN
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM CHECK_PATTERN .
*
***** Start(#001) ADD: 2004/08/03 C.KAGUCHI
  DATA LWK_OUTPT TYPE ZHRBPJPT_CALDL-ZZOUTPT.
***** E n d(#001) ADD: 2004/08/03 C.KAGUCHI

  CLEAR: WK_BUKRS.
*
  IF P_BUKRS IS INITIAL.                              " #####
    SET CURSOR FIELD 'P_BUKRS'.
    MESSAGE E610(ZHRBPJP)
       WITH CNS_BUKRS.
*   &#########
  ELSE.
    SELECT SINGLE BUKRS FROM T001 INTO WK_BUKRS
                        WHERE BUKRS = P_BUKRS.
    IF SY-SUBRC <> 0.
      SET CURSOR FIELD 'P_BUKRS'.
      MESSAGE E606(ZHRBPJP)
         WITH CNS_BUKRS.
    ENDIF.
  ENDIF.
*
  IF P_OUTPT IS INITIAL.                              " ######
    SET CURSOR FIELD 'P_OUTPT'.
    MESSAGE E610(ZHRBPJP)
       WITH CNS_PTRN_TXT.
*  &#########
  ENDIF.
*   ################DL##########
***** Start(#001) DEL: 2004/08/03 C.KAGUCHI
*    LOOP AT TAB_CALC INTO STR_CALC WHERE BUKRS = WK_BUKRS
*                                   AND   OUTPT = P_OUTPT.
*    ENDLOOP.
***** E n d(#001) DEL: 2004/08/03 C.KAGUCHI
***** Start(#001) ADD: 2004/08/03 C.KAGUCHI
  SELECT SINGLE ZZOUTPT FROM ZHRBPJPT_CALDL
                  INTO LWK_OUTPT
                  WHERE ZZBUKRS = WK_BUKRS
                  AND   ZZOUTPT = P_OUTPT.
***** E n d(#001) ADD: 2004/08/03 C.KAGUCHI
  IF SY-SUBRC = 0.
  ELSE.
    SET CURSOR FIELD 'P_OUTPT'.
    MESSAGE E625(ZHRBPJP_PY).
  ENDIF.
ENDFORM.                    " CHECK_PATTERN
*&---------------------------------------------------------------------*
*&      Form  CHECK_WAGETYPE
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM CHECK_WAGETYPE .
* #########
  RANGES: LWK_RANGE  FOR  P_LGART .
  DATA:   LWK_LINE   TYPE I .

*
*   ################ ---*
  IF P_LGART IS INITIAL .
*     #######
    IF  P_GETU_M  =  CNS_RADIO_ON
    OR  P_TEIK_M  =  CNS_RADIO_ON
    OR  P_RIN_M   =  CNS_RADIO_ON
    OR  P_TAI_M   =  CNS_RADIO_ON .
*
      LWK_RANGE-SIGN   = CNS_I .
      LWK_RANGE-OPTION = CNS_EQ .
      LWK_RANGE-LOW    = CNS_MONEY .
      APPEND LWK_RANGE TO P_LGART .
*       ################
      IF P_UNTWT IS INITIAL .
        P_UNTWT = CNS_BETRG.        " ######### : ##
*       ########## 1, 2, 3#####
      ELSEIF P_UNTWT NA CNS_P_UNTWT .
        SET CURSOR FIELD 'P_UNTWT' .
        MESSAGE E628(ZHRBPJP_PY) .
      ENDIF .
*
    ENDIF.
  ELSE.
    IF P_UNTWT = CNS_BETRG OR
       P_UNTWT = CNS_ANZHL OR
       P_UNTWT = CNS_BETPE .
*       ###################
    ELSE.
      SET CURSOR FIELD 'P_UNTWT'.
      MESSAGE E628(ZHRBPJP_PY).
    ENDIF.
  ENDIF.


  REFRESH : TAB_BASE,
            TAB_TMP_BASE.
*   ##########
  SELECT LGART FROM T512W INTO TABLE TAB_LGART
                          WHERE MOLGA =  CNS_MOL_JPN
                          AND   LGART IN P_LGART .
  SORT TAB_LGART.
*   ###########
  DELETE ADJACENT DUPLICATES FROM TAB_LGART .
  DESCRIBE TABLE TAB_LGART LINES LWK_LINE .
  IF LWK_LINE > 200 .
    MESSAGE E629(ZHRBPJP_PY) .
    CLEAR: SY-UCOMM.
  ENDIF.

*  #########
  LOOP AT TAB_LGART INTO STR_LGART.
    CNT_NUM = CNT_NUM + 1.
*
    STR_BASE-OUTLV = CNT_NUM.          " ###
    STR_BASE-RENBN = CNS_RENBN.        " ##
    STR_BASE-LGART = STR_LGART.        " #######
    STR_BASE-UNTWT = P_UNTWT.          " ##
    STR_BASE-FUGOU = CNS_FUGOU.        " ##

    SELECT SINGLE LGTXT FROM T512T INTO STR_BASE-OUTNM
      WHERE SPRSL = CNS_SPRSL
      AND   MOLGA = CNS_MOL_JPN
      AND   LGART = STR_LGART.
*
    APPEND STR_BASE TO TAB_BASE.
    CLEAR: STR_BASE.
  ENDLOOP.
* ###(### > ##)
  SORT TAB_TMP_BASE BY OUTLV ASCENDING
                       RENBN ASCENDING.
*
ENDFORM.                    " CHECK_WAGETYPE
***** START(#101) DEL: 2005/10/01 Y.ISHII
**&---------------------------------------------------------------------
*
**&      Form  WRITE_HEADER
**&---------------------------------------------------------------------
*
**       #############
**----------------------------------------------------------------------
*
*FORM WRITE_HEADER.
** TOP-OF-PAGE################
*
*  DATA: LWK_CPAGE(3) TYPE N,         " #######
*        LWK_REPNAME2(100).           " #########
*
*  WRITE SY-TITLE TO LWK_REPNAME2 CENTERED. " ########
*
** ##############
*  WRITE SY-PAGNO TO LWK_CPAGE NO-SIGN.
*  OVERLAY LWK_CPAGE WITH '000'.           " #####
*
** ######
*  WRITE: / PGID,
*        13 SY-REPID,
*        34 LWK_REPNAME2,
*       142 PRSDY,
*       150 SY-DATUM DD/MM/YYYY,
*       162 PGNB,
*       168 LWK_CPAGE.
*
*ENDFORM.                    " WRITE_HEADER
***** E N D(#101) DEL: 2005/10/01 Y.ISHII
*&---------------------------------------------------------------------*
*&      Form  BUILD_CATALOG_KYUYO
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM BUILD_CATALOG_KYUYO .
*#########
  DATA: LWK_OUTNM(40) TYPE C,                    " ####
        LWK_LGART     TYPE T512T-LGART.          " #######

  WK_ITEM = CNS_ITEM_KYUYO.

  LOOP AT TAB_BASE INTO STR_BASE.
    LWK_OUTNM  = STR_BASE-OUTNM.                 " ####
    AT NEW OUTLV.
*
      CLEAR: WK_OUTNM,                           " ####
             FLG_ITEM.                           " #######
*     #####
      WK_ITEM+12(3) = STR_BASE-OUTLV.
      WK_OUTNM = LWK_OUTNM .                     " ####
    ENDAT.
*   ########
    IF STR_BASE-UNTWT = CNS_BETRG OR
       STR_BASE-UNTWT = CNS_BETPE.
      FLG_ITEM = CNS_X.
    ENDIF.

    LWK_LGART = STR_BASE-LGART.                  " #######

    AT END OF OUTLV.
*     ##/#
      IF FLG_ITEM = CNS_X.
        WK_ITEM+15(1) = CNS_B.
*     ##
      ELSE.
        WK_ITEM+15(1) = CNS_A.
      ENDIF.

      PERFORM SET_HEAD USING WK_ITEM+10(6)
                             WK_OUTNM
                             LWK_LGART.
    ENDAT.
  ENDLOOP.
ENDFORM.                    " BUILD_CATALOG_KYUYO
***** START(#101) ADD: 2005/10/01 Y.ISHII
*&---------------------------------------------------------------------*
*&      Form  WRITE_HEADER
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM WRITE_HEADER.
* TOP-OF-PAGE################

  DATA: LV_CPAGE(3)     TYPE N,         "#######
        LV_LEN          TYPE I,         "#####
        LV_POS          TYPE I.         "####

* ########
  LV_LEN = CL_ABAP_LIST_UTILITIES=>DYNAMIC_OUTPUT_LENGTH( SY-TITLE ).
  LV_POS = GV_STARTPOS  + ( GV_MAXLEN - LV_LEN ) / 2.

* ##############
  WRITE SY-PAGNO TO LV_CPAGE NO-SIGN.
  OVERLAY LV_CPAGE WITH '000'.         "#####

* ######
  WRITE:  / PGID,
         13 SY-REPID,
         AT LV_POS SY-TITLE,
        142 PRSDY,
        150 SY-DATUM DD/MM/YYYY,
        162 PGNB,
        168 LV_CPAGE.

ENDFORM.                    "WRITE_HEADER
***** E N D(#101) ADD: 2005/10/01 Y.ISHII
***** START(#005) ADD: 2005/10/17 Y.ISHII
*&---------------------------------------------------------------------*
*&      Form  SET_INPUT_STAT
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM SET_INPUT_STAT .

* #########
  LOOP AT SCREEN.
    IF SCREEN-NAME = 'SO_COMDT-LOW'
    OR SCREEN-NAME = 'SO_COMDT-HIGH'.
      IF P_SO_ON = CNS_X.
        SCREEN-INPUT = '1'.                      "###
      ELSE.
        SCREEN-INPUT = '0'.                      "####
      ENDIF.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " SET_INPUT_STAT
*&---------------------------------------------------------------------*
*&      Form  SET_COMMON_DATE
*&---------------------------------------------------------------------*
*       ######## ##
*----------------------------------------------------------------------*
*      --> IV_ABKRS   ##########
*      --> IV_PABRP   #####
*      --> IV_PABRJ   #####
*----------------------------------------------------------------------*
FORM SET_COMMON_DATE  USING    VALUE(IV_ABKRS)
                               VALUE(IV_PABRP)
                               VALUE(IV_PABRJ).

  DATA : LV_BEGDA TYPE T549Q-BEGDA,    "####
         LV_ENDDA TYPE T549Q-ENDDA.    "####

  REFRESH SO_COMDT.
  CALL FUNCTION 'PA03_PERIODDATES_GET'
    EXPORTING
      F_ABKRS                     = IV_ABKRS
    IMPORTING
*     F_PERMO                     =
      F_CURRENT_BEGDA             = LV_BEGDA
      F_CURRENT_ENDDA             = LV_ENDDA
*     F_ABKRS_TEXT                =
    CHANGING
      F_CURRENT_PERIOD            = IV_PABRP
      F_CURRENT_YEAR              = IV_PABRJ
    EXCEPTIONS
      PCR_DOES_NOT_EXIST          = 1
      ABKRS_DOES_NOT_EXIST        = 2
      PERIOD_DOES_NOT_EXIST       = 3
      OTHERS                      = 4
            .
  IF SY-SUBRC = 0.
    SO_COMDT-LOW  = LV_BEGDA.
    SO_COMDT-HIGH = LV_ENDDA.
    APPEND SO_COMDT.
  ENDIF.

ENDFORM.                    " SET_COMMON_DATE
***** E N D(#005) ADD: 2005/10/17 Y.ISHII
