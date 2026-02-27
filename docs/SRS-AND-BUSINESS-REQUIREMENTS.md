# Property Search – SRS & Business Requirements

**Version:** 1.0  
**Last updated:** 2026-02-20  
**Status:** Living document – requirements may be updated over time.

---

## 1. Purpose of This Document

This document is the **single source of truth** for:

- **Software Requirements Specification (SRS)** – functional and non-functional requirements.
- **Business requirements** – vision, scope, and success criteria.

**The project build (web, mobile, backend, admin) MUST be based on this document and the linked Figma design.** When requirements or design change, this file and the Figma links should be updated first; implementation follows from here.

> **Note:** Requirements may be updated over time. When they are, update this file and the "Last updated" date, then align code and design with the new version.

---

## 2. Design Reference (Figma)

**Design system and UI source of truth:**

| Page / Component | Figma link | Notes |
|------------------|------------|--------|
| **P.S. Design System (current)** | [Figma – P.S. Design System](https://www.figma.com/design/aVyEgYmO6EO6lUdRQOppqe/P.S.-Design-System?node-id=40006779-640232&t=XTteHo2zu3A8n25D-0) | Use this link for the latest design. Node includes Page titles and design system. |
| **Main / Landing page** | Same file – refer to frames for Landing, Home, etc. | Layout, navigation, hero, categories, search, sections. |
| **Dashboard (admin/partner)** | [Figma – Dashboard](https://www.figma.com/design/aVyEgYmO6EO6lUdRQOppqe/P.S.-Design-System?node-id=40000575-58413) | Admin and partner dashboard screens. |

**Exact design reference (landing/home):** The following sections must match the provided design exactly:

1. **Header:** PropertySearch.com logo (P + roperty + Search.com), nav (Services, Media, About Us, Contact Us), Dubai + ENG dropdowns, Log In.
2. **Hero:** Headline “PROPERTY WAS JUST THE BEGINNING. SEARCH EVERYTHING THAT COMES NEXT.” (PROPERTY/SEARCH in purple), tagline, 6 category tabs, orange-outline search bar with purple search button, suggestion pills (e.g. Villa near private school, Beachfront Villa in Dubai), right-side image strips; gradient CTA “P.S. WE TAKE CARE OF THE DETAILS. YOUR TIME STAYS YOURS.”, “Explore All Services”, radial service labels (Relocation, Residency, Schooling, Staffing).
3. **Automotive:** “P.S. YOUR CAR IS WAITING.” (CAR in orange), 4 cards (Car Services, Buy Cars, Sell Cars, Rent Cars).
4. **Digital Assets:** Purple–orange gradient, “PROPERTY PURCHASES, SETTLED WITH DIGITAL ASSETS”, BTC→USD conversion UI, “Structure Your Purchase”, disclaimer.
5. **Arrive / Stay / Experience:** “ARRIVE. STAY. EXPERIENCE.” (orange dot), horizontal service cards; divider; “REAL DECISIONS FEEL LIGHTER…” quote block and Ian Hollingdale profile.
6. **What Clients Say:** Gradient, 4 testimonial cards with quotes and avatars.
7. **App + FAQ:** “YOUR LIFE, INTELLIGENTLY ORGANIZED”, Get The App, QR + phones; “QUESTIONS, ANSWERED.”, agent image, 6 FAQ accordion items; “Speak to a P.S. Agent”.
8. **Get In Touch:** Form (Name, Email, Phone, Best time, What do you need 0/250), contact card (phone, email, address, hours).
9. **Footer:** Newsletter, Categories / Company / Support columns, Get The App, Terms, Privacy, Legal, © 2026 Property Search, social icons.

**Design tokens:**

- **Gradient:** Purple (#2d0f28 / #4a1942) to orange (#ff9933). Accent: orange `#ff9933`.
- **Primary text:** `#131314` (black), `#2C1438` (dark purple).
- **Backgrounds:** `#FFFFFF`, `#F2F2F2`. Borders: `#E6E6E6`. Muted: `#7A7B80`.
- **Typography:** Inter (body), TT Firs Neue / Inter (headings).

**Assets (exact icons and images):**

- **Hero visual:** `web/public/images/hero-visual.svg` – full-width hero illustration (1440×752) with three vertical strips; used on the homepage hero.
- **Icons:** All nav, category, search, and footer social icons are SVG components in `web/src/components/icons/` (NavIcons, CategoryIcons, SocialIcons). Replace or add images in `web/public/images/` as needed (e.g. `hero-strip-1.jpg`, `hero-strip-2.jpg` for custom strip imagery).

---

## 3. Business Requirements

### 3.1 Vision & Positioning

- **Vision:** Dubai’s most trusted everyday marketplace app – property, travel, mobility, and lifestyle in one ecosystem.
- **Positioning:** Partner-first, technology-led marketplace; quality and relevance over volume.
- **Tagline:** One app. One ecosystem. Built for how Dubai lives.

### 3.2 Business Divisions (Verticals)

| Division | Description | Examples |
|----------|-------------|----------|
| **Real Estate** | Primary (developer) and later secondary market | Listings, inquiries, comparisons |
| **Hospitality** | Hotels, holiday homes, flights, restaurants, spas, car rentals | Bookings, availability |
| **Automotive** | New cars, used cars, rentals | Listings, dealer profiles |
| **Essentials** | Lifestyle services (visa, maid, maintenance, etc.) | Service booking, partner assignment |

### 3.3 Key Differentiators

- AI-driven search and filtering (top relevant results, not hundreds).
- Experienced CX team (human support).
- Flexible payments (traditional + crypto).
- Offers and quality focus; sustainable margins.
- Physical office (Business Bay, Dubai).

### 3.4 Users & Roles

- **End users (customers):** Browse, search, save, inquire, book, pay.
- **Partners/agents:** Onboard, manage listings, handle orders/inquiries.
- **Admins:** Manage users, partners, categories, content, orders, moderation.
- **Super admin:** Full access and configuration.

### 3.5 Success Criteria

- Performance: page load &lt; 2s, Lighthouse 90+.
- AI search: target 90% matching accuracy.
- Multi-language: Arabic and English (RTL for AR).
- Availability: Web, iOS, Android.

---

## 4. Software Requirements (SRS)

### 4.1 Functional Requirements

| ID | Requirement | Priority |
|----|-------------|----------|
| FR-1 | Multi-platform: Web app, iOS app, Android app | Must |
| FR-2 | Centralized data and APIs for all verticals | Must |
| FR-3 | Multi-language support (minimum Arabic & English, RTL for AR) | Must |
| FR-4 | User registration and authentication (including phone/OTP) | Must |
| FR-5 | Dynamic main and sub-category system; add categories without core code change | Must |
| FR-6 | Category-specific attributes; advanced search and filtering | Must |
| FR-7 | Partner onboarding and approval workflow | Must |
| FR-8 | Listings per vertical (create, edit, moderate, publish) | Must |
| FR-9 | Order creation and assignment; status lifecycle | Must |
| FR-10 | Intelligent routing (location, availability, category) | Must |
| FR-11 | Geo-location, map integration, distance, location-based search | Must |
| FR-12 | Admin panel: users, agents, categories, services, orders, RBAC, logs | Must |
| FR-13 | Notifications: in-app, push, email; real-time where applicable | Must |
| FR-14 | AI-driven search and recommendations (Phase 2; 50% in parallel with Phase 1) | Must |
| FR-15 | Voice input for search (Phase 2) | Should |
| FR-16 | Analytics and reporting: behavior, agent performance, usage, export | Should |
| FR-17 | Crypto payment option (future) | Could |
| FR-18 | Conversational AI / chatbot / WhatsApp AI (Phase 2) | Could |

### 4.2 Non-Functional Requirements

| ID | Requirement | Target |
|----|-------------|--------|
| NFR-1 | Page load time | &lt; 2 seconds |
| NFR-2 | Lighthouse performance score | ≥ 90 |
| NFR-3 | Scalable architecture (horizontal scaling, load balancing) | Cloud-ready |
| NFR-4 | Security: encryption, API security, RBAC, audit logs | Industry standard |
| NFR-5 | Testing: functional, performance, security, UAT | Before release |
| NFR-6 | Centralized error logging and monitoring | In place |

### 4.3 UI/UX Requirements (Design-Led)

- **Source:** P.S. Design System in Figma (link in §2). All UI MUST align with the current Figma (layout, components, tokens).
- **Page titles:** Use the design system “Page titles” component: dark bar, centered white text, as specified in Figma.
- **Responsive:** Desktop and mobile layouts per Figma; navigation and content adapt.
- **Accessibility:** Semantic HTML, ARIA where needed, keyboard and screen-reader friendly.

---

## 5. Technical Constraints & Stack

- **Web:** React 19.
- **Mobile:** Flutter (iOS/Android).
- **Backend:** NestJS; PostgreSQL (relational); Elasticsearch (search/filter).
- **AI:** LangGraph, NLU, voice (Web Speech API / Whisper).
- **Deployment:** CI/CD via GitLab; Dev, Staging, Production.
- **Blockchain (future):** Solidity, NFT property verification as required.

---

## 6. Requirement Changes Over Time

- When business or design changes:
  1. Update this document (and “Last updated”).
  2. Update or add Figma links if the design file/version changes.
  3. Plan and implement code/DB/API changes to match.
  4. Update other docs (e.g. DELIVERY-PLAN.md, FULL-PROJECT-IMPLEMENTATION-PLAN.md) if scope or timeline changes.

---

## 7. Related Documents

| Document | Purpose |
|---------|---------|
| `docs/database/schema.sql` | Database schema (source of truth for DB) |
| `docs/AI-STRUCTURE.md` | AI pipeline and recommendations |
| `docs/DELIVERY-PLAN.md` | Phase 1/2 timeline and handover |
| `docs/FULL-PROJECT-IMPLEMENTATION-PLAN.md` | Implementation checklist and order |

---

*This document is the SRS and business requirements baseline for the Property Search project. Build the project from this document and the linked Figma design.*
