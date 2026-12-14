*&---------------------------------------------------------------------*
*& Report  Y_CREATE_EPM_KPI
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT Y_CREATE_EPM_KPI .

DATA: it_zepm_kpi_data TYPE epm_kpi_data OCCURS 0 WITH HEADER LINE.

DATA: l_value        LIKE epm_kpi_data-value,
      l_value_temp   LIKE epm_kpi_data-value,
      l_lines        TYPE i,
      l_direction(2) TYPE c.

PARAMETERS: p_kpi_id LIKE epm_kpi_data-kpi_id OBLIGATORY,
            p_val_i  LIKE epm_kpi_data-value  OBLIGATORY,
            p_incr   LIKE epm_kpi_data-value  OBLIGATORY,
            p_valmax LIKE epm_kpi_data-value  OBLIGATORY,
            p_valmin LIKE epm_kpi_data-value  OBLIGATORY.




*****MAIN--------------------------------------------------------------


  SELECT * FROM epm_kpi_data
    INTO TABLE it_zepm_kpi_data
    UP TO 2 rows
    WHERE kpi_id = p_kpi_id
    ORDER BY creationdate DESCENDING.

  DESCRIBE TABLE it_zepm_kpi_data LINES l_lines.
  CASE l_lines.
    WHEN 0.
      CALL FUNCTION 'EPM_KPI_DATA_INSERT'
        EXPORTING
          I_KPI_ID       = p_kpi_id
          I_VALUE        = p_val_i.
                .
    WHEN 1.
      p_val_i = p_val_i + p_incr.
      CALL FUNCTION 'EPM_KPI_DATA_INSERT'
        EXPORTING
          I_KPI_ID       = p_kpi_id
          I_VALUE        = p_val_i.
                .
    WHEN OTHERS.
      READ TABLE it_zepm_kpi_data INDEX 1.
      l_value = it_zepm_kpi_data-value.
      CLEAR l_value_temp.
      LOOP AT it_zepm_kpi_data.
        IF l_value_temp <= it_zepm_kpi_data-value.
          l_direction = 'dn'.
        ELSE.
          l_direction = 'up'.
        ENDIF.
        l_value_temp = it_zepm_kpi_data-value.
      ENDLOOP.

    IF l_direction = 'up'.
      IF l_value < p_valmax.
        p_val_i = l_value + p_incr.
      ENDIF.
      IF l_value = p_valmax.
        p_val_i = l_value - p_incr.
      ENDIF.
    ENDIF.

    IF l_direction = 'dn'.
      IF l_value > p_valmin.
        p_val_i = l_value - p_incr.
      ENDIF.
      IF l_value = p_valmin.
        p_val_i = l_value + p_incr.
      ENDIF.
    ENDIF.

      CALL FUNCTION 'EPM_KPI_DATA_INSERT'
        EXPORTING
          I_KPI_ID       = p_kpi_id
          I_VALUE        = p_val_i.
                .
  ENDCASE.
