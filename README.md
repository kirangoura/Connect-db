# connect-db - PostgreSQL Database Migrations

A Gradle-based database migration project using [Flyway](https://flywaydb.org/) with **multi-provider support** for PostgreSQL databases.

## Supported Providers

| Provider | Config File | Environment Variables |
|----------|-------------|----------------------|
| **Neon** | `config/providers/neon.properties` | `NEON_DATABASE_URL`, `NEON_DATABASE_USER`, `NEON_DATABASE_PASSWORD` |
| **AWS RDS** | `config/providers/aws-rds.properties` | `AWS_RDS_DATABASE_URL`, `AWS_RDS_DATABASE_USER`, `AWS_RDS_DATABASE_PASSWORD` |
| **Azure** | `config/providers/azure.properties` | `AZURE_DATABASE_URL`, `AZURE_DATABASE_USER`, `AZURE_DATABASE_PASSWORD` |
| **Local** | `config/providers/local.properties` | Uses defaults |

## Project Structure

```
connect-db/
├── build.gradle              # Gradle build with multi-provider Flyway
├── settings.gradle           # Project settings
├── config/
│   └── providers/            # Provider-specific configurations
│       ├── neon.properties   # Neon PostgreSQL
│       ├── aws-rds.properties # AWS RDS PostgreSQL
│       ├── azure.properties  # Azure PostgreSQL
│       └── local.properties  # Local development
├── sql/
│   └── migrations/           # Versioned migration scripts
│       ├── V1__Create_events_table.sql
│       ├── V2__Add_location_fields.sql
│       └── ...
├── switch-provider.sh        # Provider switching utility
├── run-migrations.sh         # Migration runner script
├── gradlew                   # Gradle wrapper
└── gradle/
    └── wrapper/
```

## Quick Start

### 1. Set Environment Variables

For **Neon** (default provider):

```bash
export NEON_DATABASE_URL="jdbc:postgresql://ep-xxx.us-east-1.aws.neon.tech/your_database?sslmode=require"
export NEON_DATABASE_USER="your_username"
export NEON_DATABASE_PASSWORD="your_password"
```

### 2. Run Migrations

```bash
# Check migration status
./gradlew flywayInfo

# Apply migrations
./gradlew flywayMigrate

# Validate migrations
./gradlew flywayValidate
```

## Switching Providers

### Option 1: Environment Variable

```bash
export DB_PROVIDER=aws-rds
./gradlew flywayMigrate
```

### Option 2: Gradle Property

```bash
./gradlew flywayMigrate -Pdb.provider=azure
```

### Option 3: Use Helper Script

```bash
./switch-provider.sh neon     # Show Neon configuration
./switch-provider.sh aws-rds  # Show AWS RDS configuration
```

## Gradle Commands

### Migration Commands

```bash
./gradlew flywayMigrate       # Apply pending migrations
./gradlew flywayInfo          # Show migration status
./gradlew flywayValidate      # Validate migrations
./gradlew flywayRepair        # Repair schema history
./gradlew flywayBaseline      # Baseline existing database
```

### Utility Commands

```bash
./gradlew flywayStatus        # Show current configuration
./gradlew listProviders       # List available providers
./gradlew testConnection      # Test database connection
./gradlew validateMigrations  # Check migration naming
```

## Adding a New Provider

1. Create `config/providers/your-provider.properties`:

```properties
provider.name=your-provider
provider.type=postgresql

flyway.url=${YOUR_PROVIDER_DATABASE_URL}
flyway.user=${YOUR_PROVIDER_DATABASE_USER}
flyway.password=${YOUR_PROVIDER_DATABASE_PASSWORD}

flyway.connectRetries=3
```

2. Set environment variables and run:

```bash
export YOUR_PROVIDER_DATABASE_URL="jdbc:postgresql://..."
export YOUR_PROVIDER_DATABASE_USER="user"
export YOUR_PROVIDER_DATABASE_PASSWORD="pass"
./gradlew flywayMigrate -Pdb.provider=your-provider
```

## Provider-Specific Setup

### Neon PostgreSQL

1. Go to [Neon Console](https://console.neon.tech)
2. Create a project or select existing
3. Go to **Connection Details**
4. Copy the connection string (JDBC format)

```bash
export NEON_DATABASE_URL="jdbc:postgresql://ep-cool-snow-123456.us-east-1.aws.neon.tech/neondb?sslmode=require"
export NEON_DATABASE_USER="neondb_owner"
export NEON_DATABASE_PASSWORD="your-password"
```

### AWS RDS

1. Go to AWS RDS Console
2. Select your PostgreSQL instance
3. Copy endpoint from **Connectivity & security**

```bash
export AWS_RDS_DATABASE_URL="jdbc:postgresql://mydb.xxx.us-east-1.rds.amazonaws.com:5432/mydb"
export AWS_RDS_DATABASE_USER="postgres"
export AWS_RDS_DATABASE_PASSWORD="your-password"
```

### Azure PostgreSQL

1. Go to Azure Portal
2. Navigate to your PostgreSQL server
3. Copy connection string from **Connection strings**

```bash
export AZURE_DATABASE_URL="jdbc:postgresql://myserver.postgres.database.azure.com:5432/mydb?sslmode=require"
export AZURE_DATABASE_USER="user@myserver"
export AZURE_DATABASE_PASSWORD="your-password"
```

## Migration Naming Convention

```
V{version}__{description}.sql
```

Examples:
- `V1__Create_events_table.sql`
- `V2__Add_location_fields.sql`
- `V3__Fix_categories.sql`

## Best Practices

1. **Never modify applied migrations** - Create new ones instead
2. **Use descriptive names** - Make purpose clear from filename
3. **Keep migrations small** - One logical change per migration
4. **Test locally first** - Validate before production
5. **Secure credentials** - Use environment variables, never commit secrets

## Troubleshooting

### Connection Issues

```bash
# Test connection
./gradlew testConnection -Pdb.provider=neon

# Check configuration
./gradlew flywayStatus -Pdb.provider=neon
```

### SSL Issues (Neon/Azure)

Ensure `sslmode=require` is in your connection URL.

### Checksum Mismatch

```bash
./gradlew flywayRepair -Pdb.provider=neon
```

## License

[Add your license here]
