# Shopify CLI Reference & Automation Guide

Complete reference for Shopify CLI commands, flags, and automation capabilities.

---

## Table of Contents

1. [Theme Commands Overview](#theme-commands-overview)
2. [Development Commands](#development-commands)
3. [Deployment Commands](#deployment-commands)
4. [Validation & Profiling](#validation--profiling)
5. [Utility Commands](#utility-commands)
6. [Automation Flags](#automation-flags)
7. [CI/CD Integration](#cicd-integration)
8. [Webhooks & Events](#webhooks--events)
9. [APIs Available](#apis-available)
10. [Automation Recipes](#automation-recipes)

---

## Theme Commands Overview

| Command | Purpose |
|---------|---------|
| `theme dev` | Local development with hot reload |
| `theme push` | Upload theme to Shopify |
| `theme pull` | Download theme from Shopify |
| `theme check` | Validate theme code (linting) |
| `theme share` | Create shareable preview link |
| `theme publish` | Make theme live |
| `theme console` | Interactive Liquid REPL |
| `theme profile` | Performance profiling |
| `theme list` | List all themes in store |
| `theme info` | Display theme environment info |
| `theme init` | Clone theme from Git repo |
| `theme package` | Create ZIP for upload |
| `theme delete` | Remove theme from store |
| `theme rename` | Rename a theme |
| `theme duplicate` | Copy a theme |
| `theme open` | Get preview/editor URLs |
| `theme metafields pull` | Download metafield definitions |
| `theme language-server` | Start LSP for IDE integration |

---

## Development Commands

### `shopify theme dev`

Uploads theme and starts local development server with hot reload.

```bash
shopify theme dev [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-t, --theme=<ID>` | Theme ID or name to use |
| `-s, --store=<URL>` | Store URL (e.g., `mystore.myshopify.com`) |
| `-e, --environment=<env>` | Environment to apply |
| `-o, --only=<pattern>` | Hot reload only matching files |
| `-x, --ignore=<pattern>` | Skip hot reloading matching files |
| `-n, --nodelete` | Don't delete remote files when deleted locally |
| `--open` | Auto-open browser |
| `--host=<IP>` | Network interface (default: 127.0.0.1) |
| `--port=<PORT>` | Local port (default: 9292) |
| `--live-reload=<mode>` | `hot-reload` / `full-page` / `off` |
| `--theme-editor-sync` | Sync Theme Editor changes to local files |
| `--notify=<path/url>` | File path or webhook URL for change notifications |
| `--error-overlay=<mode>` | `default` / `silent` |
| `--store-password=<pwd>` | Password for protected storefronts |
| `--password=<token>` | Theme Access app password |
| `--path=<dir>` | Theme directory path |
| `--verbose` | Verbose output |
| `--no-color` | Disable colored output |

**Examples:**

```bash
# Basic development
shopify theme dev

# Specific theme with auto-open
shopify theme dev --theme=123456789 --open

# Sync with Theme Editor changes
shopify theme dev --theme-editor-sync

# Custom port and host
shopify theme dev --host=0.0.0.0 --port=3000

# Notify webhook on changes
shopify theme dev --notify=https://example.com/webhook

# Only watch specific files
shopify theme dev --only="sections/*" --only="assets/*.css"
```

---

### `shopify theme console`

Interactive Liquid REPL for testing Liquid code with real store data.

```bash
shopify theme console [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-s, --store=<URL>` | Store URL |
| `--url=<path>` | Page context URL (default: `/`) |
| `--store-password=<pwd>` | Password for protected storefronts |
| `--password=<token>` | Theme Access app password |
| `--path=<dir>` | Theme directory |

**Examples:**

```bash
# Start REPL with homepage context
shopify theme console

# Start with product page context
shopify theme console --url=/products/my-product

# Start with collection context
shopify theme console --url=/collections/all
```

**Use Cases:**
- Test Liquid filters and tags
- Explore available objects (`product`, `collection`, `shop`)
- Debug template logic
- Prototype section code

---

## Deployment Commands

### `shopify theme push`

Upload local theme files to Shopify.

```bash
shopify theme push [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-t, --theme=<ID>` | Theme ID or name |
| `-s, --store=<URL>` | Store URL |
| `-d, --development` | Push to development theme |
| `-l, --live` | Push to live theme |
| `-u, --unpublished` | Create new unpublished theme |
| `-p, --publish` | Publish after upload |
| `-a, --allow-live` | Allow push to live theme |
| `-n, --nodelete` | Don't delete remote files missing locally |
| `-o, --only=<pattern>` | Upload only matching files |
| `-x, --ignore=<pattern>` | Skip matching files |
| `-j, --json` | Output as JSON (for CI/CD) |
| `--strict` | Require theme check to pass first |
| `--password=<token>` | Theme Access app password |
| `--path=<dir>` | Theme directory |

**Examples:**

```bash
# Push to development theme
shopify theme push --development

# Push to specific theme
shopify theme push --theme=123456789

# Create new unpublished theme
shopify theme push --unpublished

# Push and publish immediately
shopify theme push --theme=123456789 --publish

# Push only CSS files
shopify theme push --only="assets/*.css"

# CI/CD: JSON output with strict validation
shopify theme push --unpublished --json --strict

# Ignore config files
shopify theme push --ignore="config/*"
```

---

### `shopify theme pull`

Download theme files from Shopify.

```bash
shopify theme pull [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-t, --theme=<ID>` | Theme ID or name |
| `-s, --store=<URL>` | Store URL |
| `-d, --development` | Pull from development theme |
| `-l, --live` | Pull from live theme |
| `-n, --nodelete` | Don't delete local files missing remotely |
| `-o, --only=<pattern>` | Download only matching files |
| `-x, --ignore=<pattern>` | Skip matching files |
| `--password=<token>` | Theme Access app password |
| `--path=<dir>` | Destination directory |

**Examples:**

```bash
# Pull live theme
shopify theme pull --live

# Pull specific theme
shopify theme pull --theme=123456789

# Pull only sections
shopify theme pull --only="sections/*"

# Pull without deleting local files
shopify theme pull --nodelete
```

---

### `shopify theme share`

Create a shareable preview (new unpublished theme with random name).

```bash
shopify theme share [FLAGS]
```

**Use Case:** Generate preview links for stakeholders without affecting existing themes.

---

### `shopify theme publish`

Set a theme as the live theme.

```bash
shopify theme publish [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-t, --theme=<ID>` | Theme ID or name |
| `-s, --store=<URL>` | Store URL |

---

## Validation & Profiling

### `shopify theme check`

Run Theme Check linter to validate code quality.

```bash
shopify theme check [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-a, --auto-correct` | Automatically fix offenses |
| `-C, --config=<file>` | Config file (overrides `.theme-check.yml`) |
| `-o, --output=<format>` | `text` / `json` |
| `--fail-level=<level>` | `crash` / `error` / `suggestion` / `style` / `warning` / `info` |
| `--init` | Generate `.theme-check.yml` |
| `--list` | List enabled checks |
| `--print` | Output active config |
| `-v, --version` | Print Theme Check version |
| `--path=<dir>` | Theme directory |

**Examples:**

```bash
# Basic check
shopify theme check

# Auto-fix issues
shopify theme check --auto-correct

# JSON output for CI
shopify theme check --output=json

# Fail only on errors (not warnings)
shopify theme check --fail-level=error

# Generate config file
shopify theme check --init

# List all checks
shopify theme check --list

# Use specific config
shopify theme check --config=theme-check:recommended
```

**Config Values:**
- `theme-check:recommended` - Recommended checks
- `theme-check:theme-app-extension` - For theme app extensions
- `theme-check:all` - All available checks

---

### `shopify theme profile`

Profile Liquid rendering performance using Speedscope.

```bash
shopify theme profile [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-t, --theme=<ID>` | Theme ID or name |
| `-s, --store=<URL>` | Store URL |
| `--url=<path>` | Page to profile (default: `/`) |
| `-j, --json` | Output as JSON |

**Examples:**

```bash
# Profile homepage
shopify theme profile

# Profile product page
shopify theme profile --url=/products/my-product

# Profile collection page with JSON output
shopify theme profile --url=/collections/all --json
```

**Use Cases:**
- Identify slow Liquid code
- Optimize render performance
- Find bottlenecks in sections

---

## Utility Commands

### `shopify theme list`

List all themes in the store.

```bash
shopify theme list [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-s, --store=<URL>` | Store URL |
| `-j, --json` | Output as JSON |

**Output includes:** Theme ID, name, role (live/unpublished/development)

---

### `shopify theme info`

Display theme environment information.

```bash
shopify theme info [FLAGS]
```

---

### `shopify theme delete`

Delete themes from store (cannot be undone).

```bash
shopify theme delete [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-t, --theme=<ID>` | Theme ID(s) to delete |
| `-s, --store=<URL>` | Store URL |
| `-f, --force` | Skip confirmation |

---

### `shopify theme rename`

Rename a theme.

```bash
shopify theme rename [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-t, --theme=<ID>` | Theme ID |
| `-n, --name=<name>` | New name |

---

### `shopify theme duplicate`

Create a copy of a theme.

```bash
shopify theme duplicate [FLAGS]
```

---

### `shopify theme package`

Package theme into ZIP file.

```bash
shopify theme package [FLAGS]
```

**Use Case:** Create ZIP for manual upload or distribution.

---

### `shopify theme open`

Get preview and editor URLs.

```bash
shopify theme open [FLAGS]
```

---

### `shopify theme init`

Clone a Git repository as starting point.

```bash
shopify theme init [NAME] [FLAGS]
```

**Flags:**

| Flag | Description |
|------|-------------|
| `-u, --clone-url=<URL>` | Git repo URL |
| `-l, --latest` | Use latest release |
| `--path=<dir>` | Destination path |

**Examples:**

```bash
# Clone Dawn theme
shopify theme init my-theme --clone-url=https://github.com/Shopify/dawn.git

# Clone latest release
shopify theme init my-theme --clone-url=https://github.com/Shopify/dawn.git --latest
```

---

### `shopify theme metafields pull`

Download metafield definitions from shop.

```bash
shopify theme metafields pull [FLAGS]
```

**Use Case:** Sync metafield schemas for local development.

---

## Automation Flags

### JSON Output (`--json` / `-j`)

Available on: `push`, `list`, `check`, `profile`

Returns machine-readable JSON for scripting and CI/CD:

```bash
# Get theme info as JSON
shopify theme push --unpublished --json

# Output example:
{
  "theme": {
    "id": 108267175958,
    "name": "MyTheme",
    "role": "unpublished",
    "shop": "mystore.myshopify.com",
    "editor_url": "https://mystore.myshopify.com/admin/themes/108267175958/editor",
    "preview_url": "https://mystore.myshopify.com/?preview_theme_id=108267175958"
  }
}
```

---

### File Filtering (`--only` / `--ignore`)

Available on: `dev`, `push`, `pull`

```bash
# Push only assets
shopify theme push --only="assets/*"

# Push everything except config
shopify theme push --ignore="config/*"

# Multiple patterns
shopify theme push --only="sections/*" --only="snippets/*"

# Wildcards (use quotes)
shopify theme push --only="*.liquid"
```

---

### Strict Mode (`--strict`)

Available on: `push`

Requires theme check to pass before pushing:

```bash
shopify theme push --strict --development
```

---

### Webhook Notifications (`--notify`)

Available on: `dev`

```bash
# Notify file on changes
shopify theme dev --notify=/path/to/file.txt

# Notify webhook URL
shopify theme dev --notify=https://example.com/webhook
```

---

## CI/CD Integration

### GitHub Actions Example

```yaml
name: Theme Deploy

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Setup Node
        uses: actions/setup-node@v4
        with:
          node-version: '20'

      - name: Install Shopify CLI
        run: npm install -g @shopify/cli @shopify/theme

      - name: Theme Check
        run: shopify theme check --path=./theme --fail-level=error

      - name: Deploy to Development
        env:
          SHOPIFY_CLI_THEME_TOKEN: ${{ secrets.SHOPIFY_THEME_TOKEN }}
          SHOPIFY_FLAG_STORE: ${{ secrets.SHOPIFY_STORE }}
        run: |
          shopify theme push --development --json --path=./theme
```

### GitLab CI Example

```yaml
deploy:
  image: node:20
  script:
    - npm install -g @shopify/cli @shopify/theme
    - shopify theme check --fail-level=error
    - shopify theme push --development --json
  only:
    - main
```

---

## Webhooks & Events

Shopify webhooks that can trigger automations:

### Theme Events
- `themes/create` - New theme created
- `themes/publish` - Theme published
- `themes/update` - Theme updated
- `themes/delete` - Theme deleted

### Product Events
- `products/create`
- `products/update`
- `products/delete`

### Order Events
- `orders/create`
- `orders/updated`
- `orders/paid`
- `orders/fulfilled`
- `orders/cancelled`

### Customer Events
- `customers/create`
- `customers/update`
- `customers/delete`

### Inventory Events
- `inventory_levels/update`
- `inventory_items/create`
- `inventory_items/update`

### Shop Events
- `shop/update`
- `app/uninstalled`

---

## APIs Available

### GraphQL Admin API (Recommended)
- Full CRUD for all resources
- Metafields and metaobjects
- Bulk operations
- Webhooks management

### REST Admin API (Legacy)
- Products, collections, orders
- Customers, inventory
- Themes (limited)

### Storefront API
- Product queries
- Collection queries
- Cart operations
- Customer accounts

---

## Automation Recipes

### 1. Auto-Deploy on Git Push

```bash
#!/bin/bash
# deploy.sh

# Run theme check
shopify theme check --fail-level=error
if [ $? -ne 0 ]; then
  echo "Theme check failed"
  exit 1
fi

# Push to development
RESULT=$(shopify theme push --development --json)
PREVIEW_URL=$(echo $RESULT | jq -r '.theme.preview_url')

echo "Deployed: $PREVIEW_URL"
```

### 2. Sync Theme from Production

```bash
#!/bin/bash
# sync-prod.sh

# Pull live theme
shopify theme pull --live --path=./theme

# Commit changes
git add theme/
git commit -m "Sync from production $(date)"
```

### 3. Create Preview for PR

```bash
#!/bin/bash
# pr-preview.sh

# Create shareable preview
RESULT=$(shopify theme push --unpublished --json)
PREVIEW_URL=$(echo $RESULT | jq -r '.theme.preview_url')
THEME_ID=$(echo $RESULT | jq -r '.theme.id')

# Comment on PR with preview link
gh pr comment $PR_NUMBER --body "Preview: $PREVIEW_URL"
```

### 4. Performance Check

```bash
#!/bin/bash
# perf-check.sh

# Profile key pages
shopify theme profile --url=/ --json > profile-home.json
shopify theme profile --url=/collections/all --json > profile-collection.json
shopify theme profile --url=/products/sample --json > profile-product.json
```

### 5. Batch Theme Operations

```bash
#!/bin/bash
# cleanup-themes.sh

# List all themes as JSON
THEMES=$(shopify theme list --json)

# Delete themes older than 30 days (example logic)
echo $THEMES | jq -r '.themes[] | select(.role == "unpublished") | .id' | while read id; do
  shopify theme delete --theme=$id --force
done
```

---

## Environment Variables

| Variable | Description |
|----------|-------------|
| `SHOPIFY_CLI_THEME_TOKEN` | Theme Access app token |
| `SHOPIFY_FLAG_STORE` | Default store URL |
| `SHOPIFY_FLAG_PATH` | Default theme path |

---

## Related Tools

- **Theme Check** - Linting and validation
- **Lighthouse CI** - Performance auditing
- **Shopify Flow** - Merchant automation (app-level)
- **Hydrogen** - Headless storefront framework
- **Oxygen** - Shopify's hosting platform

---

## Quick Reference Card

```bash
# Development
shopify theme dev                     # Start dev server
shopify theme dev --open              # Auto-open browser
shopify theme dev --theme-editor-sync # Sync editor changes

# Deployment
shopify theme push -d                 # Push to development
shopify theme push -u                 # Create unpublished
shopify theme push -p                 # Push and publish
shopify theme push --strict           # Validate first

# Validation
shopify theme check                   # Run linter
shopify theme check -a                # Auto-fix
shopify theme check --output=json     # JSON for CI

# Sync
shopify theme pull --live             # Pull live theme
shopify theme pull -o "sections/*"   # Pull only sections

# Info
shopify theme list --json             # List all themes
shopify theme info                    # Environment info

# Testing
shopify theme console                 # Liquid REPL
shopify theme profile                 # Performance profile
```
