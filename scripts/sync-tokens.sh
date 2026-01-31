#!/bin/bash

# Shopify Dawn Workflow - Design Token Sync Script
# Generates CSS variables from design-tokens JSON files
# Works with: Local token editor, Figma MCP, or manual JSON editing

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
TOKENS_DIR="$PROJECT_ROOT/design-tokens"
OUTPUT_FILE="$PROJECT_ROOT/theme/assets/theme-tokens.css"

echo "🎨 Syncing design tokens..."
echo ""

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

# Function to convert hex to RGB
hex_to_rgb() {
    local hex="${1#\#}"
    local r=$((16#${hex:0:2}))
    local g=$((16#${hex:2:2}))
    local b=$((16#${hex:4:2}))
    echo "$r, $g, $b"
}

# Generate timestamp
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# Start CSS file
cat > "$OUTPUT_FILE" << EOF
/**
 * Design Tokens - Generated from design-tokens/*.json
 * Run ./scripts/sync-tokens.sh to regenerate
 * Generated: $TIMESTAMP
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
    echo "  /* Typography - Font Families */" >> "$OUTPUT_FILE"

    # Font families
    if jq -e '.fontFamilies' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        jq -r '.fontFamilies | to_entries[] | "  --font-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
    elif jq -e '.fonts' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        jq -r '.fonts | to_entries[] | "  --font-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
    fi
    echo "" >> "$OUTPUT_FILE"

    # Font sizes
    echo "  /* Typography - Font Sizes */" >> "$OUTPUT_FILE"
    if jq -e '.fontSizes' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        jq -r '.fontSizes | to_entries[] | "  --font-size-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
    elif jq -e '.sizes' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        jq -r '.sizes | to_entries[] | "  --font-size-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
    fi
    echo "" >> "$OUTPUT_FILE"

    # Font weights
    if jq -e '.fontWeights' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        echo "  /* Typography - Font Weights */" >> "$OUTPUT_FILE"
        jq -r '.fontWeights | to_entries[] | "  --font-weight-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
        echo "" >> "$OUTPUT_FILE"
    fi

    # Line heights
    if jq -e '.lineHeights' "$TOKENS_DIR/typography.json" > /dev/null 2>&1; then
        echo "  /* Typography - Line Heights */" >> "$OUTPUT_FILE"
        jq -r '.lineHeights | to_entries[] | "  --line-height-\(.key): \(.value);"' "$TOKENS_DIR/typography.json" >> "$OUTPUT_FILE"
        echo "" >> "$OUTPUT_FILE"
    fi

    echo "  ✓ Typography processed"
fi

# Process spacing.json
if [ -f "$TOKENS_DIR/spacing.json" ]; then
    echo "  /* Spacing */" >> "$OUTPUT_FILE"
    jq -r 'to_entries[] | "  --spacing-\(.key): \(.value);"' "$TOKENS_DIR/spacing.json" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    echo "  ✓ Spacing processed"
fi

# Close first :root block
echo "}" >> "$OUTPUT_FILE"

# Add button styles using design tokens
cat >> "$OUTPUT_FILE" << 'EOF'

/* Button Styles - Using Design Tokens */
.button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: var(--spacing-3) var(--spacing-6);
  font-family: var(--font-body);
  font-size: var(--font-size-base);
  font-weight: var(--font-weight-medium);
  line-height: var(--line-height-normal);
  text-decoration: none;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.2s ease;
}

.button--primary {
  background-color: var(--color-primary);
  color: white;
  border: 2px solid var(--color-primary);
}

.button--primary:hover {
  background-color: var(--color-primary-dark);
  border-color: var(--color-primary-dark);
}

.button--secondary {
  background-color: var(--color-secondary);
  color: white;
  border: 2px solid var(--color-secondary);
}

.button--secondary:hover {
  background-color: var(--color-secondary-dark);
  border-color: var(--color-secondary-dark);
}

.button--outline {
  background-color: transparent;
  color: currentColor;
  border: 2px solid currentColor;
}

.button--outline:hover {
  background-color: rgba(255, 255, 255, 0.1);
}
EOF

# Generate Dawn RGB overrides
echo "" >> "$OUTPUT_FILE"
echo "/* ===========================================" >> "$OUTPUT_FILE"
echo "   THEME-WIDE OVERRIDES" >> "$OUTPUT_FILE"
echo "   Override Dawn's CSS variables to use our design tokens" >> "$OUTPUT_FILE"
echo "   Dawn uses RGB triplets (e.g., 229, 62, 62) not hex" >> "$OUTPUT_FILE"
echo "   =========================================== */" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# Extract primary color and convert to RGB
if [ -f "$TOKENS_DIR/colors.json" ]; then
    PRIMARY_HEX=$(jq -r '.primary // "#E53E3E"' "$TOKENS_DIR/colors.json")
    PRIMARY_DARK_HEX=$(jq -r '.["primary-dark"] // "#C53030"' "$TOKENS_DIR/colors.json")
    PRIMARY_LIGHT_HEX=$(jq -r '.["primary-light"] // "#FC8181"' "$TOKENS_DIR/colors.json")

    PRIMARY_RGB=$(hex_to_rgb "$PRIMARY_HEX")
    PRIMARY_DARK_RGB=$(hex_to_rgb "$PRIMARY_DARK_HEX")
    PRIMARY_LIGHT_RGB=$(hex_to_rgb "$PRIMARY_LIGHT_HEX")

    cat >> "$OUTPUT_FILE" << EOF
/* Primary color as RGB for Dawn's variable system */
:root {
  --color-primary-rgb: $PRIMARY_RGB;
  --color-primary-dark-rgb: $PRIMARY_DARK_RGB;
  --color-primary-light-rgb: $PRIMARY_LIGHT_RGB;
}

/* Override Dawn's button color */
:root,
.color-scheme-1,
.color-scheme-2,
.color-scheme-3,
.color-scheme-4,
.color-scheme-5,
[class*="color-"] {
  --color-button: var(--color-primary-rgb);
  --color-button-text: 255, 255, 255;
}

/* Override link colors */
:root,
[class*="color-"] {
  --color-link: var(--color-primary-rgb);
}

/* Cart count bubble */
.cart-count-bubble {
  background-color: rgb(var(--color-primary-rgb)) !important;
  color: #fff !important;
}

/* Focus states */
*:focus-visible {
  outline-color: rgb(var(--color-primary-rgb)) !important;
}

/* Product card quick add button */
.quick-add__submit {
  --color-button: var(--color-primary-rgb);
}

/* Announcement bar links */
.announcement-bar a {
  color: inherit;
}

/* Active/selected states */
.list-menu__item--active,
.facets__summary:hover {
  color: rgb(var(--color-primary-rgb));
}

/* Links site-wide */
a:not(.button):not([class*="button"]) {
  color: var(--color-primary);
}

a:not(.button):not([class*="button"]):hover {
  color: var(--color-primary-dark);
}

/* Product card titles */
.card__heading a,
.card-information__text a,
.full-unstyled-link {
  color: var(--color-primary);
}

.card__heading a:hover,
.full-unstyled-link:hover {
  color: var(--color-primary-dark);
}
EOF

    echo "  ✓ Dawn RGB overrides generated"
fi

echo ""
echo "✅ Design tokens synced to: $OUTPUT_FILE"
echo ""
echo "Token Sources:"
echo "  • Local editor: Open tools/design-token-editor.html in browser"
echo "  • Figma MCP: Configure .mcp/config.json with your Figma token"
echo "  • Manual: Edit design-tokens/*.json directly"
echo ""
echo "Next steps:"
echo "  1. Run: shopify theme dev"
echo "  2. View changes at http://localhost:9292"
