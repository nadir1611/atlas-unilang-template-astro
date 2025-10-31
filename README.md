# Astro Starter Template

A minimal, production-ready Astro starter template with Tailwind CSS.  
Built for speed, SEO, and maintainability.

## Features

- ⚡️ Astro 5+ for fast, content-focused sites
- 🎨 Tailwind CSS 4+ for modern styling
- 📝 MDX support for rich content
- 🗺️ Automatic sitemap generation
- ✨ ESLint + Prettier for code quality
- 🏗️ TypeScript support out of the box
- 🔒 Security headers (CSP, X-Frame-Options, etc.)
- 🚀 Performance optimized (asset caching, compression)
- 📦 Image optimization built-in
- 🛡️ Environment variables setup
- 🔍 **SEO ready** (meta tags, Open Graph, structured data, canonical URLs)
- 📱 PWA support with web manifest

## SEO Features

✨ **Production-ready SEO** out of the box:

- **Meta Tags** - Title, description, robots, viewport
- **Open Graph** - Rich previews for Facebook, LinkedIn
- **Twitter Cards** - Beautiful Twitter sharing
- **Structured Data** - JSON-LD Schema.org markup
- **Canonical URLs** - Prevent duplicate content
- **XML Sitemap** - Auto-generated on build
- **Web Manifest** - PWA support for better mobile SEO
- **Reusable SEO Component** - Easy to customize

📖 See detailed guide: [docs/SEO.md](./docs/SEO.md)

## Security Features

- **Content Security Policy (CSP)** - Prevents XSS attacks
- **Security Headers** - X-Frame-Options, X-Content-Type-Options, etc.
- **Asset Caching** - Optimized cache headers for static assets
- **404 Page** - Custom error handling
- **Security.txt** - RFC 9116 compliant security disclosure

## Getting Started

```bash
# Install dependencies
npm install

# Copy environment variables
cp .env.example .env

# Start dev server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Test SEO implementation
npm run test:seo
```

## Project Structure

```
/
├── docs/            # Documentation
│   └── SEO.md       # Comprehensive SEO guide
├── public/          # Static assets
│   ├── .well-known/ # Security and web standards files
│   ├── manifest.json # PWA manifest
│   └── robots.txt
├── src/
│   ├── assets/      # Images, fonts, etc.
│   ├── components/  # Reusable components
│   │   └── SEO.astro # SEO meta tags component
│   ├── config/      # Configuration files
│   │   └── seo.ts   # SEO settings
│   ├── layouts/     # Page layouts
│   │   └── BaseLayout.astro
│   ├── pages/       # File-based routing
│   │   ├── index.astro
│   │   └── 404.astro
│   └── styles/      # Global styles
├── netlify.toml     # Deploy config with security headers
└── package.json
```

## Customization

1. **Update site URL** in `astro.config.mjs` and `src/config/seo.ts`
2. **Configure environment variables** in `.env` (copy from `.env.example`)
3. **Customize SEO settings** in `src/config/seo.ts`
4. **Add OG images** (1200x630px) to `/public/`
5. **Update manifest.json** with your app details
6. **Modify meta descriptions** in `src/layouts/BaseLayout.astro`
7. **Add your content** to `src/pages/`
8. **Customize Tailwind** in `tailwind.config.js`
9. **Adjust security headers** in `netlify.toml` (or create similar config for your host)
10. **Update security.txt** with your contact information

## Environment Variables

Create a `.env` file from `.env.example`:

```bash
cp .env.example .env
```

Variables prefixed with `PUBLIC_` are exposed to client-side code.

## Deployment

### Netlify

This template includes a `netlify.toml` with optimized settings:
- Security headers
- Asset caching
- 404 handling

Just connect your repo and deploy!

### Other Platforms

For Vercel, Cloudflare Pages, or other hosts, replicate the security headers from `netlify.toml` in their respective config formats.

## Performance

- **HTML Compression** - Enabled by default
- **CSS Inlining** - Automatic for critical styles
- **Image Optimization** - Built-in Astro 5 image optimization
- **Asset Caching** - 1 year cache for immutable assets
- **Code Splitting** - Automatic vendor chunk splitting

## Security Checklist

Before deploying, ensure you:

- [ ] Update `site` URL in `astro.config.mjs`
- [ ] Update SEO config in `src/config/seo.ts`
- [ ] Configure `.env` with your values
- [ ] Update security.txt contact email
- [ ] Review and adjust CSP in `netlify.toml`
- [ ] Add OG images for social sharing (1200x630px)
- [ ] Create favicon files (see docs/SEO.md)
- [ ] Test security headers with [securityheaders.com](https://securityheaders.com)
- [ ] Test structured data with [Google Rich Results](https://search.google.com/test/rich-results)
- [ ] Submit sitemap to Google Search Console

## License

MIT


