import '../entities/contact.dart';

/// Repository contract for Customers, Owners, and matching weights.
abstract class ContactRepository {
  Stream<List<CustomerEntity>> watchCustomers();
  Stream<CustomerEntity?> watchCustomerById(String id);
  Future<CustomerEntity?> getCustomerById(String id);
  Future<CustomerEntity> saveCustomer(CustomerEntity customer);

  Stream<List<OwnerEntity>> watchOwners();
  Stream<OwnerEntity?> watchOwnerById(String id);
  Future<OwnerEntity?> getOwnerById(String id);
  Future<OwnerEntity> saveOwner(OwnerEntity owner);

  Stream<MatchingWeights> watchMatchingWeights();
  Future<void> saveMatchingWeights(MatchingWeights weights);
}
