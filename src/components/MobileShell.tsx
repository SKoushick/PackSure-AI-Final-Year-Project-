import React, { useEffect, useRef } from 'react';
import { ArrowLeft, Wifi, WifiOff, Battery, Signal, X } from 'lucide-react';

interface PhoneFrameProps {
  children: React.ReactNode;
  statusBarTone?: 'dark' | 'light' | 'camera';
  isOffline?: boolean;
  toastMessage?: string | null;
}

export const PhoneFrame: React.FC<PhoneFrameProps> = ({
  children,
  statusBarTone = 'light',
  isOffline = false,
  toastMessage,
}) => {
  return (
    <div className="device-stage">
      <div className="phone-shell" role="application" aria-label="PackSure AI Mobile Application">
        <div className={`android-status-bar ${statusBarTone}`}>
          <span>13:40</span>
          <div className="status-icons">
            {isOffline ? (
              <span className="flex-row" style={{ gap: 4, color: '#FBBF24' }}>
                <WifiOff size={12} />
                <span style={{ fontSize: 10 }}>OFFLINE</span>
              </span>
            ) : (
              <>
                <Signal size={12} />
                <Wifi size={12} />
              </>
            )}
            <span className="flex-row" style={{ gap: 3 }}>
              <Battery size={13} />
              <span style={{ fontSize: 10 }}>88%</span>
            </span>
          </div>
        </div>

        {children}

        {toastMessage && (
          <div className="mobile-toast" role="status" aria-live="polite">
            {toastMessage}
          </div>
        )}

        <div className={`android-nav-pill ${statusBarTone === 'camera' ? 'dark' : ''}`}>
          <span />
        </div>
      </div>
    </div>
  );
};

interface MobileHeaderProps {
  title: string;
  subtitle?: string;
  onBack?: () => void;
  navy?: boolean;
  rightSlot?: React.ReactNode;
}

export const MobileHeader: React.FC<MobileHeaderProps> = ({
  title,
  subtitle,
  onBack,
  navy = false,
  rightSlot,
}) => {
  return (
    <header className={`mobile-header ${navy ? 'navy' : ''}`}>
      {onBack && (
        <button
          type="button"
          className="header-back-btn"
          onClick={onBack}
          aria-label="Go back"
        >
          <ArrowLeft size={20} />
        </button>
      )}
      <div className="header-title-wrap">
        <h1 className="header-title">{title}</h1>
        {subtitle && <p className="header-subtitle">{subtitle}</p>}
      </div>
      {rightSlot && <div>{rightSlot}</div>}
    </header>
  );
};

export interface NavTab {
  id: string;
  label: string;
  icon: React.ReactNode;
  badge?: number;
}

interface BottomNavProps {
  tabs: NavTab[];
  activeTab: string;
  onSelect: (id: string) => void;
}

export const BottomNav: React.FC<BottomNavProps> = ({ tabs, activeTab, onSelect }) => {
  return (
    <nav className="bottom-nav" aria-label="Primary navigation">
      {tabs.map((tab) => {
        const active = tab.id === activeTab;
        return (
          <button
            key={tab.id}
            type="button"
            className={`bottom-nav-item ${active ? 'active' : ''}`}
            onClick={() => onSelect(tab.id)}
            aria-current={active ? 'page' : undefined}
          >
            {tab.icon}
            <span>{tab.label}</span>
            {tab.badge && tab.badge > 0 ? (
              <span className="nav-badge">{tab.badge}</span>
            ) : null}
          </button>
        );
      })}
    </nav>
  );
};

interface NativeDialogProps {
  open: boolean;
  onClose: () => void;
  title: string;
  variant?: 'sheet' | 'modal';
  children: React.ReactNode;
}

export const NativeDialog: React.FC<NativeDialogProps> = ({
  open,
  onClose,
  title,
  variant = 'sheet',
  children,
}) => {
  const ref = useRef<HTMLDialogElement>(null);
  const titleId = React.useId();

  useEffect(() => {
    const dialog = ref.current;
    if (!dialog) return;

    if (open && !dialog.open) {
      dialog.showModal();
    } else if (!open && dialog.open) {
      dialog.close();
    }
  }, [open]);

  // Fallback light-dismiss for browsers without closedby="any"
  useEffect(() => {
    const dialog = ref.current;
    if (!dialog) return;

    const handleClose = () => {
      dialog.returnValue = '';
      onClose();
    };

    const handleClick = (event: MouseEvent) => {
      if ('closedBy' in HTMLDialogElement.prototype) return;
      if (event.target !== dialog) return;
      const rect = dialog.getBoundingClientRect();
      const inside =
        rect.top <= event.clientY &&
        event.clientY <= rect.top + rect.height &&
        rect.left <= event.clientX &&
        event.clientX <= rect.left + rect.width;
      if (!inside) dialog.close();
    };

    dialog.addEventListener('close', handleClose);
    dialog.addEventListener('click', handleClick);
    return () => {
      dialog.removeEventListener('close', handleClose);
      dialog.removeEventListener('click', handleClick);
    };
  }, [onClose]);

  return (
    <dialog
      ref={ref}
      className={variant === 'sheet' ? 'mobile-sheet' : 'mobile-modal'}
      aria-labelledby={titleId}
      {...({ closedby: 'any' } as Record<string, string>)}
    >
      {variant === 'sheet' && <div className="sheet-handle" aria-hidden="true" />}
      <div className="sheet-header">
        <h1 id={titleId} className="sheet-title">{title}</h1>
        <button
          type="button"
          className="header-back-btn"
          onClick={() => ref.current?.close()}
          aria-label="Close dialog"
          style={{ width: 34, height: 34 }}
        >
          <X size={18} />
        </button>
      </div>
      <div className="sheet-body">{children}</div>
    </dialog>
  );
};
