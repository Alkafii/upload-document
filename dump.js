router.get("/delete_file", checkAuth, async (req, res) => {
  try {
    const id = Number(req.query.id);
    const docId = Number(req.query.documentId);

    if (
      !Number.isInteger(id) ||
      id <= 0 ||
      !Number.isInteger(docId) ||
      docId <= 0
    ) {
      return res.status(400).send("Parameter tidak valid.");
    }

    // Periksa kepemilikan sebelum melakukan penghapusan.
    const integration = await getIntegration(id, req);

    if (!integration) {
      return res.status(404).send("Data integrasi tidak ditemukan.");
    }

    const client = await db.connect();

    try {
      await client.query("BEGIN");

      const result = await client.query(
        `DELETE FROM uploaded_documents
         WHERE id = $1
           AND upload_document_id = $2
         RETURNING stored_filename`,
        [docId, id]
      );

      if (!result.rows[0]) {
        await client.query("ROLLBACK");
        return res.status(404).send("Dokumen tidak ditemukan.");
      }

      await client.query(
        `UPDATE upload_document
         SET updated_at = CURRENT_TIMESTAMP
         WHERE id = $1`,
        [id]
      );

      await client.query("COMMIT");

      await fs.unlink(
        path.join(
          STORAGE_ROOT,
          integration.folder_name,
          result.rows[0].stored_filename
        )
      ).catch(err => {
        if (err.code !== "ENOENT") {
          console.error("Gagal menghapus file fisik:", err);
        }
      });

      req.flash("success", "Dokumen berhasil dihapus.");
      return res.redirect(`/read_data?id=${id}`);

    } catch (err) {
      await client.query("ROLLBACK").catch(() => {});
      throw err;
    } finally {
      client.release();
    }

  } catch (err) {
    console.error("GET /delete_file error:", err);
    return res.status(500).send("Gagal menghapus dokumen.");
  }
});




node_modules/
.env
data/uploaded_file/





