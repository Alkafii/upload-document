-- Periksa kepemilikan setiap integrasi
SELECT
    id,
    name,
    user_id
FROM upload_document
ORDER BY id;

-- Periksa relasi foreign key
SELECT
    conname,
    pg_get_constraintdef(oid) AS definition
FROM pg_constraint
WHERE conrelid = 'upload_document'::regclass
  AND contype = 'f';

-- Periksa index
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'upload_document';