ALTER TABLE clientes ADD COLUMN localizacao GEOGRAPHY(POINT, 4326);

ALTER TABLE profissionais ADD COLUMN localizacao GEOGRAPHY(POINT, 4326);

CREATE INDEX idx_profissionais_localizacao 
ON profissionais 
USING GIST(localizacao);
