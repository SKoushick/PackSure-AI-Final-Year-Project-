import { describe, it, expect, beforeEach, afterEach } from 'vitest';
import { render, screen, fireEvent, cleanup } from '@testing-library/react';
import '@testing-library/jest-dom/vitest';
import App from './App';
import { STORAGE_KEY } from './context/PackSureStore';

describe('PackSure AI Mobile Prototype — Integration & Persistence', () => {
  beforeEach(() => {
    window.localStorage.clear();
    if (!HTMLDialogElement.prototype.showModal) {
      HTMLDialogElement.prototype.showModal = function () {
        this.setAttribute('open', '');
      };
    }
    if (!HTMLDialogElement.prototype.close) {
      HTMLDialogElement.prototype.close = function () {
        this.removeAttribute('open');
      };
    }
  });

  afterEach(() => {
    cleanup();
  });

  it('navigates from Splash -> Welcome -> Login -> Role Select -> Inspector Home', () => {
    render(<App />);
    expect(screen.getByText('PackSure AI')).toBeInTheDocument();

    fireEvent.click(screen.getByRole('button', { name: /Tap to continue/i }));
    expect(screen.getByText(/Intelligent Packaged Commodity Inspection/i)).toBeInTheDocument();

    fireEvent.click(screen.getByRole('button', { name: /Sign In to PackSure AI/i }));
    expect(screen.getByText('Welcome back')).toBeInTheDocument();

    fireEvent.click(screen.getByRole('button', { name: /Use Demo Login/i }));
    expect(screen.getByText('Choose a Persona')).toBeInTheDocument();

    fireEvent.click(screen.getByRole('button', { name: /Legal Metrology Inspector/i }));
    expect(screen.getByRole('button', { name: /Start New Inspection/i })).toBeInTheDocument();
  });

  it('prevents processing camera capture when Front or Back panel is deleted', () => {
    render(<App />);
    fireEvent.click(screen.getByRole('button', { name: /Tap to continue/i }));
    fireEvent.click(screen.getByRole('button', { name: /Instant Demo Access/i }));
    fireEvent.click(screen.getByRole('button', { name: /Legal Metrology Inspector/i }));
    fireEvent.click(screen.getByRole('button', { name: /Start New Inspection/i }));
    fireEvent.click(screen.getByRole('button', { name: /Camera Capture/i }));

    fireEvent.click(screen.getByRole('button', { name: /back Panel/i }));
    fireEvent.click(screen.getByRole('button', { name: /Delete selected side image/i }));
    fireEvent.click(screen.getByRole('button', { name: /Process Package/i }));

    expect(screen.getByText(/Capture both Front and Back panels before processing/i)).toBeInTheDocument();
  });

  it('computes dynamic Seller Pre-Print score and detects Online Listing mismatch', () => {
    render(<App />);
    fireEvent.click(screen.getByRole('button', { name: /Tap to continue/i }));
    fireEvent.click(screen.getByRole('button', { name: /Instant Demo Access/i }));
    fireEvent.click(screen.getByRole('button', { name: /Product Seller \/ Packer/i }));

    fireEvent.click(screen.getByRole('button', { name: /Run Pre-Print Label Check/i }));
    expect(screen.getByText('83 / 100')).toBeInTheDocument();

    fireEvent.change(screen.getByLabelText(/Net Quantity/i), { target: { value: '200 g' } });
    fireEvent.click(screen.getByRole('button', { name: /Run Preliminary Validation/i }));
    expect(screen.getByText('100 / 100')).toBeInTheDocument();

    fireEvent.click(screen.getByRole('button', { name: /^Listing$/i }));
    fireEvent.change(screen.getByLabelText(/Listing MRP/i), { target: { value: '99' } });
    fireEvent.click(screen.getByRole('button', { name: /Compare with Package Label/i }));
    expect(screen.getByText(/Mismatch Detected:/i)).toBeInTheDocument();
  });

  it('persists Customer complaint to Inspector queue, updates status back to Customer, and survives refresh', () => {
    const firstRender = render(<App />);
    fireEvent.click(screen.getByRole('button', { name: /Tap to continue/i }));
    fireEvent.click(screen.getByRole('button', { name: /Instant Demo Access/i }));
    fireEvent.click(screen.getByRole('button', { name: /Consumer \/ Citizen/i }));

    // Customer submits complaint
    fireEvent.click(screen.getByRole('button', { name: /Raise Complaint/i }));
    fireEvent.change(screen.getByLabelText(/Description/i), {
      target: { value: 'Persistent cross-role complaint test' },
    });
    fireEvent.click(screen.getByRole('button', { name: /Submit Complaint/i }));

    // Switch to Inspector and verify complaint appears
    fireEvent.click(screen.getByRole('button', { name: /Profile/i }));
    fireEvent.click(screen.getByRole('button', { name: /Switch Role/i }));
    fireEvent.click(screen.getByRole('button', { name: /Legal Metrology Inspector/i }));
    fireEvent.click(screen.getByRole('button', { name: /View Complaints/i }));

    expect(screen.getByText(/MRP Mismatch \/ Overcharging/i)).toBeInTheDocument();

    // Inspector resolves the first complaint
    fireEvent.click(screen.getAllByRole('button', { name: /Review \/ Assign/i })[0]);
    fireEvent.click(screen.getByRole('button', { name: /^Resolve$/i }));

    // Simulate full browser refresh by unmounting and re-rendering <App />
    firstRender.unmount();
    render(<App />);
    fireEvent.click(screen.getByRole('button', { name: /Tap to continue/i }));
    fireEvent.click(screen.getByRole('button', { name: /Instant Demo Access/i }));
    fireEvent.click(screen.getByRole('button', { name: /Consumer \/ Citizen/i }));
    fireEvent.click(screen.getByRole('button', { name: /Complaints/i }));

    // Status update ("Resolved") is visible to Customer after refresh
    expect(screen.getAllByText('Resolved').length).toBeGreaterThanOrEqual(2);
    expect(window.localStorage.getItem(STORAGE_KEY)).toBeTruthy();
  });

  it('prevents duplicate offline sync and preserves historical rule snapshot', () => {
    render(<App />);
    fireEvent.click(screen.getByRole('button', { name: /Tap to continue/i }));
    fireEvent.click(screen.getByRole('button', { name: /Instant Demo Access/i }));
    fireEvent.click(screen.getByRole('button', { name: /Legal Metrology Inspector/i }));

    // Enable Offline Mode & create an inspection
    fireEvent.click(screen.getByRole('button', { name: /Online/i }));
    fireEvent.click(screen.getByRole('button', { name: /Simulate Offline/i }));
    fireEvent.click(screen.getByRole('button', { name: /Go back/i }));

    fireEvent.click(screen.getByRole('button', { name: /Start New Inspection/i }));
    fireEvent.change(screen.getByLabelText(/Product Name/i), {
      target: { value: 'Offline Persisted Biscuit' },
    });
    fireEvent.click(screen.getByRole('button', { name: /Gallery Upload/i }));
    fireEvent.click(screen.getByRole('button', { name: /Run Context-Aware Legal Validation/i }));
    fireEvent.click(screen.getByRole('button', { name: /Open Evidence-Based Violation Review/i }));
    fireEvent.click(screen.getByRole('button', { name: /Proceed to Weight Verification/i }));
    fireEvent.click(screen.getByRole('button', { name: /Save Case & Generate Report/i }));
    fireEvent.click(screen.getByRole('button', { name: /Return to Inspector Home/i }));

    // Check historical rule snapshot in Cases
    fireEvent.click(screen.getByRole('button', { name: /^Cases$/i }));
    expect(screen.getByText('Offline Persisted Biscuit')).toBeInTheDocument();
    expect(screen.getAllByRole('button', { name: /Rule Snapshot \(v2024\.1 \(Cached\)\)/i }).length).toBe(1);

    // Go online and sync twice; verify only 1 offline record for Offline Persisted Biscuit
    fireEvent.click(screen.getByRole('button', { name: /Offline/i }));
    fireEvent.click(screen.getByRole('button', { name: /Go Online/i }));
    fireEvent.click(screen.getByRole('button', { name: /Sync Now/i }));
    fireEvent.click(screen.getByRole('button', { name: /Sync Now/i }));
    expect(screen.getAllByText('Offline Persisted Biscuit').length).toBe(1);
  });
});
