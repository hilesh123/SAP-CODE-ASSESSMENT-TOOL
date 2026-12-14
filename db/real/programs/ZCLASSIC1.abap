REPORT ZCLASSIC1.

selection-screen: begin of block a with frame.
parameters: p_bukrs type lfb1-bukrs modif id M1.
parameters: p_lifne type lfb1-lifnr modif id M2.
parameters: p_com radiobutton group b user-command uc.
parameters:p_ven radiobutton group b default 'X'.
selection-screen:end of block a.
at selection-screen OUTPUT.
if p_com = 'X'.
  loop at screen.
     if screen-group1 = 'M1'.
       screen-input = 1.
       modify screen.
     elseif screen-group1 = 'M2'.
            screen-input = 0.
            modify screen.
     endif.
  endloop.
elseif p_ven = 'X'.
     loop at screen.
          if screen-group1 = 'M1'.
             screen-input = 0.
             modify screen.
          elseif screen-group1 = 'M2'.
                 screen-input = 1.
                 modify screen.
          endif.
      endloop.
endif.
