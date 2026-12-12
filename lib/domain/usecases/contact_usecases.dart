import '../entities/contact.dart';
import '../repositories/contact_repository.dart';

class WatchCustomersUseCase {
  const WatchCustomersUseCase(this._repository);
  final ContactRepository _repository;
  Stream<List<CustomerEntity>> call() => _repository.watchCustomers();
}

class WatchCustomerDetailUseCase {
  const WatchCustomerDetailUseCase(this._repository);
  final ContactRepository _repository;
  Stream<CustomerEntity?> call(String id) => _repository.watchCustomerById(id);
}

class GetCustomerByIdUseCase {
  const GetCustomerByIdUseCase(this._repository);
  final ContactRepository _repository;
  Future<CustomerEntity?> call(String id) => _repository.getCustomerById(id);
}

class SaveCustomerUseCase {
  const SaveCustomerUseCase(this._repository);
  final ContactRepository _repository;
  Future<CustomerEntity> call(CustomerEntity customer) =>
      _repository.saveCustomer(customer);
}

class WatchOwnersUseCase {
  const WatchOwnersUseCase(this._repository);
  final ContactRepository _repository;
  Stream<List<OwnerEntity>> call() => _repository.watchOwners();
}

class WatchOwnerDetailUseCase {
  const WatchOwnerDetailUseCase(this._repository);
  final ContactRepository _repository;
  Stream<OwnerEntity?> call(String id) => _repository.watchOwnerById(id);
}

class GetOwnerByIdUseCase {
  const GetOwnerByIdUseCase(this._repository);
  final ContactRepository _repository;
  Future<OwnerEntity?> call(String id) => _repository.getOwnerById(id);
}

class SaveOwnerUseCase {
  const SaveOwnerUseCase(this._repository);
  final ContactRepository _repository;
  Future<OwnerEntity> call(OwnerEntity owner) => _repository.saveOwner(owner);
}

class WatchMatchingWeightsUseCase {
  const WatchMatchingWeightsUseCase(this._repository);
  final ContactRepository _repository;
  Stream<MatchingWeights> call() => _repository.watchMatchingWeights();
}

class SaveMatchingWeightsUseCase {
  const SaveMatchingWeightsUseCase(this._repository);
  final ContactRepository _repository;
  Future<void> call(MatchingWeights weights) =>
      _repository.saveMatchingWeights(weights);
}
