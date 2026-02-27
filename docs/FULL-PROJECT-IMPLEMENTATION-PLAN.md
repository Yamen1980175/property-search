# Property Search – Full Project Implementation Plan

## ✅ Tasks 1–4 Status: DONE

| # | Task | Status | Location |
|---|------|--------|----------|
| 1 | **Full database structure and schema** | ✅ Done | `docs/database/schema.sql`, `README.md`, `schema-diagram.md` |
| 2 | **Full AI structure** (how it works, operates, recommends) | ✅ Done | `docs/AI-STRUCTURE.md` |
| 3 | **Home page implementation** (as per design) | ✅ Done | `web/` (React 19, Figma-aligned) |
| 4 | **Next step plan and what will be delivered** | ✅ Done | `docs/DELIVERY-PLAN.md` |

---

## Full Project Implementation Plan (All Phases)

This plan implements the **entire** Property Search platform: backend, web, mobile, admin, all verticals, AI, payments, and deployment.

---

### Phase 1A: Foundation (Target: Feb 23, 2026)

| Order | Workstream | Deliverables |
|-------|------------|--------------|
| 1.1 | **Backend scaffold** | NestJS API: modules (auth, users, categories, listings, orders), Docker Compose (PostgreSQL + Redis + Elasticsearch), env config |
| 1.2 | **Database** | Apply `docs/database/schema.sql` to dev DB; add migrations (e.g. TypeORM or raw SQL migrations); seed roles + verticals + sample categories |
| 1.3 | **API gateway** | Central REST entry; CORS, rate limiting, request logging |
| 1.4 | **Web scaffold** | React 19 app (existing `web/`): add env, API client, auth context, routing structure for /login, /property, /travel, etc. |
| 1.5 | **Design system** | Align tokens from Figma (colors, typography, spacing) in CSS/theme; reusable components (Button, Input, Card) in `web/src/components/ui` |
| 1.6 | **Mobile scaffold** | Flutter project: app shell, navigation, theme, API client placeholder |

**Output:** Backend runs in Docker; web and mobile open with navigation; DB has schema + seed data.

---

### Phase 1B: Core UI & Navigation (Target: Mar 9, 2026)

| Order | Workstream | Deliverables |
|-------|------------|--------------|
| 2.1 | **Web – Home & nav** | Homepage polished to Figma; nav links to real routes; mobile menu; locale switcher (EN/AR) |
| 2.2 | **Web – Category browse** | Category browse pages per vertical (Property, Travel, Hotels & Stays, Automotive, Services); listing cards; filters UI (placeholder) |
| 2.3 | **Web – Listing detail** | Detail page template per vertical (property, hospitality, automotive, essentials); gallery, attributes, CTA (inquire / book) |
| 2.4 | **Backend – Categories API** | CRUD for verticals & categories; list categories by vertical; category attributes endpoint |
| 2.5 | **Backend – Listings read** | List endpoints per vertical (real estate, hospitality, automotive, essentials) with pagination, basic filters; ES sync job or dual-write for search index |
| 2.6 | **Elasticsearch** | Index design for listings (title, description, category, location, attributes, price); sync from PostgreSQL; search API (text + filters) |

**Output:** User can browse categories and listings on web; APIs and search backend support it.

---

### Phase 1C: Auth & Onboarding (Target: Mar 16, 2026)

| Order | Workstream | Deliverables |
|-------|------------|--------------|
| 3.1 | **Auth – Backend** | JWT (access + refresh); phone/OTP send & verify; optional email/password; roles (end_user, partner, admin, super_admin) |
| 3.2 | **Auth – Web** | Login/register (phone + OTP); protected routes; auth context; logout |
| 3.3 | **Auth – Mobile** | Same flows in Flutter; secure token storage |
| 3.4 | **Onboarding – Partner** | Partner registration flow (backend + web form); status (pending/approved/rejected); admin approval endpoint |
| 3.5 | **User profile** | Get/update profile (name, avatar, locale); partner profile for listing owners |

**Output:** Users and partners can register and log in; partners can be approved by admin.

---

### Phase 1D: Listings & Partner Flows (Target: Mar 20, 2026)

| Order | Workstream | Deliverables |
|-------|------------|--------------|
| 4.1 | **Partner dashboard (web)** | Partner area: my listings, add/edit listing per vertical; media upload; submit for approval |
| 4.2 | **Backend – Listings write** | Create/update/delete listings per vertical; validation; status workflow (draft → pending → approved) |
| 4.3 | **Media** | Upload to cloud storage (S3/compatible); URLs in DB; resize/optimize for thumbnails |
| 4.4 | **Moderation** | Admin list pending listings/partners; approve/reject with reason; audit log |
| 4.5 | **Location & maps** | Save lat/lng for listings; map on detail page (Google Maps or alternative); location-based search in ES |

**Output:** Partners can create and manage listings; admin can moderate; listings have media and location.

---

### Phase 1E: Orders, Inquiries, Payments (Target: Mar 23, 2026)

| Order | Workstream | Deliverables |
|-------|------------|--------------|
| 5.1 | **Orders – Backend** | Create order (user, vertical, listing_id, partner); status flow; order history API |
| 5.2 | **Orders – Web** | Checkout/booking flow; order confirmation page; “My orders” list |
| 5.3 | **Inquiries/Leads** | Submit inquiry from listing page; store in DB; notify partner (email/in-app); list in partner dashboard |
| 5.4 | **Payments** | Integrate one payment gateway (e.g. Stripe / local); create payment intent; webhook for success/failure; update order payment_status |
| 5.5 | **Notifications** | In-app: create notification on order/inquiry; list in header; mark read; optional push (FCM) and email (transactional) |

**Output:** User can place orders and inquiries; payment is captured; partner and user get notifications.

---

### Phase 1F: Admin & Launch Prep (Target: Mar 25, 2026)

| Order | Workstream | Deliverables |
|-------|------------|--------------|
| 6.1 | **Admin panel (web)** | Separate app or route: login; dashboard (counts: users, partners, orders, listings); RBAC |
| 6.2 | **Admin – Management** | User list (view/block); partner list (approve/reject); category/vertical CRUD; listing moderation; order list |
| 6.3 | **Admin – Logs** | Audit log view; activity log (who did what) |
| 6.4 | **i18n** | Arabic + English: copy in `i18n_translations` or JSON; language switcher; RTL layout for AR |
| 6.5 | **CI/CD** | GitLab: build & test; deploy to Dev, Staging, Production (containers or PaaS) |
| 6.6 | **UAT & hardening** | Bug fixes; Lighthouse &lt;2s, score 90+; security review (API, auth, permissions) |

**Output:** Admin can manage platform; i18n and CI/CD in place; production deployment ready.

---

### Phase 2A: AI Search & Recommendations (Parallel / Post–Mar 25)

| Order | Workstream | Deliverables |
|-------|------------|--------------|
| 7.1 | **NLU** | Parse natural language query → intent, vertical, filters (price, location, type); LLM or rule-based slot filling |
| 7.2 | **LangGraph agent** | Orchestrate: classify → enrich → route to ES/recommendation → rank → return top-K; log to `search_logs` |
| 7.3 | **Search API** | Single “smart search” endpoint consumed by web/mobile; optional voice (Web Speech / Whisper) → same pipeline |
| 7.4 | **Recommendation engine** | Similar listings; “because you viewed”; optional collaborative filtering; write to `ai_recommendations` |
| 7.5 | **Accuracy tuning** | Use `search_logs` + click/conversion; tune ranker and NLU; aim for 90% matching accuracy |

**Output:** AI-driven search and recommendations live; accuracy benchmark tracked.

---

### Phase 2B: Intelligence & Automation (Post–Phase 2A)

| Order | Workstream | Deliverables |
|-------|------------|--------------|
| 8.1 | **Guide Me / Conversational** | Multi-turn flow (e.g. “Guide Me”); collect preferences → run same search/rank pipeline; optional chatbot/WhatsApp AI |
| 8.2 | **Agent matching** | For essentials/booking: match order to partner by location, availability, rating; suggest or auto-assign |
| 8.3 | **Analytics & reporting** | User behavior events; dashboards (searches, conversions, partner performance); export (CSV/Excel) |
| 8.4 | **Workflow automation** | Auto-reminders, status emails; optional auto-assign rules for orders |

**Output:** Conversational AI, smarter matching, and analytics in place.

---

### Phase 2C: Extensions (Future)

| Order | Workstream | Deliverables |
|-------|------------|--------------|
| 9.1 | **Crypto payments** | Integrate crypto payment provider; show “Pay with crypto” where required |
| 9.2 | **Blockchain / NFT** | Solidity smart contracts; NFT property verification (as per contract); link to listings |
| 9.3 | **Mobile app polish** | Feature parity with web for browse, search, orders, profile; push notifications; app store release |
| 9.4 | **Future services** | Mortgages, insurance, financing (APIs + UI as needed) |

---

## Implementation Order Summary (Checklist)

```
Phase 1A – Foundation
[ ] 1.1 Backend scaffold (NestJS, Docker)
[ ] 1.2 Database apply + migrations + seed
[ ] 1.3 API gateway
[ ] 1.4 Web scaffold (env, API client, auth context, routes)
[ ] 1.5 Design system (tokens, UI components)
[ ] 1.6 Mobile scaffold (Flutter)

Phase 1B – Core UI & Nav
[ ] 2.1 Web Home + nav + locale
[ ] 2.2 Web category browse pages
[ ] 2.3 Web listing detail pages
[ ] 2.4 Backend categories API
[ ] 2.5 Backend listings read APIs
[ ] 2.6 Elasticsearch index + search API

Phase 1C – Auth & Onboarding
[ ] 3.1 Auth backend (JWT, OTP)
[ ] 3.2 Auth web
[ ] 3.3 Auth mobile
[ ] 3.4 Partner onboarding
[ ] 3.5 User/partner profile

Phase 1D – Listings & Partner
[ ] 4.1 Partner dashboard (listings CRUD)
[ ] 4.2 Backend listings write
[ ] 4.3 Media upload
[ ] 4.4 Moderation (admin)
[ ] 4.5 Location & maps

Phase 1E – Orders & Payments
[ ] 5.1 Orders backend
[ ] 5.2 Orders web (checkout, my orders)
[ ] 5.3 Inquiries/leads
[ ] 5.4 Payment gateway
[ ] 5.5 Notifications (in-app, push, email)

Phase 1F – Admin & Launch
[ ] 6.1 Admin panel
[ ] 6.2 Admin management (users, partners, categories, orders)
[ ] 6.3 Admin logs
[ ] 6.4 i18n (AR + EN, RTL)
[ ] 6.5 CI/CD (GitLab)
[ ] 6.6 UAT & performance

Phase 2A – AI
[ ] 7.1 NLU
[ ] 7.2 LangGraph agent
[ ] 7.3 Search API (smart + voice)
[ ] 7.4 Recommendation engine
[ ] 7.5 Accuracy tuning (90%)

Phase 2B – Intelligence
[ ] 8.1 Guide Me / conversational
[ ] 8.2 Agent matching
[ ] 8.3 Analytics & reporting
[ ] 8.4 Workflow automation

Phase 2C – Extensions
[ ] 9.1 Crypto payments
[ ] 9.2 Blockchain / NFT
[ ] 9.3 Mobile polish + store
[ ] 9.4 Future services (mortgages, etc.)
```

---

## Suggested Repo Structure (After Full Implementation)

```
project/
├── docs/                    # Already present
├── web/                     # React 19 – user & partner frontend
├── admin/                   # React 19 – admin panel (or under web/src/admin)
├── mobile/                  # Flutter – iOS & Android
├── api/                     # NestJS backend
│   ├── src/
│   │   ├── auth/
│   │   ├── users/
│   │   ├── categories/
│   │   ├── real-estate/
│   │   ├── hospitality/
│   │   ├── automotive/
│   │   ├── essentials/
│   │   ├── orders/
│   │   ├── notifications/
│   │   ├── search/          # ES + AI
│   │   └── ...
│   └── ...
├── ai/                      # LangGraph + NLU (or inside api/src)
├── docker-compose.yml       # PostgreSQL, Redis, Elasticsearch
└── .gitlab-ci.yml           # CI/CD
```

---

## Summary

- **Tasks 1–4:** All done (DB schema, AI structure doc, homepage, delivery plan).
- **Full project plan:** Above phases (1A → 1F for launch, then 2A → 2C for AI and extensions) with ordered workstreams and a checklist you can track in your tool (Jira, Notion, or this doc).

If you tell me your next priority (e.g. “start Phase 1A backend” or “Flutter scaffold”), I can generate the exact steps and code for that part.
