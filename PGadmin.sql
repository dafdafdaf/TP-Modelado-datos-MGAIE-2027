-- Reinicio del esquema final (idempotente)
TRUNCATE autorias_instituciones, autorias, obras, autores, instituciones CASCADE;

-- Una fila por autor, aunque tenga variantes de nombre
INSERT INTO autores (id_autor, nombre)
SELECT DISTINCT ON (id_autor) id_autor, nombre
FROM carga_autorias WHERE id_autor IS NOT NULL;

-- Una fila por institución, aunque tenga variantes de nombre/país
INSERT INTO instituciones (id_institucion, nombre, pais)
SELECT DISTINCT ON (id_institucion) id_institucion, nombre_inst, pais
FROM carga_afiliaciones WHERE id_institucion IS NOT NULL;

-- Una fila por obra
INSERT INTO obras
SELECT DISTINCT ON (id_obra) * FROM carga_obras;

-- Autorías (una por obra y orden)
INSERT INTO autorias (id_obra, orden, id_autor, posicion, es_corresponding)
SELECT DISTINCT c.id_obra, c.orden, c.id_autor, c.posicion, c.es_corresponding
FROM carga_autorias c JOIN obras o ON o.id_obra = c.id_obra;

-- Puente autoría-institución
INSERT INTO autorias_instituciones (id_obra, orden, id_institucion)
SELECT DISTINCT c.id_obra, c.orden, c.id_institucion
FROM carga_afiliaciones c
JOIN autorias a ON a.id_obra = c.id_obra AND a.orden = c.orden
JOIN instituciones i ON i.id_institucion = c.id_institucion;