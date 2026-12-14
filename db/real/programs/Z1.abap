REPORT Z1.
PARAMETERS : p_x TYPE i DEFAULT 3,
             p_y TYPE i DEFAULT 4.

DATA : v_x TYPE i.

v_x = p_x / p_y.
WRITE :/ 'division:',v_x.
