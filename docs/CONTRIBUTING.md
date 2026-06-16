# دليل المساهمة في MADAR

شكراً لاهتمامك بالمساهمة في MADAR! 🎉

---

## 📋 قبل البدء

- اقرأ [README.md](README.md) لفهم المشروع
- اقرأ [ARCHITECTURE.md](docs/ARCHITECTURE.md) لفهم البنية
- اقرأ [CODE_OF_CONDUCT.md](#قواعد-السلوك) (قريباً)

---

## 🔄 سير العمل

### 1. تحضير البيئة
```bash
# Clone the repository
git clone https://github.com/your-org/madar-platform.git
cd madar-platform

# Run setup
bash scripts/setup.sh

# Create your feature branch
git checkout -b feature/your-feature-name develop
```

### 2. إضافة تغييرات
```bash
# Make your changes
# ...

# Check code quality
npm run lint
npm run format

# Run tests
npm run test

# Commit changes
git add .
git commit -m "feat: description of your changes"
```

### 3. Push و Pull Request
```bash
# Push your changes
git push origin feature/your-feature-name

# Create Pull Request on GitHub
# Fill the PR template with details
```

---

## 📐 معايير الكود

### Naming Conventions

**Files & Folders:**
```
✓ src/components/DashboardCard.tsx
✓ src/utils/formatCurrency.ts
✓ src/hooks/useAuth.ts
✓ src/services/api/shopify.ts
✗ src/components/dashboard_card.tsx
✗ src/utils/format-currency.ts
```

**Variables & Functions:**
```javascript
// ✓ Good
const userId = 123;
const getUserById = (id) => {};
const isActiveUser = true;

// ✗ Bad
const user_id = 123;
const get_user_by_id = (id) => {};
const active = true;
```

**Types & Interfaces:**
```typescript
// ✓ Good
interface UserProfile {
  id: string;
  email: string;
}

type Status = 'active' | 'inactive';

// ✗ Bad
interface IUserProfile {}
type UserStatus = {};
```

### Code Style

- **Line Length:** Max 100 characters
- **Indentation:** 2 spaces
- **Quotes:** Single quotes for JS/TS, backticks for template literals
- **Semicolons:** Always use
- **Trailing Commas:** ES5 style

```typescript
// ✓ Good
const config = {
  apiUrl: 'https://api.example.com',
  timeout: 30000,
};

// ✗ Bad
const config = {
  apiUrl: "https://api.example.com",
  timeout: 30000
}
```

### Comments & Documentation

```typescript
/**
 * حساب العائد على الإنفاق الإعلاني (ROAS)
 * 
 * @param revenue - إجمالي الإيرادات
 * @param spent - إجمالي الإنفاق الإعلاني
 * @returns ROAS ratio
 * 
 * @example
 * const roas = calculateRoas(1000, 250);
 * // Returns: 4
 */
export const calculateRoas = (revenue: number, spent: number): number => {
  if (spent === 0) return 0;
  return revenue / spent;
};
```

---

## ✅ Commit Messages

### Format
```
type(scope): subject

body (optional)

footer (optional)
```

### Types
- `feat:` إضافة ميزة جديدة
- `fix:` إصلاح bug
- `docs:` تحديث التوثيق
- `style:` تنسيق الكود (لا يؤثر على الـ logic)
- `refactor:` إعادة هيكلة الكود
- `perf:` تحسينات الأداء
- `test:` إضافة أو تحديث الاختبارات
- `chore:` تحديثات dependencies أو config
- `ci:` تغييرات CI/CD

### Examples
```
feat(dashboard): add revenue trend chart

This adds a line chart to the dashboard showing
revenue trends over the selected time period.

Closes #123
```

```
fix(auth): prevent token expiration on page refresh

The refresh token wasn't being persisted correctly
in localStorage, causing users to be logged out
unexpectedly.

Fixes #456
```

```
docs: update API documentation for campaigns endpoint
```

---

## 🧪 Testing

### Unit Tests
```typescript
describe('calculateRoas', () => {
  it('should calculate ROAS correctly', () => {
    expect(calculateRoas(1000, 250)).toBe(4);
  });

  it('should return 0 when spent is 0', () => {
    expect(calculateRoas(1000, 0)).toBe(0);
  });
});
```

### Running Tests
```bash
# Run all tests
npm run test

# Run tests in watch mode
npm run test:watch

# Run tests with coverage
npm run test:coverage

# Run specific test file
npm run test -- calculateRoas.test.ts
```

### Coverage Requirements
- Minimum 80% overall coverage
- All new code must have tests
- Critical paths must have 100% coverage

---

## 📝 Pull Request Template

```markdown
## الوصف
اشرح ما تم تغييره ولماذا

## نوع التغيير
- [ ] ميزة جديدة
- [ ] إصلاح bug
- [ ] تحديث التوثيق
- [ ] تحسين الأداء

## الشاشات (اختياري)
أضف صور إذا كان هناك تغييرات UI

## Checklist
- [ ] تم تشغيل `npm run format`
- [ ] تم تشغيل `npm run lint`
- [ ] تمت إضافة tests
- [ ] تم تحديث التوثيق
- [ ] الـ PR يحل مشكلة واحدة فقط
```

---

## 🔍 كود Review

عند مراجعة الكود، تحقق من:

### Functionality
- [ ] هل يحل المشكلة المطلوبة؟
- [ ] هل هناك حالات حدية لم تُعالج؟
- [ ] هل الـ logic صحيح؟

### Quality
- [ ] هل الكود قابل للقراءة والفهم؟
- [ ] هل هناك duplication code؟
- [ ] هل يتبع معايير المشروع؟

### Performance
- [ ] هل هناك مشاكل أداء؟
- [ ] هل يتم استخدام الـ caching بشكل صحيح؟

### Testing
- [ ] هل هناك اختبارات كافية؟
- [ ] هل الاختبارات تغطي جميع الحالات؟

### Security
- [ ] هل هناك ثغرات أمان؟
- [ ] هل يتم التعامل مع المدخلات بأمان؟

---

## 📚 Resources

- [GitHub Flow Guide](https://guides.github.com/introduction/flow/)
- [Conventional Commits](https://www.conventionalcommits.org/)
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [React Best Practices](https://react.dev/learn)

---

## 🆘 الدعم

- 📧 البريد الإلكتروني: dev@madar.com
- 💬 Slack: #madar-dev
- 📖 الوثائق: `/docs`

---

**شكراً على مساهمتك! 🙏**
