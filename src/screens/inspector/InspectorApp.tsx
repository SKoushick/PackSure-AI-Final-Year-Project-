import React, { useState } from 'react';
import {
  AlertTriangle,
  BookOpen,
  Briefcase,
  Camera,
  CheckCircle2,
  ChevronRight,
  Clock,
  CloudOff,
  FileText,
  Flame,
  Home,
  LogOut,
  MapPin,
  MessageSquareWarning,
  RefreshCw,
  ShieldCheck,
  User,
  Wifi,
  WifiOff,
} from 'lucide-react';
import { BottomNav, MobileHeader, NativeDialog, NavTab } from '../../components/MobileShell';
import { usePackSureStore } from '../../context/PackSureStore';
import {
  LEGAL_RULES_DEMO,
  SAMPLE_PRODUCTS,
} from '../../data/mockData';
import {
  CaseRecord,
  ComplaintRecord,
  LegalRuleRecord,
  SampleProduct,
} from '../../types';
import { InspectorInspectionFlow, InspectionStep } from './InspectorInspectionFlow';

interface InspectorAppProps {
  isOffline: boolean;
  onToggleOffline: () => void;
  onSwitchRole: () => void;
  onToast: (msg: string) => void;
}

type InspectorTab = 'home' | 'inspections' | 'complaints' | 'cases' | 'profile';
type SubScreen = null | 'rules' | 'risk' | 'offline';

export const InspectorApp: React.FC<InspectorAppProps> = ({
  isOffline,
  onToggleOffline,
  onSwitchRole,
  onToast,
}) => {
  const [activeTab, setActiveTab] = useState<InspectorTab>('home');
  const [subScreen, setSubScreen] = useState<SubScreen>(null);
  const [flowOpen, setFlowOpen] = useState(false);
  const [flowInitStep, setFlowInitStep] = useState<InspectionStep>('start');
  const [flowProduct, setFlowProduct] = useState<SampleProduct>(SAMPLE_PRODUCTS[0]);

  const {
    cases,
    complaints,
    offlineQueue,
    lastSync,
    addCase,
    updateComplaintStatus,
    syncOfflineQueue,
  } = usePackSureStore();

  const [flowSourceComplaintId, setFlowSourceComplaintId] = useState<string | undefined>(undefined);
  const [selectedHistoricalCase, setSelectedHistoricalCase] = useState<CaseRecord | null>(null);

  // Rule Engine modals
  const [selectedRule, setSelectedRule] = useState<LegalRuleRecord | null>(null);
  const [complaintFilter, setComplaintFilter] = useState<'All' | 'High' | 'Pending'>('All');
  const [activeComplaint, setActiveComplaint] = useState<ComplaintRecord | null>(null);
  const [caseSearch, setCaseSearch] = useState('');
  const [caseFilter, setCaseFilter] = useState<'All' | 'Violations' | 'Compliant'>('All');

  const launchInspection = (
    step: InspectionStep = 'start',
    product?: SampleProduct,
    sourceComplaintId?: string
  ) => {
    setFlowInitStep(step);
    setFlowProduct(product ?? SAMPLE_PRODUCTS[0]);
    setFlowSourceComplaintId(sourceComplaintId);
    setFlowOpen(true);
  };

  if (flowOpen) {
    return (
      <InspectorInspectionFlow
        initialStep={flowInitStep}
        initialProduct={flowProduct}
        sourceComplaintId={flowSourceComplaintId}
        isOffline={isOffline}
        onExit={() => {
          setFlowOpen(false);
          setFlowSourceComplaintId(undefined);
        }}
        onSaveCase={(summary) => {
          const newCase: CaseRecord = {
            inspectionId: `INS-2026-${Math.floor(8820 + Math.random() * 100)}`,
            productName: summary.productName,
            manufacturer: summary.manufacturer,
            category: summary.category,
            date: '11 Dec 2026',
            findings: summary.findings,
            inspector: 'Insp. R. Deshmukh',
            status: summary.status,
            ruleVersionUsed: isOffline ? 'v2024.1 (Cached)' : 'v2024.2',
            ruleSnapshot: summary.ruleSnapshot,
            sourceComplaintId: summary.sourceComplaintId,
            auditTrail: summary.auditTrail,
            previousConfirmedCases: 0,
            declaredWeight: summary.declaredWeight,
            actualWeight: summary.actualWeight,
          };
          addCase(newCase, isOffline);
          onToast(
            isOffline
              ? 'Saved locally to Offline Sync Queue'
              : 'Inspection saved to Case Registry'
          );
        }}
        onToast={onToast}
      />
    );
  }

  const pendingComplaintsCount = complaints.filter((c) => c.status !== 'Resolved').length;

  const navTabs: NavTab[] = [
    { id: 'home', label: 'Home', icon: <Home size={19} /> },
    { id: 'inspections', label: 'Inspections', icon: <Camera size={19} /> },
    { id: 'complaints', label: 'Complaints', icon: <MessageSquareWarning size={19} />, badge: pendingComplaintsCount },
    { id: 'cases', label: 'Cases', icon: <Briefcase size={19} /> },
    { id: 'profile', label: 'Profile', icon: <User size={19} /> },
  ];

  const handleSyncNow = () => {
    if (isOffline) {
      onToast('Cannot sync while Offline Mode is enabled');
      return;
    }
    const count = syncOfflineQueue();
    onToast(
      count > 0
        ? `Synchronized ${count} offline inspection(s)`
        : 'All offline inspections already synchronized'
    );
  };

  // Sub-screen: Legal Rule Version Engine (Screen 6)
  if (subScreen === 'rules') {
    return (
      <>
        <MobileHeader
          title="Legal Rule Version Engine"
          subtitle="LM (Packaged Commodities) Rules, 2011"
          navy
          onBack={() => setSubScreen(null)}
        />
        <div className="screen-body">
          <div className="page-pad">
            <div className="card" style={{ background: 'var(--navy-50)', borderColor: 'var(--navy-100)' }}>
              <div className="flex-between">
                <span className="badge badge-navy">Active Bundle: v2024.2</span>
                <span className="badge badge-warning">Sample Demo Data</span>
              </div>
              <p className="text-xs text-muted" style={{ margin: '6px 0 0' }}>
                Historical inspections retain the exact rule version active on their inspection date.
              </p>
            </div>

            {LEGAL_RULES_DEMO.map((rule) => (
              <div key={rule.ruleId} className="card">
                <div className="flex-between" style={{ marginBottom: 4 }}>
                  <span className="text-xs mono fw-700" style={{ color: 'var(--teal-700)' }}>
                    {rule.ruleId}
                  </span>
                  <span className="badge badge-teal">{rule.version}</span>
                </div>
                <div className="text-sm fw-700" style={{ marginBottom: 4 }}>{rule.title}</div>
                <div className="text-xs text-muted" style={{ marginBottom: 8 }}>
                  {rule.amendment} • Effective {rule.effectiveDate}
                </div>
                <div className="text-xs" style={{ marginBottom: 10 }}>{rule.applicabilitySummary}</div>
                <div className="flex-between">
                  <span className="text-xs text-muted">Categories: {rule.categories.slice(0, 2).join(', ')}</span>
                  <button
                    type="button"
                    className="btn btn-sm btn-secondary"
                    onClick={() => setSelectedRule(rule)}
                  >
                    Compare & Source
                  </button>
                </div>
              </div>
            ))}
          </div>
        </div>

        <NativeDialog
          open={Boolean(selectedRule)}
          onClose={() => setSelectedRule(null)}
          title={selectedRule?.ruleId ?? 'Rule Details'}
          variant="sheet"
        >
          {selectedRule && (
            <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
              <div className="badge badge-warning" style={{ alignSelf: 'flex-start' }}>
                Sample Demo Clause — Not Official Gazette Text
              </div>
              <div>
                <div className="text-xs text-muted">Rule Title</div>
                <div className="text-sm fw-700">{selectedRule.title}</div>
              </div>
              <div className="card" style={{ background: 'var(--teal-50)', borderColor: 'var(--teal-100)' }}>
                <div className="text-xs fw-700" style={{ color: 'var(--teal-700)' }}>
                  Current Version ({selectedRule.version} • {selectedRule.effectiveDate})
                </div>
                <div className="text-xs" style={{ marginTop: 4 }}>{selectedRule.sourceExcerpt}</div>
              </div>
              <div className="card" style={{ background: 'var(--surface-muted)' }}>
                <div className="text-xs fw-700 text-muted">Previous Version Timeline</div>
                <div className="text-xs" style={{ marginTop: 4 }}>{selectedRule.previousVersionSummary}</div>
              </div>
            </div>
          )}
        </NativeDialog>
      </>
    );
  }

  // Sub-screen: Risk-Based Inspection Prioritization (Screen 11)
  if (subScreen === 'risk') {
    return (
      <>
        <MobileHeader
          title="Risk Priority Queue"
          subtitle="Assistive Inspection Triage"
          navy
          onBack={() => setSubScreen(null)}
        />
        <div className="screen-body">
          <div className="page-pad">
            <div className="card" style={{ background: 'var(--teal-50)', borderColor: 'var(--teal-100)' }}>
              <div className="text-xs" style={{ color: 'var(--teal-700)' }}>
                <strong>Decision-Support Only:</strong> Risk scores prioritize field time using complaint frequency, prior confirmed cases, evidence quality, and pending time. They never establish guilt.
              </div>
            </div>

            {SAMPLE_PRODUCTS.map((prod) => (
              <div key={prod.id} className="card">
                <div className="flex-between" style={{ marginBottom: 6 }}>
                  <span
                    className={`badge ${
                      prod.riskScore === 'High'
                        ? 'badge-danger'
                        : prod.riskScore === 'Medium'
                        ? 'badge-warning'
                        : 'badge-success'
                    }`}
                  >
                    <Flame size={11} />
                    {prod.riskScore} Priority
                  </span>
                  <span className="text-xs text-muted">{prod.category}</span>
                </div>
                <div className="text-sm fw-700">{prod.name}</div>
                <div className="text-xs text-muted" style={{ marginBottom: 8 }}>{prod.brand}</div>
                <div
                  className="text-xs"
                  style={{
                    background: 'var(--surface-muted)',
                    padding: '8px 10px',
                    borderRadius: 8,
                    marginBottom: 10,
                  }}
                >
                  <strong>Score Reason:</strong> {prod.riskReason}
                </div>
                <button
                  type="button"
                  className="btn btn-sm btn-primary btn-block"
                  onClick={() => {
                    setSubScreen(null);
                    launchInspection('start', prod);
                  }}
                >
                  Inspect {prod.brand} Package
                </button>
              </div>
            ))}
          </div>
        </div>
      </>
    );
  }

  // Sub-screen: Offline Mode (Screen 12)
  if (subScreen === 'offline') {
    const pendingCount = offlineQueue.filter((q) => q.syncStatus === 'Pending Sync').length;
    const failedCount = offlineQueue.filter((q) => q.syncStatus === 'Failed Sync').length;
    return (
      <>
        <MobileHeader
          title="Offline Mode & Sync"
          subtitle="Local Field Storage"
          navy
          onBack={() => setSubScreen(null)}
        />
        <div className="screen-body">
          <div className="page-pad">
            <div className="card flex-between">
              <div className="flex-row">
                {isOffline ? <WifiOff size={20} color="var(--warning)" /> : <Wifi size={20} color="var(--success)" />}
                <div>
                  <div className="text-sm fw-700">{isOffline ? 'Offline Mode Active' : 'Online Connected'}</div>
                  <div className="text-xs text-muted">Last sync: {lastSync}</div>
                </div>
              </div>
              <button
                type="button"
                className="btn btn-sm btn-secondary"
                onClick={onToggleOffline}
              >
                {isOffline ? 'Go Online' : 'Simulate Offline'}
              </button>
            </div>

            {isOffline && (
              <div className="card" style={{ background: 'var(--warning-bg)', borderColor: 'var(--warning-border)' }}>
                <div className="text-xs fw-700" style={{ color: '#9A6700' }}>
                  ⚠ Latest Legal Rule Version Unavailable Offline
                </div>
                <div className="text-xs" style={{ color: '#7C4D00', marginTop: 4 }}>
                  Using cached rule bundle v2024.1. Re-validate against v2024.2 once reconnected.
                </div>
              </div>
            )}

            <div className="grid-2">
              <div className="card">
                <div className="text-xs text-muted">Pending Sync</div>
                <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--warning)' }}>{pendingCount}</div>
              </div>
              <div className="card">
                <div className="text-xs text-muted">Failed Sync</div>
                <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--danger)' }}>{failedCount}</div>
              </div>
            </div>

            <button type="button" className="btn btn-primary btn-block" onClick={handleSyncNow}>
              <RefreshCw size={16} />
              Sync Now
            </button>

            <div className="section-header">
              <h2 className="section-title">Saved Local Inspections</h2>
            </div>

            {offlineQueue.map((item) => (
              <div key={item.id} className="card">
                <div className="flex-between" style={{ marginBottom: 4 }}>
                  <span className="text-xs mono text-muted">{item.id}</span>
                  <span
                    className={`badge ${
                      item.syncStatus === 'Synced'
                        ? 'badge-success'
                        : item.syncStatus === 'Failed Sync'
                        ? 'badge-danger'
                        : 'badge-warning'
                    }`}
                  >
                    {item.syncStatus}
                  </span>
                </div>
                <div className="text-sm fw-700">{item.productName}</div>
                <div className="text-xs text-muted">{item.capturedAt} • {item.ruleVersionCached}</div>
                {item.errorNote && (
                  <div className="text-xs" style={{ color: 'var(--danger)', marginTop: 4 }}>
                    {item.errorNote}
                  </div>
                )}
              </div>
            ))}
          </div>
        </div>
      </>
    );
  }

  return (
    <>
      <MobileHeader
        title={
          activeTab === 'home'
            ? 'PackSure AI'
            : activeTab === 'inspections'
            ? 'Field Inspections'
            : activeTab === 'complaints'
            ? 'Citizen Complaints'
            : activeTab === 'cases'
            ? 'Case History'
            : 'Inspector Profile'
        }
        subtitle={
          activeTab === 'home'
            ? 'Insp. R. Deshmukh • Pune Division'
            : activeTab === 'complaints'
            ? `${pendingComplaintsCount} open complaints`
            : activeTab === 'cases'
            ? `${cases.length} recorded inspections`
            : undefined
        }
        navy
        rightSlot={
          <button
            type="button"
            className="badge"
            style={{
              background: isOffline ? 'rgba(251,191,36,0.2)' : 'rgba(255,255,255,0.14)',
              color: isOffline ? '#FDE68A' : '#FFFFFF',
            }}
            onClick={() => setSubScreen('offline')}
          >
            {isOffline ? <WifiOff size={12} /> : <Wifi size={12} />}
            {isOffline ? 'Offline' : 'Online'}
          </button>
        }
      />

      <div className="screen-body">
        <div className="page-pad">
          {/* SCREEN 1: INSPECTOR HOME */}
          {activeTab === 'home' && (
            <>
              <div
                className="card"
                style={{
                  background: 'linear-gradient(135deg, var(--navy-800) 0%, var(--navy-700) 60%, var(--teal-700) 100%)',
                  color: '#FFFFFF',
                  border: 'none',
                }}
              >
                <div className="flex-between" style={{ marginBottom: 10 }}>
                  <div>
                    <div style={{ fontSize: 12, opacity: 0.8 }}>Good Afternoon,</div>
                    <div style={{ fontSize: 18, fontWeight: 800 }}>Insp. R. Deshmukh</div>
                  </div>
                  <span className="badge" style={{ background: 'rgba(255,255,255,0.16)', color: '#fff' }}>
                    ID: LM-2048
                  </span>
                </div>

                <button
                  type="button"
                  className="btn btn-teal btn-block"
                  onClick={() => launchInspection('start')}
                >
                  <Camera size={18} />
                  Start New Inspection
                </button>
              </div>

              {/* Metrics Grid (Derived from live state) */}
              <div className="grid-2">
                <div className="card">
                  <div className="text-xs text-muted">Total Inspections</div>
                  <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--navy-800)' }}>{cases.length}</div>
                  <div className="text-xs" style={{ color: 'var(--success)' }}>
                    {cases.filter((c) => c.status === 'Compliant' || c.status === 'Override - Compliant').length} Compliant
                  </div>
                </div>
                <div className="card">
                  <div className="text-xs text-muted">Confirmed Violations</div>
                  <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--danger)' }}>
                    {cases.filter((c) => c.status === 'Confirmed Violation').length}
                  </div>
                  <div className="text-xs text-muted">
                    {cases.filter((c) => c.status === 'Pending Review').length} Pending Review
                  </div>
                </div>
                <div className="card">
                  <div className="text-xs text-muted">Citizen Complaints</div>
                  <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--warning)' }}>{pendingComplaintsCount}</div>
                  <div className="text-xs text-muted">Needs action</div>
                </div>
                <div className="card">
                  <div className="text-xs text-muted">High-Priority Queue</div>
                  <div style={{ fontSize: 22, fontWeight: 800, color: 'var(--navy-800)' }}>
                    {SAMPLE_PRODUCTS.filter((p) => p.riskScore === 'High').length}
                  </div>
                  <div className="text-xs text-muted">Risk triage ready</div>
                </div>
              </div>

              {/* Quick Actions */}
              <div className="section-header">
                <h2 className="section-title">Quick Actions</h2>
              </div>
              <div className="grid-2">
                <button
                  type="button"
                  className="card card-interactive flex-row"
                  onClick={() => setActiveTab('complaints')}
                  style={{ textAlign: 'left' }}
                >
                  <MessageSquareWarning size={18} color="var(--warning)" />
                  <span className="text-xs fw-700">View Complaints</span>
                </button>
                <button
                  type="button"
                  className="card card-interactive flex-row"
                  onClick={() => setActiveTab('cases')}
                  style={{ textAlign: 'left' }}
                >
                  <Briefcase size={18} color="var(--navy-800)" />
                  <span className="text-xs fw-700">View Cases</span>
                </button>
                <button
                  type="button"
                  className="card card-interactive flex-row"
                  onClick={() => setSubScreen('risk')}
                  style={{ textAlign: 'left' }}
                >
                  <Flame size={18} color="var(--danger)" />
                  <span className="text-xs fw-700">Risk Priority</span>
                </button>
                <button
                  type="button"
                  className="card card-interactive flex-row"
                  onClick={() => setSubScreen('rules')}
                  style={{ textAlign: 'left' }}
                >
                  <BookOpen size={18} color="var(--teal-600)" />
                  <span className="text-xs fw-700">Rule Engine</span>
                </button>
              </div>

              {/* Quick Jump to Signature Screens */}
              <div className="card" style={{ background: 'var(--teal-50)', borderColor: 'var(--teal-100)' }}>
                <div className="text-xs fw-700" style={{ color: 'var(--teal-700)', marginBottom: 8 }}>
                  DEMO SHORTCUTS — KEY SCREENS
                </div>
                <div className="grid-2">
                  <button
                    type="button"
                    className="btn btn-sm btn-secondary"
                    onClick={() => launchInspection('camera', SAMPLE_PRODUCTS[0])}
                  >
                    Smart Camera
                  </button>
                  <button
                    type="button"
                    className="btn btn-sm btn-secondary"
                    onClick={() => launchInspection('evidence', SAMPLE_PRODUCTS[0])}
                  >
                    Evidence Review
                  </button>
                </div>
              </div>

              {/* Recent Inspections */}
              <div className="section-header">
                <h2 className="section-title">Recent Inspections</h2>
                <button type="button" className="section-action" onClick={() => setActiveTab('cases')}>
                  See all
                </button>
              </div>
              {cases.slice(0, 2).map((c) => (
                <div key={c.inspectionId} className="card">
                  <div className="flex-between" style={{ marginBottom: 4 }}>
                    <span className="text-xs mono text-muted">{c.inspectionId}</span>
                    <span
                      className={`badge ${
                        c.status === 'Confirmed Violation'
                          ? 'badge-danger'
                          : c.status === 'Compliant' || c.status === 'Override - Compliant'
                          ? 'badge-success'
                          : 'badge-warning'
                      }`}
                    >
                      {c.status}
                    </span>
                  </div>
                  <div className="text-sm fw-700">{c.productName}</div>
                  <div className="text-xs text-muted">{c.date} • {c.findings}</div>
                </div>
              ))}
            </>
          )}

          {/* INSPECTIONS TAB */}
          {activeTab === 'inspections' && (
            <>
              <button
                type="button"
                className="btn btn-primary btn-block"
                onClick={() => launchInspection('start')}
              >
                <Camera size={18} />
                New Package Inspection
              </button>

              <div className="section-header">
                <h2 className="section-title">Inspector Tools</h2>
              </div>
              <button
                type="button"
                className="card card-interactive flex-between"
                onClick={() => setSubScreen('rules')}
              >
                <div className="flex-row">
                  <BookOpen size={18} color="var(--teal-600)" />
                  <div style={{ textAlign: 'left' }}>
                    <div className="text-sm fw-700">Legal Rule Version Engine</div>
                    <div className="text-xs text-muted">Browse Rules 2011 & compare versions</div>
                  </div>
                </div>
                <ChevronRight size={18} color="var(--text-muted)" />
              </button>

              <button
                type="button"
                className="card card-interactive flex-between"
                onClick={() => setSubScreen('risk')}
              >
                <div className="flex-row">
                  <Flame size={18} color="var(--danger)" />
                  <div style={{ textAlign: 'left' }}>
                    <div className="text-sm fw-700">Risk-Based Prioritization</div>
                    <div className="text-xs text-muted">High / Medium / Low inspection queue</div>
                  </div>
                </div>
                <ChevronRight size={18} color="var(--text-muted)" />
              </button>

              <button
                type="button"
                className="card card-interactive flex-between"
                onClick={() => setSubScreen('offline')}
              >
                <div className="flex-row">
                  <CloudOff size={18} color="var(--warning)" />
                  <div style={{ textAlign: 'left' }}>
                    <div className="text-sm fw-700">Offline Mode & Sync Queue</div>
                    <div className="text-xs text-muted">{offlineQueue.length} local records</div>
                  </div>
                </div>
                <ChevronRight size={18} color="var(--text-muted)" />
              </button>
            </>
          )}

          {/* SCREEN 10: CITIZEN COMPLAINTS */}
          {activeTab === 'complaints' && (
            <>
              <div className="flex-row" style={{ gap: 6 }}>
                {(['All', 'High', 'Pending'] as const).map((f) => (
                  <button
                    key={f}
                    type="button"
                    className="btn btn-sm"
                    style={{
                      background: complaintFilter === f ? 'var(--navy-800)' : 'var(--surface)',
                      color: complaintFilter === f ? '#fff' : 'var(--text-secondary)',
                      border: '1px solid var(--border)',
                    }}
                    onClick={() => setComplaintFilter(f)}
                  >
                    {f}
                  </button>
                ))}
              </div>

              {complaints
                .filter((c) => {
                  if (complaintFilter === 'High') return c.priority === 'High';
                  if (complaintFilter === 'Pending') return c.status !== 'Resolved';
                  return true;
                })
                .map((cmp) => (
                  <div key={cmp.id} className="card">
                    <div className="flex-between" style={{ marginBottom: 6 }}>
                      <span className="text-xs mono fw-700">{cmp.id}</span>
                      <div className="flex-row" style={{ gap: 6 }}>
                        <span
                          className={`badge ${
                            cmp.priority === 'High'
                              ? 'badge-danger'
                              : cmp.priority === 'Medium'
                              ? 'badge-warning'
                              : 'badge-muted'
                          }`}
                        >
                          {cmp.priority}
                        </span>
                        <span className="badge badge-navy">{cmp.status}</span>
                      </div>
                    </div>
                    <div className="text-sm fw-700">{cmp.productName}</div>
                    <div className="text-xs text-muted flex-row" style={{ margin: '4px 0' }}>
                      <MapPin size={12} /> {cmp.location} • <Clock size={12} /> {cmp.timestamp}
                    </div>
                    <div className="text-xs" style={{ marginBottom: 10 }}>
                      <strong>Reason:</strong> {cmp.reason}
                    </div>
                    <div className="grid-2">
                      <button
                        type="button"
                        className="btn btn-sm btn-secondary"
                        onClick={() => setActiveComplaint(cmp)}
                      >
                        Review / Assign
                      </button>
                      <button
                        type="button"
                        className="btn btn-sm btn-teal"
                        onClick={() => {
                          const prod =
                            SAMPLE_PRODUCTS.find((p) => p.id === cmp.productId) ?? SAMPLE_PRODUCTS[0];
                          updateComplaintStatus(cmp.id, 'Inspection Initiated');
                          launchInspection('start', prod, cmp.id);
                        }}
                      >
                        Convert to Inspection
                      </button>
                    </div>
                  </div>
                ))}
            </>
          )}

          {/* SCREEN 9: CASE HISTORY */}
          {activeTab === 'cases' && (
            <>
              <div className="form-field">
                <label htmlFor="case-search" className="form-label">Search Cases</label>
                <input
                  id="case-search"
                  type="search"
                  className="form-input"
                  placeholder="Search by product, ID, or manufacturer..."
                  value={caseSearch}
                  onChange={(e) => setCaseSearch(e.target.value)}
                />
              </div>

              <div className="flex-row" style={{ gap: 6 }}>
                {(['All', 'Violations', 'Compliant'] as const).map((f) => (
                  <button
                    key={f}
                    type="button"
                    className="btn btn-sm"
                    style={{
                      background: caseFilter === f ? 'var(--navy-800)' : 'var(--surface)',
                      color: caseFilter === f ? '#fff' : 'var(--text-secondary)',
                      border: '1px solid var(--border)',
                    }}
                    onClick={() => setCaseFilter(f)}
                  >
                    {f}
                  </button>
                ))}
              </div>

              {cases
                .filter((c) => {
                  const matchesFilter =
                    caseFilter === 'All' ||
                    (caseFilter === 'Violations' && c.status === 'Confirmed Violation') ||
                    (caseFilter === 'Compliant' &&
                      (c.status === 'Compliant' || c.status === 'Override - Compliant'));
                  const q = caseSearch.trim().toLowerCase();
                  const matchesQuery =
                    !q ||
                    c.productName.toLowerCase().includes(q) ||
                    c.manufacturer.toLowerCase().includes(q) ||
                    c.inspectionId.toLowerCase().includes(q);
                  return matchesFilter && matchesQuery;
                })
                .map((c) => (
                <div key={c.inspectionId} className="card">
                  <div className="flex-between" style={{ marginBottom: 6 }}>
                    <span className="text-xs mono fw-700">{c.inspectionId}</span>
                    <span
                      className={`badge ${
                        c.status === 'Confirmed Violation'
                          ? 'badge-danger'
                          : c.status === 'Compliant' || c.status === 'Override - Compliant'
                          ? 'badge-success'
                          : 'badge-warning'
                      }`}
                    >
                      {c.status}
                    </span>
                  </div>
                  <div className="text-sm fw-700">{c.productName}</div>
                  <div className="text-xs text-muted" style={{ marginBottom: 6 }}>
                    {c.manufacturer} • {c.date}
                  </div>
                  <div className="text-xs" style={{ marginBottom: 6 }}>{c.findings}</div>
                  <div className="flex-between text-xs text-muted">
                    <span>{c.inspector} • {c.ruleVersionUsed}</span>
                    <span>Wt: {c.actualWeight ?? c.declaredWeight}</span>
                  </div>
                  <div className="flex-between" style={{ marginTop: 8 }}>
                    {c.sourceComplaintId ? (
                      <span className="badge badge-teal mono">From {c.sourceComplaintId}</span>
                    ) : (
                      <span />
                    )}
                    <button
                      type="button"
                      className="btn btn-sm btn-secondary"
                      onClick={() => setSelectedHistoricalCase(c)}
                    >
                      Rule Snapshot ({c.ruleVersionUsed})
                    </button>
                  </div>
                  {c.previousConfirmedCases > 0 && (
                    <div className="badge badge-danger" style={{ marginTop: 8 }}>
                      <AlertTriangle size={11} />
                      {c.previousConfirmedCases} Previous Confirmed Case(s) in Registry
                    </div>
                  )}
                </div>
              ))}
            </>
          )}

          {/* PROFILE TAB */}
          {activeTab === 'profile' && (
            <>
              <div className="card flex-row" style={{ gap: 12 }}>
                <div
                  style={{
                    width: 52,
                    height: 52,
                    borderRadius: 16,
                    background: 'var(--navy-800)',
                    color: '#fff',
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'center',
                    fontWeight: 800,
                    fontSize: 18,
                  }}
                >
                  RD
                </div>
                <div>
                  <div className="text-sm fw-700">Insp. Rajesh Deshmukh</div>
                  <div className="text-xs text-muted">Legal Metrology Officer • Pune Division</div>
                  <span className="badge badge-teal" style={{ marginTop: 4 }}>Badge #LM-2048</span>
                </div>
              </div>

              <div className="card flex-between">
                <div>
                  <div className="text-sm fw-700">Offline Field Mode</div>
                  <div className="text-xs text-muted">Cache inspections when signal is low</div>
                </div>
                <button type="button" className="btn btn-sm btn-secondary" onClick={onToggleOffline}>
                  {isOffline ? 'Disable' : 'Enable'}
                </button>
              </div>

              <button
                type="button"
                className="btn btn-secondary btn-block"
                onClick={onSwitchRole}
              >
                <LogOut size={16} />
                Switch Role / Sign Out
              </button>
            </>
          )}
        </div>
      </div>

      <BottomNav tabs={navTabs} activeTab={activeTab} onSelect={(id) => setActiveTab(id as InspectorTab)} />

      {/* Complaint Action Sheet */}
      <NativeDialog
        open={Boolean(activeComplaint)}
        onClose={() => setActiveComplaint(null)}
        title={`Manage ${activeComplaint?.id ?? ''}`}
        variant="sheet"
      >
        {activeComplaint && (
          <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
            <div className="text-sm fw-700">{activeComplaint.productName}</div>
            <div className="text-xs text-muted">{activeComplaint.description}</div>
            <div className="grid-2">
              <button
                type="button"
                className="btn btn-sm btn-secondary"
                onClick={() => {
                  updateComplaintStatus(activeComplaint.id, 'Assigned', 'Insp. R. Deshmukh');
                  setActiveComplaint(null);
                  onToast('Assigned to Insp. R. Deshmukh');
                }}
              >
                Assign to Me
              </button>
              <button
                type="button"
                className="btn btn-sm btn-secondary"
                onClick={() => {
                  updateComplaintStatus(activeComplaint.id, 'Under Review');
                  setActiveComplaint(null);
                  onToast('Requested clearer photo from citizen');
                }}
              >
                Request Info
              </button>
              <button
                type="button"
                className="btn btn-sm btn-success"
                onClick={() => {
                  updateComplaintStatus(activeComplaint.id, 'Resolved');
                  setActiveComplaint(null);
                  onToast('Complaint marked Resolved');
                }}
              >
                <CheckCircle2 size={14} />
                Resolve
              </button>
              <button
                type="button"
                className="btn btn-sm btn-primary"
                onClick={() => {
                  const prod =
                    SAMPLE_PRODUCTS.find((p) => p.id === activeComplaint.productId) ??
                    SAMPLE_PRODUCTS[0];
                  updateComplaintStatus(activeComplaint.id, 'Inspection Initiated');
                  setActiveComplaint(null);
                  launchInspection('start', prod, activeComplaint.id);
                }}
              >
                Inspect Now
              </button>
            </div>
          </div>
        )}
      </NativeDialog>

      {/* Historical Case Rule Snapshot Modal */}
      <NativeDialog
        open={Boolean(selectedHistoricalCase)}
        onClose={() => setSelectedHistoricalCase(null)}
        title={`Rule Snapshot • ${selectedHistoricalCase?.inspectionId ?? ''}`}
        variant="sheet"
      >
        {selectedHistoricalCase && (
          <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
            <div className="badge badge-navy" style={{ alignSelf: 'flex-start' }}>
              Retained Rule Version: {selectedHistoricalCase.ruleVersionUsed}
            </div>
            <div className="text-xs text-muted">
              Immutable snapshot captured during original inspection on {selectedHistoricalCase.date}. Newer rule updates do not alter this record.
            </div>
            {(selectedHistoricalCase.ruleSnapshot ?? LEGAL_RULES_DEMO).map((r) => (
              <div key={r.ruleId} className="card" style={{ padding: 10 }}>
                <div className="flex-between">
                  <span className="text-xs mono fw-700">{r.ruleId}</span>
                  <span className="badge badge-muted">{r.version}</span>
                </div>
                <div className="text-xs fw-600" style={{ marginTop: 2 }}>{r.title}</div>
                <div className="text-xs text-muted" style={{ marginTop: 2 }}>{r.sourceExcerpt}</div>
              </div>
            ))}
          </div>
        )}
      </NativeDialog>
    </>
  );
};
