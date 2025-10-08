#!/bin/bash

# DECA Platform - Automated Setup Script
# This script will set up your entire development environment

set -e  # Exit on any error

echo "🎯 DECA Platform Setup"
echo "======================"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    echo -e "${RED}❌ Error: package.json not found${NC}"
    echo "Please run this script from the deca-platform directory"
    exit 1
fi

echo -e "${BLUE}Step 1/6: Installing dependencies...${NC}"
npm install
echo -e "${GREEN}✅ Dependencies installed${NC}"
echo ""

echo -e "${BLUE}Step 2/6: Generating Prisma client...${NC}"
npx prisma generate
echo -e "${GREEN}✅ Prisma client generated${NC}"
echo ""

echo -e "${BLUE}Step 3/6: Checking for .env file...${NC}"
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}⚠️  No .env file found. Creating from template...${NC}"
    cp .env.example .env
    echo -e "${GREEN}✅ .env file created${NC}"
    echo ""
    echo -e "${YELLOW}⚠️  IMPORTANT: You need to edit .env with your database URL!${NC}"
    echo ""
    echo "Options:"
    echo "1. Use Supabase (recommended, free): https://supabase.com"
    echo "2. Use local PostgreSQL: postgresql://localhost:5432/deca_platform"
    echo ""
    read -p "Press Enter to continue after you've updated .env..."
else
    echo -e "${GREEN}✅ .env file exists${NC}"
fi
echo ""

echo -e "${BLUE}Step 4/6: Setting up database...${NC}"
if grep -q "your-database-url-here" .env 2>/dev/null || grep -q "postgresql://user:password" .env 2>/dev/null; then
    echo -e "${YELLOW}⚠️  Database URL not configured in .env${NC}"
    echo "Please update DATABASE_URL in .env and run: npm run db:push"
    echo "Skipping database setup..."
else
    echo "Pushing database schema..."
    npm run db:push
    echo -e "${GREEN}✅ Database schema created${NC}"
    echo ""
    
    echo "Creating demo users..."
    npm run db:seed
    echo -e "${GREEN}✅ Demo users created${NC}"
    echo ""
    echo "Demo accounts:"
    echo "  Admin: admin@deca.com / admin123"
    echo "  Student: student@deca.com / student123"
fi
echo ""

echo -e "${BLUE}Step 5/6: Verifying TypeScript...${NC}"
npx tsc --noEmit
echo -e "${GREEN}✅ TypeScript check passed${NC}"
echo ""

echo -e "${BLUE}Step 6/6: Running build test...${NC}"
npm run build
echo -e "${GREEN}✅ Build successful${NC}"
echo ""

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}🎉 Setup Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Next steps:"
echo ""
echo "1. Import your questions:"
echo "   - Edit scripts/migrate-from-html.ts"
echo "   - Add your QUESTION_BANK data"
echo "   - Run: npm run migrate"
echo ""
echo "2. Start development server:"
echo "   npm run dev"
echo ""
echo "3. Open browser:"
echo "   http://localhost:3000"
echo ""
echo "4. Login with demo account:"
echo "   student@deca.com / student123"
echo ""
echo -e "${BLUE}📚 Documentation:${NC}"
echo "   - README.md - Full documentation"
echo "   - SETUP.md - Setup guide"
echo "   - MIGRATION_GUIDE.md - Import questions"
echo "   - DEPLOYMENT.md - Deploy to production"
echo ""
echo -e "${GREEN}Happy coding! 🚀${NC}"
