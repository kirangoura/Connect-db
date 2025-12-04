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

- Added multi-provider support for cloud databases
- Created provider configuration files (Neon, AWS RDS, Azure, Local)
- Added provider switching scripts
- Updated build.gradle for modular configuration
- Imported migration scripts from connect-api repository

## Notes

- Requires Java 11+ for Gradle
- Never commit database credentials
- Neon and Azure require SSL (sslmode=require)
- Use environment variables for all providers
