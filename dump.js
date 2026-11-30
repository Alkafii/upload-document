console.log("Dashboard query result:", {
    rowCount: result.rowCount,
    integrations: result.rows.map(item => ({
        id: item.id,
        name: item.name,
        user_id: item.user_id
    }))
});