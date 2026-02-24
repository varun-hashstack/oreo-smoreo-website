#!/bin/bash
# Deploy Oreo Smoreo to GitHub
# Run this after: gh auth login

set -e

GITHUB_USER="varun-hashstack"
REPO_NAME="oreo-smoreo-landing"

echo "🚀 Deploying Oreo Smoreo Landing Page to GitHub"
echo "================================================"

# Check if gh is installed and authenticated
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI not found. Installing..."
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
    sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
    sudo apt update
    sudo apt install gh -y
fi

# Check authentication
if ! gh auth status &> /dev/null; then
    echo "🔐 Please authenticate with GitHub:"
    gh auth login
fi

echo "✅ GitHub CLI authenticated"

# Create repository
echo "📦 Creating repository: $REPO_NAME"
gh repo create "$REPO_NAME" --public --description "Oreo Smoreo - Premium S'mores Cookies Landing Page" || echo "Repo may already exist, continuing..."

# Add remote
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git" 2>/dev/null || git remote set-url origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"

echo "✅ Remote configured"

# Push development branch
echo "📤 Pushing development branch..."
git checkout master
git push -u origin master:development

# Create staging (blue) branch
echo "📤 Creating staging branch..."
git checkout -b staging
git push -u origin staging

# Create production (green) branch
echo "📤 Creating production branch..."
git checkout -b production  
git push -u origin production

# Enable GitHub Pages on production branch
echo "🌐 Enabling GitHub Pages..."
gh api repos/$GITHUB_USER/$REPO_NAME/pages \
  -H "Accept: application/vnd.github+json" \
  -X POST \
  -f source='{"branch":"production","path":"/"}' || echo "Pages may already be enabled"

echo ""
echo "✅ DEPLOYMENT COMPLETE!"
echo "======================"
echo ""
echo "🔗 Repository: https://github.com/$GITHUB_USER/$REPO_NAME"
echo "🌐 Live Site: https://$GITHUB_USER.github.io/$REPO_NAME"
echo ""
echo "📋 Branch Structure:"
echo "   - development: Active development"
echo "   - staging: Testing/QA (blue)"
echo "   - production: Live site (green)"
echo ""
echo "📝 Next Steps:"
echo "   1. Visit: https://github.com/$GITHUB_USER/$REPO_NAME"
echo "   2. Check GitHub Pages settings"
echo "   3. Your site will be live in ~2 minutes"
