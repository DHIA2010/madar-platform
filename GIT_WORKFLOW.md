# 📌 Git Workflow - سير عمل Git

---

## 🌿 Branching Strategy

نستخدم استراتيجية **Git Flow** مع بعض التعديلات:

```
main (production releases)
    ↑
    │
staging (pre-production)
    ↑
    │
develop (integration branch)
    ↑
    ├── feature/dashboard
    ├── feature/integrations
    ├── feature/analytics
    ├── bugfix/login-issue
    └── hotfix/critical-bug
```

---

## 🔀 Branches الرئيسية

### `main` (Production)
```
- Release version الأخيرة
- Protected branch (يحتاج PR + approval)
- Triggers: Production deployment
- CI/CD: Full pipeline + manual approval
```

### `staging` (Pre-Production)
```
- آخر release candidate
- Protected branch
- Triggers: Staging deployment
- CI/CD: Full pipeline
```

### `develop` (Integration)
```
- Development branch
- Open for feature branches
- Triggers: CI pipeline (tests)
- نقطة الانطلاق لجميع features
```

---

## ✨ Feature Branches

### Pattern
```
feature/<feature-name>
bugfix/<bug-description>
hotfix/<hotfix-description>
refactor/<refactor-description>
docs/<documentation-update>
```

### مثال
```
feature/dashboard-revenue-chart
feature/shopify-integration
bugfix/roas-calculation
hotfix/critical-auth-bug
docs/api-documentation
```

### الإنشاء والعمل

```bash
# 1. تحديث develop
git checkout develop
git pull origin develop

# 2. إنشاء feature branch
git checkout -b feature/your-feature-name

# 3. القيام بالعمل
# ... make changes ...

# 4. Commit
git add .
git commit -m "feat: clear description of changes"

# 5. Push
git push origin feature/your-feature-name

# 6. Create Pull Request on GitHub
# - Set base branch: develop
# - Add description
# - Request reviewers
```

---

## 📝 Commit Messages

### Format
```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types
```
feat:       ✨ New feature
fix:        🐛 Bug fix
docs:       📚 Documentation
style:      💅 Code style (formatting, missing semicolons)
refactor:   ♻️  Code refactoring
perf:       ⚡ Performance improvement
test:       ✅ Adding/updating tests
chore:      🔧 Build, dependencies, tooling
ci:         👷 CI/CD configuration
```

### Examples

**Good ✓**
```
feat(dashboard): add revenue trend chart

This adds a line chart to the dashboard showing
revenue trends for the selected time period.
The chart supports multiple date ranges and
includes tooltip interactions.

Closes #123
```

```
fix(auth): prevent token expiration on refresh

The refresh token was not being stored in localStorage
correctly, causing users to be logged out when
refreshing the page.

Fixes #456
```

**Bad ✗**
```
fixed stuff
update
changes to dashboard
```

---

## 🔄 Pull Request Workflow

### 1. Create Pull Request
```bash
# Create PR from GitHub UI
# Title format: [Type] Brief description
# Examples:
# - [Feature] Add revenue trend chart
# - [Fix] Prevent token expiration
# - [Docs] Update API documentation
```

### 2. PR Description Template
```markdown
## وصف التغييرات
اشرح ما تم تغييره ولماذا

## نوع التغيير
- [ ] Feature
- [ ] Bug Fix
- [ ] Documentation
- [ ] Performance
- [ ] Refactoring

## الشاشات (إن وجدت)
أضف صور للتغييرات في UI

## Testing
اشرح كيف تم اختبار التغييرات

## Checklist
- [ ] تم تشغيل `npm run format`
- [ ] تم تشغيل `npm run lint`
- [ ] تمت إضافة tests
- [ ] تم تحديث التوثيق
- [ ] عدم وجود breaking changes
```

### 3. Code Review

**Reviewer Checklist:**
- [ ] هل الـ logic صحيح؟
- [ ] هل هناك حالات حدية لم تُعالج؟
- [ ] هل الكود يتبع معايير المشروع؟
- [ ] هل هناك duplication؟
- [ ] هل الاختبارات كافية؟

**Review Comments:**
```
Good:  "This looks great! Minor suggestion..."
Bad:   "Wrong" or "Fix this"
```

### 4. Merge

```bash
# بعد التصريح من المراجع:

# Option 1: GitHub UI (Squash + Merge)
- اختر "Squash and merge"
- اكتب clear commit message

# Option 2: Command line
git checkout develop
git pull origin develop
git merge --no-ff feature/your-feature
git push origin develop
```

---

## 🔖 Versioning & Tags

### Semantic Versioning
```
v0.1.0 = MAJOR.MINOR.PATCH

MAJOR: Breaking changes (0 → 1)
MINOR: New features (1 → 2)
PATCH: Bug fixes (0 → 1)
```

### Examples
```
v0.1.0  - First MVP release
v0.1.1  - Bug fix
v0.2.0  - New feature (Intelligence features)
v1.0.0  - Production ready release
```

### Creating a Tag
```bash
# Create tag
git tag -a v0.1.0 -m "Release v0.1.0"

# Push tag
git push origin v0.1.0

# GitHub Actions will create a release
```

---

## 🚀 Release Process

### Prepare Release
```bash
# 1. Update version
nano package.json
# Change version to 0.1.0

# 2. Update CHANGELOG
nano CHANGELOG.md
# Add release notes

# 3. Commit changes
git add package.json CHANGELOG.md
git commit -m "chore: prepare v0.1.0 release"
git push origin develop
```

### Create Release PR
```bash
# Create PR: develop → main
# Title: "Release v0.1.0"
# Description: List of changes
```

### Merge and Tag
```bash
# After PR approval and merge:
git checkout main
git pull origin main
git tag -a v0.1.0 -m "Release v0.1.0"
git push origin v0.1.0

# GitHub Actions triggers production deployment
```

---

## 🔐 Protected Branches

### Rules for `main`
```
✓ Require pull request reviews: 1 approval
✓ Require status checks: All CI tests pass
✓ Require branches to be up to date
✓ Dismiss stale pull request approvals
✓ Require code owner review
```

### Rules for `develop`
```
✓ Require status checks: All CI tests pass
✓ Require branches to be up to date
```

---

## 💡 Best Practices

### ✅ Do
```
✓ Create small, focused PRs (< 400 lines)
✓ Write clear commit messages
✓ Keep branches up to date
✓ Test before pushing
✓ Discuss major changes in issues first
✓ Link issues to PRs
✓ Review others' code
```

### ❌ Don't
```
✗ Push directly to main/develop
✗ Large PRs (> 1000 lines)
✗ Unclear commit messages
✗ Merge with conflicts
✗ Commit credentials/secrets
✗ Force push (except on own branches)
✗ Leave unresolved threads in reviews
```

---

## 🔍 Useful Git Commands

```bash
# View branches
git branch -a

# Delete local branch
git branch -d feature/old-feature

# Delete remote branch
git push origin --delete feature/old-feature

# Sync with remote
git fetch origin
git rebase origin/develop

# Undo last commit (before push)
git reset --soft HEAD~1

# View commit history
git log --oneline

# Squash commits
git rebase -i HEAD~3
```

---

## 📞 Support

For Git workflow questions:
- 📖 Read: [Git Documentation](https://git-scm.com/doc)
- 💬 Ask: #madar-dev on Slack
- 🐛 Report: GitHub Issues

---

**Happy contributing! 🚀**
