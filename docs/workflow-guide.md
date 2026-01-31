# Shopify Dawn Workflow Guide

## Overview

This workflow enables efficient Shopify Dawn theme development using:
- **Figma MCP** - Extract design tokens and assets from Figma
- **Claude Code** - AI-assisted Liquid/CSS development
- **GitHub** - Version control with branch-based workflow
- **Shopify CLI** - Local development and deployment

---

## Quick Start

### 1. Initial Setup

```bash
# Clone or navigate to project
cd shopify-dawn-workflow

# Install fresh Dawn theme (if not already done)
cd theme
shopify theme init

# Authenticate with Shopify
shopify auth login --store your-store.myshopify.com

# Start local development
shopify theme dev
```

### 2. Configure Figma MCP

```bash
# Set Figma token (get from figma.com/settings)
export FIGMA_ACCESS_TOKEN="your-token"

# Or add to ~/.zshrc for persistence
echo 'export FIGMA_ACCESS_TOKEN="your-token"' >> ~/.zshrc
```

### 3. Start Developing

```bash
# Open Claude Code in project
claude

# Ask Claude to extract design tokens
"Extract colors from my Figma file: https://figma.com/file/XXX"

# Generate a new section
"Create a hero section based on the Hero frame in my Figma file"
```

---

## Workflow Phases

### Phase A: Design → Tokens

1. Share Figma file URL with Claude
2. Claude extracts styles via MCP:
   - Colors → `design-tokens/colors.json`
   - Typography → `design-tokens/typography.json`
   - Spacing → `design-tokens/spacing.json`
3. Run `./scripts/sync-tokens.sh` to generate CSS
4. Include CSS in theme

### Phase B: Building Sections

1. Reference Figma frame for context
2. Claude generates Liquid section with:
   - Proper schema structure
   - Block support
   - Responsive CSS
   - Accessibility attributes
3. Review generated code
4. Test in local preview

### Phase C: Version Control

```bash
# Create feature branch
git checkout -b feature/hero-section

# Make changes...

# Validate before commit
./scripts/validate-theme.sh

# Commit changes
git add sections/hero-banner.liquid
git commit -m "feat(sections): add hero banner section"

# Push to remote
git push -u origin feature/hero-section
```

### Phase D: Deployment

```bash
# Push to development theme
shopify theme push --development

# Generate preview link for stakeholders
shopify theme share

# After approval, push to live
shopify theme push --live
```

---

## Daily Development Workflow

### Morning Setup
```bash
cd shopify-dawn-workflow/theme
git pull origin main
shopify theme dev
```

### Making Changes
1. Create feature branch
2. Open Claude Code
3. Describe what you need (reference Figma)
4. Review and apply Claude's suggestions
5. Test in local preview (localhost:9292)
6. Check customizer compatibility

### End of Day
```bash
./scripts/validate-theme.sh
git add -p  # Review changes
git commit -m "descriptive message"
git push
```

---

## Working with Claude Code

### Effective Prompts

**Extracting Design Tokens:**
```
"Get the color styles from my Figma file [URL] and create design-tokens/colors.json"
```

**Creating Sections:**
```
"Create a product grid section that matches the 'Product Grid' frame in my Figma.
It should have:
- Configurable number of columns (2-4)
- Product collection selector
- Show/hide price toggle"
```

**Modifying Existing Sections:**
```
"Add a background color setting to sections/hero-banner.liquid.
Keep all existing settings and schema structure intact."
```

**Debugging:**
```
"This section isn't showing in the customizer. Here's the code: [paste].
What's wrong with the schema?"
```

### What Claude Does Well
- Generating new sections from scratch
- Adding settings to existing sections
- Converting Figma designs to Liquid
- Explaining Shopify/Liquid concepts
- Writing responsive CSS
- Debugging schema issues

### What to Be Careful With
- Modifying theme.liquid (always backup first)
- Large refactors across multiple files
- Changing settings_schema.json
- Removing existing functionality

---

## Git Branch Strategy

```
main (protected)
├── feature/hero-section
├── feature/product-grid
├── feature/footer-redesign
├── fix/mobile-nav-bug
└── experiment/new-checkout
```

### Branch Naming
- `feature/` - New sections or functionality
- `fix/` - Bug fixes
- `style/` - CSS-only changes
- `refactor/` - Code improvements
- `experiment/` - Testing ideas

### Merge Process
1. Push feature branch
2. Create PR on GitHub (optional for solo dev)
3. Review changes
4. Merge to main
5. Shopify auto-syncs from main

---

## Shopify CLI Commands

| Command | Description |
|---------|-------------|
| `shopify theme dev` | Start local dev server |
| `shopify theme pull` | Download theme from store |
| `shopify theme push` | Upload to development theme |
| `shopify theme push --live` | Upload to live theme |
| `shopify theme share` | Generate preview link |
| `shopify theme check` | Run linter |
| `shopify theme list` | Show all themes |

---

## Troubleshooting

### "Section not appearing in customizer"
- Check schema JSON is valid
- Ensure `presets` array exists
- Verify filename matches section name

### "CSS not applying"
- Check asset is included in theme.liquid
- Verify CSS variable names match
- Clear browser cache

### "Local dev not updating"
- Restart `shopify theme dev`
- Check for Liquid syntax errors
- Verify file saved correctly

### "Git conflicts on pull"
- Always pull before starting work
- Use feature branches
- Resolve conflicts in sections carefully (preserve schema)

---

## File Organization

### Sections (`theme/sections/`)
- One file per section
- Descriptive names: `hero-banner.liquid`, `product-grid.liquid`
- Include schema with presets

### Snippets (`theme/snippets/`)
- Reusable components
- No schema blocks
- Prefix with purpose: `icon-*.liquid`, `card-*.liquid`

### Assets (`theme/assets/`)
- CSS files
- JavaScript files
- Images (prefer Shopify CDN for large files)

### Templates (`theme/templates/`)
- JSON templates reference sections
- Keep minimal, let sections handle layout

---

## Resources

- [Shopify Dawn Documentation](https://shopify.dev/themes/tools/dawn)
- [Liquid Reference](https://shopify.dev/docs/api/liquid)
- [Theme Check](https://shopify.dev/themes/tools/theme-check)
- [Figma MCP](https://github.com/anthropics/figma-mcp-server)
