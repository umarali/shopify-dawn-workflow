# Shopify Dawn Workflow Guide

## Overview

This workflow enables efficient Shopify Dawn theme development using:
- **Design Token Sources** - Figma MCP, Local Editor, or free online tools
- **Claude Code** - AI-assisted Liquid/CSS development
- **GitHub** - Version control with branch-based workflow
- **Shopify CLI** - Local development and deployment

---

## Quick Start

### 1. Initial Setup

```bash
# Clone or navigate to project
cd shopify-dawn-workflow

# Authenticate with Shopify
shopify auth login --store your-store.myshopify.com

# Start local development
cd theme
shopify theme dev
```

### 2. Choose Your Design Token Source

You have three options for managing design tokens:

| Source | Best For | Setup |
|--------|----------|-------|
| **Local Editor** | Quick iteration, no external dependencies | Open `tools/design-token-editor.html` |
| **Free Online Tools** | Import from Realtime Colors, Coolors, Type Scale | Use Import tab in editor |
| **Figma MCP** | Full design system with assets | Requires Figma account |

### 3. Start Developing

```bash
# Open Claude Code in project
claude

# Generate a new section
"Create a hero section with heading, subheading, and CTA button blocks"

# Modify existing sections
"Add a background image setting to sections/example-hero-banner.liquid"
```

---

## Design Token Workflow

### Option A: Local Design Token Editor (Recommended)

The fastest way to get started without external dependencies.

**1. Open the Editor:**
```bash
# Open in your browser
open tools/design-token-editor.html
```

**2. Edit Tokens Visually:**
- **Colors Tab** - Pick brand and semantic colors with live preview
- **Typography Tab** - Select fonts and type scale
- **Spacing Tab** - View spacing scale

**3. Export Tokens:**
- Click "Export" tab
- Choose format: CSS Variables, JSON, or Shopify Liquid
- Click "Download All Files" to get all token files

**4. Sync to Theme:**
```bash
# Run sync script to generate CSS
./scripts/sync-tokens.sh

# Or manually copy theme-tokens.css to theme/assets/
```

### Option B: Import from Free Online Tools

Use free design tools and import to the editor.

**Realtime Colors (Color Palettes):**
1. Visit [realtimecolors.com](https://www.realtimecolors.com)
2. Create your palette
3. Click Export → CSS
4. Paste into editor's Import → Realtime Colors

**Coolors (Color Palettes):**
1. Visit [coolors.co](https://coolors.co)
2. Generate palette
3. Export → Code → CSS
4. Paste into editor's Import → Coolors

**Type Scale (Typography):**
1. Visit [typescale.com](https://typescale.com)
2. Configure scale
3. Copy CSS
4. Paste into editor's Import → Type Scale

**Open Props (Full Token System):**
1. Visit [open-props.style](https://open-props.style)
2. Copy desired CSS variables
3. Add to design-tokens/*.json manually

### Option C: Figma MCP (When Available)

For teams with Figma Pro/Organization plans.

**1. Get Figma Token:**
```bash
# Visit figma.com/settings and create a personal access token
# Set environment variable
export FIGMA_ACCESS_TOKEN="your-token"
```

**2. Configure MCP:**
The `.mcp/config.json` is already set up. Just set the token.

**3. Extract Tokens:**
```bash
# In Claude Code
"Extract colors from my Figma file: https://figma.com/file/XXX"
```

---

## Section Development

### Creating a New Section

**1. Describe to Claude:**
```
"Create a testimonial slider section with:
- Customer quote (richtext)
- Customer name (text)
- Customer photo (image_picker)
- Navigation arrows
- Auto-play toggle setting"
```

**2. Claude Generates:**
- Liquid template with blocks
- Schema with settings
- CSS using design tokens
- Responsive styles

**3. Add to Template:**
```bash
# Add section to homepage
# Edit theme/templates/index.json
```

**4. Test:**
```bash
shopify theme dev
# Open http://localhost:9292
# Check Theme Customizer
```

### Section File Structure

```liquid
{% comment %}
  Section: testimonial-slider
  Created: 2025-01-31
{% endcomment %}

<section id="section-{{ section.id }}" class="testimonial-slider">
  <!-- Content -->
</section>

{% schema %}
{
  "name": "Testimonial Slider",
  "settings": [...],
  "blocks": [...],
  "presets": [{ "name": "Testimonial Slider" }]
}
{% endschema %}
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
1. Create feature branch: `git checkout -b feature/new-section`
2. Open Claude Code
3. Describe what you need
4. Review and apply suggestions
5. Test in local preview (localhost:9292)
6. Check customizer compatibility

### Syncing Design Changes
```bash
# Edit tokens in design-tokens/*.json or use the editor
# Then regenerate CSS
./scripts/sync-tokens.sh
```

### End of Day
```bash
./scripts/validate-theme.sh
git add -p  # Review changes
git commit -m "descriptive message"
git push
```

---

## Version Control

### Branch Strategy
```
main (protected)
├── feature/hero-section
├── feature/product-grid
├── fix/mobile-nav-bug
└── experiment/new-checkout
```

### Commit Messages
```
type(scope): description

feat(sections): add testimonial slider
fix(header): mobile menu z-index
style(tokens): update primary color
```

---

## Deployment

### Development Preview
```bash
# Push to dev theme
shopify theme push --development

# Generate shareable link
shopify theme share
```

### Production
```bash
# Only after testing!
shopify theme push --live
```

---

## Shopify CLI Quick Reference

| Command | Description |
|---------|-------------|
| `shopify theme dev` | Start local dev server |
| `shopify theme push` | Upload to dev theme |
| `shopify theme push --live` | Upload to production |
| `shopify theme pull` | Download from store |
| `shopify theme share` | Generate preview link |
| `shopify theme check` | Run linter |
| `shopify theme list` | Show all themes |

See `docs/shopify-cli-reference.md` for complete documentation.

---

## Troubleshooting

### "Section not appearing in customizer"
- Check schema JSON is valid (use JSON validator)
- Ensure `presets` array exists
- Verify filename matches section type

### "CSS not applying"
- Check `theme-tokens.css` is in theme.liquid
- Verify CSS variable names match
- Clear browser cache (Cmd+Shift+R)

### "Design tokens not updating"
- Run `./scripts/sync-tokens.sh`
- Check design-tokens/*.json is valid JSON
- Verify jq is installed: `brew install jq`

### "Colors look wrong in Dawn"
- Dawn uses RGB triplets, not hex
- The sync script handles this automatically
- Check `--color-primary-rgb` is defined

---

## Project Structure

```
shopify-dawn-workflow/
├── theme/                  # Dawn theme files
│   ├── assets/            # CSS, JS, images
│   ├── sections/          # Section files
│   ├── snippets/          # Reusable components
│   └── templates/         # Page templates
├── design-tokens/          # Token JSON files
│   ├── colors.json
│   ├── typography.json
│   └── spacing.json
├── tools/                  # Development tools
│   └── design-token-editor.html
├── scripts/                # Automation
│   ├── sync-tokens.sh
│   └── validate-theme.sh
├── docs/                   # Documentation
└── .mcp/                   # MCP configuration
```

---

## Resources

### Documentation
- [Shopify Dawn](https://shopify.dev/themes/tools/dawn)
- [Liquid Reference](https://shopify.dev/docs/api/liquid)
- [Theme Settings Types](docs/shopify-settings-reference.md)
- [CLI Commands](docs/shopify-cli-reference.md)

### Free Design Tools
- [Realtime Colors](https://www.realtimecolors.com) - Color palette generator
- [Coolors](https://coolors.co) - Color scheme generator
- [Type Scale](https://typescale.com) - Typography scale calculator
- [Open Props](https://open-props.style) - CSS custom properties

### When Ready for Figma
- [Figma MCP](https://github.com/anthropics/figma-mcp-server)
- Get token at figma.com/settings
