# Enterprise AI-Powered Project Management System

A production-ready, modular full-stack application designed to automate project tracking, activity audits, client interaction analysis, and meeting insights using LangChain agents, vector index search, and relational database state management.

---

## 🚀 Architectural Architecture Overview

```mermaid
graph TD
    User([End User / Web Client]) -->|Port 3000 / Port 80 Nginx| Frontend[Next.js Frontend]
    Frontend -->|REST APIs Port 8001| Backend[Express Backend]
    Backend -->|Prisma ORM Port 5432| DB[(PostgreSQL Database)]
    Backend -->|Pub/Sub & Caching Port 6379| Redis[(Redis Server)]
    Backend -->|REST / Webhooks Port 8000| AIService[FastAPI AI Service]
    AIService -->|Data Pulls / Updates| Backend
    AIService -->|Embeddings & Completion| OpenAI[OpenAI API]
    AIService -->|Vector Storage| Pinecone[(Pinecone Vector DB)]
```

---

## 🛠️ Technology Stack
*   **Frontend**: Next.js v16, React v19, Tailwind CSS v4, TanStack Query v5.
*   **Backend**: Node.js v20 (ESM), Express.js, Prisma ORM, PostgreSQL (pg driver).
*   **AI Engine**: Python v3.11, FastAPI, LangChain, FAISS CPU, Pinecone DB.
*   **Caching & Queue**: Redis Client v5, node-cron.
*   **Reverse Proxy & SSL**: Nginx (Alpine), Certbot (Let's Encrypt).

---

## 📁 Repository Directory Structure

```
├── .github/                      # CI/CD Workflows
├── ai/                           # Python FastAPI Service
│   ├── routers/                  # Endpoint routers
│   ├── scheduler/                # APScheduler jobs
│   ├── services/                 # AI & Orchestration engines
│   └── requirements.txt          # Python Packages
├── backend/                      # Node.js Express Backend
│   ├── prisma/                   # Database schemas & migrations
│   └── src/app/                  # Core routes, middleware, modules
├── frontend/                     # Next.js Frontend
│   └── src/                      # UI Pages, components, configurations
├── nginx/                        # Proxy Configuration
└── docker-compose.yml            # Main container orchestration
```

---

## ⚙️ Quick Installation

### Prerequisites
*   [Docker Desktop](https://www.docker.com/products/docker-desktop/) (v24.0.0+)
*   [Node.js](https://nodejs.org/) v20+ (for local/non-docker development)
*   [Python](https://www.python.org/) v3.11+ (for local/non-docker AI testing)

### Step 1: Environment Setup
Copy the example configuration to a new `.env` file at the root:
```bash
cp .env.example .env
```
Ensure you update the placeholder secrets (e.g. `OPENAI_API_KEY`, `PINECONE_API_KEY`, etc.) inside the newly created `.env`.

### Step 2: Launch via Docker Compose
Build and run the entire stack using the default Compose layout:
```bash
docker compose up -d --build
```
This command spins up the database, Redis cache, backend REST API, FastAPI intelligence engine, and Next.js frontend application.

To start with local hot-reloading (ideal for active development):
```bash
docker compose -f docker-compose.yml -f docker-compose.dev.yml up -d --build
```

---

## 📡 Core API Reference Summary

### Backend API (`/api`)
*   `POST /api/auth/register` - Create a new user profile.
*   `POST /api/auth/login` - Verify credentials, retrieve JWT tokens.
*   `GET /api/admin/project-management/public/all/for-ai` - Serves project datasets for LLM indexing.

### AI Service (`/summary`)
*   `POST /summary/project?id=<id>` - Aggregates project logs and computes logical health score.
*   `POST /summary/email-draft?id=<id>` - Generates AI reply suggestions for customer emails.
*   `POST /summary/meeting?id=<id>` - Analyzes meeting transcripts and extracts RAIDD actions.

---

## 🛡️ Security & Performance Configuration
*   **Database Migrations**: Automatic schema updates are executed via Prisma in `docker-entrypoint.sh` prior to starting the web listener.
*   **CORS Configuration**: Restrict the origin whitelist inside `backend/src/app.js` when pushing to production.
*   **Production Reverse Proxy**: Nginx routes standard web requests (Port 80) to Next.js or `/api` to Express.

---

## 📄 License and Credits
*   **License**: ISC
*   **Credits**: Google DeepMind / Antigravity pair programming workspace.
