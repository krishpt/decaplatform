#!/bin/bash

# DECA Platform - Quick Deployment Script
# This script prepares your app for production deployment

echo "🚀 DECA Platform - Deployment Preparation"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Step 1: Check if git is initialized
echo -e "${BLUE}Step 1: Checking Git...${NC}"
if [ ! -d ".git" ]; then
    echo "Initializing Git repository..."
    git init
    echo -e "${GREEN}✅ Git initialized${NC}"
else
    echo -e "${GREEN}✅ Git already initialized${NC}"
fi
echo ""

# Step 2: Create .gitignore if it doesn't exist
echo -e "${BLUE}Step 2: Checking .gitignore...${NC}"
if [ ! -f ".gitignore" ]; then
    echo "Creating .gitignore..."
    cat > .gitignore << 'EOF'
# dependencies
/node_modules
/.pnp
.pnp.js

# testing
/coverage

# next.js
/.next/
/out/

# production
/build

# misc
.DS_Store
*.pem

# debug
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# local env files
.env*.local
.env

# vercel
.vercel

# typescript
*.tsbuildinfo
next-env.d.ts

# prisma
prisma/*.db
prisma/*.db-journal
EOF
    echo -e "${GREEN}✅ .gitignore created${NC}"
else
    echo -e "${GREEN}✅ .gitignore exists${NC}"
fi
echo ""

# Step 3: Test build
echo -e "${BLUE}Step 3: Testing production build...${NC}"
npm run build
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Build successful${NC}"
else
    echo -e "${YELLOW}⚠️  Build failed. Fix errors before deploying.${NC}"
    exit 1
fi
echo ""

# Step 4: Add all files
echo -e "${BLUE}Step 4: Staging files for commit...${NC}"
git add .
echo -e "${GREEN}✅ Files staged${NC}"
echo ""

# Step 5: Commit
echo -e "${BLUE}Step 5: Creating commit...${NC}"
read -p "Enter commit message (or press Enter for default): " commit_msg
if [ -z "$commit_msg" ]; then
    commit_msg="Ready for production deployment"
fi
git commit -m "$commit_msg"
echo -e "${GREEN}✅ Commit created${NC}"
echo ""

# Step 6: Check for remote
echo -e "${BLUE}Step 6: Checking GitHub remote...${NC}"
if git remote | grep -q "origin"; then
    echo -e "${GREEN}✅ GitHub remote exists${NC}"
    echo ""
    echo -e "${BLUE}Pushing to GitHub...${NC}"
    git push origin main || git push origin master
    echo -e "${GREEN}✅ Pushed to GitHub${NC}"
else
    echo -e "${YELLOW}⚠️  No GitHub remote found${NC}"
    echo ""
    echo "To create a GitHub repository:"
    echo "1. Go to https://github.com/new"
    echo "2. Create a repository named 'deca-platform'"
    echo "3. Run these commands:"
    echo ""
    echo "   git remote add origin https://github.com/YOUR-USERNAME/deca-platform.git"
    echo "   git branch -M main"
    echo "   git push -u origin main"
    echo ""
fi

# Step 7: Next steps
echo ""
echo -e "${GREEN}=========================================="
echo "🎉 Deployment Preparation Complete!"
echo -e "==========================================${NC}"
echo ""
echo "Next steps:"
echo ""
echo "1. Go to https://vercel.com"
echo "2. Click 'Add New...' → 'Project'"
echo "3. Import your 'deca-platform' repository"
echo "4. Add environment variables:"
echo "   - DATABASE_URL"
echo "   - JWT_SECRET"
echo "   - NEXTAUTH_SECRET"
echo "   - NEXTAUTH_URL"
echo "   - NODE_ENV=production"
echo "5. Click 'Deploy'"
echo ""
echo "📖 Full guide: DEPLOY_PRODUCTION.md"
echo ""
echo -e "${GREEN}Your app will be live in 2-3 minutes! 🚀${NC}"
