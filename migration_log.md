# Migration Log

A running record of every schema change made to the live Supabase database after the initial deployment. Add a new entry each time you create a migration, newest at the bottom.

## 2026-10-20: Initial deployment

git add supabase/ migration_log.md
git commit -m "Initial schema"
git push

- **Migration file:** `supabase/migrations/<timestamp>_initial_schema.sql`
- **What changed:** Deployed Version 1 of the schema (every table in `schema/`).
- **Why:** Baseline for all later changes.
