import React, { useState } from 'react';
import {
  AlertCircle,
  Barcode,
  Camera,
  CheckCircle2,
  Edit3,
  Globe,
  Home,
  LogOut,
  MessageSquarePlus,
  Scale,
  ScanLine,
  Upload,
  User,
} from 'lucide-react';
import { BottomNav, MobileHeader, NativeDialog, NavTab } from '../../components/MobileShell';
import { PackageArtwork } from '../../components/PackageArtwork';
import { usePackSureStore } from '../../context/PackSureStore';
import {
  CONSUMER_TRANSLATIONS,
  SAMPLE_PRODUCTS,
} from '../../data/mockData';
import { ComplaintRecord, ConsumerLang, SampleProduct } from '../../types';

interface CustomerAppProps {
  onSwitchRole: () => void;
  onToast: (msg: string) => void;
}

type CustomerTab = 'home' | 'scan' | 'compare' | 'complaints' | 'profile';

const TRACK_STEPS: ComplaintRecord['status'][] = [
  'Submitted',
  'Received',
  'Assigned',
  'Under Review',
  'Inspection Initiated',
  'Resolved',
];

export const CustomerApp: React.FC<CustomerAppProps> = ({ onSwitchRole, onToast }) => {
  const [activeTab, setActiveTab] = useState<CustomerTab>('home');
  const [lang, setLang] = useState<ConsumerLang>('en');
  const t = CONSUMER_TRANSLATIONS[lang];

  const {
    complaints,
    addComplaint,
    customerCorrections,
    saveCustomerCorrection,
  } = usePackSureStore();

  const [selectedProd, setSelectedProd] = useState<SampleProduct>(SAMPLE_PRODUCTS[1]);
  const savedCorrection = customerCorrections[selectedProd.id];
  const [userMrp, setUserMrp] = useState<string>('');
  const [userQty, setUserQty] = useState<string>('');
  const [userProdName, setUserProdName] = useState<string>('');
  const [correctionOpen, setCorrectionOpen] = useState(false);

  const hasUnverifiedCorrection = Boolean(savedCorrection);
  const [newCmpOpen, setNewCmpOpen] = useState(false);
  const [cmpProdId, setCmpProdId] = useState(SAMPLE_PRODUCTS[0].id);
  const [cmpLocation, setCmpLocation] = useState('MG Road Mart, Pune');
  const [cmpReason, setCmpReason] = useState('MRP Mismatch / Overcharging');
  const [cmpDesc, setCmpDesc] = useState('');
  const [cmpPhotoAttached, setCmpPhotoAttached] = useState(false);

  const navTabs: NavTab[] = [
    { id: 'home', label: 'Home', icon: <Home size={19} /> },
    { id: 'scan', label: 'Scan', icon: <ScanLine size={19} /> },
    { id: 'compare', label: 'Compare', icon: <Scale size={19} /> },
    { id: 'complaints', label: 'Complaints', icon: <MessageSquarePlus size={19} /> },
    { id: 'profile', label: 'Profile', icon: <User size={19} /> },
  ];

  const computeUnitPrice = (p: SampleProduct) => {
    if (p.declaredQtyUnit === 'g') {
      const per100g = (p.mrp / p.declaredQtyValue) * 100;
      return `₹${per100g.toFixed(2)} / 100g`;
    }
    if (p.declaredQtyUnit === 'ml') {
      const per100ml = (p.mrp / p.declaredQtyValue) * 100;
      return `₹${per100ml.toFixed(2)} / 100ml`;
    }
    if (p.declaredQtyUnit === 'L' || p.declaredQtyUnit === 'kg') {
      return `₹${(p.mrp / p.declaredQtyValue).toFixed(2)} / ${p.declaredQtyUnit}`;
    }
    return `₹${p.mrp.toFixed(2)} / ${p.declaredQtyUnit}`;
  };

  const handleRaiseComplaint = (e: React.FormEvent) => {
    e.preventDefault();
    const prod = SAMPLE_PRODUCTS.find((p) => p.id === cmpProdId) ?? SAMPLE_PRODUCTS[0];
    const newId = `CMP-2026-${Math.floor(4100 + Math.random() * 899)}`;
    const record: ComplaintRecord = {
      id: newId,
      productName: prod.name,
      brand: prod.brand,
      category: prod.category,
      location: cmpLocation,
      timestamp: 'Just now (13:40)',
      reason: cmpReason,
      description: cmpDesc || 'Consumer reported package label discrepancy.',
      priority: 'Medium',
      status: 'Submitted',
      reporterName: 'Consumer Demo User',
      productId: prod.id,
    };
    addComplaint(record);
    setNewCmpOpen(false);
    setCmpDesc('');
    setCmpPhotoAttached(false);
    setActiveTab('complaints');
    onToast(`Complaint submitted: ${newId}`);
  };

  return (
    <>
      <MobileHeader
        title="PackSure Consumer"
        subtitle={t.subtitle}
        navy
        rightSlot={
          <button
            type="button"
            className="badge"
            style={{ background: 'rgba(255,255,255,0.16)', color: '#fff' }}
            onClick={() => setLang((l) => (l === 'en' ? 'hi' : l === 'hi' ? 'ta' : 'en'))}
            aria-label="Switch language"
          >
            <Globe size={12} />
            {lang.toUpperCase()}
          </button>
        }
      />

      <div className="screen-body">
        <div className="page-pad">
          {/* CUSTOMER HOME */}
          {activeTab === 'home' && (
            <>
              <div
                className="card"
                style={{
                  background: 'linear-gradient(135deg, var(--teal-700), var(--navy-800))',
                  color: '#fff',
                  border: 'none',
                }}
              >
                <div style={{ fontSize: 18, fontWeight: 800, marginBottom: 4 }}>{t.greeting}</div>
                <div style={{ fontSize: 12, opacity: 0.85, marginBottom: 12 }}>
                  {t.subtitle}
                </div>
                <button
                  type="button"
                  className="btn btn-block"
                  style={{ background: '#FFFFFF', color: 'var(--navy-800)' }}
                  onClick={() => setActiveTab('scan')}
                >
                  <ScanLine size={18} />
                  {t.scanTitle}
                </button>
              </div>

              <div className="grid-2">
                <button
                  type="button"
                  className="card card-interactive"
                  style={{ textAlign: 'left' }}
                  onClick={() => setActiveTab('scan')}
                >
                  <CheckCircle2 size={20} color="var(--teal-600)" />
                  <div className="text-sm fw-700" style={{ marginTop: 8 }}>{t.verifyTitle}</div>
                  <div className="text-xs text-muted">Barcode vs package OCR</div>
                </button>
                <button
                  type="button"
                  className="card card-interactive"
                  style={{ textAlign: 'left' }}
                  onClick={() => setActiveTab('compare')}
                >
                  <Scale size={20} color="var(--navy-800)" />
                  <div className="text-sm fw-700" style={{ marginTop: 8 }}>{t.compareTitle}</div>
                  <div className="text-xs text-muted">True ₹/100g or ₹/L</div>
                </button>
                <button
                  type="button"
                  className="card card-interactive"
                  style={{ textAlign: 'left' }}
                  onClick={() => setNewCmpOpen(true)}
                >
                  <MessageSquarePlus size={20} color="var(--warning)" />
                  <div className="text-sm fw-700" style={{ marginTop: 8 }}>{t.raiseTitle}</div>
                  <div className="text-xs text-muted">Report MRP / weight issue</div>
                </button>
                <button
                  type="button"
                  className="card card-interactive"
                  style={{ textAlign: 'left' }}
                  onClick={() => setActiveTab('complaints')}
                >
                  <AlertCircle size={20} color="var(--danger)" />
                  <div className="text-sm fw-700" style={{ marginTop: 8 }}>{t.trackTitle}</div>
                  <div className="text-xs text-muted">{complaints.length} active cases</div>
                </button>
              </div>
            </>
          )}

          {/* PRODUCT VERIFICATION & CUSTOMER OCR CORRECTION */}
          {activeTab === 'scan' && (
            <>
              <div className="flex-row" style={{ overflowX: 'auto', paddingBottom: 4 }}>
                {SAMPLE_PRODUCTS.map((p) => (
                  <button
                    key={p.id}
                    type="button"
                    className="btn btn-sm"
                    style={{
                      flexShrink: 0,
                      background: selectedProd.id === p.id ? 'var(--teal-600)' : 'var(--surface)',
                      color: selectedProd.id === p.id ? '#fff' : 'var(--text-primary)',
                      border: '1px solid var(--border)',
                    }}
                    onClick={() => {
                      setSelectedProd(p);
                      onToast(`Scanned ${p.name}`);
                    }}
                  >
                    <Barcode size={14} />
                    {p.brand}
                  </button>
                ))}
              </div>

              <PackageArtwork product={selectedProd} side="back" height={190} />

              {/* Cross-Verification Result */}
              <div
                className="card"
                style={{
                  borderColor:
                    selectedProd.mrp !== selectedProd.barcodeLinkedInfo.registeredMrp
                      ? 'var(--warning-border)'
                      : 'var(--success-border)',
                  background:
                    selectedProd.mrp !== selectedProd.barcodeLinkedInfo.registeredMrp
                      ? 'var(--warning-bg)'
                      : 'var(--success-bg)',
                }}
              >
                <div className="flex-between">
                  <span className="text-sm fw-700">{t.verifiedBadge}</span>
                  <span
                    className={`badge ${
                      selectedProd.mrp !== selectedProd.barcodeLinkedInfo.registeredMrp
                        ? 'badge-warning'
                        : 'badge-success'
                    }`}
                  >
                    {selectedProd.mrp !== selectedProd.barcodeLinkedInfo.registeredMrp
                      ? 'Price Difference'
                      : 'Match'}
                  </span>
                </div>
                <div className="text-xs" style={{ marginTop: 4 }}>
                  {selectedProd.mrp !== selectedProd.barcodeLinkedInfo.registeredMrp
                    ? `Package label shows ₹${selectedProd.mrp}, while barcode registry lists ₹${selectedProd.barcodeLinkedInfo.registeredMrp}.`
                    : 'Package label declarations match barcode-linked product data.'}
                </div>
              </div>

              {/* Clearly Distinguish Barcode Info vs Package OCR Info */}
              <div className="grid-2">
                <div className="card" style={{ background: 'var(--navy-50)' }}>
                  <div className="text-xs fw-700" style={{ color: 'var(--navy-800)', marginBottom: 6 }}>
                    BARCODE REGISTRY
                  </div>
                  <div className="text-xs"><strong>Name:</strong> {selectedProd.barcodeLinkedInfo.gtinName}</div>
                  <div className="text-xs"><strong>MRP:</strong> ₹{selectedProd.barcodeLinkedInfo.registeredMrp}</div>
                  <div className="text-xs"><strong>Qty:</strong> {selectedProd.barcodeLinkedInfo.registeredQty}</div>
                </div>

                <div className="card" style={{ background: 'var(--teal-50)' }}>
                  <div className="flex-between" style={{ marginBottom: 6 }}>
                    <span className="text-xs fw-700" style={{ color: 'var(--teal-700)' }}>PACKAGE OCR</span>
                    {hasUnverifiedCorrection && <span className="badge badge-warning">Unverified</span>}
                  </div>
                  <div className="text-xs"><strong>Name:</strong> {savedCorrection ? savedCorrection.productName : selectedProd.name}</div>
                  <div className="text-xs"><strong>MRP:</strong> ₹{savedCorrection ? savedCorrection.mrp : selectedProd.mrp}</div>
                  <div className="text-xs"><strong>Qty:</strong> {savedCorrection ? savedCorrection.qty : `${selectedProd.declaredQtyValue} ${selectedProd.declaredQtyUnit}`}</div>
                </div>
              </div>

              {hasUnverifiedCorrection && (
                <div className="text-xs text-muted" style={{ padding: '0 4px' }}>
                  ℹ {t.unverifiedNote}
                </div>
              )}

              <div className="grid-2">
                <button
                  type="button"
                  className="btn btn-sm btn-secondary"
                  onClick={() => {
                    setUserProdName(selectedProd.name);
                    setUserMrp(String(selectedProd.mrp));
                    setUserQty(`${selectedProd.declaredQtyValue} ${selectedProd.declaredQtyUnit}`);
                    setCorrectionOpen(true);
                  }}
                >
                  <Edit3 size={14} />
                  Correct OCR
                </button>
                <button
                  type="button"
                  className="btn btn-sm btn-primary"
                  onClick={() => {
                    setCmpProdId(selectedProd.id);
                    setNewCmpOpen(true);
                  }}
                >
                  <MessageSquarePlus size={14} />
                  Raise Complaint
                </button>
              </div>
            </>
          )}

          {/* PRODUCT COMPARISON */}
          {activeTab === 'compare' && (
            <>
              <div className="card" style={{ background: 'var(--navy-50)' }}>
                <div className="text-xs fw-700" style={{ color: 'var(--navy-800)' }}>
                  UNIT PRICE COMPARISON
                </div>
                <div className="text-xs text-muted" style={{ marginTop: 2 }}>
                  Normalized unit prices help compare value across pack sizes.
                </div>
              </div>

              {SAMPLE_PRODUCTS.map((p) => (
                <div key={p.id} className="card">
                  <div className="flex-between" style={{ marginBottom: 4 }}>
                    <span className="badge badge-navy">{p.category}</span>
                    <span className="badge badge-teal">{computeUnitPrice(p)}</span>
                  </div>
                  <div className="text-sm fw-700">{p.name}</div>
                  <div className="text-xs text-muted" style={{ marginBottom: 8 }}>{p.brand}</div>
                  <div className="grid-3 text-xs" style={{ background: 'var(--surface-muted)', padding: 8, borderRadius: 8 }}>
                    <div><span className="text-muted">Qty:</span> <strong>{p.declaredQtyValue}{p.declaredQtyUnit}</strong></div>
                    <div><span className="text-muted">MRP:</span> <strong>₹{p.mrp}</strong></div>
                    <div><span className="text-muted">Unit:</span> <strong>{computeUnitPrice(p).split(' ')[0]}</strong></div>
                  </div>
                </div>
              ))}
            </>
          )}

          {/* COMPLAINT TRACKING */}
          {activeTab === 'complaints' && (
            <>
              <button
                type="button"
                className="btn btn-primary btn-block"
                onClick={() => setNewCmpOpen(true)}
              >
                <MessageSquarePlus size={18} />
                {t.raiseTitle}
              </button>

              {complaints.map((c) => {
                const currentIdx = TRACK_STEPS.indexOf(c.status);
                return (
                  <div key={c.id} className="card">
                    <div className="flex-between" style={{ marginBottom: 4 }}>
                      <span className="text-xs mono fw-700">{c.id}</span>
                      <span className="badge badge-teal">{c.status}</span>
                    </div>
                    <div className="text-sm fw-700">{c.productName}</div>
                    <div className="text-xs text-muted" style={{ marginBottom: 10 }}>
                      {c.location} • {c.timestamp}
                    </div>

                    {/* Progress Stepper */}
                    <div style={{ display: 'flex', flexDirection: 'column', gap: 5 }}>
                      {TRACK_STEPS.map((st, idx) => {
                        const done = idx <= currentIdx;
                        return (
                          <div key={st} className="flex-row" style={{ gap: 8 }}>
                            <span
                              style={{
                                width: 10,
                                height: 10,
                                borderRadius: '50%',
                                background: done ? 'var(--teal-600)' : 'var(--border-strong)',
                                flexShrink: 0,
                              }}
                            />
                            <span
                              className="text-xs"
                              style={{
                                fontWeight: st === c.status ? 700 : 500,
                                color: done ? 'var(--text-primary)' : 'var(--text-muted)',
                              }}
                            >
                              {st}
                            </span>
                          </div>
                        );
                      })}
                    </div>
                  </div>
                );
              })}
            </>
          )}

          {/* PROFILE & LANGUAGE SELECTION */}
          {activeTab === 'profile' && (
            <>
              <div className="card">
                <div className="text-sm fw-700" style={{ marginBottom: 8 }}>Language / भाषा / மொழி</div>
                <div className="grid-3">
                  {([
                    { code: 'en', label: 'English' },
                    { code: 'hi', label: 'हिन्दी' },
                    { code: 'ta', label: 'தமிழ்' },
                  ] as const).map((item) => (
                    <button
                      key={item.code}
                      type="button"
                      className="btn btn-sm"
                      style={{
                        background: lang === item.code ? 'var(--navy-800)' : 'var(--surface-muted)',
                        color: lang === item.code ? '#fff' : 'var(--text-primary)',
                      }}
                      onClick={() => {
                        setLang(item.code);
                        onToast(`Language set to ${item.label}`);
                      }}
                    >
                      {item.label}
                    </button>
                  ))}
                </div>
              </div>

              <button type="button" className="btn btn-secondary btn-block" onClick={onSwitchRole}>
                <LogOut size={16} />
                Switch Role / Sign Out
              </button>
            </>
          )}
        </div>
      </div>

      <BottomNav tabs={navTabs} activeTab={activeTab} onSelect={(id) => setActiveTab(id as CustomerTab)} />

      {/* Customer OCR Correction Sheet */}
      <NativeDialog
        open={correctionOpen}
        onClose={() => setCorrectionOpen(false)}
        title="Correct OCR Details"
        variant="sheet"
      >
        <form
          onSubmit={(e) => {
            e.preventDefault();
            saveCustomerCorrection({
              productId: selectedProd.id,
              productName: userProdName.trim(),
              mrp: userMrp.trim(),
              qty: userQty.trim(),
              status: 'Unverified',
              submittedAt: new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }),
            });
            setCorrectionOpen(false);
            onToast('Correction saved (Marked Unverified until review)');
          }}
          style={{ display: 'flex', flexDirection: 'column', gap: 12 }}
        >
          <div className="badge badge-warning" style={{ alignSelf: 'flex-start' }}>
            Marked Unverified Until Reviewed
          </div>
          <div className="form-field">
            <label htmlFor="cust-prod" className="form-label">Product Details</label>
            <input
              id="cust-prod"
              className="form-input"
              value={userProdName}
              onChange={(e) => setUserProdName(e.target.value)}
              required
            />
          </div>
          <div className="form-field">
            <label htmlFor="cust-mrp" className="form-label">MRP (₹)</label>
            <input
              id="cust-mrp"
              className="form-input"
              value={userMrp}
              onChange={(e) => setUserMrp(e.target.value)}
              required
            />
          </div>
          <div className="form-field">
            <label htmlFor="cust-qty" className="form-label">Net Quantity</label>
            <input
              id="cust-qty"
              className="form-input"
              value={userQty}
              onChange={(e) => setUserQty(e.target.value)}
              required
            />
          </div>
          <button type="submit" className="btn btn-primary btn-block">
            Submit Correction
          </button>
        </form>
      </NativeDialog>

      {/* Raise Complaint Sheet */}
      <NativeDialog
        open={newCmpOpen}
        onClose={() => setNewCmpOpen(false)}
        title={t.raiseTitle}
        variant="sheet"
      >
        <form onSubmit={handleRaiseComplaint} style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
          <div className="form-field">
            <label htmlFor="cmp-prod" className="form-label">Select Product</label>
            <select
              id="cmp-prod"
              className="form-select"
              value={cmpProdId}
              onChange={(e) => setCmpProdId(e.target.value)}
            >
              {SAMPLE_PRODUCTS.map((p) => (
                <option key={p.id} value={p.id}>{p.name}</option>
              ))}
            </select>
          </div>
          <div className="form-field">
            <label htmlFor="cmp-cat" className="form-label">Complaint Category</label>
            <select
              id="cmp-cat"
              className="form-select"
              value={cmpReason}
              onChange={(e) => setCmpReason(e.target.value)}
            >
              <option>MRP Mismatch / Overcharging</option>
              <option>Suspected Underweight Package</option>
              <option>Missing / Unclear Consumer Care</option>
              <option>Non-standard Unit Notation</option>
            </select>
          </div>
          <div className="form-field">
            <label htmlFor="cmp-loc" className="form-label">Store Location</label>
            <input
              id="cmp-loc"
              className="form-input"
              value={cmpLocation}
              onChange={(e) => setCmpLocation(e.target.value)}
              required
            />
          </div>
          <div className="form-field">
            <label htmlFor="cmp-desc" className="form-label">Description</label>
            <textarea
              id="cmp-desc"
              className="form-textarea"
              placeholder="Describe what you observed on the package..."
              value={cmpDesc}
              onChange={(e) => setCmpDesc(e.target.value)}
            />
          </div>
          <button
            type="button"
            className="btn btn-sm btn-secondary"
            onClick={() => {
              setCmpPhotoAttached(true);
              onToast('Attached sample package photo');
            }}
          >
            <Upload size={14} />
            {cmpPhotoAttached ? 'Sample_Package_Photo.jpg Attached ✓' : 'Attach Package Photo (Simulated)'}
          </button>
          <button type="submit" className="btn btn-primary btn-block">
            Submit Complaint
          </button>
        </form>
      </NativeDialog>
    </>
  );
};
