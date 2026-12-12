import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/settings.dart';
import 'providers/settings_providers.dart';
import 'widgets/settings_components.dart';

/// Add / edit custom category & fields screen matching `#catf` in Batch 9 HTML.
class CustomCategoryFormScreen extends ConsumerStatefulWidget {
  const CustomCategoryFormScreen({super.key, this.categoryId});

  final String? categoryId;

  @override
  ConsumerState<CustomCategoryFormScreen> createState() =>
      _CustomCategoryFormScreenState();
}

class _CustomCategoryFormScreenState
    extends ConsumerState<CustomCategoryFormScreen> {
  final _nameCtrl = TextEditingController();
  final _uuid = const Uuid();

  late List<_EditableField> _fields;
  bool _dirty = false;
  String? _nameError;
  final Map<int, String?> _fieldErrors = <int, String?>{};
  bool _initialized = false;

  bool get _isEditing =>
      widget.categoryId != null && widget.categoryId!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _fields = <_EditableField>[];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    final existing = ref.read(settingsProvider).customCategories;
    if (_isEditing) {
      for (final c in existing) {
        if (c.id == widget.categoryId) {
          _nameCtrl.text = c.name;
          _fields = c.fields
              .map(
                (f) => _EditableField(
                  id: f.id,
                  ctrl: TextEditingController(text: f.name),
                  type: f.type,
                  required: f.required,
                ),
              )
              .toList();
          break;
        }
      }
    }
    if (_fields.isEmpty) {
      _fields = <_EditableField>[
        _EditableField(
          id: _uuid.v4(),
          ctrl: TextEditingController(),
          type: CustomFieldType.text,
          required: false,
        ),
      ];
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    for (final f in _fields) {
      f.ctrl.dispose();
    }
    super.dispose();
  }

  String _typeLabel(AppLocalizations l10n, CustomFieldType type) {
    return switch (type) {
      CustomFieldType.text => l10n.catsTypeText,
      CustomFieldType.number => l10n.catsTypeNumber,
      CustomFieldType.date => l10n.catsTypeDate,
      CustomFieldType.yesNo => l10n.catsTypeYesNo,
      CustomFieldType.choice => l10n.catsTypeChoice,
    };
  }

  Future<void> _handleBack() async {
    if (!_dirty) {
      if (mounted) Navigator.of(context).pop();
      return;
    }
    final l10n = context.l10n;
    final discard = await showAppConfirmDialog(
      context: context,
      title: l10n.formDiscardTitle,
      message: l10n.formDiscardBody(_nameCtrl.text.trim().isEmpty
          ? l10n.catsNewTitle.toLowerCase()
          : _nameCtrl.text.trim()),
      cancelLabel: l10n.formKeepEditing,
      confirmLabel: l10n.formDiscardChanges,
    );
    if (discard == true && mounted) {
      Navigator.of(context).pop();
    }
  }

  void _addField() {
    final l10n = context.l10n;
    if (_fields.length >= CustomCategoryDefinition.maxFields) {
      showAppSnackBar(context: context, message: l10n.catsMaxFieldsToast);
      return;
    }
    setState(() {
      _fields.add(
        _EditableField(
          id: _uuid.v4(),
          ctrl: TextEditingController(),
          type: CustomFieldType.text,
          required: false,
        ),
      );
      _dirty = true;
    });
  }

  void _removeField(int index) {
    final l10n = context.l10n;
    if (_fields.length <= CustomCategoryDefinition.minFields) {
      showAppSnackBar(context: context, message: l10n.catsMinFieldsToast);
      return;
    }
    setState(() {
      final removed = _fields.removeAt(index);
      removed.ctrl.dispose();
      _fieldErrors.clear();
      _dirty = true;
    });
  }

  Future<void> _deleteCategory() async {
    final l10n = context.l10n;
    final name = _nameCtrl.text.trim();
    final confirmed = await showAppConfirmDialog(
      context: context,
      title: l10n.catsDeleteDialogTitle(name),
      message: l10n.catsDeleteDialogBody,
      cancelLabel: l10n.actionCancel,
      confirmLabel: l10n.catsDeleteCategory,
      destructive: true,
    );
    if (confirmed != true || !mounted) return;
    ref.read(settingsProvider.notifier).deleteCustomCategory(widget.categoryId!);
    Navigator.of(context).pop();
    showAppSnackBar(context: context, message: l10n.catsDeletedToast);
  }

  void _save() {
    final l10n = context.l10n;
    final existing = ref.read(settingsProvider).customCategories;

    final nameCode = CustomCategoryValidator.validateCategoryName(
      _nameCtrl.text,
      existing,
      editingId: widget.categoryId,
    );
    final nextNameErr = switch (nameCode) {
      'empty' => l10n.catsErrNameEmpty,
      'duplicate' => l10n.catsErrNameDuplicate,
      _ => null,
    };

    final defs = _fields
        .map(
          (f) => CustomFieldDefinition(
            id: f.id,
            name: f.ctrl.text.trim(),
            type: f.type,
            required: f.required,
          ),
        )
        .toList();
    final fieldCodes = CustomCategoryValidator.validateFieldNames(defs);
    final nextFieldErrors = <int, String?>{};
    var errCount = nextNameErr != null ? 1 : 0;
    for (var i = 0; i < fieldCodes.length; i++) {
      final err = switch (fieldCodes[i]) {
        'empty' => l10n.catsErrFieldEmpty,
        'duplicate' => l10n.catsErrFieldDuplicate,
        _ => null,
      };
      if (err != null) {
        nextFieldErrors[i] = err;
        errCount++;
      }
    }

    if (errCount > 0) {
      setState(() {
        _nameError = nextNameErr;
        _fieldErrors
          ..clear()
          ..addAll(nextFieldErrors);
      });
      showAppSnackBar(
        context: context,
        message: l10n.formFixFieldsToSave(errCount),
      );
      return;
    }

    final saved = CustomCategoryDefinition(
      id: _isEditing ? widget.categoryId! : _uuid.v4(),
      name: _nameCtrl.text.trim(),
      fields: defs,
    );
    ref.read(settingsProvider.notifier).saveCustomCategory(saved);
    Navigator.of(context).pop();
    showAppSnackBar(context: context, message: l10n.catsSavedToast);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _handleBack();
        }
      },
      child: Scaffold(
        backgroundColor: colors.bg,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(
                title: _isEditing ? l10n.catsEditTitle : l10n.catsNewTitle,
                leadingIcon: AppIconType.back,
                leadingTooltip: l10n.actionBack,
                onLeadingPressed: _handleBack,
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenMargin,
                    0,
                    AppSpacing.screenMargin,
                    AppSpacing.section,
                  ),
                  children: [
                    AppTextField(
                      label: l10n.catsNameLabel,
                      controller: _nameCtrl,
                      requiredField: true,
                      helperText: l10n.catsNameHelp,
                      errorText: _nameError,
                      onChanged: (_) {
                        setState(() {
                          _dirty = true;
                          _nameError = null;
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    Text(l10n.catsFieldsHeading, style: styles.bodyStrong),
                    const SizedBox(height: AppSpacing.unit),
                    for (var i = 0; i < _fields.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.unit),
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.cardGap),
                          decoration: BoxDecoration(
                            color: colors.surface,
                            borderRadius: BorderRadius.circular(AppRadii.control),
                            border: Border.all(
                              color: colors.border,
                              width: AppSpacing.borderWidth,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    AppTextField(
                                      controller: _fields[i].ctrl,
                                      hintText: l10n.catsFieldNameHint,
                                      errorText: _fieldErrors[i],
                                      onChanged: (_) {
                                        setState(() {
                                          _dirty = true;
                                          _fieldErrors.remove(i);
                                        });
                                      },
                                    ),
                                    const SizedBox(height: AppSpacing.unit),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: AppDropdownField<CustomFieldType>(
                                            value: _fields[i].type,
                                            items: CustomFieldType.values
                                                .map(
                                                  (t) => DropdownMenuItem(
                                                    value: t,
                                                    child: Text(
                                                      _typeLabel(l10n, t),
                                                    ),
                                                  ),
                                                )
                                                .toList(),
                                            onChanged: (t) {
                                              if (t == null) return;
                                              setState(() {
                                                _fields[i].type = t;
                                                _dirty = true;
                                              });
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: AppSpacing.unit),
                                        Text(
                                          l10n.catsFieldRequired,
                                          style: styles.caption,
                                        ),
                                        const SizedBox(width: AppSpacing.unit),
                                        AppToggleSwitch(
                                          value: _fields[i].required,
                                          semanticLabel: l10n.catsFieldRequired,
                                          onChanged: (v) {
                                            setState(() {
                                              _fields[i].required = v;
                                              _dirty = true;
                                            });
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.xs),
                              AppIconButton(
                                icon: AppIconType.close,
                                tooltip: l10n.catsRemoveFieldLabel,
                                onPressed: () => _removeField(i),
                              ),
                            ],
                          ),
                        ),
                      ),
                    AppButton(
                      label: l10n.catsAddField,
                      variant: AppButtonVariant.secondary,
                      expanded: true,
                      onPressed: _addField,
                    ),
                    if (_isEditing) ...[
                      const SizedBox(height: AppSpacing.screenMargin),
                      AppButton(
                        label: l10n.catsDeleteCategory,
                        variant: AppButtonVariant.text,
                        expanded: true,
                        onPressed: _deleteCategory,
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenMargin,
                  vertical: AppSpacing.cardGap,
                ),
                decoration: BoxDecoration(
                  color: colors.surface,
                  border: Border(
                    top: BorderSide(
                      color: colors.border,
                      width: AppSpacing.borderWidth,
                    ),
                  ),
                ),
                child: AppButton(
                  label: l10n.catsSaveCategory,
                  expanded: true,
                  onPressed: _save,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditableField {
  _EditableField({
    required this.id,
    required this.ctrl,
    required this.type,
    required this.required,
  });

  final String id;
  final TextEditingController ctrl;
  CustomFieldType type;
  bool required;
}
