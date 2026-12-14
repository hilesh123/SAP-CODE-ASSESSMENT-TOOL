REPORT ZDS400_APDX_SQL_DEL .

if sy-dbsys = 'ORACLE'.

  EXEC SQL.
    TRUNCATE TABLE ZDS400_MAT
  ENDEXEC.

  EXEC SQL.
    TRUNCATE TABLE ZDS400_ATT
  ENDEXEC.

  EXEC SQL.
    TRUNCATE TABLE ZDS400_PLNT
  ENDEXEC.

  EXEC SQL.
    TRUNCATE TABLE ZDS400_HEAD
  ENDEXEC.

  EXEC SQL.
    TRUNCATE TABLE ZDS400_POS
  ENDEXEC.

  EXEC SQL.
    TRUNCATE TABLE ZDS400_HEAD2
  ENDEXEC.

endif.

delete from ZDS400_MAT client specified where mandt = sy-mandt.
delete from ZDS400_ATT client specified where mandt = sy-mandt.
delete from ZDS400_PLNT client specified where mandt = sy-mandt.
delete from ZDS400_HEAD client specified where mandt = sy-mandt.
delete from ZDS400_POS client specified where mandt = sy-mandt.
delete from ZDS400_HEAD2 client specified where mandt = sy-mandt.

COMMIT WORK.
