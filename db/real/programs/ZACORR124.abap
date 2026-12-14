REPORT ZACORR124 .

* Program creates or adjusts tansaction type 157.

* If transactions type already exist, only the transaction type

* group 17 is set. Otherwise all parameters are set

* as delivery after release 4.6C.



tables: tabwg, tabwh, tabw, tabwt.



data: gt_tabwg like tabwg occurs 0 with header line,

      gt_tabwh like tabwh occurs 0 with header line,

      gt_tabw  like tabw  occurs 0 with header line,

      gt_tabwt  like tabwt  occurs 0 with header line.



parameters: pa_test default 'X'.



* Definition of Tranaction Type Group 17:



gt_tabwg-bwagrp  = '17'.

gt_tabwg-PERGRP  = '1'.

gt_tabwg-VZJSAL  = '+'.

gt_tabwg-AWTFLD  = 'AHK'.

gt_tabwg-XZUGNE  = ''.

gt_tabwg-XZUGDA  = 'X'.

gt_tabwg-XANTEI  = '0'.

gt_tabwg-GITCOL  = '1'.

gt_tabwg-FLDNM   = 'ANSWL     '.

gt_tabwg-XACLAS  = ''.
gt_tabwg-BWATYP  = '1'.
gt_tabwg-XBNAFA  = ''.
gt_tabwg-XBSAFA  = ''.
gt_tabwg-XBAAFA  = ''.
gt_tabwg-XBMAFA  = ''.
gt_tabwg-VALID   = '       '.
gt_tabwg-V_ACTIV = '0'.
gt_tabwg-SUBSTID = '       '.
gt_tabwg-S_ACTIV = '0'.
gt_tabwg-JVMAN   = ''.

append gt_tabwg.

* Text for Tranaction Type Group 17: D, E, Sy-langu:

gt_tabwh-SPRAS  = 'D '.
gt_tabwh-BWAGRP = '17'.
gt_tabwh-BWGTXT = 'Zugang Altbestand'.

append gt_tabwh.

gt_tabwh-SPRAS  = 'E '.
gt_tabwh-BWGTXT = 'Acquisition prior year acq.'.
append gt_tabwh.

if sy-langu NA  'EN' AND sy-langu NA 'DE' .
  gt_tabwh-SPRAS  = sy-langu.
  append gt_tabwh.
endif.

* change TType Grp of TType 157 or create new TType



select single * from  tabw into gt_tabw

                where bwasl = '157'.



If sy-subrc = 0.    " change TTpye Group



  gt_tabw-bwagrp  = '17'.



else.               " create new entry 157



  gt_tabw-BWASL   = '157'.

  gt_tabw-BWAGRP  = '17'.

  gt_tabw-XVERGA  = 'X'.

  gt_tabw-XAKTIV  = 'X'.

  gt_tabw-XDEAKT  = ''.

  gt_tabw-XABGMM  = ''.

  gt_tabw-XERLOS  = ''.

  gt_tabw-XAVERB  = 'X'.

  gt_tabw-XABUCH  = ''.

  gt_tabw-BWAKON  = '120'.

  gt_tabw-XPRJKT  = ''.

  gt_tabw-ANSHKZ  = 'S'.

  gt_tabw-BWASLG  = ''.

  gt_tabw-BLART   = 'AA'.

  gt_tabw-XABINV  = ''.

  gt_tabw-BWASLN  = '151'.

  gt_tabw-GITTGR  = '12'.

  gt_tabw-XABGWG  = ''.

  gt_tabw-XABIMM  = ''.

  gt_tabw-XUSBWA  = ''.

  gt_tabw-XUMBHI  = ''.

  gt_tabw-XIFREL  = ''.

    gt_tabw-XCOOBJ  = 'X'.

  gt_tabw-XCOPSP  = ''.

  gt_tabw-XAVERBN = 'X'.

  gt_tabw-XZUGBR  = ''.

  gt_tabw-XUMJA   = ''.



endif.



append gt_tabw.



* Text for Transaction Type 157: D, E, Sy-langu:



gt_tabwt-SPRAS  = 'D '.

gt_tabwt-BWASL  = '157'.

gt_tabwt-BWATXT = 'Zugang Altbest. v. Konzernunt. netto (Transfer)'.

append gt_tabwt.



gt_tabwt-SPRAS  = 'E '.

gt_tabwt-BWATXT = 'Net interco transf acquis prior-yr acq affil co'.

append gt_tabwt.



if sy-langu NA  'EN' AND sy-langu NA 'DE' .

  gt_tabwt-SPRAS  = sy-langu.

  append gt_tabwt.

endif.





********************************************************

* Table upates only if not yet existing

* check in Test mode whether table entry exists already

********************************************************



* insert tabwg

  select single * from  tabwg

                where bwagrp = '17'.



  If sy-subrc <> 0.



    IF pa_test <> 'X'.

       insert tabwg from table gt_tabwg.

       Write: / ' Trans. Type group 17 was created.'.

    ELSE.

       Write: / ' Test run: Transaction Type group 17 can be created.'.

    ENDIF.



  ELSE.



    Write: / ' Trans. Type group 17 already exists. Not overwritten'.



  endif.



* modify tabwh



  select single * from  tabwh

                  where spras = sy-langu

                  and   bwagrp = '17'.



  If sy-subrc <> 0.



    IF pa_test <> 'X'.

       modify tabwh from table gt_tabwh.

       Write: / ' Text for Transaction Type group 17 newly created.'.

    ELSE.

       Write: / ' Test run: TType group text can be created.'.

    ENDIF.

  ELSE.



    Write: / ' Text for Transaction Type group 17 already exists.'.



  endif.



* update tabw



 select single * from  tabw

                  where bwasl = '157'.



  If sy-subrc = 0.



    IF pa_test <> 'X'.

       update tabw from table gt_tabw.

       If sy-subrc = 0.

            Write: / ' Transaction Type 157 changed.'.

       else.

            Write: / ' Error: Transaction Type 157 not changed.'.

       endif.

    ELSE.

       Write: / ' Test run: Transaction Type 157 can be updated.'.

    ENDIF.



  ELSE.



   IF pa_test <> 'X'.

       insert tabw from table gt_tabw.

       If sy-subrc = 0.

           Write: / ' Productive run: Transaction Type 157 created.'.

       ELSE.

           Write: / ' Error: Transaction Type 157 not created.'.

       ENDIF.



    ELSE.

           Write: / ' Test run: Transaction Type 157 can be inserted.'.

    ENDIF.



  endif.



* modify tabwt



  select single * from  tabwt

                  where spras = sy-langu

                  and   bwasl = '157'.



  If sy-subrc <> 0.



    IF pa_test <> 'X'.

       modify tabwt from table gt_tabwt.

       If sy-subrc = 0.

         Write: / ' Text for Transaction Type 157 newly created.'.

       else.

           Write: / 'Error: Text for Trans. Type 157 not created.'.

       endif.

    ELSE.

      Write: / ' Test run: Transaction type (157) text can be created.'.

    ENDIF.



  ELSE.



    Write: / ' Text for Transaction Type 157 already exists.'.



  endif.





commit work.
