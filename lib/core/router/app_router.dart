import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/pdf_report.dart';
import '../../domain/entities/property_enums.dart';
import '../../domain/entities/schedule.dart';
import '../../features/backup/backup_screen.dart';
import '../../features/backup/restore_screen.dart';
import '../../features/comparison/compare_screen.dart';
import '../../features/customers/contact_form_screen.dart';
import '../../features/customers/contacts_list_screen.dart';
import '../../features/customers/customer_detail_screen.dart';
import '../../features/customers/owner_detail_screen.dart';
import '../../features/dashboard/home_screen.dart';
import '../../features/dev_gallery/dev_gallery_screen.dart';
import '../../features/media/media_gallery_screen.dart';
import '../../features/media/photo_viewer_screen.dart';
import '../../features/media/video_player_screen.dart';
import '../../features/pdf/pdf_wizard_screen.dart';
import '../../features/properties/properties_list_screen.dart';
import '../../features/properties/property_detail_screen.dart';
import '../../features/property_form/category_picker_screen.dart';
import '../../features/property_form/property_form_screen.dart';
import '../../features/reminders/schedule_form_screen.dart';
import '../../features/reminders/schedule_screen.dart';
import '../../features/search/search_screen.dart';
import '../../features/security/pin_lock_screen.dart';
import '../../features/security/splash_screen.dart';
import '../../features/security/welcome_screen.dart';
import '../../features/settings/about_screen.dart';
import '../../features/settings/app_lock_screen.dart';
import '../../features/settings/custom_categories_screen.dart';
import '../../features/settings/custom_category_form_screen.dart';
import '../../features/settings/more_hub_screen.dart';
import '../../features/settings/notifications_settings_screen.dart';
import '../../features/settings/pdf_branding_screen.dart';
import '../../features/settings/pin_setup_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/settings/storage_usage_screen.dart';
import 'app_routes.dart';
import 'shell_screen.dart';

export 'app_routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// Main Stage 2A `GoRouter` configuration.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.pin,
        builder: (context, state) => const PinLockScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.properties,
                builder: (context, state) => const PropertiesListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.customers,
                builder: (context, state) => const ContactsListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.search,
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.more,
                builder: (context, state) => const MoreHubScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.addProperty,
        builder: (context, state) => const CategoryPickerScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '${AppRoutes.addProperty}/:category',
        builder: (context, state) {
          final raw = state.pathParameters['category'];
          final cat = PropertyCategoryType.values.firstWhere(
            (c) => c.name == raw,
            orElse: () => PropertyCategoryType.land,
          );
          final customId = state.uri.queryParameters['customId'];
          return PropertyFormScreen(
            category: cat,
            customCategoryId: customId,
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/properties/:id',
        builder: (context, state) => PropertyDetailScreen(
          propertyId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/properties/:id/edit',
        builder: (context, state) => PropertyFormScreen(
          propertyId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/properties/:id/media',
        builder: (context, state) {
          final tabStr = state.uri.queryParameters['tab'];
          final tab = int.tryParse(tabStr ?? '') ?? 0;
          return MediaGalleryScreen(
            propertyId: state.pathParameters['id']!,
            initialTab: tab,
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/properties/:id/media/photo/:index',
        builder: (context, state) {
          final idx = int.tryParse(state.pathParameters['index'] ?? '') ?? 0;
          return PhotoViewerScreen(
            propertyId: state.pathParameters['id']!,
            initialIndex: idx,
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/properties/:id/media/video/:mediaId',
        builder: (context, state) => VideoPlayerScreen(
          propertyId: state.pathParameters['id']!,
          mediaId: state.pathParameters['mediaId']!,
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.addCustomer,
        builder: (context, state) => const ContactFormScreen(isOwner: false),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/customers/:id',
        builder: (context, state) => CustomerDetailScreen(
          customerId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/customers/:id/edit',
        builder: (context, state) => ContactFormScreen(
          isOwner: false,
          contactId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.addOwner,
        builder: (context, state) => const ContactFormScreen(isOwner: true),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/owners/:id',
        builder: (context, state) => OwnerDetailScreen(
          ownerId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/owners/:id/edit',
        builder: (context, state) => ContactFormScreen(
          isOwner: true,
          contactId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.compare,
        builder: (context, state) => const CompareScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.pdf,
        builder: (context, state) {
          final propId = state.uri.queryParameters['propertyId'];
          final rawType = state.uri.queryParameters['type'];
          final type = PdfReportType.values.firstWhere(
            (t) => t.name == rawType,
            orElse: () => PdfReportType.single,
          );
          return PdfWizardScreen(propertyId: propId, initialType: type);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.schedule,
        builder: (context, state) {
          final rawTab = state.uri.queryParameters['tab'];
          final tab = int.tryParse(rawTab ?? '') ?? 0;
          return ScheduleScreen(initialTab: tab);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.scheduleFormPath,
        builder: (context, state) {
          final rawKind = state.uri.queryParameters['kind'];
          final kind = ScheduleFormKind.values.firstWhere(
            (k) => k.name == rawKind,
            orElse: () => ScheduleFormKind.reminder,
          );
          final editId = state.uri.queryParameters['id'];
          final propId = state.uri.queryParameters['propertyId'];
          final custId = state.uri.queryParameters['customerId'];
          final rawDate = state.uri.queryParameters['date'];
          final parsedDate =
              rawDate != null ? DateTime.tryParse(rawDate) : null;
          return ScheduleFormScreen(
            kind: kind,
            editId: editId,
            propertyId: propId,
            customerId: custId,
            initialDate: parsedDate,
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsNotifications,
        builder: (context, state) => const NotificationsSettingsScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsCategories,
        builder: (context, state) => const CustomCategoriesScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsCategoryFormPath,
        builder: (context, state) => CustomCategoryFormScreen(
          categoryId: state.uri.queryParameters['id'],
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsBranding,
        builder: (context, state) => const PdfBrandingScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsLock,
        builder: (context, state) => const AppLockScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsPinSetup,
        builder: (context, state) => const PinSetupScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsStorage,
        builder: (context, state) => const StorageUsageScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsBackup,
        builder: (context, state) => const BackupScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsRestore,
        builder: (context, state) => const RestoreScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settingsAbout,
        builder: (context, state) => const AboutScreen(),
      ),
      if (kDebugMode)
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.devGallery,
          builder: (context, state) => const DevGalleryScreen(),
        ),
    ],
  );
});
