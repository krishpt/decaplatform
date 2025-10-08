# 📋 All Commands Reference

Quick reference for all available commands in the DECA platform.

## 🚀 Setup Commands

### First Time Setup
```bash
# Quick setup - Fix TypeScript errors only
npm run setup

# Full setup - Everything including database
npm run setup:full

# Or use scripts
./setup-quick.sh    # Just dependencies
./setup.sh          # Complete setup
```

### Manual Setup Steps
```bash
npm install              # Install dependencies
npx prisma generate      # Generate Prisma client
npm run db:push          # Create database schema
npm run db:seed          # Create demo users
npm run migrate          # Import questions
```

## 🔧 Development Commands

### Start Development Server
```bash
npm run dev
# Opens at http://localhost:3000
```

### Build for Production
```bash
npm run build
npm run start
```

### Lint Code
```bash
npm run lint
```

### Type Check
```bash
npx tsc --noEmit
```

## 🗄️ Database Commands

### Schema Management
```bash
npm run db:push          # Push schema to database
npx prisma db pull       # Pull schema from database
npx prisma generate      # Generate Prisma client
```

### Data Management
```bash
npm run db:seed          # Create demo users
npm run migrate          # Import questions from HTML
npm run reset            # Reset database (deletes all data!)
```

### Database GUI
```bash
npm run db:studio
# Opens at http://localhost:5555
```

### Direct Database Access
```bash
# Connect to database
psql $DATABASE_URL

# Run SQL query
psql $DATABASE_URL -c "SELECT COUNT(*) FROM \"User\";"

# Backup database
pg_dump $DATABASE_URL > backup.sql

# Restore database
psql $DATABASE_URL < backup.sql
```

## 📦 Package Management

### Install/Update Dependencies
```bash
npm install              # Install all dependencies
npm install [package]    # Install specific package
npm update               # Update all packages
npm outdated             # Check for outdated packages
```

### Clean Install
```bash
rm -rf node_modules package-lock.json
npm install
```

### Audit Security
```bash
npm audit                # Check for vulnerabilities
npm audit fix            # Fix vulnerabilities
```

## 🧪 Testing Commands

### Run Tests (when added)
```bash
npm test                 # Run all tests
npm test -- --watch      # Watch mode
npm test -- --coverage   # With coverage
```

### Manual Testing
```bash
# Start app
npm run dev

# In browser:
# 1. Go to http://localhost:3000
# 2. Register: student@test.com / password123
# 3. Take a test
# 4. Check results
```

## 🚀 Deployment Commands

### Vercel Deployment
```bash
# Install Vercel CLI
npm i -g vercel

# Login
vercel login

# Deploy
vercel --prod

# Check logs
vercel logs
```

### Environment Variables
```bash
# Pull production env vars
vercel env pull .env.production

# Add env var
vercel env add DATABASE_URL production
```

### Database Migration (Production)
```bash
# Set production database URL
export DATABASE_URL="your-production-url"

# Push schema
npx prisma db push

# Seed data
npm run db:seed

# Import questions
npm run migrate
```

## 🔍 Debugging Commands

### Check Versions
```bash
node --version           # Node.js version
npm --version            # npm version
npx prisma --version     # Prisma version
```

### Clear Caches
```bash
rm -rf .next             # Clear Next.js cache
rm -rf node_modules      # Clear dependencies
npm cache clean --force  # Clear npm cache
```

### Logs
```bash
# Development logs (automatic in terminal)
npm run dev

# Production logs (Vercel)
vercel logs

# Database logs (Supabase)
# Go to Supabase Dashboard → Logs
```

## 📊 Data Commands

### Export Data
```bash
# Export users
psql $DATABASE_URL -c "COPY \"User\" TO STDOUT CSV HEADER" > users.csv

# Export questions
psql $DATABASE_URL -c "COPY \"Question\" TO STDOUT CSV HEADER" > questions.csv

# Export all test attempts
psql $DATABASE_URL -c "COPY \"TestAttempt\" TO STDOUT CSV HEADER" > attempts.csv
```

### Import Data
```bash
# Import questions from CSV
# (Create script in scripts/import-csv.ts first)
npm run import-csv

# Import from JSON
npm run migrate
```

### Database Stats
```bash
# Count records
psql $DATABASE_URL -c "
  SELECT 
    'Users' as table, COUNT(*) FROM \"User\"
  UNION ALL
  SELECT 'Clusters', COUNT(*) FROM \"Cluster\"
  UNION ALL
  SELECT 'Exams', COUNT(*) FROM \"Exam\"
  UNION ALL
  SELECT 'Questions', COUNT(*) FROM \"Question\"
  UNION ALL
  SELECT 'Attempts', COUNT(*) FROM \"TestAttempt\";
"
```

## 🎨 Customization Commands

### Generate New Component
```bash
# Create new page
mkdir -p src/app/my-page
touch src/app/my-page/page.tsx

# Create new component
mkdir -p src/components/MyComponent
touch src/components/MyComponent/index.tsx
```

### Add New API Route
```bash
mkdir -p src/app/api/my-route
touch src/app/api/my-route/route.ts
```

## 🔐 Security Commands

### Generate Secrets
```bash
# Generate random secret (32 chars)
openssl rand -base64 32

# Or use Node
node -e "console.log(require('crypto').randomBytes(32).toString('base64'))"
```

### Check Security
```bash
npm audit                # Check vulnerabilities
npm audit fix            # Auto-fix
npm audit fix --force    # Force fix (may break things)
```

## 📈 Performance Commands

### Analyze Bundle Size
```bash
npm run build
# Check .next/analyze/ folder
```

### Lighthouse Audit
```bash
# Install Lighthouse
npm install -g lighthouse

# Run audit
lighthouse http://localhost:3000 --view
```

## 🛠️ Utility Commands

### Format Code (if Prettier added)
```bash
npx prettier --write .
```

### Git Commands
```bash
git status               # Check status
git add .                # Stage all changes
git commit -m "message"  # Commit
git push                 # Push to remote
```

### File Operations
```bash
# Find large files
find . -type f -size +1M

# Count lines of code
find src -name "*.ts" -o -name "*.tsx" | xargs wc -l

# Search in files
grep -r "searchterm" src/
```

## 🎯 Quick Workflows

### Start Fresh Development
```bash
npm run setup:full
npm run dev
```

### Deploy to Production
```bash
npm run build
vercel --prod
```

### Reset Everything
```bash
npm run reset
npm run migrate
npm run dev
```

### Update Dependencies
```bash
npm update
npm audit fix
npm run build
```

## 📝 Custom Scripts

Add to `package.json`:

```json
{
  "scripts": {
    "backup": "pg_dump $DATABASE_URL > backup-$(date +%Y%m%d).sql",
    "restore": "psql $DATABASE_URL < backup.sql",
    "clean": "rm -rf .next node_modules",
    "fresh": "npm run clean && npm install && npm run setup:full"
  }
}
```

## 🆘 Emergency Commands

### App Won't Start
```bash
rm -rf .next node_modules package-lock.json
npm install
npm run dev
```

### Database Issues
```bash
npm run reset
npm run db:seed
npm run migrate
```

### TypeScript Errors
```bash
npx prisma generate
npx tsc --noEmit
```

### Port Already in Use
```bash
# Kill process on port 3000
lsof -ti:3000 | xargs kill -9

# Or use different port
PORT=3001 npm run dev
```

---

**Pro Tip:** Bookmark this file for quick reference! 📌
