CREATE TABLE IF NOT EXISTS pins (
  id SERIAL PRIMARY KEY,
  sku TEXT UNIQUE NOT NULL,
  series TEXT NOT NULL,
  edition_size INT,
  status TEXT NOT NULL DEFAULT 'available',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_pins_series_status ON pins (series, status);