# PackSure AI (SIH26034) — AI, OCR & Legal Evaluation Plan

**Owner:** Member 2 (AI/OCR) & Member 3 (Legal Engine)  
**Scientific Integrity Rule:** All numeric targets below are **Proposed Planning Targets**. The **Achieved Result** column remains `TBD (Phase 9)` until measured on the held-out Test Set.

---

## 1. Evaluation Metrics & Formulas

1. **OCR Text Accuracy:**
   - **Character Error Rate (CER):** $(S + D + I) / N_{\text{chars}}$ on declaration text blocks.
   - **Word Error Rate (WER):** $(S_w + D_w + I_w) / N_{\text{words}}$ on declaration text blocks.
2. **Declaration Field Extraction:**
   - **Field Precision:** $\text{Correctly Extracted Fields} / \text{Total Extracted Fields}$
   - **Field Recall:** $\text{Correctly Extracted Fields} / \text{Total Ground-Truth Fields}$
   - **Field F1-Score:** Harmonic mean of Field Precision and Field Recall across `MRP`, `Net Qty`, `Dates`, `Manufacturer`, `Consumer Care`.
3. **Image Quality Gate (IQA):**
   - **IQA Reject Accuracy:** $\text{Correctly Rejected Negative Samples} / \text{Total Negative Quality Samples}$ (ensuring poor-quality images trigger retake rather than false legal violations).
4. **Legal Compliance Validation:**
   - **Compliance Precision, Recall, F1, False-Positive Rate (FPR), False-Negative Rate (FNR)** measured against `legal_ground_truth` on the held-out Test Set.

---

## 2. Proposed Targets vs. Achieved Baseline

| Domain | Metric | Proposed Target (Planning) | Achieved Result |
|---|---|---|---|
| **OCR** | Character Error Rate (CER) on clean panels | `<= 8.0%` *(Proposed)* | `TBD (Phase 9)` |
| **OCR** | Word Error Rate (WER) on clean panels | `<= 15.0%` *(Proposed)* | `TBD (Phase 9)` |
| **Field Parser** | Field Extraction Precision | `>= 90.0%` *(Proposed)* | `TBD (Phase 9)` |
| **Field Parser** | Field Extraction Recall | `>= 85.0%` *(Proposed)* | `TBD (Phase 9)` |
| **Field Parser** | Field Extraction F1-Score | `>= 87.5%` *(Proposed)* | `TBD (Phase 9)` |
| **Smart Camera IQA** | Reject Accuracy (Blur / Glare / Low Light) | `>= 92.0%` *(Proposed)* | `TBD (Phase 9)` |
| **Legal Engine** | Violation Detection Precision | `>= 92.0%` *(Proposed)* | `TBD (Phase 9)` |
| **Legal Engine** | Violation Detection Recall | `>= 95.0%` *(Proposed)* | `TBD (Phase 9)` |
| **Legal Engine** | False-Positive Rate (FPR) | `<= 5.0%` *(Proposed)* | `TBD (Phase 9)` |
| **Legal Engine** | False-Negative Rate (FNR) | `<= 5.0%` (`0%` on missing MRP) *(Proposed)* | `TBD (Phase 9)` |
| **Performance** | End-to-End Scan → IQA → OCR → Rule Latency | `<= 4.5 s (p95)` *(Proposed)* | `TBD (Phase 9)` |
