ALTER TABLE pedidos ADD COLUMN IF NOT EXISTS code VARCHAR(10);

ALTER TABLE pedidos ADD COLUMN preco_cobrado DECIMAL(10,2) NOT NULL;

UPDATE pedidos p
   SET code = to_char(CURRENT_DATE, 'YYMMDD') || lpad(n.rn::text, 4, '0')
  FROM (SELECT id, row_number() OVER (ORDER BY id) AS rn
          FROM pedidos
         WHERE code IS NULL) n
 WHERE p.id = n.id;

ALTER TABLE pedidos ALTER COLUMN code SET NOT NULL;

CREATE UNIQUE INDEX IF NOT EXISTS uq_pedidos_code ON pedidos (code);

DROP TRIGGER IF EXISTS trg_generate_pedidos_code ON pedidos;

CREATE TRIGGER trg_generate_pedidos_code
    BEFORE INSERT ON pedidos
    FOR EACH ROW EXECUTE FUNCTION generate_code();
