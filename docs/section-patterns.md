# Shopify Section Patterns

Reusable patterns for building Dawn theme sections.

---

## Basic Section Template

```liquid
{% comment %}
  Section: Section Name
  Description: Brief description of the section
  Design: [Figma frame URL]
{% endcomment %}

<section
  id="section-{{ section.id }}"
  class="section-name"
  style="
    --section-padding-top: {{ section.settings.padding_top }}px;
    --section-padding-bottom: {{ section.settings.padding_bottom }}px;
  "
>
  <div class="page-width">
    <!-- Section content here -->
  </div>
</section>

{% schema %}
{
  "name": "Section Name",
  "tag": "section",
  "class": "section",
  "settings": [
    {
      "type": "range",
      "id": "padding_top",
      "min": 0,
      "max": 100,
      "step": 4,
      "unit": "px",
      "label": "Top padding",
      "default": 40
    },
    {
      "type": "range",
      "id": "padding_bottom",
      "min": 0,
      "max": 100,
      "step": 4,
      "unit": "px",
      "label": "Bottom padding",
      "default": 40
    }
  ],
  "presets": [
    {
      "name": "Section Name"
    }
  ]
}
{% endschema %}
```

---

## Hero Banner with Background Image

```liquid
<section
  id="section-{{ section.id }}"
  class="hero-banner"
  style="
    --hero-height: {{ section.settings.height }}vh;
    --hero-overlay: {{ section.settings.overlay_opacity }};
  "
>
  {%- if section.settings.image != blank -%}
    <div class="hero-banner__media">
      <img
        src="{{ section.settings.image | image_url: width: 1920 }}"
        srcset="
          {{ section.settings.image | image_url: width: 375 }} 375w,
          {{ section.settings.image | image_url: width: 750 }} 750w,
          {{ section.settings.image | image_url: width: 1100 }} 1100w,
          {{ section.settings.image | image_url: width: 1500 }} 1500w,
          {{ section.settings.image | image_url: width: 1920 }} 1920w
        "
        sizes="100vw"
        alt="{{ section.settings.image.alt | escape }}"
        loading="eager"
        fetchpriority="high"
        width="{{ section.settings.image.width }}"
        height="{{ section.settings.image.height }}"
      >
    </div>
  {%- endif -%}

  <div class="hero-banner__content page-width">
    {%- for block in section.blocks -%}
      {%- case block.type -%}
        {%- when 'heading' -%}
          <h1 class="hero-banner__heading" {{ block.shopify_attributes }}>
            {{ block.settings.heading }}
          </h1>

        {%- when 'subheading' -%}
          <p class="hero-banner__subheading" {{ block.shopify_attributes }}>
            {{ block.settings.subheading }}
          </p>

        {%- when 'button' -%}
          {%- if block.settings.link != blank -%}
            <a
              href="{{ block.settings.link }}"
              class="button button--{{ block.settings.style }}"
              {{ block.shopify_attributes }}
            >
              {{ block.settings.label }}
            </a>
          {%- endif -%}
      {%- endcase -%}
    {%- endfor -%}
  </div>
</section>

{% schema %}
{
  "name": "Hero Banner",
  "tag": "section",
  "class": "section",
  "settings": [
    {
      "type": "image_picker",
      "id": "image",
      "label": "Background image"
    },
    {
      "type": "range",
      "id": "height",
      "min": 50,
      "max": 100,
      "step": 5,
      "unit": "vh",
      "label": "Section height",
      "default": 80
    },
    {
      "type": "range",
      "id": "overlay_opacity",
      "min": 0,
      "max": 1,
      "step": 0.1,
      "label": "Overlay opacity",
      "default": 0.3
    }
  ],
  "blocks": [
    {
      "type": "heading",
      "name": "Heading",
      "limit": 1,
      "settings": [
        {
          "type": "text",
          "id": "heading",
          "label": "Heading",
          "default": "Welcome to our store"
        }
      ]
    },
    {
      "type": "subheading",
      "name": "Subheading",
      "limit": 1,
      "settings": [
        {
          "type": "text",
          "id": "subheading",
          "label": "Subheading",
          "default": "Discover our latest collection"
        }
      ]
    },
    {
      "type": "button",
      "name": "Button",
      "limit": 2,
      "settings": [
        {
          "type": "text",
          "id": "label",
          "label": "Button label",
          "default": "Shop now"
        },
        {
          "type": "url",
          "id": "link",
          "label": "Button link"
        },
        {
          "type": "select",
          "id": "style",
          "label": "Button style",
          "options": [
            { "value": "primary", "label": "Primary" },
            { "value": "secondary", "label": "Secondary" },
            { "value": "outline", "label": "Outline" }
          ],
          "default": "primary"
        }
      ]
    }
  ],
  "presets": [
    {
      "name": "Hero Banner",
      "blocks": [
        { "type": "heading" },
        { "type": "subheading" },
        { "type": "button" }
      ]
    }
  ]
}
{% endschema %}
```

---

## Product Grid with Collection

```liquid
<section
  id="section-{{ section.id }}"
  class="product-grid"
  style="
    --grid-columns: {{ section.settings.columns }};
    --section-padding-top: {{ section.settings.padding_top }}px;
    --section-padding-bottom: {{ section.settings.padding_bottom }}px;
  "
>
  <div class="page-width">
    {%- if section.settings.heading != blank -%}
      <h2 class="product-grid__heading">{{ section.settings.heading }}</h2>
    {%- endif -%}

    {%- if section.settings.collection != blank -%}
      <ul class="product-grid__list" role="list">
        {%- for product in section.settings.collection.products limit: section.settings.products_to_show -%}
          <li class="product-grid__item">
            {% render 'product-card', product: product, show_price: section.settings.show_price %}
          </li>
        {%- endfor -%}
      </ul>

      {%- if section.settings.show_view_all -%}
        <div class="product-grid__view-all">
          <a href="{{ section.settings.collection.url }}" class="button button--secondary">
            View all {{ section.settings.collection.title }}
          </a>
        </div>
      {%- endif -%}
    {%- else -%}
      <p class="product-grid__empty">Select a collection to display products.</p>
    {%- endif -%}
  </div>
</section>

{% schema %}
{
  "name": "Product Grid",
  "tag": "section",
  "class": "section",
  "settings": [
    {
      "type": "text",
      "id": "heading",
      "label": "Heading",
      "default": "Featured Products"
    },
    {
      "type": "collection",
      "id": "collection",
      "label": "Collection"
    },
    {
      "type": "range",
      "id": "products_to_show",
      "min": 2,
      "max": 12,
      "step": 1,
      "label": "Products to show",
      "default": 4
    },
    {
      "type": "range",
      "id": "columns",
      "min": 2,
      "max": 4,
      "step": 1,
      "label": "Columns",
      "default": 4
    },
    {
      "type": "checkbox",
      "id": "show_price",
      "label": "Show price",
      "default": true
    },
    {
      "type": "checkbox",
      "id": "show_view_all",
      "label": "Show 'View all' button",
      "default": true
    },
    {
      "type": "range",
      "id": "padding_top",
      "min": 0,
      "max": 100,
      "step": 4,
      "unit": "px",
      "label": "Top padding",
      "default": 40
    },
    {
      "type": "range",
      "id": "padding_bottom",
      "min": 0,
      "max": 100,
      "step": 4,
      "unit": "px",
      "label": "Bottom padding",
      "default": 40
    }
  ],
  "presets": [
    {
      "name": "Product Grid"
    }
  ]
}
{% endschema %}
```

---

## Testimonials Slider

```liquid
<section
  id="section-{{ section.id }}"
  class="testimonials"
  style="
    --section-padding-top: {{ section.settings.padding_top }}px;
    --section-padding-bottom: {{ section.settings.padding_bottom }}px;
    --testimonial-bg: {{ section.settings.background_color }};
  "
>
  <div class="page-width">
    {%- if section.settings.heading != blank -%}
      <h2 class="testimonials__heading">{{ section.settings.heading }}</h2>
    {%- endif -%}

    <div class="testimonials__list">
      {%- for block in section.blocks -%}
        <div class="testimonials__item" {{ block.shopify_attributes }}>
          <blockquote class="testimonials__quote">
            {{ block.settings.quote }}
          </blockquote>

          <div class="testimonials__author">
            {%- if block.settings.author_image != blank -%}
              <img
                src="{{ block.settings.author_image | image_url: width: 80 }}"
                alt="{{ block.settings.author_name | escape }}"
                width="40"
                height="40"
                loading="lazy"
                class="testimonials__author-image"
              >
            {%- endif -%}

            <div class="testimonials__author-info">
              <cite class="testimonials__author-name">
                {{ block.settings.author_name }}
              </cite>
              {%- if block.settings.author_title != blank -%}
                <span class="testimonials__author-title">
                  {{ block.settings.author_title }}
                </span>
              {%- endif -%}
            </div>
          </div>
        </div>
      {%- endfor -%}
    </div>
  </div>
</section>

{% schema %}
{
  "name": "Testimonials",
  "tag": "section",
  "class": "section",
  "settings": [
    {
      "type": "text",
      "id": "heading",
      "label": "Heading",
      "default": "What our customers say"
    },
    {
      "type": "color",
      "id": "background_color",
      "label": "Background color",
      "default": "#f5f5f5"
    },
    {
      "type": "range",
      "id": "padding_top",
      "min": 0,
      "max": 100,
      "step": 4,
      "unit": "px",
      "label": "Top padding",
      "default": 40
    },
    {
      "type": "range",
      "id": "padding_bottom",
      "min": 0,
      "max": 100,
      "step": 4,
      "unit": "px",
      "label": "Bottom padding",
      "default": 40
    }
  ],
  "blocks": [
    {
      "type": "testimonial",
      "name": "Testimonial",
      "settings": [
        {
          "type": "richtext",
          "id": "quote",
          "label": "Quote",
          "default": "<p>This product changed my life! Highly recommended.</p>"
        },
        {
          "type": "text",
          "id": "author_name",
          "label": "Author name",
          "default": "Jane Doe"
        },
        {
          "type": "text",
          "id": "author_title",
          "label": "Author title",
          "default": "Verified Customer"
        },
        {
          "type": "image_picker",
          "id": "author_image",
          "label": "Author image"
        }
      ]
    }
  ],
  "presets": [
    {
      "name": "Testimonials",
      "blocks": [
        { "type": "testimonial" },
        { "type": "testimonial" },
        { "type": "testimonial" }
      ]
    }
  ]
}
{% endschema %}
```

---

## Setting Types Reference

| Type | Description | Example |
|------|-------------|---------|
| `text` | Single line text | Headings, labels |
| `textarea` | Multi-line text | Descriptions |
| `richtext` | Rich text editor | Body content |
| `html` | Raw HTML | Embeds |
| `number` | Numeric input | Quantities |
| `range` | Slider | Padding, columns |
| `checkbox` | True/false | Show/hide toggles |
| `select` | Dropdown | Style options |
| `radio` | Radio buttons | Layout options |
| `color` | Color picker | Backgrounds |
| `color_background` | Color/gradient | Advanced backgrounds |
| `font_picker` | Font selector | Typography |
| `image_picker` | Image upload | Heroes, logos |
| `video_url` | YouTube/Vimeo | Video embeds |
| `url` | URL input | Links |
| `collection` | Collection picker | Product grids |
| `product` | Product picker | Featured products |
| `product_list` | Multiple products | Curated lists |
| `article` | Blog article | Featured posts |
| `blog` | Blog picker | Blog feeds |
| `page` | Page picker | Links |
| `link_list` | Menu picker | Navigation |

---

## CSS Pattern for Sections

```css
/* Section base styles */
.section-name {
  padding-top: var(--section-padding-top, 40px);
  padding-bottom: var(--section-padding-bottom, 40px);
}

/* Mobile-first responsive */
.section-name__grid {
  display: grid;
  grid-template-columns: 1fr;
  gap: var(--spacing-md, 16px);
}

@media screen and (min-width: 750px) {
  .section-name__grid {
    grid-template-columns: repeat(var(--grid-columns, 2), 1fr);
  }
}

@media screen and (min-width: 990px) {
  .section-name__grid {
    grid-template-columns: repeat(var(--grid-columns, 4), 1fr);
  }
}
```
