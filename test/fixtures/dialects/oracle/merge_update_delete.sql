CREATE OR REPLACE PACKAGE BODY pkg_target AS
  PROCEDURE sync_rows IS
  BEGIN
    MERGE INTO target_table tgt
    USING source_table src
    ON (tgt.id = src.id)
    WHEN MATCHED THEN
      UPDATE SET tgt.amount = src.amount
      WHERE tgt.amount <> src.amount OR src.expired = 'Y'
      DELETE WHERE src.expired = 'Y'
    WHEN NOT MATCHED THEN
      INSERT (id, amount) VALUES (src.id, src.amount);
  END sync_rows;
END pkg_target;
/

MERGE INTO target_table tgt
USING source_table src
ON (tgt.id = src.id)
WHEN MATCHED THEN
  UPDATE SET tgt.amount = src.amount
  DELETE WHERE tgt.amount = 0;
