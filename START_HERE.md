# 🚀 START HERE

Welcome to your DECA Practice Test Platform!

## ⚡ Super Quick Start (2 minutes)

### Option 1: Automated Setup (Recommended)

```bash
cd /Users/krishpt/CascadeProjects/deca-platform
./setup-quick.sh
```

This will:
- ✅ Install all dependencies
- ✅ Fix TypeScript errors
- ✅ Generate Prisma client

### Option 2: Manual Setup

```bash
npm install
```

That's it! TypeScript errors will be gone.

## 🗄️ Database Setup (5 minutes)

### Quick Option: Use Supabase (Free)

1. Go to https://supabase.com
2. Create account and new project
3. Get connection string from Settings → Database
4. Create `.env` file:

```bash
cp .env.example .env
```

5. Edit `.env` and add your database URL:

```env
DATABASE_URL="postgresql://postgres.xxx:[PASSWORD]@db.xxx.supabase.co:6543/postgres?pgbouncer=true"
JWT_SECRET="your-random-secret-min-32-chars"
NEXTAUTH_SECRET="another-random-secret-min-32-chars"
NEXTAUTH_URL="http://localhost:3000"
```

6. Run full setup:

```bash
./setup.sh
```

## 🎯 What Each Script Does

### `./setup-quick.sh` - Fix TypeScript Errors Only
- Installs dependencies
- Generates Prisma client
- **Takes: 30 seconds**

### `./setup.sh` - Complete Setup
- Everything in quick setup, plus:
- Creates database schema
- Seeds demo users
- Verifies build
- **Takes: 2-3 minutes**

## 📝 After Setup

### 1. Import Your Questions

Edit `scripts/migrate-from-html.ts` and paste your questions, then:

```bash
npm run migrate
```

### 2. Start Development

```bash
npm run dev
```

Open http://localhost:3000

### 3. Login

Use demo account:
- Email: `student@deca.com`
- Password: `student123`

## 🎨 Project Structure

```
deca-platform/
├── src/
│   ├── app/              # Pages and API routes
│   ├── components/       # React components
│   ├── lib/             # Utilities
│   └── types/           # TypeScript types
├── prisma/
│   ├── schema.prisma    # Database schema
│   └── seed.ts          # Demo data
├── scripts/
│   └── migrate-from-html.ts  # Import questions
└── [docs]               # All documentation
```

## 📚 Documentation

- **README.md** - Complete documentation
- **SETUP.md** - Detailed setup guide
- **MIGRATION_GUIDE.md** - Import questions from HTML
- **DEPLOYMENT.md** - Deploy to production
- **QUICK_START.md** - Fix TypeScript errors

## 🆘 Troubleshooting

### TypeScript Errors Still There?

```bash
# Clean install
rm -rf node_modules package-lock.json
npm install

# Regenerate Prisma
npx prisma generate

# Restart VS Code
```

### Can't Connect to Database?

1. Check `.env` file exists
2. Verify DATABASE_URL is correct
3. Test connection: `psql $DATABASE_URL -c "SELECT 1;"`

### Build Fails?

```bash
# Clear Next.js cache
rm -rf .next

# Rebuild
npm run build
```

## ✅ Checklist

- [ ] Run `./setup-quick.sh` or `npm install`
- [ ] Create `.env` file
- [ ] Add database URL
- [ ] Run `./setup.sh` or `npm run db:push`
- [ ] Run `npm run db:seed`
- [ ] Import questions with `npm run migrate`
- [ ] Start app with `npm run dev`
- [ ] Login and test

## 🎯 Quick Commands

```bash
npm run dev          # Start development
npm run build        # Build for production
npm run db:push      # Update database
npm run db:seed      # Create demo users
npm run db:studio    # Open database GUI
npm run migrate      # Import questions
```

## 🚀 Ready to Deploy?

See **DEPLOYMENT.md** for deploying to Vercel + Supabase (free).

---

**Need help? Check the other documentation files or the code comments!**
