[nodemon] starting `node --no-deprecation .\index.js`
Database menggunakan: POSTGRES
Server berjalan di http://localhost:3000
Application error: error: no pg_hba.conf entry for host "103.180.58.114", user "avnadmin", database "defaultdb", no encryption
    at D:\17. Belajar Programming\Latihan Programming\Project Bulk Upload FIle\node_modules\pg-pool\index.js:45:11
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async PGStore._asyncQuery (D:\17. Belajar Programming\Latihan Programming\Project Bulk Upload FIle\node_modules\connect-pg-simple\index.js:322:21)
    at async PGStore._rawEnsureSessionStoreTable (D:\17. Belajar Programming\Latihan Programming\Project Bulk Upload FIle\node_modules\connect-pg-simple\index.js:177:19)
    at async PGStore._asyncQuery (D:\17. Belajar Programming\Latihan Programming\Project Bulk Upload FIle\node_modules\connect-pg-simple\index.js:315:7) {
  length: 163,
  severity: 'FATAL',
  code: '28000',
  detail: undefined,
  hint: undefined,
  position: undefined,
  internalPosition: undefined,
  internalQuery: undefined,
  where: undefined,
  schema: undefined,
  table: undefined,
  column: undefined,
  dataType: undefined,
  constraint: undefined,
  file: 'auth.c',
  line: '530',
  routine: 'ClientAuthentication'
}
error: no pg_hba.conf entry for host "103.180.58.114", user "avnadmin", database "defaultdb", no encryption
    at D:\17. Belajar Programming\Latihan Programming\Project Bulk Upload FIle\node_modules\pg-pool\index.js:45:11
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async PGStore._asyncQuery (D:\17. Belajar Programming\Latihan Programming\Project Bulk Upload FIle\node_modules\connect-pg-simple\index.js:322:21)
    at async PGStore._rawEnsureSessionStoreTable (D:\17. Belajar Programming\Latihan Programming\Project Bulk Upload FIle\node_modules\connect-pg-simple\index.js:177:19)
    at async PGStore._asyncQuery (D:\17. Belajar Programming\Latihan Programming\Project Bulk Upload FIle\node_modules\connect-pg-simple\index.js:315:7) {
  length: 163,
  severity: 'FATAL',
  code: '28000',
  detail: undefined,
  hint: undefined,
  position: undefined,
  internalPosition: undefined,
  internalQuery: undefined,
  where: undefined,
  schema: undefined,
  table: undefined,
  column: undefined,
  dataType: undefined,
  constraint: undefined,
  file: 'auth.c',
  line: '530',
  routine: 'ClientAuthentication'
}
