# 📚 Simple Guide: Adding All Your Content

## ✅ ONE FILE for Everything!

Use **`scripts/import-all-content.ts`** - No need to create multiple files!

---

## 🎯 How to Add Content

### Step 1: Open the File

```bash
code scripts/import-all-content.ts
```

### Step 2: Add Your Questions

All your content goes in the `ALL_CONTENT` object at the top of the file.

#### To Add a Second Finance Exam:

Find this section (around line 170):
```typescript
// Finance Practice Exam 2 - ADD YOUR SECOND EXAM HERE
// {
//   id: 'finance-practice-2',
//   ...
```

**Uncomment it and add your questions:**
```typescript
{
  id: 'finance-practice-2',
  name: 'Finance Practice Exam 2',
  description: 'Advanced finance topics',
  timeMinutes: 90,
  passingScore: 75,
  questions: [
    {"id":1,"question":"Your question here","choices":["A","B","C","D"],"answer":0},
    {"id":2,"question":"Another question","choices":["A","B","C","D"],"answer":2},
    // ... add all 100 questions
  ]
}
```

#### To Add Marketing Cluster:

Find this section (around line 180):
```typescript
// ==================== MARKETING CLUSTER ====================
// Uncomment and add your marketing questions
```

**Uncomment it and add questions:**
```typescript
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
      description: 'Comprehensive marketing practice exam',
      timeMinutes: 60,
      passingScore: 70,
      questions: [
        {"id":1,"question":"What are the 4 Ps?","choices":["Product...","People...","Plan...","Profit..."],"answer":0},
        // Add all your marketing questions
      ]
    }
  ]
}
```

### Step 3: Run the Import

```bash
npx tsx scripts/import-all-content.ts
```

**That's it!** All your content is imported.

---

## 📝 Question Format

Each question must follow this format:

```typescript
{
  "id": 1,                    // Question number (1, 2, 3...)
  "question": "Question text here?",
  "choices": [
    "Choice A",
    "Choice B", 
    "Choice C",
    "Choice D"
  ],
  "answer": 0                 // Correct answer (0=A, 1=B, 2=C, 3=D)
}
```

**Important:**
- `answer` is 0-based (0=A, 1=B, 2=C, 3=D)
- Always use double quotes `"` not single quotes `'`
- Add comma after each question except the last one

---

## ✅ Complete Example

Here's how to add everything in one file:

```typescript
const ALL_CONTENT = {
  clusters: [
    // FINANCE
    {
      id: 'finance',
      name: 'Finance Cluster',
      icon: '💰',
      displayOrder: 1,
      exams: [
        {
          id: 'finance-practice-1',
          name: 'Finance Practice Exam 1',
          timeMinutes: 60,
          passingScore: 70,
          questions: [/* 100 questions */]
        },
        {
          id: 'finance-practice-2',
          name: 'Finance Practice Exam 2',
          timeMinutes: 90,
          passingScore: 75,
          questions: [/* 100 more questions */]
        }
      ]
    },
    
    // MARKETING
    {
      id: 'marketing',
      name: 'Marketing Cluster',
      icon: '📊',
      displayOrder: 2,
      exams: [
        {
          id: 'marketing-practice-1',
          name: 'Marketing Practice Exam 1',
          timeMinutes: 60,
          passingScore: 70,
          questions: [/* 100 questions */]
        }
      ]
    },
    
    // HOSPITALITY
    {
      id: 'hospitality',
      name: 'Hospitality & Tourism',
      icon: '🏨',
      displayOrder: 3,
      exams: [
        {
          id: 'hospitality-practice-1',
          name: 'Hospitality Practice Exam 1',
          timeMinutes: 60,
          passingScore: 70,
          questions: [/* 100 questions */]
        }
      ]
    }
  ]
};
```

Then run: `npx tsx scripts/import-all-content.ts`

---

## 🔄 Re-importing

**To update or add more content:**

1. Edit `scripts/import-all-content.ts`
2. Add/modify your questions
3. Run: `npx tsx scripts/import-all-content.ts`

**Warning:** This deletes all existing test attempts and re-imports everything fresh!

---

## 🎯 Quick Commands

```bash
# Edit the file
code scripts/import-all-content.ts

# Import everything
npx tsx scripts/import-all-content.ts

# View in database
npm run db:studio
```

---

## 💡 Pro Tips

### Tip 1: Copy from Your HTML File

If you have questions in your HTML file:
1. Open the HTML file
2. Find the questions array
3. Copy the entire array
4. Paste into `import-all-content.ts`

### Tip 2: Validate JSON

Before running, check your JSON is valid:
```bash
# This will show syntax errors
npx tsx scripts/import-all-content.ts
```

### Tip 3: Test with Few Questions First

Add just 5-10 questions first, test it works, then add the rest.

### Tip 4: Keep a Backup

Before re-importing:
```bash
# Backup database
pg_dump $DATABASE_URL > backup.sql
```

---

## 🆘 Common Errors

### Error: "Unexpected token"
**Fix:** Check for missing commas or quotes

### Error: "Cannot find module"
**Fix:** Run `npm install` first

### Error: "Duplicate key"
**Fix:** Make sure exam IDs are unique

---

## ✅ Checklist

- [ ] Opened `scripts/import-all-content.ts`
- [ ] Added/uncommented your clusters
- [ ] Added all questions in correct format
- [ ] Checked for syntax errors
- [ ] Ran `npx tsx scripts/import-all-content.ts`
- [ ] Verified in browser (localhost:3000)

---

**That's it! One file, unlimited content! 🚀**
