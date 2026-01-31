# Safety Checklist for Shopify Theme Development

Use this checklist before deploying changes to prevent breaking your store.

---

## Pre-Development Checklist

- [ ] Pulled latest changes from main branch
- [ ] Created feature branch for changes
- [ ] Local dev server running (`shopify theme dev`)
- [ ] Figma design reference available

---

## Section Creation Checklist

### Schema Validation
- [ ] Schema JSON is valid (no trailing commas, proper quotes)
- [ ] All setting types are valid Shopify types
- [ ] Setting IDs are unique within section
- [ ] Default values provided for required settings
- [ ] Presets array included (for customizer visibility)

### Liquid Syntax
- [ ] All `{% if %}` have matching `{% endif %}`
- [ ] All `{% for %}` have matching `{% endfor %}`
- [ ] All `{% case %}` have matching `{% endcase %}`
- [ ] No unclosed HTML tags
- [ ] Block attributes: `{{ block.shopify_attributes }}`

### Accessibility
- [ ] Images have `alt` attributes
- [ ] Interactive elements have `aria-` labels
- [ ] Heading hierarchy is logical (h1 → h2 → h3)
- [ ] Color contrast meets WCAG standards
- [ ] Focus states visible for keyboard navigation

### Performance
- [ ] Images use `loading="lazy"` (below fold)
- [ ] Responsive images with `srcset`
- [ ] No inline styles (use CSS variables)
- [ ] JavaScript is minimal and deferred

---

## Pre-Commit Checklist

- [ ] Run `./scripts/validate-theme.sh` - passes
- [ ] Test in customizer - settings work
- [ ] Test on mobile viewport
- [ ] Test with sample/placeholder content
- [ ] No console errors in browser
- [ ] Review git diff - no unintended changes

---

## Pre-Push Checklist

- [ ] Commit messages are descriptive
- [ ] No sensitive data (API keys, passwords)
- [ ] No large binary files (use Shopify CDN)
- [ ] Feature branch up-to-date with main

---

## Pre-Deployment Checklist

### Development Theme
- [ ] Pushed to development theme first
- [ ] Generated preview link (`shopify theme share`)
- [ ] Tested all modified sections
- [ ] Checked on multiple devices/browsers
- [ ] Verified customizer settings persist

### Live Deployment
- [ ] Stakeholder approved preview
- [ ] Backup of current live theme exists
- [ ] Deployment during low-traffic period
- [ ] Post-deployment verification plan ready

---

## Emergency Rollback

If something breaks on live:

```bash
# Option 1: Revert to previous theme version
# Go to Shopify Admin → Themes → Actions → Duplicate (for backup)
# Then restore from GitHub

# Option 2: Git revert
git revert HEAD
git push origin main

# Option 3: Pull known-good version
git checkout <commit-hash> -- theme/
shopify theme push --live
```

---

## Common Mistakes to Avoid

### ❌ DON'T
- Push directly to main without testing
- Modify theme.liquid without backup
- Delete schema settings that might be in use
- Use `shopify theme push --live` without preview
- Commit large media files to git
- Remove accessibility attributes
- Use inline styles instead of CSS variables

### ✅ DO
- Test locally before pushing
- Use feature branches
- Preserve existing schema structure
- Preview on development theme first
- Use Shopify CDN for media
- Include alt text and aria labels
- Use CSS custom properties

---

## Section Schema Safety

When modifying existing sections:

```liquid
{% schema %}
{
  "name": "Section Name",
  "settings": [
    // ⚠️ NEVER remove existing settings
    // ⚠️ NEVER change setting IDs
    // ✅ ADD new settings at the end
    // ✅ Can change labels and defaults
  ]
}
{% endschema %}
```

### Safe Changes
- Adding new settings
- Changing setting labels
- Changing default values
- Adding new blocks

### Dangerous Changes
- Removing settings (breaks saved content)
- Renaming setting IDs (breaks saved content)
- Changing setting types (may break content)
- Removing blocks (loses saved block content)

---

## Quick Validation Commands

```bash
# Full validation
./scripts/validate-theme.sh

# Shopify's official linter
cd theme && shopify theme check

# Check single file syntax
shopify theme check --path sections/my-section.liquid

# Preview specific theme
shopify theme dev --theme-id=XXXXX
```

---

## Incident Response

### If customizer breaks:
1. Check browser console for errors
2. Validate schema JSON
3. Look for recent changes to section
4. Revert to last working commit

### If section doesn't render:
1. Check for Liquid syntax errors
2. Verify section is in template
3. Check if settings have valid values
4. Look at server logs in terminal

### If styles are wrong:
1. Hard refresh browser (Cmd+Shift+R)
2. Check CSS file is included
3. Verify CSS variable names
4. Check for specificity conflicts
