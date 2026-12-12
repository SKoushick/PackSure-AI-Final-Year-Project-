-- PackSure AI (SIH26034) — PostgreSQL 16 Initial Schema DDL
-- Phase 3 Database Artifact (001_initial_schema)

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 1. Identity & RBAC
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE,
    full_name VARCHAR(150) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    preferred_language VARCHAR(5) NOT NULL DEFAULT 'en' CHECK (preferred_language IN ('en', 'hi', 'ta')),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE roles (
    id SMALLSERIAL PRIMARY KEY,
    code VARCHAR(32) UNIQUE NOT NULL CHECK (code IN ('INSPECTOR', 'CUSTOMER', 'SELLER', 'ADMIN')),
    description VARCHAR(255) NOT NULL
);

CREATE TABLE user_roles (
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role_id SMALLINT NOT NULL REFERENCES roles(id) ON DELETE RESTRICT,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (user_id, role_id)
);

-- 2. Commodity Catalog
CREATE TABLE manufacturers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    legal_name VARCHAR(255) NOT NULL,
    address_text TEXT NOT NULL,
    pin_code VARCHAR(12),
    gstin_masked VARCHAR(20),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    manufacturer_id UUID REFERENCES manufacturers(id) ON DELETE SET NULL,
    gtin_barcode VARCHAR(32) UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    brand_name VARCHAR(150) NOT NULL,
    category VARCHAR(64) NOT NULL CHECK (category IN ('Biscuits', 'Snacks', 'Beverages', 'Edible Oils', 'Dairy Products', 'Spices', 'Others')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE packages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    package_type VARCHAR(64) NOT NULL,
    declared_qty_value NUMERIC(12, 3) NOT NULL CHECK (declared_qty_value > 0),
    declared_qty_unit VARCHAR(16) NOT NULL CHECK (declared_qty_unit IN ('g', 'kg', 'ml', 'L', 'cm', 'm', 'unit')),
    declared_mrp NUMERIC(10, 2) CHECK (declared_mrp > 0),
    sale_channel VARCHAR(16) NOT NULL DEFAULT 'RETAIL' CHECK (sale_channel IN ('RETAIL', 'ONLINE')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Legal Rule Version Engine
CREATE TABLE legal_rule_sources (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    source_title VARCHAR(255) NOT NULL,
    authority VARCHAR(150) NOT NULL,
    gazette_notification_no VARCHAR(100),
    official_url TEXT NOT NULL,
    published_date DATE,
    retrieved_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE legal_rules (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    rule_code VARCHAR(64) UNIQUE NOT NULL,
    act_or_rule_name VARCHAR(150) NOT NULL,
    clause_reference VARCHAR(64) NOT NULL,
    required_declaration_field VARCHAR(64) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE legal_rule_versions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    legal_rule_id UUID NOT NULL REFERENCES legal_rules(id) ON DELETE CASCADE,
    source_id UUID REFERENCES legal_rule_sources(id) ON DELETE SET NULL,
    version_tag VARCHAR(32) NOT NULL,
    requirement_text TEXT NOT NULL,
    applicability_conditions JSONB NOT NULL DEFAULT '{}'::jsonb,
    exemptions_json JSONB NOT NULL DEFAULT '{}'::jsonb,
    effective_from DATE NOT NULL,
    effective_to DATE,
    verification_status VARCHAR(32) NOT NULL CHECK (verification_status IN ('VERIFIED_OFFICIAL', 'PENDING_VERIFICATION', 'DEMO_ONLY')),
    approval_status VARCHAR(24) NOT NULL DEFAULT 'DRAFT' CHECK (approval_status IN ('DRAFT', 'APPROVED', 'DEPRECATED')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (legal_rule_id, version_tag),
    CHECK (effective_to IS NULL OR effective_to >= effective_from)
);

-- 4. Complaints (Created before inspections so inspections can reference source_complaint_id)
CREATE TABLE complaints (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    complaint_code VARCHAR(32) UNIQUE NOT NULL,
    customer_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    assigned_inspector_id UUID REFERENCES users(id) ON DELETE SET NULL,
    product_id UUID REFERENCES products(id) ON DELETE SET NULL,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(64) NOT NULL,
    store_location VARCHAR(255) NOT NULL,
    geo_lat NUMERIC(9, 6),
    geo_lng NUMERIC(9, 6),
    reason VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    priority VARCHAR(16) NOT NULL DEFAULT 'Medium' CHECK (priority IN ('High', 'Medium', 'Low')),
    current_status VARCHAR(32) NOT NULL DEFAULT 'Submitted' CHECK (current_status IN ('Submitted', 'Received', 'Assigned', 'Under Review', 'Inspection Initiated', 'Resolved')),
    evidence_image_key TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE complaint_status_history (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    complaint_id UUID NOT NULL REFERENCES complaints(id) ON DELETE CASCADE,
    previous_status VARCHAR(32),
    new_status VARCHAR(32) NOT NULL,
    changed_by UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    note TEXT,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 5. Inspections, Evidence, OCR & Snapshots
CREATE TABLE inspections (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_code VARCHAR(32) UNIQUE NOT NULL,
    inspector_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    package_id UUID REFERENCES packages(id) ON DELETE SET NULL,
    source_complaint_id UUID REFERENCES complaints(id) ON DELETE SET NULL,
    offline_client_uuid UUID UNIQUE,
    category VARCHAR(64) NOT NULL,
    package_type VARCHAR(64) NOT NULL,
    sale_channel VARCHAR(16) NOT NULL DEFAULT 'RETAIL' CHECK (sale_channel IN ('RETAIL', 'ONLINE')),
    reference_date DATE NOT NULL,
    overall_status VARCHAR(32) NOT NULL DEFAULT 'DRAFT' CHECK (overall_status IN ('DRAFT', 'PENDING_REVIEW', 'CONFIRMED_VIOLATION', 'COMPLIANT', 'OVERRIDE_COMPLIANT')),
    risk_score NUMERIC(5, 2) CHECK (risk_score >= 0 AND risk_score <= 100),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    finalized_at TIMESTAMPTZ
);

CREATE TABLE inspection_images (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_id UUID NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    panel_type VARCHAR(16) NOT NULL CHECK (panel_type IN ('FRONT', 'BACK', 'SIDE')),
    storage_key TEXT NOT NULL,
    iqa_status VARCHAR(32) NOT NULL CHECK (iqa_status IN ('PASS', 'IMAGE_QUALITY_INSUFFICIENT')),
    blur_score NUMERIC(8, 3),
    glare_pct NUMERIC(5, 2),
    luminance_mean NUMERIC(6, 2),
    captured_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE ocr_extractions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_image_id UUID NOT NULL REFERENCES inspection_images(id) ON DELETE CASCADE,
    engine_name VARCHAR(64) NOT NULL,
    raw_payload_json JSONB NOT NULL,
    mean_confidence NUMERIC(5, 2) CHECK (mean_confidence >= 0 AND mean_confidence <= 100),
    processing_ms INTEGER,
    extracted_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE extracted_declarations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_id UUID NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    ocr_extraction_id UUID REFERENCES ocr_extractions(id) ON DELETE SET NULL,
    field_key VARCHAR(48) NOT NULL,
    extracted_value TEXT NOT NULL,
    corrected_value TEXT,
    confidence NUMERIC(5, 2) NOT NULL CHECK (confidence >= 0 AND confidence <= 100),
    bbox_json JSONB NOT NULL,
    origin_tier VARCHAR(32) NOT NULL DEFAULT 'AI_SUGGESTION' CHECK (origin_tier IN ('AI_SUGGESTION', 'USER_CORRECTION', 'INSPECTOR_CONFIRMED')),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE inspection_snapshots (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_id UUID UNIQUE NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    resolved_rule_bundle_version VARCHAR(64) NOT NULL,
    rule_snapshot_json JSONB NOT NULL,
    ocr_snapshot_json JSONB NOT NULL,
    sha256_hash CHAR(64) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE validation_results (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_id UUID NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    legal_rule_version_id UUID NOT NULL REFERENCES legal_rule_versions(id) ON DELETE RESTRICT,
    declaration_id UUID REFERENCES extracted_declarations(id) ON DELETE SET NULL,
    status VARCHAR(32) NOT NULL CHECK (status IN ('COMPLIANT', 'POTENTIAL_NON_COMPLIANCE', 'EXEMPT', 'UNABLE_TO_VERIFY', 'MANUAL_REVIEW_REQUIRED')),
    explanation TEXT NOT NULL,
    evaluated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE violations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_id UUID NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    validation_result_id UUID NOT NULL REFERENCES validation_results(id) ON DELETE CASCADE,
    rule_code VARCHAR(64) NOT NULL,
    severity VARCHAR(16) NOT NULL CHECK (severity IN ('CRITICAL', 'MAJOR', 'MINOR')),
    confirmed_by_inspector BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE inspector_reviews (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_id UUID NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    violation_id UUID REFERENCES violations(id) ON DELETE SET NULL,
    inspector_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    decision VARCHAR(32) NOT NULL CHECK (decision IN ('CONFIRM_VIOLATION', 'MARK_COMPLIANT', 'OVERRIDE', 'ADD_NOTE')),
    previous_status VARCHAR(32) NOT NULL,
    new_status VARCHAR(32) NOT NULL,
    rationale TEXT NOT NULL,
    reviewed_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE weight_verifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_id UUID UNIQUE NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    declared_qty_value NUMERIC(12, 3) NOT NULL CHECK (declared_qty_value > 0),
    declared_qty_unit VARCHAR(16) NOT NULL,
    measured_weight_value NUMERIC(12, 3) NOT NULL CHECK (measured_weight_value > 0),
    measured_unit VARCHAR(16) NOT NULL,
    scale_identifier VARCHAR(128) NOT NULL,
    evidence_image_key TEXT,
    measured_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 6. Seller Checks, Offline Sync, Audit & Reports
CREATE TABLE seller_label_checks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    seller_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    check_type VARCHAR(16) NOT NULL CHECK (check_type IN ('PRE_PRINT', 'RE_CHECK', 'LISTING')),
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(64) NOT NULL,
    preliminary_score NUMERIC(5, 2) CHECK (preliminary_score >= 0 AND preliminary_score <= 100),
    findings_json JSONB NOT NULL,
    disclaimer_acknowledged BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE offline_sync_queue (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    idempotency_key VARCHAR(128) UNIQUE NOT NULL,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    entity_type VARCHAR(32) NOT NULL CHECK (entity_type IN ('INSPECTION', 'COMPLAINT')),
    payload_json JSONB NOT NULL,
    sync_status VARCHAR(24) NOT NULL DEFAULT 'PENDING' CHECK (sync_status IN ('PENDING', 'SYNCED', 'FAILED')),
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    synced_at TIMESTAMPTZ
);

CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    actor_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    actor_role VARCHAR(32) NOT NULL,
    entity_type VARCHAR(48) NOT NULL,
    entity_id UUID NOT NULL,
    action VARCHAR(64) NOT NULL,
    previous_state_json JSONB,
    new_state_json JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE report_records (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inspection_id UUID NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    generated_by UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    storage_key TEXT NOT NULL,
    snapshot_sha256 CHAR(64) NOT NULL,
    generated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Performance Indexes
CREATE INDEX idx_inspections_inspector_created ON inspections(inspector_id, created_at DESC);
CREATE INDEX idx_inspections_status ON inspections(overall_status);
CREATE INDEX idx_rule_versions_effective ON legal_rule_versions(effective_from, effective_to, approval_status);
CREATE INDEX idx_complaints_status_priority ON complaints(current_status, priority);
CREATE INDEX idx_complaints_customer ON complaints(customer_id);
CREATE INDEX idx_validation_results_inspection ON validation_results(inspection_id);
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_type, entity_id, created_at DESC);
CREATE INDEX idx_offline_sync_user_status ON offline_sync_queue(user_id, sync_status);
