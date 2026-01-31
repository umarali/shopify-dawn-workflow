# Shopify Theme Settings Reference

Complete reference for all Shopify theme setting types available in section schemas.

---

## Setting Types Overview

| Category | Types |
|----------|-------|
| **Basic Input** | checkbox, number, radio, range, select, text, textarea |
| **Rich Content** | richtext, inline_richtext, html, liquid |
| **Media** | image_picker, video, video_url |
| **Resources** | product, product_list, collection, collection_list, article, article_list, blog, page, link_list |
| **Styling** | color, color_background, color_scheme, color_scheme_group, font_picker, text_alignment |
| **Custom Data** | metaobject, metaobject_list, url |

---

## Basic Input Settings

### checkbox

Boolean toggle.

```json
{
  "type": "checkbox",
  "id": "show_title",
  "label": "Show title",
  "default": true,
  "info": "Display the section title"
}
```

**Returns:** `true` or `false`

---

### number

Numeric input field.

```json
{
  "type": "number",
  "id": "items_per_row",
  "label": "Items per row",
  "default": 4,
  "placeholder": "Enter a number",
  "info": "Number of items to display"
}
```

**Returns:** Number or `nil`

---

### radio

Radio button group.

```json
{
  "type": "radio",
  "id": "layout",
  "label": "Layout",
  "options": [
    { "value": "grid", "label": "Grid" },
    { "value": "list", "label": "List" },
    { "value": "carousel", "label": "Carousel" }
  ],
  "default": "grid"
}
```

**Returns:** String (selected value)

---

### range

Slider input with min/max.

```json
{
  "type": "range",
  "id": "padding_top",
  "label": "Top padding",
  "min": 0,
  "max": 100,
  "step": 4,
  "unit": "px",
  "default": 40,
  "info": "Spacing above section"
}
```

**Returns:** Number

**Required:** `min`, `max`, `default`

---

### select

Dropdown selector.

```json
{
  "type": "select",
  "id": "heading_size",
  "label": "Heading size",
  "options": [
    { "value": "h1", "label": "Extra Large" },
    { "value": "h2", "label": "Large" },
    { "value": "h3", "label": "Medium" },
    { "value": "h4", "label": "Small" }
  ],
  "default": "h2",
  "group": "Typography"
}
```

**Returns:** String (selected value)

**Note:** Can include `group` for organizing options.

---

### text

Single-line text input.

```json
{
  "type": "text",
  "id": "heading",
  "label": "Heading",
  "default": "Welcome to our store",
  "placeholder": "Enter heading text",
  "info": "Main section heading"
}
```

**Returns:** String or empty object `{}`

---

### textarea

Multi-line text input.

```json
{
  "type": "textarea",
  "id": "description",
  "label": "Description",
  "default": "Describe your section here",
  "placeholder": "Enter description",
  "info": "Section description text"
}
```

**Returns:** String or empty object `{}`

---

## Rich Content Settings

### richtext

Rich text editor with formatting.

```json
{
  "type": "richtext",
  "id": "content",
  "label": "Content",
  "default": "<p>Add your content here</p>",
  "info": "Supports bold, italic, links, and lists"
}
```

**Returns:** String (HTML) or empty object

**Supports:** Bold, italic, underline, links, paragraphs, unordered lists

**Note:** Default must use `<p>` or `<ul>` as top-level tags.

---

### inline_richtext

Inline rich text (no line breaks).

```json
{
  "type": "inline_richtext",
  "id": "highlight",
  "label": "Highlight text",
  "default": "Featured <strong>product</strong>"
}
```

**Returns:** String (inline HTML)

**Supports:** Bold, italic, links only (no paragraphs/lists)

---

### html

Raw HTML input.

```json
{
  "type": "html",
  "id": "embed_code",
  "label": "Embed code",
  "placeholder": "Paste embed code here",
  "info": "Custom HTML embed"
}
```

**Returns:** String (sanitized HTML)

**Note:** Automatically removes `<html>`, `<head>`, `<body>` tags.

---

### liquid

Custom Liquid code input.

```json
{
  "type": "liquid",
  "id": "custom_liquid",
  "label": "Custom Liquid",
  "default": "{{ shop.name }}",
  "info": "Max 50KB. Cannot access layout, section, or schema objects."
}
```

**Returns:** String (Liquid code)

**Restrictions:**
- Max 50KB content
- No access to `layout`, `section`, `schema`, `settings` objects

---

## Media Settings

### image_picker

Image upload/selector.

```json
{
  "type": "image_picker",
  "id": "background_image",
  "label": "Background image",
  "info": "Recommended: 1920x1080px"
}
```

**Returns:** Image object or `nil`

**Image Object Properties:**
```liquid
{{ section.settings.background_image.src }}
{{ section.settings.background_image.width }}
{{ section.settings.background_image.height }}
{{ section.settings.background_image.alt }}
{{ section.settings.background_image | image_url: width: 800 }}
```

**Supports:** Focal points for responsive cropping.

---

### video

Shopify-hosted video selector.

```json
{
  "type": "video",
  "id": "hero_video",
  "label": "Hero video",
  "info": "Upload via Files > Videos"
}
```

**Returns:** Video object or `nil`

**Supports:** Shopify-hosted videos and file_reference metafields.

---

### video_url

YouTube/Vimeo URL input.

```json
{
  "type": "video_url",
  "id": "video_url",
  "label": "Video URL",
  "accept": ["youtube", "vimeo"],
  "placeholder": "https://youtube.com/watch?v=...",
  "info": "YouTube or Vimeo URL"
}
```

**Returns:** String with `id` and `type` properties

**Usage:**
```liquid
{% if section.settings.video_url.type == 'youtube' %}
  <iframe src="https://youtube.com/embed/{{ section.settings.video_url.id }}"></iframe>
{% endif %}
```

---

## Resource Settings

### product

Product picker.

```json
{
  "type": "product",
  "id": "featured_product",
  "label": "Featured product",
  "info": "Select a product to feature"
}
```

**Returns:** Product object or blank

---

### product_list

Multiple product picker.

```json
{
  "type": "product_list",
  "id": "featured_products",
  "label": "Featured products",
  "limit": 8,
  "info": "Select up to 8 products"
}
```

**Returns:** Array of product objects

**Max Limit:** 50

---

### collection

Collection picker.

```json
{
  "type": "collection",
  "id": "collection",
  "label": "Collection",
  "info": "Select a collection"
}
```

**Returns:** Collection object or blank

---

### collection_list

Multiple collection picker.

```json
{
  "type": "collection_list",
  "id": "collections",
  "label": "Collections",
  "limit": 6,
  "info": "Select collections to display"
}
```

**Returns:** Array of collection objects

**Max Limit:** 50

---

### article

Blog article picker.

```json
{
  "type": "article",
  "id": "featured_article",
  "label": "Featured article",
  "info": "Select a blog post"
}
```

**Returns:** Article object or blank

**Note:** Not updated when switching presets.

---

### article_list

Multiple article picker.

```json
{
  "type": "article_list",
  "id": "articles",
  "label": "Articles",
  "limit": 4
}
```

**Returns:** Array of article objects

---

### blog

Blog picker.

```json
{
  "type": "blog",
  "id": "blog",
  "label": "Blog",
  "info": "Select a blog"
}
```

**Returns:** Blog object or blank

---

### page

Page picker.

```json
{
  "type": "page",
  "id": "page",
  "label": "Page",
  "info": "Select a page"
}
```

**Returns:** Page object or blank

---

### link_list

Navigation menu picker.

```json
{
  "type": "link_list",
  "id": "menu",
  "label": "Menu",
  "default": "main-menu",
  "info": "Select a menu"
}
```

**Returns:** Linklist object or blank

**Default Options:** `"main-menu"`, `"footer"`

---

## Styling Settings

### color

Color picker.

```json
{
  "type": "color",
  "id": "text_color",
  "label": "Text color",
  "default": "#121212",
  "info": "Main text color"
}
```

**Returns:** Color object or blank

**Usage:**
```liquid
color: {{ section.settings.text_color }};
```

---

### color_background

Color/gradient picker for backgrounds.

```json
{
  "type": "color_background",
  "id": "background",
  "label": "Background",
  "default": "#ffffff",
  "info": "Section background color or gradient"
}
```

**Returns:** String (color or gradient CSS)

---

### color_scheme

Color scheme selector (from theme schemes).

```json
{
  "type": "color_scheme",
  "id": "color_scheme",
  "label": "Color scheme",
  "default": "scheme-1",
  "info": "Select a color scheme"
}
```

**Returns:** color_scheme object

**Note:** Color schemes are defined in `settings_schema.json`.

---

### color_scheme_group

Define color scheme palette (settings_schema.json only).

```json
{
  "type": "color_scheme_group",
  "id": "color_schemes",
  "definition": [
    {
      "type": "color",
      "id": "background",
      "label": "Background"
    },
    {
      "type": "color",
      "id": "text",
      "label": "Text"
    }
  ],
  "role": {
    "background": { "solid": "background" },
    "text": "text"
  }
}
```

**Note:** Only available in `settings_schema.json`.

---

### font_picker

Font selector.

```json
{
  "type": "font_picker",
  "id": "heading_font",
  "label": "Heading font",
  "default": "assistant_n4",
  "info": "Font for headings"
}
```

**Returns:** Font object

**Required:** `default` (font handle)

**Usage:**
```liquid
{{ settings.heading_font | font_face }}
font-family: {{ settings.heading_font.family }}, {{ settings.heading_font.fallback_families }};
```

---

### text_alignment

Text alignment selector.

```json
{
  "type": "text_alignment",
  "id": "text_align",
  "label": "Text alignment",
  "default": "center"
}
```

**Returns:** String (`"left"`, `"center"`, `"right"`)

---

## Custom Data Settings

### url

URL picker/input.

```json
{
  "type": "url",
  "id": "link",
  "label": "Link",
  "default": "/collections/all",
  "info": "Select or enter a URL"
}
```

**Returns:** String or `nil`

**Includes Picker For:** Articles, blogs, collections, pages, products

---

### metaobject

Metaobject picker.

```json
{
  "type": "metaobject",
  "id": "testimonial",
  "label": "Testimonial",
  "metaobject_type": "testimonial",
  "info": "Select a testimonial"
}
```

**Returns:** Metaobject object or blank

**Required:** `metaobject_type`

---

### metaobject_list

Multiple metaobject picker.

```json
{
  "type": "metaobject_list",
  "id": "testimonials",
  "label": "Testimonials",
  "metaobject_type": "testimonial",
  "limit": 10
}
```

**Returns:** Array of metaobject objects

**Max Limit:** 50

---

## Sidebar Settings (Non-Input)

### header

Section header in settings panel.

```json
{
  "type": "header",
  "content": "Layout Settings"
}
```

---

### paragraph

Informational text in settings panel.

```json
{
  "type": "paragraph",
  "content": "Configure the section layout below."
}
```

---

## Common Properties

All settings support these properties:

| Property | Required | Description |
|----------|----------|-------------|
| `type` | Yes | Setting type |
| `id` | Yes | Unique identifier |
| `label` | Yes | Display label |
| `default` | Varies | Default value |
| `info` | No | Help text |
| `placeholder` | Some | Placeholder text |

---

## Complete Schema Example

```json
{% schema %}
{
  "name": "Featured Section",
  "tag": "section",
  "class": "section",
  "disabled_on": {
    "groups": ["header", "footer"]
  },
  "settings": [
    {
      "type": "header",
      "content": "Content"
    },
    {
      "type": "text",
      "id": "heading",
      "label": "Heading",
      "default": "Featured Products"
    },
    {
      "type": "richtext",
      "id": "description",
      "label": "Description"
    },
    {
      "type": "header",
      "content": "Products"
    },
    {
      "type": "collection",
      "id": "collection",
      "label": "Collection"
    },
    {
      "type": "range",
      "id": "products_to_show",
      "label": "Products to show",
      "min": 2,
      "max": 12,
      "step": 1,
      "default": 4
    },
    {
      "type": "header",
      "content": "Layout"
    },
    {
      "type": "select",
      "id": "columns",
      "label": "Columns",
      "options": [
        { "value": "2", "label": "2" },
        { "value": "3", "label": "3" },
        { "value": "4", "label": "4" }
      ],
      "default": "4"
    },
    {
      "type": "color_scheme",
      "id": "color_scheme",
      "label": "Color scheme",
      "default": "scheme-1"
    },
    {
      "type": "header",
      "content": "Spacing"
    },
    {
      "type": "range",
      "id": "padding_top",
      "label": "Top padding",
      "min": 0,
      "max": 100,
      "step": 4,
      "unit": "px",
      "default": 40
    },
    {
      "type": "range",
      "id": "padding_bottom",
      "label": "Bottom padding",
      "min": 0,
      "max": 100,
      "step": 4,
      "unit": "px",
      "default": 40
    }
  ],
  "blocks": [
    {
      "type": "product_card",
      "name": "Product Card",
      "settings": [
        {
          "type": "product",
          "id": "product",
          "label": "Product"
        },
        {
          "type": "checkbox",
          "id": "show_price",
          "label": "Show price",
          "default": true
        }
      ]
    }
  ],
  "presets": [
    {
      "name": "Featured Section",
      "blocks": []
    }
  ]
}
{% endschema %}
```

---

## Automation Uses

These settings enable:

1. **AI Section Generation** - Generate schemas programmatically
2. **Design Token Mapping** - Map Figma styles to color/font settings
3. **Content Migration** - Transform content to match setting types
4. **Theme Customization API** - Programmatically update settings via API
5. **Preset Generation** - Create section presets with default values
