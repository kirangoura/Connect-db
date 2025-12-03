# connect-db - PostgreSQL Database Migrations

A Gradle-based database migration project using [Flyway](https://flywaydb.org/) for PostgreSQL schema version control.

## Project Structure

```
connect-db/
├── build.gradle              # Gradle build with Flyway plugin
├── settings.gradle           # Project settings
├── gradle.properties.template # Properties template (copy to gradle.properties)
├── gradlew                   # Gradle wrapper (Linux/Mac)
├── gradlew.bat               # Gradle wrapper (Windows)
├── gradle/
│   └── wrapper/
│       └── gradle-wrapper.properties
├── sql/
│   └── migrations/           # Versioned migration scripts
│       ├── V1__Initial_schema.sql
│       ├── V2__Add_sample_table.sql
│       └── ...
└── README.md
```

## Prerequisites

- Java 11 or higher (for Gradle and Flyway)
- PostgreSQL database

## Migration Naming Convention

Flyway uses a specific naming convention for migration files:

```
V{version}__{description}.sql
```

- **V**: Prefix for versioned migrations
- **{version}**: Version number (e.g., 1, 2, 1.1, 20231201)
- **__**: Double underscore separator
- **{description}**: Description with underscores for spaces
- **.sql**: File extension

### Examples

```
V1__Initial_schema.sql
V2__Add_users_table.sql
V3__Add_index_to_users.sql
V1.1__Add_email_column.sql
V20231201__December_updates.sql
```

## Setup

### 1. Configure Database Connection

Copy the template and update with your database credentials:

```bash
cp gradle.properties.template gradle.properties
```

Edit `gradle.properties`:

```properties
flyway.url=jdbc:postgresql://your-host:5432/your_database
flyway.user=your_username
flyway.password=your_password
```

**Alternative: Environment Variables**

```bash
export FLYWAY_URL=jdbc:postgresql://localhost:5432/mydb
export FLYWAY_USER=myuser
export FLYWAY_PASSWORD=mypassword
```

## Gradle Commands

### Run Migrations

```bash
# Apply all pending migrations
./gradlew flywayMigrate

# With command line properties
./gradlew flywayMigrate -Pflyway.url=jdbc:postgresql://host:5432/db -Pflyway.user=user -Pflyway.password=pass
```

### Check Migration Status

```bash
# Show migration history and pending migrations
./gradlew flywayInfo
```

### Validate Migrations

```bash
# Validate applied migrations against available ones
./gradlew flywayValidate
```

### Repair Schema History

```bash
# Fix schema history table (use with caution)
./gradlew flywayRepair
```

### Baseline Existing Database

```bash
# Create baseline for existing database
./gradlew flywayBaseline
```

### Clean Database (Development Only)

```bash
# WARNING: Drops all objects - disabled by default
# Enable by setting cleanDisabled=false in build.gradle
./gradlew flywayClean
```

### Custom Tasks

```bash
# Display Flyway configuration
./gradlew flywayStatus

# Validate migration file naming
./gradlew validateMigrations
```

### List All Flyway Tasks

```bash
./gradlew tasks --group=flyway
```

## Adding New Migrations

1. Create a new file in `sql/migrations/` following the naming convention:
   ```
   V3__Add_orders_table.sql
   ```

2. Write your SQL statements:
   ```sql
   CREATE TABLE orders (
       id SERIAL PRIMARY KEY,
       customer_id INTEGER NOT NULL,
       total DECIMAL(10,2),
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );
   ```

3. Validate the migration:
   ```bash
   ./gradlew validateMigrations
   ./gradlew flywayValidate
   ```

4. Apply the migration:
   ```bash
   ./gradlew flywayMigrate
   ```

5. Commit and push to the repository

## Best Practices

1. **Never modify applied migrations** - Create new migrations instead
2. **Use descriptive names** - Make migration purpose clear from filename
3. **Keep migrations small** - One logical change per migration
4. **Test locally first** - Validate migrations before applying to production
5. **Version control everything** - Commit all migration scripts
6. **Don't store credentials in Git** - Use environment variables or gradle.properties (gitignored)

## Troubleshooting

### Migration Checksum Mismatch

If you see checksum errors, someone modified an already-applied migration:

```bash
# View the issue
./gradlew flywayValidate

# If safe to proceed (development only)
./gradlew flywayRepair
```

### Out of Order Migrations

Add to `build.gradle` flyway configuration:

```groovy
flyway {
    outOfOrder = true
}
```

### Java Not Found

Ensure Java 11+ is installed and JAVA_HOME is set:

```bash
java -version
echo $JAVA_HOME
```

## CI/CD Integration

### GitHub Actions Example

```yaml
- name: Run Flyway Migrations
  env:
    FLYWAY_URL: ${{ secrets.DATABASE_URL }}
    FLYWAY_USER: ${{ secrets.DATABASE_USER }}
    FLYWAY_PASSWORD: ${{ secrets.DATABASE_PASSWORD }}
  run: ./gradlew flywayMigrate
```

## License

[Add your license here]
