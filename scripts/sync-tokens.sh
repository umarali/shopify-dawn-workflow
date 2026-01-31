#!/bin/bash

# Shopify Dawn Workflow - Design Token Sync Script
# This script generates CSS variables from design-tokens JSON files

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
TOKENS_DIR="$PROJECT_ROOT/design-tokens"
OUTPUT_FILE="$PROJECT_ROOT/theme/assets/theme-tokens.css"

echo "🎨 Syncing design tokens..."

# Check if jq is installed
if ! command -v jq &> /dev/null; then
    echo "❌ Error: jq is required but not installed."
    echo "   Install with: brew install jq"
    exit 1
fi

# Check if token files exist
if [ ! -d "$TOKENS_DIR" ]; then
    echo "❌ Error: design-tokens directory not found"
    exit 1
fi

# Start CSS file
cat > "$OUTPUT_FILE" << 'EOF'
/**
 * Design Tokens - Auto-generated from Figma
 * DO NOT EDIT DIRECTLY - Run scripts/sync-tokens.sh to regenerate
 * Last updated: $(date)
 */

:root {
EOF

# Process colors.json
if [ -f "$TOKENS_DIR/colors.json" ]; then
    echo "  /* Colors */" >> "$OUTPUT_FILE"
    jq -r 'to_entries[] | "  --color-\(.key): \(.value);"' "$TOKENS_DIR/colors.json" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    echo "  ✓ Colors processed"
fi

# Process typography.json
if [ -f "$TOKENS_DIR/typography.json" ]; then
    echo "  /* Typography */" >> "$OUTPUT_FILE"

    # Font families
    if jq -e '.fontFamilies' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        jq -r '.fontFamilies | to_entries[] | "  --font-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
    fi

    # Font sizes
    if jq -e '.fontSizes' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        jq -r '.fontSizes | to_entries[] | "  --font-size-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
    fi

    # Font weights
    if jq -e '.fontWeights' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        jq -r '.fontWeights | to_entries[] | "  --font-weight-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
    fi

    # Line heights
    if jq -e '.lineHeights' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        jq -r '.lineHeights | to_entries[] | "  --line-height-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
    fi

    echo "" >> "$OUTPUT_FILE"
    echo "  ✓ Typography processed"
fi

# Process spacing.json
if [ -f "$TOKENS_DIR/spacing.json" ]; then
    echo "  /* Spacing */" >> "$OUTPUT_FILE"
    jq -r 'to_entries[] | "  --spacing-\(.key): \(.value);"' "$TOKENS_DIR/spacing.json" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    echo "  ✓ Spacing processed"
fi

# Close CSS
echo "}" >> "$OUTPUT_FILE"

echo ""
echo "✅ Design tokens synced to: $OUTPUT_FILE"
echo ""
echo "Next steps:"
echo "  1. Include in theme.liquid: {{ 'theme-tokens.css' | asset_url | stylesheet_tag }}"
echo "  2. Use variables in CSS: color: var(--color-primary);"
