# Shopify Dawn Theme Development - Claude Code Guidelines

## Project Overview
This is a Shopify Dawn theme development workflow using Figma MCP for design extraction, Claude Code for AI-assisted development, and GitHub for version control.

## Directory Structure
```
shopify-dawn-workflow/
├── theme/              # Dawn theme files (sections, snippets, assets, etc.)
├── design-tokens/      # Extracted Figma design tokens (JSON)
├── docs/               # Workflow documentation and playbooks
├── scripts/            # Automation helpers
└── .mcp/               # MCP server configuration
```

---

## CRITICAL SAFETY RULES FOR SHOPIFY LIQUID

### NEVER DO:
- Delete or modify `{% schema %}` blocks without explicit user request
- Remove section settings that exist in the current theme
- Modify `theme.liquid` layout structure without explicit approval
- Change `settings_schema.json` without creating a backup first
- Use inline styles instead of CSS variables
- Remove accessibility attributes (`aria-*`, `role`, `tabindex`)
- Batch find-replace across multiple theme files
- Generate code that breaks Shopify's Liquid syntax

### ALWAYS DO:
- Preserve existing schema structure when adding new settings
- Use Shopify's official setting types: `color`, `image_picker`, `richtext`, `text`, `textarea`, `number`, `range`, `checkbox`, `select`, `radio`, `url`, `video_url`, `html`, `article`, `blog`, `collection`, `collection_list`, `product`, `product_list`, `page`, `link_list`, `font_picker`
- Maintain mobile-first responsive patterns
- Keep section IDs unique and descriptive
- Test customizer compatibility after changes
- Include `{{ block.shopify_attributes }}` on block elements
- Use semantic HTML elements (`<section>`, `<article>`, `<nav>`, etc.)
- Preserve all existing translations in locale files

---

## Shopify Section Structure Pattern

When creating new sections, follow this template:

```liquid
{% comment %}
  Section: [name]
  Design: [Figma frame link if available]
  Created: [date]
{% endcomment %}

<section
  id="section-{{ section.id }}"
  class="section-[name]"
  style="
    --section-padding-top: {{ section.settings.padding_top }}px;
    --section-padding-bottom: {{ section.settings.padding_bottom }}px;
  "
>
  <div class="page-width">
    {%- for block in section.blocks -%}
      {%- case block.type -%}
        {%- when 'block_type' -%}
          <div {{ block.shopify_attributes }}>
            <!-- Block content -->
          </div>
      {%- endcase -%}
    {%- endfor -%}
  </div>
</section>

{% schema %}
{
  "name": "Section Name",
  "tag": "section",
  "class": "section",
  "settings": [],
  "blocks": [],
  "presets": [
    {
      "name": "Section Name"
    }
  ]
}
{% endschema %}
```

---

## Design Token Workflow

### Extracting from Figma (via MCP)
1. Use `get_styles` to fetch color/typography definitions
2. Map to `design-tokens/*.json` files
3. Generate CSS variables in `theme/assets/theme-tokens.css`

### CSS Variable Naming Convention
```css
:root {
  /* Colors */
  --color-primary: #value;
  --color-secondary: #value;
  --color-background: #value;
  --color-text: #value;

  /* Typography */
  --font-heading: 'Font Name', sans-serif;
  --font-body: 'Font Name', sans-serif;
  --font-size-base: 16px;

  /* Spacing */
  --spacing-xs: 4px;
  --spacing-sm: 8px;
  --spacing-md: 16px;
  --spacing-lg: 24px;
  --spacing-xl: 48px;
}
```

---

## Git Workflow

### Branch Strategy
- `main` - Protected, auto-deploys to development theme
- `feature/*` - New features and sections
- `fix/*` - Bug fixes
- `experiment/*` - Testing new approaches

### Commit Message Format
```
type(scope): description

[optional body]
```

Types: `feat`, `fix`, `style`, `refactor`, `docs`, `chore`

Example: `feat(sections): add hero banner with video support`

---

## Shopify CLI Commands Reference

```bash
# Start local development server
shopify theme dev

# Pull theme from store
shopify theme pull

# Push to development theme
shopify theme push --development

# Generate preview link
shopify theme share

# Run theme linter
shopify theme check
```

---

## File Modification Checklist

Before modifying any theme file:
1. [ ] Read the current file content first
2. [ ] Understand the existing schema structure
3. [ ] Identify any settings being used in templates
4. [ ] Check for related snippets or dependencies
5. [ ] Verify changes don't break customizer

After modifications:
1. [ ] Schema JSON is valid
2. [ ] All Liquid tags are properly closed
3. [ ] Accessibility attributes preserved
4. [ ] No hardcoded text (use translations or settings)
5. [ ] Mobile responsive patterns maintained

---

## MCP Integration

The `.mcp/config.json` file configures Figma MCP server access. Use MCP tools to:
- `get_file` - Retrieve Figma file structure
- `get_file_nodes` - Get specific frames/components
- `get_styles` - Extract design tokens
- `get_components` - Access component library
- `download_images` - Export assets

---

## Common Patterns

### Responsive Image with Lazy Loading
```liquid
{%- if section.settings.image != blank -%}
  <img
    src="{{ section.settings.image | image_url: width: 1500 }}"
    srcset="
      {{ section.settings.image | image_url: width: 375 }} 375w,
      {{ section.settings.image | image_url: width: 750 }} 750w,
      {{ section.settings.image | image_url: width: 1100 }} 1100w,
      {{ section.settings.image | image_url: width: 1500 }} 1500w
    "
    sizes="100vw"
    alt="{{ section.settings.image.alt | escape }}"
    loading="lazy"
    width="{{ section.settings.image.width }}"
    height="{{ section.settings.image.height }}"
  >
{%- endif -%}
```

### Color Setting with CSS Variable
```liquid
{% style %}
  #section-{{ section.id }} {
    --section-background: {{ section.settings.background_color }};
    --section-text: {{ section.settings.text_color }};
  }
{% endstyle %}
```

### Conditional Block Rendering
```liquid
{%- for block in section.blocks -%}
  {%- case block.type -%}
    {%- when 'heading' -%}
      <{{ block.settings.heading_tag }} {{ block.shopify_attributes }}>
        {{ block.settings.heading }}
      </{{ block.settings.heading_tag }}>
    {%- when 'button' -%}
      <a href="{{ block.settings.link }}" class="button" {{ block.shopify_attributes }}>
        {{ block.settings.label }}
      </a>
  {%- endcase -%}
{%- endfor -%}
```
