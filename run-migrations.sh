#!/bin/bash
# Run Flyway migrations with the specified provider

set -e

PROVIDER="${DB_PROVIDER:-neon}"

echo "=========================================="
echo "  Flyway Migration Runner"
echo "=========================================="
echo ""
echo "Provider: $PROVIDER"
echo ""

# Check if required environment variables are set for the provider
check_env_vars() {
    local missing=0
    case "$PROVIDER" in
        neon)
            [ -z "$NEON_DATABASE_URL" ] && echo "Missing: NEON_DATABASE_URL" && missing=1
            [ -z "$NEON_DATABASE_USER" ] && echo "Missing: NEON_DATABASE_USER" && missing=1
            [ -z "$NEON_DATABASE_PASSWORD" ] && echo "Missing: NEON_DATABASE_PASSWORD" && missing=1
            ;;
        aws-rds)
            [ -z "$AWS_RDS_DATABASE_URL" ] && echo "Missing: AWS_RDS_DATABASE_URL" && missing=1
            [ -z "$AWS_RDS_DATABASE_USER" ] && echo "Missing: AWS_RDS_DATABASE_USER" && missing=1
            [ -z "$AWS_RDS_DATABASE_PASSWORD" ] && echo "Missing: AWS_RDS_DATABASE_PASSWORD" && missing=1
            ;;
        azure)
            [ -z "$AZURE_DATABASE_URL" ] && echo "Missing: AZURE_DATABASE_URL" && missing=1
            [ -z "$AZURE_DATABASE_USER" ] && echo "Missing: AZURE_DATABASE_USER" && missing=1
            [ -z "$AZURE_DATABASE_PASSWORD" ] && echo "Missing: AZURE_DATABASE_PASSWORD" && missing=1
            ;;
        local)
            echo "Using local database defaults"
            ;;
        *)
            echo "Unknown provider: $PROVIDER"
            exit 1
            ;;
    esac
    return $missing
}

# Validate environment
echo "Checking environment variables..."
if ! check_env_vars; then
    echo ""
    echo "Error: Missing required environment variables!"
    echo ""
    echo "Please set the required variables for your provider."
    echo "See config/providers/$PROVIDER.properties for details."
    exit 1
fi

echo "Environment OK"
echo ""

# Run the specified Gradle task (default: flywayInfo)
TASK="${1:-flywayInfo}"

echo "Running: ./gradlew $TASK -Pdb.provider=$PROVIDER"
echo "=========================================="
echo ""

./gradlew "$TASK" -Pdb.provider="$PROVIDER"
