#!/bin/bash
#
# SEO Test Script
# Quick validation of SEO implementation
#

echo "🔍 SEO Testing for Astro Starter Template"
echo "=========================================="
echo ""

# Check if dist exists
if [ ! -d "dist" ]; then
  echo "❌ Build output not found. Run 'npm run build' first."
  exit 1
fi

echo "✅ Build output found"
echo ""

# Test index.html for SEO tags
echo "Testing index.html..."
INDEX="dist/index.html"

# Check for essential meta tags
if grep -q '<meta name="description"' "$INDEX"; then
  echo "  ✅ Meta description found"
else
  echo "  ❌ Meta description missing"
fi

if grep -q '<link rel="canonical"' "$INDEX"; then
  echo "  ✅ Canonical URL found"
else
  echo "  ❌ Canonical URL missing"
fi

if grep -q 'og:title' "$INDEX"; then
  echo "  ✅ Open Graph tags found"
else
  echo "  ❌ Open Graph tags missing"
fi

if grep -q 'twitter:card' "$INDEX"; then
  echo "  ✅ Twitter Card tags found"
else
  echo "  ❌ Twitter Card tags missing"
fi

if grep -q 'application/ld+json' "$INDEX"; then
  echo "  ✅ JSON-LD structured data found"
else
  echo "  ❌ JSON-LD structured data missing"
fi

if grep -q '<link rel="manifest"' "$INDEX"; then
  echo "  ✅ Web manifest linked"
else
  echo "  ❌ Web manifest missing"
fi

echo ""

# Check for sitemap
if [ -f "dist/sitemap-index.xml" ]; then
  echo "✅ Sitemap generated"
else
  echo "❌ Sitemap missing"
fi

# Check for robots.txt
if [ -f "public/robots.txt" ]; then
  echo "✅ robots.txt found"
else
  echo "❌ robots.txt missing"
fi

# Check for manifest
if [ -f "public/manifest.json" ]; then
  echo "✅ manifest.json found"
else
  echo "❌ manifest.json missing"
fi

echo ""
echo "=========================================="
echo "📊 SEO Test Complete!"
echo ""
echo "Next steps:"
echo "1. Test with Google Rich Results: https://search.google.com/test/rich-results"
echo "2. Test Open Graph: https://developers.facebook.com/tools/debug/"
echo "3. Test Twitter Cards: https://cards-dev.twitter.com/validator"
echo "4. Run Lighthouse audit in Chrome DevTools"
echo ""
