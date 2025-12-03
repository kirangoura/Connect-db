#!/bin/bash
# Validation script for connect-db repository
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

# Check for configuration templates
echo ""
echo "Checking configuration files..."
if [ -f "flyway.conf.template" ]; then
    echo "  [OK] flyway.conf.template exists"
else
    echo "  [ERROR] flyway.conf.template missing"
    ERRORS=$((ERRORS + 1))
fi

if [ -f "flyway.env.template" ]; then
    echo "  [OK] flyway.env.template exists"
else
    echo "  [ERROR] flyway.env.template missing"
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
    if grep -q "flyway.conf" .gitignore; then
        echo "  [OK] flyway.conf is gitignored"
    else
        echo "  [WARN] flyway.conf should be in .gitignore"
    fi
    if grep -q ".env" .gitignore; then
        echo "  [OK] .env files are gitignored"
    else
        echo "  [WARN] .env should be in .gitignore"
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
    echo "  1. Copy flyway.conf.template to flyway.conf"
    echo "  2. Update database connection details"
    echo "  3. Add your migration scripts to sql/migrations/"
    exit 0
else
    echo "  Validation FAILED ($ERRORS errors)"
    echo "=========================================="
    exit 1
fi
