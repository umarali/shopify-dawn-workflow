# Shopify Dawn Workflow

A zero-cost, production-ready workflow for Shopify Dawn theme development using:

- **Figma MCP** - Extract design tokens from Figma designs
- **Claude Code** - AI-assisted Liquid/CSS development
- **GitHub** - Version control with automated checks
- **Shopify CLI** - Local development and deployment

## Quick Start

### 1. Prerequisites

- [Shopify CLI](https://shopify.dev/docs/themes/tools/cli) installed
- [Node.js](https://nodejs.org/) v18+
- Figma account (free tier works)
- Shopify store (development or production)

### 2. Setup

```bash
cd shopify-dawn-workflow

# Configure Figma token (get from figma.com/settings)
export FIGMA_ACCESS_TOKEN="your-token-here"

# Initialize Dawn theme
cd theme
shopify theme init

# Login to your store
shopify auth login --store your-store.myshopify.com

# Start local development
shopify theme dev
```

### 3. Connect to GitHub

```bash
cd ..  # back to shopify-dawn-workflow

# Add your GitHub remote
git remote add origin git@github.com:YOUR_USERNAME/shopify-dawn-workflow.git

# Push initial commit
git add .
git commit -m "Initial setup: Shopify Dawn workflow"
git push -u origin main
```

## Project Structure

```
shopify-dawn-workflow/
├── CLAUDE.md               # AI safety rules and patterns
├── README.md               # This file
├── .gitignore              # Git ignore patterns
├── .mcp/                   # Figma MCP configuration
│   ├── config.json
│   └── README.md
├── theme/                  # Shopify Dawn theme
│   ├── sections/           # Theme sections
│   ├── snippets/           # Reusable snippets
│   ├── assets/             # CSS, JS, images
│   ├── templates/          # Page templates
│   ├── config/             # Theme settings
│   ├── layout/             # Main layouts
│   └── locales/            # Translations
├── design-tokens/          # Extracted from Figma
│   ├── colors.json
│   ├── typography.json
│   └── spacing.json
├── docs/                   # Team documentation
│   ├── workflow-guide.md   # Complete workflow guide
│   ├── safety-checklist.md # Pre-deployment checklist
│   └── section-patterns.md # Liquid section templates
├── scripts/                # Automation
│   ├── sync-tokens.sh      # Generate CSS from tokens
│   └── validate-theme.sh   # Pre-commit validation
└── .github/workflows/
    └── theme-check.yml     # CI validation
```

## Workflow Overview

```
Figma Design → Figma MCP → Design Tokens → CSS Variables
                              ↓
Claude Code → Liquid Sections → Local Preview
                              ↓
Git Commit → GitHub → Shopify (auto-sync)
                              ↓
Development Theme → Preview → Production
```

## Common Tasks

### Extract Design Tokens from Figma

Ask Claude:
```
"Extract colors from my Figma file: https://figma.com/file/XXX
and update design-tokens/colors.json"
```

Then run:
```bash
./scripts/sync-tokens.sh
```

### Create a New Section

Ask Claude:
```
"Create a product grid section with configurable columns (2-4),
collection picker, and show/hide price toggle"
```

### Deploy Changes

```bash
# Validate first
./scripts/validate-theme.sh

# Push to development theme
shopify theme push --development

# Generate preview link
shopify theme share

# After approval, push to live
shopify theme push --live
```

## Documentation

- [Workflow Guide](docs/workflow-guide.md) - Complete workflow documentation
- [Safety Checklist](docs/safety-checklist.md) - Pre-deployment checklist
- [Section Patterns](docs/section-patterns.md) - Reusable Liquid patterns
- [Design Tokens](design-tokens/README.md) - Token management guide
- [MCP Setup](.mcp/README.md) - Figma MCP configuration

## Cost

| Component | Cost |
|-----------|------|
| Figma MCP | Free (open source) |
| Figma API | Free tier |
| GitHub | Free |
| Shopify CLI | Free |
| Claude Code | Free tier available |

**Total: $0**

## Safety Features

- **CLAUDE.md** - AI guardrails to protect theme architecture
- **validate-theme.sh** - Pre-commit validation script
- **GitHub Actions** - Automated theme checks on push
- **Branch protection** - Preview before production
- **Safety checklists** - Step-by-step deployment guides

## Next Steps

1. Initialize Dawn theme: `cd theme && shopify theme init`
2. Set up Figma token: See [.mcp/README.md](.mcp/README.md)
3. Connect to GitHub repository
4. Read [docs/workflow-guide.md](docs/workflow-guide.md)
5. Start building sections with Claude Code
