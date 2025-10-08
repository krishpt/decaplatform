# 📚 How to Add New Clusters, Exams, and Questions

Your platform is already designed to handle unlimited clusters and exams! Here's how to add more content.

## 🎯 Method 1: Using Scripts (Easiest)

### Add a New Cluster (e.g., Marketing)

Create a new file: `scripts/add-marketing.ts`

```typescript
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function addMarketing() {
  console.log('Adding Marketing Cluster...');

  // 1. Create the cluster
  await prisma.cluster.create({
    data: {
      id: 'marketing',
      name: 'Marketing Cluster',
      description: 'Marketing management, advertising, and promotion',
      icon: '📊',
      displayOrder: 2,
      isActive: true,
    },
  });

  // 2. Create an exam
  await prisma.exam.create({
    data: {
      id: 'marketing-practice-1',
      clusterId: 'marketing',
      name: 'Marketing Practice Exam 1',
      description: 'Comprehensive marketing practice exam',
      timeMinutes: 60,
      passingScore: 70,
      isActive: true,
    },
  });

  // 3. Add questions
  const questions = [
    {
      "id": 1,
      "question": "What are the 4 Ps of marketing?",
      "choices": [
        "Product, Price, Place, Promotion",
        "People, Process, Physical, Proof",
        "Plan, Prepare, Present, Perform",
        "Profit, Purpose, Position, Power"
      ],
      "answer": 0
    },
    {
      "id": 2,
      "question": "What is market segmentation?",
      "choices": [
        "Dividing the market into distinct groups",
        "Combining all markets together",
        "Selling to everyone equally",
        "Ignoring customer differences"
      ],
      "answer": 0
    },
    // Add more questions here...
  ];

  await prisma.question.createMany({
    data: questions.map((q, idx) => ({
      examId: 'marketing-practice-1',
      questionText: q.question,
      choices: q.choices,
      correctAnswer: q.answer,
      displayOrder: idx + 1,
    })),
  });

  console.log('✅ Marketing cluster added!');
  await prisma.$disconnect();
}

addMarketing();
```

**Run it:**
```bash
npx tsx scripts/add-marketing.ts
```

### Add More Exams to Existing Cluster

Create: `scripts/add-finance-exam-2.ts`

```typescript
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function addFinanceExam2() {
  await prisma.exam.create({
    data: {
      id: 'finance-practice-2',
      clusterId: 'finance', // Use existing cluster
      name: 'Finance Practice Exam 2',
      description: 'Advanced finance topics',
      timeMinutes: 90,
      passingScore: 75,
      isActive: true,
    },
  });

  const questions = [
    // Your 100 new questions here
  ];

  await prisma.question.createMany({
    data: questions.map((q, idx) => ({
      examId: 'finance-practice-2',
      questionText: q.question,
      choices: q.choices,
      correctAnswer: q.answer,
      displayOrder: idx + 1,
    })),
  });

  console.log('✅ Finance Exam 2 added!');
  await prisma.$disconnect();
}

addFinanceExam2();
```

## 🎯 Method 2: Using Prisma Studio (Visual Interface)

```bash
npm run db:studio
```

Opens at http://localhost:5555

### Add a Cluster:
1. Click "Cluster" table
2. Click "Add record"
3. Fill in:
   - id: `hospitality`
   - name: `Hospitality & Tourism`
   - description: `Hotel management and tourism`
   - icon: `🏨`
   - displayOrder: `3`
   - isActive: `true`
4. Click "Save 1 change"

### Add an Exam:
1. Click "Exam" table
2. Click "Add record"
3. Fill in fields
4. Click "Save"

### Add Questions:
1. Click "Question" table
2. Click "Add record"
3. Fill in question details
4. For choices, use JSON format: `["A", "B", "C", "D"]`
5. Click "Save"

## 🎯 Method 3: Bulk Import from CSV

Create: `scripts/import-from-csv.ts`

```typescript
import { PrismaClient } from '@prisma/client';
import fs from 'fs';
import { parse } from 'csv-parse/sync';

const prisma = new PrismaClient();

async function importFromCSV() {
  // Read CSV file
  const csv = fs.readFileSync('questions.csv', 'utf-8');
  const records = parse(csv, { columns: true });

  // Convert to questions
  const questions = records.map((row: any, idx: number) => ({
    examId: row.exam_id,
    questionText: row.question,
    choices: [row.choice_a, row.choice_b, row.choice_c, row.choice_d],
    correctAnswer: parseInt(row.correct_answer),
    displayOrder: idx + 1,
  }));

  await prisma.question.createMany({ data: questions });
  
  console.log(`✅ Imported ${questions.length} questions`);
  await prisma.$disconnect();
}

importFromCSV();
```

**CSV Format** (`questions.csv`):
```csv
exam_id,question,choice_a,choice_b,choice_c,choice_d,correct_answer
marketing-practice-1,"What are the 4 Ps?","Product...","People...","Plan...","Profit...",0
marketing-practice-1,"What is segmentation?","Dividing...","Combining...","Selling...","Ignoring...",0
```

## 📋 Quick Reference

### All Available Clusters You Can Add:

```typescript
const clusters = [
  {
    id: 'finance',
    name: 'Finance Cluster',
    icon: '💰',
    displayOrder: 1
  },
  {
    id: 'marketing',
    name: 'Marketing Cluster',
    icon: '📊',
    displayOrder: 2
  },
  {
    id: 'hospitality',
    name: 'Hospitality & Tourism',
    icon: '🏨',
    displayOrder: 3
  },
  {
    id: 'business-management',
    name: 'Business Management',
    icon: '💼',
    displayOrder: 4
  },
  {
    id: 'entrepreneurship',
    name: 'Entrepreneurship',
    icon: '🚀',
    displayOrder: 5
  }
];
```

## 🎨 Complete Example: Add All DECA Clusters

Create: `scripts/add-all-clusters.ts`

```typescript
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function addAllClusters() {
  const clusters = [
    {
      id: 'marketing',
      name: 'Marketing Cluster',
      description: 'Marketing management, advertising, and promotion',
      icon: '📊',
      displayOrder: 2,
    },
    {
      id: 'hospitality',
      name: 'Hospitality & Tourism',
      description: 'Hotel management, tourism, and recreation',
      icon: '🏨',
      displayOrder: 3,
    },
    {
      id: 'business-management',
      name: 'Business Management',
      description: 'Business operations and management',
      icon: '💼',
      displayOrder: 4,
    },
    {
      id: 'entrepreneurship',
      name: 'Entrepreneurship',
      description: 'Starting and running a business',
      icon: '🚀',
      displayOrder: 5,
    },
  ];

  for (const cluster of clusters) {
    await prisma.cluster.create({
      data: {
        ...cluster,
        isActive: true,
      },
    });
    console.log(`✅ Added ${cluster.name}`);
  }

  console.log('\n🎉 All clusters added!');
  await prisma.$disconnect();
}

addAllClusters();
```

**Run it:**
```bash
npx tsx scripts/add-all-clusters.ts
```

## 🔄 Update Existing Content

### Update an Exam's Time Limit:

```typescript
await prisma.exam.update({
  where: { id: 'finance-practice-1' },
  data: { timeMinutes: 90 }
});
```

### Update a Question:

```typescript
await prisma.question.update({
  where: { id: 'question-uuid-here' },
  data: {
    questionText: 'Updated question text',
    choices: ['New A', 'New B', 'New C', 'New D'],
    correctAnswer: 1
  }
});
```

## 📊 View Your Content

### See All Clusters:
```bash
npm run db:studio
```
Click "Cluster" table

### See All Exams:
Click "Exam" table

### See All Questions:
Click "Question" table

## 🎯 Workflow for Adding New Content

1. **Prepare your questions** in JSON or CSV format
2. **Create a script** (copy from examples above)
3. **Run the script**: `npx tsx scripts/your-script.ts`
4. **Verify** in Prisma Studio: `npm run db:studio`
5. **Test** in the app: http://localhost:3000

## 💡 Pro Tips

### Tip 1: Use Templates
Save the script templates and just change the data.

### Tip 2: Batch Import
Import 50-100 questions at a time for better performance.

### Tip 3: Test First
Add 1-2 questions first, test them, then add the rest.

### Tip 4: Backup Before Changes
```bash
# Backup database
pg_dump $DATABASE_URL > backup.sql
```

### Tip 5: Use Version Control
Commit your import scripts to git so you can reuse them.

## 🚀 Advanced: Admin Panel (Future)

You can build an admin panel where you can:
- Upload CSV files
- Add questions through a form
- Edit existing questions
- Manage clusters and exams

This would go in: `src/app/admin/` (I can help you build this!)

## 📞 Quick Commands

```bash
# Add new cluster
npx tsx scripts/add-marketing.ts

# Add new exam
npx tsx scripts/add-finance-exam-2.ts

# Import from CSV
npx tsx scripts/import-from-csv.ts

# View database
npm run db:studio

# Backup database
pg_dump $DATABASE_URL > backup.sql
```

---

**Your platform is ready to scale! Add as many clusters and exams as you want! 🎉**
