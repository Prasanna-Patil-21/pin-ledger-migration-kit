# pin-ledger-migration-kit

A compact PostgreSQL schema, seeding, and query-optimisation sandbox modeling a collectibles marketplace (catalog inventory and buyer trade ledgers).

## Benchmark Results (`pin_trades`, 100k rows)

Query: filter pending trades by `buyer_handle`.

| Metric | Before (no index) | After (partial index) |
|---|---|---|
| **Scan type** | `Seq Scan` (100,000 rows read) | `Bitmap Index Scan` -> `Bitmap Heap Scan` |
| **Execution time** | `5.848 ms` | `0.073 ms` |
| **Shared buffers hit** | `887` | `2` |

## Planner Note (`pins`, 50k rows)
After loading bulk data and running `ANALYZE pins;`, PostgreSQL correctly switched to a `Seq Scan` for a broad `LIMIT 50` filter (20 buffers hit, ~0.160 ms) rather than paying extra random I/O through the composite index.

## Quick Run
1. Start PostgreSQL: `docker compose up -d`
2. Apply schema: `migrations/001_init.sql`
3. Seed data: `sql/seed_pins.sql` (50k pins) and `sql/bench_trades.sql` (100k trades)

## Repository Layout
- `migrations/001_init.sql` — initial `pins` schema and composite index
- `sql/seed_pins.sql` — idempotent bulk seed script
- `sql/bench_trades.sql` — trade ledger table and seed data
- `docs/perf_before.txt` / `docs/perf_after.txt` — raw `EXPLAIN (ANALYZE, BUFFERS)` plans
