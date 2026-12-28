CREATE TABLE IF NOT EXISTS pin_trades (
  id SERIAL PRIMARY KEY,
  pin_id INT NOT NULL REFERENCES pins(id),
  buyer_handle TEXT NOT NULL,
  status TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO pin_trades (pin_id, buyer_handle, status)
SELECT
  ((g % 50000) + 1),
  'collector_' || (g % 2500),
  CASE WHEN g % 8 = 0 THEN 'pending' ELSE 'completed' END
FROM generate_series(1, 100000) AS g;

ANALYZE pin_trades;
