import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';
import mdx from '@astrojs/mdx';
import tailwindcss from '@tailwindcss/vite';

// https://astro.build/config
export default defineConfig({
  site: 'https://example.com', // Update this to your site URL
  integrations: [
    mdx(),
    sitemap(),
  ],
  vite: {
    plugins: [tailwindcss()],
    build: {
      // Optimize chunks for better caching
      rollupOptions: {
        output: {
          manualChunks: {
            // Split vendor code for better caching
          }
        }
      }
    }
  },
  build: {
    inlineStylesheets: 'auto', // Inline critical CSS automatically
    assets: '_assets', // Prefix for asset files
  },
  compressHTML: true, // Minify HTML output
  output: 'static', // Explicit static site generation
  
  // Image optimization (Astro 5 built-in)
  image: {
    remotePatterns: [{ protocol: "https" }],
  },
  
  // Security: Disable inline scripts in production if not needed
  // vite: { build: { assetsInlineLimit: 0 } },
});