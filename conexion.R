# Conexión a PostgreSQL para el TP
library(DBI)
library(RPostgres)

con <- dbConnect(
  Postgres(),
  dbname   = "tp_openalex",
  host     = "localhost",
  port     = 5432,
  user     = "postgres",
  password = Sys.getenv("PGPASSWORD")
)

# Verificación
dbGetQuery(con, "SELECT version();")

