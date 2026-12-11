import { describe, it, expect } from 'vitest';
import {
  evaluateOcrField,
  evaluateRule26Exemption,
  evaluateSellerPrePrint,
  validateConsumerCare,
  validateManufacturer,
  validateMrpAndDate,
  validateNetQuantity,
} from './validation';

describe('PackSure AI Reusable Validation Engine', () => {
  it('rejects zero quantity ("0 g") and negative quantity ("-5 g")', () => {
    const zero = validateNetQuantity('0 g', 100);
    expect(zero.status).toBe('Possible Violation');

    const neg = validateNetQuantity('-5 g', 100);
    expect(neg.status).toBe('Possible Violation');
  });

  it('rejects invalid units ("200 gm", "200 xyz") and malformed quantities', () => {
    expect(validateNetQuantity('200 gm', 100).status).toBe('Possible Violation');
    expect(validateNetQuantity('200 xyz', 100).status).toBe('Possible Violation');
    expect(validateNetQuantity('abc', 100).status).toBe('Possible Violation');
  });

  it('passes valid standard SI net quantity ("200 g")', () => {
    const valid = validateNetQuantity('200 g', 100);
    expect(valid.status).toBe('Passed');
  });

  it('rejects missing or placeholder mandatory declarations', () => {
    expect(validateManufacturer('', 100).status).toBe('Possible Violation');
    expect(validateManufacturer('N/A', 100).status).toBe('Possible Violation');
    expect(validateConsumerCare('', 100).status).toBe('Possible Violation');
    expect(validateMrpAndDate('₹0', 100).status).toBe('Possible Violation');
  });

  it('keeps low-confidence OCR (< 75%) as Unable to Verify', () => {
    expect(validateNetQuantity('200 g', 62).status).toBe('Unable to Verify');
    expect(validateConsumerCare('1800-111-2222', 60).status).toBe('Unable to Verify');
    const field = evaluateOcrField({
      id: 'care',
      label: 'Consumer Care',
      value: '1800-111-2222',
      confidence: 62,
      bbox: { x: 0, y: 0, w: 10, h: 10 },
      status: 'Unable to Verify',
    });
    expect(field.status).toBe('Unable to Verify');
  });

  it('evaluates Rule 26 dynamically by quantity, category, and version', () => {
    expect(evaluateRule26Exemption(200, 'g', 'Biscuits', 'v2024.2').status).toBe('Not Applicable');
    expect(evaluateRule26Exemption(5, 'g', 'Spices', 'v2024.2').status).toBe('Applicable (Demo)');
    expect(evaluateRule26Exemption(5, 'g', 'Biscuits', 'v2024.2').status).toBe('Unable to Verify');
    expect(evaluateRule26Exemption(0, 'g', 'Spices', 'v2024.2').status).toBe('Unable to Verify');
  });

  it('flags missing manufacturer and consumer-care in Seller Pre-Print Check', () => {
    const res = evaluateSellerPrePrint({
      productName: 'Test Biscuit',
      manufacturer: '',
      netQuantity: '200 g',
      mrp: '45',
      mfgDate: '10/2026',
      consumerCare: '',
      category: 'Biscuits',
    });
    expect(res.score).toBeLessThan(100);
    expect(res.failedChecks.map((f) => f.field)).toContain('Manufacturer / Packer');
    expect(res.failedChecks.map((f) => f.field)).toContain('Consumer Care Details');
    expect(res.isOfficialCertification).toBe(false);
  });
});
