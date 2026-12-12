import 'package:flutter_test/flutter_test.dart';
import 'package:my_home/data/daos/contact_dao.dart';
import 'package:my_home/data/repositories/drift_contact_repository.dart';
import 'package:my_home/domain/entities/contact.dart';
import 'package:my_home/domain/services/property_matcher.dart';

import '../fixtures/test_database.dart';
import '../fixtures/test_seed.dart';

void main() {
  group('MatchingWeights & PropertyMatcher', () {
    const matcher = PropertyMatcher();

    test('normalizes raw weights to percentages', () {
      const weights = MatchingWeights(category: 20, budget: 20, location: 10, size: 0);
      expect(weights.isValid, isTrue);
      expect(weights.normalizedPercent(weights.category), 40);
      expect(weights.normalizedPercent(weights.location), 20);
      expect(const MatchingWeights(category: 0, budget: 0, location: 0, size: 0).isValid, isFalse);
    });

    test('computes full match for Priya S against HS-0088 and excludes sold properties', () {
      final priya = TestSeed.initialCustomers[1];
      final results = matcher.matchCustomer(
        customer: priya,
        properties: TestSeed.initialProperties,
        weights: MatchingWeights.defaults,
      );

      expect(results, isNotEmpty);
      expect(results.first.property.code, 'HS-0088');
      expect(results.first.scorePercent, 100);
      expect(results.first.isFullMatch, isTrue);

      // Sold AP-0035 should be excluded by default
      expect(results.any((r) => r.property.code == 'AP-0035'), isFalse);
    });

    test('marks slightly outside budget within tolerance as partial match', () {
      final priyaTight = TestSeed.initialCustomers[1].copyWith(
        minBudgetPaise: 500000000,
        maxBudgetPaise: 580000000, // HS-0088 is 62.5L (~7.7% above max)
      );
      final results = matcher.matchCustomer(
        customer: priyaTight,
        properties: TestSeed.initialProperties,
        weights: MatchingWeights.defaults,
      );

      final hs = results.firstWhere((r) => r.property.code == 'HS-0088');
      expect(hs.isFullMatch, isFalse);
      expect(hs.scorePercent, 85);
      expect(hs.reasons.any((r) => r.kind == MatchReasonKind.budgetNear), isTrue);
    });

    test('weights shift match scores dynamically', () {
      final priya = TestSeed.initialCustomers[1];
      // PL-0142 is in Sulur, Coimbatore (same preferred village & size, diff category)
      final locHeavy = matcher.matchCustomer(
        customer: priya,
        properties: TestSeed.initialProperties,
        weights: const MatchingWeights(category: 10, budget: 10, location: 60, size: 20),
      );
      final plHeavy = locHeavy.firstWhere((r) => r.property.code == 'PL-0142');
      expect(plHeavy.scorePercent, greaterThanOrEqualTo(80));
    });
  });

  group('DriftContactRepository', () {
    test('seeds customers/owners and persists saves reactively', () async {
      final db = await createTestDatabase();
      addTearDown(db.close);
      final repo = DriftContactRepository(ContactDao(db));

      final customers = await repo.watchCustomers().first;
      final owners = await repo.watchOwners().first;
      expect(customers.length, 6);
      expect(owners.length, greaterThanOrEqualTo(5));

      await repo.saveCustomer(
        customers.first.copyWith(id: '', name: 'Suresh B'),
      );
      final updated = await repo.watchCustomers().first;
      expect(updated.length, 7);
      expect(updated.first.name, 'Suresh B');

      await repo.saveMatchingWeights(
        const MatchingWeights(category: 40, budget: 30, location: 20, size: 10),
      );
      final w = await repo.watchMatchingWeights().first;
      expect(w.category, 40);
    });
  });
}
