# 🚀 تحميل المشروع على GitHub

---

## الخطوة الأولى: إنشاء Repository على GitHub

### 1. انتقل إلى GitHub
```
https://github.com/new
```

### 2. ملء التفاصيل
```
Repository name:        madar-platform
Description:           منصة ذكاء التسويق المتكاملة
Public / Private:       اختر حسب احتياجك
Initialize with:        ❌ DO NOT check any boxes
```

### 3. انقر "Create repository"

---

## الخطوة الثانية: إضافة Remote و Push

### 1. في مجلد المشروع
```bash
cd /path/to/madar-platform

# Initialize git (إذا لم يتم تهيئته)
git init

# Add all files
git add .

# Initial commit
git commit -m "chore: initial project setup"
```

### 2. Add GitHub Remote
```bash
# استبدل YOUR_USERNAME و YOUR_REPO_NAME
git remote add origin https://github.com/YOUR_USERNAME/madar-platform.git

# أو إذا كنت تستخدم SSH
git remote add origin git@github.com:YOUR_USERNAME/madar-platform.git
```

### 3. Push to GitHub
```bash
# Push to main branch
git branch -M main
git push -u origin main
```

---

## الخطوة الثالثة: إعداد GitHub Settings

### 1. اذهب إلى Repository Settings
```
https://github.com/YOUR_USERNAME/madar-platform/settings
```

### 2. Branch Protection Rules

#### اذهب إلى: Settings → Branches → Add rule

**For `main` branch:**
```
Branch name pattern: main

☑ Require a pull request before merging
  ☑ Require approvals: 1 approval
  ☑ Require review from code owners
  ☑ Require status checks to pass before merging
  ☑ Require branches to be up to date before merging
  ☑ Require conversation resolution before merging
```

**For `develop` branch:**
```
Branch name pattern: develop

☑ Require a pull request before merging
  ☑ Require approvals: 1 approval
  ☑ Require status checks to pass before merging
```

### 3. Secrets & Variables

#### اذهب إلى: Settings → Secrets and variables → Actions

**أضف Secrets التالية:**
```
SLACK_WEBHOOK_URL          # Slack notifications
DATABASE_URL               # Production database URL
API_KEY_*                  # Third-party API keys
GCP_PROJECT_ID            # GCP configuration
```

#### اضبط كل Secret:

```bash
# مثال: إضافة SLACK_WEBHOOK_URL
1. Click "New repository secret"
2. Name: SLACK_WEBHOOK_URL
3. Value: https://hooks.slack.com/services/YOUR/WEBHOOK/URL
4. Click "Add secret"
```

### 4. Teams & Access

#### اذهب إلى: Settings → Collaborators

إضافة collaborators من فريقك:
```
Add collaborators:
- Developer 1 (Maintain/Admin)
- Developer 2 (Maintain)
- QA Engineer (Triage/Write)
```

---

## الخطوة الرابعة: GitHub Actions Setup

### 1. تحقق من Workflows
```
Repository → Actions tab
```

يجب أن تري:
- `CI - Test & Build` (من `.github/workflows/ci.yml`)

### 2. Run First Workflow (Manual)

```
Actions → CI - Test & Build → Run workflow
```

---

## الخطوة الخامسة: التكوينات الإضافية

### 1. Code Owners

إنشاء ملف `.github/CODEOWNERS`:

```bash
# Backend
/apps/backend/                @backend-team
/services/                    @backend-team

# Frontend
/apps/frontend/               @frontend-team

# Infrastructure
/infra/                       @devops-team

# Data
/data-pipeline/              @data-team
/ml/                         @ml-team

# Documentation
/docs/                       @tech-lead

# Root configs
*.json                       @tech-lead
docker-compose.yml           @devops-team
```

### 2. Issue Templates

إنشاء `.github/ISSUE_TEMPLATE/bug_report.md`:

```markdown
---
name: Bug Report
about: Report a bug
title: "[BUG] "
labels: bug
assignees: ''

---

## الوصف
<!-- وصف واضح للمشكلة -->

## خطوات التكرار
1. 
2.
3.

## السلوك المتوقع
<!-- ماذا يجب أن يحدث -->

## السلوك الفعلي
<!-- ماذا حدث بالفعل -->

## الأجهزة والبرامج
- OS:
- Browser:
- Version:

## أي معلومات إضافية
```

إنشاء `.github/ISSUE_TEMPLATE/feature_request.md`:

```markdown
---
name: Feature Request
about: طلب ميزة جديدة
title: "[FEATURE] "
labels: enhancement
assignees: ''

---

## الوصف
<!-- وصف الميزة المطلوبة -->

## الحل المقترح
<!-- اشرح الحل الذي تفكر فيه -->

## السياق الإضافي
<!-- هل هناك معلومات أخرى ذات صلة؟ -->
```

### 3. Pull Request Template

إنشاء `.github/pull_request_template.md`:

```markdown
## وصف التغييرات
<!-- اشرح ما تم تغييره ولماذا -->

## نوع التغيير
- [ ] Feature
- [ ] Bug Fix
- [ ] Documentation
- [ ] Performance
- [ ] Refactoring

## الشاشات (اختياري)
<!-- أضف صور للتغييرات -->

## Checklist
- [ ] تم تشغيل `npm run format`
- [ ] تم تشغيل `npm run lint`
- [ ] تمت إضافة tests
- [ ] تم تحديث التوثيق
- [ ] لا توجد breaking changes

## تدقيق أخير (للمراجع)
- [ ] Code is correct
- [ ] Tests are adequate
- [ ] Documentation is clear
- [ ] No performance issues
- [ ] No security concerns

Closes #
```

---

## الخطوة السادسة: ضبط GitHub Pages (اختياري)

### لـ Documentation موجود على GitHub Pages:

```
Settings → Pages
Source: Deploy from a branch
Branch: main
Folder: /docs
```

---

## الخطوة السابعة: Setup Status Badges (README)

أضف في بداية `README.md`:

```markdown
# مدار | MADAR

[![CI - Test & Build](https://github.com/YOUR_USERNAME/madar-platform/workflows/CI%20-%20Test%20&%20Build/badge.svg)](https://github.com/YOUR_USERNAME/madar-platform/actions?query=workflow%3ACI)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Node.js 20+](https://img.shields.io/badge/node-%3E%3D20-brightgreen)](https://nodejs.org/)
```

---

## الخطوة الثامنة: Initialize git locally

إذا كنت تعمل محلياً:

```bash
# إذا لم تقم بعد:
cd /mnt/user-data/outputs/madar-platform

# إنشاء git repository
git init

# إضافة جميع الملفات
git add .

# Commit الأول
git commit -m "chore: initial project setup with full structure"

# Set remote
git remote add origin https://github.com/YOUR_USERNAME/madar-platform.git

# Push
git branch -M main
git push -u origin main
```

---

## ✅ Checklist أخير

### قبل الإطلاق
```
☑ تم إنشاء repository على GitHub
☑ تم push جميع الملفات
☑ تم إضافة branch protection rules
☑ تم إعداد GitHub Actions secrets
☑ تم إضافة collaborators
☑ تم إنشاء code owners
☑ تم إضافة issue templates
☑ تم إضافة PR template
```

### الاختبار
```bash
# اختبر بإنشاء PR:
git checkout -b test/first-pr
echo "# Test" > TEST.md
git add TEST.md
git commit -m "test: first pr"
git push origin test/first-pr

# في GitHub، أنشئ PR وراقب:
# - هل تم تشغيل CI pipeline؟
# - هل الفحوصات نجحت؟
# - هل تطلب approval؟
```

---

## 🎯 بعد الإطلاق

### النقاط الأساسية
1. ✅ جميع الـ PRs يجب أن تمر بـ CI
2. ✅ لا تسمح بـ push مباشر إلى main/develop
3. ✅ سجل جميع الإصدارات الجديدة كـ Releases
4. ✅ حافظ على التوثيق محدثة
5. ✅ راقب GitHub Actions logs

---

## 📞 Troubleshooting

### "Failed to push"
```bash
git pull origin main
git push origin main
```

### "Can't find remote"
```bash
git remote -v  # تحقق من الـ remotes
git remote remove origin  # احذف و أعد
git remote add origin https://...
```

### "CI Pipeline not running"
```
1. تحقق من .github/workflows/ci.yml موجود
2. اذهب إلى Actions tab
3. انقر "Re-run failed jobs"
```

---

## 🚀 بدء العمل الفعلي

بعد الإطلاق الناجح:

```bash
# Clone من الفريق
git clone https://github.com/YOUR_USERNAME/madar-platform.git
cd madar-platform

# تشغيل setup
bash scripts/setup.sh

# البدء بالعمل
npm run dev
```

---

**تم! 🎉 مشروعك جاهز على GitHub**

---

**آخر تحديث:** June 16, 2026
