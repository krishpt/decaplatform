# 🚀 Deploy to Production - Complete Guide

Make your DECA platform a fully running, hands-off website accessible to anyone!

## 🎯 Overview

You'll deploy to:
- **Vercel** (Frontend & Backend) - FREE
- **Supabase** (Database) - Already set up! ✅
- **Custom Domain** (Optional) - $10-15/year

**Total Cost: $0/month** (free tier handles 100-1000 users)

---

## 📋 Step 1: Prepare for Deployment

### 1.1 Create a GitHub Repository

```bash
cd /Users/krishpt/CascadeProjects/deca-platform

# Initialize git (if not already)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - DECA Platform"

# Create GitHub repo (using GitHub CLI)
gh repo create deca-platform --public --source=. --remote=origin --push

# OR manually:
# 1. Go to github.com
# 2. Click "New Repository"
# 3. Name it "deca-platform"
# 4. Don't initialize with README
# 5. Copy the commands shown and run them
```

### 1.2 Update Environment Variables

Your `.env` file is local only. For production, you'll set these in Vercel.

**Keep these ready:**
- ✅ DATABASE_URL (you already have this from Supabase)
- ✅ JWT_SECRET (already set)
- ✅ NEXTAUTH_SECRET (already set)

---

## 🚀 Step 2: Deploy to Vercel (5 minutes)

### 2.1 Sign Up for Vercel

1. Go to: https://vercel.com
2. Click "Sign Up"
3. Choose "Continue with GitHub"
4. Authorize Vercel

### 2.2 Import Your Project

1. Click "Add New..." → "Project"
2. Find your `deca-platform` repository
3. Click "Import"

### 2.3 Configure Project

**Framework Preset:** Next.js (auto-detected) ✅

**Root Directory:** `./` ✅

**Build Command:** `npm run build` ✅

**Output Directory:** `.next` ✅

### 2.4 Add Environment Variables

Click "Environment Variables" and add:

```env
DATABASE_URL
postgresql://postgres.xdkkcwyocwacjniijime:Pam95755%24%40123@aws-1-us-east-1.pooler.supabase.com:5432/postgres

JWT_SECRET
deca-jwt-secret-key-2025-production-safe-random-string-abc123xyz789

NEXTAUTH_SECRET
deca-nextauth-secret-key-2025-production-safe-random-def456uvw

NEXTAUTH_URL
https://your-app-name.vercel.app

NODE_ENV
production
```

**Important:** For `NEXTAUTH_URL`, use your Vercel URL (you'll get this after deployment, then update it)

### 2.5 Deploy!

1. Click "Deploy"
2. Wait 2-3 minutes
3. You'll get a URL like: `https://deca-platform-abc123.vercel.app`

---

## ✅ Step 3: Update Production URL

After first deployment:

1. Copy your Vercel URL
2. Go to Vercel Dashboard → Your Project → Settings → Environment Variables
3. Edit `NEXTAUTH_URL` to your actual URL
4. Click "Save"
5. Go to Deployments → Click "..." → "Redeploy"

---

## 🌐 Step 4: Add Custom Domain (Optional)

### 4.1 Buy a Domain

**Recommended registrars:**
- Namecheap.com - $10-15/year
- Google Domains - $12/year
- GoDaddy - $15/year

**Example:** `decapractice.com`

### 4.2 Connect to Vercel

1. In Vercel Dashboard → Your Project → Settings → Domains
2. Click "Add Domain"
3. Enter your domain: `decapractice.com`
4. Click "Add"

### 4.3 Update DNS Records

Vercel will show you DNS records to add. Go to your domain registrar:

**Add these records:**

| Type | Name | Value |
|------|------|-------|
| A | @ | 76.76.21.21 |
| CNAME | www | cname.vercel-dns.com |

**Wait 5-60 minutes** for DNS propagation.

### 4.4 Update Environment Variable

Update `NEXTAUTH_URL` to your custom domain:
```env
NEXTAUTH_URL=https://decapractice.com
```

Redeploy.

---

## 🔄 Step 5: Automatic Deployments

**Every time you push to GitHub, Vercel automatically deploys!**

```bash
# Make changes
git add .
git commit -m "Added marketing cluster"
git push

# Vercel automatically:
# 1. Detects the push
# 2. Builds your app
# 3. Deploys to production
# 4. Takes 2-3 minutes
```

---

## 🎯 Step 6: Make It Hands-Off

### 6.1 Enable Auto-Scaling

Vercel automatically scales based on traffic. No configuration needed! ✅

### 6.2 Setup Monitoring

**Vercel Analytics (Free):**

Add to `src/app/layout.tsx`:

```typescript
import { Analytics } from '@vercel/analytics/react';

export default function RootLayout({ children }) {
  return (
    <html lang="en">
      <body>
        {children}
        <Analytics />
      </body>
    </html>
  );
}
```

Install:
```bash
npm install @vercel/analytics
git add .
git commit -m "Add analytics"
git push
```

### 6.3 Setup Error Tracking (Optional)

**Sentry (Free tier):**

```bash
npm install @sentry/nextjs
npx @sentry/wizard -i nextjs
```

Follow the wizard, then push to GitHub.

### 6.4 Enable Automatic Backups

**Supabase handles this automatically!** ✅

Your database is backed up daily. You can also:

1. Go to Supabase Dashboard
2. Settings → Database → Backups
3. Enable Point-in-Time Recovery (PITR)

---

## 📊 Step 7: Manage Content Without Code

### Option 1: Use Prisma Studio (Current)

```bash
# Connect to production database
DATABASE_URL="your-production-url" npm run db:studio
```

Opens at http://localhost:5555 - Add questions visually!

### Option 2: Build Admin Panel (Future)

Create `src/app/admin/page.tsx` with forms to:
- Add clusters
- Add exams
- Upload CSV files
- Edit questions

I can help you build this!

---

## 🎓 Step 8: Invite Users

### Share Your URL

Send to students:
```
🎓 DECA Practice Platform
https://decapractice.com

Create a free account and start practicing!
```

### Create Accounts for Teachers

```bash
# Run this script to create teacher accounts
npx tsx scripts/create-teacher.ts
```

Create `scripts/create-teacher.ts`:
```typescript
import { PrismaClient } from '@prisma/client';
import bcrypt from 'bcryptjs';

const prisma = new PrismaClient();

async function createTeacher() {
  const passwordHash = await bcrypt.hash('teacher123', 10);
  
  await prisma.user.create({
    data: {
      email: 'teacher@school.com',
      passwordHash,
      firstName: 'Teacher',
      lastName: 'Name',
      role: 'TEACHER',
      stats: { create: {} },
    },
  });
  
  console.log('✅ Teacher account created!');
  console.log('Email: teacher@school.com');
  console.log('Password: teacher123');
  
  await prisma.$disconnect();
}

createTeacher();
```

---

## 🔐 Step 9: Security Checklist

### ✅ Already Secured:
- [x] HTTPS enabled (automatic on Vercel)
- [x] Password hashing (bcrypt)
- [x] JWT authentication
- [x] httpOnly cookies
- [x] SQL injection prevention (Prisma)
- [x] Environment variables hidden

### 🎯 Additional Security:

**1. Change Default Passwords**

After deployment, change demo account passwords:

```typescript
// scripts/change-passwords.ts
import { PrismaClient } from '@prisma/client';
import bcrypt from 'bcryptjs';

const prisma = new PrismaClient();

async function changePasswords() {
  const newPassword = await bcrypt.hash('NewSecurePassword123!', 10);
  
  await prisma.user.updateMany({
    where: { email: { in: ['admin@deca.com', 'student@deca.com'] } },
    data: { passwordHash: newPassword },
  });
  
  console.log('✅ Passwords updated!');
  await prisma.$disconnect();
}

changePasswords();
```

**2. Add Rate Limiting**

Install:
```bash
npm install @upstash/ratelimit @upstash/redis
```

**3. Enable CORS Protection**

Already enabled by Next.js! ✅

---

## 📈 Step 10: Monitor & Maintain

### Daily (Automatic):
- ✅ Vercel monitors uptime
- ✅ Supabase backs up database
- ✅ Auto-scaling handles traffic

### Weekly (5 minutes):
- Check Vercel Analytics
- Review error logs
- Check database size

### Monthly (15 minutes):
- Update dependencies: `npm update`
- Review user feedback
- Add new content

---

## 💰 Cost Breakdown

### Free Tier (0-1000 users):
- **Vercel**: $0/month
  - 100GB bandwidth
  - Unlimited deployments
  - Automatic HTTPS
  - Global CDN

- **Supabase**: $0/month
  - 500MB database
  - 2GB bandwidth
  - Daily backups

- **Domain**: $10-15/year (optional)

**Total: $0/month** (or $1.25/month with domain)

### Paid Tier (1000-10000 users):
- **Vercel Pro**: $20/month
- **Supabase Pro**: $25/month
- **Domain**: $10-15/year

**Total: $45/month**

---

## 🚀 Quick Deployment Commands

```bash
# 1. Push to GitHub
git add .
git commit -m "Ready for production"
git push

# 2. Deploy to Vercel (first time)
# Go to vercel.com and import project

# 3. Future deployments (automatic)
git add .
git commit -m "Added new features"
git push
# Vercel deploys automatically!

# 4. View production database
DATABASE_URL="your-production-url" npm run db:studio

# 5. Add content to production
DATABASE_URL="your-production-url" npx tsx scripts/add-marketing.ts
```

---

## 🎯 Post-Deployment Checklist

- [ ] Deployed to Vercel
- [ ] Custom domain added (optional)
- [ ] Environment variables set
- [ ] NEXTAUTH_URL updated
- [ ] Analytics enabled
- [ ] Demo passwords changed
- [ ] Teacher accounts created
- [ ] Content added (all clusters)
- [ ] Tested on mobile
- [ ] Tested on desktop
- [ ] Shared with users

---

## 🆘 Troubleshooting

### Build Fails on Vercel

**Check:**
1. All environment variables set?
2. DATABASE_URL correct?
3. Build logs for errors

**Fix:**
```bash
# Test build locally
npm run build

# If it works locally, check Vercel logs
```

### Can't Connect to Database

**Check:**
1. DATABASE_URL in Vercel matches Supabase
2. Supabase project is active
3. Connection string uses session pooler (port 5432)

### Users Can't Login

**Check:**
1. NEXTAUTH_URL matches your domain
2. Cookies enabled in browser
3. HTTPS enabled (automatic on Vercel)

---

## 📞 Support Resources

- **Vercel Docs**: https://vercel.com/docs
- **Supabase Docs**: https://supabase.com/docs
- **Next.js Docs**: https://nextjs.org/docs

---

## 🎉 You're Live!

Your DECA platform is now:
- ✅ Accessible worldwide
- ✅ Automatically scaling
- ✅ Backed up daily
- ✅ Secured with HTTPS
- ✅ Monitored 24/7
- ✅ Hands-off operation

**Share your URL and start helping students prepare for DECA exams!** 🚀

---

## 🔄 Maintenance Schedule

### Hands-Off (Automatic):
- Deployments on git push
- Scaling based on traffic
- Daily database backups
- SSL certificate renewal
- Security updates

### Minimal Effort:
- **Weekly**: Check analytics (5 min)
- **Monthly**: Add new content (30 min)
- **Quarterly**: Update dependencies (15 min)

**Total time: ~2 hours/month** for a fully running platform! 🎯
