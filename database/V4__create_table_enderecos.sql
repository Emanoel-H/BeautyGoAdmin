create table enderecos (
	id BIGSERIAL PRIMARY KEY,
	code VARCHAR(10) NOT NULL,
        logradouro VARCHAR(100) NOT NULL,
        bairro VARCHAR(100) NOT NULL,
        cep VARCHAR(10) NOT NULL,
        numero VARCHAR(10) DEFAULT 'S/N' NOT NULL,
        complemento VARCHAR(20) DEFAULT 'Casa' NOT NULL,
        referencia TEXT,
        cidade VARCHAR(100) NOT NULL,
        codigo_ibge INT NOT NULL,
        estado CHAR(2),
        latitude FLOAT(8) NOT NULL,
        longitude FLOAT(8) NOT NULL,
	data_cadastro TIMESTAMP DEFAULT NOW(),
	data_alteracao timestamp(6) NULL
);

CREATE TYPE tipo_atendimento as ENUM(
'local',
'a_domicilio',
'ambos'
);

CREATE UNIQUE INDEX IF NOT EXISTS uq_enderecos_code ON enderecos (code);

CREATE TRIGGER trg_generate_enderecos_code
    BEFORE INSERT ON enderecos
    FOR EACH ROW EXECUTE FUNCTION generate_code();

ALTER TABLE clientes DROP COLUMN endereco;

ALTER TABLE clientes DROP COLUMN localizacao;

ALTER TABLE profissionais DROP COLUMN endereco;

ALTER TABLE profissionais DROP COLUMN localizacao;

ALTER TABLE clientes ADD COLUMN IF NOT EXISTS endereco_id BIGINT;

ALTER TABLE profissionais ADD COLUMN IF NOT EXISTS endereco_id BIGINT;

ALTER TABLE profissionais ADD COLUMN IF NOT EXISTS atendimento tipo_atendimento;

ALTER TABLE profissionais
ADD CONSTRAINT fk_profissionais_enderecos FOREIGN KEY (endereco_id) 
	REFERENCES enderecos(id) 
	ON DELETE CASCADE;

ALTER TABLE clientes
ADD CONSTRAINT fk_clientes_enderecos FOREIGN KEY (endereco_id) 
	REFERENCES enderecos(id) 
	ON DELETE CASCADE;