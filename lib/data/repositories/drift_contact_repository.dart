import '../../core/errors/app_exception.dart';
import '../../core/utils/app_logger.dart';
import '../../domain/entities/contact.dart';
import '../../domain/repositories/contact_repository.dart';
import '../daos/contact_dao.dart';

/// Offline SQLite-backed implementation of [ContactRepository].
class DriftContactRepository implements ContactRepository {
  DriftContactRepository(this._dao);

  final ContactDao _dao;

  @override
  Stream<List<CustomerEntity>> watchCustomers() => _dao.watchCustomers();

  @override
  Stream<CustomerEntity?> watchCustomerById(String id) =>
      _dao.watchCustomerById(id);

  @override
  Future<CustomerEntity?> getCustomerById(String id) async {
    try {
      return await _dao.getCustomerById(id);
    } catch (e, st) {
      AppLogger.error('ContactRepo', 'getCustomerById failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not load customer.', cause: e);
    }
  }

  @override
  Future<CustomerEntity> saveCustomer(CustomerEntity customer) async {
    try {
      return await _dao.saveCustomer(customer);
    } catch (e, st) {
      AppLogger.error('ContactRepo', 'saveCustomer failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save customer.', cause: e);
    }
  }

  @override
  Stream<List<OwnerEntity>> watchOwners() => _dao.watchOwners();

  @override
  Stream<OwnerEntity?> watchOwnerById(String id) => _dao.watchOwnerById(id);

  @override
  Future<OwnerEntity?> getOwnerById(String id) async {
    try {
      return await _dao.getOwnerById(id);
    } catch (e, st) {
      AppLogger.error('ContactRepo', 'getOwnerById failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not load owner.', cause: e);
    }
  }

  @override
  Future<OwnerEntity> saveOwner(OwnerEntity owner) async {
    try {
      return await _dao.saveOwner(owner);
    } catch (e, st) {
      AppLogger.error('ContactRepo', 'saveOwner failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save owner.', cause: e);
    }
  }

  @override
  Stream<MatchingWeights> watchMatchingWeights() => _dao.watchMatchingWeights();

  @override
  Future<void> saveMatchingWeights(MatchingWeights weights) async {
    try {
      await _dao.saveMatchingWeights(weights);
    } catch (e, st) {
      AppLogger.error('ContactRepo', 'saveMatchingWeights failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save matching weights.', cause: e);
    }
  }

  @override
  Stream<List<CustomerPropertyLink>> watchCustomerLinks(String customerId) =>
      _dao.watchCustomerLinks(customerId);

  @override
  Future<void> saveCustomerPropertyLink({
    required String customerId,
    required String propertyId,
    required CustomerInterestStatus interest,
  }) async {
    try {
      await _dao.saveCustomerPropertyLink(
        customerId: customerId,
        propertyId: propertyId,
        interest: interest,
      );
    } catch (e, st) {
      AppLogger.error('ContactRepo', 'saveCustomerPropertyLink failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not link property to customer.', cause: e);
    }
  }

  @override
  Future<void> removeCustomerPropertyLink(
    String customerId,
    String propertyId,
  ) async {
    try {
      await _dao.removeCustomerPropertyLink(customerId, propertyId);
    } catch (e, st) {
      AppLogger.error('ContactRepo', 'removeCustomerPropertyLink failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not remove property link.', cause: e);
    }
  }

  @override
  Stream<MatchingWeights?> watchCustomerMatchingWeights(String customerId) =>
      _dao.watchCustomerMatchingWeights(customerId);

  @override
  Future<void> saveCustomerMatchingWeights(
    String customerId,
    MatchingWeights? weights,
  ) async {
    try {
      await _dao.saveCustomerMatchingWeights(customerId, weights);
    } catch (e, st) {
      AppLogger.error('ContactRepo', 'saveCustomerMatchingWeights failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save customer weights.', cause: e);
    }
  }
}
