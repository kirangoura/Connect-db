# connect-db - PostgreSQL Flyway Migration Repository

## Overview

This is a database migration repository for PostgreSQL using Flyway. It provides version-controlled schema management through SQL migration scripts.

## Project Structure

```
connect-db/
├── flyway.conf.template    # Flyway configuration template
├── flyway.conf             # Actual config (gitignored, created from template)
├── flyway.env.template     # Environment variables template
├── sql/
│   └── migrations/         # Versioned SQL migration scripts
│       ├── V1__*.sql       # Version 1 migrations
│       ├── V2__*.sql       # Version 2 migrations
│       └── ...
├── .gitignore              # Excludes sensitive config files
├── README.md               # Usage documentation
└── replit.md               # This file
```

## Key Files

- **flyway.conf.template**: Template for Flyway configuration - copy to flyway.conf
- **flyway.env.template**: Environment variables template for CI/CD
- **sql/migrations/**: Directory containing all versioned SQL migration scripts

## Migration Naming Convention

```
V{version}__{description}.sql
```

Examples:
- `V1__Initial_schema.sql`
- `V2__Add_users_table.sql`
- `V3__Create_indexes.sql`

## Recent Changes

- Initial repository setup with Flyway configuration
- Created standard directory structure for migrations
- Added sample migration scripts as templates
- Configured .gitignore for security

## Usage

1. Copy `flyway.conf.template` to `flyway.conf`
2. Update database connection details
3. Add migration scripts to `sql/migrations/`
4. Run `flyway migrate` to apply migrations

## Notes

- This is a migration scripts repository, not a web application
- Flyway CLI must be installed separately to run migrations
- Never commit actual credentials - use templates and environment variables
