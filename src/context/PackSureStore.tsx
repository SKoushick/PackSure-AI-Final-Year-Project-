import React, { createContext, useCallback, useContext, useEffect, useState } from 'react';
import {
  INITIAL_CASES,
  INITIAL_COMPLAINTS,
  INITIAL_OFFLINE_QUEUE,
  LEGAL_RULES_DEMO,
} from '../data/mockData';
import {
  CaseRecord,
  ComplaintRecord,
  OfflineQueueItem,
} from '../types';

export const STORAGE_KEY = 'packsure_ai_state_v1';
export const SCHEMA_VERSION = 1;

export interface CustomerCorrectionRecord {
  productId: string;
  productName: string;
  mrp: string;
  qty: string;
  status: 'Unverified';
  submittedAt: string;
}

export interface PersistedState {
  schemaVersion: number;
  cases: CaseRecord[];
  complaints: ComplaintRecord[];
  offlineQueue: OfflineQueueItem[];
  lastSync: string;
  isOffline: boolean;
  customerCorrections: Record<string, CustomerCorrectionRecord>;
}

function getDefaultState(): PersistedState {
  return {
    schemaVersion: SCHEMA_VERSION,
    cases: INITIAL_CASES.map((c) => ({
      ...c,
      ruleSnapshot: LEGAL_RULES_DEMO.map((r) => ({ ...r })),
    })),
    complaints: INITIAL_COMPLAINTS,
    offlineQueue: INITIAL_OFFLINE_QUEUE,
    lastSync: 'Today, 09:45 AM',
    isOffline: false,
    customerCorrections: {},
  };
}

function migrateState(parsed: unknown): PersistedState {
  const fallback = getDefaultState();
  if (!parsed || typeof parsed !== 'object') return fallback;
  const record = parsed as Partial<PersistedState>;

  // Safe migration if schemaVersion is older or missing
  return {
    schemaVersion: SCHEMA_VERSION,
    cases: Array.isArray(record.cases) ? record.cases : fallback.cases,
    complaints: Array.isArray(record.complaints) ? record.complaints : fallback.complaints,
    offlineQueue: Array.isArray(record.offlineQueue) ? record.offlineQueue : fallback.offlineQueue,
    lastSync: typeof record.lastSync === 'string' ? record.lastSync : fallback.lastSync,
    isOffline: typeof record.isOffline === 'boolean' ? record.isOffline : fallback.isOffline,
    customerCorrections:
      record.customerCorrections && typeof record.customerCorrections === 'object'
        ? record.customerCorrections
        : {},
  };
}

function loadFromStorage(): PersistedState {
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (!raw) return getDefaultState();
    return migrateState(JSON.parse(raw));
  } catch {
    return getDefaultState();
  }
}

function saveToStorage(state: PersistedState): void {
  try {
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
  } catch {
    // Ignore storage quota or private-browsing errors safely
  }
}

interface PackSureContextValue extends PersistedState {
  toggleOffline: () => boolean;
  addCase: (newCase: CaseRecord, queueOffline?: boolean) => void;
  addComplaint: (complaint: ComplaintRecord) => void;
  updateComplaintStatus: (
    id: string,
    status: ComplaintRecord['status'],
    assignedTo?: string
  ) => void;
  syncOfflineQueue: () => number;
  saveCustomerCorrection: (correction: CustomerCorrectionRecord) => void;
  resetDemoState: () => void;
}

const PackSureContext = createContext<PackSureContextValue | null>(null);

export const PackSureProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [state, setState] = useState<PersistedState>(() => loadFromStorage());

  useEffect(() => {
    saveToStorage(state);
  }, [state]);

  const toggleOffline = useCallback(() => {
    let nextOffline = false;
    setState((prev) => {
      nextOffline = !prev.isOffline;
      return { ...prev, isOffline: nextOffline };
    });
    return nextOffline;
  }, []);

  const addCase = useCallback((newCase: CaseRecord, queueOffline = false) => {
    setState((prev) => {
      // Prevent duplicate cases by inspectionId
      const exists = prev.cases.some((c) => c.inspectionId === newCase.inspectionId);
      const nextCases = exists ? prev.cases : [newCase, ...prev.cases];

      let nextQueue = prev.offlineQueue;
      if (queueOffline && !prev.offlineQueue.some((q) => q.id === newCase.inspectionId)) {
        nextQueue = [
          {
            id: newCase.inspectionId,
            productName: newCase.productName,
            capturedAt: 'Just now (Offline)',
            syncStatus: 'Pending Sync',
            ruleVersionCached: newCase.ruleVersionUsed,
          },
          ...prev.offlineQueue,
        ];
      }

      // If converted from a complaint, update its status to Inspection Initiated
      const nextComplaints = newCase.sourceComplaintId
        ? prev.complaints.map((cmp) =>
            cmp.id === newCase.sourceComplaintId
              ? { ...cmp, status: 'Inspection Initiated' as const }
              : cmp
          )
        : prev.complaints;

      return {
        ...prev,
        cases: nextCases,
        offlineQueue: nextQueue,
        complaints: nextComplaints,
      };
    });
  }, []);

  const addComplaint = useCallback((complaint: ComplaintRecord) => {
    setState((prev) => {
      if (prev.complaints.some((c) => c.id === complaint.id)) return prev;
      return {
        ...prev,
        complaints: [complaint, ...prev.complaints],
      };
    });
  }, []);

  const updateComplaintStatus = useCallback(
    (id: string, status: ComplaintRecord['status'], assignedTo?: string) => {
      setState((prev) => ({
        ...prev,
        complaints: prev.complaints.map((c) =>
          c.id === id
            ? { ...c, status, assignedTo: assignedTo ?? c.assignedTo }
            : c
        ),
      }));
    },
    []
  );

  const syncOfflineQueue = useCallback(() => {
    let syncedCount = 0;
    setState((prev) => {
      if (prev.isOffline) return prev;
      const pendingOrFailed = prev.offlineQueue.filter((q) => q.syncStatus !== 'Synced');
      syncedCount = pendingOrFailed.length;
      if (syncedCount === 0) return prev;

      const seen = new Set<string>();
      const dedupedQueue = prev.offlineQueue
        .filter((item) => {
          if (seen.has(item.id)) return false;
          seen.add(item.id);
          return true;
        })
        .map((item) => ({
          ...item,
          syncStatus: 'Synced' as const,
          errorNote: undefined,
        }));

      return {
        ...prev,
        offlineQueue: dedupedQueue,
        lastSync: 'Just now (16:12)',
      };
    });
    return syncedCount;
  }, []);

  const saveCustomerCorrection = useCallback((correction: CustomerCorrectionRecord) => {
    // Stored strictly in customerCorrections, never mutating inspector-verified cases
    setState((prev) => ({
      ...prev,
      customerCorrections: {
        ...prev.customerCorrections,
        [correction.productId]: correction,
      },
    }));
  }, []);

  const resetDemoState = useCallback(() => {
    const fresh = getDefaultState();
    setState(fresh);
    saveToStorage(fresh);
  }, []);

  return (
    <PackSureContext.Provider
      value={{
        ...state,
        toggleOffline,
        addCase,
        addComplaint,
        updateComplaintStatus,
        syncOfflineQueue,
        saveCustomerCorrection,
        resetDemoState,
      }}
    >
      {children}
    </PackSureContext.Provider>
  );
};

export function usePackSureStore(): PackSureContextValue {
  const ctx = useContext(PackSureContext);
  if (!ctx) {
    throw new Error('usePackSureStore must be used within PackSureProvider');
  }
  return ctx;
}
