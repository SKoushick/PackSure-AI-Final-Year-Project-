import React, { useCallback, useRef, useState } from 'react';
import { PhoneFrame } from './components/MobileShell';
import { PackSureProvider, usePackSureStore } from './context/PackSureStore';
import { AuthScreens } from './screens/AuthScreens';
import { InspectorApp } from './screens/inspector/InspectorApp';
import { CustomerApp } from './screens/customer/CustomerApp';
import { SellerApp } from './screens/seller/SellerApp';
import { AuthScreen, UserRole } from './types';

function AppContent() {
  const [authScreen, setAuthScreen] = useState<AuthScreen>('splash');
  const [role, setRole] = useState<UserRole | null>(null);
  const { isOffline, toggleOffline } = usePackSureStore();
  const [toast, setToast] = useState<string | null>(null);
  const toastTimer = useRef<number | null>(null);

  const showToast = useCallback((msg: string) => {
    setToast(msg);
    if (toastTimer.current) window.clearTimeout(toastTimer.current);
    toastTimer.current = window.setTimeout(() => {
      setToast(null);
    }, 2600);
  }, []);

  const statusBarTone =
    authScreen === 'splash' || role !== null ? 'dark' : 'light';

  return (
    <PhoneFrame
      statusBarTone={statusBarTone}
      isOffline={isOffline}
      toastMessage={toast}
    >
      {role === null ? (
        <AuthScreens
          screen={authScreen}
          onNavigate={setAuthScreen}
          onSelectRole={(selected) => {
            setRole(selected);
            showToast(`Signed in as ${selected.toUpperCase()}`);
          }}
        />
      ) : role === 'inspector' ? (
        <InspectorApp
          isOffline={isOffline}
          onToggleOffline={() => {
            const next = toggleOffline();
            showToast(next ? 'Offline Mode Enabled' : 'Back Online');
          }}
          onSwitchRole={() => {
            setRole(null);
            setAuthScreen('role-select');
          }}
          onToast={showToast}
        />
      ) : role === 'customer' ? (
        <CustomerApp
          onSwitchRole={() => {
            setRole(null);
            setAuthScreen('role-select');
          }}
          onToast={showToast}
        />
      ) : (
        <SellerApp
          onSwitchRole={() => {
            setRole(null);
            setAuthScreen('role-select');
          }}
          onToast={showToast}
        />
      )}
    </PhoneFrame>
  );
}

export function App() {
  return (
    <PackSureProvider>
      <AppContent />
    </PackSureProvider>
  );
}

export default App;
