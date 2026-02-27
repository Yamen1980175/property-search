# Property Search – Project Root

Multi-vertical marketplace platform (Real Estate, Hospitality, Automotive, Essentials) for Dubai. One app, one ecosystem.

## Repository Structure

| Path | Description |
|------|-------------|
| **docs/** | Architecture and planning |
| **docs/SRS-AND-BUSINESS-REQUIREMENTS.md** | SRS & business requirements – **source of truth for build**; may be updated over time |
| **docs/database/** | Full PostgreSQL schema (`schema.sql`), README, ER overview |
| **docs/AI-STRUCTURE.md** | AI pipeline: NLU, LangGraph, search, recommendations, 90% accuracy |
| **docs/DELIVERY-PLAN.md** | Phase 1/2 timeline, milestones, next steps, handover |
| **web/** | React 19 web app – homepage aligned with P.S. Design System (Figma) |

## Quick Start – Web App

```bash
cd web
npm install
npm run dev
```

Open [http://localhost:3000](http://localhost:3000). Build: `npm run build`.

## Design & Requirements

- **SRS & business requirements:** `docs/SRS-AND-BUSINESS-REQUIREMENTS.md` (source of truth; requirements may be updated over time).
- **Design (current):** [Figma – P.S. Design System](https://www.figma.com/design/aVyEgYmO6EO6lUdRQOppqe/P.S.-Design-System?node-id=40006779-640232&t=XTteHo2zu3A8n25D-0)
- **Dashboard:** [Figma – Dashboard](https://www.figma.com/design/aVyEgYmO6EO6lUdRQOppqe/P.S.-Design-System?node-id=40000575-58413)

## Tech Stack (Target)

- **Frontend**: React 19 (web), Flutter (mobile)
- **Backend**: NestJS, PostgreSQL, Elasticsearch
- **AI**: LangGraph, NLU, voice (Web Speech API / Whisper)
- **Deploy**: GitLab CI/CD → Dev, Staging, Production

## Deliverables in This Package

1. **Full database structure and schema** – `docs/database/schema.sql` (+ README, diagram)
2. **Full AI structure** – `docs/AI-STRUCTURE.md`
3. **Home page implementation** – `web/` (React 19, Figma-aligned)
4. **Next-step and delivery plan** – `docs/DELIVERY-PLAN.md`
