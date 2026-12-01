CREATE UNIQUE INDEX users_ix_2
ON users_t (
  LOWER("AUTHENTICATIONNAME")
) TABLESPACE posseindexes_ts;

CREATE INDEX changedobjects_ix_1
ON changedobjects_t (
  syncchangelogid,
  objectid,
  SYS_EXTRACT_UTC("CHANGETIME")
) TABLESPACE possedata_ts;

CREATE UNIQUE INDEX conditional_ix
ON assignments (
  CASE WHEN employee_id IS NOT NULL THEN TO_CHAR(employee_id) || ', ' || role_id END
) TABLESPACE app_ts;

CREATE UNIQUE INDEX assignment_ix
ON assignments (
  employee_id,
  CASE WHEN employee_id IS NULL THEN role_id END DESC
) TABLESPACE app_ts;