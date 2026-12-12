import React, { useState } from 'react';
import {
  AlertTriangle,
  ArrowRight,
  BarChart3,
  CheckCircle2,
  ClipboardCheck,
  FileCheck2,
  History,
  LayoutDashboard,
  Lightbulb,
  LogOut,
  RefreshCw,
  ShoppingCart,
  Upload,
  User,
} from 'lucide-react';
import { BottomNav, MobileHeader, NavTab } from '../../components/MobileShell';
import { PackageArtwork } from '../../components/PackageArtwork';
import { SAMPLE_PRODUCTS } from '../../data/mockData';
import { ProductCategory } from '../../types';
import { evaluateSellerPrePrint } from '../../utils/validation';

interface SellerAppProps {
  onSwitchRole: () => void;
  onToast: (msg: string) => void;
}

type SellerTab = 'dashboard' | 'check' | 'suggestions' | 'trends' | 'profile';

export const SellerApp: React.FC<SellerAppProps> = ({ onSwitchRole, onToast }) => {
  const [activeTab, setActiveTab] = useState<SellerTab>('dashboard');
  const [subMode, setSubMode] = useState<'preprint' | 'recheck' | 'listing'>('preprint');

  // Pre-print state
  const [sellerProdName, setSellerProdName] = useState('Golden Crunch Digestive Biscuits');
  const [sellerCat, setSellerCat] = useState<ProductCategory>('Biscuits');
  const [sellerMfg, setSellerMfg] = useState('HarvestBite Foods Pvt. Ltd., MIDC Pune - 411026');
  const [sellerQty, setSellerQty] = useState('200 gm');
  const [sellerMrp, setSellerMrp] = useState('45.00');
  const [sellerDate, setSellerDate] = useState('10/2026');
  const [sellerCare, setSellerCare] = useState('1800-202-4411 | care@harvestbite.example');
  const [preCheckRun, setPreCheckRun] = useState(true);
  const [recheckDone, setRecheckDone] = useState(false);

  // Online Listing Check state
  const [listingTitle, setListingTitle] = useState('HarvestBite Digestive Biscuits 200g');
  const [listingMrp, setListingMrp] = useState('45');
  const [listingQty, setListingQty] = useState('200 g');
  const [listingChecked, setListingChecked] = useState(false);

  const navTabs: NavTab[] = [
    { id: 'dashboard', label: 'Dashboard', icon: <LayoutDashboard size={19} /> },
    { id: 'check', label: 'Label Check', icon: <ClipboardCheck size={19} /> },
    { id: 'suggestions', label: 'Suggestions', icon: <Lightbulb size={19} /> },
    { id: 'trends', label: 'Trends', icon: <BarChart3 size={19} /> },
    { id: 'profile', label: 'Profile', icon: <User size={19} /> },
  ];

  return (
    <>
      <MobileHeader
        title="PackSure Seller"
        subtitle="Pre-Print Compliance & Insights"
        navy
      />

      <div className="screen-body">
        <div className="page-pad">
          {/* SELLER DASHBOARD */}
          {activeTab === 'dashboard' && (
            <>
              <div className="grid-2">
                <div className="card">
                  <div className="text-xs text-muted">Total Label Checks</div>
                  <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--navy-800)' }}>18</div>
                </div>
                <div className="card">
                  <div className="text-xs text-muted">Compliant Labels</div>
                  <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--success)' }}>14</div>
                </div>
                <div className="card">
                  <div className="text-xs text-muted">Needs Correction</div>
                  <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--danger)' }}>3</div>
                </div>
                <div className="card">
                  <div className="text-xs text-muted">Pending Rechecks</div>
                  <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--warning)' }}>1</div>
                </div>
              </div>

              <button
                type="button"
                className="btn btn-primary btn-block"
                onClick={() => {
                  setSubMode('preprint');
                  setActiveTab('check');
                }}
              >
                <FileCheck2 size={18} />
                Run Pre-Print Label Check
              </button>

              <div className="grid-2">
                <button
                  type="button"
                  className="btn btn-sm btn-secondary"
                  onClick={() => {
                    setSubMode('listing');
                    setActiveTab('check');
                  }}
                >
                  <ShoppingCart size={14} />
                  Online Listing Check
                </button>
                <button
                  type="button"
                  className="btn btn-sm btn-secondary"
                  onClick={() => setActiveTab('suggestions')}
                >
                  <Lightbulb size={14} />
                  Fix Suggestions
                </button>
              </div>

              <div className="section-header">
                <h2 className="section-title">Compliance History</h2>
              </div>

              <div className="card">
                <div className="flex-between" style={{ marginBottom: 4 }}>
                  <span className="text-xs mono text-muted">CHK-2026-309</span>
                  <span className="badge badge-warning">Needs Fix</span>
                </div>
                <div className="text-sm fw-700">Golden Crunch Digestive 200g Artwork</div>
                <div className="text-xs text-muted">Preliminary Score: 82% • Non-standard "gm" notation</div>
              </div>

              <div className="card">
                <div className="flex-between" style={{ marginBottom: 4 }}>
                  <span className="text-xs mono text-muted">CHK-2026-298</span>
                  <span className="badge badge-success">Ready for Print</span>
                </div>
                <div className="text-sm fw-700">OatBite Cookies 150g Box</div>
                <div className="text-xs text-muted">Preliminary Score: 98% • All declarations present</div>
              </div>
            </>
          )}

          {/* PRE-PRINT LABEL CHECK / RE-CHECK / ONLINE LISTING CHECK */}
          {activeTab === 'check' && (
            <>
              <div className="grid-3">
                {([
                  { id: 'preprint', label: 'Pre-Print' },
                  { id: 'recheck', label: 'Re-Check' },
                  { id: 'listing', label: 'Listing' },
                ] as const).map((m) => (
                  <button
                    key={m.id}
                    type="button"
                    className="btn btn-sm"
                    style={{
                      background: subMode === m.id ? 'var(--navy-800)' : 'var(--surface)',
                      color: subMode === m.id ? '#fff' : 'var(--text-secondary)',
                      border: '1px solid var(--border)',
                    }}
                    onClick={() => setSubMode(m.id)}
                  >
                    {m.label}
                  </button>
                ))}
              </div>

              {subMode === 'preprint' && (
                <>
                  <div className="card" style={{ background: 'var(--warning-bg)', borderColor: 'var(--warning-border)' }}>
                    <div className="text-xs fw-700" style={{ color: '#9A6700' }}>
                      Preliminary Self-Check Only
                    </div>
                    <div className="text-xs" style={{ color: '#7C4D00', marginTop: 2 }}>
                      This pre-print validation assists packaging teams and is not an official Legal Metrology certification.
                    </div>
                  </div>

                  <PackageArtwork product={SAMPLE_PRODUCTS[0]} side="back" height={175} />

                  <div className="card" style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                    <div className="form-field">
                      <label htmlFor="sel-name" className="form-label">Product Name</label>
                      <input
                        id="sel-name"
                        className="form-input"
                        value={sellerProdName}
                        onChange={(e) => setSellerProdName(e.target.value)}
                      />
                    </div>
                    <div className="form-field">
                      <label htmlFor="sel-mfg" className="form-label">Manufacturer / Packer Details</label>
                      <input
                        id="sel-mfg"
                        className="form-input"
                        value={sellerMfg}
                        onChange={(e) => setSellerMfg(e.target.value)}
                      />
                    </div>
                    <div className="grid-2">
                      <div className="form-field">
                        <label htmlFor="sel-qty" className="form-label">Net Quantity</label>
                        <input
                          id="sel-qty"
                          className="form-input"
                          value={sellerQty}
                          onChange={(e) => setSellerQty(e.target.value)}
                        />
                      </div>
                      <div className="form-field">
                        <label htmlFor="sel-mrp" className="form-label">MRP (₹)</label>
                        <input
                          id="sel-mrp"
                          className="form-input"
                          value={sellerMrp}
                          onChange={(e) => setSellerMrp(e.target.value)}
                        />
                      </div>
                    </div>
                    <div className="grid-2">
                      <div className="form-field">
                        <label htmlFor="sel-date" className="form-label">Packing Date</label>
                        <input
                          id="sel-date"
                          className="form-input"
                          placeholder="MM/YYYY"
                          value={sellerDate}
                          onChange={(e) => setSellerDate(e.target.value)}
                        />
                      </div>
                      <div className="form-field">
                        <label htmlFor="sel-care" className="form-label">Consumer Care</label>
                        <input
                          id="sel-care"
                          className="form-input"
                          value={sellerCare}
                          onChange={(e) => setSellerCare(e.target.value)}
                        />
                      </div>
                    </div>
                    <button
                      type="button"
                      className="btn btn-primary btn-block"
                      onClick={() => {
                        setPreCheckRun(true);
                        onToast('Preliminary label validation complete');
                      }}
                    >
                      <Upload size={16} />
                      Run Preliminary Validation
                    </button>
                  </div>

                  {preCheckRun && (() => {
                    const result = evaluateSellerPrePrint({
                      productName: sellerProdName,
                      manufacturer: sellerMfg,
                      netQuantity: sellerQty,
                      mrp: sellerMrp,
                      mfgDate: sellerDate,
                      consumerCare: sellerCare,
                      category: sellerCat,
                    });
                    return (
                      <div className="card" style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                        <div className="flex-between">
                          <span className="text-sm fw-700">Preliminary Score (Demo)</span>
                          <span className={`badge ${result.score === 100 ? 'badge-success' : 'badge-warning'}`}>
                            {result.score} / 100
                          </span>
                        </div>

                        <div className="flex-row text-xs" style={{ gap: 6, flexWrap: 'wrap' }}>
                          <span className="badge badge-success">{result.passedChecks.length} Passed</span>
                          <span className="badge badge-danger">{result.failedChecks.length} Failed</span>
                          <span className="badge badge-warning">{result.unverifiedChecks.length} Unverified</span>
                        </div>

                        {result.failedChecks.map((item) => (
                          <div
                            key={item.field}
                            style={{
                              background: 'var(--danger-bg)',
                              border: '1px solid var(--danger-border)',
                              borderRadius: 8,
                              padding: 8,
                              fontSize: 11.5,
                            }}
                          >
                            <div className="fw-700" style={{ color: 'var(--danger)' }}>
                              ✕ {item.field} ({item.ruleId})
                            </div>
                            <div>{item.message}</div>
                            {item.suggestion && (
                              <div className="text-muted" style={{ marginTop: 2 }}>
                                <strong>Fix:</strong> {item.suggestion}
                              </div>
                            )}
                          </div>
                        ))}

                        {result.passedChecks.map((item) => (
                          <div key={item.field} className="text-xs" style={{ color: 'var(--success)' }}>
                            ✓ <strong>{item.field}:</strong> {item.message}
                          </div>
                        ))}

                        {result.unverifiedChecks.map((item) => (
                          <div key={item.field} className="text-xs" style={{ color: '#9A6700' }}>
                            ? <strong>{item.field} (Unverified):</strong> {item.message}
                          </div>
                        ))}

                        <button
                          type="button"
                          className="btn btn-sm btn-teal btn-block"
                          onClick={() => setActiveTab('suggestions')}
                        >
                          View Fix Suggestions
                          <ArrowRight size={14} />
                        </button>
                      </div>
                    );
                  })()}
                </>
              )}

              {subMode === 'recheck' && (
                <div className="card" style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
                  <div className="text-sm fw-700">Upload Corrected Artwork</div>
                  <button
                    type="button"
                    className="btn btn-secondary btn-block"
                    onClick={() => {
                      setRecheckDone(true);
                      onToast('Re-check completed on updated artwork');
                    }}
                  >
                    <RefreshCw size={16} />
                    Simulate Corrected Artwork Upload
                  </button>

                  {recheckDone && (
                    <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                      <div className="grid-2">
                        <div className="card" style={{ background: 'var(--danger-bg)' }}>
                          <div className="text-xs text-muted">Previous Score</div>
                          <div style={{ fontSize: 18, fontWeight: 800, color: 'var(--danger)' }}>82%</div>
                        </div>
                        <div className="card" style={{ background: 'var(--success-bg)' }}>
                          <div className="text-xs text-muted">New Score</div>
                          <div style={{ fontSize: 18, fontWeight: 800, color: 'var(--success)' }}>98%</div>
                        </div>
                      </div>
                      <div className="text-xs">
                        <strong>Resolved:</strong> Net quantity updated from "200 gm" to "200 g".
                      </div>
                      <div className="text-xs text-muted">
                        <strong>Remaining Findings:</strong> None (Preliminary check).
                      </div>
                    </div>
                  )}
                </div>
              )}

              {subMode === 'listing' && (
                <div className="card" style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                  <div className="text-sm fw-700">Online Marketplace Listing Check</div>
                  <div className="form-field">
                    <label htmlFor="list-title" className="form-label">Listing Title</label>
                    <input
                      id="list-title"
                      className="form-input"
                      value={listingTitle}
                      onChange={(e) => setListingTitle(e.target.value)}
                    />
                  </div>
                  <div className="grid-2">
                    <div className="form-field">
                      <label htmlFor="list-mrp" className="form-label">Listing MRP (₹)</label>
                      <input
                        id="list-mrp"
                        className="form-input"
                        value={listingMrp}
                        onChange={(e) => setListingMrp(e.target.value)}
                      />
                    </div>
                    <div className="form-field">
                      <label htmlFor="list-qty" className="form-label">Listing Qty</label>
                      <input
                        id="list-qty"
                        className="form-input"
                        value={listingQty}
                        onChange={(e) => setListingQty(e.target.value)}
                      />
                    </div>
                  </div>
                  <button
                    type="button"
                    className="btn btn-primary btn-block"
                    onClick={() => {
                      setListingChecked(true);
                      onToast('Compared listing with packaging declarations');
                    }}
                  >
                    Compare with Package Label
                  </button>

                  {listingChecked && (() => {
                    const mrpMatch = Number(listingMrp) === Number(sellerMrp);
                    const normPkgQty = sellerQty.replace(/\bgm\b/i, 'g').replace(/\s+/g, '').toLowerCase();
                    const normListQty = listingQty.replace(/\s+/g, '').toLowerCase();
                    const qtyMatch = normPkgQty === normListQty;
                    const aligned = mrpMatch && qtyMatch;
                    return (
                      <div
                        className="card"
                        style={{
                          background: aligned ? 'var(--success-bg)' : 'var(--danger-bg)',
                          borderColor: aligned ? 'var(--success-border)' : 'var(--danger-border)',
                        }}
                      >
                        <div className="flex-row" style={{ gap: 8 }}>
                          {aligned ? (
                            <CheckCircle2 size={18} color="var(--success)" />
                          ) : (
                            <AlertTriangle size={18} color="var(--danger)" />
                          )}
                          <div className="text-xs">
                            {aligned ? (
                              <>
                                <strong>Listing & Package Aligned:</strong> MRP (₹{listingMrp}) and Net Qty ({listingQty}) match packaging declarations.
                              </>
                            ) : (
                              <>
                                <strong>Mismatch Detected:</strong>{' '}
                                {!mrpMatch && `Listing MRP (₹${listingMrp}) differs from Package MRP (₹${sellerMrp}). `}
                                {!qtyMatch && `Listing Qty (${listingQty}) differs from Package Qty (${sellerQty}).`}
                              </>
                            )}
                          </div>
                        </div>
                      </div>
                    );
                  })()}
                </div>
              )}
            </>
          )}

          {/* FIX SUGGESTIONS */}
          {activeTab === 'suggestions' && (
            <>
              <div className="card">
                <div className="flex-between" style={{ marginBottom: 6 }}>
                  <span className="badge badge-danger">Identified Issue</span>
                  <span className="text-xs mono text-muted">Rule 6(1)(c) (Demo)</span>
                </div>
                <div className="text-sm fw-700" style={{ marginBottom: 4 }}>
                  Non-standard Net Quantity Unit "gm"
                </div>
                <div className="text-xs text-muted" style={{ marginBottom: 10 }}>
                  Standard SI unit symbol "g" is required instead of "gm".
                </div>

                <div className="grid-2">
                  <div style={{ background: 'var(--danger-bg)', padding: 10, borderRadius: 10 }}>
                    <div className="text-xs fw-700" style={{ color: 'var(--danger)' }}>BEFORE</div>
                    <div className="text-sm fw-700 mono" style={{ marginTop: 4 }}>Net Qty: 200 gm</div>
                  </div>
                  <div style={{ background: 'var(--success-bg)', padding: 10, borderRadius: 10 }}>
                    <div className="text-xs fw-700" style={{ color: 'var(--success)' }}>AFTER</div>
                    <div className="text-sm fw-700 mono" style={{ marginTop: 4 }}>Net Qty: 200 g</div>
                  </div>
                </div>

                <button
                  type="button"
                  className="btn btn-sm btn-teal btn-block"
                  style={{ marginTop: 12 }}
                  onClick={() => {
                    setSubMode('recheck');
                    setActiveTab('check');
                  }}
                >
                  Apply Fix & Go to Re-Check
                </button>
              </div>
            </>
          )}

          {/* PRODUCT TRENDS & PACK SIZE SUGGESTIONS */}
          {activeTab === 'trends' && (
            <>
              <div className="card" style={{ background: 'var(--navy-50)' }}>
                <div className="flex-between">
                  <span className="text-xs fw-700" style={{ color: 'var(--navy-800)' }}>MARKET ANALYTICS</span>
                  <span className="badge badge-warning">Simulated Demo Data</span>
                </div>
                <div className="text-xs text-muted" style={{ marginTop: 4 }}>
                  All popularity, sales trends, and pack-size comparisons below use fictional sample data.
                </div>
              </div>

              <div className="card">
                <div className="text-sm fw-700" style={{ marginBottom: 8 }}>Category Performance (Demo)</div>
                {[
                  { label: 'Biscuits (200g–250g)', pct: 84, trend: '+12% interest' },
                  { label: 'Edible Oils (1L)', pct: 76, trend: '+8% demand' },
                  { label: 'Spices (100g)', pct: 68, trend: '+5% steady' },
                ].map((row) => (
                  <div key={row.label} style={{ marginBottom: 10 }}>
                    <div className="flex-between text-xs" style={{ marginBottom: 4 }}>
                      <span className="fw-600">{row.label}</span>
                      <span style={{ color: 'var(--teal-700)', fontWeight: 700 }}>{row.trend}</span>
                    </div>
                    <div className="step-progress-track">
                      <div className="step-progress-fill" style={{ width: `${row.pct}%` }} />
                    </div>
                  </div>
                ))}
              </div>

              <div className="card">
                <div className="text-sm fw-700" style={{ marginBottom: 6 }}>
                  Pack Size & Unit Price Suggestions (Sample Data)
                </div>
                <div className="text-xs text-muted" style={{ marginBottom: 8 }}>
                  Existing: 200 g @ ₹45 (₹22.50 / 100g)
                </div>
                <div style={{ background: 'var(--teal-50)', padding: 10, borderRadius: 10, border: '1px solid var(--teal-100)' }}>
                  <div className="text-xs fw-700" style={{ color: 'var(--teal-700)' }}>
                    Suggested Family Pack Option
                  </div>
                  <div className="text-xs" style={{ marginTop: 2 }}>
                    400 g @ ₹84 (₹21.00 / 100g) — competitive with sample category benchmark.
                  </div>
                </div>
              </div>
            </>
          )}

          {/* PROFILE */}
          {activeTab === 'profile' && (
            <>
              <div className="card">
                <div className="text-sm fw-700">HarvestBite Foods Pvt. Ltd.</div>
                <div className="text-xs text-muted">Seller / Packer Account • Pune MIDC</div>
              </div>
              <button type="button" className="btn btn-secondary btn-block" onClick={onSwitchRole}>
                <LogOut size={16} />
                Switch Role / Sign Out
              </button>
            </>
          )}
        </div>
      </div>

      <BottomNav tabs={navTabs} activeTab={activeTab} onSelect={(id) => setActiveTab(id as SellerTab)} />
    </>
  );
};
