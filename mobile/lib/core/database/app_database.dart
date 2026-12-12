import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';

export 'tables.dart';

part 'app_database.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationSupportDirectory();
    final file = File(p.join(dbFolder.path, 'packsure_ai_local.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

@DriftDatabase(
  tables: [
    Users,
    LocalRoles,
    Manufacturers,
    Products,
    Packages,
    LegalRuleSources,
    LegalRules,
    LegalRuleVersions,
    Complaints,
    ComplaintStatusHistory,
    Inspections,
    InspectionImages,
    OcrExtractions,
    ExtractedDeclarations,
    InspectionSnapshots,
    ValidationResults,
    Violations,
    InspectorReviews,
    WeightVerifications,
    SellerLabelChecks,
    OfflineSyncQueue,
    AuditLogs,
    ReportRecords,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _createIndexes();
      await _seedInitialLocalDemoRecords();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // Create the 16 tables added between v1 (7 tables) and v2 (23 tables)
        final newTables = <TableInfo<Table, dynamic>>[
          manufacturers,
          products,
          packages,
          legalRuleSources,
          legalRules,
          legalRuleVersions,
          complaintStatusHistory,
          inspectionImages,
          ocrExtractions,
          extractedDeclarations,
          inspectionSnapshots,
          validationResults,
          violations,
          inspectorReviews,
          weightVerifications,
          reportRecords,
        ];
        for (final table in newTables) {
          await m.createTable(table);
        }
        // Add new columns introduced on existing v1 tables
        await customStatement('ALTER TABLE users ADD COLUMN pin_hash TEXT;');
        await customStatement(
          'ALTER TABLE complaints ADD COLUMN assigned_inspector_id TEXT;',
        );
        await customStatement(
          'ALTER TABLE complaints ADD COLUMN product_id TEXT;',
        );
        await customStatement(
          'ALTER TABLE complaints ADD COLUMN geo_lat REAL;',
        );
        await customStatement(
          'ALTER TABLE complaints ADD COLUMN geo_lng REAL;',
        );
        await customStatement(
          'ALTER TABLE complaints ADD COLUMN evidence_image_rel_path TEXT;',
        );
        await customStatement(
          'ALTER TABLE complaints ADD COLUMN updated_at TEXT NOT NULL DEFAULT "";',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN package_id TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN source_complaint_id TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN risk_score REAL;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN finalized_at TEXT;',
        );
        await customStatement(
          'ALTER TABLE audit_logs ADD COLUMN previous_state_json TEXT;',
        );
        await customStatement(
          'ALTER TABLE audit_logs ADD COLUMN new_state_json TEXT;',
        );
        await _createIndexes();
      }
      if (from >= 2 && from < 3) {
        await customStatement(
          'ALTER TABLE extracted_declarations ADD COLUMN source_image_id TEXT REFERENCES inspection_images(id) ON DELETE SET NULL;',
        );
        await customStatement(
          'ALTER TABLE extracted_declarations ADD COLUMN ocr_confidence REAL;',
        );
        await customStatement(
          'ALTER TABLE extracted_declarations ADD COLUMN field_extraction_confidence REAL;',
        );
        await customStatement(
          "ALTER TABLE extracted_declarations ADD COLUMN extraction_status TEXT NOT NULL DEFAULT 'MANUAL_REVIEW_REQUIRED';",
        );
        await customStatement(
          'ALTER TABLE extracted_declarations ADD COLUMN script_code TEXT;',
        );
      }
      if (from >= 2 && from < 4) {
        await customStatement(
          'ALTER TABLE report_records ADD COLUMN snapshot_id TEXT REFERENCES inspection_snapshots(id) ON DELETE SET NULL;',
        );
        await customStatement(
          'ALTER TABLE report_records ADD COLUMN pdf_sha256 TEXT;',
        );
        await customStatement(
          'ALTER TABLE report_records ADD COLUMN file_size_bytes INTEGER;',
        );
        await customStatement(
          "ALTER TABLE report_records ADD COLUMN report_status TEXT NOT NULL DEFAULT 'FINALIZED';",
        );
      }
      if (from >= 2 && from < 5) {
        await customStatement(
          'ALTER TABLE validation_results ADD COLUMN reference_date TEXT;',
        );
        await customStatement(
          'ALTER TABLE validation_results ADD COLUMN input_values_json TEXT;',
        );
        await customStatement(
          'ALTER TABLE validation_results ADD COLUMN evidence_refs_json TEXT;',
        );
        await customStatement(
          'ALTER TABLE validation_results ADD COLUMN is_reevaluation INTEGER NOT NULL DEFAULT 0;',
        );
      }
      if (from < 6) {
        await customStatement('ALTER TABLE users ADD COLUMN designation TEXT;');
        await customStatement('ALTER TABLE users ADD COLUMN department TEXT;');
        await customStatement('ALTER TABLE users ADD COLUMN office_name TEXT;');
        await customStatement(
          'ALTER TABLE users ADD COLUMN jurisdiction TEXT;',
        );
        await customStatement('ALTER TABLE users ADD COLUMN district TEXT;');
        await customStatement('ALTER TABLE users ADD COLUMN state_name TEXT;');
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN establishment_name TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN establishment_address TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN district TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN jurisdiction TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN seller_or_manufacturer TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN brand_name TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN barcode TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN batch_number TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN inspection_location TEXT;',
        );
        await customStatement(
          'ALTER TABLE inspections ADD COLUMN inspection_notes TEXT;',
        );
      }
      if (from >= 2 && from < 6) {
        await customStatement(
          'ALTER TABLE weight_verifications ADD COLUMN remarks TEXT;',
        );
        await customStatement(
          "ALTER TABLE weight_verifications ADD COLUMN legal_basis_status TEXT NOT NULL DEFAULT 'MANUAL_REVIEW_REQUIRED';",
        );
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
  );

  Future<void> _createIndexes() async {
    const indexSql = [
      'CREATE INDEX IF NOT EXISTS idx_inspections_inspector_created ON inspections(inspector_id, created_at DESC);',
      'CREATE INDEX IF NOT EXISTS idx_inspections_status ON inspections(overall_status);',
      'CREATE INDEX IF NOT EXISTS idx_rule_versions_effective ON legal_rule_versions(effective_from, effective_to, approval_status);',
      'CREATE INDEX IF NOT EXISTS idx_complaints_status_priority ON complaints(current_status, priority);',
      'CREATE INDEX IF NOT EXISTS idx_complaints_customer ON complaints(customer_id);',
      'CREATE INDEX IF NOT EXISTS idx_validation_results_inspection ON validation_results(inspection_id);',
      'CREATE INDEX IF NOT EXISTS idx_audit_logs_entity ON audit_logs(entity_type, entity_id, created_at DESC);',
      'CREATE INDEX IF NOT EXISTS idx_offline_sync_status ON offline_sync_queue(sync_status, local_created_at);',
    ];
    for (final stmt in indexSql) {
      await customStatement(stmt);
    }
  }

  Future<void> _seedInitialLocalDemoRecords() async {
    final now = DateTime.now().toUtc();

    await into(users).insertOnConflictUpdate(
      UsersCompanion.insert(
        id: 'demo-inspector-1',
        email: const Value('inspector.demo@packsure.local'),
        phone: const Value('+91-20-2555-0142 (DEMO)'),
        fullName: 'Insp. R. Deshmukh (Local Demo)',
        designation: const Value('Inspector of Legal Metrology (DEMO)'),
        department: const Value('Department of Legal Metrology (Demo)'),
        officeName: const Value('Pune Divisional Metrology Office (DEMO)'),
        jurisdiction: const Value('Pune Division - Zone A'),
        district: const Value('Pune'),
        stateName: const Value('Maharashtra'),
        createdAt: now,
        updatedAt: now,
      ),
    );
    await into(users).insertOnConflictUpdate(
      UsersCompanion.insert(
        id: 'demo-customer-1',
        email: const Value('customer.demo@packsure.local'),
        fullName: 'Consumer Demo User',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await into(users).insertOnConflictUpdate(
      UsersCompanion.insert(
        id: 'demo-seller-1',
        email: const Value('seller.demo@packsure.local'),
        fullName: 'HarvestBite Foods (Demo Seller)',
        createdAt: now,
        updatedAt: now,
      ),
    );

    await into(localRoles).insertOnConflictUpdate(
      LocalRolesCompanion.insert(
        id: 'role-insp-1',
        userId: 'demo-inspector-1',
        roleCode: 'INSPECTOR',
        accessMode: const Value('LOCAL_DEMO'),
        inspectorBadgeId: const Value('LM-2048'),
        assignedAt: now,
      ),
    );

    // Seed Demo Manufacturers, Products & Packages for offline verification/compare
    await into(manufacturers).insertOnConflictUpdate(
      ManufacturersCompanion.insert(
        id: 'mfg-harvestbite',
        legalName: 'HarvestBite Foods Pvt. Ltd.',
        addressText: 'Plot 14, MIDC Pune - 411026',
        pinCode: const Value('411026'),
        createdAt: now,
      ),
    );
    await into(manufacturers).insertOnConflictUpdate(
      ManufacturersCompanion.insert(
        id: 'mfg-kisanagro',
        legalName: 'Kisan Agro Mills',
        addressText: 'Industrial Area Phase II, Jaipur - 302013',
        pinCode: const Value('302013'),
        createdAt: now,
      ),
    );

    await into(products).insertOnConflictUpdate(
      ProductsCompanion.insert(
        id: 'prod-biscuit-01',
        manufacturerId: const Value('mfg-harvestbite'),
        gtinBarcode: const Value('8901058852412'),
        productName: 'Golden Crunch Digestive Biscuits',
        brandName: 'HarvestBite',
        category: 'Biscuits',
        createdAt: now,
      ),
    );
    await into(products).insertOnConflictUpdate(
      ProductsCompanion.insert(
        id: 'prod-oil-02',
        manufacturerId: const Value('mfg-kisanagro'),
        gtinBarcode: const Value('8904021900118'),
        productName: 'PureGold Cold-Pressed Mustard Oil',
        brandName: 'PureGold',
        category: 'Edible Oils',
        createdAt: now,
      ),
    );

    await into(packages).insertOnConflictUpdate(
      PackagesCompanion.insert(
        id: 'pkg-biscuit-01',
        productId: 'prod-biscuit-01',
        packageType: 'Pre-packed Retail Pouch',
        declaredQtyValue: 200.0,
        declaredQtyUnit: 'g',
        declaredMrp: const Value(45.0),
        createdAt: now,
      ),
    );
    await into(packages).insertOnConflictUpdate(
      PackagesCompanion.insert(
        id: 'pkg-oil-02',
        productId: 'prod-oil-02',
        packageType: 'PET Bottle / Jar',
        declaredQtyValue: 1.0,
        declaredQtyUnit: 'L',
        declaredMrp: const Value(190.0),
        createdAt: now,
      ),
    );

    // Seed Legal Rule Sources & Rules (strictly tagged DEMO_ONLY / PENDING_VERIFICATION)
    await into(legalRuleSources).insertOnConflictUpdate(
      LegalRuleSourcesCompanion.insert(
        id: 'src-doca-demo',
        sourceTitle: 'LM (PC) Rules 2011 — Sample Demo Reference',
        authority: 'Department of Consumer Affairs (Demo Bundle)',
        gazetteNotificationNo: const Value('DEMO-SAMPLE-2024'),
        officialUrl: 'https://consumeraffairs.nic.in/organisation-and-units/division/legal-metrology/legal-metrology-act-and-rules',
        publishedDate: const Value('2024-04-01'),
        retrievedAt: now,
      ),
    );

    final demoRules = [
      (
        'rule-r6-1a',
        'LM-PCR-2011-R6(1)(a)',
        'Rule 6(1)(a)',
        'manufacturer',
        'Name and complete postal address of manufacturer/packer/importer.',
      ),
      (
        'rule-r6-1c',
        'LM-PCR-2011-R6(1)(c)',
        'Rule 6(1)(c)',
        'net_qty',
        'Net quantity declared in standard SI units (g, kg, ml, L).',
      ),
      (
        'rule-r6-1e',
        'LM-PCR-2011-R6(1)(e)',
        'Rule 6(1)(e)',
        'mrp',
        'MRP (Inclusive of all taxes) and Month/Year of packing.',
      ),
      (
        'rule-r6-2',
        'LM-PCR-2011-R6(2)',
        'Rule 6(2)',
        'consumer_care',
        'Consumer care name, address, telephone number, and email.',
      ),
      (
        'rule-r26-a',
        'LM-PCR-2011-R26(a)',
        'Rule 26(a)',
        'exemption',
        'Small package exemption <= 10g/10ml (excludes tobacco & pan masala).',
      ),
    ];

    for (final (id, code, clause, field, reqText) in demoRules) {
      await into(legalRules).insertOnConflictUpdate(
        LegalRulesCompanion.insert(
          id: id,
          ruleCode: code,
          actOrRuleName: 'LM (Packaged Commodities) Rules, 2011',
          clauseReference: clause,
          requiredDeclarationField: field,
          createdAt: now,
        ),
      );
      await into(legalRuleVersions).insertOnConflictUpdate(
        LegalRuleVersionsCompanion.insert(
          id: '$id-v1',
          legalRuleId: id,
          sourceId: const Value('src-doca-demo'),
          versionTag: 'v2024.2-DEMO',
          requirementText: '[DEMO RECORD] $reqText',
          effectiveFrom: '2024-04-01',
          verificationStatus: 'DEMO_ONLY',
          approvalStatus: const Value('DRAFT'),
          sha256Hash: '0000000000000000000000000000000000000000000000000000000000000000',
          createdAt: now,
        ),
      );
    }

    // Seed Pan Masala G.S.R. 881(E) as PENDING_VERIFICATION (never active executable)
    await into(legalRules).insertOnConflictUpdate(
      LegalRulesCompanion.insert(
        id: 'rule-gsr-881e',
        ruleCode: 'LM-PCR-GSR-881E-2025',
        actOrRuleName: 'LM (PC) Amendment Rules 2025',
        clauseReference: 'G.S.R. 881(E)',
        requiredDeclarationField: 'mrp',
        createdAt: now,
      ),
    );
    await into(legalRuleVersions).insertOnConflictUpdate(
      LegalRuleVersionsCompanion.insert(
        id: 'rule-gsr-881e-v1',
        legalRuleId: 'rule-gsr-881e',
        sourceId: const Value('src-doca-demo'),
        versionTag: '2026.02-PENDING',
        requirementText: '[PENDING_VERIFICATION] G.S.R. 881(E) dated 03 Dec 2025 (effective 01 Feb 2026) — pan masala MRP & declarations.',
        effectiveFrom: '2026-02-01',
        verificationStatus: 'PENDING_VERIFICATION',
        approvalStatus: const Value('DRAFT'),
        sha256Hash:
            '1111111111111111111111111111111111111111111111111111111111111111',
        createdAt: now,
      ),
    );

    await into(inspections).insertOnConflictUpdate(
      InspectionsCompanion.insert(
        id: 'insp-seed-1',
        inspectionCode: 'INS-2026-8812',
        inspectorId: 'demo-inspector-1',
        packageId: const Value('pkg-biscuit-01'),
        offlineClientUuid: 'seed-uuid-8812',
        productName: 'Golden Crunch Digestive Biscuits 200g',
        category: 'Biscuits',
        packageType: 'Pre-packed Retail Pouch',
        referenceDate: '2026-12-04',
        overallStatus: const Value('CONFIRMED_VIOLATION'),
        riskScore: const Value(72.0),
        syncState: const Value('LOCAL_ONLY'),
        createdAt: now,
      ),
    );

    await into(complaints).insertOnConflictUpdate(
      ComplaintsCompanion.insert(
        id: 'cmp-seed-1',
        complaintCode: 'CMP-2026-4091',
        customerId: 'demo-customer-1',
        productId: const Value('prod-biscuit-01'),
        productName: 'Golden Crunch Digestive Biscuits',
        category: 'Biscuits',
        storeLocation: 'Kothrud Supermart, Pune',
        reason: 'Unclear unit notation & smudged consumer care',
        description: 'Local demo complaint record stored in SQLite.',
        priority: const Value('High'),
        currentStatus: const Value('Under Review'),
        syncState: const Value('LOCAL_ONLY'),
        createdAt: now,
        updatedAt: now,
      ),
    );

    await into(sellerLabelChecks).insertOnConflictUpdate(
      SellerLabelChecksCompanion.insert(
        id: 'sel-seed-1',
        sellerId: 'demo-seller-1',
        checkType: 'PRE_PRINT',
        productName: 'Golden Crunch Digestive 200g Artwork',
        category: 'Biscuits',
        preliminaryScore: const Value(83.0),
        findingsJson: '[{"field":"Net Quantity","status":"FAILED"}]',
        createdAt: now,
      ),
    );
  }

  Future<int> countInspections() async {
    final rows = await select(inspections).get();
    return rows.length;
  }
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
