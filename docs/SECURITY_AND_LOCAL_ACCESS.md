# PackSure AI (SIH26034) — Local Access, Device Security & Optional Cloud Auth

**Principle:** Distinguish clearly between local demo role switching and authenticated inspector identity.

---

## 1. Four Access Modes (Explicitly Distinguished)

| Access Mode | Mechanism | Authority & Trust Boundary |
|---|---|---|
| **Local Demo Role Selection** | `local_roles.access_mode = 'LOCAL_DEMO'` | Allows academic/SIH evaluators to switch between Inspector, Customer, and Seller locally. **Does NOT establish government inspector identity or statutory authority.** |
| **Device-Protected Inspector Access** | Local 6-digit PIN hash (`pin_hash`) + Android Biometrics (`local_auth`) | Protects local inspection records, evidence photos, and audit logs on a shared or field device from casual tampering. |
| **Optional Cloud-Authenticated Inspector** | FastAPI JWT (`access_token` + `refresh_token`) stored in `flutter_secure_storage` | Server-verified `INSPECTOR` role claim required before syncing inspections or triaging remote complaints on optional cloud backend. |
| **Server-Side RBAC (Optional Backend)** | FastAPI `require_roles(...)` decorators | Enforces `HTTP 403 Forbidden` if a Customer/Seller token calls Inspector APIs. |

---

## 2. On-Device Security Controls

1. **Android Secure Storage:** `flutter_secure_storage` (backed by Android Keystore / EncryptedSharedPreferences) stores JWT tokens and local encryption keys—never `SharedPreferences` in plaintext.
2. **Application-Private File Storage:** Captured package images (`FRONT`, `BACK`, `SIDE`) and generated PDF reports are stored in `getApplicationSupportDirectory()`, inaccessible to other unprivileged Android apps.
3. **Database Protection:** SQLite (`PRAGMA foreign_keys = ON`) with optional SQLCipher encryption (`sqlcipher_flutter_libs`) if sensitive field cases require at-rest DB encryption.
4. **Input Validation & Secure File Handling:** Strict Dart validation on quantities/MRPs/dates; image size limits (`<= 10 MB`), MIME/magic-byte checks, and EXIF GPS stripping unless explicit complaint geo-tag consent is granted.
5. **Local Audit Logs & Export Controls:** Every OCR edit, Inspector override, and PDF export appends an immutable row to `audit_logs`; PDF share sheets warn before exporting evidence externally.
6. **Privacy & Retention:** Auto-purge synced `offline_sync_queue` payloads after 90 days; Customer PII is masked in Seller views.
