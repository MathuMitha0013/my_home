import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/daos/contact_dao.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/data/repositories/drift_contact_repository.dart';
import 'package:my_home/domain/entities/contact.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/domain/services/property_matcher.dart';
import 'package:my_home/features/customers/customer_detail_screen.dart';
import 'package:my_home/features/customers/owner_detail_screen.dart';

import '../fixtures/test_database.dart';
import '../fixtures/test_seed.dart';

void main() {
  group('Stage 6 PropertyMatcher rules, weights & tolerance', () {
    const matcher = PropertyMatcher();

    test('enforces mandatory category, budget max & district and hides partial matches when requested', () {
      final priya = TestSeed.initialCustomers[1];
      // PL-0142 has category=plots (fails category), AP-0035 sold, LD-0071 Erode (fails district)
      final looseWeights = const MatchingWeights(
        category: 10,
        budget: 40,
        location: 30,
        size: 20,
      );
      final allResults = matcher.matchCustomer(
        customer: priya,
        properties: TestSeed.initialProperties,
        weights: looseWeights,
        minScorePercent: 0,
      );

      final plotMatch =
          allResults.firstWhere((r) => r.property.code == 'PL-0142');
      expect(plotMatch.isFullMatch, isFalse);
      expect(
        plotMatch.mandatoryFailures,
        contains(MandatoryCriterion.category),
      );
      expect(
        plotMatch.reasons.any((r) => r.kind == MatchReasonKind.categoryMismatch),
        isTrue,
      );

      final landMatch =
          allResults.firstWhere((r) => r.property.code == 'LD-0071');
      expect(
        landMatch.mandatoryFailures,
        containsAll(<MandatoryCriterion>[
          MandatoryCriterion.category,
          MandatoryCriterion.budgetMax,
          MandatoryCriterion.district,
        ]),
      );

      final fullOnly = matcher.matchCustomer(
        customer: priya,
        properties: TestSeed.initialProperties,
        weights: looseWeights,
        hidePartialMatches: true,
      );
      expect(fullOnly.length, 1);
      expect(fullOnly.first.property.code, 'HS-0088');
      expect(fullOnly.every((r) => r.isFullMatch), isTrue);
    });

    test('scores facing, bank loan, additional requirements & normalized 7-factor weights cleanly', () {
      final hs = TestSeed.initialProperties.firstWhere(
        (p) => p.code == 'HS-0088',
      );
      final matchingProp = hs.copyWith(
        facing: PropertyFacing.north,
        bankLoanAvailable: true,
        description: 'Corner duplex house with solar backup and borewell',
      );
      final nonLoanProp = hs.copyWith(
        id: 'prop-alt',
        code: 'HS-9999',
        facing: PropertyFacing.south,
        bankLoanAvailable: false,
        description: 'Basic structure',
      );

      final customer = TestSeed.initialCustomers[1].copyWith(
        preferredFacing: PropertyFacing.north,
        bankLoanRequired: true,
        additionalRequirements: 'solar, borewell',
      );

      // Total raw weight = 20+20+20+10+10+10+10 = 100
      const weights = MatchingWeights(
        category: 20,
        budget: 20,
        location: 20,
        size: 10,
        facing: 10,
        bankLoan: 10,
        additionalRequirements: 10,
      );
      expect(weights.total, 100);
      expect(weights.normalizedPercent(20), 20);

      final results = matcher.matchCustomer(
        customer: customer,
        properties: [matchingProp, nonLoanProp],
        weights: weights,
        minScorePercent: 0,
      );

      expect(results.first.property.code, 'HS-0088');
      expect(results.first.scorePercent, 100);
      expect(results.first.isFullMatch, isTrue);
      expect(
        results.first.reasons.any((r) => r.kind == MatchReasonKind.facingMatch),
        isTrue,
      );
      expect(
        results.first.reasons.any((r) => r.kind == MatchReasonKind.loanMatch),
        isTrue,
      );
      expect(
        results.first.reasons
            .any((r) => r.kind == MatchReasonKind.additionalMatch),
        isTrue,
      );

      final alt = results.firstWhere((r) => r.property.code == 'HS-9999');
      expect(alt.isFullMatch, isFalse);
      expect(
        alt.reasons.any((r) => r.kind == MatchReasonKind.facingMismatch),
        isTrue,
      );
      expect(
        alt.reasons.any((r) => r.kind == MatchReasonKind.loanMismatch),
        isTrue,
      );
    });

    test('respects configurable budgetTolerancePercent', () {
      final priyaTight = TestSeed.initialCustomers[1].copyWith(
        minBudgetPaise: 500000000,
        maxBudgetPaise: 580000000, // HS-0088 is 62.5L (~7.76% over)
      );
      final strict = matcher.matchCustomer(
        customer: priyaTight,
        properties: TestSeed.initialProperties,
        weights: const MatchingWeights(budgetTolerancePercent: 0),
      );
      final strictHs = strict.firstWhere((r) => r.property.code == 'HS-0088');
      expect(strictHs.scorePercent, 70);
      expect(
        strictHs.reasons.any((r) => r.kind == MatchReasonKind.budgetMismatch),
        isTrue,
      );

      final lenient = matcher.matchCustomer(
        customer: priyaTight,
        properties: TestSeed.initialProperties,
        weights: const MatchingWeights(budgetTolerancePercent: 15),
      );
      final lenientHs = lenient.firstWhere((r) => r.property.code == 'HS-0088');
      expect(lenientHs.scorePercent, 85);
      expect(
        lenientHs.reasons.any((r) => r.kind == MatchReasonKind.budgetNear),
        isTrue,
      );
    });
  });

  group('Stage 6 Drift CRM persistence & UI', () {
    late AppDatabase db;
    late DriftContactRepository repo;

    setUp(() async {
      db = await createTestDatabase();
      repo = DriftContactRepository(ContactDao(db));
    });

    tearDown(() async {
      await db.close();
    });

    test('persists extended customer/owner fields, interest links, and per-customer weights', () async {
      final now = DateTime.now().toUtc();
      final savedCustomer = await repo.saveCustomer(
        CustomerEntity(
          id: '',
          name: 'Deepa R',
          phone: '9876511223',
          email: 'deepa@example.com',
          place: 'Sulur',
          district: 'Coimbatore',
          lookFor: CustomerLookFor.buy,
          preferredCategory: PropertyCategoryType.houses,
          minBudgetPaise: 400000000,
          maxBudgetPaise: 700000000,
          preferredFacing: PropertyFacing.east,
          bankLoanRequired: true,
          additionalRequirements: 'Corner plot, corporation water',
          createdAtUtc: now,
          updatedAtUtc: now,
        ),
      );
      expect(savedCustomer.email, 'deepa@example.com');
      expect(savedCustomer.preferredFacing, PropertyFacing.east);
      expect(savedCustomer.bankLoanRequired, isTrue);
      expect(savedCustomer.additionalRequirements, 'Corner plot, corporation water');

      final savedOwner = await repo.saveOwner(
        OwnerEntity(
          id: '',
          name: 'Nataraj V',
          phone: '9842200112',
          whatsapp: '9842299887',
          address: '42 Main Road, Annur',
          villageOrArea: 'Annur',
          district: 'Coimbatore',
          createdAtUtc: now,
          updatedAtUtc: now,
        ),
      );
      expect(savedOwner.whatsapp, '9842299887');
      expect(savedOwner.address, '42 Main Road, Annur');

      final propId = TestSeed.initialProperties.first.id;
      await repo.saveCustomerPropertyLink(
        customerId: savedCustomer.id,
        propertyId: propId,
        interest: CustomerInterestStatus.shortlisted,
      );
      var links = await repo.watchCustomerLinks(savedCustomer.id).first;
      expect(links.length, 1);
      expect(links.first.interest, CustomerInterestStatus.shortlisted);

      await repo.removeCustomerPropertyLink(savedCustomer.id, propId);
      links = await repo.watchCustomerLinks(savedCustomer.id).first;
      expect(links, isEmpty);

      await repo.saveCustomerMatchingWeights(
        savedCustomer.id,
        const MatchingWeights(
          category: 25,
          budget: 25,
          location: 20,
          size: 10,
          facing: 10,
          bankLoan: 10,
          mandatoryDistrict: false,
          budgetTolerancePercent: 15,
        ),
      );
      final customW =
          await repo.watchCustomerMatchingWeights(savedCustomer.id).first;
      expect(customW, isNotNull);
      expect(customW!.facing, 10);
      expect(customW.mandatoryDistrict, isFalse);
      expect(customW.budgetTolerancePercent, 15);

      await repo.saveCustomerMatchingWeights(savedCustomer.id, null);
      expect(
        await repo.watchCustomerMatchingWeights(savedCustomer.id).first,
        isNull,
      );
    });

    testWidgets(
      'CustomerDetailScreen links properties, toggles Full matches only & OwnerDetailScreen reveals WhatsApp',
      (tester) async {
        final now = DateTime.now().toUtc();
        final owner = await repo.saveOwner(
          OwnerEntity(
            id: '',
            name: 'Nataraj V',
            phone: '9842200112',
            whatsapp: '9842299887',
            address: '42 Main Road, Annur',
            villageOrArea: 'Annur',
            district: 'Coimbatore',
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
            child: MaterialApp(
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: OwnerDetailScreen(ownerId: owner.id),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('WhatsApp number'), findsOneWidget);
        expect(find.text('98••••••87'), findsOneWidget);
        expect(find.text('42 Main Road, Annur'), findsOneWidget);

        await tester.tap(find.text('Show'));
        await tester.pumpAndSettle();
        expect(find.text('9842299887'), findsOneWidget);

        // CustomerDetailScreen linked property & matches filter
        await tester.pumpWidget(
          ProviderScope(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
            child: MaterialApp(
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: const CustomerDetailScreen(customerId: 'cust-2'),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Link property'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Link property'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('2 BHK independent house').first);
        await tester.pumpAndSettle();

        expect(find.text('Interested'), findsOneWidget);

        await tester.drag(find.byType(ListView).first, const Offset(0, 400));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Matches'));
        await tester.pumpAndSettle();
        expect(find.text('Full matches only'), findsOneWidget);
        await tester.tap(find.text('Full matches only'));
        await tester.pumpAndSettle();
        expect(find.text('Full match'), findsOneWidget);
      },
    );
  });
}
