*&---------------------------------------------------------------------*
*& Report ZFI_FORMATO
*&
*---------------------------------------------------------------------*
* CODED BY : ECB - MNG
*---------------------------------------------------------------------*
* COMMENTS : MULTICASH *
*---------------------------------------------------------------------*
* MODIFICATION LOG: AXXIOME 26/06/2013
*---------------------------------------------------------------------*
* ddmmmyy AXXIOME 26/06/2013
* Se modifica seg n los requerimientos de CEMEX MEXICO
*---------------------------------------------------------------------*
REPORT zfi_formato.

INCLUDE zfi_formato_top . " global Data
INCLUDE zfi_formato_f01 . " Forms
**************************************************
*** Evento: At Selection Screen
**************************************************
AT SELECTION-SCREEN ON pc_soc.
*** Valida sociedad
SELECT SINGLE * FROM t001 WHERE bukrs = pc_soc.
IF sy-subrc <> 0.
MESSAGE e001(zfiext) WITH pc_soc.
STOP.
ENDIF.
AT SELECTION-SCREEN ON pc_ban.
*** Valida banco propio
SELECT SINGLE * FROM t012 WHERE bukrs = pc_soc AND
hbkid = pc_ban.
IF sy-subrc <> 0.
MESSAGE e002(zfiext) WITH pc_ban pc_soc.
STOP.
ELSE.
gn_clvbanco = t012-bankl.
gn_paisbanco = t012-banks.
ENDIF.
AT SELECTION-SCREEN ON pc_cta.
*** Valida ID de cuenta en banco propio y selecciona la Cuenta bancaria
SELECT SINGLE bankn bkont INTO (gc_bankn, gc_bkont) FROM t012k
WHERE bukrs = pc_soc AND
hbkid = pc_ban AND
hktid = pc_cta.
IF sy-subrc <> 0.
MESSAGE e003(zfiext) WITH pc_cta pc_ban.
STOP.
ELSE.
*** Valida texto de la cuenta
SELECT SINGLE text1 INTO gc_text1 FROM t012t
WHERE bukrs = pc_soc AND
hbkid = pc_ban AND
hktid = pc_cta.
ENDIF.
gc_bankn1 = gc_bankn.
SHIFT gc_bankn LEFT DELETING LEADING '0'.
AT SELECTION-SCREEN ON pc_fex.
*** Valida la fecha del extracto
SELECT SINGLE * FROM febko
WHERE bukrs = pc_soc AND
hbkid = pc_ban AND
hktid = pc_cta AND
azdat = pc_fex.
IF sy-subrc = 0.
MESSAGE e014(zfiext) WITH pc_fex pc_ban pc_cta.
STOP.
ENDIF.
AT SELECTION-SCREEN ON pc_salin.
*** Obtiene el max n mero de extracto para la cta, banco, soc.
SELECT MAX( aznum ) INTO gn_consec FROM febko
WHERE bukrs = pc_soc AND
hbkid = pc_ban AND
hktid = pc_cta.
IF sy-subrc = 0.
*** Obtiene el Importe final para el extracto
SELECT esbtr esvoz INTO (gp_salini, gp_esvoz) FROM febko
WHERE bukrs = pc_soc AND
hbkid = pc_ban AND
hktid = pc_cta AND
aznum = gn_consec.
ENDSELECT.
IF sy-subrc = 0.
gp_salini = gp_salini * 100.
IF gp_esvoz = 'S'.
gp_salini = gp_salini * -1.
ENDIF.
ENDIF.
ENDIF.
*** obtiene Tipo Operaci n Banco
SELECT SINGLE vgtyp INTO t028b-vgtyp FROM t028b
WHERE bankl = gn_clvbanco AND ktonr = gc_bankn1.
IF sy-subrc = 0.
tp_oper = t028b-vgtyp.
ELSE.
MESSAGE e024(zfiext).
STOP.
ENDIF.
*** Validaciones de archivos
AT SELECTION-SCREEN ON VALUE-REQUEST FOR pc_ar1.
PERFORM escoje_archivo USING pc_ar1.
AT SELECTION-SCREEN ON VALUE-REQUEST FOR pc_ar2.
PERFORM escoje_archivo USING pc_ar2.
AT SELECTION-SCREEN ON VALUE-REQUEST FOR pc_arc1.
PERFORM escoje_archivo USING pc_arc1.
AT SELECTION-SCREEN ON VALUE-REQUEST FOR pc_arc2.
PERFORM escoje_archivo USING pc_arc2.
**************************************************
*** Evento: Bloque principal del programa
**************************************************
START-OF-SELECTION.
PERFORM refresh_gw_300.
PERFORM read_data TABLES gw_300 USING pc_ar1.
PERFORM upload_auszug.
PERFORM refresh_gw_300.
PERFORM read_data TABLES gw_300 USING pc_ar2.
PERFORM upload_umsatz.
PERFORM modify_umsatz_col01. " Detalle
PERFORM modify_auszug_col01. " Cabecera
**************************************************
*** Evento: Bloque final del programa
**************************************************
END-OF-SELECTION.
*** Verificaci n de saldos
PERFORM verificaciones.
*** Elimina blancos de los campos de la tabla interna
PERFORM prepara_fichero_multicash.
*** Baja la tabla interna en el archivo multicash
PERFORM crea_archivo_multicash.
