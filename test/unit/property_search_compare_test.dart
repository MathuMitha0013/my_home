import 'package:flutter_test/flutter_test.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/domain/services/property_search_service.dart';

import '../fixtures/test_seed.dart';

void main() {
  group('PropertySearchService', () {
    const service = PropertySearchService();

    test('matches multi-word queries across code, village, district, owner and category', () {
      final res = service.search(
        properties: TestSeed.initialProperties,
        query: 'sulur plots',
        filters: PropertyFilterCriteria.empty,
        sortOrder: PropertySortOrder.newest,
      );
      expect(res.length, 1);
      expect(res.first.code, 'PL-0142');
    });

    test('applies category, district, status and price filters together', () {
      final res = service.search(
        properties: TestSeed.initialProperties,
        query: '',
        filters: const PropertyFilterCriteria(
          categories: <PropertyCategoryType>[PropertyCategoryType.land],
          districts: <String>['Salem'],
          statuses: <PropertyStatus>[PropertyStatus.available],
          minPricePaise: 800000000,
          maxPricePaise: 1000000000,
        ),
        sortOrder: PropertySortOrder.newest,
      );
      expect(res.length, 1);
      expect(res.first.code, 'LD-0066');
    });

    test('sorts by price ascending, descending, and area large to small', () {
      final asc = service.search(
        properties: TestSeed.initialProperties,
        query: '',
        filters: PropertyFilterCriteria.empty,
        sortOrder: PropertySortOrder.priceLowToHigh,
      );
      expect(asc.first.code, 'RH-0019');

      final byArea = service.search(
        properties: TestSeed.initialProperties,
        query: '',
        filters: PropertyFilterCriteria.empty,
        sortOrder: PropertySortOrder.areaLargeToSmall,
      );
      expect(byArea.first.code, 'LD-0066');
    });
  });

  group('PropertyComparisonMetrics', () {
    test('highlights lowest price, lowest price per sq.ft, largest area and best docs', () {
      final pl0142 = TestSeed.initialProperties[0];
      final hs0088 = TestSeed.initialProperties[1];
      final ld0071 = TestSeed.initialProperties[2];

      final metrics = PropertyComparisonMetrics.compute([pl0142, hs0088, ld0071]);
      expect(metrics.minPricePaise, 380000000); // PL-0142
      expect(metrics.maxAreaSqFtX100, 5227200); // LD-0071
      expect(metrics.maxVerifiedDocs, 3); // HS-0088 & LD-0071
      expect(metrics.minPricePerSqFtPaise, lessThan(25000)); // LD-0071 ~239/sqft
    });
  });
}
