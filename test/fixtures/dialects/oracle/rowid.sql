SELECT ROWID, outer_row.ROWID
FROM requests outer_row
WHERE EXISTS (
    SELECT 1
    FROM requests inner_row
    WHERE inner_row.ROWID != outer_row.ROWID
);
