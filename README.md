# connect-db - PostgreSQL Database Migrations

A database migration repository using [Flyway](https://flywaydb.org/) for PostgreSQL schema version control.

## Repository Structure

```
connect-db/
├── flyway.conf.template    # Configuration template (copy to flyway.conf)
├── flyway.env.template     # Environment variables template
├── sql/
│   └── migrations/         # Versioned migration scripts
│       ├── V1__Initial_schema.sql
│       ├── V2__Add_sample_table.sql
│       └── ...
└── README.md
```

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

### 1. Install Flyway

Download from [Flyway Downloads](https://flywaydb.org/download) or use package managers:

```bash
# macOS
brew install flyway

# Linux (using SDKMAN)
sdk install flyway

# Docker
docker pull flyway/flyway
```

### 2. Configure Database Connection

Copy the template and update with your database credentials:

```bash
cp flyway.conf.template flyway.conf
```

Edit `flyway.conf` with your PostgreSQL connection details:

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

## Usage

### Run Migrations

```bash
# Apply all pending migrations
flyway migrate

# With explicit config file
flyway -configFiles=flyway.conf migrate
```

### Check Migration Status

```bash
# Show migration history
flyway info
```

### Validate Migrations

```bash
# Validate applied migrations against available ones
flyway validate
```

### Repair Schema History

```bash
# Fix schema history table (use with caution)
flyway repair
```

### Baseline Existing Database

For databases with existing schema:

```bash
flyway baseline -baselineVersion=1 -baselineDescription="Initial baseline"
```

## Using with Docker

```bash
docker run --rm \
  -v $(pwd)/sql/migrations:/flyway/sql \
  -v $(pwd)/flyway.conf:/flyway/conf/flyway.conf \
  flyway/flyway migrate
```

## Best Practices

1. **Never modify applied migrations** - Create new migrations instead
2. **Use descriptive names** - Make migration purpose clear from filename
3. **Keep migrations small** - One logical change per migration
4. **Test locally first** - Validate migrations before applying to production
5. **Version control everything** - Commit all migration scripts
6. **Don't store credentials in Git** - Use environment variables or secret managers

## Adding New Migrations

1. Create a new file in `sql/migrations/` following the naming convention
2. Write your SQL statements
3. Test locally with `flyway validate` and `flyway migrate`
4. Commit and push to the repository

## Troubleshooting

### Migration Checksum Mismatch

If you see checksum errors, someone modified an already-applied migration:

```bash
# View the issue
flyway validate

# If safe to proceed (development only)
flyway repair
```

### Out of Order Migrations

Enable out of order migrations in config:

```properties
flyway.outOfOrder=true
```

## License

[Add your license here]
