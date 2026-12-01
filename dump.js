SELECT
    column_name,
    data_type,
    numeric_precision,
    numeric_scale,
    column_default
FROM information_schema.columns
WHERE table_name = 'upload_settings'
  AND column_name IN (
      'max_file_mb',
      'max_files',
      'max_total_mb'
  )
ORDER BY ordinal_position;






SELECT
    trigger_name,
    event_manipulation,
    action_timing,
    action_statement
FROM information_schema.triggers
WHERE event_object_table = 'upload_settings';









SELECT
    current_database(),
    current_schema(),
    inet_server_addr(),
    inet_server_port();


