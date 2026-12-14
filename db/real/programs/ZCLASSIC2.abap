REPORT ZCLASSIC2.
data v1 type vbak-vbeln.
data v2 type kna1-kunnr.
selection-screen: begin of block a with frame.
select-options: S_vbeln for v1 modif id M1.
parameters:s_bukrs type  t001-bukrs modif id M2.
select-options:s_kunnr for v2 modif id M3.
PARAMETERS:p_sal radiobutton group b user-command UC.
parameters:p_comp radiobutton group b.
parameters: p_cust radiobutton group b default 'X'.
selection-screen:end of block a.

at selection-screen output.
if p_sal = 'X'.
  loop at screen.
     if screen-group1 = 'M1'.
       screen-input = 1.
       modify screen.
     elseif screen-group1 = 'M2'.
            screen-input = 0.
            modify screen.
     elseif screen-group1 = 'M3'.
            screen-input = 0.
            modify screen.
     endif.
   endloop.
elseif p_comp = 'X'.
    loop at screen.
         if screen-group1 = 'M1'.
             screen-input = 0.
             modify screen.
         elseif screen-group1 = 'M2'.
                screen-input = 1.
                modify screen.
         elseif screen-group1 = 'M3'.
                screen-input = 0.
                modify screen.
         endif.
      endloop.
elseif p_cust = 'X'.
   loop at screen.
         if screen-group1 = 'M1'.
            screen-input = 0.
            modify screen.
         elseif screen-group1 = 'M2'.
                screen-input = 0.
                modify screen.
         elseif screen-group1 = 'M3'.
                screen-input = 1.
                modify screen.
         endif.
    endloop.
endif.
