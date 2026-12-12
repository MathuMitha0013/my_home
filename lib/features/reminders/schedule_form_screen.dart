import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/contact.dart';
import '../../domain/entities/property.dart';
import '../../domain/entities/schedule.dart';
import '../customers/providers/contact_providers.dart';
import 'providers/schedule_providers.dart';
import 'utils/schedule_formatters.dart';

/// Result returned when [ScheduleFormScreen] successfully saves an item.
class ScheduleFormResult {
  const ScheduleFormResult({required this.tabIndex, this.selectedDate});

  final int tabIndex;
  final DateTime? selectedDate;
}

/// Add Reminder / Schedule Visit / Add Brokerage form matching `#v-f` in Batch 8.
class ScheduleFormScreen extends ConsumerStatefulWidget {
  const ScheduleFormScreen({
    super.key,
    required this.kind,
    this.editId,
    this.initialDate,
    this.propertyId,
    this.customerId,
  });

  final ScheduleFormKind kind;
  final String? editId;
  final DateTime? initialDate;
  final String? propertyId;
  final String? customerId;

  @override
  ConsumerState<ScheduleFormScreen> createState() => _ScheduleFormScreenState();
}

class _ScheduleFormScreenState extends ConsumerState<ScheduleFormScreen> {
  // Accordion expansion states
  bool _primaryExpanded = true;
  bool _secondaryExpanded = true;

  // Auto-save indicator
  bool _dirty = false;
  bool _isSaving = false;
  String? _autoSaveTimeLabel;
  Timer? _autoSaveTimer;

  // Shared controllers
  final _titleCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();
  final _timeCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  // Reminder state
  ReminderType _reminderType = ReminderType.call;
  ReminderRepeat _repeat = ReminderRepeat.none;
  String? _selectedPropertyCode;

  // Visit state
  String? _selectedCustomerName;

  // Brokerage state
  BrokeragePayer _payer = BrokeragePayer.buyer;
  BrokerageCommissionType _commissionType = BrokerageCommissionType.percentage;
  final _salePriceCtrl = TextEditingController();
  final _rateCtrl = TextEditingController();
  final _receivedCtrl = TextEditingController();

  // Date/time backing values
  DateTime? _pickedDate;
  TimeOfDay? _pickedTime;

  // Validation errors keyed by field
  final Map<String, String?> _errors = <String, String?>{};
  bool _didApplyInitialLinks = false;
  bool _didHydrateEdit = false;
  ReminderEntity? _editingReminder;
  SiteVisitEntity? _editingVisit;
  BrokerageEntity? _editingBrokerage;

  bool get _isEditing =>
      widget.editId != null && widget.editId!.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    final base = widget.initialDate ?? DateTime.now();
    _pickedDate = scheduleDateOnly(base);
    _dateCtrl.text = ScheduleFormatters.formatDay(_pickedDate!);
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    _titleCtrl.dispose();
    _dateCtrl.dispose();
    _timeCtrl.dispose();
    _notesCtrl.dispose();
    _salePriceCtrl.dispose();
    _rateCtrl.dispose();
    _receivedCtrl.dispose();
    super.dispose();
  }

  void _applyInitialLinksIfNeeded(
    List<PropertyEntity> properties,
    List<CustomerEntity> customers,
  ) {
    if (_didApplyInitialLinks) return;
    _didApplyInitialLinks = true;

    if (widget.propertyId != null && widget.propertyId!.isNotEmpty) {
      for (final p in properties) {
        if (p.id == widget.propertyId || p.code == widget.propertyId) {
          _selectedPropertyCode = p.code;
          if (widget.kind == ScheduleFormKind.brokerage) {
            if (p.askingPricePaise > 0) {
              _salePriceCtrl.text = (p.askingPricePaise / 100).round().toString();
            }
            if (p.brokeragePercent > 0) {
              _rateCtrl.text = p.brokeragePercent == p.brokeragePercent.roundToDouble()
                  ? p.brokeragePercent.toInt().toString()
                  : p.brokeragePercent.toString();
            }
          }
          break;
        }
      }
    }

    if (widget.customerId != null && widget.customerId!.isNotEmpty) {
      for (final c in customers) {
        if (c.id == widget.customerId) {
          _selectedCustomerName = c.name;
          break;
        }
      }
    }
  }

  TimeOfDay? _parseHhMm(String? hhMm) {
    if (hhMm == null || !hhMm.contains(':')) return null;
    final parts = hhMm.split(':');
    if (parts.length != 2) return null;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
      return null;
    }
    return TimeOfDay(hour: h, minute: m);
  }

  String _formatRupeesInput(int paise) {
    final rupees = paise / 100.0;
    return rupees == rupees.roundToDouble()
        ? rupees.toInt().toString()
        : rupees.toStringAsFixed(2);
  }

  void _hydrateForEditIfNeeded({
    required List<ReminderEntity> reminders,
    required List<SiteVisitEntity> visits,
    required List<BrokerageEntity> brokerages,
  }) {
    final targetId = widget.editId;
    if (targetId == null || targetId.isEmpty || _didHydrateEdit) return;

    switch (widget.kind) {
      case ScheduleFormKind.reminder:
        for (final r in reminders) {
          if (r.id == targetId) {
            _didHydrateEdit = true;
            _editingReminder = r;
            _titleCtrl.text = r.title;
            _reminderType = r.type;
            _pickedDate = scheduleDateOnly(r.dueDate);
            _dateCtrl.text = ScheduleFormatters.formatDay(_pickedDate!);
            _pickedTime = _parseHhMm(r.dueTime);
            _timeCtrl.text = r.dueTime == null
                ? ''
                : (ScheduleFormatters.formatTime12h(r.dueTime) ?? r.dueTime!);
            _selectedPropertyCode = r.propertyCode;
            _repeat = r.repeat;
            _notesCtrl.text = r.notes;
            break;
          }
        }
      case ScheduleFormKind.visit:
        for (final v in visits) {
          if (v.id == targetId) {
            _didHydrateEdit = true;
            _editingVisit = v;
            _selectedPropertyCode = v.propertyCode;
            _selectedCustomerName = v.customerName;
            _pickedDate = scheduleDateOnly(v.visitDate);
            _dateCtrl.text = ScheduleFormatters.formatDay(_pickedDate!);
            _pickedTime = _parseHhMm(v.visitTime);
            _timeCtrl.text =
                ScheduleFormatters.formatTime12h(v.visitTime) ?? v.visitTime;
            _notesCtrl.text = v.notes;
            break;
          }
        }
      case ScheduleFormKind.brokerage:
        for (final b in brokerages) {
          if (b.id == targetId) {
            _didHydrateEdit = true;
            _editingBrokerage = b;
            _selectedPropertyCode = b.propertyCode;
            _payer = b.payer;
            _salePriceCtrl.text = _formatRupeesInput(b.salePricePaise);
            _commissionType = b.commissionType;
            if (b.commissionType == BrokerageCommissionType.percentage) {
              _rateCtrl.text = b.percentageRate == b.percentageRate.roundToDouble()
                  ? b.percentageRate.toInt().toString()
                  : b.percentageRate.toString();
            } else {
              _rateCtrl.text = _formatRupeesInput(b.fixedAmountPaise);
            }
            if (b.totalReceivedPaise > 0) {
              _receivedCtrl.text = _formatRupeesInput(b.totalReceivedPaise);
            }
            _pickedDate = scheduleDateOnly(b.dealDate);
            _dateCtrl.text = ScheduleFormatters.formatDay(_pickedDate!);
            _notesCtrl.text = b.notes;
            break;
          }
        }
    }
  }

  void _markDirty([String? clearErrorKey]) {
    _autoSaveTimer?.cancel();
    setState(() {
      _dirty = true;
      if (clearErrorKey != null) {
        _errors.remove(clearErrorKey);
      }
    });
    _autoSaveTimer = Timer(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      final now = DateTime.now();
      final hh = now.hour.toString().padLeft(2, '0');
      final mm = now.minute.toString().padLeft(2, '0');
      setState(() => _autoSaveTimeLabel = '$hh:$mm');
    });
  }

  Future<void> _pickDate() async {
    final today = ref.read(scheduleTodayProvider);
    final initial = _pickedDate ?? today;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(initial.year, initial.month, initial.day),
      firstDate: DateTime(today.year - 1, 1, 1),
      lastDate: DateTime(today.year + 5, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _pickedDate = scheduleDateOnly(picked);
      _dateCtrl.text = ScheduleFormatters.formatDay(_pickedDate!);
      _errors.remove('date');
    });
    _markDirty();
  }

  Future<void> _pickTime() async {
    final initial = _pickedTime ?? const TimeOfDay(hour: 10, minute: 0);
    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
    );
    if (picked == null || !mounted) return;
    final hhMm =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    setState(() {
      _pickedTime = picked;
      _timeCtrl.text = ScheduleFormatters.formatTime12h(hhMm) ?? hhMm;
      _errors.remove('time');
    });
    _markDirty();
  }

  String? get _hhMmTime {
    final t = _pickedTime;
    if (t == null) return null;
    return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
  }

  int _computedBrokeragePaise() {
    final priceRupees =
        double.tryParse(_salePriceCtrl.text.replaceAll(',', '').trim()) ?? 0;
    final rateVal =
        double.tryParse(_rateCtrl.text.replaceAll(',', '').trim()) ?? 0;
    if (_commissionType == BrokerageCommissionType.fixed) {
      if (rateVal <= 0) return 0;
      return (rateVal * 100).round();
    }
    if (priceRupees <= 0 || rateVal <= 0) return 0;
    return (priceRupees * 100 * rateVal / 100.0).round();
  }

  Future<void> _handleClose() async {
    if (!_dirty) {
      if (mounted) Navigator.of(context).pop();
      return;
    }
    final l10n = context.l10n;
    final itemLabel = switch (widget.kind) {
      ScheduleFormKind.reminder => l10n.scheduleSectionReminder.toLowerCase(),
      ScheduleFormKind.visit => l10n.scheduleSectionVisit.toLowerCase(),
      ScheduleFormKind.brokerage => l10n.scheduleSectionBrokerage.toLowerCase(),
    };
    final discard = await showAppConfirmDialog(
      context: context,
      title: l10n.formDiscardTitle,
      message: l10n.scheduleDiscardBody(itemLabel),
      cancelLabel: l10n.formKeepEditing,
      confirmLabel: l10n.formDiscardChanges,
    );
    if (discard == true && mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _save(
    List<PropertyEntity> properties,
    List<CustomerEntity> customers,
  ) async {
    final l10n = context.l10n;
    final today = ref.read(scheduleTodayProvider);
    final todayLabel = ScheduleFormatters.formatDay(today);

    final nextErrors = <String, String?>{};

    switch (widget.kind) {
      case ScheduleFormKind.reminder:
        if (_titleCtrl.text.trim().isEmpty) {
          nextErrors['title'] = l10n.scheduleValidationEnterTitle;
        }
        if (_pickedDate == null) {
          nextErrors['date'] = l10n.scheduleValidationEnterDate;
        } else {
          final isUnchangedEditDate = _editingReminder != null &&
              scheduleDateOnly(_pickedDate!) ==
                  scheduleDateOnly(_editingReminder!.dueDate);
          if (!isUnchangedEditDate &&
              scheduleDateOnly(_pickedDate!).isBefore(today)) {
            nextErrors['date'] = l10n.scheduleDateBeforeTodayError(todayLabel);
          }
        }
      case ScheduleFormKind.visit:
        if (_selectedPropertyCode == null || _selectedPropertyCode!.isEmpty) {
          nextErrors['prop'] = l10n.scheduleValidationSelectProperty;
        }
        if (_selectedCustomerName == null || _selectedCustomerName!.isEmpty) {
          nextErrors['cust'] = l10n.scheduleValidationSelectCustomer;
        }
        if (_pickedDate == null) {
          nextErrors['date'] = l10n.scheduleValidationEnterDate;
        } else {
          final isUnchangedEditDate = _editingVisit != null &&
              scheduleDateOnly(_pickedDate!) ==
                  scheduleDateOnly(_editingVisit!.visitDate);
          if (!isUnchangedEditDate &&
              scheduleDateOnly(_pickedDate!).isBefore(today)) {
            nextErrors['date'] = l10n.scheduleDateBeforeTodayError(todayLabel);
          }
        }
        if (_pickedTime == null) {
          nextErrors['time'] = l10n.scheduleValidationEnterTime;
        }
      case ScheduleFormKind.brokerage:
        if (_selectedPropertyCode == null || _selectedPropertyCode!.isEmpty) {
          nextErrors['prop'] = l10n.scheduleValidationSelectProperty;
        }
        final priceRupees =
            double.tryParse(_salePriceCtrl.text.replaceAll(',', '').trim());
        if (priceRupees == null || priceRupees <= 0) {
          nextErrors['price'] = l10n.scheduleValidationEnterAboveZero;
        }
        final rateVal =
            double.tryParse(_rateCtrl.text.replaceAll(',', '').trim());
        if (rateVal == null || rateVal <= 0) {
          nextErrors['rate'] = l10n.scheduleValidationEnterAboveZero;
        }
        final hasExistingInstallments =
            _editingBrokerage?.partPayments.isNotEmpty ?? false;
        final recRaw = _receivedCtrl.text.replaceAll(',', '').trim();
        if (!hasExistingInstallments && recRaw.isNotEmpty) {
          final recRupees = double.tryParse(recRaw);
          final expectedPaise = _computedBrokeragePaise();
          if (recRupees == null ||
              recRupees < 0 ||
              (recRupees * 100).round() > expectedPaise) {
            nextErrors['rec'] = l10n.scheduleValidationReceivedExceeds;
          }
        }
    }

    if (nextErrors.isNotEmpty) {
      setState(() {
        _errors
          ..clear()
          ..addAll(nextErrors);
        _primaryExpanded = true;
      });
      showAppSnackBar(
        context: context,
        message: l10n.formFixFieldsToSave(nextErrors.length),
      );
      return;
    }

    setState(() => _isSaving = true);

    String? matchedPropertyId;
    if (_selectedPropertyCode != null) {
      for (final p in properties) {
        if (p.code == _selectedPropertyCode) {
          matchedPropertyId = p.id;
          break;
        }
      }
    }

    final actions = ref.read(scheduleActionsProvider);
    final repo = ref.read(scheduleRepositoryProvider);

    try {
      switch (widget.kind) {
        case ScheduleFormKind.reminder:
          final existing = _editingReminder;
          final result = await actions.saveReminder(
            ReminderEntity(
              id: existing?.id ?? '',
              title: _titleCtrl.text.trim(),
              type: _reminderType,
              dueDate: _pickedDate!,
              dueTime: _hhMmTime,
              propertyCode: _selectedPropertyCode,
              propertyId: matchedPropertyId,
              repeat: _repeat,
              notes: _notesCtrl.text.trim(),
              isDone: existing?.isDone ?? false,
              createdAtUtc: existing?.createdAtUtc ?? DateTime.now().toUtc(),
            ),
            channelName: l10n.scheduleNotificationChannelName,
            channelDescription: l10n.scheduleNotificationChannelDesc,
          );
          if (!mounted) return;
          final msg = result.notification.usedInexactFallback
              ? l10n.scheduleNotificationInexactNotice
              : result.notification.notificationsDenied
                  ? l10n.scheduleNotificationDeniedNotice
                  : (existing != null
                      ? l10n.scheduleReminderUpdatedToast
                      : l10n.scheduleReminderAddedToast);
          Navigator.of(context).pop(
            ScheduleFormResult(tabIndex: 0, selectedDate: result.reminder.dueDate),
          );
          showAppSnackBar(context: context, message: msg);
        case ScheduleFormKind.visit:
          String? matchedCustomerId;
          for (final c in customers) {
            if (c.name == _selectedCustomerName) {
              matchedCustomerId = c.id;
              break;
            }
          }
          final existing = _editingVisit;
          await repo.saveVisit(
            SiteVisitEntity(
              id: existing?.id ?? '',
              customerName: _selectedCustomerName!,
              customerId: matchedCustomerId ?? existing?.customerId,
              propertyCode: _selectedPropertyCode!,
              propertyId: matchedPropertyId ?? existing?.propertyId,
              visitDate: _pickedDate!,
              visitTime: _hhMmTime!,
              rating: existing?.rating ?? 0,
              outcome: existing?.outcome,
              comments: existing?.comments ?? '',
              notes: _notesCtrl.text.trim(),
              createdAtUtc: existing?.createdAtUtc ?? DateTime.now().toUtc(),
            ),
          );
          if (!mounted) return;
          Navigator.of(context).pop(const ScheduleFormResult(tabIndex: 1));
          showAppSnackBar(
            context: context,
            message: existing != null
                ? l10n.scheduleVisitUpdatedToast
                : l10n.scheduleVisitScheduledToast,
          );
        case ScheduleFormKind.brokerage:
          final existing = _editingBrokerage;
          final priceRupees =
              double.parse(_salePriceCtrl.text.replaceAll(',', '').trim());
          final rateVal =
              double.parse(_rateCtrl.text.replaceAll(',', '').trim());
          final recRaw = _receivedCtrl.text.replaceAll(',', '').trim();
          final recRupees =
              recRaw.isEmpty ? 0.0 : double.tryParse(recRaw) ?? 0.0;
          await repo.saveBrokerage(
            BrokerageEntity(
              id: existing?.id ?? '',
              propertyCode: _selectedPropertyCode!,
              propertyId: matchedPropertyId ?? existing?.propertyId,
              payer: _payer,
              salePricePaise: (priceRupees * 100).round(),
              commissionType: _commissionType,
              percentageRate: _commissionType == BrokerageCommissionType.percentage
                  ? rateVal
                  : 0,
              fixedAmountPaise: _commissionType == BrokerageCommissionType.fixed
                  ? (rateVal * 100).round()
                  : 0,
              initialReceivedPaise: existing != null &&
                      existing.partPayments.isNotEmpty
                  ? existing.initialReceivedPaise
                  : (recRupees * 100).round(),
              partPayments: existing?.partPayments ??
                  const <BrokeragePartPayment>[],
              dealDate: _pickedDate ?? existing?.dealDate ?? today,
              notes: _notesCtrl.text.trim(),
              createdAtUtc: existing?.createdAtUtc ?? DateTime.now().toUtc(),
            ),
          );
          if (!mounted) return;
          Navigator.of(context).pop(const ScheduleFormResult(tabIndex: 2));
          showAppSnackBar(
            context: context,
            message: existing != null
                ? l10n.scheduleBrokerageUpdatedToast
                : l10n.scheduleBrokerageSavedToast,
          );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final today = ref.watch(scheduleTodayProvider);
    final todayLabel = ScheduleFormatters.formatDay(today);

    final properties =
        ref.watch(allPropertiesForScheduleProvider).asData?.value ??
            const <PropertyEntity>[];
    final customers =
        ref.watch(customersListProvider).asData?.value ??
            const <CustomerEntity>[];
    final reminders =
        ref.watch(remindersListProvider).asData?.value ??
            const <ReminderEntity>[];
    final visits =
        ref.watch(visitsListProvider).asData?.value ??
            const <SiteVisitEntity>[];
    final brokerages =
        ref.watch(brokeragesListProvider).asData?.value ??
            const <BrokerageEntity>[];
    _applyInitialLinksIfNeeded(properties, customers);
    _hydrateForEditIfNeeded(
      reminders: reminders,
      visits: visits,
      brokerages: brokerages,
    );

    final propertyCodes = properties
        .map((p) => p.code)
        .where((c) => c.trim().isNotEmpty)
        .toSet()
        .toList();
    if (_selectedPropertyCode != null &&
        _selectedPropertyCode!.isNotEmpty &&
        !propertyCodes.contains(_selectedPropertyCode)) {
      propertyCodes.insert(0, _selectedPropertyCode!);
    }

    final customerNames = customers
        .map((c) => c.name)
        .where((n) => n.trim().isNotEmpty)
        .toSet()
        .toList();
    if (_selectedCustomerName != null &&
        _selectedCustomerName!.isNotEmpty &&
        !customerNames.contains(_selectedCustomerName)) {
      customerNames.insert(0, _selectedCustomerName!);
    }

    final formTitle = switch (widget.kind) {
      ScheduleFormKind.reminder =>
        _isEditing ? l10n.scheduleEditReminder : l10n.scheduleAddReminder,
      ScheduleFormKind.visit =>
        _isEditing ? l10n.scheduleEditVisit : l10n.scheduleScheduleVisit,
      ScheduleFormKind.brokerage =>
        _isEditing ? l10n.scheduleEditBrokerage : l10n.scheduleAddBrokerage,
    };

    final saveLabel = switch (widget.kind) {
      ScheduleFormKind.reminder => l10n.scheduleSaveReminderBtn,
      ScheduleFormKind.visit => l10n.scheduleScheduleVisit,
      ScheduleFormKind.brokerage => l10n.scheduleSaveBrokerageBtn,
    };

    final autoStatus = _autoSaveTimeLabel != null
        ? l10n.autoSavedAt(_autoSaveTimeLabel!)
        : (_dirty ? l10n.saving : l10n.autoSaved);

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _handleClose();
        }
      },
      child: Scaffold(
        backgroundColor: colors.bg,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(
                title: formTitle,
                leadingIcon: AppIconType.close,
                leadingTooltip: l10n.actionCancel,
                onLeadingPressed: _handleClose,
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenMargin,
                    AppSpacing.unit,
                    AppSpacing.screenMargin,
                    AppSpacing.section,
                  ),
                  children: switch (widget.kind) {
                    ScheduleFormKind.reminder => _buildReminderSections(
                        context,
                        l10n,
                        todayLabel,
                        propertyCodes,
                      ),
                    ScheduleFormKind.visit => _buildVisitSections(
                        context,
                        l10n,
                        todayLabel,
                        propertyCodes,
                        customerNames,
                      ),
                    ScheduleFormKind.brokerage => _buildBrokerageSections(
                        context,
                        l10n,
                        propertyCodes,
                      ),
                  },
                ),
              ),
              AppSaveBar(
                statusText: autoStatus,
                saveLabel: saveLabel,
                isSaving: _isSaving,
                onSave: _isSaving ? null : () => _save(properties, customers),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildReminderSections(
    BuildContext context,
    AppLocalizations l10n,
    String todayLabel,
    List<String> propertyCodes,
  ) {
    return <Widget>[
      AppCollapsibleSection(
        title: l10n.scheduleSectionReminder,
        expanded: _primaryExpanded,
        errorCount: ['title', 'date']
            .where((k) => _errors[k] != null)
            .length,
        onToggle: () => setState(() => _primaryExpanded = !_primaryExpanded),
        child: Column(
          children: [
            AppTextField(
              label: l10n.scheduleFieldTitle,
              controller: _titleCtrl,
              requiredField: true,
              errorText: _errors['title'],
              onChanged: (_) => _markDirty('title'),
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppDropdownField<ReminderType>(
              label: l10n.scheduleFieldType,
              value: _reminderType,
              items: ReminderType.values
                  .map(
                    (t) => DropdownMenuItem<ReminderType>(
                      value: t,
                      child: Text(
                        ScheduleFormatters.reminderTypeLabel(l10n, t),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v == null) return;
                setState(() => _reminderType = v);
                _markDirty();
              },
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleFieldDate,
              controller: _dateCtrl,
              requiredField: true,
              readOnly: true,
              helperText: l10n.scheduleDateHelpMin(todayLabel),
              errorText: _errors['date'],
              suffixWidget: AppIcon(
                AppIconType.calendar,
                size: AppSpacing.iconSmall,
                color: context.colors.textSecondary,
              ),
              onTap: _pickDate,
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleFieldTime,
              controller: _timeCtrl,
              readOnly: true,
              hintText: l10n.scheduleAllDay,
              suffixWidget: AppIcon(
                AppIconType.clock,
                size: AppSpacing.iconSmall,
                color: context.colors.textSecondary,
              ),
              onTap: _pickTime,
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppDropdownField<String?>(
              label: l10n.scheduleFieldRelatedProperty,
              value: _selectedPropertyCode,
              items: <DropdownMenuItem<String?>>[
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text(l10n.scheduleNoneOption),
                ),
                ...propertyCodes.map(
                  (c) => DropdownMenuItem<String?>(
                    value: c,
                    child: Text(c),
                  ),
                ),
              ],
              onChanged: (v) {
                setState(() => _selectedPropertyCode = v);
                _markDirty();
              },
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppDropdownField<ReminderRepeat>(
              label: l10n.scheduleFieldRepeat,
              value: _repeat,
              items: ReminderRepeat.values
                  .map(
                    (r) => DropdownMenuItem<ReminderRepeat>(
                      value: r,
                      child: Text(ScheduleFormatters.repeatLabel(l10n, r)),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v == null) return;
                setState(() => _repeat = v);
                _markDirty();
              },
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.cardGap),
      AppCollapsibleSection(
        title: l10n.scheduleSectionNotes,
        expanded: _secondaryExpanded,
        onToggle: () =>
            setState(() => _secondaryExpanded = !_secondaryExpanded),
        child: AppTextField(
          label: l10n.scheduleSectionNotes,
          controller: _notesCtrl,
          maxLines: 2,
          onChanged: (_) => _markDirty(),
        ),
      ),
    ];
  }

  List<Widget> _buildVisitSections(
    BuildContext context,
    AppLocalizations l10n,
    String todayLabel,
    List<String> propertyCodes,
    List<String> customerNames,
  ) {
    return <Widget>[
      AppCollapsibleSection(
        title: l10n.scheduleSectionVisit,
        expanded: _primaryExpanded,
        errorCount: ['prop', 'cust', 'date', 'time']
            .where((k) => _errors[k] != null)
            .length,
        onToggle: () => setState(() => _primaryExpanded = !_primaryExpanded),
        child: Column(
          children: [
            AppDropdownField<String?>(
              label: l10n.scheduleFieldProperty,
              requiredField: true,
              value: _selectedPropertyCode,
              hintText: l10n.actionSelect,
              errorText: _errors['prop'],
              items: propertyCodes
                  .map(
                    (c) => DropdownMenuItem<String?>(
                      value: c,
                      child: Text(c),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                setState(() {
                  _selectedPropertyCode = v;
                  _errors.remove('prop');
                });
                _markDirty();
              },
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppDropdownField<String?>(
              label: l10n.scheduleFieldCustomer,
              requiredField: true,
              value: _selectedCustomerName,
              hintText: l10n.actionSelect,
              errorText: _errors['cust'],
              items: customerNames
                  .map(
                    (c) => DropdownMenuItem<String?>(
                      value: c,
                      child: Text(c),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                setState(() {
                  _selectedCustomerName = v;
                  _errors.remove('cust');
                });
                _markDirty();
              },
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleFieldDate,
              controller: _dateCtrl,
              requiredField: true,
              readOnly: true,
              helperText: l10n.scheduleDateHelpMin(todayLabel),
              errorText: _errors['date'],
              suffixWidget: AppIcon(
                AppIconType.calendar,
                size: AppSpacing.iconSmall,
                color: context.colors.textSecondary,
              ),
              onTap: _pickDate,
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleFieldTime,
              controller: _timeCtrl,
              requiredField: true,
              readOnly: true,
              errorText: _errors['time'],
              suffixWidget: AppIcon(
                AppIconType.clock,
                size: AppSpacing.iconSmall,
                color: context.colors.textSecondary,
              ),
              onTap: _pickTime,
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.cardGap),
      AppCollapsibleSection(
        title: l10n.scheduleSectionNotes,
        expanded: _secondaryExpanded,
        onToggle: () =>
            setState(() => _secondaryExpanded = !_secondaryExpanded),
        child: AppTextField(
          label: l10n.scheduleSectionNotes,
          controller: _notesCtrl,
          maxLines: 2,
          onChanged: (_) => _markDirty(),
        ),
      ),
    ];
  }

  List<Widget> _buildBrokerageSections(
    BuildContext context,
    AppLocalizations l10n,
    List<String> propertyCodes,
  ) {
    final computedPaise = _computedBrokeragePaise();
    final isPct = _commissionType == BrokerageCommissionType.percentage;
    final computedText = computedPaise > 0
        ? MoneyFormatter.formatPaise(computedPaise)
        : l10n.scheduleBrokerageAutoHint;

    return <Widget>[
      AppCollapsibleSection(
        title: l10n.scheduleSectionDeal,
        expanded: _primaryExpanded,
        errorCount: ['prop', 'price'].where((k) => _errors[k] != null).length,
        onToggle: () => setState(() => _primaryExpanded = !_primaryExpanded),
        child: Column(
          children: [
            AppDropdownField<String?>(
              label: l10n.scheduleFieldProperty,
              requiredField: true,
              value: _selectedPropertyCode,
              hintText: l10n.actionSelect,
              errorText: _errors['prop'],
              items: propertyCodes
                  .map(
                    (c) => DropdownMenuItem<String?>(
                      value: c,
                      child: Text(c),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                setState(() {
                  _selectedPropertyCode = v;
                  _errors.remove('prop');
                });
                _markDirty();
              },
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppDropdownField<BrokeragePayer>(
              label: l10n.scheduleFieldBrokerageFrom,
              value: _payer,
              items: BrokeragePayer.values
                  .map(
                    (p) => DropdownMenuItem<BrokeragePayer>(
                      value: p,
                      child: Text(ScheduleFormatters.payerLabel(l10n, p)),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v == null) return;
                setState(() => _payer = v);
                _markDirty();
              },
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleFieldSalePrice,
              controller: _salePriceCtrl,
              requiredField: true,
              prefixText: '₹',
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              errorText: _errors['price'],
              onChanged: (_) => _markDirty('price'),
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.cardGap),
      AppCollapsibleSection(
        title: l10n.scheduleSectionBrokerage,
        expanded: _secondaryExpanded,
        errorCount: ['rate', 'rec'].where((k) => _errors[k] != null).length,
        onToggle: () =>
            setState(() => _secondaryExpanded = !_secondaryExpanded),
        child: Column(
          children: [
            AppDropdownField<BrokerageCommissionType>(
              label: l10n.scheduleFieldCalculatedAs,
              value: _commissionType,
              items: BrokerageCommissionType.values
                  .map(
                    (t) => DropdownMenuItem<BrokerageCommissionType>(
                      value: t,
                      child: Text(
                        ScheduleFormatters.commissionTypeLabel(l10n, t),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v == null) return;
                setState(() => _commissionType = v);
                _markDirty();
              },
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleFieldRateOrAmount,
              controller: _rateCtrl,
              requiredField: true,
              suffixText: isPct ? '%' : '₹',
              helperText: isPct ? l10n.scheduleRateHelpPct : null,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              errorText: _errors['rate'],
              onChanged: (_) => _markDirty('rate'),
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleFieldBrokerageAmount,
              initialValue: computedText,
              enabled: false,
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleFieldReceivedSoFar,
              controller: _receivedCtrl,
              prefixText: '₹',
              enabled: !(_editingBrokerage?.partPayments.isNotEmpty ?? false),
              helperText: (_editingBrokerage?.partPayments.isNotEmpty ?? false)
                  ? l10n.scheduleBrokeragePaymentsEditHint(
                      MoneyFormatter.formatPaise(
                        _editingBrokerage!.totalReceivedPaise,
                      ),
                    )
                  : null,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              errorText: _errors['rec'],
              onChanged: (_) => _markDirty('rec'),
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleFieldDealDate,
              controller: _dateCtrl,
              readOnly: true,
              suffixWidget: AppIcon(
                AppIconType.calendar,
                size: AppSpacing.iconSmall,
                color: context.colors.textSecondary,
              ),
              onTap: _pickDate,
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            AppTextField(
              label: l10n.scheduleSectionNotes,
              controller: _notesCtrl,
              maxLines: 2,
              onChanged: (_) => _markDirty(),
            ),
          ],
        ),
      ),
    ];
  }
}
