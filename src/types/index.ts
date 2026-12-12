export type UserRole = 'inspector' | 'customer' | 'seller';

export type AuthScreen = 'splash' | 'welcome' | 'login' | 'role-select';

export type ProductCategory =
  | 'Biscuits'
  | 'Snacks'
  | 'Beverages'
  | 'Edible Oils'
  | 'Dairy Products'
  | 'Spices'
  | 'Others';

export type PackageType = 'Pre-packed Retail Pouch' | 'Rigid Carton / Box' | 'PET Bottle / Jar' | 'Tin / Canister';

export type ValidationStatus =
  | 'Passed'
  | 'Possible Violation'
  | 'Not Applicable'
  | 'Unable to Verify'
  | 'Needs Manual Review';

export type RecordOrigin = 'AI Suggestion' | 'User Correction' | 'Inspector Confirmed';

export interface OcrField {
  id: string;
  label: string;
  value: string;
  confidence: number; // 0-100
  bbox: { x: number; y: number; w: number; h: number }; // % on package artwork
  status: ValidationStatus;
  ruleId?: string;
  reason?: string;
  edited?: boolean;
  origin?: RecordOrigin;
}

export interface AuditEntry {
  id: string;
  timestamp: string;
  actor: string;
  action: string;
  previousStatus?: string;
  newStatus?: string;
  note?: string;
}

export interface SampleProduct {
  id: string;
  name: string;
  brand: string;
  manufacturer: string;
  category: ProductCategory;
  packageType: PackageType;
  barcode: string;
  declaredQtyValue: number;
  declaredQtyUnit: 'g' | 'ml' | 'kg' | 'L';
  mrp: number;
  mfgDate: string;
  bestBefore: string;
  customerCare: string;
  batchNo: string;
  themeColor: string;
  accentColor: string;
  ocrFields: OcrField[];
  barcodeLinkedInfo: {
    gtinName: string;
    registeredBrand: string;
    registeredMrp: number;
    registeredQty: string;
  };
  riskScore: 'High' | 'Medium' | 'Low';
  riskReason: string;
}

export interface LegalRuleRecord {
  ruleId: string;
  title: string;
  amendment: string;
  version: string;
  effectiveDate: string;
  categories: string[];
  applicabilitySummary: string;
  sourceExcerpt: string;
  previousVersionSummary: string;
  isDemoSample: true;
}

export interface ComplaintRecord {
  id: string;
  productName: string;
  brand: string;
  category: ProductCategory;
  location: string;
  timestamp: string;
  reason: string;
  description: string;
  priority: 'High' | 'Medium' | 'Low';
  status: 'Submitted' | 'Received' | 'Assigned' | 'Under Review' | 'Inspection Initiated' | 'Resolved';
  assignedTo?: string;
  reporterName: string;
  productId: string;
}

export interface CaseRecord {
  inspectionId: string;
  productName: string;
  manufacturer: string;
  category: ProductCategory;
  date: string;
  findings: string;
  inspector: string;
  status: 'Confirmed Violation' | 'Compliant' | 'Pending Review' | 'Override - Compliant';
  ruleVersionUsed: string;
  ruleSnapshot?: LegalRuleRecord[];
  sourceComplaintId?: string;
  auditTrail?: AuditEntry[];
  previousConfirmedCases: number;
  actualWeight?: string;
  declaredWeight: string;
}

export interface OfflineQueueItem {
  id: string;
  productName: string;
  capturedAt: string;
  syncStatus: 'Pending Sync' | 'Failed Sync' | 'Synced';
  ruleVersionCached: string;
  errorNote?: string;
}

export type ConsumerLang = 'en' | 'hi' | 'ta';
