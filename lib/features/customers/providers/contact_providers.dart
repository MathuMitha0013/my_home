import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/database_providers.dart';
import '../../../data/repositories/drift_contact_repository.dart';
import '../../../domain/entities/contact.dart';
import '../../../domain/entities/property.dart';
import '../../../domain/repositories/contact_repository.dart';
import '../../../domain/services/property_matcher.dart';
import '../../../domain/usecases/contact_usecases.dart';
import '../../properties/providers/property_providers.dart';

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

/// Computes ranked property matches for [customer] using current properties & weights.
final customerMatchesProvider =
    Provider.family<List<PropertyMatchResult>, CustomerEntity>((ref, customer) {
  final props =
      ref.watch(propertiesListProvider).asData?.value ?? const <PropertyEntity>[];
  final weights =
      ref.watch(matchingWeightsProvider).asData?.value ?? MatchingWeights.defaults;
  final matcher = ref.watch(propertyMatcherProvider);
  return matcher.matchCustomer(
    customer: customer,
    properties: props,
    weights: weights,
  );
});
