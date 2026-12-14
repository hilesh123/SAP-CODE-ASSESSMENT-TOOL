REPORT ZDS400_PREPARE .

submit ZDS400_DB_EXERCISE1_PREPARE and return
  with test EQ ' '.

submit ZDS400_DB_EXERCISE6_PREPARE and return
  with test EQ ' '.


SUBMIT ZDS400_BUF_EX1_CRT_DEL and return
               WITH CREATE = 'X'.
* Bei Fehlschlagen des Reports, diesen bitte zum vorherigen L schen der
* alten Daten nochmals starten und Radiobutton "Delete" aktivieren

SUBMIT ZDS400_BUF_EX2_CRT_DEL and return
               WITH CREATE = 'X'.
* Bei Fehlschlagen des Reports, diesen bitte zum vorherigen L schen der
* alten Daten nochmals starten und Radiobutton "Delete" aktivieren

SUBMIT ZDS400_APDX_SQL_CRT and return.
* Bei Fehlschlagen des Reports, bitte Report ZDS400_APDX_SQL_DEL zum
* vorherigen L schen der alten Daten starten
