#!/bin/bash

# Update all assets for GitHub Profile README
# This script downloads the latest icons and regenerates dynamic content

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "========================================"
echo "GitHub Profile README - Asset Updater"
echo "========================================"
echo ""

# Download icons
echo "📦 Downloading latest technology icons..."
bash "$SCRIPT_DIR/download-icons.sh"
echo ""

# Verify all assets exist
echo "✅ Verifying assets..."
MISSING=0

check_file() {
    if [ ! -f "$1" ]; then
        echo "❌ Missing: $1"
        MISSING=$((MISSING + 1))
    fi
}

# Check typing animation
check_file "$PROJECT_ROOT/assets/typing.svg"

# Check GitHub stats
check_file "$PROJECT_ROOT/assets/github-stats.svg"
check_file "$PROJECT_ROOT/assets/github-streak.svg"

# Check icon directories
for dir in cloud infrastructure devops monitoring security programming ai-ml; do
    if [ ! -d "$PROJECT_ROOT/assets/icons/$dir" ]; then
        echo "❌ Missing directory: assets/icons/$dir"
        MISSING=$((MISSING + 1))
    fi
done

if [ $MISSING -eq 0 ]; then
    echo "✅ All assets verified successfully!"
else
    echo "⚠️  $MISSING asset(s) missing or corrupted"
    exit 1
fi

echo ""
echo "========================================"
echo "✨ Asset update complete!"
echo "========================================"
echo ""
echo "Repository structure:"
tree -L 3 "$PROJECT_ROOT" || find "$PROJECT_ROOT" -type f -name "*.svg" -o -name "*.md" -o -name "*.sh" | sort

echo ""
echo "Next steps:"
echo "1. Review README.md"
echo "2. Commit changes: git add . && git commit -m 'Initial commit: GitHub Profile README'"
echo "3. Push to GitHub: git push origin main"
echo ""
