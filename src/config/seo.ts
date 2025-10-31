/**
 * SEO Configuration
 * Centralized SEO settings for the site
 */

export const siteConfig = {
  // Site Information
  name: 'Astro Starter Template',
  description: 'A modern Astro starter template with Tailwind CSS',
  url: 'https://example.com', // Update this to your site URL
  
  // Default SEO
  defaultTitle: 'Astro Starter Template',
  titleTemplate: '%s | Astro Starter', // %s will be replaced with page title
  
  // Social Media
  social: {
    twitter: '@yourhandle', // Optional: Your Twitter handle
  },
  
  // Default Images
  defaultOgImage: '/og-image.jpg', // 1200x630px recommended
  logo: '/logo.svg',
  
  // Analytics (optional)
  analytics: {
    // googleAnalyticsId: 'G-XXXXXXXXXX',
    // plausibleDomain: 'example.com',
  },
  
  // Language & Locale
  locale: 'en',
  language: 'en-US',
};

/**
 * Generate a page title with template
 */
export function formatTitle(pageTitle?: string): string {
  if (!pageTitle) return siteConfig.defaultTitle;
  return siteConfig.titleTemplate.replace('%s', pageTitle);
}

/**
 * Generate absolute URL from path
 */
export function absoluteUrl(path: string): string {
  return new URL(path, siteConfig.url).toString();
}
