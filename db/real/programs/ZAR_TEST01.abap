*&---------------------------------------------------------------------*
*& Report  ZAR_TEST01
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zar_test01.

*DATA lt_sgu_con TYPE STANDARD TABLE OF /mrss/c_sgu_con.
*
*SELECT * FROM /mrss/c_sgu_con CLIENT SPECIFIED INTO TABLE lt_sgu_con.
*
*BREAK-POINT.

*DELETE from /MRSS/D_RES_TA where BP_ID = '0E000000000010006555000000000000'.


*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999180000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999190000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999200000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999210000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999220000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999230000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999240000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999250000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999260000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999270000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999280000000000000000000000'.
*DELETE from /MRSS/D_RES_TA where BP_ID = '00000999290000000000000000000000'.

*
*DATA: lt_ptlrp TYPE STANDARD TABLE OF /MRSS/C_HCMPTLRP,
*      ls_ptlrp LIKE LINE OF lt_ptlrp.
*
*SELECT * FROM /MRSS/C_HCMPTLRP INTO TABLE lt_ptlrp.

*  ls_ptlrp-INFTY = '2001'.
*  ls_ptlrp-SUBTY = '0100'.
*  ls_ptlrp-MOTPR = '01'.
*  ls_ptlrp-TRANSFER_LOCKED = ''.
*  ls_ptlrp-PLANNER_RELEVANT = ''.
*  ls_ptlrp-TSPECTYPEA = 'HOLIDAY'.
*  ls_ptlrp-TSPECTYPEB = ''.
*
*  INSERT /MRSS/C_HCMPTLRP from ls_ptlrp.
*
*  COMMIT WORK.



*DATA: lt_eng_dest TYPE STANDARD TABLE OF /mrss/c_eng_dest,
*      ls_eng_dest LIKE LINE OF lt_eng_dest.
*
*SELECT * FROM /mrss/c_eng_dest INTO TABLE lt_eng_dest.
*
*IF NOT lt_eng_dest IS INITIAL.
*  EXIT.
*ELSE.
*  ls_eng_dest-DEST_ID = 'MVSR01'.
*  ls_eng_dest-DEST_APP = 'MVSR'.
*  ls_eng_dest-DEST_STEXT = 'VSR Optimizer for MRS'.
*  ls_eng_dest-DEST_STATUS = '1'.
*  ls_eng_dest-DEST_MAXUSER = '20'.
*  ls_eng_dest-DEST_PRIO = '1'.
*  ls_eng_dest-DEST_COMTYPE = 'RFC'.
*  ls_eng_dest-DEST_COMDEST = 'OPTSERVER_VSR01'.
*  ls_eng_dest-DEST_ERSDA = ''.
*  ls_eng_dest-DEST_ERNAM = ''.
*  ls_eng_dest-DEST_LAEDA = ''.
*  ls_eng_dest-DEST_AENAM = ''.
*
**  INSERT ls_eng_dest INTO TABLE lt_eng_dest.
*  INSERT /mrss/c_eng_dest from ls_eng_dest.
*
**  COMMIT WORK.
*
*ENDIF.
*
