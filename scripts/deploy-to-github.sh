#!/bin/bash

# Deploy GitHub Profile README to GitHub
# This script initializes git and pushes to your GitHub profile repository

set -e

echo "========================================"
echo "GitHub Profile README - Deployment"
echo "========================================"
echo ""

# Check if we're in the right directory
if [ ! -f "README.md" ]; then
    echo "❌ Error: README.md not found. Please run this script from the repository root."
    exit 1
fi

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "📦 Initializing git repository..."
    git init
    echo "✅ Git initialized"
else
    echo "✅ Git already initialized"
fi

# Remove the CV file from tracking (keep it local only)
if [ -f "mansour-ben-ahmed-cv.pdf" ]; then
    echo "🔒 Adding CV to .gitignore (keeping it local only)..."
    if ! grep -q "mansour-ben-ahmed-cv.pdf" .gitignore 2>/dev/null; then
        echo "" >> .gitignore
        echo "# Personal CV (local reference only)" >> .gitignore
        echo "mansour-ben-ahmed-cv.pdf" >> .gitignore
    fi
fi

# Stage all files
echo "📁 Staging files..."
git add .

# Check if there are changes to commit
if git diff --cached --quiet 2>/dev/null; then
    echo "ℹ️  No changes to commit"
else
    echo "💾 Creating commit..."
    git commit -m "Initial commit: Professional GitHub Profile README

- Cloud Infrastructure & DevOps Engineer profile
- 2+ years production experience (AWS, GCP, Kubernetes)
- All assets local (no external dependencies)
- Comprehensive skill showcase and project highlights
- Recruiter-optimized professional presentation"
    echo "✅ Commit created"
fi

# Check if main branch exists, create if not
if ! git rev-parse --verify main >/dev/null 2>&1; then
    echo "🔄 Creating main branch..."
    git branch -M main
    echo "✅ Main branch created"
fi

# Check if remote exists
if ! git remote | grep -q "origin"; then
    echo ""
    echo "========================================"
    echo "⚠️  No remote repository configured"
    echo "========================================"
    echo ""
    echo "Next steps:"
    echo ""
    echo "1. Create a new repository on GitHub:"
    echo "   https://github.com/new"
    echo ""
    echo "2. Repository name MUST be: mansour188"
    echo "   (must match your GitHub username exactly)"
    echo ""
    echo "3. Set repository to PUBLIC (required for profile README)"
    echo ""
    echo "4. Do NOT initialize with README"
    echo ""
    echo "5. After creating the repository, run:"
    echo "   git remote add origin https://github.com/mansour188/mansour188.git"
    echo "   git push -u origin main"
    echo ""
    exit 0
fi

# Remote exists, ask if we should push
echo ""
echo "========================================"
echo "Ready to push to GitHub"
echo "========================================"
echo ""
echo "Remote: $(git remote get-url origin)"
echo ""
read -p "Push to GitHub now? [y/N] " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🚀 Pushing to GitHub..."
    git push -u origin main
    echo ""
    echo "========================================"
    echo "✅ Deployment successful!"
    echo "========================================"
    echo ""
    echo "Your profile is now live at:"
    echo "https://github.com/mansour188"
    echo ""
    echo "Check it out and verify everything looks good!"
else
    echo ""
    echo "Deployment cancelled."
    echo "When ready to push, run:"
    echo "  git push -u origin main"
    echo ""
fi
