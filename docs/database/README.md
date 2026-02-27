# Property Search – Database Architecture

This folder contains the full PostgreSQL schema and documentation for the Property Search multi-vertical marketplace platform.

## Overview

- **RDBMS**: PostgreSQL 15+
- **Search/Index**: Elasticsearch/OpenSearch (see integration notes in schema)
- **Media**: Cloud object storage (references only in DB)

## Files

| File | Description |
|------|-------------|
| `schema.sql` | Full DDL: tables, indexes, constraints, triggers |
| `schema-diagram.md` | Entity relationship summary and diagram |
| `migrations/` | Versioned migrations (optional, for CI/CD) |

## Verticals

- **Real Estate** – Listings, developers, agents, properties
- **Hospitality** – Hotels, holiday homes, flights, restaurants, spas, car rentals
- **Automotive** – New/used cars, rentals, dealers
- **Essentials** – Lifestyle services (visa, maid, maintenance, etc.)

## Design Principles

- Single user account across all verticals
- Category-driven attributes (dynamic per category)
- Audit logs and soft deletes where required
- Multi-language (i18n) via `*_i18n` tables and `locale` columns
