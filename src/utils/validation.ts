import { LEGAL_RULES_DEMO } from '../data/mockData';
import {
  LegalRuleRecord,
  OcrField,
  ProductCategory,
  ValidationStatus,
} from '../types';

export interface FieldValidationResult {
  status: ValidationStatus;
  reason: string;
}

const LOW_CONFIDENCE_THRESHOLD = 75;
const PLACEHOLDER_VALUES = new Set(['n/a', 'na', 'none', 'nil', 'unknown', 'test', '-', '--']);

/**
 * Low-confidence OCR must remain "Unable to Verify" until reviewed.
 */
function hasLowConfidence(confidence?: number): boolean {
  return confidence !== undefined && confidence < LOW_CONFIDENCE_THRESHOLD;
}

export function validateNetQuantity(rawValue: string, confidence?: number): FieldValidationResult {
  if (hasLowConfidence(confidence)) {
    return {
      status: 'Unable to Verify',
      reason: `Low OCR confidence (${confidence}%). Cannot confirm compliance or violation without clearer image or review.`,
    };
  }

  const trimmed = rawValue.trim();
  if (!trimmed || PLACEHOLDER_VALUES.has(trimmed.toLowerCase())) {
    return {
      status: 'Possible Violation',
      reason: 'Net quantity declaration is missing or empty.',
    };
  }

  // Extract leading numeric quantity + unit (ignoring optional parenthetical dual declaration like "1 L (910 g)")
  const primaryPart = trimmed.split('(')[0].trim();
  const match = primaryPart.match(/^(-?\d+(?:\.\d+)?)\s*([a-zA-Z]+)$/);
  if (!match) {
    return {
      status: 'Possible Violation',
      reason: `Malformed net quantity "${trimmed}". Expected a positive number followed by a standard SI unit (g, kg, ml, L).`,
    };
  }

  const numeric = Number(match[1]);
  const unit = match[2];

  if (!Number.isFinite(numeric) || numeric <= 0) {
    return {
      status: 'Possible Violation',
      reason: `Invalid net quantity value (${numeric}). Net quantity must be greater than zero.`,
    };
  }

  const standardUnits = new Set(['g', 'kg', 'ml', 'l', 'L']);
  if (!standardUnits.has(unit)) {
    return {
      status: 'Possible Violation',
      reason: `Non-standard unit abbreviation "${unit}" detected. Use standard SI symbol (g, kg, ml, L).`,
    };
  }

  return {
    status: 'Passed',
    reason: `Valid positive quantity (${numeric} ${unit}) in standard SI unit.`,
  };
}

export function validateManufacturer(rawValue: string, confidence?: number): FieldValidationResult {
  if (hasLowConfidence(confidence)) {
    return {
      status: 'Unable to Verify',
      reason: `Low OCR confidence (${confidence}%). Manufacturer details require visual verification.`,
    };
  }

  const trimmed = rawValue.trim();
  if (!trimmed || PLACEHOLDER_VALUES.has(trimmed.toLowerCase())) {
    return {
      status: 'Possible Violation',
      reason: 'Manufacturer / packer / importer name and address is missing.',
    };
  }

  if (trimmed.length < 10 || !/[a-zA-Z]{3,}/.test(trimmed)) {
    return {
      status: 'Possible Violation',
      reason: 'Manufacturer / packer declaration appears incomplete; full name and postal address required.',
    };
  }

  return {
    status: 'Passed',
    reason: 'Name and address of manufacturer/packer detected.',
  };
}

export function validateConsumerCare(rawValue: string, confidence?: number): FieldValidationResult {
  if (hasLowConfidence(confidence)) {
    return {
      status: 'Unable to Verify',
      reason: `Low OCR confidence (${confidence}%). Consumer care details cannot be verified reliably.`,
    };
  }

  const trimmed = rawValue.trim();
  if (!trimmed || PLACEHOLDER_VALUES.has(trimmed.toLowerCase())) {
    return {
      status: 'Possible Violation',
      reason: 'Consumer care contact details are missing.',
    };
  }

  const hasPhone = /\d{7,}/.test(trimmed.replace(/[-\s]/g, ''));
  const hasEmail = /@/.test(trimmed);
  if (!hasPhone && !hasEmail) {
    return {
      status: 'Possible Violation',
      reason: 'Consumer care declaration lacks a valid telephone number or email address.',
    };
  }

  return {
    status: 'Passed',
    reason: 'Consumer care contact details verified.',
  };
}

export function validateMrpAndDate(rawValue: string, confidence?: number): FieldValidationResult {
  if (hasLowConfidence(confidence)) {
    return {
      status: 'Unable to Verify',
      reason: `Low OCR confidence (${confidence}%). MRP and packing date require visual verification.`,
    };
  }

  const trimmed = rawValue.trim();
  if (!trimmed || PLACEHOLDER_VALUES.has(trimmed.toLowerCase())) {
    return {
      status: 'Possible Violation',
      reason: 'MRP and packing date declaration is missing.',
    };
  }

  const priceMatch = trimmed.match(/(?:₹|rs\.?|inr)\s*(-?\d+(?:\.\d+)?)/i) ?? trimmed.match(/^(-?\d+(?:\.\d+)?)$/);
  if (!priceMatch) {
    return {
      status: 'Possible Violation',
      reason: 'Valid MRP amount (₹) not found in declaration.',
    };
  }

  const price = Number(priceMatch[1]);
  if (!Number.isFinite(price) || price <= 0) {
    return {
      status: 'Possible Violation',
      reason: `Invalid MRP value (₹${price}). MRP must be greater than zero.`,
    };
  }

  const hasDate = /\b(0?[1-9]|1[0-2])\/\d{4}\b/.test(trimmed) || /\bpkd\b/i.test(trimmed);
  if (!hasDate) {
    return {
      status: 'Needs Manual Review',
      reason: 'Positive MRP detected, but month/year of packing (MM/YYYY) was not found.',
    };
  }

  return {
    status: 'Passed',
    reason: 'Valid MRP and month/year of packing detected.',
  };
}

/**
 * Re-evaluates an OCR field using the reusable rule validators.
 * Never auto-confirms a legal violation or compliance on its own.
 */
export function evaluateOcrField(field: OcrField): OcrField {
  const effectiveConf = field.edited ? 100 : field.confidence;
  let result: FieldValidationResult;

  switch (field.id) {
    case 'net_qty':
      result = validateNetQuantity(field.value, effectiveConf);
      break;
    case 'mfg':
      result = validateManufacturer(field.value, effectiveConf);
      break;
    case 'care':
      result = validateConsumerCare(field.value, effectiveConf);
      break;
    case 'mrp':
      result = validateMrpAndDate(field.value, effectiveConf);
      break;
    default:
      result = { status: field.status, reason: field.reason ?? '' };
  }

  return {
    ...field,
    confidence: effectiveConf,
    status: result.status,
    reason: result.reason,
  };
}

export interface Rule26Evaluation {
  status: 'Applicable (Demo)' | 'Not Applicable' | 'Unable to Verify';
  explanation: string;
  ruleVersion: string;
  isDemoData: true;
}

/**
 * Configurable Rule 26 small-package exemption check (Demo).
 * Never invents legal conditions; returns "Unable to Verify" when category applicability is unverified.
 */
export function evaluateRule26Exemption(
  qtyValue: number,
  qtyUnit: 'g' | 'ml' | 'kg' | 'L',
  category: ProductCategory,
  ruleVersion: string,
  rules: LegalRuleRecord[] = LEGAL_RULES_DEMO
): Rule26Evaluation {
  const rule26 = rules.find((r) => r.ruleId === 'LM-PCR-2011-R26');
  if (!rule26) {
    return {
      status: 'Unable to Verify',
      explanation: 'Rule 26 record not found in active demo rule bundle.',
      ruleVersion,
      isDemoData: true,
    };
  }

  if (!Number.isFinite(qtyValue) || qtyValue <= 0) {
    return {
      status: 'Unable to Verify',
      explanation: 'Cannot evaluate Rule 26 exemption because declared net quantity is invalid or missing.',
      ruleVersion,
      isDemoData: true,
    };
  }

  const normalizedSmallUnits =
    qtyUnit === 'kg' || qtyUnit === 'L' ? qtyValue * 1000 : qtyValue;

  if (normalizedSmallUnits > 10) {
    return {
      status: 'Not Applicable',
      explanation: `Demo Rule 26 threshold is ≤ 10g / 10ml. Declared quantity (${qtyValue} ${qtyUnit}) exceeds threshold.`,
      ruleVersion,
      isDemoData: true,
    };
  }

  if (rule26.categories.includes(category)) {
    return {
      status: 'Applicable (Demo)',
      explanation: `Declared quantity (${qtyValue} ${qtyUnit}) is ≤ 10g/10ml and "${category}" is listed in Demo Rule 26.`,
      ruleVersion,
      isDemoData: true,
    };
  }

  return {
    status: 'Unable to Verify',
    explanation: `Quantity (${qtyValue} ${qtyUnit}) is ≤ 10g/10ml, but "${category}" exemption applicability is unverified in Demo Rule 26.`,
    ruleVersion,
    isDemoData: true,
  };
}

export interface SellerPrePrintInput {
  productName: string;
  manufacturer: string;
  netQuantity: string;
  mrp: string;
  mfgDate: string;
  consumerCare: string;
  category: ProductCategory;
  ruleVersion?: string;
}

export interface SellerCheckItem {
  field: string;
  status: 'Passed' | 'Failed' | 'Unverified';
  message: string;
  suggestion?: string;
  ruleId: string;
}

export interface SellerPrePrintResult {
  score: number;
  passedChecks: SellerCheckItem[];
  failedChecks: SellerCheckItem[];
  unverifiedChecks: SellerCheckItem[];
  isOfficialCertification: false;
  isDemoData: true;
}

export function evaluateSellerPrePrint(input: SellerPrePrintInput): SellerPrePrintResult {
  const items: SellerCheckItem[] = [];

  // 1. Product Name
  if (!input.productName.trim()) {
    items.push({
      field: 'Product Name',
      status: 'Failed',
      message: 'Product name is missing.',
      suggestion: 'Add generic/common commodity name on the Principal Display Panel.',
      ruleId: 'LM-PCR-2011-R6(1)(b) (Demo)',
    });
  } else {
    items.push({
      field: 'Product Name',
      status: 'Passed',
      message: `Product name "${input.productName.trim()}" provided.`,
      ruleId: 'LM-PCR-2011-R6(1)(b) (Demo)',
    });
  }

  // 2. Manufacturer / Packer / Importer
  const mfgRes = validateManufacturer(input.manufacturer, 100);
  items.push({
    field: 'Manufacturer / Packer',
    status: mfgRes.status === 'Passed' ? 'Passed' : 'Failed',
    message: mfgRes.reason,
    suggestion: mfgRes.status === 'Passed' ? undefined : 'Include full legal name and complete postal address with PIN code.',
    ruleId: 'LM-PCR-2011-R6(1)(a) (Demo)',
  });

  // 3. Net Quantity & Unit
  const qtyRes = validateNetQuantity(input.netQuantity, 100);
  items.push({
    field: 'Net Quantity & Unit',
    status: qtyRes.status === 'Passed' ? 'Passed' : 'Failed',
    message: qtyRes.reason,
    suggestion: qtyRes.status === 'Passed' ? undefined : 'Use positive numeric value with standard SI unit (g, kg, ml, L).',
    ruleId: 'LM-PCR-2011-R6(1)(c) (Demo)',
  });

  // 4. MRP
  const mrpNum = Number(input.mrp);
  if (!input.mrp.trim() || !Number.isFinite(mrpNum) || mrpNum <= 0) {
    items.push({
      field: 'Maximum Retail Price (MRP)',
      status: 'Failed',
      message: 'MRP must be a valid positive number.',
      suggestion: 'Display "MRP ₹<amount> (Inclusive of all taxes)".',
      ruleId: 'LM-PCR-2011-R6(1)(e) (Demo)',
    });
  } else {
    items.push({
      field: 'Maximum Retail Price (MRP)',
      status: 'Passed',
      message: `Positive MRP ₹${mrpNum.toFixed(2)} entered.`,
      ruleId: 'LM-PCR-2011-R6(1)(e) (Demo)',
    });
  }

  // 5. Date Declaration
  const dateTrimmed = input.mfgDate.trim();
  const validDate = /^(0?[1-9]|1[0-2])\/\d{4}$/.test(dateTrimmed);
  if (!validDate) {
    items.push({
      field: 'Packing / Mfg Date',
      status: 'Failed',
      message: 'Month/Year of packing (MM/YYYY) is missing or malformed.',
      suggestion: 'Format packing date clearly as MM/YYYY (e.g., 10/2026).',
      ruleId: 'LM-PCR-2011-R6(1)(e) (Demo)',
    });
  } else {
    items.push({
      field: 'Packing / Mfg Date',
      status: 'Passed',
      message: `Packing date ${dateTrimmed} formatted as MM/YYYY.`,
      ruleId: 'LM-PCR-2011-R6(1)(e) (Demo)',
    });
  }

  // 6. Consumer Care
  const careRes = validateConsumerCare(input.consumerCare, 100);
  items.push({
    field: 'Consumer Care Details',
    status: careRes.status === 'Passed' ? 'Passed' : 'Failed',
    message: careRes.reason,
    suggestion: careRes.status === 'Passed' ? undefined : 'Include reachable toll-free/phone number and email address.',
    ruleId: 'LM-PCR-2011-R6(2) (Demo)',
  });

  // 7. Category-specific Rule 26 / Print-Font Sizing (Unverified in Pre-Print Prototype)
  items.push({
    field: 'PDP Font Size & Print Contrast',
    status: 'Unverified',
    message: `Physical font height & print contrast for "${input.category}" cannot be verified from text metadata alone (Demo).`,
    ruleId: 'LM-PCR-2011-R7 (Demo)',
  });

  const passedChecks = items.filter((i) => i.status === 'Passed');
  const failedChecks = items.filter((i) => i.status === 'Failed');
  const unverifiedChecks = items.filter((i) => i.status === 'Unverified');

  const verifiableTotal = passedChecks.length + failedChecks.length;
  const score = verifiableTotal === 0 ? 0 : Math.round((passedChecks.length / verifiableTotal) * 100);

  return {
    score,
    passedChecks,
    failedChecks,
    unverifiedChecks,
    isOfficialCertification: false,
    isDemoData: true,
  };
}
