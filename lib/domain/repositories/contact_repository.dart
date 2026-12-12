import '../entities/contact.dart';

/// Repository contract for Customers, Owners, and matching weights.
abstract class ContactRepository {
  Stream<List<CustomerEntity>> watchCustomers();
  Stream<CustomerEntity?> watchCustomerById(String id);
  Future<CustomerEntity?> getCustomerById(String id);
  Future<CustomerEntity> saveCustomer(CustomerEntity customer);

  Stream<List<CustomerPropertyLink>> watchCustomerLinks(String customerId);
  Future<void> saveCustomerPropertyLink({
    required String customerId,
    required String propertyId,
    required CustomerInterestStatus interest,
  });
  Future<void> removeCustomerPropertyLink(String customerId, String propertyId);

  Stream<List<OwnerEntity>> watchOwners();
  Stream<OwnerEntity?> watchOwnerById(String id);
  Future<OwnerEntity?> getOwnerById(String id);
  Future<OwnerEntity> saveOwner(OwnerEntity owner);

  Stream<MatchingWeights> watchMatchingWeights();
  Future<void> saveMatchingWeights(MatchingWeights weights);
  Stream<MatchingWeights?> watchCustomerMatchingWeights(String customerId);
  Future<void> saveCustomerMatchingWeights(
    String customerId,
    MatchingWeights? weights,
  );
}
