# Design Tokens

Design tokens extracted from Figma via MCP, ready to be converted to CSS variables.

## Files

- `colors.json` - Brand colors, backgrounds, text colors, UI states
- `typography.json` - Font families, sizes, weights, line heights
- `spacing.json` - Consistent spacing scale

## Updating Tokens from Figma

### Using Claude Code with Figma MCP

Ask Claude to extract tokens from your Figma file:

```
"Extract the color styles from my Figma file: https://figma.com/file/XXX
and update design-tokens/colors.json"
```

### Manual Update

Edit the JSON files directly, then run:

```bash
./scripts/sync-tokens.sh
```

This generates `theme/assets/theme-tokens.css`.

## Using Tokens in Theme

### 1. Include CSS in theme.liquid

```liquid
{{ 'theme-tokens.css' | asset_url | stylesheet_tag }}
```

### 2. Use CSS Variables

```css
.my-component {
  color: var(--color-text);
  background: var(--color-background);
  font-family: var(--font-body);
  padding: var(--spacing-4);
}
```

### 3. Use in Liquid with Style Tags

```liquid
{% style %}
  .section-{{ section.id }} {
    background-color: {{ section.settings.background_color | default: 'var(--color-background)' }};
  }
{% endstyle %}
```

## Token Naming Convention

### Colors
- `primary`, `primary-dark`, `primary-light`
- `secondary`, `secondary-dark`, `secondary-light`
- `background`, `background-alt`
- `text`, `text-muted`, `text-light`
- `border`, `border-dark`
- `success`, `warning`, `error`, `info`

### Typography
- Font families: `heading`, `body`, `mono`
- Font sizes: `xs`, `sm`, `base`, `lg`, `xl`, `2xl`, etc.
- Font weights: `light`, `normal`, `medium`, `semibold`, `bold`
- Line heights: `tight`, `snug`, `normal`, `relaxed`, `loose`

### Spacing
- Numeric scale: `0`, `1`, `2`, `3`, `4`, `5`, `6`, `8`, `10`, `12`, `16`, etc.
- Values in rem for responsive scaling
