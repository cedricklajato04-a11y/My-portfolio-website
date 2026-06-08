# 🗂️ CENNSEI PORTFOLIO — DEVELOPMENT PHASES

**Version:** 2.0
**Owner:** Cennsei
**Stack:** React + TypeScript + Vite · Node.js + Express + TypeScript · Supabase · Vercel / Railway

---

## UPDATED ARCHITECTURE OVERVIEW

```
cennsei-portfolio/
│
├── frontend/                        # React + TypeScript + Vite
│   ├── public/
│   │   ├── resume.pdf
│   │   └── hero-showcase/
│   │
│   └── src/
│       ├── app/
│       │   └── App.tsx              # SPA hash-router + page transitions
│       │
│       ├── features/                # Product modules
│       │   ├── navbar/
│       │   │   └── components/
│       │   │       └── Navbar.tsx   # Sticky glass nav + mobile hamburger
│       │   ├── hero/
│       │   │   └── components/
│       │   │       └── HomePage.tsx # Hero, Focus band, About/Stats, Projects, Journey, Contact CTA
│       │   ├── about/
│       │   │   └── components/
│       │   │       └── AboutPage.tsx
│       │   ├── expertise/
│       │   │   ├── components/
│       │   │   │   ├── ExpertisePage.tsx
│       │   │   │   ├── CategorySection.tsx  # Category + carousel wrapper
│       │   │   │   ├── SkillCarousel.tsx    # Infinite CSS scroll carousel
│       │   │   │   └── LogoCard.tsx
│       │   │   └── data/
│       │   │       └── index.ts
│       │   ├── projects/
│       │   │   └── components/
│       │   │       └── ProjectsPage.tsx
│       │   ├── journey/
│       │   │   └── components/
│       │   │       └── JourneyPage.tsx      # Framer-motion alternating timeline
│       │   ├── contact/
│       │   │   └── components/
│       │   │       └── ContactPage.tsx      # Wired form → POST /api/contact
│       │   └── footer/
│       │       └── components/
│       │           └── Footer.tsx
│       │
│       ├── shared/
│       │   ├── components/
│       │   │   └── Icon/
│       │   │       └── Icon.tsx             # CSS icon component
│       │   ├── animations/
│       │   │   ├── FadeUp.tsx               # Scroll-triggered fade + translateY
│       │   │   ├── Reveal.tsx               # Directional reveal (up/left/right)
│       │   │   └── Stagger.tsx              # Staggered children animation
│       │   ├── hooks/
│       │   │   ├── useScrollSpy.ts          # IntersectionObserver scroll spy
│       │   │   ├── useMediaQuery.ts         # Responsive breakpoint hook
│       │   │   └── useDebounce.ts           # Generic debounce hook
│       │   ├── constants/
│       │   │   └── portfolio.ts             # All static data (single source of truth)
│       │   ├── utils/
│       │   └── types/
│       │
│       ├── services/
│       │   ├── api-client.ts                # Typed fetch wrapper → backend
│       │   ├── supabase.ts                  # Supabase client (anon/public)
│       │   └── analytics.ts                 # Fire-and-forget page view tracker
│       │
│       ├── styles/
│       │   ├── variables.css                # Design tokens (colors, spacing, radius)
│       │   ├── typography.css               # Font scale, Inter, eyebrow style
│       │   └── globals.css                  # All component + layout CSS (~2000 lines)
│       │
│       └── main.tsx
│
├── backend/                         # Node.js + Express + TypeScript
│   └── src/
│       ├── modules/
│       │   ├── projects/
│       │   │   ├── controller.ts    # getProjects, getProjectBySlug
│       │   │   ├── service.ts       # Business logic
│       │   │   ├── repository.ts    # Supabase queries
│       │   │   ├── routes.ts        # GET /api/projects, GET /api/projects/:slug
│       │   │   └── validator.ts     # Slug param validation
│       │   ├── contact/
│       │   │   ├── controller.ts    # submitContact
│       │   │   ├── service.ts
│       │   │   ├── repository.ts    # INSERT into contact_messages
│       │   │   ├── routes.ts        # POST /api/contact (rate-limited)
│       │   │   └── validator.ts     # name, email, message validation
│       │   ├── timeline/
│       │   │   ├── controller.ts    # getTimeline
│       │   │   ├── service.ts
│       │   │   ├── repository.ts
│       │   │   └── routes.ts        # GET /api/timeline
│       │   └── analytics/
│       │       ├── controller.ts    # trackPageView, getAnalyticsSummary
│       │       ├── service.ts
│       │       ├── repository.ts
│       │       └── routes.ts        # POST /api/analytics/track, GET /api/analytics/summary
│       │
│       ├── shared/
│       │   ├── errors/
│       │   │   └── AppError.ts      # Typed HTTP error class
│       │   ├── logger/
│       │   │   └── index.ts         # Structured JSON logger
│       │   ├── middleware/
│       │   │   ├── errorHandler.ts  # Global Express error handler
│       │   │   └── rateLimiter.ts   # Global + contact-specific rate limits
│       │   └── validators/
│       │       └── validate.ts      # express-validator result checker
│       │
│       ├── config/
│       │   ├── env.ts               # Validates required env vars at startup
│       │   ├── database.ts          # Re-exports supabase as db
│       │   └── supabase.ts          # Supabase service-role client
│       │
│       ├── app.ts                   # Express app (helmet, CORS, routes, error handler)
│       └── server.ts                # HTTP listener + startup log
│
├── database/
│   ├── migrations/
│   │   ├── 001_projects.sql         # projects table + RLS
│   │   ├── 002_technologies.sql     # technologies + project_technologies join
│   │   ├── 003_contact_messages.sql # contact_messages table + RLS
│   │   ├── 004_timeline.sql         # journey table + RLS
│   │   ├── 005_resume.sql           # resume metadata + RLS
│   │   └── 006_analytics.sql        # visitor_analytics table + RLS
│   ├── seed/
│   │   ├── projects.sql             # 3 real projects seeded
│   │   ├── technologies.sql         # Full tech stack seeded
│   │   └── timeline.sql             # Journey 2023–2026 seeded
│   └── schema/
│       └── schema.sql               # Runs all migrations in order
│
├── assets/
│   ├── profile/
│   ├── projects/
│   │   ├── payroll/
│   │   ├── tuition/
│   │   └── task-manager/
│   ├── logos/
│   └── resume/
│
├── docs/
│   ├── Architecture.md
│   ├── branding.md
│   ├── documents.md
│   └── phases.md                    # ← this file
│
└── docker/
```

---

## PHASE 1 — FRONTEND

**Goal:** Complete, pixel-perfect, fully responsive frontend. No backend required to run.

### 1.1 Setup & Configuration

- [x] Vite + React + TypeScript project initialized
- [x] `tsconfig.json` configured (strict mode, bundler module resolution)
- [x] `vite.config.ts` with React plugin
- [x] `tailwind.config.ts` present (project uses plain CSS, not utility classes)
- [x] Inter font loaded via Google Fonts in `index.html`
- [x] `index.html` — meta tags, OG tags, theme-color, description

### 1.2 Design System

- [x] `variables.css` — full design token set
  - Colors: `#0F1115` bg, `#22C55E` accent, `#F8FAFC` text, `#94A3B8` muted
  - Layout: `--container: 1280px`, `--section-gap: 120px`
  - Motion: `--ease: 300ms cubic-bezier(0.4, 0, 0.2, 1)`
- [x] `typography.css` — Inter font scale, heading weights 800, eyebrow style
- [x] `globals.css` — all component, layout, and responsive CSS

### 1.3 Shared System

- [x] `Icon` component — CSS-only icon system
- [x] `FadeUp` — scroll-triggered fade + slide animation
- [x] `Reveal` — directional reveal (up / left / right)
- [x] `Stagger` + `StaggerItem` — staggered children entry animation
- [x] `useDebounce` — generic debounce hook
- [x] `useMediaQuery` — responsive breakpoint hook
- [x] `useScrollSpy` — IntersectionObserver active section tracker
- [x] `portfolio.ts` — single source of truth for all static content

### 1.4 Feature Modules

#### Navbar
- [x] Sticky glassmorphism header
- [x] Desktop nav links with active state (green underline)
- [x] Mobile hamburger button (3-line → X animation)
- [x] Mobile slide-down drawer with all nav links
- [x] Body scroll lock when drawer is open
- [x] Auto-close on navigation / outside click

#### Hero (HomePage)
- [x] Two-column layout — copy left, profile card right
- [x] Profile card — green gradient avatar, status dot, BSCS badge, tech tags
- [x] Correct headline: "Building Modern Software Experiences That Solve Real Problems."
- [x] CTA buttons — View Projects + Download Resume
- [x] Currently Exploring band — 5 focus area pills
- [x] About teaser with real stats (3rd Year, 3+ years, 7+ techs, 3 projects)
- [x] Expertise preview cards (4 cards)
- [x] Home projects grid — 3 real projects (Payroll, Tuition, Task Manager)
- [x] Journey timeline preview
- [x] Contact CTA panel with real email

#### About
- [x] Correct headline and quote
- [x] Real content — BSCS student, goal statement
- [x] 4 metric stat cards (3rd Year, 7+ Techs, 3+ Projects, Continuous Learner)
- [x] Academic panel — 3 foundations listed
- [x] Vision section — 3 honest, student-appropriate goals
- [x] CTA linking to Expertise page

#### Expertise
- [x] 4 category sections with infinite scroll carousels
  - Programming Languages (Java, Python, C++, C#, HTML, CSS, Flutter)
  - Database & Backend (MySQL, Supabase, Laragon)
  - Productivity Tools (Git, GitHub, VS Code, Office Suite)
  - Professional Skills (Team Collaboration, Communication, etc.)
- [x] Pause-on-hover carousel behavior
- [x] No visible loop jump
- [x] CTA linking to Projects

#### Projects
- [x] Featured project layout — Payroll Management System
- [x] 2-column grid — Tuition System + Task Manager
- [x] Per-project: status badge, year, description, feature list, tech tags
- [x] GitHub link shown only when URL is provided
- [x] Project Philosophy section (3 principles)
- [x] Contact CTA

#### Journey
- [x] Alternating left/right timeline with center spine
- [x] 4 milestones — 2023, 2024, 2025, 2026
- [x] Framer-motion entry animations (slide from correct side)
- [x] Tag clouds per milestone
- [x] Year watermark behind cards
- [x] Closing statement CTA

#### Contact
- [x] Real email: Cennsei30520@gmail.com
- [x] Real phone: 09453468323
- [x] Live PHT clock (updates every second)
- [x] 3 quick-action cards — GitHub, LinkedIn, Resume PDF
- [x] Contact form — name, email, message
- [x] Form connected to `POST /api/contact`
- [x] Loading / success / error states with feedback messages

#### Footer
- [x] Brand name, tagline, description
- [x] Social links — GitHub, LinkedIn, Email
- [x] Navigation columns
- [x] Status card — "Available for internships & opportunities"
- [x] © 2026 copyright

### 1.5 Responsiveness

- [x] Desktop (1280px+) — full layouts
- [x] Tablet (1080px) — stacked grids, 2-col expertise
- [x] Mobile (760px) — single column, hamburger nav, no horizontal scroll
- [x] Touch-friendly tap targets (min 48px)

### 1.6 Performance & Accessibility

- [x] `aria-label` on all interactive elements
- [x] `aria-hidden` on all decorative elements
- [x] `aria-expanded` + `aria-controls` on hamburger
- [x] Form labels with `htmlFor` / `id` pairing
- [x] `role="status"` and `role="alert"` on form feedback
- [x] Smooth scroll behavior via CSS
- [x] Framer-motion transitions: max 800ms, no bounce, no parallax

### 1.7 To Do — Phase 1 Remaining

- [ ] Add real profile photo to `/public/hero-showcase/` (replace placeholder)
- [ ] Add real project screenshots to `/assets/projects/`
- [ ] Add `resume.pdf` to `/public/`
- [ ] Add favicon to `/public/`
- [ ] Add real GitHub and LinkedIn URLs to `portfolio.ts → contactInfo`
- [ ] Wire GitHub URL for any public project repos

---

## PHASE 2 — BACKEND

**Goal:** Production-ready REST API with validation, rate limiting, security, and Supabase integration.

### 2.1 Setup & Configuration

- [x] Node.js + Express + TypeScript
- [x] `tsx watch` for development hot-reload
- [x] `tsconfig.json` — ES2020, NodeNext module resolution, strict mode
- [x] `package.json` — all dependencies pinned to stable versions
- [x] `.env` — structured with all required keys documented

### 2.2 Config Layer

- [x] `config/env.ts` — throws at startup if any required var is missing
- [x] `config/supabase.ts` — service-role client (server-side only)
- [x] `config/database.ts` — re-exports `db` alias (easy to swap)

### 2.3 Shared Infrastructure

- [x] `AppError` — typed error class, carries HTTP status code
- [x] JSON structured logger — `info`, `warn`, `error` with timestamps
- [x] `errorHandler` middleware — maps AppError to JSON responses
- [x] `globalLimiter` — 120 req/min per IP
- [x] `contactLimiter` — 5 req/15min per IP on POST /api/contact
- [x] `validate` middleware — runs express-validator, returns 422 on failure

### 2.4 API Endpoints

| Method | Route | Description |
|--------|-------|-------------|
| GET | `/health` | Server health check |
| GET | `/api/projects` | All projects with joined technologies |
| GET | `/api/projects/:slug` | Single project by slug |
| POST | `/api/contact` | Submit contact message (rate-limited) |
| GET | `/api/timeline` | All journey entries ordered by year |
| POST | `/api/analytics/track` | Track a page view |
| GET | `/api/analytics/summary` | Last 500 page views |

### 2.5 Security

- [x] `helmet` — sets secure HTTP headers
- [x] `cors` — origin locked to `FRONTEND_ORIGIN` env var
- [x] Request body limit: `16kb`
- [x] Input sanitization via `express-validator`
- [x] Rate limiting on all routes
- [x] Supabase service key is never sent to the frontend

### 2.6 To Do — Phase 2 Remaining

- [ ] Install dependencies: `npm install` in `/backend`
- [ ] Fill in real `SUPABASE_URL` and `SUPABASE_SERVICE_KEY` in `.env`
- [ ] Test all endpoints with Postman or `curl`
- [ ] Add email notification on contact submit (Phase 2.5 — Resend or Nodemailer)
- [ ] Add resume endpoint: `GET /api/resume` → returns Supabase Storage URL
- [ ] Add request logging middleware (log method, path, status, duration)

---

## PHASE 3 — DATABASE

**Goal:** Supabase PostgreSQL schema deployed with RLS, indexes, and real seed data.

### 3.1 Schema Design

- [x] `projects` — id, title, slug (unique), description, image_url, github_url, live_url, featured, created_at
- [x] `technologies` — id, name, logo_url, category (enum: Programming / Backend / Tools / Soft Skills)
- [x] `project_technologies` — join table (project_id FK + technology_id FK, composite PK)
- [x] `contact_messages` — id, name, email, message, created_at
- [x] `journey` — id, year, title, description
- [x] `resume` — id, file_url, updated_at
- [x] `visitor_analytics` — id, page, country, visited_at

### 3.2 Row-Level Security

- [x] All tables have RLS enabled
- [x] `projects`, `technologies`, `project_technologies`, `journey`, `resume` — public SELECT
- [x] `contact_messages`, `visitor_analytics` — service-role INSERT only (no public read)

### 3.3 Migrations

- [x] `001_projects.sql` — projects table + RLS policy
- [x] `002_technologies.sql` — technologies + project_technologies + RLS
- [x] `003_contact_messages.sql` — contact_messages + RLS
- [x] `004_timeline.sql` — journey table + RLS
- [x] `005_resume.sql` — resume table + RLS
- [x] `006_analytics.sql` — visitor_analytics + RLS

### 3.4 Seed Data

- [x] `projects.sql` — 3 projects: Payroll, Tuition, Task Manager
- [x] `technologies.sql` — 22 technologies across all 4 categories
- [x] `timeline.sql` — 4 journey entries (2023–2026)

### 3.5 To Do — Phase 3 Remaining

- [ ] Create Supabase project at [supabase.com](https://supabase.com)
- [ ] Run migrations in Supabase SQL Editor (001 → 006 in order)
- [ ] Run seed files
- [ ] Link projects to technologies via `project_technologies` table
- [ ] Add `image_url` values once project screenshots are uploaded to Supabase Storage
- [ ] Upload `cennsei-resume.pdf` to Supabase Storage → save URL in `resume` table
- [ ] Add indexes for performance:

```sql
CREATE INDEX idx_projects_slug     ON projects (slug);
CREATE INDEX idx_projects_featured ON projects (featured);
CREATE INDEX idx_analytics_page    ON visitor_analytics (page);
CREATE INDEX idx_analytics_visited ON visitor_analytics (visited_at DESC);
```

---

## PHASE 4 — DEPLOYMENT

**Goal:** Live production URLs for both frontend and backend with CI/CD.

### 4.1 Frontend — Vercel

**Recommended platform:** Vercel (native Vite support, free tier, automatic HTTPS)

**Steps:**
1. Push repository to GitHub
2. Import project in [vercel.com](https://vercel.com)
3. Set framework preset to **Vite**
4. Set root directory to `frontend`
5. Add environment variables in Vercel dashboard:

```
VITE_API_URL=https://your-backend.railway.app
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key
```

6. Deploy → get `https://cennsei.vercel.app` (or custom domain)

**Build command:** `npm run build`
**Output directory:** `dist`

### 4.2 Backend — Railway

**Recommended platform:** Railway (Node.js support, free tier, automatic deploys from GitHub)

**Steps:**
1. Create new project in [railway.app](https://railway.app)
2. Connect GitHub repository
3. Set root directory to `backend`
4. Add environment variables in Railway dashboard:

```
PORT=3000
NODE_ENV=production
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_SERVICE_KEY=your-service-role-key
FRONTEND_ORIGIN=https://cennsei.vercel.app
```

5. Deploy → get `https://cennsei-backend.railway.app`

**Start command:** `npm run build && npm start`

### 4.3 Custom Domain (Optional)

1. Purchase domain (e.g., `cennsei.dev`)
2. Add domain in Vercel → update DNS records at registrar
3. Update `FRONTEND_ORIGIN` in Railway to match custom domain
4. Update CORS in backend to allow the new domain

### 4.4 Production Checklist

#### Security
- [ ] `NODE_ENV=production` set on Railway
- [ ] All `.env` values filled and tested
- [ ] Supabase service key is **only** in backend environment (never frontend)
- [ ] CORS `origin` locked to production frontend URL
- [ ] Rate limiting active on all routes

#### Performance
- [ ] Vite build runs without errors or warnings
- [ ] All images are optimized (WebP format, < 200KB each)
- [ ] `resume.pdf` added to `/public/`
- [ ] Lighthouse score target: Performance > 90, Accessibility > 95

#### Functionality
- [ ] `/health` endpoint returns `{ status: "ok", env: "production" }`
- [ ] Contact form submits successfully end-to-end
- [ ] Page view analytics tracking on each route change
- [ ] All 3 projects display correctly
- [ ] Journey timeline renders on all screen sizes
- [ ] Expertise carousels scroll infinitely without jumping
- [ ] Mobile hamburger menu opens and closes correctly
- [ ] Resume PDF download works

#### Monitoring (Phase 4 Bonus)
- [ ] Set up Vercel Analytics for frontend metrics
- [ ] Set up Railway health check pings
- [ ] Set up Supabase dashboard alerts for database usage

### 4.5 CI/CD Flow

```
GitHub push to main
       │
       ├──► Vercel auto-deploys frontend
       │         └── Runs: tsc -b && vite build
       │
       └──► Railway auto-deploys backend
                 └── Runs: tsc -p tsconfig.json && node dist/server.js
```

---

## PHASE COMPLETION STATUS

| Phase | Status | Blockers |
|-------|--------|----------|
| Phase 1 — Frontend | ✅ Code complete | Need real photos, resume PDF, social URLs |
| Phase 2 — Backend | ✅ Code complete | Need `npm install` + Supabase credentials in `.env` |
| Phase 3 — Database | ✅ Migrations written | Need Supabase project created + migrations run |
| Phase 4 — Deployment | ⏳ Ready to deploy | Complete phases 1–3 first |

---

*Always Learning. Always Building.*
