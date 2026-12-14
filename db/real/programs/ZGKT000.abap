REPORT ZGKT000.

*"-------------------------------------------------------------
*"  nderung der Eintellungen f r die Mandanten 400-406:
*" 1) Std. W hrung UNI (MWAER)
*" 2)  nderungen ohne automatische Aufzeichnungen (CCCORACTIV)
*" 3)  nderungen an Repository und mand. unabh. Customizing erlaubt
*"                    (CCNOCLIIND)
*" 4) Schutzstufe 0 (CCOPYLOCK)
*" 5) CATT starten erlaubt (CCIMAILSDIS)
*"--------------------------------------------------------------


tables: t000.

CASE SY-SYSID.

  WHEN 'ID3'.
* Changed F31 to F36 (March 09, 2006 Sevil Rende)
  WHEN 'F36'.
  WHEN OTHERS.

Update T000 set MWAER = 'UNI' where MANDT between '400' and '406'.

Update T000 set CCCORACTIV = ' ' where MANDT between '400' and '406'.
Update T000 set CCCORACTIV = ' ' where MANDT between '800' and '806'.

Update T000 set CCNOCLIIND = ' ' where MANDT between '400' and '406'.
Update T000 set CCNOCLIIND = ' ' where MANDT between '800' and '806'.

Update T000 set CCCOPYLOCK = ' ' where MANDT between '400' and '406'.
Update T000 set CCCOPYLOCK = ' ' where MANDT between '800' and '806'.


Update T000 set CCIMAILDIS = 'X' WHERE MANDT = '000'
                    or MANDT between '400' and '406'
                    or MANDT between '800' and '806'.


ENDCASE.
