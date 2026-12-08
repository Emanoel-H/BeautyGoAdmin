-- V2__code_e_endereco.sql
-- Leva para as migrations o que o app já usa e que existia só no banco local:
--   * profissionais.endereco
--   * coluna "code" (identificador público) em categorias_servico, profissionais e servicos_oferecidos
--   * trigger que preenche o "code" no INSERT, sem repetir códigos
-- Idempotente: pode rodar em um banco novo ou no banco local já ajustado à mão.

-- 1) Endereço do profissional
ALTER TABLE profissionais ADD COLUMN IF NOT EXISTS endereco TEXT;

-- 2) Gerador de código: AAMMDD + 4 dígitos aleatórios, repetindo até ser único na tabela
CREATE OR REPLACE FUNCTION generate_code()
RETURNS trigger
LANGUAGE plpgsql
AS $function$
DECLARE
    v_code      text;
    v_existe    boolean;
    v_tentativa integer := 0;
BEGIN
    LOOP
        v_code := to_char(CURRENT_DATE, 'YYMMDD')
                  || lpad(floor(random() * 10000)::integer::text, 4, '0');

        EXECUTE format('SELECT EXISTS (SELECT 1 FROM %I.%I WHERE code = $1)',
                       TG_TABLE_SCHEMA, TG_TABLE_NAME)
           INTO v_existe
          USING v_code;

        EXIT WHEN NOT v_existe;

        v_tentativa := v_tentativa + 1;
        IF v_tentativa >= 50 THEN
            RAISE EXCEPTION 'Não foi possível gerar um código único para %.%',
                            TG_TABLE_SCHEMA, TG_TABLE_NAME;
        END IF;
    END LOOP;

    NEW.code := v_code;
    RETURN NEW;
END;
$function$;

-- 3) Colunas (nullable primeiro, porque o seed da V1 já inseriu categorias)
ALTER TABLE categorias_servico  ADD COLUMN IF NOT EXISTS code VARCHAR(10);
ALTER TABLE profissionais       ADD COLUMN IF NOT EXISTS code VARCHAR(10);
ALTER TABLE servicos_oferecidos ADD COLUMN IF NOT EXISTS code VARCHAR(10);

-- 4) Preenche as linhas que já existem, no mesmo formato (AAMMDD0001, AAMMDD0002...)
UPDATE categorias_servico c
   SET code = to_char(CURRENT_DATE, 'YYMMDD') || lpad(n.rn::text, 4, '0')
  FROM (SELECT id, row_number() OVER (ORDER BY id) AS rn
          FROM categorias_servico
         WHERE code IS NULL) n
 WHERE c.id = n.id;

UPDATE profissionais p
   SET code = to_char(CURRENT_DATE, 'YYMMDD') || lpad(n.rn::text, 4, '0')
  FROM (SELECT id, row_number() OVER (ORDER BY id) AS rn
          FROM profissionais
         WHERE code IS NULL) n
 WHERE p.id = n.id;

UPDATE servicos_oferecidos s
   SET code = to_char(CURRENT_DATE, 'YYMMDD') || lpad(n.rn::text, 4, '0')
  FROM (SELECT id, row_number() OVER (ORDER BY id) AS rn
          FROM servicos_oferecidos
         WHERE code IS NULL) n
 WHERE s.id = n.id;

-- 5) Obrigatório
ALTER TABLE categorias_servico  ALTER COLUMN code SET NOT NULL;
ALTER TABLE profissionais       ALTER COLUMN code SET NOT NULL;
ALTER TABLE servicos_oferecidos ALTER COLUMN code SET NOT NULL;

-- 6) Único (o code é o identificador visível ao usuário)
CREATE UNIQUE INDEX IF NOT EXISTS uq_categorias_servico_code  ON categorias_servico  (code);
CREATE UNIQUE INDEX IF NOT EXISTS uq_profissionais_code       ON profissionais       (code);
CREATE UNIQUE INDEX IF NOT EXISTS uq_servicos_oferecidos_code ON servicos_oferecidos (code);

-- 7) Triggers
DROP TRIGGER IF EXISTS trg_generate_categorias_servico_code ON categorias_servico;
CREATE TRIGGER trg_generate_categorias_servico_code
    BEFORE INSERT ON categorias_servico
    FOR EACH ROW EXECUTE FUNCTION generate_code();

DROP TRIGGER IF EXISTS trg_generate_profissionais_code ON profissionais;
CREATE TRIGGER trg_generate_profissionais_code
    BEFORE INSERT ON profissionais
    FOR EACH ROW EXECUTE FUNCTION generate_code();

DROP TRIGGER IF EXISTS trg_generate_servicos_oferecidos_code ON servicos_oferecidos;
CREATE TRIGGER trg_generate_servicos_oferecidos_code
    BEFORE INSERT ON servicos_oferecidos
    FOR EACH ROW EXECUTE FUNCTION generate_code();
