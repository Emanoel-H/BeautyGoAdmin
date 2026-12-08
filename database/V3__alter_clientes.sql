ALTER TABLE clientes ADD COLUMN IF NOT EXISTS endereco TEXT;

ALTER TABLE clientes ADD COLUMN IF NOT EXISTS code VARCHAR(10);

UPDATE clientes c
   SET code = to_char(CURRENT_DATE, 'YYMMDD') || lpad(n.rn::text, 4, '0')
  FROM (SELECT id, row_number() OVER (ORDER BY id) AS rn
          FROM clientes
         WHERE code IS NULL) n
 WHERE c.id = n.id;

ALTER TABLE clientes ALTER COLUMN code SET NOT NULL;

CREATE UNIQUE INDEX IF NOT EXISTS uq_clientes_code ON clientes (code);

DROP TRIGGER IF EXISTS trg_generate_clientes_code ON clientes;
CREATE TRIGGER trg_generate_clientes_code
    BEFORE INSERT ON clientes
    FOR EACH ROW EXECUTE FUNCTION generate_code();

