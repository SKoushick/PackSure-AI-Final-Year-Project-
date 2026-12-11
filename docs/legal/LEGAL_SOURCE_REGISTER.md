# PackSure AI — Legal Source Register (Phase 6A Final Closure)

**Last Updated:** 12 December 2026  
**Note on Direct PDF Inspection:** All 2025–2026 Gazette URLs on `consumeraffairs.gov.in` returned an HTML portal wrapper (`<!DOCTYPE html>`) rather than raw `%PDF-` binaries when queried via `curl`. Therefore, 2025–2026 notifications remain `PENDING_VERIFICATION` or `CONFLICTING_SOURCES` for exact page/paragraph citations until downloaded via browser.

| Source ID | Notification / Document | Authority | Published Date | Effective Date | Official URL / Portal | Page / Para Inspected | Verification Status |
|---|---|---|---|---|---|---|---|
| **LSR-01** | Legal Metrology Act, 2009 (Act 1 of 2010) | Parliament / IndiaCode | 13 Jan 2010 | 1 Apr 2011 | `https://www.indiacode.nic.in/handle/123456789/2043` | ss. 3–5, 18, 36 | `VERIFIED` |
| **LSR-02** | LM (Packaged Commodities) Rules, 2011 (Principal Rules) | DoCA | 7 Mar 2011 | 1 Apr 2011 | `https://consumeraffairs.gov.in/organisation-and-units/division/legal-metrology/legal-metrology-act-and-rules` | Rules 2(e), 3, 6(1)–(2), 7–8, 18, 22, 26(a)–(c), First Sch. Table-I | `VERIFIED` |
| **LSR-03** | LM (PC) Amendment Rules, 2017 — `G.S.R. 629(E)` | DoCA / Gazette | 23 Jun 2017 | 1 Jan 2018 | `https://pib.gov.in` / DoCA Portal | Rule 6(10), dual MRP, Rule 7, Rule 26(d) omission | `VERIFIED` |
| **LSR-04** | LM (PC) Amendment Rules, 2021 — `G.S.R. 779(E)` | DoCA / Gazette | 2 Nov 2021 | 1 Oct 2022 | `https://pib.gov.in` / DoCA Portal | Rule 6(11) USP, Rule 5 & Sch. II omission | `VERIFIED` |
| **LSR-05** | LM (PC) Second Amendment Rules, 2022 — `G.S.R. 577(E)` | DoCA / Gazette | 14 Jul 2022 | 14 Jul 2022 (1 yr) | `https://pib.gov.in` / DoCA Portal | Electronics QR code window | `EXPIRED` |
| **LSR-06** | LM (PC) Amendment Rules, 2023 — `G.S.R. 722(E)` | DoCA / Gazette | 6 Oct 2023 | 1 Jan 2024 | `https://consumeraffairs.gov.in` | Multi/Group/Combo USP excl., Rule 26(f)–(g) | `VERIFIED` |
| **LSR-07** | LM (PC) Second (Amendment) Rules, 2025 — `G.S.R. 881(E)` | DoCA / Gazette | 2 Dec 2025 | 1 Feb 2026 *(reported)* | `https://consumeraffairs.gov.in` / `https://pib.gov.in` | *PDF binary not yet retrieved; page/para pending* | `PENDING_VERIFICATION` |
| **LSR-08** | LM (PC) Amendment Rules, 2026 — `G.S.R. 128(E)` | DoCA / Gazette | 13 Feb 2026 | *Originally 1 Jul 2026; modified by LSR-09* | `https://consumeraffairs.gov.in` | *PDF binary not yet retrieved; page/para pending* | `CONFLICTING_SOURCES` |
| **LSR-09** | LM (PC) Second Amendment Rules, 2026 — `G.S.R. 312(E)` | DoCA / Gazette | 27 Apr 2026 | 1 Jul 2027 *(reported)* | `https://consumeraffairs.gov.in` | *PDF binary not yet retrieved; page/para pending* | `PENDING_VERIFICATION` |
| **LSR-10** | LM (PC) Third Amendment Rules, 2026 — `G.S.R. 418(E)` | DoCA / Gazette | 29 May 2026 | 29 May 2026 *(reported)* | `https://consumeraffairs.gov.in/public/upload/files/the-legal-metrology-packaged-commodities-third-amendment-rules-2026-29-05-2026.pdf` | *Returned HTML wrapper; PDF binary not yet retrieved* | `PENDING_VERIFICATION` |
| **LSR-11** | LM (PC) Fourth Amendment Rules, 2026 — `G.S.R. 826(E)` | DoCA / Gazette | 21 Sep 2026 | 21 Sep 2026 *(reported)* | `https://consumeraffairs.gov.in` | *Conflicting summaries (mandatory vs. voluntary veg/non-veg dot); PDF binary pending* | `CONFLICTING_SOURCES` |
| **LSR-12** | Consolidated LM (PC) Rules, 2011 PDF & Fifth Schedule | DoCA / eGazette | — | — | `https://egazette.gov.in` | *Rule 26(e), Rule 6(1)(da) & Fifth Schedule PDF check pending* | `PENDING_VERIFICATION` |

---

### Phase 6D-1 Reconciliation Audit Note (12 December 2026)
- Direct `curl` PDF retrieval from `consumeraffairs.gov.in` returned an HTML portal wrapper (`145,707` bytes), and `egazette.gov.in` requires interactive browser session handling.
- All 5 notifications (`G.S.R. 881(E)`, `128(E)`, `312(E)`, `418(E)`, `826(E)`) plus `Rule 6(1)(da)`, `Rule 26(e)`, and `Fifth Schedule` remain `PENDING_VERIFICATION` or `CONFLICTING_SOURCES` and **inactive** in `VerifiedRuleCatalog`.
- See `docs/legal/PHASE_6D_1_GAZETTE_RECONCILIATION_REPORT.md` for the full reconciliation matrix.
