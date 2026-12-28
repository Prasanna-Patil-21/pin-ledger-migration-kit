INSERT INTO pins (sku, series, edition_size, status)
SELECT
  'PIN-' || lpad(g::text, 6, '0'),
  'Series ' || ((g % 25) + 1),
  CASE WHEN g % 10 = 0 THEN 250 ELSE 1000 END,
  CASE WHEN g % 3 = 0 THEN 'traded' ELSE 'available' END
FROM generate_series(1, 50000) AS g
ON CONFLICT (sku) DO NOTHING;
