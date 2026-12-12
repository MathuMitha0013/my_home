import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/property_enums.dart';
import '../../features/properties/utils/property_formatters.dart';
import '../l10n/l10n.dart';
import '../router/app_routes.dart';
import 'app_bottom_sheet.dart';
import 'app_list_item.dart';

/// Opens the `Choose category` modal bottom sheet matching `MY HOME batch 1_ launch and home.html`.
Future<void> showChooseCategorySheet(BuildContext context) async {
  final l10n = context.l10n;
  const categories = PropertyCategoryType.values;

  final selected = await showAppBottomSheet<PropertyCategoryType>(
    context: context,
    title: l10n.chooseCategory,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(categories.length, (i) {
        final category = categories[i];
        return AppListItem(
          title: PropertyFormatters.categoryLabel(l10n, category),
          leadingIcon: PropertyFormatters.categoryIcon(category),
          showBottomBorder: i < categories.length - 1,
          onTap: () => Navigator.of(ctx).pop(category),
        );
      }),
    ),
  );

  if (selected != null && context.mounted) {
    context.push(AppRoutes.addPropertyForCategory(selected.name));
  }
}
