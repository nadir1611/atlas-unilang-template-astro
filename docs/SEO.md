# SEO Guide

This template includes comprehensive SEO features to help your site rank better in search engines.

## Core SEO Features

### 1. Meta Tags
- Title and description optimization
- Canonical URLs (prevents duplicate content issues)
- Robots meta tags (control indexing)
- Viewport and charset configuration

### 2. Open Graph (OG) Tags
- Full Open Graph protocol support
- Custom images for social sharing (1200x630px recommended)
- Article-specific metadata (publish date, author, tags)
- Rich social media previews for Facebook, LinkedIn, etc.

### 3. Twitter Cards
- Large image card support
- Custom titles and descriptions
- Image alt text for accessibility

### 4. Structured Data (JSON-LD)
- Schema.org markup included
- WebSite schema
- WebPage/Article schema
- Helps search engines understand your content

### 5. Sitemap
- Automatic XML sitemap generation via `@astrojs/sitemap`
- Submitted via robots.txt
- Updates automatically on build

### 6. Web Manifest
- PWA support with manifest.json
- Better mobile experience
- App-like installation on devices

## Using the SEO Component

The `SEO.astro` component handles all meta tags and structured data:

```astro
---
import BaseLayout from '../layouts/BaseLayout.astro';

// Basic usage
---
<BaseLayout 
  title="Page Title"
  description="Page description for search engines"
>
  <!-- Your content -->
</BaseLayout>

// Advanced usage with all options
<BaseLayout 
  title="Blog Post Title"
  description="Detailed description"
  image="/custom-og-image.jpg"
  type="article"
  canonicalURL="https://example.com/blog/post"
  article={{
    publishedTime: '2025-01-01T00:00:00Z',
    modifiedTime: '2025-01-15T00:00:00Z',
    author: 'Author Name',
    tags: ['astro', 'web development']
  }}
>
  <!-- Article content -->
</BaseLayout>

// Prevent indexing (for drafts, staging, etc.)
<BaseLayout 
  title="Draft Page"
  description="Work in progress"
  noindex={true}
>
  <!-- Draft content -->
</BaseLayout>
```

## Configuration

### 1. Update Site Configuration

Edit `src/config/seo.ts`:

```typescript
export const siteConfig = {
  name: 'Your Site Name',
  description: 'Your site description',
  url: 'https://yoursite.com',
  defaultTitle: 'Your Default Title',
  social: {
    twitter: '@yourhandle',
  },
};
```

### 2. Update Astro Config

Edit `astro.config.mjs`:

```javascript
export default defineConfig({
  site: 'https://yoursite.com', // Must match seo.ts
  // ...
});
```

### 3. Update Manifest

Edit `public/manifest.json`:

```json
{
  "name": "Your Site Name",
  "short_name": "Short Name",
  "description": "Your description"
}
```

## SEO Checklist

### Before Launch

- [ ] Set correct `site` URL in `astro.config.mjs`
- [ ] Update `siteConfig` in `src/config/seo.ts`
- [ ] Create OG images (1200x630px) for pages
- [ ] Update `manifest.json` with your branding
- [ ] Create favicon files (16x16, 32x32, 192x192, 512x512)
- [ ] Add `og:image` to all important pages
- [ ] Write unique titles & descriptions (50-60 chars for title, 150-160 for description)
- [ ] Test with [Google Rich Results Test](https://search.google.com/test/rich-results)
- [ ] Submit sitemap to Google Search Console
- [ ] Verify robots.txt allows search engines

### Ongoing SEO

- [ ] Write descriptive, keyword-rich titles
- [ ] Keep descriptions under 160 characters
- [ ] Use semantic HTML (h1, h2, h3, etc.)
- [ ] Add alt text to all images
- [ ] Use internal linking between pages
- [ ] Create XML sitemap (automated with this template)
- [ ] Monitor with Google Search Console
- [ ] Check Core Web Vitals regularly
- [ ] Use HTTPS (always)
- [ ] Optimize images (WebP, lazy loading)

## Image Optimization for SEO

### Open Graph Images
- **Size**: 1200x630px
- **Format**: JPG or PNG
- **File size**: < 300KB
- **Location**: `/public/og-image.jpg`

### Favicons
- **favicon.svg**: Scalable vector (preferred)
- **favicon-16x16.png**: Browser tab
- **favicon-32x32.png**: Browser tab (retina)
- **apple-touch-icon.png**: 180x180px for iOS
- **favicon-192x192.png**: Android devices
- **favicon-512x512.png**: PWA splash screen

Use tools like [favicon.io](https://favicon.io/) or [RealFaviconGenerator](https://realfavicongenerator.net/).

## Structured Data Types

This template supports:

### Website Schema
```json
{
  "@type": "WebSite",
  "name": "Site Name",
  "url": "https://example.com"
}
```

### WebPage/Article Schema
```json
{
  "@type": "Article",
  "headline": "Article Title",
  "datePublished": "2025-01-01",
  "author": { "@type": "Person", "name": "Author" }
}
```

Add more schema types as needed for your content (Product, Organization, etc.).

## Testing Your SEO

### Tools

1. **[Google Rich Results Test](https://search.google.com/test/rich-results)** - Test structured data
2. **[Facebook Sharing Debugger](https://developers.facebook.com/tools/debug/)** - Test OG tags
3. **[Twitter Card Validator](https://cards-dev.twitter.com/validator)** - Test Twitter Cards
4. **[PageSpeed Insights](https://pagespeed.web.dev/)** - Test performance (SEO factor)
5. **[Lighthouse](https://developers.google.com/web/tools/lighthouse)** - Comprehensive audit

### Local Testing

```bash
# Build and preview
npm run build
npm run preview

# Check generated sitemap
open http://localhost:4321/sitemap-index.xml

# Test with Lighthouse in Chrome DevTools
# Open DevTools > Lighthouse > Run audit
```

## Common SEO Issues & Fixes

### Issue: Duplicate Content
**Fix**: Use canonical URLs (already handled by SEO component)

### Issue: Missing Meta Descriptions
**Fix**: Always provide description prop to BaseLayout

### Issue: Slow Page Speed
**Fix**: Optimize images, enable compression (already configured in netlify.toml)

### Issue: Mobile Usability
**Fix**: Use responsive design (Tailwind handles this)

### Issue: Missing Structured Data
**Fix**: Use the SEO component with proper props

## Performance & SEO

Remember: **Page speed is a ranking factor!**

This template includes:
- ✅ HTML compression
- ✅ CSS minification
- ✅ Image optimization
- ✅ Asset caching headers
- ✅ Static site generation

## Resources

- [Google Search Central](https://developers.google.com/search)
- [Schema.org](https://schema.org/)
- [Open Graph Protocol](https://ogp.me/)
- [Twitter Cards Documentation](https://developer.twitter.com/en/docs/twitter-for-websites/cards)
- [Web.dev SEO Guide](https://web.dev/lighthouse-seo/)

## Need Help?

- [Astro SEO Documentation](https://docs.astro.build/en/guides/integrations-guide/sitemap/)
- [MDN SEO Guide](https://developer.mozilla.org/en-US/docs/Glossary/SEO)
