# Quick Setup Guide

## 🚀 Get Started in 5 Minutes

### Step 1: Install Dependencies

```bash
cd /Users/krishpt/CascadeProjects/deca-platform
npm install
```

### Step 2: Setup Database

**Option A: Use Supabase (Recommended - Free)**

1. Go to https://supabase.com and create account
2. Create new project
3. Go to Settings → Database
4. Copy "Connection string" from "Connection pooling" section
5. Create `.env` file:

```bash
DATABASE_URL="postgresql://postgres.xxx:[YOUR-PASSWORD]@xxx.supabase.co:6543/postgres?pgbouncer=true"
JWT_SECRET="change-this-to-random-string-abc123xyz789"
NEXTAUTH_SECRET="change-this-to-another-random-string"
NEXTAUTH_URL="http://localhost:3000"
NODE_ENV="development"
```

**Option B: Use Local PostgreSQL**

```bash
# Install PostgreSQL
brew install postgresql@15
brew services start postgresql@15

# Create database
createdb deca_platform

# Create .env file
DATABASE_URL="postgresql://localhost:5432/deca_platform"
JWT_SECRET="change-this-to-random-string-abc123xyz789"
NEXTAUTH_SECRET="change-this-to-another-random-string"
NEXTAUTH_URL="http://localhost:3000"
NODE_ENV="development"
```

### Step 3: Setup Database Schema

```bash
npm run db:push
```

### Step 4: Create Demo Users

```bash
npm run db:seed
```

This creates:
- **Admin**: admin@deca.com / admin123
- **Student**: student@deca.com / student123

### Step 5: Import Questions

1. Open `scripts/migrate-from-html.ts`
2. Copy the QUESTION_BANK from your HTML file (lines 250-388)
3. Paste it into the migrate script
4. Run:

```bash
npm run migrate
```

### Step 6: Start the App

```bash
npm run dev
```

Open http://localhost:3000

## ✅ Verify Everything Works

1. Go to http://localhost:3000
2. Click "Get Started" or "Login"
3. Login with: `student@deca.com` / `student123`
4. You should see the dashboard
5. Click "Exams" → Select Finance Cluster
6. Start a test!

## 🎯 Quick Commands

```bash
npm run dev          # Start development server
npm run build        # Build for production
npm run start        # Start production server
npm run db:push      # Update database schema
npm run db:seed      # Create demo users
npm run db:studio    # Open database GUI
npm run migrate      # Import questions from HTML
```

## 🐛 Common Issues

### "Can't connect to database"
- Check DATABASE_URL in .env
- Make sure PostgreSQL is running
- Test connection: `psql $DATABASE_URL`

### "Prisma Client not generated"
```bash
npx prisma generate
```

### "Module not found"
```bash
rm -rf node_modules package-lock.json
npm install
```

### Port 3000 already in use
```bash
# Kill process on port 3000
lsof -ti:3000 | xargs kill -9

# Or use different port
PORT=3001 npm run dev
```

## 📊 Database GUI

View your database in browser:

```bash
npm run db:studio
```

Opens at http://localhost:5555

## 🚀 Deploy to Production

### Vercel (Easiest)

1. Push code to GitHub
2. Go to https://vercel.com
3. Click "Import Project"
4. Select your repository
5. Add environment variables (same as .env)
6. Click "Deploy"

### After Deployment

```bash
# SSH into your deployment or use Vercel CLI
npx prisma db push
npm run db:seed
npm run migrate
```

## 📝 Next Steps

1. ✅ Login and test the platform
2. ✅ Add more questions to existing exams
3. ✅ Create new clusters (Marketing, Hospitality)
4. ✅ Customize branding and colors
5. ✅ Deploy to production

## 💡 Pro Tips

- Use `npm run db:studio` to view/edit database directly
- Questions are stored in PostgreSQL, not in code
- Each user's test history is preserved
- You can have unlimited clusters and exams
- Pass rates are customizable per test

## 🆘 Need Help?

Check the main README.md for detailed documentation.
