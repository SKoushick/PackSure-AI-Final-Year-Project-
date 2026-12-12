import 'package:flutter_test/flutter_test.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_engine_service.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_evaluator.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_models.dart';
import 'package:packsure_ai/core/legal_engine/verified_rule_catalog.dart';

LegalValidationInput _fullValidInput({
  String referenceDate = '2026-06-15',
  String category = 'Biscuits',
  String packageType = 'Pre-packed Retail Pouch',
  String saleChannel = 'RETAIL',
  String productName = 'Golden Crunch Digestive Biscuits',
  double? declaredNetQtyValue = 200.0,
  String? declaredNetQtyUnit = 'g',
  double? measuredWeightValue,
  String? measuredWeightUnit,
  bool isImported = false,
  bool isDirectB2B = false,
  List<LegalEvidenceReference>? declarations,
}) {
  return LegalValidationInput(
    inspectionId: 'insp-test-1',
    referenceDate: referenceDate,
    productName: productName,
    productCategory: category,
    packageType: packageType,
    saleChannel: saleChannel,
    isImported: isImported,
    isDirectB2BInstitutionalOrIndustrial: isDirectB2B,
    declaredNetQtyValue: declaredNetQtyValue,
    declaredNetQtyUnit: declaredNetQtyUnit,
    measuredWeightValue: measuredWeightValue,
    measuredWeightUnit: measuredWeightUnit,
    declarations:
        declarations ??
        const [
          LegalEvidenceReference(
            fieldKey: 'manufacturer',
            extractedValue: 'HarvestBite Foods Pvt. Ltd., MIDC Pune - 411026',
            ocrConfidence: 94.0,
            originTier: 'AI_SUGGESTION',
            extractionStatus: 'HIGH_CONFIDENCE',
          ),
          LegalEvidenceReference(
            fieldKey: 'product_name',
            extractedValue: 'Golden Crunch Digestive Biscuits',
            ocrConfidence: 92.0,
            originTier: 'AI_SUGGESTION',
            extractionStatus: 'HIGH_CONFIDENCE',
          ),
          LegalEvidenceReference(
            fieldKey: 'net_qty',
            extractedValue: '200 g',
            ocrConfidence: 95.0,
            originTier: 'AI_SUGGESTION',
            extractionStatus: 'HIGH_CONFIDENCE',
          ),
          LegalEvidenceReference(
            fieldKey: 'mfg_date',
            extractedValue: '05/2026',
            ocrConfidence: 91.0,
            originTier: 'AI_SUGGESTION',
            extractionStatus: 'HIGH_CONFIDENCE',
          ),
          LegalEvidenceReference(
            fieldKey: 'mrp',
            extractedValue: '₹45.00 (Incl. of all taxes) PKD 05/2026',
            ocrConfidence: 96.0,
            originTier: 'AI_SUGGESTION',
            extractionStatus: 'HIGH_CONFIDENCE',
          ),
          LegalEvidenceReference(
            fieldKey: 'consumer_care',
            extractedValue: '1800-202-4411 | care@harvestbite.example',
            ocrConfidence: 89.0,
            originTier: 'AI_SUGGESTION',
            extractionStatus: 'HIGH_CONFIDENCE',
          ),
          LegalEvidenceReference(
            fieldKey: 'country_of_origin',
            extractedValue: 'India',
            ocrConfidence: 93.0,
            originTier: 'AI_SUGGESTION',
            extractionStatus: 'HIGH_CONFIDENCE',
          ),
        ],
  );
}

void main() {
  const engine = LegalRuleEngineService();
  const evaluator = LegalRuleEvaluator();

  group('Phase 6B Execution Safety Gate (Negative Tests)', () {
    test('blocks all inactive rules (pending, conflicting, expired, demo, unapproved)', () {
      final input = _fullValidInput(
        category: 'Cosmetics',
        saleChannel: 'ONLINE',
        isImported: true,
        referenceDate: '2026-10-15',
      );
      for (final rv in VerifiedRuleCatalog.inactiveRules) {
        final res = evaluator.evaluateRule(ruleVersion: rv, input: input);
        expect(
          res.executed,
          isFalse,
          reason: '${rv.definition.ruleId} must not execute',
        );
        expect(
          res.status,
          anyOf(
            LegalValidationStatus.unableToVerify,
            LegalValidationStatus.notApplicable,
          ),
        );
        expect(res.status, isNot(LegalValidationStatus.potentialNonCompliance));
      }
    });

    test('blocks future rules and expired effective date boundaries', () {
      final futureRule = VerifiedRuleCatalog.eligibleRules.firstWhere(
        (r) => r.definition.ruleId == 'LM-R6-10',
      ); // eff. 2018-01-01
      final beforeEff = _fullValidInput(
        referenceDate: '2017-12-31',
        saleChannel: 'ONLINE',
      );
      final blockedBefore = evaluator.evaluateRule(
        ruleVersion: futureRule,
        input: beforeEff,
      );
      expect(blockedBefore.executed, isFalse);
      expect(blockedBefore.status, LegalValidationStatus.notApplicable);

      final boundedRule = LegalRuleVersionRecord(
        definition: futureRule.definition,
        versionId: 'bounded-v1',
        versionTag: 'BOUNDED',
        effectiveFrom: '2020-01-01',
        effectiveTo: '2022-12-31',
        verificationStatus: LegalVerificationStatus.verifiedOfficial,
        approvalStatus: LegalApprovalStatus.approved,
        applicability: const LegalRuleApplicability(),
        exemptionsDescription: '',
        requirementText: 'Bounded test rule',
        sha256Hash: 'abc',
      );
      final afterExp = evaluator.evaluateRule(
        ruleVersion: boundedRule,
        input: _fullValidInput(referenceDate: '2023-01-01'),
      );
      expect(afterExp.executed, isFalse);
      expect(afterExp.status, LegalValidationStatus.notApplicable);
    });

    test('blocks unapproved VERIFIED_OFFICIAL rule with DRAFT status', () {
      final base = VerifiedRuleCatalog.eligibleRules.first;
      final draftRule = LegalRuleVersionRecord(
        definition: base.definition,
        versionId: 'draft-v1',
        versionTag: 'DRAFT',
        effectiveFrom: '2011-04-01',
        verificationStatus: LegalVerificationStatus.verifiedOfficial,
        approvalStatus: LegalApprovalStatus.draft,
        applicability: const LegalRuleApplicability(),
        exemptionsDescription: '',
        requirementText: 'Draft',
        sha256Hash: 'def',
      );
      final res = evaluator.evaluateRule(
        ruleVersion: draftRule,
        input: _fullValidInput(),
      );
      expect(res.executed, isFalse);
      expect(res.status, LegalValidationStatus.unableToVerify);
    });
  });

  group('Phase 6B Eligible Rules & Channel/Package Applicability', () {
    test('evaluates all 12 eligible rules on compliant retail package', () {
      final bundle = engine.evaluateInspection(input: _fullValidInput());
      final byId = {for (final r in bundle.results) r.ruleId: r};

      expect(byId['LM-R6-1A']?.status, LegalValidationStatus.compliant);
      expect(byId['LM-R6-1B']?.status, LegalValidationStatus.compliant);
      expect(byId['LM-R6-1C']?.status, LegalValidationStatus.compliant);
      expect(byId['LM-R6-1D']?.status, LegalValidationStatus.compliant);
      expect(byId['LM-R6-1E']?.status, LegalValidationStatus.compliant);
      expect(byId['LM-R6-2']?.status, LegalValidationStatus.compliant);

      // E-commerce Rule 6(10) is NOT_APPLICABLE on RETAIL physical inspection
      expect(byId['LM-R6-10']?.executed, isFalse);
      expect(byId['LM-R6-10']?.status, LegalValidationStatus.notApplicable);

      // Advisory rules never produce automatic violations
      expect(
        byId['LM-R7-R8']?.status,
        LegalValidationStatus.manualReviewRequired,
      );
      expect(
        byId['LM-R22-SCH1']?.status,
        LegalValidationStatus.manualReviewRequired,
      );
    });

    test('executes LM-R6-10 only for ONLINE e-commerce channel', () {
      final onlineBundle = engine.evaluateInspection(
        input: _fullValidInput(saleChannel: 'ONLINE'),
      );
      final r610 = onlineBundle.results.firstWhere(
        (r) => r.ruleId == 'LM-R6-10',
      );
      expect(r610.executed, isTrue);
      expect(r610.status, LegalValidationStatus.compliant);
    });

    test('exempts Multi-piece Package from Rule 6(11) USP from 2024-01-01', () {
      final before2024 = engine.evaluateInspection(
        input: _fullValidInput(
          referenceDate: '2023-12-31',
          packageType: 'Multi-piece Package',
        ),
      );
      final uspBefore = before2024.results.firstWhere(
        (r) => r.ruleId == 'LM-R6-11',
      );
      expect(uspBefore.status, LegalValidationStatus.manualReviewRequired);

      final after2024 = engine.evaluateInspection(
        input: _fullValidInput(
          referenceDate: '2024-01-01',
          packageType: 'Multi-piece Package',
        ),
      );
      final uspAfter = after2024.results.firstWhere(
        (r) => r.ruleId == 'LM-R6-11',
      );
      expect(uspAfter.status, LegalValidationStatus.exempt);
    });
  });

  group('Phase 6B Exemptions & Rule 26(a) Pan Masala Safeguard', () {
    test('exempts <= 10g spice pack under Rule 26(a) but not tobacco', () {
      final spice = engine.evaluateInspection(
        input: _fullValidInput(
          category: 'Spices',
          declaredNetQtyValue: 5.0,
          declaredNetQtyUnit: 'g',
        ),
      );
      final spiceR26 = spice.results.firstWhere((r) => r.ruleId == 'LM-R26-A');
      expect(spiceR26.status, LegalValidationStatus.exempt);

      final tobacco = engine.evaluateInspection(
        input: _fullValidInput(
          category: 'Tobacco',
          productName: 'Chewing Tobacco',
          declaredNetQtyValue: 5.0,
          declaredNetQtyUnit: 'g',
        ),
      );
      final tobR26 = tobacco.results.firstWhere((r) => r.ruleId == 'LM-R26-A');
      expect(tobR26.status, isNot(LegalValidationStatus.exempt));
    });

    test('guards Pan Masala <= 10g under pending G.S.R. 881(E) as MANUAL_REVIEW_REQUIRED', () {
      final panMasala = engine.evaluateInspection(
        input: _fullValidInput(
          category: 'Pan Masala',
          productName: 'Royal Pan Masala',
          referenceDate: '2026-03-01',
          declaredNetQtyValue: 4.0,
          declaredNetQtyUnit: 'g',
        ),
      );
      final r26 = panMasala.results.firstWhere((r) => r.ruleId == 'LM-R26-A');
      expect(r26.status, LegalValidationStatus.manualReviewRequired);
      expect(r26.reason, contains('PENDING_VERIFICATION'));
    });

    test('exempts DPCO drug formulations but excludes medical devices', () {
      final dpco = engine.evaluateInspection(
        input: _fullValidInput(category: 'DPCO Drug Formulation'),
      );
      expect(
        dpco.results.firstWhere((r) => r.ruleId == 'LM-R26-BC').status,
        LegalValidationStatus.exempt,
      );

      final device = engine.evaluateInspection(
        input: _fullValidInput(category: 'DPCO Medical Device'),
      );
      expect(
        device.results.firstWhere((r) => r.ruleId == 'LM-R26-BC').status,
        isNot(LegalValidationStatus.exempt),
      );
    });
  });

  group('Phase 6B OCR, Weight & Historical Integrity Safeguards', () {
    test('missing OCR, low-confidence OCR, and unsupported Tamil never become violations', () {
      final uncertain = _fullValidInput(
        declarations: const [
          LegalEvidenceReference(
            fieldKey: 'net_qty',
            extractedValue: '0 g',
            ocrConfidence: 52.0, // Low confidence!
            originTier: 'AI_SUGGESTION',
            extractionStatus: 'LOW_CONFIDENCE',
          ),
          LegalEvidenceReference(
            fieldKey: 'manufacturer',
            extractedValue: '',
            ocrConfidence: null,
            originTier: 'AI_SUGGESTION',
            extractionStatus: 'UNSUPPORTED_SCRIPT',
            scriptCode: 'TAMIL_UNSUPPORTED',
          ),
          // mrp intentionally missing from declarations list
        ],
      );

      final bundle = engine.evaluateInspection(input: uncertain);
      final byId = {for (final r in bundle.results) r.ruleId: r};

      expect(
        byId['LM-R6-1C']?.status,
        LegalValidationStatus.manualReviewRequired,
      );
      expect(byId['LM-R6-1A']?.status, LegalValidationStatus.unableToVerify);
      expect(byId['LM-R6-1E']?.status, LegalValidationStatus.unableToVerify);
    });

    test('physical weight shortage remains advisory MANUAL_REVIEW_REQUIRED (never auto-violation)', () {
      final shortWeight = engine.evaluateInspection(
        input: _fullValidInput(
          declaredNetQtyValue: 200.0,
          declaredNetQtyUnit: 'g',
          measuredWeightValue: 180.0, // outside 9g MPE bracket!
          measuredWeightUnit: 'g',
        ),
      );
      final mpeRes = shortWeight.results.firstWhere(
        (r) => r.ruleId == 'LM-R22-SCH1',
      );
      expect(mpeRes.status, LegalValidationStatus.manualReviewRequired);
      expect(
        mpeRes.status,
        isNot(LegalValidationStatus.potentialNonCompliance),
      );
      expect(mpeRes.reason, contains('exceeds single-pack bracket'));
    });

    test('preserves historical rule versions across catalog updates', () {
      final historicalRule = VerifiedRuleCatalog.eligibleRules.firstWhere(
        (r) => r.definition.ruleId == 'LM-R6-1C',
      );
      final frozenSnapshot = [historicalRule];

      final res = engine.evaluateHistoricalSnapshot(
        historicalInput: _fullValidInput(referenceDate: '2020-05-10'),
        historicalRules: frozenSnapshot,
      );
      expect(res.results.single.versionId, historicalRule.versionId);
      expect(res.results.single.referenceDate, '2020-05-10');
    });
  });
}
