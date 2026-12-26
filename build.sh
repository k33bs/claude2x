#!/bin/bash
# Build & deploy claude2x to Cloudflare Pages
# Minifies aggressively and optionally deploys

set -e

DIST="dist"
PROJECT="claude2x"

rm -rf "$DIST"
mkdir -p "$DIST"

for PAGE in index.html march/index.html; do
  mkdir -p "$DIST/$(dirname "$PAGE")"
  cp "src/$PAGE" "$DIST/$PAGE"

  # Aggressive minification
  npx --yes html-minifier-terser \
    --collapse-whitespace \
    --collapse-boolean-attributes \
    --remove-comments \
    --remove-optional-tags \
    --remove-redundant-attributes \
    --remove-empty-attributes \
    --remove-attribute-quotes \
    --sort-attributes \
    --sort-class-name \
    --decode-entities \
    --minify-css '{"level":2}' \
    --minify-js '{"compress":{"passes":3,"drop_console":true,"pure_funcs":["console.log"]},"mangle":true}' \
    "$DIST/$PAGE" -o "$DIST/$PAGE"

  ORIG=$(wc -c < "src/$PAGE" | tr -d ' ')
  MIN=$(wc -c < "$DIST/$PAGE" | tr -d ' ')
  RATIO=$((100 - MIN * 100 / ORIG))
  echo "Built $PAGE (${ORIG} → ${MIN} bytes, ${RATIO}% smaller)"
done

# Deploy if --deploy flag passed
if [[ "$1" == "--deploy" ]]; then
  wrangler pages deploy "$DIST" --project-name "$PROJECT" --profile awesome --commit-dirty=true
else
  echo "Run with --deploy to push to Cloudflare Pages"
fi
