import React, { useEffect, useState } from 'react';
import {
  ShieldCheck,
  ScanLine,
  Scale,
  ArrowRight,
  UserCheck,
  ShoppingBag,
  Store,
  Lock,
  Sparkles,
} from 'lucide-react';
import { AuthScreen, UserRole } from '../types';
import { MobileHeader } from '../components/MobileShell';

interface AuthScreensProps {
  screen: AuthScreen;
  onNavigate: (screen: AuthScreen) => void;
  onSelectRole: (role: UserRole) => void;
}

export const AuthScreens: React.FC<AuthScreensProps> = ({
  screen,
  onNavigate,
  onSelectRole,
}) => {
  const [employeeId, setEmployeeId] = useState('LM-INSP-2048');
  const [password, setPassword] = useState('••••••••••');

  useEffect(() => {
    if (screen === 'splash') {
      const timer = setTimeout(() => onNavigate('welcome'), 1700);
      return () => clearTimeout(timer);
    }
  }, [screen, onNavigate]);

  if (screen === 'splash') {
    return (
      <div
        className="screen-body"
        style={{
          background: 'linear-gradient(165deg, #0E1F36 0%, #142B4A 58%, #0E6E68 100%)',
          color: '#FFFFFF',
          display: 'flex',
          flexDirection: 'column',
          alignItems: 'center',
          justifyContent: 'space-between',
          padding: '48px 24px 36px',
          textAlign: 'center',
        }}
      >
        <div style={{ fontSize: 11, fontWeight: 600, letterSpacing: '0.12em', opacity: 0.72 }}>
          SIH26034 • LEGAL METROLOGY INDIA
        </div>

        <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 16 }}>
          <div
            style={{
              width: 88,
              height: 88,
              borderRadius: 24,
              background: 'rgba(255,255,255,0.1)',
              border: '1.5px solid rgba(255,255,255,0.22)',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              boxShadow: '0 16px 40px rgba(0,0,0,0.28)',
            }}
          >
            <ShieldCheck size={44} color="#5EEAD4" />
          </div>
          <div>
            <h1 style={{ margin: 0, fontSize: 28, fontWeight: 800, letterSpacing: '-0.02em' }}>
              PackSure AI
            </h1>
            <p style={{ margin: '8px 0 0', fontSize: 13, color: '#99F6E4', fontWeight: 600 }}>
              Scan. Verify. Explain. Inspect. Protect.
            </p>
          </div>
        </div>

        <button
          type="button"
          onClick={() => onNavigate('welcome')}
          style={{
            color: 'rgba(255,255,255,0.75)',
            fontSize: 12,
            fontWeight: 600,
            padding: '10px 18px',
            borderRadius: 99,
            background: 'rgba(255,255,255,0.08)',
          }}
        >
          Tap to continue →
        </button>
      </div>
    );
  }

  if (screen === 'welcome') {
    return (
      <div className="screen-body" style={{ display: 'flex', flexDirection: 'column', justifyContent: 'space-between', padding: 20 }}>
        <div>
          <div
            style={{
              background: 'linear-gradient(135deg, var(--navy-800), var(--teal-700))',
              borderRadius: 20,
              padding: 20,
              color: '#FFFFFF',
              marginBottom: 18,
            }}
          >
            <div className="flex-row" style={{ marginBottom: 12 }}>
              <ShieldCheck size={24} color="#5EEAD4" />
              <span style={{ fontWeight: 800, fontSize: 17 }}>PackSure AI</span>
            </div>
            <h2 style={{ margin: 0, fontSize: 22, fontWeight: 800, lineHeight: 1.2 }}>
              Intelligent Packaged Commodity Inspection
            </h2>
            <p style={{ margin: '10px 0 0', fontSize: 13, color: 'rgba(255,255,255,0.85)', lineHeight: 1.5 }}>
              AI-assisted label verification under the Legal Metrology (Packaged Commodities) Rules, 2011.
            </p>
          </div>

          <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
            <div className="card flex-row" style={{ gap: 12 }}>
              <div style={{ width: 40, height: 40, borderRadius: 12, background: 'var(--teal-100)', color: 'var(--teal-700)', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
                <ScanLine size={20} />
              </div>
              <div>
                <div className="fw-700 text-sm">Smart Camera & OCR Extraction</div>
                <div className="text-xs text-muted">Guided multi-side capture with blur/glare checks and confidence scores.</div>
              </div>
            </div>

            <div className="card flex-row" style={{ gap: 12 }}>
              <div style={{ width: 40, height: 40, borderRadius: 12, background: 'var(--navy-100)', color: 'var(--navy-800)', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
                <Scale size={20} />
              </div>
              <div>
                <div className="fw-700 text-sm">Evidence-Based Legal Validation</div>
                <div className="text-xs text-muted">Versioned rules, highlighted label evidence, and inspector override control.</div>
              </div>
            </div>
          </div>
        </div>

        <div style={{ display: 'flex', flexDirection: 'column', gap: 10, paddingTop: 16 }}>
          <button type="button" className="btn btn-primary btn-block" onClick={() => onNavigate('login')}>
            Sign In to PackSure AI
            <ArrowRight size={18} />
          </button>
          <button type="button" className="btn btn-secondary btn-block" onClick={() => onNavigate('role-select')}>
            <Sparkles size={16} color="var(--teal-600)" />
            Instant Demo Access
          </button>
        </div>
      </div>
    );
  }

  if (screen === 'login') {
    return (
      <>
        <MobileHeader
          title="Sign In"
          subtitle="PackSure AI Portal"
          onBack={() => onNavigate('welcome')}
        />
        <div className="screen-body" style={{ padding: 20, display: 'flex', flexDirection: 'column', justifyContent: 'space-between' }}>
        <form
          onSubmit={(e) => {
            e.preventDefault();
            onNavigate('role-select');
          }}
          style={{ display: 'flex', flexDirection: 'column', gap: 16 }}
        >
          <div>
            <span className="badge badge-teal" style={{ marginBottom: 8 }}>Government & Public Portal</span>
            <h2 style={{ margin: 0, fontSize: 22, fontWeight: 800, color: 'var(--navy-800)' }}>
              Welcome back
            </h2>
            <p className="text-sm text-muted" style={{ margin: '4px 0 0' }}>
              Sign in with your Legal Metrology ID, Seller GSTIN, or Consumer account.
            </p>
          </div>

          <div className="form-field">
            <label htmlFor="login-id" className="form-label">User ID / Mobile / Email</label>
            <input
              id="login-id"
              name="loginId"
              type="text"
              className="form-input"
              value={employeeId}
              onChange={(e) => setEmployeeId(e.target.value)}
              autoComplete="username"
              required
            />
          </div>

          <div className="form-field">
            <label htmlFor="login-pass" className="form-label">Password / PIN</label>
            <input
              id="login-pass"
              name="password"
              type="password"
              className="form-input"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              autoComplete="current-password"
              required
            />
          </div>

          <button type="submit" className="btn btn-primary btn-block" style={{ marginTop: 4 }}>
            <Lock size={16} />
            Continue to Role Selection
          </button>

          <div style={{ textAlign: 'center', fontSize: 12, color: 'var(--text-muted)' }}>or</div>

          <button
            type="button"
            className="btn btn-teal btn-block"
            onClick={() => onNavigate('role-select')}
          >
            <Sparkles size={16} />
            Use Demo Login (No Credentials Needed)
          </button>
        </form>

        <p className="text-xs text-muted" style={{ textAlign: 'center', margin: 0 }}>
          Prototype Mode • Fictional sample data for SIH26034 demonstration
        </p>
        </div>
      </>
    );
  }

  // Role Selection Screen
  return (
    <>
      <MobileHeader
        title="Select Your Role"
        subtitle="SIH26034 Prototype"
        onBack={() => onNavigate('login')}
      />
      <div className="screen-body" style={{ padding: 18, display: 'flex', flexDirection: 'column', gap: 14 }}>
      <div>
        <span className="badge badge-navy">SIH26034 Prototype</span>
        <h2 style={{ margin: '8px 0 4px', fontSize: 21, fontWeight: 800, color: 'var(--navy-800)' }}>
          Choose a Persona
        </h2>
        <p className="text-sm text-muted" style={{ margin: 0 }}>
          Choose a persona to launch its dedicated mobile experience.
        </p>
      </div>

      <button
        type="button"
        className="card card-interactive"
        onClick={() => onSelectRole('inspector')}
        style={{
          textAlign: 'left',
          border: '2px solid var(--navy-800)',
          background: 'linear-gradient(180deg, #FFFFFF 0%, #F4F7FB 100%)',
          display: 'flex',
          flexDirection: 'column',
          gap: 10,
        }}
      >
        <div className="flex-between">
          <div className="flex-row" style={{ gap: 10 }}>
            <div style={{ width: 44, height: 44, borderRadius: 12, background: 'var(--navy-800)', color: '#fff', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
              <UserCheck size={22} />
            </div>
            <div>
              <div style={{ fontSize: 16, fontWeight: 800, color: 'var(--navy-800)' }}>Legal Metrology Inspector</div>
              <div className="text-xs text-muted">Insp. R. Deshmukh • Pune Division</div>
            </div>
          </div>
          <span className="badge badge-teal">Primary</span>
        </div>
        <div className="text-xs text-muted" style={{ lineHeight: 1.45 }}>
          Full field workflow: Smart Camera Feedback, OCR Extraction, Rule Version Engine, Evidence Review, Weight Check & Offline Sync.
        </div>
      </button>

      <button
        type="button"
        className="card card-interactive"
        onClick={() => onSelectRole('customer')}
        style={{ textAlign: 'left', display: 'flex', alignItems: 'center', gap: 12 }}
      >
        <div style={{ width: 44, height: 44, borderRadius: 12, background: 'var(--teal-100)', color: 'var(--teal-700)', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
          <ShoppingBag size={22} />
        </div>
        <div style={{ flex: 1 }}>
          <div style={{ fontSize: 15, fontWeight: 700 }}>Consumer / Citizen</div>
          <div className="text-xs text-muted">
            Verify product labels, compare unit prices, raise & track complaints (EN / हिं / த).
          </div>
        </div>
        <ArrowRight size={18} color="var(--text-muted)" />
      </button>

      <button
        type="button"
        className="card card-interactive"
        onClick={() => onSelectRole('seller')}
        style={{ textAlign: 'left', display: 'flex', alignItems: 'center', gap: 12 }}
      >
        <div style={{ width: 44, height: 44, borderRadius: 12, background: 'var(--warning-bg)', color: '#9A6700', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
          <Store size={22} />
        </div>
        <div style={{ flex: 1 }}>
          <div style={{ fontSize: 15, fontWeight: 700 }}>Product Seller / Packer</div>
          <div className="text-xs text-muted">
            Pre-print label check, fix suggestions, online listing check & pack-size insights.
          </div>
        </div>
        <ArrowRight size={18} color="var(--text-muted)" />
      </button>
    </div>
    </>
  );
};
