# connect-db - PostgreSQL Flyway Migration Repository

## Overview

This is a Gradle-based database migration project for PostgreSQL using Flyway. It provides version-controlled schema management through SQL migration scripts.

## Project Structure

```
connect-db/
├── build.gradle              # Gradle build with Flyway plugin
├── settings.gradle           # Project settings
├── gradle.properties.template # Properties template
├── gradlew                   # Gradle wrapper (Linux/Mac)
├── gradlew.bat               # Gradle wrapper (Windows)
├── gradle/
│   └── wrapper/
│       └── gradle-wrapper.properties
├── sql/
│   └── migrations/           # Versioned SQL migration scripts
│       ├── V1__*.sql
│       ├── V2__*.sql
│       └── ...
├── .gitignore
├── README.md
├── validate.sh
└── replit.md
```

## Key Files

- **build.gradle**: Gradle build configuration with Flyway plugin (v10.10.0)
- **gradle.properties.template**: Database connection template - copy to gradle.properties
- **sql/migrations/**: Directory containing versioned SQL migration scripts

## Migration Naming Convention

```
V{version}__{description}.sql
```

Examples:
- `V1__Initial_schema.sql`
- `V2__Add_users_table.sql`
- `V3__Create_indexes.sql`

## Common Gradle Commands

```bash
./gradlew flywayMigrate      # Apply pending migrations
./gradlew flywayInfo         # Show migration status
./gradlew flywayValidate     # Validate migrations
./gradlew flywayRepair       # Repair schema history
./gradlew validateMigrations # Check naming conventions
```

## Configuration

Database connection can be configured via:
1. `gradle.properties` file (gitignored)
2. Environment variables: FLYWAY_URL, FLYWAY_USER, FLYWAY_PASSWORD
3. Command line: `-Pflyway.url=... -Pflyway.user=... -Pflyway.password=...`

## Recent Changes

- Converted to Gradle project with Flyway plugin
- Added Gradle wrapper for consistent builds
- Created custom Gradle tasks for validation
- Updated documentation for Gradle usage

## Notes

- Requires Java 11+ to run Gradle
- Never commit gradle.properties with real credentials
- Use environment variables for CI/CD pipelines
