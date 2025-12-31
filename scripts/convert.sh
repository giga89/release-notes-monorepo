#!/bin/sh
set -e

# Usage: ./convert.sh <product_name> <version>
# Example: ./convert.sh prodotto-alpha v1.0.0-qa

PRODUCT_NAME=$1
VERSION=$2

if [ -z "$PRODUCT_NAME" ] || [ -z "$VERSION" ]; then
  echo "Error: Missing arguments."
  echo "Usage: $0 <product_name> <version>"
  exit 1
fi

INPUT_FILE="products/$PRODUCT_NAME/changelog.md"
OUTPUT_DIR="public/$PRODUCT_NAME/$VERSION"
OUTPUT_FILE="$OUTPUT_DIR/index.html"

if [ ! -f "$INPUT_FILE" ]; then
  echo "Error: Changelog file not found at $INPUT_FILE"
  exit 1
fi

echo "🚀 Starting conversion for $PRODUCT_NAME version $VERSION..."

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Convert Markdown to HTML using Pandoc
# We use --embed-resources (or --self-contained for older pandoc) to make the HTML portable
pandoc "$INPUT_FILE" \
  --standalone \
  --self-contained \
  --css=assets/style.css \
  --metadata title="Release Notes - $PRODUCT_NAME $VERSION" \
  --metadata date="$(date +%Y-%m-%d)" \
  --resource-path=.:commons/images:products/$PRODUCT_NAME/images \
  --include-before-body=commons/includes/header.md \
  --include-after-body=commons/includes/footer.md \
  -o "$OUTPUT_FILE"

echo "✅ Generated HTML at: $OUTPUT_FILE"

# Copy static assets just in case, though --embed-resources handles most inclusion
# cp -r assets "$OUTPUT_DIR/" 2>/dev/null || true

echo "🎉 Conversion complete."
