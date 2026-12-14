REPORT YREPORT_90.

PARAMETERS p_vbeln TYPE VBELN_VA OBLIGATORY.

DATA: v_KUNNR TYPE KUNNR,
      v_NAME1 TYPE NAME1_GP,
      v_ORT01 TYPE ORT01_GP,
      v_PSTLZ TYPE PSTLZ,

      v_VBELN TYPE VBELN_VA,
      v_VKORG TYPE VKORG,
      v_VTWEG TYPE VTWEG,
      v_SPART TYPE SPART,

      v_POSNR TYPE POSNR_VA,
      v_MATNR TYPE MATNR,
      v_KWMENG TYPE KWMENG,
      v_MEINS TYPE MEINS,
      v_NETWR TYPE NETWR_AP,
      v_waerk TYPE waerk.

SELECT vbeln vkorg vtweg spart kunnr FROM vbak INTO ( v_vbeln, v_vkorg, v_vtweg, v_spart, v_kunnr ) WHERE vbeln = p_vbeln.

  SELECT kunnr name1 ort01 pstlz FROM kna1 INTO ( v_kunnr, v_name1, v_ort01, v_pstlz ) WHERE kunnr = v_kunnr.

    SELECT posnr matnr kwmeng meins Netwr waerk FROM vbap INTO (v_posnr, v_matnr, v_kwmeng, v_meins, v_Netwr, v_waerk ) WHERE vbeln = v_vbeln.



WRITE:/ v_vbeln, v_vkorg, v_vtweg, v_spart, v_kunnr, v_kunnr, v_name1, v_ort01, v_pstlz, v_posnr, v_matnr, v_kwmeng, v_meins, v_Netwr, v_waerk.


      endselect.
    ENDSELECT.

  ENDSELECT.
