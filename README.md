# Nascar Race Results

Our database's purpose is to examine various metrics from NASCAR race results and the drivers, teams, cars. tracks, and manufacturers across several years. This would be of use both in the professional world, such as for race analysts, when, for example, they want to see how their team is performing, and in the amateur world, for any fan wanting to see details about their favorite teams, manufacturers, drivers, etc. Its data comes from a Kaggle database containing data for all races between 2017 and 2024. Additionally, press releases from different manufacturers were used to accurately assign the correct manufacturer to the correct team depending on the year. The place to look first would be documentation.md, where the contents and structure of the database, as well as the design process, are explained in detail. 

DAT 153: Database Programming, Davidson College, Fall 2026

## Team

- Emiliano Chahin (echahindc)
- Yahya Sheikh (yahya1321)

## What's in this repository

| Path | What it holds |
|------|---------------|
| `documentation.md` | Project documentation: team, source data, design, reflections |
| `migration_log.md` | Why each schema change after the initial deployment was made |
| `schema/` | Your initial schema, one `CREATE TABLE` script per table |
| `etl/` | Your ETL pipeline notebook (Sprint 04) |
| `images/` | ER diagrams and any other images used in your documentation |
| `supabase/` | Created by `supabase init` (Sprint 03); holds your migrations |

See the Final Project Requirements page on the course website for the full details.
