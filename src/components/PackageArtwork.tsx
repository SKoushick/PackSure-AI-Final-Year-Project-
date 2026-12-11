import React from 'react';
import { OcrField, SampleProduct } from '../types';

interface PackageArtworkProps {
  product: SampleProduct;
  side?: 'front' | 'back' | 'side';
  blur?: boolean;
  glare?: boolean;
  showBoxes?: boolean;
  selectedFieldId?: string | null;
  highlightMode?: 'ocr' | 'violation';
  fields?: OcrField[];
  onSelectField?: (field: OcrField) => void;
  height?: number;
}

export const PackageArtwork: React.FC<PackageArtworkProps> = ({
  product,
  side = 'back',
  blur = false,
  glare = false,
  showBoxes = false,
  selectedFieldId = null,
  highlightMode = 'ocr',
  fields,
  onSelectField,
  height = 240,
}) => {
  const activeFields = fields ?? product.ocrFields;

  const getBoxColor = (field: OcrField) => {
    if (highlightMode === 'violation') {
      if (field.status === 'Possible Violation') return '#C84B4B';
      if (field.status === 'Unable to Verify' || field.status === 'Needs Manual Review') return '#D99A25';
      return '#16865B';
    }
    return field.confidence < 75 ? '#D99A25' : '#138A83';
  };

  return (
    <div
      style={{
        position: 'relative',
        width: '100%',
        height,
        borderRadius: 14,
        overflow: 'hidden',
        background: '#0F172A',
        border: '1px solid var(--border)',
        userSelect: 'none',
      }}
    >
      {/* Realistic Packaged Commodity Label Artwork */}
      <div
        style={{
          width: '100%',
          height: '100%',
          filter: blur ? 'blur(2.4px) contrast(0.9)' : 'none',
          transition: 'filter 0.25s ease',
          background:
            side === 'front'
              ? `linear-gradient(145deg, ${product.themeColor}, ${product.accentColor})`
              : '#FAF8F3',
          color: side === 'front' ? '#FFFFFF' : '#1E293B',
          padding: 14,
          display: 'flex',
          flexDirection: 'column',
          justifyContent: 'space-between',
          position: 'relative',
        }}
      >
        {side === 'front' && (
          <>
            <div className="flex-between">
              <span
                style={{
                  background: 'rgba(255,255,255,0.2)',
                  padding: '3px 8px',
                  borderRadius: 6,
                  fontSize: 10,
                  fontWeight: 700,
                  letterSpacing: '0.04em',
                }}
              >
                {product.brand.toUpperCase()}
              </span>
              <span
                style={{
                  border: '1.5px solid #16865B',
                  background: '#fff',
                  padding: 2,
                  borderRadius: 3,
                  display: 'inline-flex',
                }}
                title="Veg Symbol"
              >
                <span style={{ width: 8, height: 8, borderRadius: '50%', background: '#16865B' }} />
              </span>
            </div>
            <div style={{ textAlign: 'center', margin: '8px 0' }}>
              <div style={{ fontSize: 20, fontWeight: 800, letterSpacing: '-0.02em', lineHeight: 1.15 }}>
                {product.name}
              </div>
              <div style={{ fontSize: 11, opacity: 0.9, marginTop: 4 }}>
                {product.category} • {product.packageType}
              </div>
            </div>
            <div className="flex-between" style={{ fontSize: 11, fontWeight: 700 }}>
              <span>Net Qty: {product.declaredQtyValue} {product.declaredQtyUnit}</span>
              <span>MRP ₹{product.mrp}.00</span>
            </div>
          </>
        )}

        {side === 'back' && (
          <div style={{ fontSize: 9.5, lineHeight: 1.35, height: '100%', display: 'flex', flexDirection: 'column', justifyContent: 'space-between' }}>
            <div style={{ borderBottom: '1.5px solid #CBD5E1', paddingBottom: 5, display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
              <div>
                <div style={{ fontWeight: 800, fontSize: 11, color: product.themeColor }}>{product.brand} — {product.name}</div>
                <div style={{ color: '#475569', fontSize: 8.5 }}>PRINCIPAL DISPLAY PANEL / DECLARATIONS (SAMPLE)</div>
              </div>
              <div style={{ textAlign: 'right', fontFamily: 'var(--font-mono)', fontSize: 8.5 }}>
                FSSAI Lic. 10021042000XXX
              </div>
            </div>

            <div style={{ display: 'grid', gridTemplateColumns: '1.15fr 0.85fr', gap: 8, flex: 1, paddingTop: 6 }}>
              <div style={{ display: 'flex', flexDirection: 'column', gap: 5 }}>
                <div style={{ background: '#F1F5F9', padding: '5px 6px', borderRadius: 5, border: '1px solid #E2E8F0' }}>
                  <div style={{ fontWeight: 700, fontSize: 8.5, color: '#334155' }}>MFD / PKD BY:</div>
                  <div style={{ fontWeight: 600 }}>{product.manufacturer}</div>
                </div>
                <div style={{ background: '#F1F5F9', padding: '5px 6px', borderRadius: 5, border: '1px solid #E2E8F0' }}>
                  <div style={{ fontWeight: 700, fontSize: 8.5, color: '#334155' }}>CONSUMER CARE:</div>
                  <div style={{ fontSize: 8.5 }}>{product.customerCare}</div>
                </div>
              </div>

              <div style={{ display: 'flex', flexDirection: 'column', gap: 5 }}>
                <div style={{ background: '#FFF7ED', padding: '5px 6px', borderRadius: 5, border: '1px solid #FED7AA' }}>
                  <div style={{ fontWeight: 700, fontSize: 8.5 }}>NET QUANTITY:</div>
                  <div style={{ fontWeight: 800, fontSize: 11 }}>
                    {activeFields.find((f) => f.id === 'net_qty')?.value ?? `${product.declaredQtyValue} ${product.declaredQtyUnit}`}
                  </div>
                </div>
                <div style={{ background: '#FEF2F2', padding: '5px 6px', borderRadius: 5, border: '1px solid #FECACA' }}>
                  <div style={{ fontWeight: 700, fontSize: 8.5 }}>M.R.P. (Incl. of all taxes):</div>
                  <div style={{ fontWeight: 800, fontSize: 11 }}>
                    {activeFields.find((f) => f.id === 'mrp')?.value ?? `₹${product.mrp}.00`}
                  </div>
                  <div style={{ fontSize: 8, color: '#475569' }}>PKD: {product.mfgDate} • B.No: {product.batchNo}</div>
                </div>
              </div>
            </div>

            {/* Simulated Barcode */}
            <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', borderTop: '1px dashed #CBD5E1', paddingTop: 5 }}>
              <div style={{ display: 'flex', gap: 1.5, height: 18, alignItems: 'flex-end' }}>
                {[2,1,3,1,2,1,1,3,2,1,2,3,1,1,2,1,3,2,1,2,1,3].map((w, i) => (
                  <span key={i} style={{ width: w, height: i % 5 === 0 ? 18 : 15, background: '#0F172A' }} />
                ))}
              </div>
              <span style={{ fontFamily: 'var(--font-mono)', fontSize: 9, fontWeight: 600 }}>{product.barcode}</span>
            </div>
          </div>
        )}

        {side === 'side' && (
          <div style={{ fontSize: 9.5, display: 'flex', flexDirection: 'column', justifyContent: 'space-between', height: '100%' }}>
            <div style={{ fontWeight: 800, fontSize: 10.5, color: product.themeColor }}>
              SIDE PANEL — CONSUMER CARE & BATCH INFO
            </div>
            <div style={{ background: '#F1F5F9', padding: 8, borderRadius: 6, border: '1px solid #CBD5E1' }}>
              <div><strong>Customer Care Cell:</strong> {product.customerCare}</div>
              <div style={{ marginTop: 4 }}><strong>Best Before:</strong> {product.bestBefore}</div>
              <div style={{ marginTop: 4 }}><strong>Batch No:</strong> {product.batchNo}</div>
            </div>
            <div style={{ fontSize: 8.5, color: '#64748B' }}>
              Store in a cool, dry place away from direct sunlight.
            </div>
          </div>
        )}

        {/* Glare overlay */}
        {glare && (
          <div
            style={{
              position: 'absolute',
              inset: 0,
              background: 'linear-gradient(125deg, transparent 20%, rgba(255,255,255,0.78) 46%, rgba(255,255,255,0.92) 52%, transparent 72%)',
              pointerEvents: 'none',
            }}
          />
        )}
      </div>

      {/* Bounding Boxes Overlay */}
      {showBoxes &&
        activeFields.map((field) => {
          const isSelected = selectedFieldId === field.id;
          const color = getBoxColor(field);
          return (
            <button
              key={field.id}
              type="button"
              onClick={() => onSelectField?.(field)}
              aria-label={`Inspect ${field.label}`}
              style={{
                position: 'absolute',
                left: `${field.bbox.x}%`,
                top: `${field.bbox.y}%`,
                width: `${field.bbox.w}%`,
                height: `${field.bbox.h}%`,
                border: `2px solid ${color}`,
                background: isSelected ? `${color}33` : `${color}16`,
                borderRadius: 5,
                boxShadow: isSelected ? `0 0 0 2px #FFFFFF, 0 0 0 4px ${color}` : 'none',
                transition: 'all 0.15s ease',
              }}
            >
              <span
                style={{
                  position: 'absolute',
                  top: -15,
                  left: 0,
                  background: color,
                  color: '#FFFFFF',
                  fontSize: 8.5,
                  fontWeight: 700,
                  padding: '1px 5px',
                  borderRadius: 4,
                  whiteSpace: 'nowrap',
                }}
              >
                {field.label.split('/')[0]} {field.confidence}%
              </span>
            </button>
          );
        })}
    </div>
  );
};
