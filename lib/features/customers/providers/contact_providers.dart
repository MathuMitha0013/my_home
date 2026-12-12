import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/database_providers.dart';
import '../../../data/repositories/drift_contact_repository.dart';
import '../../../domain/entities/contact.dart';
import '../../../domain/entities/property.dart';
import '../../../domain/entities/schedule.dart';
import '../../../domain/repositories/contact_repository.dart';
import '../../../domain/services/property_matcher.dart';
import '../../../domain/usecases/contact_usecases.dart';
import '../../properties/providers/property_providers.dart';
import '../../reminders/providers/schedule_providers.dart';

/// Repository provider for Customers, Owners, and matching weights backed by Drift SQLite.
final contactRepositoryProvider = Provider<ContactRepository>((ref) {
  return DriftContactRepository(ref.watch(contactDaoProvider));
});

final propertyMatcherProvider = Provider<PropertyMatcher>(
  (_) => const PropertyMatcher(),
);

final watchCustomersUseCaseProvider = Provider<WatchCustomersUseCase>(
  (ref) => WatchCustomersUseCase(ref.watch(contactRepositoryProvider)),
);

final watchCustomerDetailUseCaseProvider = Provider<WatchCustomerDetailUseCase>(
  (ref) => WatchCustomerDetailUseCase(ref.watch(contactRepositoryProvider)),
);

final getCustomerByIdUseCaseProvider = Provider<GetCustomerByIdUseCase>(
  (ref) => GetCustomerByIdUseCase(ref.watch(contactRepositoryProvider)),
);

final saveCustomerUseCaseProvider = Provider<SaveCustomerUseCase>(
  (ref) => SaveCustomerUseCase(ref.watch(contactRepositoryProvider)),
);

final watchOwnersUseCaseProvider = Provider<WatchOwnersUseCase>(
  (ref) => WatchOwnersUseCase(ref.watch(contactRepositoryProvider)),
);

final watchOwnerDetailUseCaseProvider = Provider<WatchOwnerDetailUseCase>(
  (ref) => WatchOwnerDetailUseCase(ref.watch(contactRepositoryProvider)),
);

final getOwnerByIdUseCaseProvider = Provider<GetOwnerByIdUseCase>(
  (ref) => GetOwnerByIdUseCase(ref.watch(contactRepositoryProvider)),
);

final saveOwnerUseCaseProvider = Provider<SaveOwnerUseCase>(
  (ref) => SaveOwnerUseCase(ref.watch(contactRepositoryProvider)),
);

final watchMatchingWeightsUseCaseProvider =
    Provider<WatchMatchingWeightsUseCase>(
  (ref) => WatchMatchingWeightsUseCase(ref.watch(contactRepositoryProvider)),
);

final saveMatchingWeightsUseCaseProvider = Provider<SaveMatchingWeightsUseCase>(
  (ref) => SaveMatchingWeightsUseCase(ref.watch(contactRepositoryProvider)),
);

final watchCustomerLinksUseCaseProvider = Provider<WatchCustomerLinksUseCase>(
  (ref) => WatchCustomerLinksUseCase(ref.watch(contactRepositoryProvider)),
);

final saveCustomerPropertyLinkUseCaseProvider =
    Provider<SaveCustomerPropertyLinkUseCase>(
  (ref) => SaveCustomerPropertyLinkUseCase(ref.watch(contactRepositoryProvider)),
);

final removeCustomerPropertyLinkUseCaseProvider =
    Provider<RemoveCustomerPropertyLinkUseCase>(
  (ref) =>
      RemoveCustomerPropertyLinkUseCase(ref.watch(contactRepositoryProvider)),
);

final watchCustomerMatchingWeightsUseCaseProvider =
    Provider<WatchCustomerMatchingWeightsUseCase>(
  (ref) => WatchCustomerMatchingWeightsUseCase(
    ref.watch(contactRepositoryProvider),
  ),
);

final saveCustomerMatchingWeightsUseCaseProvider =
    Provider<SaveCustomerMatchingWeightsUseCase>(
  (ref) => SaveCustomerMatchingWeightsUseCase(
    ref.watch(contactRepositoryProvider),
  ),
);

final customerLinksProvider =
    StreamProvider.family<List<CustomerPropertyLink>, String>((ref, customerId) {
  return ref.watch(watchCustomerLinksUseCaseProvider)(customerId);
});

final customerMatchingWeightsProvider =
    StreamProvider.family<MatchingWeights?, String>((ref, customerId) {
  return ref.watch(watchCustomerMatchingWeightsUseCaseProvider)(customerId);
});

final effectiveCustomerWeightsProvider =
    Provider.family<MatchingWeights, String>((ref, customerId) {
  final custom =
      ref.watch(customerMatchingWeightsProvider(customerId)).asData?.value;
  if (custom != null) return custom;
  return ref.watch(matchingWeightsProvider).asData?.value ??
      MatchingWeights.defaults;
});

final customerVisitsProvider =
    Provider.family<List<SiteVisitEntity>, String>((ref, customerId) {
  final visits =
      ref.watch(visitsListProvider).asData?.value ?? const <SiteVisitEntity>[];
  return visits.where((v) => v.customerId == customerId).toList(growable: false);
});

final customersListProvider = StreamProvider<List<CustomerEntity>>(
  (ref) => ref.watch(watchCustomersUseCaseProvider)(),
);

final customerDetailProvider =
    StreamProvider.family<CustomerEntity?, String>((ref, id) {
  return ref.watch(watchCustomerDetailUseCaseProvider)(id);
});

final ownersListProvider = StreamProvider<List<OwnerEntity>>(
  (ref) => ref.watch(watchOwnersUseCaseProvider)(),
);

final ownerDetailProvider =
    StreamProvider.family<OwnerEntity?, String>((ref, id) {
  return ref.watch(watchOwnerDetailUseCaseProvider)(id);
});

final matchingWeightsProvider = StreamProvider<MatchingWeights>(
  (ref) => ref.watch(watchMatchingWeightsUseCaseProvider)(),
);

/// Computes ranked property matches for [customer] using current properties & effective weights.
final customerMatchesProvider =
    Provider.family<List<PropertyMatchResult>, CustomerEntity>((ref, customer) {
  final props =
      ref.watch(propertiesListProvider).asData?.value ?? const <PropertyEntity>[];
  final weights = ref.watch(effectiveCustomerWeightsProvider(customer.id));
  final matcher = ref.watch(propertyMatcherProvider);
  return matcher.matchCustomer(
    customer: customer,
    properties: props,
    weights: weights,
  );
});
