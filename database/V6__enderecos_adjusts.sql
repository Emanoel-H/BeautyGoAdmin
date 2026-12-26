ALTER TABLE enderecos
ALTER COLUMN latitude TYPE DOUBLE PRECISION,
ALTER COLUMN longitude TYPE DOUBLE PRECISION;

ALTER TABLE clientes 
DROP CONSTRAINT fk_clientes_enderecos;

ALTER TABLE profissionais 
DROP CONSTRAINT fk_profissionais_enderecos;

