# pin-ledger-migration-kit

1-day PostgreSQL migration and query-optimisation proof-of-concept for a pin-trading marketplace.

## Quick Run
Start Postgres:
- `docker compose up -d`
- Apply schema (`migrations/001_init.sql`)
- Load 50k pins (`sql/seed_pins.sql`) and 100k trades (`sql/bench_trades.sql`)

## Proof Artifacts
- `migrations/001_init.sql` — initial `pins` schema + composite index
- `sql/seed_pins.sql` — 50,000 idempotent seeded pins
- `sql/bench_trades.sql` — 100,000 trade rows for partial-index benchmarking
- `docs/perf_before.txt` / `docs/perf_after.txt` — `EXPLAIN (ANALYZE, BUFFERS)` comparison
