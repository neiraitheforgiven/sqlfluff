BEGIN
  FOR ROWS IN (SELECT worker_id FROM workers) LOOP
    process_worker(ROWS.worker_id);
  END LOOP;
END;
/
