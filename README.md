# DECA Practice Test Platform - Full Stack Application

A comprehensive, production-ready DECA exam preparation platform built with Next.js 14, TypeScript, Prisma, and PostgreSQL.

## 🚀 Features

### For Students
- **User Authentication** - Secure registration and login with JWT
- **Multiple Clusters** - Finance, Marketing, Hospitality, and more
- **Unlimited Exams** - Multiple practice exams per cluster
- **Customizable Tests** - Adjust time limits, pass rates, question shuffling
- **Real-time Timer** - Countdown timer with auto-submit
- **Instant Feedback** - Optional immediate answer validation
- **Comprehensive Review** - Detailed answer explanations after completion
- **Progress Tracking** - Dashboard with stats and performance analytics
- **Test History** - View all past attempts with scores
- **Keyboard Shortcuts** - Navigate efficiently during tests

### For Administrators
- **Question Management** - Easy import/export of questions
- **User Management** - View and manage student accounts
- **Analytics** - Track overall platform usage and performance
- **Cluster Management** - Add/edit exam clusters and categories

## 📋 Tech Stack

- **Frontend**: Next.js 14 (App Router), React, TypeScript, Tailwind CSS
- **Backend**: Next.js API Routes, Prisma ORM
- **Database**: PostgreSQL
- **Authentication**: JWT with httpOnly cookies
- **Validation**: Zod
- **Icons**: Lucide React
- **Date Handling**: date-fns

## 🛠️ Setup Instructions

### Prerequisites

- Node.js 18+ installed
- PostgreSQL database (local or cloud)
- Git

### 1. Clone and Install

```bash
cd /Users/krishpt/CascadeProjects/deca-platform
npm install
```

### 2. Database Setup

#### Option A: Local PostgreSQL

Install PostgreSQL locally:
```bash
# macOS
brew install postgresql@15
brew services start postgresql@15

# Create database
createdb deca_platform
```

#### Option B: Cloud Database (Recommended)

Use a free PostgreSQL database from:
- **Supabase** (https://supabase.com) - Free tier with 500MB
- **Railway** (https://railway.app) - Free tier with 512MB
- **Neon** (https://neon.tech) - Free tier with 3GB

### 3. Environment Variables

Create `.env` file:

```bash
cp .env.example .env
```

Edit `.env` with your database URL:

```env
DATABASE_URL="postgresql://user:password@localhost:5432/deca_platform"
JWT_SECRET="your-super-secret-jwt-key-change-this"
NEXTAUTH_SECRET="your-nextauth-secret-key"
NEXTAUTH_URL="http://localhost:3000"
NODE_ENV="development"
```

**For Supabase:**
1. Go to Project Settings → Database
2. Copy the "Connection string" under "Connection pooling"
3. Replace `[YOUR-PASSWORD]` with your database password

### 4. Database Migration

```bash
# Push schema to database
npm run db:push

# Seed demo users
npm run db:seed
```

This creates:
- Admin account: `admin@deca.com` / `admin123`
- Student account: `student@deca.com` / `student123`

### 5. Import Questions from HTML File

Edit `scripts/migrate-from-html.ts` and paste your question data from the HTML file into the `QUESTION_BANK` constant.

Then run:

```bash
npm run migrate
```

### 6. Start Development Server

```bash
npm run dev
```

Open http://localhost:3000

## 📁 Project Structure

```
deca-platform/
├── src/
│   ├── app/                      # Next.js 14 App Router
│   │   ├── api/                  # API Routes
│   │   │   ├── auth/            # Authentication endpoints
│   │   │   ├── clusters/        # Cluster endpoints
│   │   │   ├── exams/           # Exam endpoints
│   │   │   ├── attempts/        # Test attempt endpoints
│   │   │   └── stats/           # Statistics endpoints
│   │   ├── dashboard/           # Student dashboard
│   │   ├── clusters/            # Cluster selection
│   │   ├── exam/                # Exam info and test taking
│   │   ├── results/             # Test results and review
│   │   ├── history/             # Test history
│   │   ├── login/               # Login page
│   │   ├── register/            # Registration page
│   │   └── page.tsx             # Landing page
│   ├── components/              # React components
│   │   └── Header.tsx           # Navigation header
│   ├── lib/                     # Utilities
│   │   ├── prisma.ts           # Prisma client
│   │   └── auth.ts             # Auth utilities
│   └── types/                   # TypeScript types
│       └── index.ts
├── prisma/
│   ├── schema.prisma           # Database schema
│   └── seed.ts                 # Seed data
├── scripts/
│   └── migrate-from-html.ts   # Import questions from HTML
├── package.json
├── tsconfig.json
├── tailwind.config.ts
└── next.config.js
```

## 🗄️ Database Schema

### Core Tables

- **User** - User accounts with authentication
- **Cluster** - Exam categories (Finance, Marketing, etc.)
- **Exam** - Individual exams within clusters
- **Question** - Exam questions with choices and answers
- **TestAttempt** - User test sessions
- **UserAnswer** - Individual question responses
- **UserStats** - Aggregated user statistics

## 🔐 Authentication Flow

1. User registers/logs in
2. JWT token generated and stored in httpOnly cookie
3. Token validated on each API request
4. User data retrieved from database
5. Protected routes check authentication status

## 📝 Adding New Content

### Add a New Cluster

Edit `scripts/migrate-from-html.ts`:

```typescript
{
  id: 'marketing',
  name: 'Marketing Cluster',
  description: 'Marketing management and advertising',
  icon: '📊',
  displayOrder: 2,
  exams: [...]
}
```

### Add a New Exam

```typescript
{
  id: 'marketing-practice-1',
  name: 'Marketing Practice Exam 1',
  description: 'Comprehensive marketing exam',
  timeMinutes: 60,
  passingScore: 70,
  questions: [...]
}
```

### Add Questions

```typescript
{
  id: 1,
  question: "What are the 4 Ps of marketing?",
  choices: [
    "Product, Price, Place, Promotion",
    "People, Process, Physical, Proof",
    "Plan, Prepare, Present, Perform",
    "Profit, Purpose, Position, Power"
  ],
  answer: 0  // 0-based index (0 = first choice)
}
```

Then run: `npm run migrate`

## 🚀 Deployment

### Deploy to Vercel (Recommended)

1. Push code to GitHub
2. Go to https://vercel.com
3. Import your repository
4. Add environment variables:
   - `DATABASE_URL`
   - `JWT_SECRET`
   - `NEXTAUTH_SECRET`
   - `NEXTAUTH_URL` (your production URL)
5. Deploy!

### Database Setup for Production

Use Supabase or Railway for production database:

**Supabase:**
1. Create project at https://supabase.com
2. Get connection string from Settings → Database
3. Use "Connection pooling" URL for better performance
4. Add to Vercel environment variables

**Railway:**
1. Create project at https://railway.app
2. Add PostgreSQL service
3. Copy DATABASE_URL from service variables
4. Add to Vercel environment variables

### Post-Deployment

1. Run migrations: `npx prisma db push`
2. Seed database: `npm run db:seed`
3. Import questions: `npm run migrate`

## 📊 API Endpoints

### Authentication
- `POST /api/auth/register` - Create new account
- `POST /api/auth/login` - Login
- `POST /api/auth/logout` - Logout
- `GET /api/auth/me` - Get current user

### Clusters & Exams
- `GET /api/clusters` - List all clusters
- `GET /api/clusters/[id]/exams` - List exams in cluster
- `GET /api/exams/[id]` - Get exam details
- `GET /api/exams/[id]/questions` - Get exam questions

### Test Attempts
- `POST /api/attempts` - Create new attempt
- `GET /api/attempts` - List user attempts
- `GET /api/attempts/[id]` - Get attempt details
- `POST /api/attempts/[id]/submit` - Submit test

### Statistics
- `GET /api/stats` - Get user statistics

## 🎨 Customization

### Styling

Edit `src/app/globals.css` to customize colors:

```css
:root {
  --bg-primary: #0f1724;
  --accent: #06b6d4;
  --success: #10b981;
  --danger: #ef4444;
}
```

### Branding

Edit `src/components/Header.tsx` and `src/app/page.tsx` to update:
- Logo
- Company name
- Colors
- Footer text

## 🧪 Testing

### Manual Testing Checklist

- [ ] User registration
- [ ] User login/logout
- [ ] View clusters
- [ ] View exams in cluster
- [ ] Start exam
- [ ] Answer questions
- [ ] Submit exam
- [ ] View results
- [ ] Review answers
- [ ] View test history
- [ ] Dashboard statistics

### Test Accounts

After seeding:
- Admin: `admin@deca.com` / `admin123`
- Student: `student@deca.com` / `student123`

## 🐛 Troubleshooting

### Database Connection Issues

```bash
# Check PostgreSQL is running
pg_isready

# Test connection
psql -d deca_platform

# Reset database
npm run db:push -- --force-reset
```

### Prisma Issues

```bash
# Regenerate Prisma client
npx prisma generate

# View database in browser
npm run db:studio
```

### Build Errors

```bash
# Clear Next.js cache
rm -rf .next

# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install
```

## 📈 Performance Optimization

- Questions are paginated in database queries
- Images are optimized with Next.js Image component
- API routes use proper caching headers
- Database queries use indexes for performance
- JWT tokens reduce database lookups

## 🔒 Security Features

- Passwords hashed with bcrypt
- JWT tokens in httpOnly cookies
- SQL injection prevention via Prisma
- XSS protection via React
- CSRF protection via SameSite cookies
- Input validation with Zod
- Rate limiting (add in production)

## 📱 Mobile Responsive

The entire platform is fully responsive and works on:
- Desktop (1920px+)
- Laptop (1280px+)
- Tablet (768px+)
- Mobile (375px+)

## 🎯 Future Enhancements

- [ ] Admin dashboard for question management
- [ ] Bulk question import from CSV
- [ ] Performance analytics charts
- [ ] Email notifications
- [ ] Social authentication (Google, Microsoft)
- [ ] Study mode (untimed practice)
- [ ] Bookmarking difficult questions
- [ ] Leaderboards
- [ ] PDF certificate generation
- [ ] Mobile app (React Native)

## 📄 License

MIT License - Free for educational use

## 🤝 Support

For issues or questions:
1. Check this README
2. Review the code comments
3. Check Prisma documentation
4. Check Next.js documentation

## 🎓 Learning Resources

- [Next.js Documentation](https://nextjs.org/docs)
- [Prisma Documentation](https://www.prisma.io/docs)
- [TypeScript Handbook](https://www.typescriptlang.org/docs)
- [Tailwind CSS](https://tailwindcss.com/docs)

---

**Built with ❤️ for DECA students**
