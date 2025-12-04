#!/bin/bash
# Switch between database providers for Flyway migrations

PROVIDERS_DIR="config/providers"

show_usage() {
    echo "Usage: ./switch-provider.sh <provider>"
    echo ""
    echo "Available providers:"
    for file in "$PROVIDERS_DIR"/*.properties; do
        if [ -f "$file" ]; then
            name=$(basename "$file" .properties)
            echo "  - $name"
        fi
    done
    echo ""
    echo "Examples:"
    echo "  ./switch-provider.sh neon"
    echo "  ./switch-provider.sh aws-rds"
    echo "  ./switch-provider.sh azure"
    echo "  ./switch-provider.sh local"
}

if [ -z "$1" ]; then
    show_usage
    exit 1
fi

PROVIDER="$1"
PROVIDER_FILE="$PROVIDERS_DIR/$PROVIDER.properties"

if [ ! -f "$PROVIDER_FILE" ]; then
    echo "Error: Provider '$PROVIDER' not found!"
    echo ""
    show_usage
    exit 1
fi

echo "=========================================="
echo "  Switching to provider: $PROVIDER"
echo "=========================================="
echo ""

# Extract provider info
PROVIDER_NAME=$(grep "^provider.name=" "$PROVIDER_FILE" | cut -d'=' -f2)
PROVIDER_TYPE=$(grep "^provider.type=" "$PROVIDER_FILE" | cut -d'=' -f2)

echo "Provider: $PROVIDER_NAME"
echo "Type: $PROVIDER_TYPE"
echo ""

# Show required environment variables
echo "Required environment variables:"
grep "^\${" "$PROVIDER_FILE" | sed 's/.*\${\([^}]*\)}.*/  - \1/' | sort -u

echo ""
echo "To use this provider, either:"
echo ""
echo "1. Set environment variables and run:"
echo "   export DB_PROVIDER=$PROVIDER"
echo "   ./gradlew flywayMigrate"
echo ""
echo "2. Or pass as Gradle property:"
echo "   ./gradlew flywayMigrate -Pdb.provider=$PROVIDER"
echo ""
echo "=========================================="
