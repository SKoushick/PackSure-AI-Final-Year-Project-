# PackSure AI (SIH26034) — Security, Privacy & RBAC Design

**Phase:** Phase 3 Security Architecture (To be enforced in Phase 7 FastAPI implementation)

---

## 1. Authentication & Password Security

- **JWT Tokens:** Short-lived Access Token (`15–30 min`, `HS256`/`RS256` signed with server secret) + Refresh Token (`7 days`, stored hashed in DB/revocation list for `POST /auth/logout`).
- **Claims:** `sub` (user UUID), `roles` (`['INSPECTOR' | 'CUSTOMER' | 'SELLER' | 'ADMIN']`), `iat`, `exp`, `jti`.
- **Password Hashing:** `bcrypt` (via `passlib` / `bcrypt` with cost factor `>= 12`); plaintext passwords are never logged or returned.

## 2. Server-Side Role-Based Access Control (RBAC)

- Frontend role tabs are **UX navigation only**; every FastAPI route enforces `require_roles(...)` dependency injection on the server.
- **Role Isolation Matrix:**
  - `INSPECTOR`: Full access to `/inspections/**`, `/complaints/{id}/status`, `/audit-logs`, `/rules/versions`.
  - `CUSTOMER`: Access to `/customer/verify`, `/products/**`, `POST /complaints`, `GET /complaints` (filtered strictly to `customer_id == current_user.id`). Calling any `/inspections/**` or `PATCH /complaints/{id}/status` returns **`HTTP 403 Forbidden`**.
  - `SELLER`: Access to `/seller/**`, `/rules/versions`. Calling Inspector or other Seller records returns **`HTTP 403 Forbidden`**.

## 3. Input Validation, Image Upload & Rate Limiting

- **Schema Validation:** Strict Pydantic v2 models rejecting unexpected fields and invalid numeric bounds (e.g., `<= 0` MRP/weight).
- **Secure Image Uploads:**
  - Allowed MIME/magic bytes: `image/jpeg`, `image/png`, `image/webp` only (verified via `python-magic`/Pillow header inspection, not filename extension).
  - Max file size: `10 MB` per panel image; EXIF GPS stripped unless explicit complaint consent is granted.
  - Stored with randomized UUID keys in Object Storage (never served from executable web roots).
- **Rate Limiting:** `slowapi` / Redis-backed or in-memory sliding-window limits: `5 req/min` on `/auth/login`, `30 req/min` on `/ocr` & `/upload`.

## 4. Secrets, PII & Evidence Access Control

- **Secrets Management:** All DB URLs, JWT secrets, and storage keys loaded via `.env` / environment variables; `.env` is gitignored and `.env.example` provides placeholders only.
- **PII Protection:** Customer phone/email/location are masked in general analytics and excluded from Seller views; GPS coordinates on complaints require explicit user consent.
- **Evidence Access:** Inspection images and ReportLab PDFs are accessed via short-lived signed URLs or authenticated proxy endpoints checking `INSPECTOR` role.
