# مدار | MADAR

## منصة ذكاء التسويق المتكاملة

**MADAR** هي منصة ذكاء تسويقية شاملة تساعد أصحاب الأعمال على فهم علاقة الإنفاق الإعلاني بالمبيعات والأرباح في مكان واحد.

---

## 📋 جدول المحتويات

- [نظرة عامة](#نظرة-عامة)
- [المتطلبات](#المتطلبات)
- [البدء السريع](#البدء-السريع)
- [بنية المشروع](#بنية-المشروع)
- [الوثائق](#الوثائق)
- [المساهمة](#المساهمة)

---

## 🎯 نظرة عامة

### المشكلة
أصحاب المتاجر الإلكترونية ينفقون آلاف الريالات على الإعلانات لكن لا يعرفون:
- ✗ أي حملة تحقق أرباح فعلية؟
- ✗ أي منصة تحقق أفضل عائد؟
- ✗ أين يتم هدر الميزانية؟
- ✗ ما المنتجات التي تنمو بسبب الإعلانات؟

### الحل
**MADAR** يجمع بيانات من جميع منصات الإعلانات والمتاجر في **لوحة واحدة ذكية** توفر:
- 📊 Dashboard شامل للأداء
- 🤖 توصيات ذكية من AI
- 📈 تحليلات متقدمة (Attribution, Cohorts, Predictions)
- 💬 AI Agent يجيب على أسئلتك

---

## 🚀 المتطلبات

### المتطلبات الأساسية
- **Node.js** 20+ و **npm** 10+
- **Python** 3.10+ (لـ data pipeline و ML)
- **Docker** & **Docker Compose**
- **PostgreSQL** 15+
- **Redis** 7+
- **GCP Account** (مجاني للـ free tier)
- **Git**

### الأدوات الإضافية (اختيارية)
- Postman (لـ API testing)
- DBeaver (لـ database management)
- VS Code (editor مستحسن)

---

## 🔧 البدء السريع

### 1. Clone Repository
```bash
git clone https://github.com/your-org/madar-platform.git
cd madar-platform
```

### 2. إعداد البيئة
```bash
# نسخ ملفات البيئة
cp apps/backend/.env.example apps/backend/.env
cp apps/frontend/.env.example apps/frontend/.env
cp infra/.env.example .env

# تحرير الملفات وإضافة المفاتيح الضرورية
nano apps/backend/.env
nano apps/frontend/.env
nano .env
```

### 3. البدء مع Docker
```bash
# تشغيل جميع الخدمات
docker-compose up -d

# التحقق من الخدمات
docker-compose ps

# عرض السجلات
docker-compose logs -f
```

### 4. البدء بدون Docker
```bash
# Frontend
cd apps/frontend
npm install
npm run dev
# يفتح على http://localhost:3000

# Backend (في terminal آخر)
cd apps/backend
npm install
npm run dev
# يفتح على http://localhost:5000

# Database (PostgreSQL + Redis يجب أن تكون مشغلة محلياً)
```

### 5. قاعدة البيانات الأولى
```bash
# في مجلد backend
npm run migrate:latest
npm run seed:dev
```

---

## 📁 بنية المشروع

```
madar-platform/
│
├── apps/                              # التطبيقات الرئيسية
│   ├── frontend/                      # Next.js app
│   │   ├── src/
│   │   │   ├── pages/                # صفحات التطبيق
│   │   │   ├── components/           # مكونات React
│   │   │   ├── hooks/                # custom hooks
│   │   │   ├── services/             # API services
│   │   │   ├── styles/               # CSS global + tailwind
│   │   │   ├── utils/                # utility functions
│   │   │   └── layouts/              # layout components
│   │   ├── public/                   # static files
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   ├── next.config.js
│   │   └── .env.example
│   │
│   └── backend/                       # Node.js + Express/Fastify
│       ├── src/
│       │   ├── routes/               # API routes
│       │   ├── controllers/          # request handlers
│       │   ├── services/             # business logic
│       │   ├── models/               # database models
│       │   ├── middleware/           # custom middleware
│       │   ├── utils/                # utilities
│       │   ├── config/               # configuration
│       │   └── migrations/           # database migrations
│       ├── tests/                    # test files
│       ├── package.json
│       ├── tsconfig.json
│       └── .env.example
│
├── packages/                          # مكتبات مشتركة
│   ├── shared/                       # types و utilities مشتركة
│   │   ├── src/
│   │   │   ├── types/               # TypeScript types
│   │   │   ├── constants/           # constants
│   │   │   └── utils/               # shared utils
│   │   └── package.json
│   ├── ui/                          # Component library (Storybook)
│   │   ├── src/
│   │   │   ├── button/
│   │   │   ├── card/
│   │   │   ├── input/
│   │   │   ├── chart/
│   │   │   └── ...
│   │   └── package.json
│   └── hooks/                       # Custom React hooks
│       ├── useAuth/
│       ├── useFetch/
│       ├── useLocalStorage/
│       └── package.json
│
├── services/                         # خدمات ميكروسيرفس منفصلة
│   ├── integrations/                # Shopify, Meta, Google APIs
│   │   ├── src/
│   │   │   ├── shopify/
│   │   │   ├── meta-ads/
│   │   │   ├── google-ads/
│   │   │   ├── tiktok/
│   │   │   └── snapchat/
│   │   └── package.json
│   │
│   ├── analytics/                   # Analytics & Insights Engine
│   │   ├── src/
│   │   │   ├── calculators/        # ROAS, attribution, etc.
│   │   │   ├── algorithms/         # anomaly detection, etc.
│   │   │   └── models/
│   │   └── package.json
│   │
│   ├── auth/                        # Authentication Service
│   │   └── src/
│   │       ├── strategies/          # JWT, OAuth2
│   │       ├── utils/
│   │       └── models/
│   │
│   └── notifications/               # Email, SMS, Push
│       └── src/
│           ├── email/
│           ├── sms/
│           └── push/
│
├── data-pipeline/                   # Apache Airflow ETL
│   ├── dags/                       # DAGs
│   │   ├── shopify_sync.py
│   │   ├── meta_ads_sync.py
│   │   ├── google_ads_sync.py
│   │   ├── tiktok_sync.py
│   │   └── data_quality.py
│   ├── plugins/                    # Custom operators & hooks
│   ├── config/                     # Airflow config
│   ├── requirements.txt
│   └── Dockerfile
│
├── ml/                              # Machine Learning
│   ├── models/                     # Trained models
│   │   ├── anomaly_detection/
│   │   ├── roas_forecasting/
│   │   ├── churn_prediction/
│   │   └── recommendations/
│   ├── pipelines/                  # Training pipelines
│   │   ├── anomaly_detection.py
│   │   ├── forecasting.py
│   │   └── cohort_analysis.py
│   ├── notebooks/                  # Jupyter notebooks
│   ├── requirements.txt
│   └── training_script.sh
│
├── infra/                           # Infrastructure & DevOps
│   ├── docker/
│   │   ├── Dockerfile.frontend
│   │   ├── Dockerfile.backend
│   │   ├── Dockerfile.airflow
│   │   ├── Dockerfile.ml
│   │   └── nginx.conf
│   │
│   ├── k8s/                        # Kubernetes manifests
│   │   ├── deployments/
│   │   ├── services/
│   │   ├── configmaps/
│   │   └── secrets/
│   │
│   ├── terraform/                  # GCP Infrastructure as Code
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── modules/
│   │
│   ├── github-workflows/           # CI/CD
│   │   ├── test.yml
│   │   ├── deploy.yml
│   │   ├── security-scan.yml
│   │   └── performance-test.yml
│   │
│   └── .env.example
│
├── docs/                            # Documentation
│   ├── ARCHITECTURE.md             # Architecture overview
│   ├── API.md                      # API documentation
│   ├── CONTRIBUTING.md             # Contributing guide
│   ├── DEPLOYMENT.md               # Deployment guide
│   ├── DATABASE.md                 # Database schema
│   ├── INTEGRATIONS.md             # Integration guides
│   ├── TESTING.md                  # Testing strategy
│   └── images/                     # Documentation images
│
├── scripts/                         # Utility scripts
│   ├── setup.sh                    # Initial setup
│   ├── migrate.sh                  # Database migrations
│   ├── seed.sh                     # Database seeding
│   ├── backup.sh                   # Database backup
│   └── deploy.sh                   # Deployment script
│
├── tests/                          # Integration tests
│   ├── e2e/                        # End-to-end tests
│   ├── integration/                # Integration tests
│   └── load/                       # Load testing
│
├── docker-compose.yml              # Local development
├── docker-compose.prod.yml         # Production
├── .env.example                    # Environment variables template
├── .eslintrc.json                  # ESLint config
├── .prettierrc                     # Prettier config
├── tsconfig.json                   # TypeScript config
├── package.json                    # Root package
├── README.md                       # This file
├── LICENSE
└── CHANGELOG.md
```

---

## 📚 الوثائق

| الوثيقة | الوصف |
|--------|--------|
| [ARCHITECTURE.md](docs/ARCHITECTURE.md) | البنية المعمارية للمشروع |
| [API.md](docs/API.md) | توثيق API كاملة |
| [DATABASE.md](docs/DATABASE.md) | Schema و Entity Relationships |
| [DEPLOYMENT.md](docs/DEPLOYMENT.md) | كيفية التوزيع على الإنتاج |
| [CONTRIBUTING.md](docs/CONTRIBUTING.md) | دليل المساهمة |
| [INTEGRATIONS.md](docs/INTEGRATIONS.md) | دليل التكاملات (Shopify, Meta, etc.) |

---

## 🔄 Workflow التطوير

### Branching Strategy
```
main (production)
├── staging (pre-production)
└── develop (development)
    ├── feature/dashboard
    ├── feature/integrations
    ├── feature/analytics
    └── feature/ai-agent
```

### قائمة المهام
```bash
# Create feature branch
git checkout -b feature/your-feature develop

# Make changes and commit
git add .
git commit -m "feat: description of changes"

# Push branch
git push origin feature/your-feature

# Create Pull Request on GitHub
# After review and approval, merge to develop
```

---

## 🧪 Testing

```bash
# Frontend tests
cd apps/frontend
npm run test           # Unit tests
npm run test:e2e       # E2E tests
npm run test:coverage  # Coverage report

# Backend tests
cd apps/backend
npm run test           # Unit tests
npm run test:e2e       # E2E tests
npm run test:coverage

# All tests
npm run test:all
```

---

## 📦 الأوامر المهمة

```bash
# Development
npm run dev            # شغّل الجميع محلياً

# Build
npm run build          # بناء الـ production builds

# Database
npm run migrate        # تشغيل migrations
npm run migrate:undo   # عكس آخر migration
npm run seed           # ملء البيانات الأولية

# Linting & Format
npm run lint           # تحقق من التنسيق
npm run format         # تنسيق تلقائي

# Deployment
npm run deploy:staging # نشر على staging
npm run deploy:prod    # نشر على production
```

---

## 🔐 الأمان

- جميع مفاتيح البيئة في `.env` (لا تضفها في git)
- استخدم HTTPS في الإنتاج
- راجع [docs/SECURITY.md](docs/SECURITY.md) للمزيد

---

## 📞 الدعم

- 📧 البريد الإلكتروني: support@madar.com
- 💬 Slack: #madar-support
- 📋 Issues: [GitHub Issues](https://github.com/your-org/madar-platform/issues)

---

## 📄 الترخيص

هذا المشروع مرخص تحت MIT License - راجع [LICENSE](LICENSE) للتفاصيل.

---

## 🤝 المساهمة

نرحب بمساهماتك! راجع [CONTRIBUTING.md](docs/CONTRIBUTING.md) لمزيد من التفاصيل.

---

## 📊 الحالة الحالية

```
Phase: 1 - MVP Launch
Status: In Development
Last Updated: June 2026
```

---

## 🗺️ Roadmap

- [x] Project Setup & Architecture
- [ ] Frontend: Dashboard & Basic Pages (أسابيع 5-7)
- [ ] Backend: API & Database (أسابيع 5-7)
- [ ] Integrations: Shopify, Meta, Google (أسابيع 8-10)
- [ ] Phase 2: Intelligence & Analytics (أسابيع 14-26)
- [ ] Phase 3: AI Agent (أسابيع 27-39)
- [ ] Phase 4: Marketing OS (أسابيع 40-52)

---

**Made with ❤️ by MADAR Team**
