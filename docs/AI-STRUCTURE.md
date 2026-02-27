# Property Search – AI Structure: How It Works, Operates, and Recommends

## 1. Overview

The AI layer delivers **intelligent search** and **recommendations** so users get a small set of highly relevant results (e.g. “top 10” instead of hundreds). It is designed to meet the **90% matching accuracy** benchmark and to support **Phase 2** features: smart recommendations, agent matching, behavior analysis, conversational AI, and workflow automation.

---

## 2. Architecture (LangGraph-Based)

### 2.1 High-Level Pipeline

```
User Input (text/voice)
        │
        ▼
┌───────────────────┐
│  NLU / Intent      │  ← Parse query, detect vertical, entities, filters
│  (Natural Language │     e.g. "villa with sea view" → Real Estate, type=villa, view=sea
│   Understanding)   │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  LangGraph Agent   │  ← State machine: classify → enrich → route → retrieve → rank
│  (Orchestration)   │
└─────────┬─────────┘
          │
          ├──────────────────────────────────────────┐
          ▼                                          ▼
┌───────────────────┐                    ┌───────────────────┐
│  Search Engine    │                    │  Recommendation   │
│  (Elasticsearch   │                    │  Engine           │
│   + filters)      │                    │  (user history,    │
└─────────┬─────────┘                    │   similarity)      │
          │                              └─────────┬─────────┘
          │                                        │
          └────────────────┬───────────────────────┘
                           ▼
                ┌───────────────────┐
                │  Ranker / Scorer  │  ← Relevance + business rules + diversity
                └─────────┬─────────┘
                          ▼
                ┌───────────────────┐
                │  Top-K Results    │  ← e.g. top 10, with explanations
                │  + Explanation    │
                └───────────────────┘
```

### 2.2 Components

| Component | Role | Tech / Approach |
|-----------|------|-------------------|
| **NLU** | Parse free text and voice-to-text output; extract intent, vertical, entities, filters | LLM (e.g. small model or API) + slot filling; optional entity NER |
| **LangGraph Agent** | Orchestrate steps: classify → enrich query → route to correct vertical/search → call recommendation when needed | LangGraph state graph (nodes + edges) |
| **Search Engine** | Full-text + filters (price, location, category, attributes) | Elasticsearch / OpenSearch; index per vertical or unified |
| **Recommendation Engine** | “Users like you” / “Similar listings” / “Because you viewed X” | Collaborative filtering, content similarity, or embedding-based |
| **Ranker** | Combine ES relevance, recommendation score, and business rules (e.g. featured, partner tier) | Scoring function (e.g. weighted sum) or learning-to-rank (Phase 2) |
| **Logging** | Store query, filters, result set, latency, feedback | `search_logs`, `ai_recommendations` tables; used for accuracy tuning |

---

## 3. How It Operates (Step by Step)

### 3.1 User Query Handling

1. **Input**
   - Text: from search bar (e.g. “I am looking for a villa with the view on sea”).
   - Voice: Web Speech API or Whisper → text → same pipeline.

2. **NLU**
   - **Intent**: “search_listing” vs “ask_question” vs “recommend” (e.g. “Guide Me”).
   - **Vertical**: Real Estate | Hospitality | Automotive | Essentials (and “any”).
   - **Entities & filters**: property type (villa), attribute (view=sea), location, price range, etc.
   - Output: structured **search payload** (vertical, category hints, filters, sort).

3. **LangGraph Agent**
   - **Classify node**: Confirm intent and vertical.
   - **Enrich node**: Add synonyms, expand location (e.g. “Dubai” → areas), map to `category_id` and `category_attributes`.
   - **Route node**: Decide branch: **search** (Elasticsearch) and/or **recommend** (e.g. for “Guide Me” or empty query).
   - **Retrieve node**: Call ES with filters + text query; optionally call recommendation service for hybrid.
   - **Rank node**: Apply ranker; cap to top K (e.g. 10).
   - **Response node**: Format results + short explanation (e.g. “Matches: villa, sea view”).

4. **Search Engine**
   - Index: listing tables synced to ES (by vertical): title, description, location, attributes, price, status.
   - Query: bool query with `must` (text match), `filter` (category, price range, location, attributes).
   - Geo: distance sort or geo bounding when “near me” or location filter.

5. **Recommendation Engine (Phase 2)**
   - **Collaborative**: “Users who viewed this also viewed.”
   - **Content**: same vertical/category, similar attributes (bedrooms, price band).
   - **Embedding**: vector of listing (title + description + attributes); nearest neighbours.
   - **Context**: recent views, favorites, past orders → boost or filter.

6. **Ranker**
   - Inputs: ES score, recommendation score, featured flag, partner tier, freshness.
   - Output: ordered list; optionally diversity (e.g. avoid too many from one partner).

7. **Response to Client**
   - List of listing IDs + minimal payload (title, image, price, location).
   - Optional: “Why these results?” (e.g. “Sea view, villa, Dubai”).

### 3.2 “Guide Me” / Conversational Flow (Phase 2)

- Same NLU + LangGraph, with a **conversation state** (multi-turn).
- Nodes: collect preferences (budget, area, bedrooms) → then run same search/rank pipeline.
- Chatbot / WhatsApp AI: same backend; interface is chat instead of single search bar.

---

## 4. How It Recommends Results

### 4.1 Relevance Sources

1. **Text match**: ES full-text on title, description, and searchable attributes.
2. **Filters**: category, price range, location, category-specific attributes (e.g. bedrooms, view).
3. **Geo**: distance from user or from selected location (e.g. “near private school”).
4. **Recommendation signals** (Phase 2):
   - Similar listings (same category/attributes).
   - User history (views, favorites, past orders).
   - Popularity (view count, conversion rate).
5. **Business rules**: featured listings, approved partners, boost new listings.

### 4.2 Recommendation Logic (Phase 2)

- **Smart recommendation engine**: Combine collaborative + content + embedding-based; output scores per listing.
- **Intelligent agent matching**: For essentials/booking, match order to partner by location, availability, rating.
- **User behavior analysis**: Track clicks, dwell time, conversions; feed into ranker and into “because you viewed” logic.
- **Conversational AI**: Multi-turn “Guide Me” and chatbot use the same NLU + LangGraph + search/rank pipeline.

### 4.3 Delivering “Top 10” Instead of 100

- Retrieve more candidates from ES (e.g. 50–100).
- Run ranker (relevance + recommendations + business rules).
- Return top 10 (or configurable K); optionally explain top 3 in one line.

---

## 5. Data Flow and Storage

- **Input**: `query_text`, `user_id` (optional), `session_id`, `locale`, `location` (optional).
- **Stored**:
  - **search_logs**: query_text, query_type, vertical, filters, result_count, result_ids, latency_ms, user_id, session_id.
  - **ai_recommendations**: user_id, vertical, entity_type, entity_ids, reason, score (for recommendations).
- **Feedback loop**: Clicks and conversions (from app) can be logged and used to tune ranking and NLU (e.g. A/B tests for 90% accuracy).

---

## 6. Voice Integration

- **Web / Mobile**: Web Speech API (or device speech-to-text) → text → same NLU + LangGraph + search pipeline.
- **Server-side**: Whisper (or similar) for uploaded audio → text → same pipeline.
- No separate “voice path”; only the input is voice-derived text.

---

## 7. AI Accuracy Benchmark (90% Matching)

- **Definition**: e.g. “90% of the time, the top result or top 3 results contain a listing the user would select.”
- **How to measure**:
  - Log search_logs with result_ids and, when possible, click/conversion per result.
  - Compute precision@1 / precision@3 (or DCG) on a labeled set and on production logs.
- **How to improve**:
  - Tune NLU (intent + entity extraction) with real queries.
  - Tune ranker weights (ES score, recommendation score, featured).
  - Use search_logs + clicks to train or adjust a small ranker (learning-to-rank) in Phase 2.
  - A/B test query expansion and filters.

---

## 8. Phase 2 Extensions (Summary)

| Feature | How it fits |
|---------|-------------|
| Smart recommendation engine | Collaborative + content + embedding; feed into ranker. |
| Intelligent agent matching | Order → partner scoring by location, availability, rating; can be a LangGraph node. |
| User behavior analysis | Events → analytics; scores/weights fed into ranker and “because you viewed”. |
| Conversational AI (Chatbot / WhatsApp) | Multi-turn LangGraph; same NLU + search/rank pipeline. |
| Workflow automation | e.g. auto-assign orders to partners using same matching logic. |

---

## 9. Technology Stack (Aligned with Contract)

- **Orchestration**: LangGraph (state machine for NLU → enrich → route → retrieve → rank).
- **NLU**: LLM-based (e.g. OpenAI/Claude or local model) for intent + entity extraction.
- **Search**: Elasticsearch / OpenSearch (filtering, full-text, geo).
- **Voice**: Web Speech API (frontend) and/or Whisper (backend).
- **Recommendations**: Custom service (similarity + embeddings + rules); later learning-to-rank if needed.
- **Storage**: PostgreSQL for search_logs, ai_recommendations, and audit.

This structure is designed to be implemented incrementally: **Phase 1** can ship with NLU + LangGraph + ES + simple ranker; **Phase 2** adds recommendation engine, behavior analysis, conversational AI, and tuning toward the 90% accuracy target.
