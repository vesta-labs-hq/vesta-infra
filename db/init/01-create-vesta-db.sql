-- Idempotently create the vesta application role and database.
-- Safe to run on fresh initdb AND against an already-initialized postgres:16-alpine volume.

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'vesta') THEN
CREATE ROLE vesta WITH LOGIN PASSWORD 'vesta_local_pass';
END IF;
END
$$;

SELECT 'CREATE DATABASE vesta OWNER vesta'
    WHERE NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = 'vesta')\gexec

GRANT ALL PRIVILEGES ON DATABASE vesta TO vesta;