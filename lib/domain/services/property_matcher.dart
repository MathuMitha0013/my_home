import '../entities/contact.dart';
import '../entities/property.dart';
import '../entities/property_enums.dart';

/// Weighted customer-property matcher supporting configurable weights and tolerance.
class PropertyMatcher {
  const PropertyMatcher();

  /// Scores active properties for [customer] using normalized [weights].
  ///
  /// Only matches with score >= [minScorePercent] are returned, sorted best-first.
  List<PropertyMatchResult> matchCustomer({
    required CustomerEntity customer,
    required List<PropertyEntity> properties,
    required MatchingWeights weights,
    int minScorePercent = 50,
    double budgetToleranceRatio = 0.15,
    bool includeUnavailable = false,
  }) {
    final totalWeight = weights.total <= 0 ? 1 : weights.total;
    final preferredVillagesLower =
        customer.preferredVillages.map((v) => v.trim().toLowerCase()).toSet();

    final results = <PropertyMatchResult>[];
    for (final p in properties) {
      if (p.isArchived) continue;
      if (!includeUnavailable &&
          p.status != PropertyStatus.available &&
          p.status != PropertyStatus.reserved) {
        continue;
      }

      final catScore = p.category == customer.preferredCategory ? 1.0 : 0.0;

      final double budgetScore;
      final minP = customer.minBudgetPaise;
      final maxP = customer.maxBudgetPaise;
      if (maxP <= 0) {
        budgetScore = 1.0;
      } else if (p.askingPricePaise >= minP && p.askingPricePaise <= maxP) {
        budgetScore = 1.0;
      } else if (p.askingPricePaise >= (minP * (1 - budgetToleranceRatio)) &&
          p.askingPricePaise <= (maxP * (1 + budgetToleranceRatio))) {
        budgetScore = 0.5;
      } else {
        budgetScore = 0.0;
      }

      final double locScore;
      final sameDistrict =
          p.district.trim().toLowerCase() ==
          customer.district.trim().toLowerCase();
      final matchesVillage = preferredVillagesLower.contains(
        p.village.trim().toLowerCase(),
      );
      if (sameDistrict) {
        locScore = matchesVillage ? 1.0 : 0.6;
      } else {
        locScore = 0.0;
      }

      final double sizeScore;
      final propArea = p.effectiveAreaSqFtX100;
      if (customer.maxAreaSqFtX100 <= 0) {
        sizeScore = 1.0;
      } else if (propArea >= customer.minAreaSqFtX100 &&
          propArea <= customer.maxAreaSqFtX100) {
        sizeScore = 1.0;
      } else {
        sizeScore = 0.4;
      }

      final weighted = (weights.category * catScore +
              weights.budget * budgetScore +
              weights.location * locScore +
              weights.size * sizeScore) /
          totalWeight;
      final scorePercent = (weighted * 100).round();
      if (scorePercent < minScorePercent) continue;

      final reasons = <MatchReason>[
        if (catScore == 1.0)
          const MatchReason(
            kind: MatchReasonKind.categoryMatch,
            isPositive: true,
          ),
        if (budgetScore == 1.0)
          const MatchReason(
            kind: MatchReasonKind.budgetExact,
            isPositive: true,
          )
        else if (budgetScore > 0)
          const MatchReason(
            kind: MatchReasonKind.budgetNear,
            isPositive: false,
          ),
        if (locScore == 1.0)
          const MatchReason(
            kind: MatchReasonKind.preferredVillage,
            isPositive: true,
          )
        else if (locScore > 0)
          const MatchReason(
            kind: MatchReasonKind.sameDistrict,
            isPositive: false,
          ),
        if (sizeScore == 1.0)
          const MatchReason(
            kind: MatchReasonKind.sizeExact,
            isPositive: true,
          )
        else
          const MatchReason(
            kind: MatchReasonKind.sizeDiffers,
            isPositive: false,
          ),
      ];

      final isFullMatch =
          catScore == 1.0 &&
          budgetScore == 1.0 &&
          locScore == 1.0 &&
          sizeScore == 1.0;

      results.add(
        PropertyMatchResult(
          property: p,
          scorePercent: scorePercent,
          isFullMatch: isFullMatch,
          reasons: reasons,
        ),
      );
    }

    results.sort((a, b) => b.scorePercent.compareTo(a.scorePercent));
    return results;
  }
}
