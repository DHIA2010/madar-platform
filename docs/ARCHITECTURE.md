# البنية المعمارية لـ MADAR

---

## 📐 Layered Architecture

```
┌─────────────────────────────────────────────────────────────────────────┐
│                         MADAR PLATFORM ARCHITECTURE                     │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                           │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │                    PRESENTATION LAYER                             │  │
│  │  ┌──────────────┐  ┌──────────────┐  ┌────────────────────┐    │  │
│  │  │  Next.js     │  │  React       │  │  Mobile (Phase 2)  │    │  │
│  │  │  App         │  │  Components  │  │  React Native      │    │  │
│  │  └──────────────┘  └──────────────┘  └────────────────────┘    │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│                                │                                         │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │                      API GATEWAY LAYER                            │  │
│  │  ┌──────────────────────────────────────────────────────────┐   │  │
│  │  │  GraphQL / REST API Endpoints                            │   │  │
│  │  │  - Authentication                                        │   │  │
│  │  │  - Rate Limiting                                         │   │  │
│  │  │  - Request/Response Validation                           │   │  │
│  │  │  - Request Logging                                       │   │  │
│  │  └──────────────────────────────────────────────────────────┘   │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│                                │                                         │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │                    BUSINESS LOGIC LAYER                           │  │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │  │
│  │  │ User Service │  │ Store Service │  │ Analytics    │           │  │
│  │  └──────────────┘  └──────────────┘  │ Service      │           │  │
│  │  ┌──────────────┐  ┌──────────────┐  └──────────────┘           │  │
│  │  │ Campaign     │  │ Product      │  ┌──────────────┐           │  │
│  │  │ Service      │  │ Service      │  │ Integration  │           │  │
│  │  └──────────────┘  └──────────────┘  │ Manager      │           │  │
│  │                                       └──────────────┘           │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│                                │                                         │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │                     DATA ACCESS LAYER (DAO)                       │  │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │  │
│  │  │ User DAO     │  │ Campaign DAO │  │ Metrics DAO  │           │  │
│  │  └──────────────┘  └──────────────┘  └──────────────┘           │  │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │  │
│  │  │ Product DAO  │  │ Order DAO    │  │ Analytics DAO│           │  │
│  │  └──────────────┘  └──────────────┘  └──────────────┘           │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│                                │                                         │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │                      DATA LAYER                                   │  │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │  │
│  │  │ PostgreSQL   │  │ Redis Cache  │  │ BigQuery DW  │           │  │
│  │  │ (Transact.)  │  │ (Real-time)  │  │ (Analytics)  │           │  │
│  │  └──────────────┘  └──────────────┘  └──────────────┘           │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│                                │                                         │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │                  EXTERNAL INTEGRATIONS                            │  │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌────────┐ │  │
│  │  │ Shopify  │ │ Meta Ads │ │ Google   │ │ TikTok   │ │ Others │ │  │
│  │  └──────────┘ └──────────┘ └──────────┘ └──────────┘ └────────┘ │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│                                                                           │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## 🔄 Data Flow

### User Action → API → Business Logic → Database

```
1. USER ACTION
   └─→ Click "View Dashboard"

2. REQUEST
   └─→ GET /api/dashboard?store_id=123&date_range=30d

3. API LAYER
   ├─→ Validate JWT token
   ├─→ Check rate limits
   ├─→ Log request
   └─→ Route to handler

4. BUSINESS LOGIC
   ├─→ Fetch user data
   ├─→ Validate store access
   ├─→ Calculate metrics (ROAS, conversions, etc.)
   ├─→ Check cache (Redis)
   └─→ Generate response

5. DATA ACCESS
   ├─→ Query PostgreSQL (if not cached)
   ├─→ Aggregate from BigQuery (analytics)
   └─→ Cache result (Redis)

6. RESPONSE
   └─→ JSON {metrics, trends, charts}

7. FRONTEND
   └─→ Render dashboard
```

---

## 📦 Backend Services Architecture

### Microservices (Future Expansion)

```
┌──────────────────────────────────────────────────────────────┐
│                    API GATEWAY (Express/Fastify)             │
│            (Routes, Auth, Rate Limiting, Logging)            │
└──────────────────────────────────────────────────────────────┘
                    │
        ┌───────────┼───────────┬──────────────┐
        │           │           │              │
        ▼           ▼           ▼              ▼
   ┌────────┐ ┌────────┐ ┌────────┐  ┌──────────────┐
   │  USER  │ │ STORE  │ │ CAMPAIGN │  │ ANALYTICS   │
   │SERVICE │ │SERVICE │ │ SERVICE  │  │  SERVICE    │
   └────────┘ └────────┘ └────────┘  └──────────────┘
        │           │           │              │
        └───────────┴───────────┴──────────────┘
                    │
        ┌───────────┴───────────┐
        │                       │
        ▼                       ▼
   ┌─────────────┐      ┌──────────────┐
   │ PostgreSQL  │      │ Redis Cache  │
   │  (Primary)  │      │ (Session)    │
   └─────────────┘      └──────────────┘

   ┌──────────────────────────────────┐
   │       BigQuery (Analytics)       │
   │   (Synced via ETL Pipeline)      │
   └──────────────────────────────────┘
```

---

## 🔌 Integration Architecture

### How External APIs Are Connected

```
┌────────────────────────────────────────────────────────┐
│           INTEGRATION LAYER (services/)                │
├────────────────────────────────────────────────────────┤
│                                                          │
│  ┌──────────────────────────────────────────────────┐  │
│  │          CONNECTOR MANAGER                       │  │
│  │  - OAuth Token Management                        │  │
│  │  - Rate Limiting (per API limits)                │  │
│  │  - Request Queuing                               │  │
│  │  - Error Handling & Retries                      │  │
│  └──────────────────────────────────────────────────┘  │
│           │                    │                        │
│  ┌────────▼─────────┐ ┌────────▼──────────┐          │
│  │ SHOPIFY ADAPTER  │ │  META ADS ADAPTER │          │
│  │ ├─ Products API  │ │ ├─ Accounts API   │          │
│  │ ├─ Orders API    │ │ ├─ Campaigns API  │          │
│  │ └─ Webhooks      │ │ └─ Insights API   │          │
│  └──────────────────┘ └──────────────────┘          │
│                                                         │
│  ┌──────────────────┐  ┌────────────────────┐        │
│  │ GOOGLE ADAPTER   │  │  TIKTOK ADAPTER    │        │
│  │ ├─ Ads API       │  │  ├─ Ads API        │        │
│  │ ├─ Analytics API │  │  └─ Events API     │        │
│  │ └─ Reports API   │  └────────────────────┘        │
│  └──────────────────┘                                 │
│                                                         │
└────────────────────────────────────────────────────────┘
```

---

## 📊 ETL Pipeline Architecture

### Data Synchronization Flow

```
┌──────────────────────────────────────────────────────────┐
│              APACHE AIRFLOW ORCHESTRATION               │
├──────────────────────────────────────────────────────────┤
│                                                            │
│  ┌─────────────────────────────────────────────────┐    │
│  │         Scheduled DAGs (Directed Acyclic        │    │
│  │             Graphs)                             │    │
│  │  ┌─────────────┐  ┌──────────────────┐        │    │
│  │  │ Shopify Sync│  │  Meta Ads Sync   │        │    │
│  │  │ (Every 4hr) │  │  (Every 4hr)     │        │    │
│  │  └─────────────┘  └──────────────────┘        │    │
│  │  ┌─────────────┐  ┌──────────────────┐        │    │
│  │  │ Google Sync │  │  TikTok Sync     │        │    │
│  │  │ (Every 4hr) │  │  (Every 4hr)     │        │    │
│  │  └─────────────┘  └──────────────────┘        │    │
│  └─────────────────────────────────────────────────┘    │
│           │              │              │               │
│           └──────────────┼──────────────┘               │
│                          ▼                              │
│  ┌────────────────────────────────────────┐            │
│  │     DATA TRANSFORMATION & VALIDATION   │            │
│  │  ├─ Data quality checks                │            │
│  │  ├─ Deduplication                      │            │
│  │  ├─ Normalization                      │            │
│  │  └─ Enrichment                         │            │
│  └────────────────────────────────────────┘            │
│                        ▼                               │
│  ┌────────────────────────────────────────┐            │
│  │        LOAD TO DATA WAREHOUSE          │            │
│  │  ┌──────────────────────────────────┐  │            │
│  │  │   BIGQUERY (Staging → Prod)      │  │            │
│  │  │  - Raw Data Tables               │  │            │
│  │  │  - Processed Data Tables         │  │            │
│  │  │  - Aggregated Metrics            │  │            │
│  │  └──────────────────────────────────┘  │            │
│  └────────────────────────────────────────┘            │
│                                                          │
└──────────────────────────────────────────────────────────┘
```

---

## 🤖 ML/Analytics Pipeline

### Real-time Calculations

```
┌────────────────────────────────────────────────────┐
│    ANALYTICS ENGINE (Backend Services)             │
├────────────────────────────────────────────────────┤
│                                                     │
│  ┌──────────────────────────────────────┐         │
│  │  METRICS CALCULATOR                  │         │
│  │  - ROAS = Revenue / Ad Spend         │         │
│  │  - CPC = Cost / Clicks               │         │
│  │  - Conversion Rate = Orders / Clicks │         │
│  │  - AOV = Revenue / Orders            │         │
│  │  - CAC = Ad Spend / Customers        │         │
│  └──────────────────────────────────────┘         │
│                                                     │
│  ┌──────────────────────────────────────┐         │
│  │  ATTRIBUTION ENGINE (Phase 2)        │         │
│  │  - First-Touch Attribution           │         │
│  │  - Last-Touch Attribution            │         │
│  │  - Multi-Touch Attribution           │         │
│  │  - Time Decay Models                 │         │
│  └──────────────────────────────────────┘         │
│                                                     │
└────────────────────────────────────────────────────┘

┌────────────────────────────────────────────────────┐
│  ML/AI PIPELINE (Batch Jobs)                       │
├────────────────────────────────────────────────────┤
│                                                     │
│  ┌──────────────────────────────────────┐         │
│  │  ANOMALY DETECTION                   │         │
│  │  Model: Isolation Forest / Z-Score   │         │
│  │  Frequency: Daily                    │         │
│  └──────────────────────────────────────┘         │
│                                                     │
│  ┌──────────────────────────────────────┐         │
│  │  FORECASTING (Phase 2)               │         │
│  │  Model: ARIMA / Prophet              │         │
│  │  Forecast: Next 30 days              │         │
│  └──────────────────────────────────────┘         │
│                                                     │
│  ┌──────────────────────────────────────┐         │
│  │  RECOMMENDATIONS (Phase 2)           │         │
│  │  Rule-based + ML hybrid              │         │
│  │  Update frequency: Weekly            │         │
│  └──────────────────────────────────────┘         │
│                                                     │
└────────────────────────────────────────────────────┘
```

---

## 🔐 Security Architecture

```
┌────────────────────────────────────────────────────┐
│         SECURITY LAYERS                            │
├────────────────────────────────────────────────────┤
│                                                     │
│  1. AUTHENTICATION                                │
│     ├─ OAuth 2.0 (Google, Meta)                  │
│     ├─ JWT Tokens                                │
│     └─ Refresh Token Rotation                    │
│                                                     │
│  2. AUTHORIZATION                                 │
│     ├─ Role-Based Access Control (RBAC)          │
│     └─ Row-Level Security (RLS)                  │
│                                                     │
│  3. ENCRYPTION                                    │
│     ├─ TLS 1.3 (in transit)                      │
│     ├─ AES-256 (at rest)                         │
│     └─ API key encryption                        │
│                                                     │
│  4. API SECURITY                                  │
│     ├─ Rate Limiting (IP-based)                  │
│     ├─ CORS Configuration                        │
│     ├─ Input Validation (Zod)                    │
│     ├─ SQL Injection Prevention (Prepared Stmts) │
│     └─ CSRF Protection                           │
│                                                     │
│  5. MONITORING                                    │
│     ├─ Request Logging                           │
│     ├─ Anomaly Detection                         │
│     ├─ Alert System                              │
│     └─ Audit Trail                               │
│                                                     │
└────────────────────────────────────────────────────┘
```

---

## 📈 Scalability Considerations

### Horizontal Scaling

```
Load Balancer (Nginx)
        │
        ├─► Backend Instance 1
        ├─► Backend Instance 2
        └─► Backend Instance 3

Database (Managed PostgreSQL)
        └─► Auto-scaling storage

Cache Layer (Redis)
        └─► Cluster mode (Phase 2)

Data Warehouse (BigQuery)
        └─► Partitioned tables by date
            └─► Automatic scaling
```

### Optimization Strategies

1. **Database**
   - Index on frequent queries
   - Partitioning by store_id
   - Materialized views for aggregates

2. **API**
   - Response caching (Redis)
   - GraphQL field selection
   - Pagination & pagination cursors

3. **Frontend**
   - Code splitting
   - Image optimization
   - Service worker caching

---

## 🚀 Deployment Architecture

### Production Deployment

```
GitHub ──┐
         └─► CI/CD Pipeline (GitHub Actions)
                 │
         ┌───────┼───────┐
         │       │       │
    ┌────▼──┐ ┌──▼───┐ ┌─▼────┐
    │ Test  │ │Build │ │Deploy│
    └───────┘ └──────┘ └──────┘
                         │
         ┌───────────────┼───────────────┐
         │               │               │
    ┌────▼─────┐   ┌─────▼────┐   ┌─────▼────┐
    │ Staging  │   │Production│   │ Analytics│
    │ GCP      │   │ GCP      │   │ BigQuery │
    │ Cloud Run│   │ Cloud Run│   │          │
    └──────────┘   └──────────┘   └──────────┘
```

---

## 📞 Support

For architecture questions, contact:
- Architecture Lead: architecture@madar.com
- Technical Discussion: #arch-discussion (Slack)

