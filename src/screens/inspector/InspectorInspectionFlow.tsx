import React, { useState } from 'react';
import {
  AlertTriangle,
  Barcode,
  Camera,
  CheckCircle2,
  ChevronRight,
  Download,
  Edit3,
  FileText,
  HelpCircle,
  History,
  Image as ImageIcon,
  Info,
  RefreshCw,
  Scale,
  ShieldAlert,
  Sparkles,
  Trash2,
  Upload,
} from 'lucide-react';
import { MobileHeader, NativeDialog } from '../../components/MobileShell';
import { PackageArtwork } from '../../components/PackageArtwork';
import { LEGAL_RULES_DEMO, SAMPLE_PRODUCTS } from '../../data/mockData';
import {
  AuditEntry,
  LegalRuleRecord,
  OcrField,
  PackageType,
  ProductCategory,
  SampleProduct,
} from '../../types';
import { evaluateOcrField, evaluateRule26Exemption } from '../../utils/validation';

export type InspectionStep =
  | 'start'
  | 'camera'
  | 'ocr'
  | 'validation'
  | 'evidence'
  | 'weight'
  | 'report';

interface InspectorInspectionFlowProps {
  initialStep?: InspectionStep;
  initialProduct?: SampleProduct;
  sourceComplaintId?: string;
  isOffline: boolean;
  onExit: () => void;
  onSaveCase: (summary: {
    productName: string;
    manufacturer: string;
    category: ProductCategory;
    findings: string;
    status: 'Confirmed Violation' | 'Compliant' | 'Pending Review' | 'Override - Compliant';
    declaredWeight: string;
    actualWeight?: string;
    sourceComplaintId?: string;
    auditTrail: AuditEntry[];
    ruleSnapshot: LegalRuleRecord[];
  }) => void;
  onToast: (msg: string) => void;
}

const CATEGORIES: ProductCategory[] = [
  'Biscuits',
  'Snacks',
  'Beverages',
  'Edible Oils',
  'Dairy Products',
  'Spices',
  'Others',
];

const PACKAGE_TYPES: PackageType[] = [
  'Pre-packed Retail Pouch',
  'Rigid Carton / Box',
  'PET Bottle / Jar',
  'Tin / Canister',
];

const STEP_META: Record<InspectionStep, { label: string; pct: number }> = {
  start: { label: 'Step 1 of 7 • Package Setup', pct: 14 },
  camera: { label: 'Step 2 of 7 • Smart Camera Feedback', pct: 28 },
  ocr: { label: 'Step 3 of 7 • OCR Extraction', pct: 42 },
  validation: { label: 'Step 4 of 7 • Legal Validation', pct: 57 },
  evidence: { label: 'Step 5 of 7 • Evidence Review', pct: 72 },
  weight: { label: 'Step 6 of 7 • Weight Verification', pct: 86 },
  report: { label: 'Step 7 of 7 • Inspection Report', pct: 100 },
};

export const InspectorInspectionFlow: React.FC<InspectorInspectionFlowProps> = ({
  initialStep = 'start',
  initialProduct,
  sourceComplaintId,
  isOffline,
  onExit,
  onSaveCase,
  onToast,
}) => {
  const [step, setStep] = useState<InspectionStep>(initialStep);
  const [selectedProduct, setSelectedProduct] = useState<SampleProduct>(
    initialProduct ?? SAMPLE_PRODUCTS[0]
  );
  const [category, setCategory] = useState<ProductCategory>(
    (initialProduct ?? SAMPLE_PRODUCTS[0]).category
  );
  const [packageType, setPackageType] = useState<PackageType>(
    (initialProduct ?? SAMPLE_PRODUCTS[0]).packageType
  );
  const [productName, setProductName] = useState(
    (initialProduct ?? SAMPLE_PRODUCTS[0]).name
  );
  const [brandMfg, setBrandMfg] = useState(
    `${(initialProduct ?? SAMPLE_PRODUCTS[0]).brand} — ${(initialProduct ?? SAMPLE_PRODUCTS[0]).manufacturer}`
  );
  const [barcode, setBarcode] = useState((initialProduct ?? SAMPLE_PRODUCTS[0]).barcode);

  // Smart Camera Feedback state
  const [activeSide, setActiveSide] = useState<'front' | 'back' | 'side'>('side');
  const [capturedSides, setCapturedSides] = useState<{
    front: boolean;
    back: boolean;
    side: boolean;
  }>({ front: true, back: true, side: true });
  const [sideBlurry, setSideBlurry] = useState(true);
  const [glareActive, setGlareActive] = useState(false);
  const [processingOcr, setProcessingOcr] = useState(false);

  // OCR & Evidence state
  const [ocrFields, setOcrFields] = useState<OcrField[]>(
    (initialProduct ?? SAMPLE_PRODUCTS[0]).ocrFields
  );
  const [selectedFieldId, setSelectedFieldId] = useState<string>(
    (initialProduct ?? SAMPLE_PRODUCTS[0]).ocrFields.find((f) => f.status === 'Possible Violation')?.id ??
      (initialProduct ?? SAMPLE_PRODUCTS[0]).ocrFields[0].id
  );
  const [editingField, setEditingField] = useState<OcrField | null>(null);
  const [editValue, setEditValue] = useState('');
  const [inspectorNote, setInspectorNote] = useState('');
  const [inspectorDecision, setInspectorDecision] = useState<
    'Confirmed Violation' | 'Compliant' | 'Pending Review' | 'Override - Compliant'
  >('Pending Review');
  const [auditLog, setAuditLog] = useState<AuditEntry[]>([
    {
      id: 'aud-1',
      timestamp: '13:34',
      actor: 'PackSure AI Engine',
      action: 'Flagged "200 gm" net quantity notation under Rule 6(1)(c) (v2024.2)',
    },
    {
      id: 'aud-2',
      timestamp: '13:35',
      actor: 'PackSure AI Engine',
      action: 'Marked Consumer Care field "Unable to Verify" due to 62% OCR confidence',
    },
  ]);

  // Weight verification state
  const [actualWeight, setActualWeight] = useState('198.6');
  const [scaleId, setScaleId] = useState('Mettler-Cal-IND-402 (Verified 08/2026)');
  const [weightPhotoAttached, setWeightPhotoAttached] = useState(true);

  // Modals
  const [pdfOpen, setPdfOpen] = useState(false);
  const [overrideOpen, setOverrideOpen] = useState(false);
  const [overrideReason, setOverrideReason] = useState('');

  const handleSelectSample = (prod: SampleProduct) => {
    setSelectedProduct(prod);
    setCategory(prod.category);
    setPackageType(prod.packageType);
    setProductName(prod.name);
    setBrandMfg(`${prod.brand} — ${prod.manufacturer}`);
    setBarcode(prod.barcode);
    setOcrFields(prod.ocrFields);
    setSelectedFieldId(
      prod.ocrFields.find((f) => f.status === 'Possible Violation')?.id ?? prod.ocrFields[0].id
    );
    setActualWeight(String(prod.declaredQtyValue));
    onToast(`Loaded sample: ${prod.name}`);
  };

  const handleProcessPackage = () => {
    if (!capturedSides.front || !capturedSides.back) {
      onToast('Capture both Front and Back panels before processing.');
      return;
    }
    setProcessingOcr(true);
    setTimeout(() => {
      setProcessingOcr(false);
      setStep('ocr');
      onToast('OCR extraction & bounding boxes ready');
    }, 650);
  };

  const appendAudit = (
    action: string,
    note?: string,
    previousStatus?: string,
    newStatus?: string
  ) => {
    setAuditLog((prev) => [
      {
        id: `aud-${Date.now()}-${Math.floor(Math.random() * 1000)}`,
        timestamp: new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }),
        actor: 'Insp. R. Deshmukh',
        action,
        previousStatus,
        newStatus,
        note,
      },
      ...prev,
    ]);
  };

  const handleSaveFieldEdit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!editingField) return;
    const trimmed = editValue.trim();
    if (!trimmed) {
      onToast('Declaration cannot be empty');
      return;
    }

    const prevStatus = editingField.status;
    let computedNewStatus = prevStatus;

    setOcrFields((prev) =>
      prev.map((f) => {
        if (f.id !== editingField.id) return f;
        const updated = evaluateOcrField({
          ...f,
          value: trimmed,
          edited: true,
          confidence: 100,
          origin: 'User Correction',
        });
        computedNewStatus = updated.status;
        return updated;
      })
    );
    appendAudit(
      `Corrected OCR for "${editingField.label}"`,
      `New value: ${trimmed}`,
      prevStatus,
      computedNewStatus
    );
    onToast(`Updated ${editingField.label} (${computedNewStatus})`);
    setEditingField(null);
  };

  const selectedField = ocrFields.find((f) => f.id === selectedFieldId) ?? ocrFields[0];

  // Screen 3: Smart Camera Feedback (Full-Screen Dark Camera Experience)
  if (step === 'camera') {
    const completenessPct =
      (capturedSides.front ? 33 : 0) +
      (capturedSides.back ? 34 : 0) +
      (capturedSides.side && !sideBlurry && !glareActive ? 33 : capturedSides.side ? 15 : 0);

    return (
      <>
        <MobileHeader
          title="Smart Camera Feedback"
          subtitle="Guided Multi-Side Capture"
          onBack={() => setStep('start')}
          navy
          rightSlot={
            <span className="badge" style={{ background: 'rgba(255,255,255,0.14)', color: '#fff' }}>
              {completenessPct}% Ready
            </span>
          }
        />
        <div
          className="screen-body"
          style={{
            background: '#090D14',
            color: '#FFFFFF',
            display: 'flex',
            flexDirection: 'column',
            justifyContent: 'space-between',
            padding: '12px 14px 18px',
            gap: 10,
          }}
        >
          {/* Side Tabs */}
          <div className="grid-3">
            {(['front', 'back', 'side'] as const).map((s) => (
              <button
                key={s}
                type="button"
                onClick={() => setActiveSide(s)}
                style={{
                  padding: '7px 6px',
                  borderRadius: 10,
                  fontSize: 11.5,
                  fontWeight: 700,
                  textTransform: 'capitalize',
                  background: activeSide === s ? 'var(--teal-600)' : 'rgba(255,255,255,0.08)',
                  color: '#FFFFFF',
                  border: activeSide === s ? '1px solid #5EEAD4' : '1px solid rgba(255,255,255,0.1)',
                }}
              >
                {s} Panel {capturedSides[s] ? '✓' : ''}
              </button>
            ))}
          </div>

          {/* Camera Viewfinder with Alignment Frame */}
          <div style={{ position: 'relative' }}>
            <PackageArtwork
              product={selectedProduct}
              side={activeSide}
              blur={activeSide === 'side' && sideBlurry}
              glare={glareActive}
              height={215}
            />
            {/* Alignment Corners */}
            <div
              style={{
                position: 'absolute',
                inset: 10,
                border: `2px dashed ${
                  (activeSide === 'side' && sideBlurry) || glareActive
                    ? '#FBBF24'
                    : '#5EEAD4'
                }`,
                borderRadius: 12,
                pointerEvents: 'none',
              }}
            />
            <div
              style={{
                position: 'absolute',
                bottom: 16,
                left: 16,
                right: 16,
                background: 'rgba(9,13,20,0.82)',
                backdropFilter: 'blur(6px)',
                borderRadius: 8,
                padding: '6px 10px',
                fontSize: 11,
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'space-between',
              }}
            >
              <span>
                {activeSide === 'side' && sideBlurry
                  ? '⚠ Blur detected on side panel'
                  : glareActive
                  ? '⚠ Specular glare over MRP region'
                  : '✓ Text visibility optimal'}
              </span>
              <span className="mono" style={{ fontSize: 10, color: '#99F6E4' }}>
                SIMULATED CAM
              </span>
            </div>
          </div>

          {/* Real-time Quality Indicators + Interactive Demo Toggles */}
          <div
            style={{
              background: 'rgba(255,255,255,0.06)',
              borderRadius: 12,
              padding: 10,
              border: '1px solid rgba(255,255,255,0.1)',
              display: 'flex',
              flexDirection: 'column',
              gap: 6,
            }}
          >
            <div className="flex-between">
              <span style={{ fontSize: 11.5, fontWeight: 700, color: '#E2E8F0' }}>
                Dynamic Capture Checklist
              </span>
              <span style={{ fontSize: 10.5, color: '#99F6E4' }}>
                Image Completeness: {completenessPct}%
              </span>
            </div>

            <div style={{ fontSize: 11.5, display: 'flex', flexDirection: 'column', gap: 4 }}>
              <div style={{ color: capturedSides.front ? '#6EE7B7' : '#FCA5A5' }}>
                {capturedSides.front ? '✓' : '✕'} Front side captured.
              </div>
              <div style={{ color: capturedSides.back ? '#6EE7B7' : '#FCA5A5' }}>
                {capturedSides.back ? '✓' : '✕'} Back side captured.
              </div>
              <div style={{ color: sideBlurry ? '#FCD34D' : '#6EE7B7' }}>
                {sideBlurry ? '!' : '✓'}{' '}
                {sideBlurry
                  ? 'Side panel appears blurry.'
                  : 'Side panel text clarity verified.'}
              </div>
              <div style={{ color: sideBlurry || glareActive ? '#FCD34D' : '#6EE7B7' }}>
                {sideBlurry || glareActive ? '!' : '✓'}{' '}
                {sideBlurry || glareActive
                  ? 'Consumer-care section needs clearer image.'
                  : 'Consumer-care section readable.'}
              </div>
            </div>

            {(sideBlurry || glareActive) && (
              <div
                style={{
                  marginTop: 4,
                  background: 'rgba(217, 154, 37, 0.18)',
                  border: '1px solid rgba(251, 191, 36, 0.45)',
                  borderRadius: 8,
                  padding: '7px 9px',
                  fontSize: 11,
                  color: '#FDE68A',
                  lineHeight: 1.35,
                }}
              >
                “Retake the side-panel photo. Text clarity is insufficient for reliable extraction.”
              </div>
            )}
          </div>

          {/* Thumbnails + Retake/Delete + Glare/Blur test controls */}
          <div className="flex-between" style={{ gap: 8 }}>
            <div className="flex-row" style={{ gap: 6 }}>
              {(['front', 'back', 'side'] as const).map((s) => (
                <div
                  key={s}
                  style={{
                    width: 48,
                    height: 38,
                    borderRadius: 8,
                    background: capturedSides[s] ? '#1E293B' : 'rgba(255,255,255,0.04)',
                    border:
                      activeSide === s
                        ? '2px solid #5EEAD4'
                        : '1px solid rgba(255,255,255,0.18)',
                    display: 'flex',
                    flexDirection: 'column',
                    alignItems: 'center',
                    justifyContent: 'center',
                    fontSize: 9.5,
                    cursor: 'pointer',
                  }}
                  onClick={() => setActiveSide(s)}
                >
                  <span style={{ textTransform: 'uppercase', fontWeight: 700 }}>{s}</span>
                  <span style={{ color: capturedSides[s] ? '#5EEAD4' : '#94A3B8' }}>
                    {capturedSides[s] ? 'OK' : 'Missing'}
                  </span>
                </div>
              ))}
            </div>

            <div className="flex-row" style={{ gap: 6 }}>
              <button
                type="button"
                className="btn btn-sm"
                style={{ background: 'rgba(255,255,255,0.12)', color: '#fff' }}
                onClick={() => {
                  setSideBlurry(false);
                  setGlareActive(false);
                  setCapturedSides((p) => ({ ...p, [activeSide]: true }));
                  onToast(`Retook ${activeSide} panel clearly`);
                }}
              >
                <RefreshCw size={13} />
                Retake
              </button>
              <button
                type="button"
                className="btn btn-sm"
                style={{ background: 'rgba(200,75,75,0.28)', color: '#FCA5A5' }}
                aria-label="Delete selected side image"
                onClick={() => {
                  setCapturedSides((p) => ({ ...p, [activeSide]: false }));
                  onToast(`Removed ${activeSide} image`);
                }}
              >
                <Trash2 size={13} />
              </button>
            </div>
          </div>

          {/* Demo simulation toggles */}
          <div className="flex-row" style={{ gap: 6 }}>
            <button
              type="button"
              className="btn btn-sm"
              style={{
                flex: 1,
                background: sideBlurry ? 'rgba(251,191,36,0.2)' : 'rgba(255,255,255,0.08)',
                color: '#E2E8F0',
                fontSize: 11,
              }}
              onClick={() => setSideBlurry((v) => !v)}
            >
              {sideBlurry ? 'Fix Blur (Sim)' : 'Simulate Blur'}
            </button>
            <button
              type="button"
              className="btn btn-sm"
              style={{
                flex: 1,
                background: glareActive ? 'rgba(251,191,36,0.2)' : 'rgba(255,255,255,0.08)',
                color: '#E2E8F0',
                fontSize: 11,
              }}
              onClick={() => setGlareActive((v) => !v)}
            >
              {glareActive ? 'Clear Glare (Sim)' : 'Simulate Glare'}
            </button>
          </div>

          <button
            type="button"
            className="btn btn-teal btn-block"
            disabled={processingOcr}
            onClick={handleProcessPackage}
          >
            {processingOcr ? 'Running On-Device OCR...' : 'Process Package'}
          </button>
        </div>
      </>
    );
  }

  return (
    <>
      <MobileHeader
        title={
          step === 'start'
            ? 'Start New Inspection'
            : step === 'ocr'
            ? 'OCR Extraction'
            : step === 'validation'
            ? 'Legal Validation'
            : step === 'evidence'
            ? 'Evidence Violation Review'
            : step === 'weight'
            ? 'Weight Verification'
            : 'Inspection Report'
        }
        subtitle={selectedProduct.name}
        navy
        onBack={() => {
          const order: InspectionStep[] = [
            'start',
            'camera',
            'ocr',
            'validation',
            'evidence',
            'weight',
            'report',
          ];
          const idx = order.indexOf(step);
          if (idx <= 0) onExit();
          else setStep(order[idx - 1]);
        }}
      />

      <div className="step-progress">
        <div className="step-progress-meta">
          <span>{STEP_META[step].label}</span>
          <span>{STEP_META[step].pct}%</span>
        </div>
        <div className="step-progress-track">
          <div className="step-progress-fill" style={{ width: `${STEP_META[step].pct}%` }} />
        </div>
      </div>

      <div className="screen-body">
        <div className="page-pad">
          {/* SCREEN 2: START INSPECTION */}
          {step === 'start' && (
            <>
              <div className="card">
                <div className="text-xs fw-700 text-muted" style={{ marginBottom: 8 }}>
                  QUICK LOAD SAMPLE COMMODITY (DEMO)
                </div>
                <div style={{ display: 'flex', gap: 8, overflowX: 'auto', paddingBottom: 4 }}>
                  {SAMPLE_PRODUCTS.map((p) => (
                    <button
                      key={p.id}
                      type="button"
                      onClick={() => handleSelectSample(p)}
                      className="btn btn-sm"
                      style={{
                        flexShrink: 0,
                        background:
                          selectedProduct.id === p.id ? 'var(--navy-800)' : 'var(--surface-muted)',
                        color: selectedProduct.id === p.id ? '#fff' : 'var(--text-primary)',
                      }}
                    >
                      {p.brand} ({p.category})
                    </button>
                  ))}
                </div>
              </div>

              <div className="card" style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
                <div className="form-field">
                  <label className="form-label">Product Category</label>
                  <div style={{ display: 'flex', flexWrap: 'wrap', gap: 6 }}>
                    {CATEGORIES.map((cat) => (
                      <button
                        key={cat}
                        type="button"
                        onClick={() => setCategory(cat)}
                        style={{
                          padding: '6px 11px',
                          borderRadius: 99,
                          fontSize: 12,
                          fontWeight: 600,
                          background:
                            category === cat ? 'var(--teal-600)' : 'var(--surface-muted)',
                          color: category === cat ? '#fff' : 'var(--text-secondary)',
                        }}
                      >
                        {cat}
                      </button>
                    ))}
                  </div>
                </div>

                <div className="form-field">
                  <label htmlFor="insp-prod-name" className="form-label">Product Name</label>
                  <input
                    id="insp-prod-name"
                    className="form-input"
                    value={productName}
                    onChange={(e) => setProductName(e.target.value)}
                  />
                </div>

                <div className="form-field">
                  <label htmlFor="insp-brand" className="form-label">Brand / Manufacturer</label>
                  <input
                    id="insp-brand"
                    className="form-input"
                    value={brandMfg}
                    onChange={(e) => setBrandMfg(e.target.value)}
                  />
                </div>

                <div className="form-field">
                  <label htmlFor="insp-barcode" className="form-label">Barcode (GTIN / EAN-13)</label>
                  <div className="flex-row">
                    <input
                      id="insp-barcode"
                      className="form-input mono"
                      value={barcode}
                      onChange={(e) => setBarcode(e.target.value)}
                    />
                    <button
                      type="button"
                      className="btn btn-secondary"
                      onClick={() => onToast(`Scanned GTIN ${barcode}`)}
                      aria-label="Simulate barcode scan"
                    >
                      <Barcode size={18} />
                    </button>
                  </div>
                </div>

                <div className="form-field">
                  <label htmlFor="insp-pkg-type" className="form-label">Package Type</label>
                  <select
                    id="insp-pkg-type"
                    className="form-select"
                    value={packageType}
                    onChange={(e) => setPackageType(e.target.value as PackageType)}
                  >
                    {PACKAGE_TYPES.map((pt) => (
                      <option key={pt} value={pt}>{pt}</option>
                    ))}
                  </select>
                </div>
              </div>

              <div className="grid-2">
                <button
                  type="button"
                  className="btn btn-primary"
                  onClick={() => setStep('camera')}
                >
                  <Camera size={18} />
                  Camera Capture
                </button>
                <button
                  type="button"
                  className="btn btn-secondary"
                  onClick={() => {
                    onToast('Loaded sample gallery label images');
                    setStep('ocr');
                  }}
                >
                  <Upload size={18} />
                  Gallery Upload
                </button>
              </div>
            </>
          )}

          {/* SCREEN 4: OCR EXTRACTION */}
          {step === 'ocr' && (
            <>
              <div className="card" style={{ padding: 10 }}>
                <div className="flex-between" style={{ marginBottom: 8 }}>
                  <span className="text-xs fw-700">DETECTED REGIONS & BOUNDING BOXES</span>
                  <span className="badge badge-teal">Tap box to inspect</span>
                </div>
                <PackageArtwork
                  product={selectedProduct}
                  side="back"
                  showBoxes
                  highlightMode="ocr"
                  fields={ocrFields}
                  selectedFieldId={selectedFieldId}
                  onSelectField={(f) => setSelectedFieldId(f.id)}
                  height={235}
                />
              </div>

              <div className="section-header">
                <h2 className="section-title">Extracted Declarations</h2>
                <span className="text-xs text-muted">Tap Edit to fix OCR</span>
              </div>

              {ocrFields.map((field) => (
                <div
                  key={field.id}
                  className="card"
                  style={{
                    borderColor:
                      selectedFieldId === field.id ? 'var(--teal-600)' : 'var(--border)',
                    padding: 12,
                  }}
                  onClick={() => setSelectedFieldId(field.id)}
                >
                  <div className="flex-between" style={{ marginBottom: 4 }}>
                    <span className="text-xs fw-700 text-muted">{field.label}</span>
                    <div className="flex-row" style={{ gap: 6 }}>
                      {field.edited && <span className="badge badge-navy">Edited</span>}
                      <span
                        className={`badge ${
                          field.confidence >= 85
                            ? 'badge-success'
                            : field.confidence >= 70
                            ? 'badge-warning'
                            : 'badge-danger'
                        }`}
                      >
                        {field.confidence}% conf.
                      </span>
                    </div>
                  </div>
                  <div className="flex-between" style={{ alignItems: 'flex-start', gap: 10 }}>
                    <div className="text-sm fw-600" style={{ wordBreak: 'break-word' }}>
                      {field.value}
                    </div>
                    <button
                      type="button"
                      className="btn btn-sm btn-secondary"
                      onClick={(e) => {
                        e.stopPropagation();
                        setEditingField(field);
                        setEditValue(field.value);
                      }}
                    >
                      <Edit3 size={13} />
                      Edit
                    </button>
                  </div>
                </div>
              ))}

              <button
                type="button"
                className="btn btn-primary btn-block"
                onClick={() => setStep('validation')}
              >
                Run Context-Aware Legal Validation
                <ChevronRight size={18} />
              </button>
            </>
          )}

          {/* SCREEN 5: CONTEXT-AWARE LEGAL VALIDATION */}
          {step === 'validation' && (() => {
            const activeRuleVersion = isOffline ? 'v2024.1 (Cached)' : 'v2024.2';
            const netQtyField = ocrFields.find((f) => f.id === 'net_qty');
            const parsedQtyMatch = netQtyField?.value.match(/^(-?\d+(?:\.\d+)?)\s*(g|kg|ml|l|L)\b/i);
            const evalQty = parsedQtyMatch ? Number(parsedQtyMatch[1]) : selectedProduct.declaredQtyValue;
            const evalUnit = (parsedQtyMatch ? parsedQtyMatch[2] : selectedProduct.declaredQtyUnit) as 'g' | 'ml' | 'kg' | 'L';
            const rule26 = evaluateRule26Exemption(evalQty, evalUnit, category, activeRuleVersion);
            return (
            <>
              <div className="card" style={{ background: 'var(--navy-50)', borderColor: 'var(--navy-100)' }}>
                <div className="flex-between" style={{ marginBottom: 8 }}>
                  <span className="badge badge-navy">Rule Engine {activeRuleVersion}</span>
                  <span className="text-xs text-muted">Effective: 2024-04-01</span>
                </div>
                <div className="grid-2 text-xs" style={{ gap: 6 }}>
                  <div><span className="text-muted">Category:</span> <strong>{category}</strong></div>
                  <div><span className="text-muted">Package:</span> <strong>{packageType}</strong></div>
                  <div>
                    <span className="text-muted">Declared Qty:</span>{' '}
                    <strong>{evalQty} {evalUnit}</strong>
                  </div>
                  <div><span className="text-muted">Rule 26 (Demo):</span> <strong>{rule26.status}</strong></div>
                </div>
                {isOffline && (
                  <div className="badge badge-warning" style={{ marginTop: 8, whiteSpace: 'normal' }}>
                    ⚠ Offline Mode: Validated against cached rule bundle v2024.1
                  </div>
                )}
              </div>

              {ocrFields.map((field) => {
                const badgeClass =
                  field.status === 'Passed'
                    ? 'badge-success'
                    : field.status === 'Possible Violation'
                    ? 'badge-danger'
                    : field.status === 'Unable to Verify' || field.status === 'Needs Manual Review'
                    ? 'badge-warning'
                    : 'badge-muted';
                return (
                  <div key={field.id} className="card">
                    <div className="flex-between" style={{ marginBottom: 6 }}>
                      <span className="text-sm fw-700">{field.label}</span>
                      <div className="flex-row" style={{ gap: 4 }}>
                        <span className="badge badge-muted">{field.origin ?? 'AI Suggestion'}</span>
                        <span className={`badge ${badgeClass}`}>{field.status}</span>
                      </div>
                    </div>
                    <div className="text-xs mono text-muted" style={{ marginBottom: 4 }}>
                      {field.ruleId} (Sample Demo Clause)
                    </div>
                    <div className="text-xs" style={{ color: 'var(--text-secondary)', lineHeight: 1.45 }}>
                      {field.reason}
                    </div>
                  </div>
                );
              })}

              <div className="card" style={{ borderStyle: 'dashed' }}>
                <div className="flex-between">
                  <span className="text-sm fw-700">Rule 26 Small-Pack Exemption (Demo)</span>
                  <span
                    className={`badge ${
                      rule26.status === 'Applicable (Demo)'
                        ? 'badge-teal'
                        : rule26.status === 'Unable to Verify'
                        ? 'badge-warning'
                        : 'badge-muted'
                    }`}
                  >
                    {rule26.status}
                  </span>
                </div>
                <div className="text-xs text-muted" style={{ marginTop: 4 }}>
                  {rule26.explanation}
                </div>
              </div>

              <button
                type="button"
                className="btn btn-primary btn-block"
                onClick={() => setStep('evidence')}
              >
                Open Evidence-Based Violation Review
                <ChevronRight size={18} />
              </button>
            </>
            );
          })()}

          {/* SCREEN 7: EVIDENCE-BASED VIOLATION REVIEW (SIGNATURE SCREEN) */}
          {step === 'evidence' && (
            <>
              <div
                className="card"
                style={{
                  background: 'var(--teal-50)',
                  borderColor: 'var(--teal-100)',
                  padding: '10px 12px',
                  display: 'flex',
                  gap: 8,
                  alignItems: 'flex-start',
                }}
              >
                <Info size={16} color="var(--teal-700)" style={{ flexShrink: 0, marginTop: 2 }} />
                <div className="text-xs" style={{ color: 'var(--teal-700)' }}>
                  <strong>Evidentiary Safeguard:</strong> Low image quality or low OCR confidence is never treated as proof of a violation. Inspector confirmation is required.
                </div>
              </div>

              <div className="card" style={{ padding: 10 }}>
                <div className="flex-between" style={{ marginBottom: 8 }}>
                  <span className="text-xs fw-700">EVIDENCE REGION HIGHLIGHT</span>
                  <span className="badge badge-navy">Rule v2024.2</span>
                </div>
                <PackageArtwork
                  product={selectedProduct}
                  side="back"
                  showBoxes
                  highlightMode="violation"
                  fields={ocrFields}
                  selectedFieldId={selectedField.id}
                  onSelectField={(f) => setSelectedFieldId(f.id)}
                  height={225}
                />
              </div>

              <div className="card" style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                <div className="flex-between">
                  <span className="text-sm fw-700">{selectedField.label}</span>
                  <span
                    className={`badge ${
                      selectedField.status === 'Possible Violation'
                        ? 'badge-danger'
                        : selectedField.status === 'Passed'
                        ? 'badge-success'
                        : 'badge-warning'
                    }`}
                  >
                    {selectedField.status}
                  </span>
                </div>
                <div className="text-xs">
                  <strong>Extracted Declaration:</strong> {selectedField.value}
                </div>
                <div className="text-xs">
                  <strong>Rule Reference:</strong> <span className="mono">{selectedField.ruleId}</span> (v2024.2)
                </div>
                <div className="text-xs">
                  <strong>Evidence Location:</strong> Back Panel • Box ({selectedField.bbox.x}%, {selectedField.bbox.y}%) • OCR Confidence: <strong>{selectedField.confidence}%</strong>
                </div>
                <div className="text-xs text-muted">
                  <strong>Reason for Flagging:</strong> {selectedField.reason}
                </div>

                <div className="form-field" style={{ marginTop: 4 }}>
                  <label htmlFor="insp-note" className="form-label">Inspector Note</label>
                  <input
                    id="insp-note"
                    className="form-input"
                    placeholder="Add field observation..."
                    value={inspectorNote}
                    onChange={(e) => setInspectorNote(e.target.value)}
                  />
                </div>

                {/* Inspector Actions */}
                <div className="grid-2" style={{ marginTop: 4 }}>
                  <button
                    type="button"
                    className="btn btn-sm btn-danger"
                    onClick={() => {
                      const prev = inspectorDecision;
                      setInspectorDecision('Confirmed Violation');
                      setOcrFields((list) =>
                        list.map((f) =>
                          f.id === selectedField.id ? { ...f, origin: 'Inspector Confirmed' } : f
                        )
                      );
                      appendAudit(
                        'Confirmed Violation',
                        inspectorNote || selectedField.reason,
                        prev,
                        'Confirmed Violation'
                      );
                      onToast('Violation confirmed in audit log');
                    }}
                  >
                    <ShieldAlert size={14} />
                    Confirm
                  </button>
                  <button
                    type="button"
                    className="btn btn-sm btn-success"
                    onClick={() => {
                      const prev = inspectorDecision;
                      setInspectorDecision('Compliant');
                      setOcrFields((list) =>
                        list.map((f) =>
                          f.id === selectedField.id ? { ...f, origin: 'Inspector Confirmed' } : f
                        )
                      );
                      appendAudit(
                        'Marked Compliant',
                        inspectorNote || 'Verified visually',
                        prev,
                        'Compliant'
                      );
                      onToast('Marked Compliant');
                    }}
                  >
                    <CheckCircle2 size={14} />
                    Mark Compliant
                  </button>
                  <button
                    type="button"
                    className="btn btn-sm btn-secondary"
                    onClick={() => {
                      setEditingField(selectedField);
                      setEditValue(selectedField.value);
                    }}
                  >
                    <Edit3 size={14} />
                    Correct OCR
                  </button>
                  <button
                    type="button"
                    className="btn btn-sm btn-secondary"
                    onClick={() => setOverrideOpen(true)}
                  >
                    <HelpCircle size={14} />
                    Override
                  </button>
                </div>

                {inspectorNote.trim() && (
                  <button
                    type="button"
                    className="btn btn-sm btn-ghost"
                    onClick={() => {
                      appendAudit('Added Inspector Note', inspectorNote);
                      setInspectorNote('');
                      onToast('Note saved to audit history');
                    }}
                  >
                    + Save Note to Audit History
                  </button>
                )}
              </div>

              {/* Audit History */}
              <div className="card">
                <div className="flex-row" style={{ marginBottom: 8 }}>
                  <History size={15} color="var(--navy-800)" />
                  <span className="text-sm fw-700">Audit History</span>
                </div>
                <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                  {auditLog.map((item) => (
                    <div
                      key={item.id}
                      style={{
                        borderLeft: '2px solid var(--teal-600)',
                        paddingLeft: 10,
                        fontSize: 11.5,
                      }}
                    >
                      <div className="flex-between">
                        <strong>{item.actor}</strong>
                        <span className="text-muted mono">{item.timestamp}</span>
                      </div>
                      <div>{item.action}</div>
                      {item.previousStatus && item.newStatus && (
                        <div className="text-muted">
                          Status: {item.previousStatus} → <strong>{item.newStatus}</strong>
                        </div>
                      )}
                      {item.note && <div className="text-muted">Note: {item.note}</div>}
                    </div>
                  ))}
                </div>
              </div>

              <button
                type="button"
                className="btn btn-primary btn-block"
                onClick={() => setStep('weight')}
              >
                Proceed to Weight Verification
                <ChevronRight size={18} />
              </button>
            </>
          )}

          {/* SCREEN 8: WEIGHT VERIFICATION */}
          {step === 'weight' && (
            <>
              <div className="card" style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
                <div className="flex-between">
                  <span className="text-sm fw-700">Physical Weight Check</span>
                  <span className="badge badge-navy">Post-Label Step</span>
                </div>

                <div className="grid-2">
                  <div style={{ background: 'var(--surface-muted)', padding: 10, borderRadius: 10 }}>
                    <div className="text-xs text-muted">Declared Net Qty</div>
                    <div style={{ fontSize: 18, fontWeight: 800 }}>
                      {selectedProduct.declaredQtyValue} {selectedProduct.declaredQtyUnit}
                    </div>
                  </div>
                  <div style={{ background: 'var(--teal-50)', padding: 10, borderRadius: 10, border: '1px solid var(--teal-100)' }}>
                    <div className="text-xs text-muted">Actual Measured</div>
                    <div style={{ fontSize: 18, fontWeight: 800, color: 'var(--teal-700)' }}>
                      {actualWeight || '—'} {selectedProduct.declaredQtyUnit}
                    </div>
                  </div>
                </div>

                <div className="form-field">
                  <label htmlFor="actual-weight-input" className="form-label">
                    Enter Actual Measured Weight ({selectedProduct.declaredQtyUnit})
                  </label>
                  <input
                    id="actual-weight-input"
                    type="text"
                    inputMode="decimal"
                    className="form-input mono"
                    value={actualWeight}
                    onChange={(e) => setActualWeight(e.target.value)}
                  />
                </div>

                <div className="form-field">
                  <label htmlFor="scale-id" className="form-label">Verified Scale Details</label>
                  <input
                    id="scale-id"
                    className="form-input"
                    value={scaleId}
                    onChange={(e) => setScaleId(e.target.value)}
                  />
                </div>

                <div className="text-xs text-muted">
                  <strong>Measurement Timestamp:</strong> 11 Dec 2026, 13:39 IST
                </div>

                <div
                  className="flex-between"
                  style={{
                    background: 'var(--surface-muted)',
                    padding: 10,
                    borderRadius: 10,
                  }}
                >
                  <div className="flex-row">
                    <ImageIcon size={16} color="var(--navy-800)" />
                    <span className="text-xs fw-600">
                      {weightPhotoAttached ? 'Scale_Evidence_Photo.jpg attached' : 'No scale photo'}
                    </span>
                  </div>
                  <button
                    type="button"
                    className="btn btn-sm btn-secondary"
                    onClick={() => {
                      setWeightPhotoAttached(true);
                      onToast('Captured scale reading photo');
                    }}
                  >
                    Retake
                  </button>
                </div>

                <div
                  style={{
                    background: 'var(--warning-bg)',
                    border: '1px solid var(--warning-border)',
                    borderRadius: 10,
                    padding: 10,
                    fontSize: 11.5,
                    color: '#7C4D00',
                  }}
                >
                  {(() => {
                    const parsed = Number(actualWeight);
                    const valid = actualWeight.trim() !== '' && Number.isFinite(parsed) && parsed > 0;
                    if (!valid) {
                      return <strong>Enter a valid positive measured weight to compare.</strong>;
                    }
                    const diff = (parsed - selectedProduct.declaredQtyValue).toFixed(2);
                    return (
                      <>
                        <strong>Comparison Note:</strong> Observed difference is {diff}{' '}
                        {selectedProduct.declaredQtyUnit}. PackSure AI records the measurement without inventing legal tolerances or auto-classifying a weight difference as a violation.
                      </>
                    );
                  })()}
                </div>
              </div>

              <button
                type="button"
                className="btn btn-primary btn-block"
                onClick={() => {
                  const parsed = Number(actualWeight);
                  if (actualWeight.trim() === '' || !Number.isFinite(parsed) || parsed <= 0) {
                    onToast('Please enter a valid positive measured weight');
                    return;
                  }
                  onSaveCase({
                    productName,
                    manufacturer: selectedProduct.manufacturer,
                    category,
                    findings:
                      inspectorDecision === 'Confirmed Violation'
                        ? 'Confirmed label declaration issue under Rule 6(1)(c).'
                        : 'Inspection completed with weight verification.',
                    status: inspectorDecision,
                    declaredWeight: `${selectedProduct.declaredQtyValue} ${selectedProduct.declaredQtyUnit}`,
                    actualWeight: `${actualWeight} ${selectedProduct.declaredQtyUnit}`,
                    sourceComplaintId,
                    auditTrail: auditLog,
                    ruleSnapshot: LEGAL_RULES_DEMO.map((r) => ({ ...r })),
                  });
                  setStep('report');
                }}
              >
                Save Case & Generate Report
                <ChevronRight size={18} />
              </button>
            </>
          )}

          {/* SCREEN 13: INSPECTOR REPORTS */}
          {step === 'report' && (
            <>
              <div className="card" style={{ borderColor: 'var(--success-border)', background: 'var(--success-bg)' }}>
                <div className="flex-row" style={{ gap: 10 }}>
                  <CheckCircle2 size={22} color="var(--success)" />
                  <div>
                    <div className="text-sm fw-700" style={{ color: 'var(--success)' }}>
                      Case Saved to Inspection Registry
                    </div>
                    <div className="text-xs" style={{ color: 'var(--text-secondary)' }}>
                      Decision: <strong>{inspectorDecision}</strong> • Rule v2024.2
                    </div>
                  </div>
                </div>
              </div>

              <div className="card" style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                <div className="flex-between">
                  <span className="text-sm fw-700">Inspection Summary</span>
                  <span className="badge badge-navy mono">INS-2026-NEW</span>
                </div>
                <div className="text-xs"><strong>Product:</strong> {productName}</div>
                <div className="text-xs"><strong>Category:</strong> {category} ({packageType})</div>
                <div className="text-xs"><strong>Declared Net Qty:</strong> {selectedProduct.declaredQtyValue} {selectedProduct.declaredQtyUnit}</div>
                <div className="text-xs"><strong>Measured Weight:</strong> {actualWeight} {selectedProduct.declaredQtyUnit}</div>
                <div className="text-xs"><strong>Rule Version:</strong> LM-PCR 2011 (v2024.2)</div>
                <div className="text-xs"><strong>Inspector Decision:</strong> {inspectorDecision}</div>
              </div>

              <div className="grid-2">
                <button
                  type="button"
                  className="btn btn-secondary"
                  onClick={() => setPdfOpen(true)}
                >
                  <FileText size={16} />
                  Preview PDF
                </button>
                <button
                  type="button"
                  className="btn btn-teal"
                  onClick={() => onToast('Downloaded PackSure_Inspection_Report.pdf (Simulated)')}
                >
                  <Download size={16} />
                  Download PDF
                </button>
              </div>

              <button
                type="button"
                className="btn btn-primary btn-block"
                onClick={onExit}
              >
                Return to Inspector Home
              </button>
            </>
          )}
        </div>
      </div>

      {/* Edit OCR Modal */}
      <NativeDialog
        open={Boolean(editingField)}
        onClose={() => setEditingField(null)}
        title={`Edit ${editingField?.label ?? 'Field'}`}
        variant="sheet"
      >
        <form onSubmit={handleSaveFieldEdit} style={{ display: 'flex', flexDirection: 'column', gap: 14 }}>
          <div className="form-field">
            <label htmlFor="ocr-edit-val" className="form-label">Corrected Declaration Text</label>
            <textarea
              id="ocr-edit-val"
              className="form-textarea"
              value={editValue}
              onChange={(e) => setEditValue(e.target.value)}
              required
            />
          </div>
          <button type="submit" className="btn btn-primary btn-block">
            Save OCR Correction
          </button>
        </form>
      </NativeDialog>

      {/* Override Reason Modal */}
      <NativeDialog
        open={overrideOpen}
        onClose={() => setOverrideOpen(false)}
        title="Inspector Override"
        variant="modal"
      >
        <form
          onSubmit={(e) => {
            e.preventDefault();
            const prev = inspectorDecision;
            setInspectorDecision('Override - Compliant');
            setOcrFields((list) =>
              list.map((f) =>
                f.id === selectedField.id ? { ...f, origin: 'Inspector Confirmed' } : f
              )
            );
            appendAudit(
              'Inspector Override Applied',
              overrideReason,
              prev,
              'Override - Compliant'
            );
            setOverrideOpen(false);
            onToast('Override recorded in audit trail');
          }}
          style={{ display: 'flex', flexDirection: 'column', gap: 12 }}
        >
          <p className="text-xs text-muted" style={{ margin: 0 }}>
            Provide a justification for overriding the automated flag.
          </p>
          <div className="form-field">
            <label htmlFor="override-reason" className="form-label">Justification</label>
            <textarea
              id="override-reason"
              className="form-textarea"
              value={overrideReason}
              onChange={(e) => setOverrideReason(e.target.value)}
              placeholder="e.g., Physical label clearly shows compliant unit upon close inspection."
              required
            />
          </div>
          <button type="submit" className="btn btn-primary btn-block">
            Confirm Override
          </button>
        </form>
      </NativeDialog>

      {/* PDF Preview Modal */}
      <NativeDialog
        open={pdfOpen}
        onClose={() => setPdfOpen(false)}
        title="PDF Report Preview"
        variant="sheet"
      >
        <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
          <div
            style={{
              background: '#FFFFFF',
              border: '1px solid var(--border-strong)',
              borderRadius: 12,
              padding: 14,
              fontSize: 11.5,
              lineHeight: 1.5,
            }}
          >
            <div style={{ borderBottom: '2px solid var(--navy-800)', paddingBottom: 8, marginBottom: 8 }}>
              <div style={{ fontWeight: 800, fontSize: 13, color: 'var(--navy-800)' }}>
                PACKSURE AI — OFFICIAL FIELD INSPECTION REPORT (DEMO)
              </div>
              <div className="text-muted">Legal Metrology (Packaged Commodities) Rules, 2011</div>
            </div>
            <div><strong>Product:</strong> {productName}</div>
            <div><strong>Manufacturer:</strong> {selectedProduct.manufacturer}</div>
            <div><strong>Declared Qty:</strong> {selectedProduct.declaredQtyValue} {selectedProduct.declaredQtyUnit}</div>
            <div><strong>Measured Weight:</strong> {actualWeight} {selectedProduct.declaredQtyUnit}</div>
            <div><strong>Scale:</strong> {scaleId}</div>
            <div><strong>Rule Version:</strong> v2024.2</div>
            <div><strong>Decision:</strong> {inspectorDecision}</div>
            <div><strong>Inspector:</strong> Insp. R. Deshmukh</div>
          </div>
          <button
            type="button"
            className="btn btn-primary btn-block"
            onClick={() => {
              setPdfOpen(false);
              onToast('PDF Report downloaded (Simulated)');
            }}
          >
            <Download size={16} />
            Download PDF
          </button>
        </div>
      </NativeDialog>
    </>
  );
};
