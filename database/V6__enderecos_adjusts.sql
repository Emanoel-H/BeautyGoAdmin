ALTER TABLE enderecos
ALTER COLUMN latitude TYPE DOUBLE PRECISION,
ALTER COLUMN longitude TYPE DOUBLE PRECISION;

ALTER TABLE clientes 
DROP CONSTRAINT fk_clientes_enderecos;

ALTER TABLE profissionais 
DROP CONSTRAINT fk_profissionais_enderecos;

ALTER TABLE clientes 
ADD CONSTRAINT fk_clientes_enderecos
FOREIGN KEY (endereco_id) 
REFERENCES enderecos(id)
ON DELETE RESTRICT;

ALTER TABLE profissionais 
ADD CONSTRAINT fk_profissionais_enderecos
FOREIGN KEY (endereco_id) 
REFERENCES enderecos(id)
ON DELETE RESTRICT;

UPDATE profissionais
SET atendimento = 'a_domicilio'
WHERE atendimento IS NULL;

ALTER TABLE profissionais
ALTER COLUMN atendimento SET DEFAULT 'a_domicilio';

ALTER TABLE profissionais
ALTER COLUMN atendimento SET NOT NULL;
