import '../entities/contact.dart';
import '../entities/property.dart';
import '../entities/property_enums.dart';

/// Weighted customer-property matcher supporting configurable weights, mandatory rules, and tolerance.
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
    double? budgetToleranceRatio,
    bool includeUnavailable = false,
    bool hidePartialMatches = false,
  }) {
    final totalWeight = weights.total <= 0 ? 1 : weights.total;
    final toleranceRatio = budgetToleranceRatio ??
        (weights.budgetTolerancePercent.clamp(0, 50) / 100.0);
    final preferredVillagesLower =
        customer.preferredVillages.map((v) => v.trim().toLowerCase()).toSet();
    final extraTokens = customer.additionalRequirements
        .split(RegExp(r'[,;\s]+'))
        .map((e) => e.trim().toLowerCase())
        .where((e) => e.length >= 2)
        .toList(growable: false);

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
      } else if (p.askingPricePaise >= (minP * (1 - toleranceRatio)) &&
          p.askingPricePaise <= (maxP * (1 + toleranceRatio))) {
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

      final double facingScore;
      if (customer.preferredFacing == null) {
        facingScore = 1.0;
      } else if (p.facing == customer.preferredFacing) {
        facingScore = 1.0;
      } else {
        facingScore = 0.0;
      }

      final double loanScore;
      if (!customer.bankLoanRequired) {
        loanScore = 1.0;
      } else if (p.bankLoanAvailable) {
        loanScore = 1.0;
      } else {
        loanScore = 0.0;
      }

      final double extraScore;
      if (extraTokens.isEmpty) {
        extraScore = 1.0;
      } else {
        final haystack =
            '${p.name} ${p.description} ${p.notes} ${p.facilities.join(' ')} ${p.customFieldValues.values.join(' ')}'
                .toLowerCase();
        final hits = extraTokens.where(haystack.contains).length;
        extraScore = hits / extraTokens.length;
      }

      final weighted = (weights.category * catScore +
              weights.budget * budgetScore +
              weights.location * locScore +
              weights.size * sizeScore +
              weights.facing * facingScore +
              weights.bankLoan * loanScore +
              weights.additionalRequirements * extraScore) /
          totalWeight;
      final scorePercent = (weighted * 100).round();

      final mandatoryFailures = <MandatoryCriterion>[];
      if (weights.mandatoryCategory && catScore < 1.0) {
        mandatoryFailures.add(MandatoryCriterion.category);
      }
      if (weights.mandatoryBudgetMax &&
          maxP > 0 &&
          p.askingPricePaise > maxP) {
        mandatoryFailures.add(MandatoryCriterion.budgetMax);
      }
      if (weights.mandatoryDistrict &&
          customer.district.trim().isNotEmpty &&
          !sameDistrict) {
        mandatoryFailures.add(MandatoryCriterion.district);
      }

      final isFullMatch =
          mandatoryFailures.isEmpty &&
          catScore == 1.0 &&
          budgetScore == 1.0 &&
          locScore == 1.0 &&
          sizeScore == 1.0 &&
          (customer.preferredFacing == null || facingScore == 1.0) &&
          (!customer.bankLoanRequired || loanScore == 1.0) &&
          (extraTokens.isEmpty || extraScore >= 0.5);

      if (hidePartialMatches && !isFullMatch) continue;
      if (scorePercent < minScorePercent) continue;

      final reasons = <MatchReason>[
        if (catScore == 1.0)
          const MatchReason(
            kind: MatchReasonKind.categoryMatch,
            isPositive: true,
          )
        else if (weights.mandatoryCategory)
          const MatchReason(
            kind: MatchReasonKind.categoryMismatch,
            isPositive: false,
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
          )
        else if (weights.mandatoryBudgetMax && maxP > 0)
          const MatchReason(
            kind: MatchReasonKind.budgetMismatch,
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
          )
        else if (weights.mandatoryDistrict &&
            customer.district.trim().isNotEmpty)
          const MatchReason(
            kind: MatchReasonKind.districtMismatch,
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
        if (customer.preferredFacing != null)
          MatchReason(
            kind: facingScore == 1.0
                ? MatchReasonKind.facingMatch
                : MatchReasonKind.facingMismatch,
            isPositive: facingScore == 1.0,
          ),
        if (customer.bankLoanRequired)
          MatchReason(
            kind: loanScore == 1.0
                ? MatchReasonKind.loanMatch
                : MatchReasonKind.loanMismatch,
            isPositive: loanScore == 1.0,
          ),
        if (extraTokens.isNotEmpty)
          MatchReason(
            kind: extraScore >= 0.5
                ? MatchReasonKind.additionalMatch
                : MatchReasonKind.additionalMismatch,
            isPositive: extraScore >= 0.5,
          ),
      ];

      results.add(
        PropertyMatchResult(
          property: p,
          scorePercent: scorePercent,
          isFullMatch: isFullMatch,
          reasons: reasons,
          mandatoryFailures: mandatoryFailures,
        ),
      );
    }

    results.sort((a, b) => b.scorePercent.compareTo(a.scorePercent));
    return results;
  }
}
