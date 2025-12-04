# connect-db - PostgreSQL Flyway Migration Repository

## Overview

This is a Gradle-based database migration project for PostgreSQL using Flyway with **multi-provider support**. It allows seamless switching between different cloud database providers (Neon, AWS RDS, Azure, Local).

## Project Structure

```
connect-db/
├── build.gradle              # Gradle build with Flyway plugin
├── settings.gradle           # Project settings
├── config/
│   └── providers/            # Provider configurations
│       ├── neon.properties   # Neon PostgreSQL (default)
│       ├── aws-rds.properties
│       ├── azure.properties
│       └── local.properties
├── sql/
│   └── migrations/           # Versioned SQL migrations
├── switch-provider.sh        # Provider switching utility
├── run-migrations.sh         # Migration runner
├── gradlew                   # Gradle wrapper
└── gradle/wrapper/
```

## Database Schema

### Tables

- **users** - User accounts with authentication
  - `id`, `email` (unique), `password` (hashed), `first_name`, `last_name`, `avatar_url`, `created_at`, `updated_at`

- **events** - Event listings
  - `id`, `title`, `category`, `description`, `date`, `location`, `city`, `zipcode`, `area`, `icon`, `attendees`, `max_attendees`, `creator_id`, `created_at`

- **friendships** - Social connections between users
  - `requester_id`, `addressee_id`, `status` (pending/accepted/rejected), `created_at`, `updated_at`

- **event_attendees** - Users joining events
  - `user_id`, `event_id`, `joined_at`

- **favorites** - Bookmarked/saved events
  - `user_id`, `event_id`, `created_at`

### Migrations

| Version | Description |
|---------|-------------|
| V1 | Create events table |
| V2 | Add location fields |
| V3 | Fix categories |
| V4 | Insert sample data |
| V5 | Create users table |
| V6 | Create friendships table |
| V7 | Create event_attendees table |
| V8 | Create favorites table |
| V9 | Add creator_id to events |

## Supported Providers

- **Neon** (default): `NEON_DATABASE_URL`, `NEON_DATABASE_USER`, `NEON_DATABASE_PASSWORD`
- **AWS RDS**: `AWS_RDS_DATABASE_URL`, `AWS_RDS_DATABASE_USER`, `AWS_RDS_DATABASE_PASSWORD`
- **Azure**: `AZURE_DATABASE_URL`, `AZURE_DATABASE_USER`, `AZURE_DATABASE_PASSWORD`
- **Local**: Uses defaults (localhost:5432)

## Common Commands

```bash
./gradlew flywayMigrate -Pdb.provider=neon   # Run migrations
./gradlew flywayInfo -Pdb.provider=neon      # Check status
./gradlew listProviders                       # List providers
./gradlew flywayStatus                        # Show config
```

## Environment Variables

Set provider via `DB_PROVIDER` environment variable or `-Pdb.provider` Gradle property.

## Migration Naming

```
V{version}__{description}.sql
```

## Recent Changes

- 2025-12-04: Added social features schema (users, friendships, event_attendees, favorites)
- 2025-12-04: Added creator_id to events table for linking events to creators
- Added multi-provider support for cloud databases
- Created provider configuration files (Neon, AWS RDS, Azure, Local)
- Imported migration scripts from connect-api repository

## Notes

- Requires Java 11+ for Gradle
- Never commit database credentials
- Neon and Azure require SSL (sslmode=require)
- Use environment variables for all providers
