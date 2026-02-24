#!/bin/bash
# Deploy Oreo Smoreo to GitHub
# Run this script after installing gh CLI
# Install gh: https://cli.github.com/

REPO_NAME="oreo-smoreo-landing"
GITHUB_USER="varun-hashstack"

echo "🚀 Deploying Oreo Smoreo to GitHub"
echo "===================================="

# Create repository
echo "📦 Creating repository..."
gh repo create $GITHUB_USER/$REPO_NAME \
  --public \
  --description "Oreo Smoreo - Premium Smores Cookie Landing Page" \
  --source=. \
  --remote=origin

# Rename default branch to main
git branch -m main

# Add README
cat > README.md << 'EOF'
# 🍪 Oreo Smoreo

Premium s'mores cookie landing page - the ultimate chocolate, marshmallow, and graham cracker experience.

## 🌐 Live Demo

- **Production**: https://varun-hashstack.github.io/oreo-smoreo-landing/
- **Staging**: https://varun-hashstack.github.io/oreo-smoreo-landing/staging/

## 🎨 Features

- Responsive design
- Mobile-optimized
- SEO meta tags
- Open Graph support
- Professional color scheme

## 🛠️ Local Development

```bash
git clone https://github.com/varun-hashstack/oreo-smoreo-landing.git
cd oreo-smoreo-landing
python3 -m http.server 8080
```

Open http://localhost:8080

## 📝 Branch Structure

- `main` - Production (green)
- `staging` - Testing (blue)  
- `development` - Active development

## 📄 License

MIT
EOF
git add README.md
git commit -m "Add README"

# Create branches
echo "🌿 Creating branches..."
git checkout -b development
git checkout -b staging
git checkout main

# Push all branches
echo "📤 Pushing to GitHub..."
git push -u origin main
git push -u origin development
git push -u origin staging

# Enable GitHub Pages
echo "🌐 Enabling GitHub Pages..."
gh api \
  --method POST \
  -H "Accept: application/vnd.github+json" \
  /repos/$GITHUB_USER/$REPO_NAME/pages \
  -f source='{"branch":"main","path":"/"}'

echo ""
echo "✅ Deployment Complete!"
echo "========================"
echo "🔗 Repository: https://github.com/$GITHUB_USER/$REPO_NAME"
echo "🌐 Live URL: https://$GITHUB_USER.github.io/$REPO_NAME"
echo ""
echo "Next steps:"
echo "1. Go to https://github.com/$GITHUB_USER/$REPO_NAME/settings/pages"
echo "2. Select 'Deploy from a branch'"
echo "3. Choose 'main' branch and root folder"
echo "4. Your site will be live in 2-3 minutes"
