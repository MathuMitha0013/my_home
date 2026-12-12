import '../../domain/entities/schedule.dart';

/// Route paths for MY HOME navigation.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String pin = '/pin';
  static const String home = '/home';
  static const String properties = '/properties';
  static const String customers = '/customers';
  static const String addCustomer = '/customers/add';
  static const String addOwner = '/owners/add';
  static const String search = '/search';
  static const String compare = '/compare';
  static const String pdf = '/pdf';
  static const String schedule = '/schedule';
  static const String scheduleFormPath = '/schedule/form';
  static const String more = '/more';
  static const String settings = '/more/settings';
  static const String settingsNotifications = '/more/settings/notifications';
  static const String settingsCategories = '/more/settings/categories';
  static const String settingsCategoryFormPath = '/more/settings/categories/form';
  static const String settingsBranding = '/more/settings/branding';
  static const String settingsLock = '/more/lock';
  static const String settingsPinSetup = '/more/lock/pin';
  static const String settingsStorage = '/more/storage';
  static const String settingsBackup = '/more/backup';
  static const String settingsRestore = '/more/backup/restore';
  static const String settingsAbout = '/more/about';
  static const String addProperty = '/properties/add';
  static const String devGallery = '/dev/gallery';

  static String addPropertyForCategory(
    String categoryName, {
    String? customCategoryId,
  }) {
    final base = '/properties/add/$categoryName';
    if (customCategoryId == null || customCategoryId.isEmpty) {
      return base;
    }
    return Uri(
      path: base,
      queryParameters: <String, String>{'customId': customCategoryId},
    ).toString();
  }

  static String propertyDetail(String id) => '/properties/$id';

  static String editProperty(String id) => '/properties/$id/edit';

  static String propertyMedia(String id, {int initialTab = 0}) =>
      initialTab == 0
          ? '/properties/$id/media'
          : '/properties/$id/media?tab=$initialTab';

  static String propertyPhotoViewer(String id, int index) =>
      '/properties/$id/media/photo/$index';

  static String propertyVideoPlayer(String id, String mediaId) =>
      '/properties/$id/media/video/$mediaId';

  static String customerDetail(String id) => '/customers/$id';

  static String editCustomer(String id) => '/customers/$id/edit';

  static String ownerDetail(String id) => '/owners/$id';

  static String editOwner(String id) => '/owners/$id/edit';

  static String pdfWizard({String? propertyId, String type = 'single'}) {
    final params = <String, String>{'type': type};
    if (propertyId != null && propertyId.isNotEmpty) {
      params['propertyId'] = propertyId;
    }
    return Uri(path: pdf, queryParameters: params).toString();
  }

  static String scheduleTab(int tab) => tab == 0
      ? schedule
      : Uri(path: schedule, queryParameters: {'tab': '$tab'}).toString();

  static String scheduleForm(
    ScheduleFormKind kind, {
    String? itemId,
    String? propertyId,
    String? customerId,
    DateTime? date,
  }) {
    final params = <String, String>{'kind': kind.name};
    if (itemId != null && itemId.isNotEmpty) {
      params['id'] = itemId;
    }
    if (propertyId != null && propertyId.isNotEmpty) {
      params['propertyId'] = propertyId;
    }
    if (customerId != null && customerId.isNotEmpty) {
      params['customerId'] = customerId;
    }
    if (date != null) {
      final y = date.year.toString().padLeft(4, '0');
      final m = date.month.toString().padLeft(2, '0');
      final d = date.day.toString().padLeft(2, '0');
      params['date'] = '$y-$m-$d';
    }
    return Uri(path: scheduleFormPath, queryParameters: params).toString();
  }

  static String settingsCategoryForm({String? categoryId}) {
    if (categoryId == null || categoryId.isEmpty) {
      return settingsCategoryFormPath;
    }
    return Uri(
      path: settingsCategoryFormPath,
      queryParameters: <String, String>{'id': categoryId},
    ).toString();
  }
}
