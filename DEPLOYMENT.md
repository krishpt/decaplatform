# Deployment Guide

Complete guide to deploying your DECA platform to production.

## 🚀 Quick Deploy (Vercel + Supabase)

**Time: ~10 minutes | Cost: $0/month**

### Step 1: Setup Supabase Database

1. Go to https://supabase.com
2. Click "New Project"
3. Choose organization and project name
4. Set a strong database password (save it!)
5. Select region closest to your users
6. Wait 2 minutes for project creation

7. Get connection string:
   - Go to Settings → Database
   - Find "Connection string" section
   - Copy the "Connection pooling" URL
   - Replace `[YOUR-PASSWORD]` with your password

Example:
```
postgresql://postgres.abcdefgh:[PASSWORD]@db.abcdefgh.supabase.co:6543/postgres?pgbouncer=true
```

### Step 2: Push Code to GitHub

```bash
cd /Users/krishpt/CascadeProjects/deca-platform

# Initialize git (if not already)
git init
git add .
git commit -m "Initial commit"

# Create GitHub repo and push
gh repo create deca-platform --public --source=. --remote=origin --push
# Or manually create repo on GitHub and:
git remote add origin https://github.com/YOUR-USERNAME/deca-platform.git
git push -u origin main
```

### Step 3: Deploy to Vercel

1. Go to https://vercel.com
2. Click "Add New Project"
3. Import your GitHub repository
4. Configure project:
   - Framework Preset: Next.js
   - Root Directory: ./
   - Build Command: `npm run build`
   - Output Directory: .next

5. Add Environment Variables:

```env
DATABASE_URL=postgresql://postgres.xxx:[PASSWORD]@db.xxx.supabase.co:6543/postgres?pgbouncer=true
JWT_SECRET=your-super-secret-jwt-key-min-32-chars-abc123xyz789
NEXTAUTH_SECRET=your-nextauth-secret-key-min-32-chars-def456uvw
NEXTAUTH_URL=https://your-app.vercel.app
NODE_ENV=production
```

6. Click "Deploy"

### Step 4: Setup Database

After deployment, run migrations:

```bash
# Install Vercel CLI
npm i -g vercel

# Login
vercel login

# Link to your project
vercel link

# Run migrations
vercel env pull .env.production
DATABASE_URL="your-production-url" npx prisma db push
DATABASE_URL="your-production-url" npm run db:seed
DATABASE_URL="your-production-url" npm run migrate
```

Or use Supabase SQL Editor:
1. Go to Supabase → SQL Editor
2. Copy schema from `prisma/schema.prisma`
3. Generate SQL and run it

### Step 5: Test Production

1. Visit your Vercel URL
2. Register a new account
3. Take a test
4. Verify everything works

## 🔧 Alternative Deployments

### Railway (All-in-One)

**Pros**: Database included, easy setup
**Cons**: Free tier limited to 500 hours/month

1. Go to https://railway.app
2. Click "New Project"
3. Select "Deploy from GitHub repo"
4. Add PostgreSQL service
5. Add environment variables
6. Deploy!

### DigitalOcean App Platform

**Pros**: Good performance, predictable pricing
**Cost**: $5/month for app + $15/month for database

1. Create account at https://digitalocean.com
2. Create App → Import from GitHub
3. Add Managed PostgreSQL database
4. Configure environment variables
5. Deploy

### AWS (Advanced)

**Pros**: Scalable, professional
**Cons**: Complex setup, higher cost

Components:
- **Frontend**: AWS Amplify or EC2
- **Database**: RDS PostgreSQL
- **Storage**: S3 (for future file uploads)
- **CDN**: CloudFront

## 🔐 Security Checklist

Before going live:

- [ ] Change all default passwords
- [ ] Use strong JWT_SECRET (32+ characters)
- [ ] Enable HTTPS (automatic on Vercel)
- [ ] Set secure CORS policies
- [ ] Enable rate limiting
- [ ] Add CSP headers
- [ ] Regular database backups
- [ ] Monitor error logs
- [ ] Set up uptime monitoring

### Add Rate Limiting

Create `src/middleware.ts`:

```typescript
import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';

const rateLimit = new Map();

export function middleware(request: NextRequest) {
  const ip = request.ip ?? 'anonymous';
  const now = Date.now();
  const windowMs = 60 * 1000; // 1 minute
  const maxRequests = 100;

  if (!rateLimit.has(ip)) {
    rateLimit.set(ip, { count: 1, resetTime: now + windowMs });
  } else {
    const record = rateLimit.get(ip);
    if (now > record.resetTime) {
      record.count = 1;
      record.resetTime = now + windowMs;
    } else {
      record.count++;
      if (record.count > maxRequests) {
        return new NextResponse('Too Many Requests', { status: 429 });
      }
    }
  }

  return NextResponse.next();
}

export const config = {
  matcher: '/api/:path*',
};
```

## 📊 Monitoring & Analytics

### Vercel Analytics

Add to `src/app/layout.tsx`:

```typescript
import { Analytics } from '@vercel/analytics/react';

export default function RootLayout({ children }) {
  return (
    <html>
      <body>
        {children}
        <Analytics />
      </body>
    </html>
  );
}
```

### Error Tracking (Sentry)

```bash
npm install @sentry/nextjs
npx @sentry/wizard -i nextjs
```

### Database Monitoring

Supabase provides built-in:
- Query performance
- Connection pooling stats
- Database size
- Active connections

## 🔄 CI/CD Pipeline

### GitHub Actions

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Production

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node
        uses: actions/setup-node@v3
        with:
          node-version: 18
          
      - name: Install dependencies
        run: npm ci
        
      - name: Run tests
        run: npm test
        
      - name: Build
        run: npm run build
        
      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v20
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.ORG_ID }}
          vercel-project-id: ${{ secrets.PROJECT_ID }}
```

## 💾 Backup Strategy

### Automated Backups (Supabase)

1. Go to Database → Backups
2. Enable Point-in-Time Recovery (PITR)
3. Set retention period (7 days free)

### Manual Backup

```bash
# Backup database
pg_dump $DATABASE_URL > backup-$(date +%Y%m%d).sql

# Restore database
psql $DATABASE_URL < backup-20250106.sql
```

### Backup Script

Create `scripts/backup.sh`:

```bash
#!/bin/bash
DATE=$(date +%Y%m%d-%H%M%S)
BACKUP_DIR="./backups"
mkdir -p $BACKUP_DIR

echo "Backing up database..."
pg_dump $DATABASE_URL > "$BACKUP_DIR/backup-$DATE.sql"

echo "Compressing..."
gzip "$BACKUP_DIR/backup-$DATE.sql"

echo "Backup complete: $BACKUP_DIR/backup-$DATE.sql.gz"

# Keep only last 7 backups
ls -t $BACKUP_DIR/backup-*.sql.gz | tail -n +8 | xargs rm -f
```

Run daily:
```bash
chmod +x scripts/backup.sh
crontab -e
# Add: 0 2 * * * /path/to/scripts/backup.sh
```

## 🌍 Custom Domain

### Add Domain to Vercel

1. Go to Project Settings → Domains
2. Add your domain (e.g., deca-practice.com)
3. Update DNS records:
   - Type: CNAME
   - Name: @
   - Value: cname.vercel-dns.com

4. Wait for DNS propagation (5-60 minutes)

### Update Environment Variables

```env
NEXTAUTH_URL=https://deca-practice.com
```

Redeploy after changing.

## 📈 Scaling

### Database Optimization

```sql
-- Add indexes for common queries
CREATE INDEX idx_attempts_user ON "TestAttempt"("userId", "completedAt");
CREATE INDEX idx_questions_exam ON "Question"("examId", "displayOrder");
CREATE INDEX idx_answers_attempt ON "UserAnswer"("attemptId");
```

### Caching Strategy

Add Redis for session caching:

```bash
npm install ioredis
```

```typescript
import Redis from 'ioredis';

const redis = new Redis(process.env.REDIS_URL);

// Cache user data
await redis.setex(`user:${userId}`, 3600, JSON.stringify(user));
```

### CDN for Static Assets

Vercel automatically uses CDN for:
- Images
- CSS/JS bundles
- Static files

## 🧪 Pre-Launch Checklist

- [ ] All environment variables set
- [ ] Database migrated and seeded
- [ ] SSL certificate active (HTTPS)
- [ ] Custom domain configured
- [ ] Error tracking enabled
- [ ] Analytics enabled
- [ ] Backup system running
- [ ] Load testing completed
- [ ] Security audit passed
- [ ] Terms of Service added
- [ ] Privacy Policy added
- [ ] Contact/Support page created

## 📱 Post-Launch

### Week 1
- [ ] Monitor error logs daily
- [ ] Check database performance
- [ ] Verify all features work
- [ ] Gather user feedback
- [ ] Fix critical bugs

### Week 2-4
- [ ] Analyze usage patterns
- [ ] Optimize slow queries
- [ ] Add requested features
- [ ] Improve documentation
- [ ] Plan marketing strategy

### Ongoing
- [ ] Weekly database backups
- [ ] Monthly security updates
- [ ] Quarterly feature releases
- [ ] Regular performance audits

## 🆘 Troubleshooting Production

### App won't start
```bash
# Check logs
vercel logs

# Check environment variables
vercel env ls
```

### Database connection errors
```bash
# Test connection
psql $DATABASE_URL -c "SELECT 1;"

# Check connection pool
# Supabase: Settings → Database → Connection Pooling
```

### Slow performance
```bash
# Check database queries
npm run db:studio

# Enable query logging in Prisma
# Add to schema.prisma:
# log = ["query", "info", "warn", "error"]
```

## 💰 Cost Estimates

### Free Tier (Good for 100-1000 users)
- Vercel: Free (Hobby plan)
- Supabase: Free (500MB database)
- **Total: $0/month**

### Starter (1000-10000 users)
- Vercel: $20/month (Pro plan)
- Supabase: $25/month (Pro plan, 8GB)
- **Total: $45/month**

### Growth (10000+ users)
- Vercel: $20/month
- Supabase: $100/month (Team plan)
- Redis: $10/month
- **Total: $130/month**

## 📞 Support Resources

- Vercel Docs: https://vercel.com/docs
- Supabase Docs: https://supabase.com/docs
- Next.js Docs: https://nextjs.org/docs
- Prisma Docs: https://prisma.io/docs

---

**Ready to launch? Follow this guide step-by-step and you'll be live in under an hour!**
