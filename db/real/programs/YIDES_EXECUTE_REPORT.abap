report yides_execute_report .

*
*data: dummmy.
*
selection-screen begin of block p1 with frame title text-var.
selection-screen begin of line.
                                                            "
selection-screen end of line.
selection-screen comment 1(1) nichts1.
selection-screen begin of line.
selection-screen comment 10(15) text-pro for field p_prog.
parameters: p_prog like trdir-name modif id xyz.
selection-screen end of line.
selection-screen begin of line.
selection-screen comment 1(1) nichts2.
selection-screen end of line.
selection-screen end of block p1.

*
initialization.
*
at selection-screen output.
  loop at screen.
    check screen-group1 = 'XYZ'.
    screen-input      = '0'.
    screen-value_help = '0'.
    modify screen.
  endloop.

*
end-of-selection.
  submit (p_prog) and return.
