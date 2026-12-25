# Biblioteca Personal

## Descripción del schema

Este schema modela una biblioteca personal usando dos tablas dentro de PostgreSQL: **`autores`** y **`libros`**.

Relación entre ambas: **uno a muchos (1:N)**: un autor puede escribir muchos libros en la colección, pero cada libro pertenece a un solo autor mediante la clave foránea `autor_id`.

## Diagrama

```text
autores
- id (SERIAL, PK)
- nombre_completo (VARCHAR(150), NOT NULL)
- pais_origen (VARCHAR(100))
- biografia (TEXT)

libros
- id (SERIAL, PK)
- titulo (VARCHAR(200), NOT NULL)
- autor_id (INTEGER, NOT NULL, FK -> autores.id, ON DELETE RESTRICT)
- anio_publicacion (INTEGER)
- isbn (VARCHAR(20), UNIQUE)
- paginas (INTEGER)
- fecha_adquisicion (DATE)
- palabras_clave (TEXT)

# Setup

-- 1. Conectarse a PostgreSQL como superusuario (desde la terminal)
-- psql -U postgres

-- 2. Crear la base de datos y conectarse a ella
CREATE DATABASE biblioteca_personal;
\c biblioteca_personal

-- 3. Crear un usuario específico para el proyecto
CREATE USER biblioteca_user WITH PASSWORD 'tu_contraseña';

-- 4. Otorgar permisos al usuario (incluyendo secuencias para SERIAL)
GRANT ALL PRIVILEGES ON DATABASE biblioteca_personal TO biblioteca_user;
GRANT ALL PRIVILEGES ON SCHEMA public TO biblioteca_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO biblioteca_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO biblioteca_user;

-- 5. Ejecutar el archivo schema.sql (ubicado en la misma carpeta)
\i schema.sql

-- 6. Verificar las tablas y sus relaciones
\dt
\d autores
\d libros