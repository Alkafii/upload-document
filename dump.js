async function getIntegration(id, req) {
  const result = await db.query(
    `SELECT *
     FROM upload_document
     WHERE id = $1
       AND ($2 = 'admin' OR user_id = $3)`,
    [id, req.session.role, req.session.userId]
  );

  return result.rows[0] || null;
}



const result = await db.query(
  `SELECT
      i.*,
      COUNT(d.id)::int AS uploaded_count,
      COALESCE(SUM(d.file_size), 0)::bigint AS total_file_size
   FROM upload_document i
   LEFT JOIN uploaded_documents d
      ON d.upload_document_id = i.id
   WHERE ($1 = 'admin' OR i.user_id = $2)
   GROUP BY i.id
   ORDER BY i.id DESC`,
  [req.session.role, req.session.userId]
);





const integrationResult = await client.query(
  `INSERT INTO upload_document
    (name, api_name, folder_name, user_id, created_at, updated_at)
   VALUES ($1, $2, $3, $4, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
   RETURNING id`,
  [
    institution,
    apiName,
    folderName,
    req.session.userId
  ]
);






"SELECT id, username, password, role FROM users WHERE username = $1"






req.session.regenerate((sessionError) => {
  if (sessionError) {
    console.error("Gagal membuat session baru:", sessionError);
    return res.status(500).send("Gagal membuat session login.");
  }

  req.session.userId = user.id;
  req.session.username = user.username;
  req.session.role = user.role || "user";

  req.session.save((saveError) => {
    if (saveError) {
      console.error("Gagal menyimpan session login:", saveError);
      return res.status(500).send("Gagal menyimpan session login.");
    }

    return res.redirect("/");
  });
});







const result = await db.query(
  `SELECT d.*, i.folder_name
   FROM uploaded_documents d
   JOIN upload_document i
      ON i.id = d.upload_document_id
   WHERE d.id = $1
     AND ($2 = 'admin' OR i.user_id = $3)`,
  [docId, req.session.role, req.session.userId]
);









