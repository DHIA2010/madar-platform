# 🚀 دليل البدء السريع - MADAR

**خمس خطوات فقط للبدء!**

---

## ✅ المتطلبات الأساسية

- **Node.js 20+** و **npm 10+**
- **Docker** و **Docker Compose** (اختياري)
- **Git**

---

## 1️⃣ Clone Repository

```bash
git clone https://github.com/your-org/madar-platform.git
cd madar-platform
```

---

## 2️⃣ تشغيل Setup

```bash
# خيار A: مع Docker (موصى به)
docker-compose up -d
npm install

# خيار B: بدون Docker
npm install
# تأكد من تشغيل PostgreSQL و Redis محلياً
```

---

## 3️⃣ تكوين البيئة

```bash
# نسخ ملفات البيئة
cp .env.example .env
cp apps/backend/.env.example apps/backend/.env.local
cp apps/frontend/.env.example apps/frontend/.env.local

# ملء المفاتيح الضرورية (API keys، إلخ)
nano .env
```

---

## 4️⃣ البدء بالتطوير

```bash
# خيار A: تشغيل جميع الخدمات
npm run dev

# خيار B: تشغيل منفصل
# Terminal 1
npm run dev:frontend

# Terminal 2
npm run dev:backend
```

---

## 5️⃣ الوصول إلى التطبيق

```
Frontend:   http://localhost:3000
Backend:    http://localhost:5000
PgAdmin:    http://localhost:5050 (admin@madar.com / password: admin)
```

---

## 🎯 الخطوات التالية

### قراءة الوثائق
- [README](README.md) - نظرة عامة على المشروع
- [ARCHITECTURE](docs/ARCHITECTURE.md) - البنية المعمارية
- [CONTRIBUTING](docs/CONTRIBUTING.md) - دليل المساهمة

### بناء أول ميزة
```bash
# إنشاء feature branch
git checkout -b feature/my-first-feature develop

# عمل تغييرات
# ...

# اختبر
npm run test

# أرسل PR
git push origin feature/my-first-feature
```

### الاستكشاف
```bash
# عرض هيكل المشروع
tree -L 2 -I 'node_modules'

# قائمة الأوامر المتاحة
npm run
```

---

## 🆘 استكشاف الأخطاء

### المشكلة: "Port 3000 is already in use"
```bash
# تغيير المنفذ
NEXT_PUBLIC_PORT=3001 npm run dev:frontend
```

### المشكلة: "Database connection error"
```bash
# تحقق من اتصال PostgreSQL
docker-compose logs postgres

# أو أعد تشغيل الخدمات
docker-compose restart
```

### المشكلة: "Node modules issues"
```bash
# إعادة تثبيت
rm -rf node_modules
npm install
```

---

## 📞 الدعم

- 📖 اقرأ [TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)
- 💬 اسأل في Slack: #madar-dev
- 🐛 أبلغ عن مشكلة: [GitHub Issues](https://github.com/your-org/madar-platform/issues)

---

**Happy coding! 🎉**
