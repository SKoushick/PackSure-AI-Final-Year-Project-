import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/main.dart';

void main() {
  test('Drift SQLite initializes and seeds local demo records', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    expect(await db.countInspections(), 1);
    expect(await db.countPendingComplaints(), 1);
    expect(await db.countSellerChecks(), 1);
  });

  testWidgets('Navigates Splash -> Role Selection -> Inspector/Customer/Seller shells',
      (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const PackSureApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PackSure AI'), findsOneWidget);
    await tester.tap(find.text('Continue to Role Selection'));
    await tester.pumpAndSettle();

    expect(find.text('Select Your Role'), findsOneWidget);

    // Inspector shell
    await tester.tap(find.text('Legal Metrology Inspector'));
    await tester.pumpAndSettle();
    expect(find.text('Inspector Home'), findsOneWidget);
    expect(find.text('SQLite Inspections'), findsOneWidget);

    // Switch role to Customer
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Switch Role'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Consumer / Citizen'));
    await tester.pumpAndSettle();
    expect(find.text('Verify Before You Buy'), findsOneWidget);

    // Switch role to Seller
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Switch Role'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Product Seller / Packer'));
    await tester.pumpAndSettle();
    expect(find.text('Seller Dashboard'), findsOneWidget);
  });
}
