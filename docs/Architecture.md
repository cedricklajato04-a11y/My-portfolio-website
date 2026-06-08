🏗️ SYSTEM ARCHITECTURE

cennsei-portfolio/
│
├── frontend/
├── backend/
├── database/
├── docs/
└── docker/



🎨 FRONTEND (React + TypeScript + Vite) 

frontend/
│
├── public/
│   ├── favicon.ico
│   ├── manifest.json
│   ├── robots.txt
│   └── resume.pdf
│
├── src/
│
│   ├── app/
│   │   ├── router/
│   │   ├── providers/
│   │   ├── layouts/
│   │   └── App.tsx
│   │
│   ├── features/
│   │
│   │   ├── navbar/
│   │   │   ├── components/
│   │   │   ├── hooks/
│   │   │   ├── types/
│   │   │   └── index.ts
│   │   │
│   │   ├── hero/
│   │   │   ├── components/
│   │   │   ├── assets/
│   │   │   └── index.ts
│   │   │
│   │   ├── about/
│   │   │   ├── components/
│   │   │   └── index.ts
│   │   │
│   │   ├── expertise/
│   │   │   ├── components/
│   │   │   │   ├── SkillCarousel.tsx
│   │   │   │   ├── LogoCard.tsx
│   │   │   │   └── CategorySection.tsx
│   │   │   ├── data/
│   │   │   └── index.ts
│   │   │
│   │   ├── projects/
│   │   │   ├── components/
│   │   │   ├── api/
│   │   │   ├── hooks/
│   │   │   ├── types/
│   │   │   └── index.ts
│   │   │
│   │   ├── journey/
│   │   │   ├── components/
│   │   │   └── index.ts
│   │   │
│   │   ├── contact/
│   │   │   ├── api/
│   │   │   ├── components/
│   │   │   ├── validation/
│   │   │   └── index.ts
│   │   │
│   │   └── footer/
│   │       ├── components/
│   │       └── index.ts
│   │
│   ├── shared/
│   │
│   │   ├── components/
│   │   │   ├── Button/
│   │   │   ├── Card/
│   │   │   ├── GlassCard/
│   │   │   ├── Badge/
│   │   │   ├── Modal/
│   │   │   └── Container/
│   │   │
│   │   ├── animations/
│   │   │   ├── FadeUp.tsx
│   │   │   ├── Reveal.tsx
│   │   │   └── Stagger.tsx
│   │   │
│   │   ├── hooks/
│   │   │   ├── useScrollSpy.ts
│   │   │   ├── useMediaQuery.ts
│   │   │   └── useDebounce.ts
│   │   │
│   │   ├── utils/
│   │   ├── types/
│   │   └── constants/
│   │
│   ├── services/
│   │   ├── api-client.ts
│   │   ├── supabase.ts
│   │   └── analytics.ts
│   │
│   ├── styles/
│   │   ├── globals.css
│   │   ├── typography.css
│   │   └── variables.css
│   │
│   ├── assets/
│   │   ├── images/
│   │   ├── icons/
│   │   └── logos/
│   │
│   └── main.tsx
│
├── package.json
├── vite.config.ts
├── tsconfig.json
└── tailwind.config.ts


⚙️ BACKEND (Node.js + TypeScript) 

backend/
│
├── src/
│
│   ├── modules/
│   │
│   │   ├── projects/
│   │   │   ├── controller.ts
│   │   │   ├── service.ts
│   │   │   ├── repository.ts
│   │   │   ├── routes.ts
│   │   │   └── validator.ts
│   │   │
│   │   ├── contact/
│   │   │   ├── controller.ts
│   │   │   ├── service.ts
│   │   │   ├── repository.ts
│   │   │   ├── routes.ts
│   │   │   └── validator.ts
│   │   │
│   │   ├── timeline/
│   │   │   ├── controller.ts
│   │   │   ├── service.ts
│   │   │   ├── repository.ts
│   │   │   └── routes.ts
│   │   │
│   │   └── analytics/
│   │       ├── controller.ts
│   │       ├── service.ts
│   │       ├── repository.ts
│   │       └── routes.ts
│   │
│   ├── shared/
│   │   ├── middleware/
│   │   ├── errors/
│   │   ├── logger/
│   │   ├── validators/
│   │   └── utils/
│   │
│   ├── config/
│   │   ├── env.ts
│   │   ├── database.ts
│   │   └── supabase.ts
│   │
│   ├── app.ts
│   └── server.ts
│
├── package.json
├── tsconfig.json
└── .env









🗄️ DATABASE STRUCTURE (SUPABASE) 
database/
│
├── migrations/
│   ├── 001_projects.sql
│   ├── 002_technologies.sql
│   ├── 003_contact_messages.sql
│   ├── 004_timeline.sql
│   ├── 005_resume.sql
│   └── 006_analytics.sql
│
├── seed/
│   ├── projects.sql
│   ├── technologies.sql
│   └── timeline.sql
│
└── schema/
    └── schema.sql



📦 ASSET ORGANIZATION 
assets/
│
├── profile/
│   ├── avatar.webp
│   └── profile-banner.webp
│
├── projects/
│   ├── payroll/
│   ├── tuition/
│   └── task-manager/
│
├── logos/
│   ├── java.svg
│   ├── python.svg
│   ├── mysql.svg
│   ├── supabase.svg
│   ├── flutter.svg
│   └── github.svg
│
└── resume/
    └── cennsei-resume.pdf






🗄️ DATABASE ARCHITECTURE (SUPABASE) 
projects


Column
Type
id
uuid
title
text
slug
text
description
text
image_url
text
github_url
text
live_url
text
featured
boolean
created_at
timestamp







Technologies 

Column
Type
id
uuid
name
text
logo_url
text
category
text



Examples:
Programming
Backend
Tools
Soft Skills



Project_technologies


Column
Type
project_id
uuid
technology_id
uuid

 






contact_messages 


Column
Type
id
uuid
name
text
email
text
message
text
created_at
timestamp





journey 


Column
Type
id
uuid
year
integer
title
text
description
text




resume 
Column
Type
id
uuid
file_url
text
updated_at
timestamp

visitor_analytics 


Column
Type
id
uuid
page
text
country
text
visited_at
timestamp






🔄 API FLOW 

Load Portfolio 

User
 ↓
React
 ↓
GET /api/projects
 ↓
Node.js
 ↓
Supabase
 ↓
Return Projects





Contact Form 


User
 ↓
React Form
 ↓
POST /api/contact
 ↓
Backend Validation
 ↓
Store in Database
 ↓
Send Email Notification
 ↓
Success Response



Resume Download

User
 ↓
React
 ↓
GET /api/resume
 ↓
Supabase Storage
 ↓
File Download

🔐 AUTHENTICATION (OPTIONAL ADMIN PANEL)
If you later create an admin dashboard:


Admin
 ↓
Supabase Auth
 ↓
JWT
 ↓
Protected Backend Routes


Admin capabilities:
Add projects
Edit projects
Upload resume
Manage timeline
Read contact messages



