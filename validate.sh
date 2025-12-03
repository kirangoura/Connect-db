#!/bin/bash
# Validation script for connect-db Gradle repository
# Checks repository structure and migration file naming conventions

echo "=========================================="
echo "  connect-db Repository Validation"
echo "=========================================="
echo ""

ERRORS=0

# Check directory structure
echo "Checking directory structure..."
if [ -d "sql/migrations" ]; then
    echo "  [OK] sql/migrations directory exists"
else
    echo "  [ERROR] sql/migrations directory missing"
    ERRORS=$((ERRORS + 1))
fi

if [ -d "gradle/wrapper" ]; then
    echo "  [OK] gradle/wrapper directory exists"
else
    echo "  [ERROR] gradle/wrapper directory missing"
    ERRORS=$((ERRORS + 1))
fi

if [ -f "gradle/wrapper/gradle-wrapper.jar" ]; then
    echo "  [OK] gradle-wrapper.jar exists"
else
    echo "  [ERROR] gradle-wrapper.jar missing"
    ERRORS=$((ERRORS + 1))
fi

# Check Gradle files
echo ""
echo "Checking Gradle configuration..."
if [ -f "build.gradle" ]; then
    echo "  [OK] build.gradle exists"
else
    echo "  [ERROR] build.gradle missing"
    ERRORS=$((ERRORS + 1))
fi

if [ -f "settings.gradle" ]; then
    echo "  [OK] settings.gradle exists"
else
    echo "  [ERROR] settings.gradle missing"
    ERRORS=$((ERRORS + 1))
fi

if [ -f "gradlew" ]; then
    echo "  [OK] gradlew exists"
    if [ -x "gradlew" ]; then
        echo "  [OK] gradlew is executable"
    else
        echo "  [WARN] gradlew is not executable"
    fi
else
    echo "  [ERROR] gradlew missing"
    ERRORS=$((ERRORS + 1))
fi

if [ -f "gradle.properties.template" ]; then
    echo "  [OK] gradle.properties.template exists"
else
    echo "  [ERROR] gradle.properties.template missing"
    ERRORS=$((ERRORS + 1))
fi

# Check migration files naming convention
echo ""
echo "Checking migration files..."
MIGRATION_COUNT=0
INVALID_COUNT=0

shopt -s nullglob
for file in sql/migrations/*.sql; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        MIGRATION_COUNT=$((MIGRATION_COUNT + 1))
        
        # Check naming convention: V{version}__{description}.sql
        if [[ $filename =~ ^V[0-9]+(\.[0-9]+)*__[A-Za-z0-9_]+\.sql$ ]]; then
            echo "  [OK] $filename"
        else
            echo "  [WARN] $filename - may not follow standard naming convention"
            INVALID_COUNT=$((INVALID_COUNT + 1))
        fi
    fi
done
shopt -u nullglob

if [ $MIGRATION_COUNT -eq 0 ]; then
    echo "  [INFO] No migration files found in sql/migrations/"
else
    echo ""
    echo "  Total migrations: $MIGRATION_COUNT"
    if [ $INVALID_COUNT -gt 0 ]; then
        echo "  Naming warnings: $INVALID_COUNT"
    fi
fi

# Check .gitignore
echo ""
echo "Checking .gitignore..."
if [ -f ".gitignore" ]; then
    if grep -q "gradle.properties" .gitignore; then
        echo "  [OK] gradle.properties is gitignored"
    else
        echo "  [WARN] gradle.properties should be in .gitignore"
    fi
    if grep -q ".gradle" .gitignore; then
        echo "  [OK] .gradle directory is gitignored"
    else
        echo "  [WARN] .gradle should be in .gitignore"
    fi
else
    echo "  [ERROR] .gitignore missing"
    ERRORS=$((ERRORS + 1))
fi

# Summary
echo ""
echo "=========================================="
if [ $ERRORS -eq 0 ]; then
    echo "  Validation PASSED"
    echo "=========================================="
    echo ""
    echo "Repository is ready for use."
    echo "Next steps:"
    echo "  1. Copy gradle.properties.template to gradle.properties"
    echo "  2. Update database connection details"
    echo "  3. Add your migration scripts to sql/migrations/"
    echo "  4. Run: ./gradlew flywayMigrate"
    exit 0
else
    echo "  Validation FAILED ($ERRORS errors)"
    echo "=========================================="
    exit 1
fi
