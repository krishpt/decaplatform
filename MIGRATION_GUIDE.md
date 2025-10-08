# Migration Guide: HTML to Full-Stack Platform

This guide explains how to migrate your existing single-file HTML DECA test to the full-stack platform.

## 📋 What Gets Migrated

From your HTML file:
- ✅ All 100 Finance questions
- ✅ Question text and choices
- ✅ Correct answers
- ✅ Cluster structure
- ✅ Exam settings (time, passing score)

What's NEW in the platform:
- ✅ User accounts and authentication
- ✅ Test history and progress tracking
- ✅ Multiple users can take tests
- ✅ Results are saved permanently
- ✅ Admin panel for managing content
- ✅ Analytics and statistics

## 🔄 Migration Steps

### Step 1: Extract Questions from HTML

Open your HTML file at:
```
/Users/krishpt/CascadeProjects/deca-finance-test/index.html
```

Find the `QUESTION_BANK` section (around line 250-388). It looks like:

```javascript
const QUESTION_BANK = {
  clusters: [
    {
      id: 'finance',
      name: 'Finance Cluster',
      description: 'Financial services, accounting, and business finance',
      icon: '💰',
      exams: [
        {
          id: 'finance-practice-1',
          name: 'Finance Practice Exam 1',
          description: 'Complete 100-question practice exam covering all finance topics',
          timeMinutes: 60,
          questions: [
            {"id":1,"question":"...","choices":["A","B","C","D"],"answer":0},
            // ... all 100 questions
          ]
        }
      ]
    }
  ]
};
```

### Step 2: Copy to Migration Script

1. Open `scripts/migrate-from-html.ts`
2. Find the `QUESTION_BANK` constant (line 5)
3. Replace it with your copied data
4. Make sure the structure matches exactly

### Step 3: Run Migration

```bash
npm run migrate
```

You should see:
```
Starting migration...
Clearing existing data...
Creating cluster: Finance Cluster
  Creating exam: Finance Practice Exam 1
    Creating 100 questions...
      Created questions 1 to 50
      Created questions 51 to 100

✅ Migration completed successfully!

Summary:
- Clusters: 1
- Exams: 1
- Questions: 100
```

### Step 4: Verify Migration

```bash
# Open database GUI
npm run db:studio
```

Check:
- ✅ Cluster table has 1 entry
- ✅ Exam table has 1 entry
- ✅ Question table has 100 entries

## 📊 Data Structure Comparison

### HTML (Old)
```javascript
{
  id: 1,
  question: "Question text?",
  choices: ["A", "B", "C", "D"],
  answer: 0  // 0-based index
}
```

### Database (New)
```typescript
{
  id: "uuid",
  examId: "finance-practice-1",
  questionText: "Question text?",
  choices: ["A", "B", "C", "D"],  // Stored as JSON
  correctAnswer: 0,  // 0-based index
  displayOrder: 1,
  explanation: null,  // Optional
  difficulty: null    // Optional
}
```

## 🆕 Adding More Content

### Add a Second Finance Exam

Edit `scripts/migrate-from-html.ts`:

```typescript
exams: [
  {
    id: 'finance-practice-1',
    name: 'Finance Practice Exam 1',
    // ... existing exam
  },
  {
    id: 'finance-practice-2',
    name: 'Finance Practice Exam 2',
    description: 'Advanced finance topics',
    timeMinutes: 90,
    passingScore: 75,
    questions: [
      // Add 100 new questions here
    ]
  }
]
```

### Add Marketing Cluster

```typescript
clusters: [
  {
    id: 'finance',
    // ... existing finance cluster
  },
  {
    id: 'marketing',
    name: 'Marketing Cluster',
    description: 'Marketing management, advertising, and promotion',
    icon: '📊',
    displayOrder: 2,
    exams: [
      {
        id: 'marketing-practice-1',
        name: 'Marketing Practice Exam 1',
        description: 'Comprehensive marketing exam',
        timeMinutes: 60,
        passingScore: 70,
        questions: [
          {"id":1,"question":"What are the 4 Ps?","choices":["..."],"answer":0},
          // ... more questions
        ]
      }
    ]
  }
]
```

Then run: `npm run migrate`

## 🔧 Advanced: Bulk Import from CSV

If you have questions in CSV format:

### CSV Format
```csv
question,choice_a,choice_b,choice_c,choice_d,correct_answer,explanation
"Question text?","Choice A","Choice B","Choice C","Choice D",0,"Optional explanation"
```

### Convert to JSON

Create `scripts/csv-to-json.ts`:

```typescript
import fs from 'fs';
import { parse } from 'csv-parse/sync';

const csv = fs.readFileSync('questions.csv', 'utf-8');
const records = parse(csv, { columns: true });

const questions = records.map((row: any, idx: number) => ({
  id: idx + 1,
  question: row.question,
  choices: [row.choice_a, row.choice_b, row.choice_c, row.choice_d],
  answer: parseInt(row.correct_answer),
  explanation: row.explanation || null
}));

console.log(JSON.stringify(questions, null, 2));
```

Run:
```bash
npx tsx scripts/csv-to-json.ts > questions.json
```

## 🎯 Migration Checklist

- [ ] Install dependencies (`npm install`)
- [ ] Setup database (Supabase or local)
- [ ] Create `.env` file
- [ ] Run `npm run db:push`
- [ ] Run `npm run db:seed`
- [ ] Copy QUESTION_BANK from HTML
- [ ] Paste into `scripts/migrate-from-html.ts`
- [ ] Run `npm run migrate`
- [ ] Verify in database GUI (`npm run db:studio`)
- [ ] Start app (`npm run dev`)
- [ ] Test login and take exam
- [ ] Deploy to production

## 🔄 Re-running Migration

If you need to re-import (e.g., fixed questions):

```bash
# This will DELETE all existing data and re-import
npm run migrate
```

**Warning**: This deletes:
- All test attempts
- All user answers
- All questions
- All exams
- All clusters

Users and their accounts are preserved.

## 📝 Updating Individual Questions

Instead of re-running full migration, you can update questions directly:

### Using Database GUI
```bash
npm run db:studio
```
1. Navigate to Question table
2. Find the question
3. Edit fields
4. Save

### Using Prisma Client

Create `scripts/update-question.ts`:

```typescript
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function updateQuestion() {
  await prisma.question.update({
    where: { id: 'question-uuid-here' },
    data: {
      questionText: 'Updated question text',
      choices: ['New A', 'New B', 'New C', 'New D'],
      correctAnswer: 1,
      explanation: 'Added explanation'
    }
  });
}

updateQuestion();
```

## 🚨 Common Migration Issues

### Issue: "Questions not showing"
**Solution**: Check exam is active
```typescript
await prisma.exam.update({
  where: { id: 'finance-practice-1' },
  data: { isActive: true }
});
```

### Issue: "Wrong answer marked as correct"
**Solution**: Remember answers are 0-based
- A = 0
- B = 1
- C = 2
- D = 3

### Issue: "Migration fails halfway"
**Solution**: Clear database and retry
```bash
npx prisma db push --force-reset
npm run migrate
```

## 📊 Data Validation

After migration, verify:

```bash
# Count questions
npx prisma studio
# Or use SQL
psql $DATABASE_URL -c "SELECT COUNT(*) FROM \"Question\";"

# Check for missing answers
psql $DATABASE_URL -c "SELECT * FROM \"Question\" WHERE \"correctAnswer\" IS NULL;"

# Verify all choices have 4 options
psql $DATABASE_URL -c "SELECT id FROM \"Question\" WHERE jsonb_array_length(choices) != 4;"
```

## 🎓 Best Practices

1. **Backup before migration**: Export existing data
2. **Test locally first**: Don't migrate directly to production
3. **Validate questions**: Check all answers are correct
4. **Use consistent IDs**: Keep exam IDs stable
5. **Add explanations**: Help students learn from mistakes
6. **Set difficulty levels**: Track question difficulty
7. **Version control**: Commit migration scripts to git

## 🆘 Rollback

If migration goes wrong:

```bash
# Reset database
npx prisma db push --force-reset

# Re-run seed
npm run db:seed

# Try migration again
npm run migrate
```

## 📈 Next Steps After Migration

1. ✅ Add more exams to Finance cluster
2. ✅ Create Marketing cluster
3. ✅ Create Hospitality cluster
4. ✅ Add question explanations
5. ✅ Set difficulty levels
6. ✅ Invite students to create accounts
7. ✅ Monitor usage and performance

---

**Need help?** Check README.md or SETUP.md for more details.
