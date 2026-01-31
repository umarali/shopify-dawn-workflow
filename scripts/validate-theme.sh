#!/bin/bash

# Shopify Dawn Workflow - Theme Validation Script
# Run before commits to catch common issues

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
THEME_DIR="$PROJECT_ROOT/theme"

echo "🔍 Validating Shopify theme..."
echo ""

ERRORS=0
WARNINGS=0

# Check if theme directory exists
if [ ! -d "$THEME_DIR" ]; then
    echo "❌ Error: theme/ directory not found"
    echo "   Run 'shopify theme init' to create a Dawn theme"
    exit 1
fi

# Function to report errors
error() {
    echo "❌ ERROR: $1"
    ((ERRORS++))
}

# Function to report warnings
warning() {
    echo "⚠️  WARNING: $1"
    ((WARNINGS++))
}

# Function to report success
success() {
    echo "✓ $1"
}

# 1. Check for required directories
echo "📁 Checking directory structure..."
for dir in sections snippets assets templates config layout locales; do
    if [ -d "$THEME_DIR/$dir" ]; then
        success "$dir/ exists"
    else
        warning "$dir/ directory missing"
    fi
done
echo ""

# 2. Validate JSON in schema blocks
echo "📋 Validating section schemas..."
if command -v jq &> /dev/null; then
    for file in "$THEME_DIR"/sections/*.liquid; do
        if [ -f "$file" ]; then
            filename=$(basename "$file")
            # Extract schema JSON and validate
            schema=$(sed -n '/{% schema %}/,/{% endschema %}/p' "$file" | sed '1d;$d')
            if [ -n "$schema" ]; then
                if echo "$schema" | jq . > /dev/null 2>&1; then
                    success "$filename schema valid"
                else
                    error "$filename has invalid JSON in schema"
                fi
            fi
        fi
    done
else
    warning "jq not installed, skipping schema validation"
fi
echo ""

# 3. Check for unclosed Liquid tags
echo "🏷️  Checking Liquid tag balance..."
for file in "$THEME_DIR"/sections/*.liquid "$THEME_DIR"/snippets/*.liquid; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")

        # Count if/endif
        if_count=$(grep -c '{%[-]*\s*if\s' "$file" 2>/dev/null || echo 0)
        endif_count=$(grep -c '{%[-]*\s*endif' "$file" 2>/dev/null || echo 0)
        if [ "$if_count" != "$endif_count" ]; then
            error "$filename: if/endif mismatch ($if_count if, $endif_count endif)"
        fi

        # Count for/endfor
        for_count=$(grep -c '{%[-]*\s*for\s' "$file" 2>/dev/null || echo 0)
        endfor_count=$(grep -c '{%[-]*\s*endfor' "$file" 2>/dev/null || echo 0)
        if [ "$for_count" != "$endfor_count" ]; then
            error "$filename: for/endfor mismatch ($for_count for, $endfor_count endfor)"
        fi

        # Count case/endcase
        case_count=$(grep -c '{%[-]*\s*case\s' "$file" 2>/dev/null || echo 0)
        endcase_count=$(grep -c '{%[-]*\s*endcase' "$file" 2>/dev/null || echo 0)
        if [ "$case_count" != "$endcase_count" ]; then
            error "$filename: case/endcase mismatch"
        fi
    fi
done
success "Liquid tag balance check complete"
echo ""

# 4. Check for large files (>500KB)
echo "📦 Checking asset sizes..."
find "$THEME_DIR/assets" -type f -size +500k 2>/dev/null | while read file; do
    size=$(du -h "$file" | cut -f1)
    warning "Large file: $(basename "$file") ($size)"
done
success "Asset size check complete"
echo ""

# 5. Check for potential secrets
echo "🔐 Checking for exposed secrets..."
if grep -r "sk_live\|sk_test\|api_key\|password\|secret" "$THEME_DIR" --include="*.liquid" --include="*.json" 2>/dev/null | grep -v ".git"; then
    warning "Potential secrets found in theme files"
else
    success "No obvious secrets detected"
fi
echo ""

# 6. Run Shopify theme check if available
echo "🛠️  Running Shopify theme check..."
if command -v shopify &> /dev/null; then
    cd "$THEME_DIR"
    if shopify theme check --fail-level error 2>/dev/null; then
        success "Shopify theme check passed"
    else
        warning "Shopify theme check found issues (run 'shopify theme check' for details)"
    fi
else
    warning "Shopify CLI not installed, skipping theme check"
    echo "   Install: brew install shopify-cli"
fi
echo ""

# Summary
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📊 Validation Summary"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo "✅ All checks passed!"
    exit 0
elif [ $ERRORS -eq 0 ]; then
    echo "⚠️  $WARNINGS warning(s), 0 errors"
    exit 0
else
    echo "❌ $ERRORS error(s), $WARNINGS warning(s)"
    echo ""
    echo "Fix errors before committing."
    exit 1
fi
