# 📂 بنية المشروع الكاملة

## 🎯 Overview

```
madar-platform/
├── 📁 apps/                        # التطبيقات الرئيسية
│   ├── frontend/                   # Next.js (Phase 1)
│   └── backend/                    # Node.js API (Phase 1)
│
├── 📁 packages/                    # مكتبات مشتركة
│   ├── shared/                     # Types, constants, utils
│   ├── ui/                         # Component library
│   └── hooks/                      # Custom React hooks
│
├── 📁 services/                    # خدمات ميكروسيرفس
│   ├── integrations/               # API connectors
│   ├── analytics/                  # Analytics engine
│   ├── auth/                       # Authentication
│   └── notifications/              # Email, SMS, push
│
├── 📁 data-pipeline/               # Apache Airflow
│   ├── dags/                       # DAG definitions
│   ├── plugins/                    # Custom operators
│   └── config/                     # Configuration
│
├── 📁 ml/                          # Machine Learning
│   ├── models/                     # Trained models
│   ├── pipelines/                  # Training pipelines
│   └── notebooks/                  # Jupyter notebooks
│
├── 📁 infra/                       # Infrastructure
│   ├── docker/                     # Dockerfiles
│   ├── k8s/                        # Kubernetes manifests
│   ├── terraform/                  # GCP IaC
│   └── github-workflows/           # CI/CD
│
├── 📁 docs/                        # Documentation
│   ├── ARCHITECTURE.md
│   ├── CONTRIBUTING.md
│   └── ...
│
├── 📁 scripts/                     # Automation scripts
│   └── setup.sh
│
├── 📁 tests/                       # E2E & Integration tests
│
├── 📄 Configuration Files
│   ├── package.json
│   ├── tsconfig.json
│   ├── docker-compose.yml
│   ├── .env.example
│   ├── .eslintrc.json
│   ├── .prettierrc
│   └── .gitignore
│
└── 📄 Documentation
    ├── README.md
    ├── GETTING_STARTED.md
    ├── GIT_WORKFLOW.md
    ├── PROJECT_SETUP_SUMMARY.md
    ├── CHANGELOG.md
    └── LICENSE
```

---

## 📊 تفاصيل الأقسام

### 1. apps/ - التطبيقات الرئيسية

```
apps/
├── frontend/
│   ├── src/
│   │   ├── pages/                 # Next.js pages
│   │   ├── components/            # React components
│   │   ├── hooks/                 # Custom hooks
│   │   ├── services/              # API client
│   │   ├── styles/                # CSS/Tailwind
│   │   ├── utils/                 # Utilities
│   │   └── layouts/               # Layout components
│   ├── public/                    # Static assets
│   ├── package.json
│   ├── next.config.js
│   ├── tsconfig.json
│   └── .env.example
│
└── backend/
    ├── src/
    │   ├── routes/                # API routes
    │   ├── controllers/           # Request handlers
    │   ├── services/              # Business logic
    │   ├── models/                # Data models
    │   ├── middleware/            # Custom middleware
    │   ├── utils/                 # Utilities
    │   ├── config/                # Configuration
    │   └── migrations/            # DB migrations
    ├── tests/
    ├── package.json
    ├── tsconfig.json
    └── .env.example
```

### 2. packages/ - مكتبات مشتركة

```
packages/
├── shared/                        # Types & Constants
│   ├── src/
│   │   ├── types/                # TypeScript types
│   │   │   ├── user.ts
│   │   │   ├── store.ts
│   │   │   ├── campaign.ts
│   │   │   ├── metrics.ts
│   │   │   └── api.ts
│   │   ├── constants/
│   │   │   ├── api.ts
│   │   │   ├── colors.ts
│   │   │   ├── dates.ts
│   │   │   └── limits.ts
│   │   └── utils/
│   │       ├── formatters.ts
│   │       ├── validators.ts
│   │       └── helpers.ts
│   └── package.json
│
├── ui/                            # Component Library (Storybook)
│   ├── src/
│   │   ├── button/
│   │   ├── card/
│   │   ├── input/
│   │   ├── chart/
│   │   ├── modal/
│   │   ├── table/
│   │   ├── sidebar/
│   │   ├── dashboard/
│   │   └── index.ts              # Exports
│   ├── stories/                  # Storybook files
│   └── package.json
│
└── hooks/                         # Custom React Hooks
    ├── src/
    │   ├── useAuth.ts
    │   ├── useFetch.ts
    │   ├── useLocalStorage.ts
    │   ├── useLocalStorage.ts
    │   ├── usePagination.ts
    │   ├── useDebounce.ts
    │   └── index.ts
    └── package.json
```

### 3. services/ - خدمات ميكروسيرفس

```
services/
├── integrations/                  # API Connectors
│   ├── src/
│   │   ├── shopify/
│   │   │   ├── client.ts         # Shopify API client
│   │   │   ├── products.ts       # Products sync
│   │   │   ├── orders.ts         # Orders sync
│   │   │   └── webhooks.ts       # Webhook handlers
│   │   ├── meta-ads/
│   │   ├── google-ads/
│   │   ├── tiktok-ads/
│   │   ├── snapchat-ads/
│   │   ├── types/                # Shared types
│   │   ├── utils/
│   │   └── index.ts
│   └── package.json
│
├── analytics/                     # Analytics Engine
│   ├── src/
│   │   ├── calculators/
│   │   │   ├── roas.ts           # ROAS calculation
│   │   │   ├── aov.ts            # Average order value
│   │   │   ├── cpc.ts            # Cost per click
│   │   │   ├── attribution.ts    # Attribution models
│   │   │   └── cohorts.ts        # Cohort analysis
│   │   ├── algorithms/
│   │   │   ├── anomalyDetection.ts
│   │   │   ├── forecasting.ts
│   │   │   └── trends.ts
│   │   └── index.ts
│   └── package.json
│
├── auth/                          # Authentication Service
│   ├── src/
│   │   ├── strategies/
│   │   │   ├── jwt.ts
│   │   │   ├── oauth2.ts
│   │   │   └── google.ts
│   │   ├── utils/
│   │   └── models/
│   └── package.json
│
└── notifications/                 # Notification Service
    ├── src/
    │   ├── email/
    │   ├── sms/
    │   ├── push/
    │   └── templates/
    └── package.json
```

### 4. data-pipeline/ - ETL (Apache Airflow)

```
data-pipeline/
├── dags/                          # DAG definitions
│   ├── shopify_sync.py           # Shopify sync DAG
│   ├── meta_ads_sync.py          # Meta ads sync
│   ├── google_ads_sync.py        # Google ads sync
│   ├── tiktok_sync.py            # TikTok sync
│   ├── data_quality.py           # Quality checks
│   └── __init__.py
│
├── plugins/                       # Custom operators
│   ├── operators/
│   │   ├── api_to_gcs.py
│   │   ├── gcs_to_bigquery.py
│   │   └── validation_operator.py
│   ├── hooks/
│   │   ├── shopify_hook.py
│   │   ├── meta_hook.py
│   │   └── bigquery_hook.py
│   └── __init__.py
│
├── config/
│   ├── airflow.cfg               # Airflow config
│   ├── variables.json            # DAG variables
│   └── secrets.json              # Encrypted secrets
│
├── requirements.txt              # Python dependencies
├── Dockerfile
└── docker-compose.yml
```

### 5. ml/ - Machine Learning

```
ml/
├── models/                        # Trained models
│   ├── anomaly_detection/
│   │   ├── model.pkl
│   │   ├── scaler.pkl
│   │   └── config.json
│   ├── roas_forecasting/
│   ├── churn_prediction/
│   └── recommendations/
│
├── pipelines/                     # Training scripts
│   ├── anomaly_detection.py
│   ├── forecasting.py
│   ├── cohort_analysis.py
│   └── evaluation.py
│
├── notebooks/                     # Jupyter notebooks
│   ├── eda.ipynb                 # Exploratory data analysis
│   ├── model_training.ipynb
│   └── evaluation.ipynb
│
├── requirements.txt
└── training_script.sh
```

### 6. infra/ - Infrastructure

```
infra/
├── docker/                        # Dockerfiles
│   ├── Dockerfile.frontend
│   ├── Dockerfile.backend
│   ├── Dockerfile.airflow
│   ├── Dockerfile.ml
│   └── nginx.conf                # Reverse proxy config
│
├── k8s/                           # Kubernetes (Phase 3)
│   ├── deployments/
│   │   ├── frontend.yml
│   │   ├── backend.yml
│   │   ├── postgres.yml
│   │   └── redis.yml
│   ├── services/
│   ├── configmaps/
│   └── secrets/
│
├── terraform/                     # GCP Infrastructure as Code
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── modules/
│       ├── gke/                  # Kubernetes cluster
│       ├── cloud_run/            # Serverless containers
│       ├── cloud_sql/            # Managed PostgreSQL
│       ├── bigquery/             # Data warehouse
│       └── cloud_storage/        # Object storage
│
└── github-workflows/              # CI/CD Pipelines
    ├── ci.yml                    # Test & build
    ├── deploy.yml                # Deployment
    ├── security-scan.yml         # Security checks
    └── performance-test.yml      # Load testing
```

### 7. docs/ - Documentation

```
docs/
├── ARCHITECTURE.md               # System architecture
├── API.md                        # API documentation
├── DATABASE.md                   # Schema & ER diagrams
├── DEPLOYMENT.md                 # Deployment guide
├── INTEGRATIONS.md               # Integration guides
├── TESTING.md                    # Testing strategy
├── SECURITY.md                   # Security guidelines
├── TROUBLESHOOTING.md            # Troubleshooting
└── images/                       # Documentation images
    ├── architecture.png
    ├── database-schema.png
    └── ...
```

---

## 🔗 Dependencies Between Packages

```
frontend
├── depends on: shared, ui, hooks
└── communicates with: backend API

backend
├── depends on: shared
└── uses: services/integrations, services/analytics

services/integrations
├── depends on: shared
└── fetches from: Shopify, Meta, Google, etc.

services/analytics
├── depends on: shared
└── reads from: PostgreSQL, BigQuery

data-pipeline
└── populates: BigQuery (via dags)

ml
└── reads from: BigQuery (analytics data)
└── serves: predictions to backend
```

---

## 📊 Files Count

```
Configuration:     6 files (.json, .yml, .example)
Scripts:          1 file (setup.sh)
Documentation:    7 files (.md)
GitHub Workflows: 1 file (ci.yml + more coming)
─────────────────────────────────
Total Setup:     ~15 files (ready for development)

Ready for:
- Frontend code (apps/frontend/src)
- Backend code (apps/backend/src)
- Shared packages (packages/*/src)
- Services (services/*/src)
- Data pipeline (data-pipeline/dags)
- ML code (ml/pipelines)
```

---

## 🚀 Next Steps

### Phase 1: Frontend Setup
```
apps/frontend/
├── Create Next.js pages
├── Build UI components
├── Integrate with backend API
└── Setup authentication
```

### Phase 1: Backend Setup
```
apps/backend/
├── Create database schema
├── Build API routes
├── Setup authentication
└── Create controllers & services
```

### Phase 2: Integration Layer
```
services/integrations/
├── Implement Shopify connector
├── Implement Meta Ads connector
├── Implement Google Ads connector
└── Implement TikTok connector
```

---

**Last Updated:** June 16, 2026
