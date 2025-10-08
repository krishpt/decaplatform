# 🔗 Connect Supabase Database

## Step 1: Get Connection String from Supabase

1. **Go to your Supabase project dashboard**
2. **Click on**: Settings (gear icon in sidebar)
3. **Click on**: Database
4. **Scroll down to**: "Connection string" section
5. **Find**: "Connection pooling" (NOT "Connection string")
6. **Copy the URL** that looks like:
   ```
   postgresql://postgres.xxxxxxxxxxxxx:[YOUR-PASSWORD]@aws-0-us-east-1.pooler.supabase.com:6543/postgres?pgbouncer=true
   ```
7. **Replace** `[YOUR-PASSWORD]` with your actual database password

## Step 2: Update .env File

```bash
cd /Users/krishpt/CascadeProjects/deca-platform

# Open .env file in VS Code or nano
code .env
# OR
nano .env
```

**Replace this line:**
```env
DATABASE_URL="postgresql://localhost:5432/deca_platform?schema=public"
```

**With your Supabase URL:**
```env
DATABASE_URL="postgresql://postgres.xxxxx:[YOUR-PASSWORD]@aws-0-us-east-1.pooler.supabase.com:6543/postgres?pgbouncer=true"
```

**Save the file!**

## Step 3: Setup Database Schema

```bash
cd /Users/krishpt/CascadeProjects/deca-platform
npm run db:push
```

This will:
- Create all 8 tables
- Set up relationships
- Add indexes
- Takes ~10 seconds

## Step 4: Create Demo Users

```bash
npm run db:seed
```

This creates:
- **Admin**: admin@deca.com / admin123
- **Student**: student@deca.com / student123

## Step 5: Start the App

```bash
npm run dev
```

Open: http://localhost:3000

## Step 6: Test It!

1. Go to http://localhost:3000
2. Click "Login"
3. Use: student@deca.com / student123
4. You should see the dashboard!

## Step 7: Import Your Questions

```bash
# Open the migration script
code scripts/migrate-from-html.ts

# Copy your QUESTION_BANK from:
# /Users/krishpt/CascadeProjects/deca-finance-test/index.html
# Lines 250-388

# Paste it into migrate-from-html.ts
# Then run:
npm run migrate
```

## ✅ Verification Checklist

- [ ] Got Supabase connection string
- [ ] Updated .env file
- [ ] Ran `npm run db:push` (created tables)
- [ ] Ran `npm run db:seed` (created users)
- [ ] Ran `npm run dev` (started app)
- [ ] Opened http://localhost:3000
- [ ] Logged in successfully
- [ ] Imported questions

## 🎉 You're Live!

Once all steps are done, you have:
- ✅ Working database
- ✅ User authentication
- ✅ Full application running
- ✅ Ready to use!

## 🐛 Troubleshooting

### Can't connect to database?
```bash
# Test connection
psql "postgresql://postgres.xxxxx:[PASSWORD]@aws-0-us-east-1.pooler.supabase.com:6543/postgres" -c "SELECT 1;"
```

### Wrong password?
- Go to Supabase → Settings → Database
- Click "Reset database password"
- Update .env with new password

### Tables not created?
```bash
# Force recreate
npm run reset
```

## 📊 View Your Database

**Option 1: Supabase Dashboard**
- Go to Supabase → Table Editor
- See all your tables

**Option 2: Prisma Studio**
```bash
npm run db:studio
```
Opens at http://localhost:5555

## 🚀 Next Steps

After everything works:
1. Import your 100 Finance questions
2. Add more clusters (Marketing, Hospitality)
3. Customize branding
4. Deploy to production (see DEPLOYMENT.md)

---

**Need help? The connection string is the most important part!**
