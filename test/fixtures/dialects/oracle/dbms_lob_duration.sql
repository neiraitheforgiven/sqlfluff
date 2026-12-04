DECLARE
  t_Message CLOB;
BEGIN
  DBMS_LOB.CreateTemporary(t_Message, TRUE, DBMS_LOB.SESSION);
  DBMS_LOB.FreeTemporary(t_Message);
END;
/
