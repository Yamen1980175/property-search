# Property Search: Development & Implementation Plan

## 1. Project Overview & Phase Definition

The project is divided into two primary phases. The objective is to deliver a **production-ready web and mobile platform** for the Property Search multi-vertical marketplace.

| Phase | Scope |
|-------|--------|
| **Phase 1** (Core Platform Foundation) | Platform architecture, onboarding, listings, booking flows, payment integration, deployment readiness for **web**, **iOS**, and **Android**. |
| **Phase 2** (Intelligence & Automation Layer) | AI-driven recommendations, lead matching, conversational interfaces (e.g. “Guide Me”, chatbot/WhatsApp AI), and advanced analytics. **50% of Phase 2** is developed in parallel with Phase 1 for intelligence at launch. |

---

## 2. Phase 1 Delivery Timeline (Target: March 25, 2026)

Accelerated sprint schedule:

| Milestone | Deliverables | Deadline |
|-----------|---------------|----------|
| **M1: Foundation** | Project scaffolding (React 19, NestJS, Docker), **DB schema design (PostgreSQL)**, core UI kit | **Feb 23** |
| **M2: Core UI & Nav** | **Homepage (Mobile/Desktop)**, navigation systems, core category browse pages | **Mar 9** |
| **M3: Core Logic** | Full onboarding flow (Phone/OTP), Category CRUD APIs, payment gateway integration | **Mar 23** |
| **Phase 1 Finalization** | Final UAT, bug fixes, deployment to production environment | **Mar 25** |

---

## 3. Parallel Phase 2 Integration (50% Scope)

Delivered alongside Phase 1:

- **AI Search Pipeline**: LangGraph agent architecture and NLU (natural language understanding).
- **Voice Integration**: Voice-to-text search (Web Speech API / Whisper).
- **Intelligent Search Results**: AI-driven search variants (e.g. “Cafu” / “Car Wash” style logic, “villa with sea view”).
- **AI Accuracy Benchmark**: Initial tuning toward **90% matching accuracy**.

---

## 4. Technical Stack & Infrastructure

| Layer | Technology |
|-------|------------|
| **Frontend** | React 19 (web/CRM) |
| **Mobile** | Flutter (iOS/Android) |
| **Backend** | NestJS, PostgreSQL (relational), Elasticsearch (search/filtering) |
| **AI/Blockchain** | LangGraph (AI engine), Solidity (smart contracts / NFT property verification) |
| **Deployment** | CI/CD via GitLab → Development, Staging, Production |

---

## 5. What Has Been Delivered (This Package)

| # | Deliverable | Location / Description |
|---|-------------|-------------------------|
| 1 | **Full database structure and schema** | `docs/database/schema.sql`, `docs/database/README.md`, `docs/database/schema-diagram.md` – PostgreSQL DDL for users, roles, verticals, categories, partners, all listing types (Real Estate, Hospitality, Automotive, Essentials), orders, inquiries, notifications, search_logs, ai_recommendations, RBAC, i18n. |
| 2 | **Full AI structure** | `docs/AI-STRUCTURE.md` – How the AI works, operates, and recommends: NLU, LangGraph agent pipeline, search engine (ES), recommendation engine, ranker, voice integration, 90% accuracy approach, Phase 2 extensions. |
| 3 | **Home page implementation** | `web/` – React 19 app aligned with P.S. Design System (Figma): Navigation, Hero, category cards (Property, Travel, Hotels & Stays, Automotive, Services, Guide Me), AI search bar with suggestion chips, and scaffold for How it works, FAQ, Testimonials, Contact, Footer. |
| 4 | **Next-step and delivery plan** | This document – Phase 1/2 timeline, milestones, stack, success metrics, handover and warranty. |

---

## 6. Next Steps (Immediate)

1. **M1 (by Feb 23)**  
   - Finalize project scaffolding: ensure NestJS API, Docker Compose (PostgreSQL + Elasticsearch), and React 19 app run locally.  
   - Apply `docs/database/schema.sql` to dev database; optionally add first migration.  
   - Align design tokens (colors, typography) from Figma with `web` CSS/theme.

2. **M2 (by Mar 9)**  
   - Complete homepage to match Figma (all sections); connect navigation to placeholder routes.  
   - Implement category browse pages and basic listing cards.  
   - Integrate API gateway (or mock) for categories and featured listings.

3. **M3 (by Mar 23)**  
   - Implement onboarding (phone/OTP), Category CRUD APIs, and payment gateway.  
   - In parallel: implement AI search pipeline (NLU + LangGraph + ES) and voice input; log to `search_logs`.

4. **Mar 25**  
   - UAT, bug fixes, production deployment; handover per contract.

---

## 7. Key Success Metrics & Penalties

- **Performance**: Page load &lt; 2s, Lighthouse score 90+.
- **AI**: Acceptance subject to meeting performance benchmarks for search accuracy (e.g. 90%).
- **Delay penalty**: 1% per day for delays, capped at 10% of total dues (as per contract).

---

## 8. Handover & Warranty

- **Handover**: Full source code, credentials, and data exports within **48 hours** of project completion or notice.
- **Post-delivery**: **6-month warranty** for bug fixes; **24/7 support** with **30-minute** response time.

---

## 9. Design References & Requirements

- **SRS & business requirements (source of truth):** `docs/SRS-AND-BUSINESS-REQUIREMENTS.md` – project build depends on this and Figma; requirements may be updated over time.
- **Current design (P.S. Design System):** [Figma – P.S. Design System (updated)](https://www.figma.com/design/aVyEgYmO6EO6lUdRQOppqe/P.S.-Design-System?node-id=40006779-640232&t=XTteHo2zu3A8n25D-0)
- **Dashboard design:** [Figma – Dashboard](https://www.figma.com/design/aVyEgYmO6EO6lUdRQOppqe/P.S.-Design-System?node-id=40000575-58413)
