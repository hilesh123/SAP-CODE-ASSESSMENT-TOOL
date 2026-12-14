REPORT ZH3.
DATA : id TYPE i,
        name(20) TYPE c,
        dep TYPE char20.

id = 1.
name = 'devi'.
dep = 'manager'.
WRITE :/ id,name.
HIDE : id, name, dep.

id = 11.
name = 'shiva'.
dep = 'director'.
WRITE :/ id,name.
HIDE : id,name,dep.

AT LINE-SELECTION.
  WRITE :/ 'id:',id,
         / 'name:',name,
         / 'department:',dep.
