-- =============================================================================
-- Property Search Platform – Full PostgreSQL Schema
-- Version: 1.0 | Verticals: Real Estate, Hospitality, Automotive, Essentials
-- =============================================================================

-- Extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- =============================================================================
-- 1. CORE: Users, Auth, Roles
-- =============================================================================

CREATE TABLE roles (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  code        VARCHAR(50) NOT NULL UNIQUE,
  name_en     VARCHAR(100) NOT NULL,
  name_ar     VARCHAR(100),
  description TEXT,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE users (
  id                UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  role_id           UUID NOT NULL REFERENCES roles(id),
  email             VARCHAR(255) UNIQUE,
  phone             VARCHAR(50) UNIQUE,
  phone_country_code VARCHAR(10),
  password_hash     VARCHAR(255),
  full_name         VARCHAR(200),
  avatar_url        TEXT,
  locale            VARCHAR(10) DEFAULT 'en',
  is_verified       BOOLEAN DEFAULT FALSE,
  is_active         BOOLEAN DEFAULT TRUE,
  last_login_at     TIMESTAMPTZ,
  created_at        TIMESTAMPTZ DEFAULT NOW(),
  updated_at        TIMESTAMPTZ DEFAULT NOW(),
  deleted_at        TIMESTAMPTZ,
  CONSTRAINT users_contact_check CHECK (email IS NOT NULL OR phone IS NOT NULL)
);

CREATE INDEX idx_users_role ON users(role_id);
CREATE INDEX idx_users_email ON users(email) WHERE email IS NOT NULL;
CREATE INDEX idx_users_phone ON users(phone) WHERE phone IS NOT NULL;
CREATE INDEX idx_users_deleted ON users(deleted_at) WHERE deleted_at IS NULL;

CREATE TABLE otp_verifications (
  id         UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id    UUID REFERENCES users(id),
  contact    VARCHAR(255) NOT NULL,
  contact_type VARCHAR(20) NOT NULL CHECK (contact_type IN ('email','phone')),
  code       VARCHAR(10) NOT NULL,
  expires_at TIMESTAMPTZ NOT NULL,
  used_at    TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_otp_contact_expires ON otp_verifications(contact, expires_at);

CREATE TABLE refresh_tokens (
  id         UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id    UUID NOT NULL REFERENCES users(id),
  token_hash VARCHAR(255) NOT NULL UNIQUE,
  device_info JSONB,
  expires_at TIMESTAMPTZ NOT NULL,
  revoked_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE user_sessions (
  id         UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id    UUID NOT NULL REFERENCES users(id),
  ip_address INET,
  user_agent TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE audit_logs (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id     UUID REFERENCES users(id),
  action      VARCHAR(100) NOT NULL,
  entity_type VARCHAR(100),
  entity_id   UUID,
  old_data    JSONB,
  new_data    JSONB,
  ip_address  INET,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_audit_user_created ON audit_logs(user_id, created_at DESC);
CREATE INDEX idx_audit_entity ON audit_logs(entity_type, entity_id);

-- =============================================================================
-- 2. CATEGORIES & ATTRIBUTES (Dynamic, multi-vertical)
-- =============================================================================

CREATE TABLE verticals (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  code        VARCHAR(50) NOT NULL UNIQUE,
  name_en     VARCHAR(100) NOT NULL,
  name_ar     VARCHAR(100),
  slug        VARCHAR(100) NOT NULL UNIQUE,
  icon_url    TEXT,
  sort_order  INT DEFAULT 0,
  is_active   BOOLEAN DEFAULT TRUE,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

-- Main categories (e.g. Real Estate, Hospitality, Automotive, Essentials)
CREATE TABLE categories (
  id           UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  vertical_id   UUID NOT NULL REFERENCES verticals(id),
  parent_id     UUID REFERENCES categories(id),
  code          VARCHAR(50) NOT NULL,
  name_en       VARCHAR(200) NOT NULL,
  name_ar       VARCHAR(200),
  slug          VARCHAR(200) NOT NULL,
  description   TEXT,
  icon_url      TEXT,
  sort_order    INT DEFAULT 0,
  is_active     BOOLEAN DEFAULT TRUE,
  created_at    TIMESTAMPTZ DEFAULT NOW(),
  updated_at    TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(vertical_id, code)
);

CREATE INDEX idx_categories_vertical_parent ON categories(vertical_id, parent_id);

CREATE TABLE category_attributes (
  id            UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  category_id   UUID NOT NULL REFERENCES categories(id),
  code          VARCHAR(100) NOT NULL,
  name_en       VARCHAR(200) NOT NULL,
  name_ar       VARCHAR(200),
  data_type     VARCHAR(50) NOT NULL CHECK (data_type IN ('string','number','boolean','date','enum','json','location')),
  is_required   BOOLEAN DEFAULT FALSE,
  is_searchable BOOLEAN DEFAULT TRUE,
  is_filterable BOOLEAN DEFAULT TRUE,
  options       JSONB,
  sort_order    INT DEFAULT 0,
  created_at    TIMESTAMPTZ DEFAULT NOW(),
  updated_at    TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(category_id, code)
);

CREATE INDEX idx_category_attributes_category ON category_attributes(category_id);

-- =============================================================================
-- 3. PARTNERS / AGENTS (Listings owners)
-- =============================================================================

CREATE TABLE partners (
  id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id         UUID NOT NULL UNIQUE REFERENCES users(id),
  business_name   VARCHAR(200),
  business_type   VARCHAR(100),
  logo_url        TEXT,
  description    TEXT,
  status          VARCHAR(50) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','approved','rejected','suspended')),
  verified_at     TIMESTAMPTZ,
  rejection_reason TEXT,
  created_at      TIMESTAMPTZ DEFAULT NOW(),
  updated_at      TIMESTAMPTZ DEFAULT NOW(),
  deleted_at      TIMESTAMPTZ
);

CREATE TABLE partner_vertical (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  partner_id  UUID NOT NULL REFERENCES partners(id),
  vertical_id UUID NOT NULL REFERENCES verticals(id),
  is_active   BOOLEAN DEFAULT TRUE,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(partner_id, vertical_id)
);

CREATE TABLE partner_locations (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  partner_id  UUID NOT NULL REFERENCES partners(id),
  address     TEXT,
  city        VARCHAR(100),
  region      VARCHAR(100),
  country     VARCHAR(2) NOT NULL DEFAULT 'AE',
  latitude    DECIMAL(10, 8),
  longitude   DECIMAL(11, 8),
  is_primary  BOOLEAN DEFAULT FALSE,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_partner_locations_partner ON partner_locations(partner_id);
CREATE INDEX idx_partner_locations_geo ON partner_locations(latitude, longitude) WHERE latitude IS NOT NULL;

-- =============================================================================
-- 4. REAL ESTATE
-- =============================================================================

CREATE TABLE real_estate_listings (
  id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  partner_id      UUID NOT NULL REFERENCES partners(id),
  category_id     UUID NOT NULL REFERENCES categories(id),
  title_en        VARCHAR(500) NOT NULL,
  title_ar        VARCHAR(500),
  description_en  TEXT,
  description_ar  TEXT,
  listing_type    VARCHAR(50) NOT NULL CHECK (listing_type IN ('primary','secondary')),
  property_type   VARCHAR(100),
  status          VARCHAR(50) NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','pending','approved','rejected','sold','archived')),
  price_amount    DECIMAL(18, 2),
  price_currency  VARCHAR(3) DEFAULT 'AED',
  price_per_sqft   DECIMAL(18, 2),
  area_sqft        DECIMAL(12, 2),
  bedrooms         INT,
  bathrooms        INT,
  year_built       INT,
  developer_id     UUID,
  location_id      UUID REFERENCES partner_locations(id),
  address_text     TEXT,
  latitude         DECIMAL(10, 8),
  longitude        DECIMAL(11, 8),
  attributes       JSONB,
  view_count       INT DEFAULT 0,
  featured_at      TIMESTAMPTZ,
  created_at       TIMESTAMPTZ DEFAULT NOW(),
  updated_at       TIMESTAMPTZ DEFAULT NOW(),
  deleted_at       TIMESTAMPTZ
);

CREATE TABLE real_estate_media (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  listing_id   UUID NOT NULL REFERENCES real_estate_listings(id) ON DELETE CASCADE,
  url         TEXT NOT NULL,
  type        VARCHAR(20) CHECK (type IN ('image','video','floor_plan','document')),
  sort_order  INT DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE developers (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name_en     VARCHAR(200) NOT NULL,
  name_ar     VARCHAR(200),
  logo_url    TEXT,
  description TEXT,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE real_estate_listings ADD CONSTRAINT fk_developer
  FOREIGN KEY (developer_id) REFERENCES developers(id);

CREATE INDEX idx_re_listings_partner_status ON real_estate_listings(partner_id, status);
CREATE INDEX idx_re_listings_category_status ON real_estate_listings(category_id, status);
CREATE INDEX idx_re_listings_geo ON real_estate_listings(latitude, longitude) WHERE latitude IS NOT NULL;
CREATE INDEX idx_re_listings_price ON real_estate_listings(price_amount) WHERE price_amount IS NOT NULL;

-- =============================================================================
-- 5. HOSPITALITY (Hotels, Stays, Flights, Restaurants, Spas, Car Rentals)
-- =============================================================================

CREATE TABLE hospitality_listings (
  id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  partner_id      UUID NOT NULL REFERENCES partners(id),
  category_id     UUID NOT NULL REFERENCES categories(id),
  sub_type        VARCHAR(50) NOT NULL CHECK (sub_type IN ('hotel','holiday_home','flight','restaurant','spa','car_rental')),
  title_en        VARCHAR(500) NOT NULL,
  title_ar        VARCHAR(500),
  description_en  TEXT,
  description_ar  TEXT,
  status          VARCHAR(50) NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','pending','approved','rejected','archived')),
  price_from      DECIMAL(18, 2),
  price_currency  VARCHAR(3) DEFAULT 'AED',
  location_id     UUID REFERENCES partner_locations(id),
  address_text    TEXT,
  latitude        DECIMAL(10, 8),
  longitude       DECIMAL(11, 8),
  attributes      JSONB,
  availability_calendar JSONB,
  created_at      TIMESTAMPTZ DEFAULT NOW(),
  updated_at      TIMESTAMPTZ DEFAULT NOW(),
  deleted_at      TIMESTAMPTZ
);

CREATE TABLE hospitality_media (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  listing_id   UUID NOT NULL REFERENCES hospitality_listings(id) ON DELETE CASCADE,
  url         TEXT NOT NULL,
  type        VARCHAR(20),
  sort_order  INT DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_hosp_listings_partner ON hospitality_listings(partner_id, status);
CREATE INDEX idx_hosp_listings_category ON hospitality_listings(category_id, sub_type);

-- =============================================================================
-- 6. AUTOMOTIVE
-- =============================================================================

CREATE TABLE automotive_listings (
  id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  partner_id      UUID NOT NULL REFERENCES partners(id),
  category_id     UUID NOT NULL REFERENCES categories(id),
  listing_type    VARCHAR(50) NOT NULL CHECK (listing_type IN ('new_car','used_car','rental')),
  title_en        VARCHAR(500) NOT NULL,
  title_ar        VARCHAR(500),
  description_en  TEXT,
  description_ar  TEXT,
  status          VARCHAR(50) NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','pending','approved','rejected','sold','archived')),
  price_amount    DECIMAL(18, 2),
  price_currency  VARCHAR(3) DEFAULT 'AED',
  make            VARCHAR(100),
  model           VARCHAR(100),
  year            INT,
  mileage_km       INT,
  fuel_type       VARCHAR(50),
  transmission    VARCHAR(50),
  attributes      JSONB,
  location_id     UUID REFERENCES partner_locations(id),
  created_at      TIMESTAMPTZ DEFAULT NOW(),
  updated_at      TIMESTAMPTZ DEFAULT NOW(),
  deleted_at      TIMESTAMPTZ
);

CREATE TABLE automotive_media (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  listing_id   UUID NOT NULL REFERENCES automotive_listings(id) ON DELETE CASCADE,
  url         TEXT NOT NULL,
  type        VARCHAR(20),
  sort_order  INT DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_auto_listings_partner ON automotive_listings(partner_id, status);
CREATE INDEX idx_auto_listings_category ON automotive_listings(category_id, listing_type);

-- =============================================================================
-- 7. ESSENTIALS (Lifestyle services)
-- =============================================================================

CREATE TABLE essentials_listings (
  id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  partner_id      UUID NOT NULL REFERENCES partners(id),
  category_id     UUID NOT NULL REFERENCES categories(id),
  title_en        VARCHAR(500) NOT NULL,
  title_ar        VARCHAR(500),
  description_en  TEXT,
  description_ar  TEXT,
  service_type   VARCHAR(100),
  status          VARCHAR(50) NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','pending','approved','rejected','archived')),
  price_from      DECIMAL(18, 2),
  price_currency  VARCHAR(3) DEFAULT 'AED',
  duration_minutes INT,
  attributes      JSONB,
  coverage_area   JSONB,
  created_at      TIMESTAMPTZ DEFAULT NOW(),
  updated_at      TIMESTAMPTZ DEFAULT NOW(),
  deleted_at      TIMESTAMPTZ
);

CREATE TABLE essentials_media (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  listing_id   UUID NOT NULL REFERENCES essentials_listings(id) ON DELETE CASCADE,
  url         TEXT NOT NULL,
  type        VARCHAR(20),
  sort_order  INT DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_ess_listings_partner ON essentials_listings(partner_id, status);

-- =============================================================================
-- 8. UNIFIED LISTINGS VIEW (for search index sync)
-- =============================================================================

-- Application layer or materialized view can union listing types with vertical + listing_id.
-- Elasticsearch/OpenSearch index: vertical, category_id, title, description, location, attributes, price, status.

-- =============================================================================
-- 9. ORDERS & BOOKINGS
-- =============================================================================

CREATE TABLE orders (
  id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id         UUID NOT NULL REFERENCES users(id),
  vertical        VARCHAR(50) NOT NULL,
  listing_type    VARCHAR(50) NOT NULL,
  listing_id      UUID NOT NULL,
  partner_id      UUID NOT NULL REFERENCES partners(id),
  status          VARCHAR(50) NOT NULL DEFAULT 'created' CHECK (status IN (
    'created','pending','confirmed','in_progress','completed','cancelled','refunded'
  )),
  total_amount    DECIMAL(18, 2),
  currency        VARCHAR(3) DEFAULT 'AED',
  payment_status  VARCHAR(50) CHECK (payment_status IN ('pending','paid','failed','refunded')),
  payment_method  VARCHAR(50),
  scheduled_at    TIMESTAMPTZ,
  completed_at    TIMESTAMPTZ,
  metadata        JSONB,
  created_at      TIMESTAMPTZ DEFAULT NOW(),
  updated_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_orders_user ON orders(user_id, created_at DESC);
CREATE INDEX idx_orders_partner ON orders(partner_id, status);

CREATE TABLE order_status_history (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  order_id    UUID NOT NULL REFERENCES orders(id),
  status      VARCHAR(50) NOT NULL,
  note        TEXT,
  created_by  UUID REFERENCES users(id),
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

-- =============================================================================
-- 10. INQUIRIES & LEADS
-- =============================================================================

CREATE TABLE inquiries (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id     UUID REFERENCES users(id),
  vertical    VARCHAR(50) NOT NULL,
  listing_type VARCHAR(50) NOT NULL,
  listing_id   UUID NOT NULL,
  partner_id   UUID REFERENCES partners(id),
  message     TEXT,
  contact_email VARCHAR(255),
  contact_phone VARCHAR(50),
  status      VARCHAR(50) DEFAULT 'new' CHECK (status IN ('new','contacted','converted','closed')),
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_inquiries_listing ON inquiries(listing_type, listing_id);
CREATE INDEX idx_inquiries_partner ON inquiries(partner_id);

-- =============================================================================
-- 11. LOCATION & MAPS
-- =============================================================================

CREATE TABLE locations (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name_en     VARCHAR(200),
  name_ar     VARCHAR(200),
  type        VARCHAR(50),
  parent_id   UUID REFERENCES locations(id),
  latitude    DECIMAL(10, 8),
  longitude   DECIMAL(11, 8),
  bounds      JSONB,
  metadata    JSONB,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_locations_parent ON locations(parent_id);
CREATE INDEX idx_locations_geo ON locations(latitude, longitude) WHERE latitude IS NOT NULL;

-- =============================================================================
-- 12. REVIEWS & RATINGS
-- =============================================================================

CREATE TABLE reviews (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id     UUID NOT NULL REFERENCES users(id),
  entity_type VARCHAR(50) NOT NULL,
  entity_id   UUID NOT NULL,
  rating      SMALLINT NOT NULL CHECK (rating >= 1 AND rating <= 5),
  title       VARCHAR(200),
  body        TEXT,
  is_visible  BOOLEAN DEFAULT TRUE,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, entity_type, entity_id)
);

CREATE INDEX idx_reviews_entity ON reviews(entity_type, entity_id);

-- =============================================================================
-- 13. FAVORITES & COMPARISONS
-- =============================================================================

CREATE TABLE user_favorites (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id     UUID NOT NULL REFERENCES users(id),
  entity_type VARCHAR(50) NOT NULL,
  entity_id   UUID NOT NULL,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, entity_type, entity_id)
);

CREATE TABLE user_comparisons (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id     UUID NOT NULL REFERENCES users(id),
  vertical    VARCHAR(50) NOT NULL,
  entity_ids  UUID[] NOT NULL,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

-- =============================================================================
-- 14. NOTIFICATIONS
-- =============================================================================

CREATE TABLE notifications (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id     UUID NOT NULL REFERENCES users(id),
  type        VARCHAR(50) NOT NULL,
  title_en    VARCHAR(200),
  title_ar    VARCHAR(200),
  body_en     TEXT,
  body_ar     TEXT,
  data        JSONB,
  channel     VARCHAR(20) CHECK (channel IN ('in_app','push','email')),
  read_at     TIMESTAMPTZ,
  sent_at     TIMESTAMPTZ,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_notifications_user_read ON notifications(user_id, read_at);

CREATE TABLE push_subscriptions (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id     UUID NOT NULL REFERENCES users(id),
  endpoint    TEXT NOT NULL,
  keys        JSONB,
  device_info JSONB,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

-- =============================================================================
-- 15. SEARCH & AI (Phase 2)
-- =============================================================================

CREATE TABLE search_logs (
  id            UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id       UUID REFERENCES users(id),
  session_id    VARCHAR(100),
  query_text    TEXT NOT NULL,
  query_type    VARCHAR(50),
  vertical      VARCHAR(50),
  filters       JSONB,
  result_count  INT,
  result_ids    JSONB,
  latency_ms    INT,
  created_at    TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE ai_recommendations (
  id            UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id       UUID NOT NULL REFERENCES users(id),
  vertical      VARCHAR(50),
  entity_type   VARCHAR(50),
  entity_ids    UUID[] NOT NULL,
  reason        VARCHAR(100),
  score         DECIMAL(5, 4),
  created_at    TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_search_logs_user ON search_logs(user_id, created_at DESC);
CREATE INDEX idx_ai_rec_user ON ai_recommendations(user_id, created_at DESC);

-- =============================================================================
-- 16. I18N (Translations)
-- =============================================================================

CREATE TABLE i18n_translations (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  locale      VARCHAR(10) NOT NULL,
  namespace   VARCHAR(100),
  key         VARCHAR(200) NOT NULL,
  value       TEXT NOT NULL,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(locale, namespace, key)
);

-- =============================================================================
-- 17. ADMIN & RBAC
-- =============================================================================

CREATE TABLE permissions (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  code        VARCHAR(100) NOT NULL UNIQUE,
  name_en     VARCHAR(200),
  resource    VARCHAR(100),
  action      VARCHAR(50),
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE role_permissions (
  role_id       UUID NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
  permission_id UUID NOT NULL REFERENCES permissions(id) ON DELETE CASCADE,
  PRIMARY KEY (role_id, permission_id)
);

-- =============================================================================
-- SEED: Default roles
-- =============================================================================

INSERT INTO roles (code, name_en, name_ar) VALUES
  ('end_user', 'End User', 'مستخدم'),
  ('partner', 'Partner', 'شريك'),
  ('admin', 'Admin', 'مدير'),
  ('super_admin', 'Super Admin', 'مدير عام');
