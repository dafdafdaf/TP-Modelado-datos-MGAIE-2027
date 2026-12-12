# TP-Modelado-datos-MGAIE-2027

Corpus de artículos de ciencias sociales con afiliación brasileña (1979-2026),
construido desde la API de OpenAlex, modelado en PostgreSQL y analizado en R.

Trabajo Final del curso Modelado y Gestión de Datos
(Maestría en Generación y Análisis de Información Estadística, UNTREF, 2026).

## Estructura

- `01-Descarga de los datos.qmd` — descarga por tramos desde la API de OpenAlex
- `02-carga_postgres.qmd` — ETL y carga a las tablas de staging de PostgreSQL
- `03-análisis.qmd` — consultas a las vistas y gráficos
- `prueba_estructura.qmd` — verificaciones exploratorias previas
- `conexion.R` — conexión a la base de datos
- `ddl.sql` — creación del esquema: staging, modelo 3FN y vistas
- `PGadmin.sql` — poblado del esquema final
- `figures/` — gráficos del informe
- `datos_resultados/` — salidas agregadas en CSV
- `log_carga.csv` — registro de la carga por tramo
- `Bases/` — datos crudos (ignorados por git; se reproducen con el script 01)

## Reproducción

1. R 4.6 con los paquetes: openalexR, DBI, RPostgres, tidyverse, here, scales.
2. PostgreSQL 19 con la base `tp_openalex` creada.
3. Credenciales en `.Renviron` (archivo no versionado):
   `PGPASSWORD` y, opcionalmente, `OPENALEX_API_KEY`.
4. Ejecutar en orden: script 01 (descarga), `ddl.sql`, script 02 (carga),
   `PGadmin.sql`, script 03 (análisis).