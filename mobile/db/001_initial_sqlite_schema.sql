-- PackSure AI (SIH26034) — Local SQLite Initial Schema DDL (Drift ORM Target)
-- Local-First, Offline-First Mobile Database (schemaVersion = 1)
-- Note: Large image binaries are stored in application-private filesystem storage;
-- only relative file paths and metadata are stored in SQLite.

PRAGMA foreign_keys = ON;

-- 1. Local Identity & Role Access
CREATE TABLE users (
    id TEXT PRIMARY KEY NOT NULL, -- UUID v4
    email TEXT UNIQUE,
    phone TEXT UNIQUE,
    full_name TEXT NOT NULL,
    pin_hash TEXT, -- Local device PIN/biometric fallback hash
    preferred_language TEXT NOT NULL DEFAULT 'en' CHECK (preferred_language IN ('en', 'hi', 'ta')),
    is_demo_user INTEGER NOT NULL DEFAULT 0 CHECK (is_demo_user IN (0, 1)),
    is_active INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1)),
    created_at TEXT NOT NULL, -- ISO-8601 UTC
    updated_at TEXT NOT NULL
);

CREATE TABLE local_roles (
    id TEXT PRIMARY KEY NOT NULL, -- UUID v4
    user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role_code TEXT NOT NULL CHECK (role_code IN ('INSPECTOR', 'CUSTOMER', 'SELLER')),
    access_mode TEXT NOT NULL DEFAULT 'LOCAL_DEMO' CHECK (access_mode IN ('LOCAL_DEMO', 'DEVICE_VERIFIED', 'CLOUD_AUTHENTICATED')),
    inspector_badge_id TEXT,
    assigned_at TEXT NOT NULL,
    UNIQUE (user_id, role_code)
);

-- 2. Commodity Catalog (Local Cache + User/Inspector Entries)
CREATE TABLE manufacturers (
    id TEXT PRIMARY KEY NOT NULL,
    legal_name TEXT NOT NULL,
    address_text TEXT NOT NULL,
    pin_code TEXT,
    created_at TEXT NOT NULL
);

CREATE TABLE products (
    id TEXT PRIMARY KEY NOT NULL,
    manufacturer_id TEXT REFERENCES manufacturers(id) ON DELETE SET NULL,
    gtin_barcode TEXT UNIQUE,
    product_name TEXT NOT NULL,
    brand_name TEXT NOT NULL,
    category TEXT NOT NULL CHECK (category IN ('Biscuits', 'Snacks', 'Beverages', 'Edible Oils', 'Dairy Products', 'Spices', 'Others')),
    created_at TEXT NOT NULL
);

CREATE TABLE packages (
    id TEXT PRIMARY KEY NOT NULL,
    product_id TEXT NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    package_type TEXT NOT NULL,
    declared_qty_value REAL NOT NULL CHECK (declared_qty_value > 0),
    declared_qty_unit TEXT NOT NULL CHECK (declared_qty_unit IN ('g', 'kg', 'ml', 'L', 'cm', 'm', 'unit')),
    declared_mrp REAL CHECK (declared_mrp > 0),
    sale_channel TEXT NOT NULL DEFAULT 'RETAIL' CHECK (sale_channel IN ('RETAIL', 'ONLINE')),
    created_at TEXT NOT NULL
);

-- 3. Bundled Versioned Legal Rules (Dart Rule Engine Source)
CREATE TABLE legal_rule_sources (
    id TEXT PRIMARY KEY NOT NULL,
    source_title TEXT NOT NULL,
    authority TEXT NOT NULL,
    gazette_notification_no TEXT,
    official_url TEXT NOT NULL,
    published_date TEXT,
    retrieved_at TEXT NOT NULL
);

CREATE TABLE legal_rules (
    id TEXT PRIMARY KEY NOT NULL,
    rule_code TEXT NOT NULL UNIQUE,
    act_or_rule_name TEXT NOT NULL,
    clause_reference TEXT NOT NULL,
    required_declaration_field TEXT NOT NULL,
    created_at TEXT NOT NULL
);

CREATE TABLE legal_rule_versions (
    id TEXT PRIMARY KEY NOT NULL,
    legal_rule_id TEXT NOT NULL REFERENCES legal_rules(id) ON DELETE CASCADE,
    source_id TEXT REFERENCES legal_rule_sources(id) ON DELETE SET NULL,
    version_tag TEXT NOT NULL,
    requirement_text TEXT NOT NULL,
    applicability_conditions_json TEXT NOT NULL DEFAULT '{}',
    exemptions_json TEXT NOT NULL DEFAULT '{}',
    effective_from TEXT NOT NULL, -- YYYY-MM-DD
    effective_to TEXT,
    verification_status TEXT NOT NULL CHECK (verification_status IN ('VERIFIED_OFFICIAL', 'PENDING_VERIFICATION', 'DEMO_ONLY')),
    approval_status TEXT NOT NULL DEFAULT 'DRAFT' CHECK (approval_status IN ('DRAFT', 'APPROVED', 'DEPRECATED')),
    sha256_hash TEXT NOT NULL,
    created_at TEXT NOT NULL,
    UNIQUE (legal_rule_id, version_tag)
);

-- 4. Complaints (Local-First Shared Queue + Optional Sync)
CREATE TABLE complaints (
    id TEXT PRIMARY KEY NOT NULL,
    complaint_code TEXT NOT NULL UNIQUE,
    customer_id TEXT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    assigned_inspector_id TEXT REFERENCES users(id) ON DELETE SET NULL,
    product_id TEXT REFERENCES products(id) ON DELETE SET NULL,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    store_location TEXT NOT NULL,
    geo_lat REAL,
    geo_lng REAL,
    reason TEXT NOT NULL,
    description TEXT NOT NULL,
    priority TEXT NOT NULL DEFAULT 'Medium' CHECK (priority IN ('High', 'Medium', 'Low')),
    current_status TEXT NOT NULL DEFAULT 'Submitted' CHECK (current_status IN ('Submitted', 'Received', 'Assigned', 'Under Review', 'Inspection Initiated', 'Resolved')),
    evidence_image_rel_path TEXT, -- App-private path, never BLOB
    sync_state TEXT NOT NULL DEFAULT 'LOCAL_ONLY' CHECK (sync_state IN ('LOCAL_ONLY', 'PENDING_SYNC', 'SYNCED', 'SYNC_FAILED')),
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL
);

CREATE TABLE complaint_status_history (
    id TEXT PRIMARY KEY NOT NULL,
    complaint_id TEXT NOT NULL REFERENCES complaints(id) ON DELETE CASCADE,
    previous_status TEXT,
    new_status TEXT NOT NULL,
    changed_by TEXT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    note TEXT,
    changed_at TEXT NOT NULL
);

-- 5. Inspections, Local Images, On-Device OCR & Immutable Snapshots
CREATE TABLE inspections (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_code TEXT NOT NULL UNIQUE,
    inspector_id TEXT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    package_id TEXT REFERENCES packages(id) ON DELETE SET NULL,
    source_complaint_id TEXT REFERENCES complaints(id) ON DELETE SET NULL,
    offline_client_uuid TEXT UNIQUE NOT NULL,
    category TEXT NOT NULL,
    package_type TEXT NOT NULL,
    sale_channel TEXT NOT NULL DEFAULT 'RETAIL' CHECK (sale_channel IN ('RETAIL', 'ONLINE')),
    reference_date TEXT NOT NULL, -- YYYY-MM-DD
    overall_status TEXT NOT NULL DEFAULT 'DRAFT' CHECK (overall_status IN ('DRAFT', 'PENDING_REVIEW', 'CONFIRMED_VIOLATION', 'COMPLIANT', 'OVERRIDE_COMPLIANT')),
    risk_score REAL CHECK (risk_score >= 0 AND risk_score <= 100),
    sync_state TEXT NOT NULL DEFAULT 'LOCAL_ONLY' CHECK (sync_state IN ('LOCAL_ONLY', 'PENDING_SYNC', 'SYNCED', 'SYNC_FAILED')),
    created_at TEXT NOT NULL,
    finalized_at TEXT
);

CREATE TABLE inspection_images (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_id TEXT NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    panel_type TEXT NOT NULL CHECK (panel_type IN ('FRONT', 'BACK', 'SIDE')),
    local_file_path TEXT NOT NULL, -- App-private file path
    file_size_bytes INTEGER NOT NULL CHECK (file_size_bytes > 0),
    iqa_status TEXT NOT NULL CHECK (iqa_status IN ('PASS', 'IMAGE_QUALITY_INSUFFICIENT')),
    blur_score REAL,
    glare_pct REAL,
    luminance_mean REAL,
    captured_at TEXT NOT NULL
);

CREATE TABLE ocr_extractions (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_image_id TEXT NOT NULL REFERENCES inspection_images(id) ON DELETE CASCADE,
    engine_name TEXT NOT NULL, -- e.g., 'mlkit_text_recognition_v2'
    raw_payload_json TEXT NOT NULL,
    mean_confidence REAL CHECK (mean_confidence >= 0 AND mean_confidence <= 100),
    processing_ms INTEGER,
    extracted_at TEXT NOT NULL
);

CREATE TABLE extracted_declarations (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_id TEXT NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    ocr_extraction_id TEXT REFERENCES ocr_extractions(id) ON DELETE SET NULL,
    field_key TEXT NOT NULL,
    extracted_value TEXT NOT NULL,
    corrected_value TEXT,
    confidence REAL NOT NULL CHECK (confidence >= 0 AND confidence <= 100),
    bbox_json TEXT NOT NULL,
    origin_tier TEXT NOT NULL DEFAULT 'AI_SUGGESTION' CHECK (origin_tier IN ('AI_SUGGESTION', 'USER_CORRECTION', 'INSPECTOR_CONFIRMED')),
    updated_at TEXT NOT NULL
);

CREATE TABLE inspection_snapshots (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_id TEXT NOT NULL UNIQUE REFERENCES inspections(id) ON DELETE CASCADE,
    resolved_rule_bundle_version TEXT NOT NULL,
    rule_snapshot_json TEXT NOT NULL,
    ocr_snapshot_json TEXT NOT NULL,
    sha256_hash TEXT NOT NULL CHECK (length(sha256_hash) = 64),
    created_at TEXT NOT NULL
);

CREATE TABLE validation_results (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_id TEXT NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    legal_rule_version_id TEXT NOT NULL REFERENCES legal_rule_versions(id) ON DELETE RESTRICT,
    declaration_id TEXT REFERENCES extracted_declarations(id) ON DELETE SET NULL,
    status TEXT NOT NULL CHECK (status IN ('COMPLIANT', 'POTENTIAL_NON_COMPLIANCE', 'EXEMPT', 'UNABLE_TO_VERIFY', 'MANUAL_REVIEW_REQUIRED')),
    explanation TEXT NOT NULL,
    evaluated_at TEXT NOT NULL
);

CREATE TABLE violations (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_id TEXT NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    validation_result_id TEXT NOT NULL REFERENCES validation_results(id) ON DELETE CASCADE,
    rule_code TEXT NOT NULL,
    severity TEXT NOT NULL CHECK (severity IN ('CRITICAL', 'MAJOR', 'MINOR')),
    confirmed_by_inspector INTEGER NOT NULL DEFAULT 0 CHECK (confirmed_by_inspector IN (0, 1)),
    created_at TEXT NOT NULL
);

CREATE TABLE inspector_reviews (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_id TEXT NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    violation_id TEXT REFERENCES violations(id) ON DELETE SET NULL,
    inspector_id TEXT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    decision TEXT NOT NULL CHECK (decision IN ('CONFIRM_VIOLATION', 'MARK_COMPLIANT', 'OVERRIDE', 'ADD_NOTE')),
    previous_status TEXT NOT NULL,
    new_status TEXT NOT NULL,
    rationale TEXT NOT NULL,
    reviewed_at TEXT NOT NULL
);

CREATE TABLE weight_verifications (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_id TEXT NOT NULL UNIQUE REFERENCES inspections(id) ON DELETE CASCADE,
    declared_qty_value REAL NOT NULL CHECK (declared_qty_value > 0),
    declared_qty_unit TEXT NOT NULL,
    measured_weight_value REAL NOT NULL CHECK (measured_weight_value > 0),
    measured_unit TEXT NOT NULL,
    scale_identifier TEXT NOT NULL,
    evidence_image_rel_path TEXT,
    measured_at TEXT NOT NULL
);

-- 6. Seller Checks, Optional Sync Queue, Local Audit & PDF Reports
CREATE TABLE seller_label_checks (
    id TEXT PRIMARY KEY NOT NULL,
    seller_id TEXT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    check_type TEXT NOT NULL CHECK (check_type IN ('PRE_PRINT', 'RE_CHECK', 'LISTING')),
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    preliminary_score REAL CHECK (preliminary_score >= 0 AND preliminary_score <= 100),
    findings_json TEXT NOT NULL,
    disclaimer_acknowledged INTEGER NOT NULL DEFAULT 1 CHECK (disclaimer_acknowledged IN (0, 1)),
    created_at TEXT NOT NULL
);

CREATE TABLE offline_sync_queue (
    id TEXT PRIMARY KEY NOT NULL,
    idempotency_key TEXT NOT NULL UNIQUE,
    user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    entity_type TEXT NOT NULL CHECK (entity_type IN ('INSPECTION', 'COMPLAINT', 'RULE_BUNDLE_REQUEST')),
    entity_id TEXT NOT NULL,
    payload_json TEXT NOT NULL,
    sync_status TEXT NOT NULL DEFAULT 'PENDING' CHECK (sync_status IN ('PENDING', 'SYNCING', 'SYNCED', 'FAILED')),
    retry_count INTEGER NOT NULL DEFAULT 0 CHECK (retry_count >= 0),
    error_message TEXT,
    local_created_at TEXT NOT NULL,
    server_synced_at TEXT
);

CREATE TABLE audit_logs (
    id TEXT PRIMARY KEY NOT NULL,
    actor_id TEXT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    actor_role TEXT NOT NULL,
    entity_type TEXT NOT NULL,
    entity_id TEXT NOT NULL,
    action TEXT NOT NULL,
    previous_state_json TEXT,
    new_state_json TEXT,
    created_at TEXT NOT NULL
);

CREATE TABLE report_records (
    id TEXT PRIMARY KEY NOT NULL,
    inspection_id TEXT NOT NULL REFERENCES inspections(id) ON DELETE CASCADE,
    generated_by TEXT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    local_pdf_path TEXT NOT NULL, -- App-private PDF path
    snapshot_sha256 TEXT NOT NULL CHECK (length(snapshot_sha256) = 64),
    generated_at TEXT NOT NULL
);

-- Indexed Queries for Mobile Performance
CREATE INDEX idx_inspections_inspector_created ON inspections(inspector_id, created_at DESC);
CREATE INDEX idx_inspections_status ON inspections(overall_status);
CREATE INDEX idx_rule_versions_effective ON legal_rule_versions(effective_from, effective_to, approval_status);
CREATE INDEX idx_complaints_status_priority ON complaints(current_status, priority);
CREATE INDEX idx_complaints_customer ON complaints(customer_id);
CREATE INDEX idx_validation_results_inspection ON validation_results(inspection_id);
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_type, entity_id, created_at DESC);
CREATE INDEX idx_offline_sync_status ON offline_sync_queue(sync_status, local_created_at);
