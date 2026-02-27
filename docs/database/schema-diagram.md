# Property Search – Entity Relationship Overview

## High-Level Diagram (Mermaid)

```mermaid
erDiagram
  roles ||--o{ users : has
  users ||--o{ partners : "is"
  users ||--o{ orders : places
  users ||--o{ inquiries : sends
  users ||--o{ reviews : writes
  users ||--o{ user_favorites : has
  users ||--o{ notifications : receives

  verticals ||--o{ categories : contains
  categories ||--o{ category_attributes : has
  categories ||--o{ real_estate_listings : "RE"
  categories ||--o{ hospitality_listings : "Hosp"
  categories ||--o{ automotive_listings : "Auto"
  categories ||--o{ essentials_listings : "Ess"

  partners ||--o{ real_estate_listings : owns
  partners ||--o{ hospitality_listings : owns
  partners ||--o{ automotive_listings : owns
  partners ||--o{ essentials_listings : owns
  partners ||--o{ orders : fulfills
  partners ||--o{ partner_locations : has

  orders }o--|| partners : "assigned to"
  orders }o--|| users : "placed by"
  inquiries }o--|| partners : "for"
  real_estate_listings }o--o| developers : "by"
  real_estate_listings }o--o| partner_locations : "at"
```

## Table Groups

| Group | Tables | Purpose |
|-------|--------|---------|
| **Core** | roles, users, otp_verifications, refresh_tokens, user_sessions, audit_logs | Auth, identity, audit |
| **Categories** | verticals, categories, category_attributes | Dynamic taxonomy |
| **Partners** | partners, partner_vertical, partner_locations | Sellers/agents |
| **Real Estate** | real_estate_listings, real_estate_media, developers | Property listings |
| **Hospitality** | hospitality_listings, hospitality_media | Hotels, stays, flights, etc. |
| **Automotive** | automotive_listings, automotive_media | Cars, rentals |
| **Essentials** | essentials_listings, essentials_media | Lifestyle services |
| **Orders** | orders, order_status_history | Transactions & workflow |
| **Engagement** | inquiries, reviews, user_favorites, user_comparisons | Leads & engagement |
| **Location** | locations | Geo reference data |
| **Notifications** | notifications, push_subscriptions | Multi-channel |
| **AI/Search** | search_logs, ai_recommendations | Phase 2 intelligence |
| **Admin** | permissions, role_permissions | RBAC |
| **I18n** | i18n_translations | Arabic/English |
```

## Key Relationships

- **One user** → one optional **partner** record (when they are a seller/agent).
- **Listings** are always tied to a **partner** and a **category** (which belongs to a **vertical**).
- **Orders** reference `vertical` + `listing_type` + `listing_id` for polymorphic link to any listing table.
- **Elasticsearch**: Sync from listing tables + categories into a unified search index with `vertical`, `category_id`, `title`, `description`, `location`, `attributes`, `price`, `status`.
