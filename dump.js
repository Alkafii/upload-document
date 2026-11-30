SELECT
    conname,
    pg_get_constraintdef(oid) AS definition
FROM pg_constraint
WHERE conrelid = 'upload_document'::regclass
  AND contype = 'f';


SELECT
    i.id,
    i.name,
    i.user_id,
    u.username,
    u.role
FROM upload_document i
JOIN users u ON u.id = i.user_id
ORDER BY i.id;