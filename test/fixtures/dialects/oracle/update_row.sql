CREATE OR REPLACE PACKAGE BODY pkg_example AS
  PROCEDURE save_row (a_record IN expenses_t%ROWTYPE) IS
  BEGIN
    UPDATE expenses_t
    SET ROW = a_record
    WHERE expense_id = a_record.expense_id;
  END save_row;
END pkg_example;
/
