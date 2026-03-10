# VelvetPulse

**Luxury Fashion Feedback and Purchase Intelligence Platform**

VelvetPulse collects post-purchase feedback from luxury fashion customers via pre-signed email links, analyzes responses alongside order history, and predicts future purchasing behavior using machine learning.

## Architecture

| Service | Stack | Domain |
|---------|-------|--------|
| Admin SPA | React 18, Vite | `admin.lvh.me` |
| User Form SPA | React 18, Vite | `user.lvh.me` |
| Backend API | Node.js, TypeScript, Express | `backend.lvh.me` |
| Classifier | Python, FastAPI, scikit-learn | Internal (ClusterIP) |
| Database | PostgreSQL 16 | Internal (ClusterIP) |

## Quick Start

### Prerequisites

Run the setup script to install required tools:

```bash
cd infrastructure
chmod +x setup.sh
./setup.sh
```

This installs: minikube, helm, tilt, kubectl.

### Development with Tilt

```bash
cd infrastructure
tilt up
```

Tilt will build all Docker images, deploy Helm charts, and enable live reload.

Access the services via ingress:
- **Admin Panel**: http://admin.lvh.me:8080
- **User Feedback**: http://user.lvh.me:8080
- **Backend API**: http://backend.lvh.me:8080

Or via direct port-forwards:
- **Admin Panel**: http://localhost:5173
- **User Feedback**: http://localhost:5174
- **Backend API**: http://localhost:3000

### Database Setup

Run migrations against the PostgreSQL instance:

```bash
cd backend
npm install
DATABASE_URL=postgresql://velvetpulse:velvetpulse@localhost:5432/velvetpulse npm run migrate
```

### Local Development (without Kubernetes)

**Backend:**
```bash
cd backend
npm install
cp .env.example .env
npm run dev
```

**Classifier:**
```bash
cd classifier
pip install -r requirements.txt
cp .env.example .env
uvicorn app.main:app --port 8000 --reload
```

**Admin:**
```bash
cd admin
npm install
npm run dev
```

**User:**
```bash
cd user
npm install
npm run dev
```

## Seed Data

The migration seeds the database with:
- 1 admin account (`admin@velvetpulse.com` / `admin123`)
- 1,000 users across 6 locales (en, fr, de, it, es, ja)
- 200 luxury products from 10 brands (Gucci, Prada, Burberry, Versace, Dior, Chanel, Louis Vuitton, Hermes, Balenciaga, Valentino)
- 3,000-5,000 orders with product items
- 100 feedback campaigns with 6 questions each
- 50,000-100,000 simulated survey answers

## API Routes

### Admin (`/api/admin`)
- `POST /auth/login` - Admin login
- `GET /users` - List users (paginated, filterable)
- `GET /users/:id` - User detail
- `GET /users/:id/orders` - User orders
- `GET /users/:id/answers` - User feedback answers
- `GET /orders` - All orders
- `GET /orders/:id` - Order detail
- `GET /products` - Product catalog
- `GET /campaigns` - List campaigns
- `POST /campaigns` - Create campaign
- `PUT /campaigns/:id` - Update campaign
- `GET /campaigns/:id` - Campaign detail
- `GET /campaigns/:id/responses` - Campaign responses
- `POST /campaigns/:id/generate-tokens` - Generate feedback tokens
- `GET /predictions/users/:id` - User purchase predictions
- `GET /predictions/campaign/:id/summary` - Campaign prediction summary

### User (`/api/user`)
- `GET /feedback` - Get feedback form (JWT required)
- `POST /feedback` - Submit feedback
- `GET /recommendations` - Product recommendations
- `GET /profile` - User profile

## ML Models

**Purchase Probability Classifier**: Decision Tree that predicts spend tiers (low/medium/high/premium) based on survey answers and order history.

**Product Recommender**: Nearest Neighbors that finds similar users and recommends products they purchased.

## Project Structure

```
/admin          - React admin SPA
/user           - React user feedback SPA
/backend        - TypeScript Express API
/classifier     - Python FastAPI ML service
/infrastructure - Helm charts, Tiltfile, setup script
```
