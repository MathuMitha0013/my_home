// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'MY HOME';

  @override
  String get appTagline => 'Your Property. Your Records. Your Business.';

  @override
  String get navHome => 'Home';

  @override
  String get navProperties => 'Properties';

  @override
  String get navCustomers => 'Customers';

  @override
  String get navSearch => 'Search';

  @override
  String get navMore => 'More';

  @override
  String get navAddProperty => 'Add property';

  @override
  String get statusAvailable => 'Available';

  @override
  String get statusReserved => 'Reserved';

  @override
  String get statusSold => 'Sold';

  @override
  String get statusRented => 'Rented';

  @override
  String get statusOnHold => 'On hold';

  @override
  String get statusWithdrawn => 'Withdrawn';

  @override
  String get categoryAll => 'All';

  @override
  String get categoryLand => 'Land';

  @override
  String get categoryPlots => 'Plots';

  @override
  String get categoryHouses => 'Independent houses';

  @override
  String get categoryApartments => 'Apartments';

  @override
  String get categoryRentals => 'Rental houses';

  @override
  String get categoryCommercial => 'Commercial';

  @override
  String get categoryCustom => 'Custom category';

  @override
  String get actionAddProperty => 'Add property';

  @override
  String get actionShareReport => 'Share report';

  @override
  String get actionClearFilters => 'Clear filters';

  @override
  String get actionDeleteProperty => 'Delete property';

  @override
  String get actionSaveProperty => 'Save property';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionShow => 'Show';

  @override
  String get actionHide => 'Hide';

  @override
  String get actionUndo => 'Undo';

  @override
  String get actionDismiss => 'Dismiss';

  @override
  String get actionSeeAll => 'See all';

  @override
  String get actionUpdateStatus => 'Update status';

  @override
  String get actionSelect => 'Select';

  @override
  String get actionDone => 'Done';

  @override
  String get actionBack => 'Back';

  @override
  String get actionClose => 'Close';

  @override
  String get actionFavourite => 'Favourite';

  @override
  String get autoSaved => 'Auto-saved';

  @override
  String autoSavedAt(String time) {
    return 'Auto-saved $time';
  }

  @override
  String get saving => 'Saving';

  @override
  String get saved => 'Saved';

  @override
  String get ownerContactHidden => 'Owner contact hidden';

  @override
  String get privacyNoteCustomerPdf =>
      'Private. Not included in customer PDFs.';

  @override
  String get emptyPropertiesMessage =>
      'No properties yet. Add your first property to get started.';

  @override
  String get errorLoadPropertiesMessage =>
      'Could not load properties. Check storage access and try again.';

  @override
  String get comingInLaterStage => 'Coming in a later stage';

  @override
  String get stateContent => 'Content';

  @override
  String get stateLoading => 'Loading';

  @override
  String get stateEmpty => 'Empty';

  @override
  String get stateError => 'Error';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTamil => 'தமிழ்';

  @override
  String get galleryTitle => 'MY HOME design system';

  @override
  String get gallerySubtitle => 'Stage 1 · Tokens, type, icons and components';

  @override
  String get galleryColorTokens => 'Colour tokens';

  @override
  String get galleryTypeScale => 'Type scale';

  @override
  String get galleryIcons => 'Icons';

  @override
  String get galleryIconsCaption =>
      '24 px grid, 1.75 px stroke, rounded caps. Outline only; the active bottom-nav tab alone gets a tinted fill.';

  @override
  String get galleryButtons => 'Buttons';

  @override
  String get galleryButtonsVariants => 'Primary, secondary, text, destructive';

  @override
  String get galleryButtonsPressed => 'Pressed';

  @override
  String get galleryButtonsDisabledLoading => 'Disabled and loading';

  @override
  String get galleryButtonsWrapNote =>
      'Labels wrap to two lines instead of truncating, so Tamil text up to 30% longer still fits.';

  @override
  String get galleryRunLoadingDemo => 'Run loading demo';

  @override
  String get galleryInputs => 'Inputs';

  @override
  String get galleryInputsStates => 'Focused, error, disabled';

  @override
  String get galleryInputsPrivate => 'Private field';

  @override
  String get gallerySaveBarNote => 'Sticky save bar with auto-saved indicator.';

  @override
  String get galleryChips => 'Chips';

  @override
  String get galleryChipsStatus => 'Status (text only)';

  @override
  String get galleryChipsFilter => 'Filter chips (tap to toggle)';

  @override
  String get gallerySegmentedControl => 'Segmented control';

  @override
  String get galleryTabs => 'Tabs';

  @override
  String get galleryPropertyCardAndList => 'Property card and list item';

  @override
  String get galleryOverlays => 'Overlays';

  @override
  String get galleryOpenBottomSheet => 'Open bottom sheet';

  @override
  String get galleryOpenDeleteDialog => 'Open delete dialog';

  @override
  String get galleryShowSnackbar => 'Show snackbar';

  @override
  String get galleryBottomNav => 'Bottom navigation';

  @override
  String get galleryBottomNavNote =>
      'Five tabs plus a centre Add property button.';

  @override
  String get galleryListStates => 'List states';

  @override
  String get gallerySectionHeaderPrivacy => 'Section header and privacy label';

  @override
  String get galleryCollapsibleSection => 'Collapsible section';

  @override
  String get galleryChangeStatus => 'Change status';

  @override
  String get galleryRecentlyAdded => 'Recently added';

  @override
  String get galleryReminders => 'Reminders';

  @override
  String get gallerySampleTabOverview => 'Overview';

  @override
  String get gallerySampleTabMedia => 'Media';

  @override
  String get gallerySampleTabDocuments => 'Documents';

  @override
  String get gallerySampleTabVisits => 'Visits';

  @override
  String gallerySampleTabContent(String tab) {
    return '$tab content appears here.';
  }

  @override
  String get galleryUnitCents => 'Cents';

  @override
  String get galleryUnitAcres => 'Acres';

  @override
  String get galleryUnitSqft => 'Sq.ft';

  @override
  String get galleryUnitGrounds => 'Grounds';

  @override
  String get galleryFieldVillage => 'Village';

  @override
  String get galleryFieldVillageHelp => 'As written in the patta.';

  @override
  String get galleryFieldArea => 'Area';

  @override
  String get galleryFieldAreaHelp => '1 cent = 435.6 sq.ft';

  @override
  String get galleryFieldAskingPrice => 'Asking price';

  @override
  String get galleryFieldAskingPriceHint => 'e.g. 3800000';

  @override
  String get galleryFieldAskingPriceHelp => 'Total price in rupees.';

  @override
  String get galleryFieldAskingPriceError => 'Enter the asking price';

  @override
  String get galleryValidatePrice => 'Validate price';

  @override
  String get galleryFieldSurveyNumber => 'Survey number';

  @override
  String get galleryFieldPincode => 'Pincode';

  @override
  String get galleryFieldPincodeHelp => '6 digits';

  @override
  String get galleryFieldPincodeError => 'Pincode must have 6 digits';

  @override
  String get galleryFieldPropertyCode => 'Property code';

  @override
  String get galleryFieldPropertyCodeHelp => 'Generated by the app.';

  @override
  String get galleryFieldOwnerPhone => 'Owner phone';

  @override
  String get galleryDeleteTitle => 'Delete PL-0142?';

  @override
  String get galleryDeleteBody =>
      'Corner plot near bypass, Sulur will be removed with its photos and documents. This cannot be undone.';

  @override
  String get galleryPropertySaved => 'Property saved';

  @override
  String get galleryColorBg => 'Background';

  @override
  String get galleryColorSurface => 'Surface';

  @override
  String get galleryColorBorder => 'Border';

  @override
  String get galleryColorPrimary => 'Primary';

  @override
  String get galleryColorPrimaryPressed => 'Primary pressed';

  @override
  String get galleryColorPrimaryTint => 'Primary tint';

  @override
  String get galleryColorText => 'Text';

  @override
  String get galleryColorTextSecondary => 'Secondary text';

  @override
  String get galleryColorDisabled => 'Disabled';

  @override
  String get galleryColorSuccess => 'Success';

  @override
  String get galleryColorSuccessTint => 'Success tint';

  @override
  String get galleryColorWarning => 'Warning';

  @override
  String get galleryColorWarningTint => 'Warning tint';

  @override
  String get galleryColorError => 'Error';

  @override
  String get galleryColorErrorTint => 'Error tint';

  @override
  String get gallerySampleTitle => 'Title 24/32 · ₹38,00,000';

  @override
  String get gallerySampleTitleMeta => '24 / 32 · weight 600';

  @override
  String get gallerySampleHeading => 'Heading 20/28 · 4.5 cents';

  @override
  String get gallerySampleHeadingMeta => '20 / 28 · weight 600';

  @override
  String get gallerySampleBodyStrong => 'Body strong 16/24 · Sulur, Coimbatore';

  @override
  String get gallerySampleBodyStrongMeta => '16 / 24 · weight 500';

  @override
  String get gallerySampleBody => 'Body 14/20 · Corner plot near bypass road';

  @override
  String get gallerySampleBodyMeta => '14 / 20 · weight 400';

  @override
  String get gallerySampleCaption => 'Caption 12/16 · Updated 14 Mar 2026';

  @override
  String get galleryTypeNote1 =>
      'Tabular numbers on all prices, areas and counts. Weights 400, 500, 600 only.';

  @override
  String get galleryTypeNote2 =>
      'Radius: card 12, input and button 10, chip 8. Spacing: 8 grid, 16 margins, 12 card gap, 24 sections.';

  @override
  String get gallerySampleCardTitle => 'Corner plot near bypass';

  @override
  String get gallerySampleCardLocation => 'Sulur, Coimbatore';

  @override
  String get gallerySampleCardArea => '4.5 cents · 1,960 sq.ft';

  @override
  String get gallerySampleCardUnitPrice => '₹8,44,444 per cent';

  @override
  String get gallerySampleBuyerMeta => 'Buyer · Erode · Budget ₹40 L to ₹60 L';

  @override
  String get gallerySampleAptTitle => '3 BHK apartment';

  @override
  String get gallerySampleAptMeta => 'Perundurai, Erode · ₹1.25 Cr';

  @override
  String get gallerySampleHouseTitle => '2 BHK independent house';

  @override
  String get gallerySampleHouseMeta => 'Annur, Coimbatore · ₹62,50,000';

  @override
  String get gallerySampleFarmTitle => 'Farm land, 1.2 acres';

  @override
  String get gallerySampleFarmMeta => 'Perundurai, Erode · ₹1.25 Cr';

  @override
  String galleryErrorBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errors',
      one: '1 error',
    );
    return '$_temp0';
  }

  @override
  String get stage1HomeTitle => 'MY HOME · Stage 1';

  @override
  String get stage1HomeSubtitle =>
      'Design system and localization are ready. Screens arrive in Stage 2A.';

  @override
  String get stage1OpenGallery => 'Open design system gallery';

  @override
  String get welcomeSkip => 'Skip';

  @override
  String get welcomeNext => 'Next';

  @override
  String get welcomeGetStarted => 'Get started';

  @override
  String get welcomeNameLabel => 'Your name';

  @override
  String get welcomeNameHint => 'Enter your name (optional)';

  @override
  String get welcomeSlide1Title => 'Keep every property record in one place';

  @override
  String get welcomeSlide1Body =>
      'Land, plots, houses, apartments and rentals with photos, documents and owner details.';

  @override
  String get welcomeSlide2Title => 'Works offline. Data stays on this phone';

  @override
  String get welcomeSlide2Body =>
      'No account and no internet needed. Owner phone numbers stay private.';

  @override
  String get welcomeSlide3Title => 'Share clean reports with customers';

  @override
  String get welcomeSlide3Body =>
      'Choose what to include. Owner contact and internal remarks are never sent.';

  @override
  String get pinTitle => 'Enter PIN';

  @override
  String get pinSubtitle => 'Unlock MY HOME to see your records.';

  @override
  String pinIncorrect(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Incorrect PIN. $count attempts left',
      one: 'Incorrect PIN. 1 attempt left',
    );
    return '$_temp0';
  }

  @override
  String pinLockedOut(int seconds) {
    return 'Too many attempts. Try again in $seconds seconds';
  }

  @override
  String get pinFingerprintUnavailable =>
      'Fingerprint unlock is available after app lock setup';

  @override
  String get pinFingerprintTooltip => 'Use fingerprint';

  @override
  String get pinBackspaceTooltip => 'Delete';

  @override
  String homeGreeting(String name) {
    return 'Good morning, $name';
  }

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String homeGreetingAfternoonNamed(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String homeGreetingEveningNamed(String name) {
    return 'Good evening, $name';
  }

  @override
  String get homeSearchHint => 'Search code, village or owner';

  @override
  String get homeStatTotal => 'Total';

  @override
  String get homeStatAvailable => 'Available';

  @override
  String get homeStatSold => 'Sold';

  @override
  String get homeStatShortlisted => 'Shortlisted';

  @override
  String get homeStatCustomers => 'Customers';

  @override
  String get homeCategories => 'Categories';

  @override
  String get homeRecentlyAdded => 'Recently added';

  @override
  String get homeUpcomingReminders => 'Upcoming reminders';

  @override
  String get homeNoReminders =>
      'No reminders. Schedule a visit or add a reminder.';

  @override
  String get homeAddReminder => 'Add reminder';

  @override
  String get homeRemindersError => 'Could not load reminders.';

  @override
  String get chooseCategory => 'Choose category';

  @override
  String get chooseCategorySubtitle =>
      'Choose a category. The form changes to match it.';

  @override
  String get propertiesTitle => 'Properties';

  @override
  String propertiesHeaderSummary(int count, String date) {
    return '$count total · $date';
  }

  @override
  String propertiesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count properties',
      one: '1 property',
    );
    return '$_temp0';
  }

  @override
  String propertiesEmptyInCategory(String category) {
    return 'No properties in $category. Add a property to get started.';
  }

  @override
  String get switchToGrid => 'Switch to grid view';

  @override
  String get switchToList => 'Switch to list view';

  @override
  String get sortBy => 'Sort by';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortPriceLowHigh => 'Price: low to high';

  @override
  String get sortPriceHighLow => 'Price: high to low';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String selectedCompareMinHint(int count) {
    return '$count selected · Select at least 2 to compare';
  }

  @override
  String selectedCompareMaxHint(int count) {
    return '$count selected · Compare needs 2 to 5 properties';
  }

  @override
  String get actionCompare => 'Compare';

  @override
  String get actionShare => 'Share';

  @override
  String get actionArchive => 'Archive';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionDuplicate => 'Duplicate';

  @override
  String get actionCall => 'Call';

  @override
  String get actionWhatsApp => 'WhatsApp';

  @override
  String get moreOptions => 'More options';

  @override
  String archiveManyTitle(int count) {
    return 'Archive $count properties?';
  }

  @override
  String archiveManyBody(String codes) {
    return '$codes will move to the archive. You can restore them later.';
  }

  @override
  String get propertiesArchived => 'Properties archived';

  @override
  String archiveOneTitle(String code) {
    return 'Archive $code?';
  }

  @override
  String archiveOneBody(String name) {
    return '$name will move to the archive. You can restore it later.';
  }

  @override
  String propertyArchived(String code) {
    return '$code archived';
  }

  @override
  String deletePropertyTitle(String code) {
    return 'Delete $code?';
  }

  @override
  String deletePropertyBody(String name, String location) {
    return '$name, $location will be removed with its photos and documents. This cannot be undone.';
  }

  @override
  String propertyDeleted(String code) {
    return '$code deleted';
  }

  @override
  String propertyDuplicated(String code) {
    return 'Copy of $code created as draft';
  }

  @override
  String statusChangedTo(String status) {
    return 'Status changed to $status';
  }

  @override
  String get detailTabOverview => 'Overview';

  @override
  String get detailTabMedia => 'Media';

  @override
  String get detailTabDocuments => 'Documents';

  @override
  String get detailTabVisits => 'Visits';

  @override
  String get detailTabPriceHistory => 'Price history';

  @override
  String get detailTabNotes => 'Notes';

  @override
  String get detailTabBrokerage => 'Brokerage';

  @override
  String get detailAskingPrice => 'Asking price';

  @override
  String get detailNegotiationPrice => 'Negotiation price';

  @override
  String get detailInternalPdfNote => 'Internal. Not shown in customer PDFs.';

  @override
  String get detailCategory => 'Category';

  @override
  String get detailArea => 'Area';

  @override
  String get detailSurveyNumber => 'Survey number';

  @override
  String get detailAdded => 'Added';

  @override
  String get detailOwner => 'Owner';

  @override
  String get detailOpenGallery => 'Open gallery';

  @override
  String get detailScheduleVisit => 'Schedule visit';

  @override
  String get detailCommission => 'Commission';

  @override
  String get detailExpectedBrokerage => 'Expected brokerage';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailAddBrokerage => 'Add brokerage';

  @override
  String get docVerified => 'Verified';

  @override
  String get docPending => 'Pending';

  @override
  String get docMissing => 'Missing';

  @override
  String get docAvailable => 'Available';

  @override
  String get docNotAvailable => 'Not available';

  @override
  String get brokerageNotReceived => 'Not received';

  @override
  String callingOwnerNotice(String name) {
    return 'Calling $name. Owner number stays private';
  }

  @override
  String get openingWhatsAppNotice => 'Opening WhatsApp chat with the owner';

  @override
  String get categoryLandDesc => 'Agricultural and open land';

  @override
  String get categoryPlotsDesc => 'Layout and approved plots';

  @override
  String get categoryHousesDesc => 'Houses with land';

  @override
  String get categoryApartmentsDesc => 'Flats in a project';

  @override
  String get categoryRentalsDesc => 'Houses and flats for rent';

  @override
  String get categoryCommercialDesc => 'Shops, offices, warehouses';

  @override
  String get categoryCustomDesc => 'Start with basic fields and add your own';

  @override
  String formAddTitle(String category) {
    return 'Add $category';
  }

  @override
  String formEditTitle(String category) {
    return 'Edit $category';
  }

  @override
  String get formNewProperty => 'New property';

  @override
  String get formSaveChanges => 'Save changes';

  @override
  String get formChangesSaved => 'Changes saved';

  @override
  String formFixFieldsToSave(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fix $count fields to save',
      one: 'Fix 1 field to save',
    );
    return '$_temp0';
  }

  @override
  String get formDiscardTitle => 'Discard changes?';

  @override
  String formDiscardBody(String name) {
    return 'Your changes to $name will be lost.';
  }

  @override
  String get formDiscardDefaultName => 'this property';

  @override
  String get formKeepEditing => 'Keep editing';

  @override
  String get formDiscardChanges => 'Discard changes';

  @override
  String get formSectionBasic => 'Basic information';

  @override
  String get formSectionLocation => 'Location';

  @override
  String get formSectionMeasurements => 'Measurements';

  @override
  String get formSectionDetails => 'Details';

  @override
  String get formSectionPricing => 'Pricing';

  @override
  String get formSectionFacilities => 'Facilities';

  @override
  String get formSectionDocuments => 'Legal documents';

  @override
  String get formSectionFinancial => 'Financial';

  @override
  String get formSectionOwner => 'Owner';

  @override
  String get formSectionRemarks => 'Internal remarks';

  @override
  String get formSectionMedia => 'Media';

  @override
  String get formFieldPropertyName => 'Property name';

  @override
  String get formFieldPropertyNameHelp => 'Shown on cards and reports';

  @override
  String get formFieldProjectName => 'Project name';

  @override
  String get formFieldStatus => 'Status';

  @override
  String get formFieldVillage => 'Village or area';

  @override
  String get formFieldTaluk => 'Taluk';

  @override
  String get formFieldDistrict => 'District';

  @override
  String get formFieldPincode => 'Pincode';

  @override
  String get formFieldPincodeHelp => '6 digits';

  @override
  String get formFieldSurvey => 'Survey number';

  @override
  String get formFieldGps => 'GPS location';

  @override
  String get formFieldGpsPlaceholder => 'Not captured';

  @override
  String get formUseCurrentLocation => 'Use current location';

  @override
  String get formLocationCaptured => 'Location captured';

  @override
  String get formPrimaryUnit => 'Primary unit';

  @override
  String get formAreaHelp => 'Enter the area in the primary unit.';

  @override
  String get formConvertedUnits => 'Converted units';

  @override
  String get formConversionFormula =>
      '1 acre = 100 cents · 1 cent = 435.6 sq.ft · 1 ground = 2,400 sq.ft';

  @override
  String get formFieldFacing => 'Facing';

  @override
  String get formFieldDimensions => 'Dimensions';

  @override
  String get formFieldDimensionsHelp => 'For example 40 x 60 ft';

  @override
  String get formFieldBuiltUpArea => 'Built-up area';

  @override
  String get formFieldSuperBuiltUpArea => 'Super built-up area';

  @override
  String get formFieldCarpetArea => 'Carpet area';

  @override
  String get formFieldLandArea => 'Land area';

  @override
  String get formFieldFrontage => 'Frontage';

  @override
  String get formFieldBedrooms => 'Bedrooms';

  @override
  String get formFieldBathrooms => 'Bathrooms';

  @override
  String get formFieldFloors => 'Floors';

  @override
  String get formFieldFloor => 'Floor';

  @override
  String get formFieldTotalFloors => 'Total floors';

  @override
  String get formFieldBuildingAge => 'Age of building';

  @override
  String get formFieldParking => 'Parking';

  @override
  String get formFieldFurnishing => 'Furnishing';

  @override
  String get formFieldPreferredTenant => 'Preferred tenant';

  @override
  String get formFieldCommercialType => 'Type';

  @override
  String get formFieldMonthlyRent => 'Monthly rent';

  @override
  String get formFieldSecurityDeposit => 'Security deposit';

  @override
  String get formFieldMaintenance => 'Maintenance';

  @override
  String get formFieldMaintenanceHelp => 'Per month';

  @override
  String get formFieldExpectedRent => 'Expected rent';

  @override
  String get formFieldExpectedRentHelp => 'Optional, per month';

  @override
  String get formFieldPricePerCent => 'Price per cent';

  @override
  String get formFieldPricePerSqft => 'Price per sq.ft';

  @override
  String get formEnterPriceAndArea => 'Enter price and area';

  @override
  String get formCalculatedReadOnly => 'Calculated. Read only.';

  @override
  String get formFieldBrokeragePct => 'Brokerage';

  @override
  String get formFieldBrokeragePctHelp => 'Percentage of sale price';

  @override
  String get formFieldExpectedBrokerage => 'Expected brokerage';

  @override
  String get formEnterPriceAndBrokerage => 'Enter price and brokerage';

  @override
  String get formFieldAdvanceReceived => 'Advance received';

  @override
  String get formFieldOwnerName => 'Owner name';

  @override
  String get formFieldOwnerPhone => 'Owner phone';

  @override
  String get formFieldAlternatePhone => 'Alternate phone';

  @override
  String get formFieldRemarks => 'Remarks';

  @override
  String get formAddPhotos => 'Add photos';

  @override
  String get formAddDocuments => 'Add documents';

  @override
  String get formMediaNote => 'Photos and files are managed in the gallery.';

  @override
  String formErrRequiredEnter(String field) {
    return 'Enter the $field';
  }

  @override
  String formErrRequiredSelect(String field) {
    return 'Select the $field';
  }

  @override
  String get formErrPricePositive => 'Price must be more than zero';

  @override
  String get formErrPincodeDigits => 'Pincode must have 6 digits';

  @override
  String get formErrPhoneDigits => 'Phone number must have 10 digits';

  @override
  String get formErrNegAboveAsking =>
      'Negotiation price cannot exceed asking price';

  @override
  String get unitSqftShort => 'sq.ft';

  @override
  String get unitCentsShort => 'cents';

  @override
  String get unitFtShort => 'ft';

  @override
  String get unitYearsShort => 'years';

  @override
  String unitPerCent(String price) {
    return '$price per cent';
  }

  @override
  String unitPerSqft(String price) {
    return '$price per sq.ft';
  }

  @override
  String get unitRentPerMonth => 'Rent per month';

  @override
  String get facingEast => 'East';

  @override
  String get facingWest => 'West';

  @override
  String get facingNorth => 'North';

  @override
  String get facingSouth => 'South';

  @override
  String get optFiveOrMore => '5 or more';

  @override
  String get optParkingNone => 'None';

  @override
  String get optParkingBike => 'Bike';

  @override
  String get optParkingCar => 'Car';

  @override
  String get optParkingBoth => 'Bike and car';

  @override
  String get optFurnUnfurnished => 'Unfurnished';

  @override
  String get optFurnSemi => 'Semi-furnished';

  @override
  String get optFurnFull => 'Furnished';

  @override
  String get optTenantFamily => 'Family';

  @override
  String get optTenantBachelors => 'Bachelors';

  @override
  String get optTenantAny => 'Any';

  @override
  String get optCommShop => 'Shop';

  @override
  String get optCommOffice => 'Office';

  @override
  String get optCommWarehouse => 'Warehouse';

  @override
  String get optCommShowroom => 'Showroom';

  @override
  String get facRoadAccess => 'Road access';

  @override
  String get facElectricity => 'Electricity';

  @override
  String get facWater => 'Water';

  @override
  String get facBorewell => 'Borewell';

  @override
  String get facDrainage => 'Drainage';

  @override
  String get facFencing => 'Fencing';

  @override
  String get facCompoundWall => 'Compound wall';

  @override
  String get docPatta => 'Patta';

  @override
  String get docChitta => 'Chitta';

  @override
  String get docAdangal => 'Adangal';

  @override
  String get docEc => 'Encumbrance certificate (EC)';

  @override
  String get docFmb => 'FMB sketch';

  @override
  String get docParent => 'Parent document';

  @override
  String get docSaleDeed => 'Sale deed';

  @override
  String get docApprovals => 'Approvals';

  @override
  String placeholderScreenBody(String screen) {
    return '$screen screen is coming in a later stage.';
  }

  @override
  String get backToHome => 'Back to Home';

  @override
  String featureComingInStage(String feature) {
    return '$feature is coming in a later stage.';
  }

  @override
  String get distCoimbatore => 'Coimbatore';

  @override
  String get distErode => 'Erode';

  @override
  String get distSalem => 'Salem';

  @override
  String get distTiruppur => 'Tiruppur';

  @override
  String get distMadurai => 'Madurai';

  @override
  String get mediaTitle => 'Media';

  @override
  String mediaTabPhotos(int count) {
    return 'Photos $count';
  }

  @override
  String mediaTabVideos(int count) {
    return 'Videos $count';
  }

  @override
  String mediaTabDocuments(int count) {
    return 'Documents $count';
  }

  @override
  String get mediaAdd => 'Add media';

  @override
  String get mediaCoverChip => 'Cover';

  @override
  String get mediaMissingBadge => 'Missing';

  @override
  String get mediaFileMissingChip => 'File missing';

  @override
  String get mediaLoadError =>
      'Could not load media. Check storage access and try again.';

  @override
  String get mediaEmpty => 'No media yet. Add photos, videos or documents.';

  @override
  String get mediaPermissionMsg =>
      'Allow access to photos and files to view media for this property.';

  @override
  String get mediaOpenSettings => 'Open settings';

  @override
  String get mediaLowStorageTitle => 'Storage almost full';

  @override
  String mediaLowStorageBody(int mb) {
    return '$mb MB left. Videos may fail to save.';
  }

  @override
  String get mediaManageStorage => 'Manage storage';

  @override
  String mediaMissingBannerTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files are missing',
      one: '1 file is missing',
    );
    return '$_temp0';
  }

  @override
  String get mediaMissingBannerBody =>
      'They were moved or deleted outside MY HOME.';

  @override
  String get mediaReview => 'Review';

  @override
  String mediaUploadingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adding $count items',
      one: 'Adding 1 item',
    );
    return '$_temp0';
  }

  @override
  String mediaUploadingPct(int pct) {
    return '$pct% complete';
  }

  @override
  String mediaItemsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items added',
      one: '1 item added',
    );
    return '$_temp0';
  }

  @override
  String get mediaUploadCancelled => 'Upload cancelled';

  @override
  String mediaViewerCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get mediaPrevious => 'Previous';

  @override
  String get mediaNext => 'Next';

  @override
  String get mediaSetAsCover => 'Set as cover';

  @override
  String get mediaAlreadyCover => 'Already the cover photo';

  @override
  String get mediaCoverUpdated => 'Cover photo updated';

  @override
  String mediaDeletePhotoTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String mediaDeletePhotoBody(String code) {
    return 'This photo will be removed from $code and from this phone. This cannot be undone.';
  }

  @override
  String get mediaDeletePhotoConfirm => 'Delete photo';

  @override
  String mediaItemDeleted(String name) {
    return '$name deleted';
  }

  @override
  String mediaDeleteVideoTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String mediaDeleteVideoBody(String code) {
    return 'This video will be removed from $code and from this phone. This cannot be undone.';
  }

  @override
  String get mediaDeleteVideoConfirm => 'Delete video';

  @override
  String get mediaPlay => 'Play';

  @override
  String get mediaPause => 'Pause';

  @override
  String get mediaRewind10 => 'Back 10 seconds';

  @override
  String get mediaForward10 => 'Forward 10 seconds';

  @override
  String get mediaSeek => 'Seek';

  @override
  String get mediaSrcTakePhoto => 'Take photo';

  @override
  String get mediaSrcChooseGallery => 'Choose from gallery';

  @override
  String get mediaSrcRecordVideo => 'Record video';

  @override
  String get mediaSrcChooseVideo => 'Choose video';

  @override
  String get mediaSrcAttachPdf => 'Attach PDF';

  @override
  String get mediaPermSheetTitle => 'Camera and photo access is off';

  @override
  String mediaPermSheetBody(String action) {
    return 'Allow access in Android settings to $action.';
  }

  @override
  String get mediaNotNow => 'Not now';

  @override
  String get mediaLowSpaceVideoErr =>
      'Not enough space to save a video. Free up space first.';

  @override
  String mediaLargeVideoWarn(int mb) {
    return 'Video is larger than 200 MB ($mb MB) and may take extra storage.';
  }

  @override
  String get mediaFileNotFoundTitle => 'File not found';

  @override
  String mediaFileNotFoundBody(String name) {
    return '$name is no longer on this phone. It may have been moved or deleted.';
  }

  @override
  String get mediaLocateFile => 'Locate file';

  @override
  String get mediaRemoveFromRecord => 'Remove from record';

  @override
  String mediaRemovePhotoTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String mediaRemovePhotoBody(String code) {
    return 'The record for this file will be removed from $code. This cannot be undone.';
  }

  @override
  String get mediaRemoveConfirm => 'Remove file';

  @override
  String mediaItemRemoved(String name) {
    return '$name removed';
  }

  @override
  String mediaFileRelinked(String name) {
    return '$name linked';
  }

  @override
  String mediaPdfMissingNotice(String name) {
    return '$name was not found on this phone';
  }

  @override
  String mediaOpensPdfNotice(String name) {
    return 'Opens $name in your PDF app';
  }

  @override
  String mediaShareNotice(String name) {
    return 'Share sheet shows $name before sending';
  }

  @override
  String get mediaSavePropertyFirst =>
      'Save the property first to open the media gallery.';

  @override
  String get mediaPdfBadge => 'PDF';

  @override
  String get mediaPickerFailed =>
      'Could not import selected media. Please try again.';

  @override
  String get contactsTitle => 'Contacts';

  @override
  String get contactsOwnersTab => 'Owners';

  @override
  String get contactsAddCustomer => 'Add customer';

  @override
  String get contactsAddOwner => 'Add owner';

  @override
  String get contactsEditCustomer => 'Edit customer';

  @override
  String get contactsEditOwner => 'Edit owner';

  @override
  String get contactsSaveCustomer => 'Save customer';

  @override
  String get contactsSaveOwner => 'Save owner';

  @override
  String get contactsCustomerSingular => 'Customer';

  @override
  String get contactsOwnerSingular => 'Owner';

  @override
  String get contactsDefaultCustomer => 'this customer';

  @override
  String get contactsDefaultOwner => 'this owner';

  @override
  String get contactsSaved => 'Saved';

  @override
  String get contactsLoadCustomersError =>
      'Could not load customers. Check storage access and try again.';

  @override
  String get contactsLoadOwnersError =>
      'Could not load owners. Check storage access and try again.';

  @override
  String get contactsEmptyCustomers =>
      'No customers yet. Add your first customer to get started.';

  @override
  String get contactsEmptyOwners =>
      'No owners yet. Add your first owner to get started.';

  @override
  String contactsMatchesCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '1 match',
    );
    return '$_temp0';
  }

  @override
  String contactsOwnerPropsChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count properties',
      one: '1 property',
    );
    return '$_temp0';
  }

  @override
  String contactsOwnerPropertiesHeader(int count) {
    return 'Properties ($count)';
  }

  @override
  String get customerLookingTo => 'Looking to';

  @override
  String get customerBuy => 'Buy';

  @override
  String get customerRent => 'Rent';

  @override
  String get customerBuyLong => 'Buy a property';

  @override
  String get customerRentLong => 'Rent a property';

  @override
  String get customerLastContact => 'Last contact';

  @override
  String get customerPlace => 'Place';

  @override
  String get customerPhone => 'Phone';

  @override
  String get customerAlternate => 'Alternate';

  @override
  String get customerNotes => 'Notes';

  @override
  String get customerTabOverview => 'Overview';

  @override
  String get customerTabRequirements => 'Requirements';

  @override
  String get customerTabMatches => 'Matches';

  @override
  String get customerBudget => 'Budget';

  @override
  String get customerRentBudget => 'Rent budget';

  @override
  String get customerPreferredVillages => 'Preferred villages';

  @override
  String get customerSize => 'Size';

  @override
  String customerBudgetRange(String min, String max) {
    return '$min to $max';
  }

  @override
  String customerSizeSqftRange(String min, String max) {
    return '$min to $max sq.ft';
  }

  @override
  String customerSizeAcresRange(String min, String max) {
    return '$min to $max acres';
  }

  @override
  String customerMatchesBestFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches, best first',
      one: '1 match, best first',
    );
    return '$_temp0';
  }

  @override
  String get customerNoMatches =>
      'No matches yet. Add properties that fit this requirement.';

  @override
  String get customerFullMatch => 'Full match';

  @override
  String get customerPartialMatch => 'Partial match';

  @override
  String get matchReasonCategory => 'Category match';

  @override
  String get matchReasonBudgetExact => 'Budget fits';

  @override
  String get matchReasonBudgetNear => 'Slightly outside budget';

  @override
  String get matchReasonVillage => 'Preferred village';

  @override
  String get matchReasonDistrict => 'Same district';

  @override
  String get matchReasonSizeExact => 'Size fits';

  @override
  String get matchReasonSizeDiff => 'Size differs';

  @override
  String get weightsButton => 'Weights';

  @override
  String get weightsSheetTitle => 'Matching weights';

  @override
  String get weightsSheetSubtitle => 'Weights are normalised to 100%.';

  @override
  String get weightsLabelCategory => 'Category';

  @override
  String get weightsLabelBudget => 'Budget';

  @override
  String get weightsLabelLocation => 'Location';

  @override
  String get weightsLabelSize => 'Size';

  @override
  String get weightsSave => 'Save weights';

  @override
  String get weightsReset => 'Reset to default';

  @override
  String get weightsSaved => 'Matching weights saved';

  @override
  String get weightsErrorZero => 'Set at least one weight above zero';

  @override
  String callingCustomerNotice(String name) {
    return 'Calling $name';
  }

  @override
  String openingWhatsAppChatNotice(String name) {
    return 'Opening WhatsApp chat with $name';
  }

  @override
  String get contactSecContact => 'Contact';

  @override
  String get contactSecRequirement => 'Requirement';

  @override
  String get contactSecAddress => 'Address';

  @override
  String get contactFieldFullName => 'Full name';

  @override
  String get contactFieldMinBudget => 'Minimum budget';

  @override
  String get contactFieldMaxBudget => 'Maximum budget';

  @override
  String get contactFieldVillagesHelp => 'Separate with commas';

  @override
  String get contactFieldPhoneHelp => '10 digits';

  @override
  String get contactErrMaxBudget =>
      'Maximum budget must be at least the minimum';

  @override
  String contactRentPerMonth(String price) {
    return '$price per month';
  }

  @override
  String get sortAreaLargeSmall => 'Area: large to small';

  @override
  String get searchHint => 'Code, village, district or category';

  @override
  String get searchSemanticLabel => 'Search properties';

  @override
  String get searchClear => 'Clear search';

  @override
  String get searchFilters => 'Filters';

  @override
  String get searchRecentTitle => 'Recent searches';

  @override
  String get searchClearAll => 'Clear all';

  @override
  String get searchNoRecent =>
      'No recent searches. Search by code, village or district.';

  @override
  String get searchSavedRecent => 'Search saved to recent';

  @override
  String searchRemoveRecent(String query) {
    return 'Remove $query';
  }

  @override
  String searchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get searchSearching => 'Searching';

  @override
  String get searchError =>
      'Could not search properties. Check storage access and try again.';

  @override
  String searchNoMatchesQuery(String query) {
    return 'No properties match \"$query\". Try fewer filters.';
  }

  @override
  String get searchNoMatchesFilters =>
      'No properties match these filters. Try fewer filters.';

  @override
  String get searchClearFiltersBtn => 'Clear search and filters';

  @override
  String searchSelectCompareAria(String code) {
    return 'Select $code to compare';
  }

  @override
  String get searchCompareHintMax => 'Maximum of 5 reached';

  @override
  String get searchCompareHintUpTo5 => 'Up to 5 can be compared';

  @override
  String get searchCompareLimitMsg =>
      'You can compare up to 5 properties. Remove one to add another.';

  @override
  String get searchCompareMinMsg =>
      'At least 2 properties are needed to compare';

  @override
  String get filterReset => 'Reset';

  @override
  String get filterDistrict => 'District';

  @override
  String get filterPriceRange => 'Price range';

  @override
  String get filterMinHint => 'Min';

  @override
  String get filterMaxHint => 'Max';

  @override
  String get filterMinPriceLabel => 'Minimum price';

  @override
  String get filterMaxPriceLabel => 'Maximum price';

  @override
  String get filterAny => 'Any';

  @override
  String get filterPriceHelperEmpty => 'Leave empty for any price.';

  @override
  String filterShowResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count results',
      one: 'Show 1 result',
    );
    return '$_temp0';
  }

  @override
  String compareTitleCount(int count) {
    return 'Compare ($count)';
  }

  @override
  String get compareBestSubtitle =>
      'Highlighted cell is the best value in that row.';

  @override
  String get compareBestTag => 'Best';

  @override
  String get compareRowPhoto => 'Photo';

  @override
  String get compareRowAskingPrice => 'Asking price';

  @override
  String get compareRowPricePerSqft => 'Price per sq.ft';

  @override
  String get compareRowArea => 'Area';

  @override
  String get compareRowCategory => 'Category';

  @override
  String get compareRowLocation => 'Location';

  @override
  String get compareRowStatus => 'Status';

  @override
  String get compareRowVerifiedDocs => 'Verified documents';

  @override
  String compareDocsOfEight(int count) {
    return '$count of 8';
  }

  @override
  String get compareRowFacing => 'Facing';

  @override
  String get compareAddAnother => 'Add another';

  @override
  String get compareExportPdf => 'Export PDF';

  @override
  String get comparePdfComingNotice =>
      'PDF wizard opens with Comparison selected (Batch 7)';

  @override
  String pdfStepSubtitle(int step, String label) {
    return 'Step $step of 4 · $label';
  }

  @override
  String get pdfStepType => 'Report type';

  @override
  String get pdfStepFields => 'Fields';

  @override
  String get pdfStepPhotos => 'Photos';

  @override
  String get pdfStepPreview => 'Preview';

  @override
  String pdfFromProperty(String code, String name) {
    return 'From $code · $name';
  }

  @override
  String pdfFromCompare(int count) {
    return 'Compare screen · $count properties';
  }

  @override
  String get pdfTypeSingleTitle => 'Single property';

  @override
  String get pdfTypeSingleDesc =>
      'Details and photos for one property, for a customer.';

  @override
  String get pdfTypeCompareTitle => 'Comparison';

  @override
  String get pdfTypeCompareDesc =>
      'Side-by-side table of 2 to 5 properties, for a customer.';

  @override
  String get pdfTypeBrochureTitle => 'Brochure';

  @override
  String get pdfTypeBrochureDesc =>
      'One-page marketing sheet with a hero photo, for a customer.';

  @override
  String get pdfTypeInternalTitle => 'Internal';

  @override
  String get pdfTypeInternalDesc =>
      'Full record with owner and remarks. Marked CONFIDENTIAL.';

  @override
  String get pdfConfidentialChip => 'CONFIDENTIAL';

  @override
  String get pdfInternalTypeWarning =>
      'Internal reports include owner contact and private remarks. Do not share them with customers.';

  @override
  String get pdfContinue => 'Continue';

  @override
  String get pdfIncludeInPdf => 'Include in the PDF';

  @override
  String get pdfRowsToShow => 'Rows to show';

  @override
  String get pdfPrivateFieldsHeading => 'Private fields';

  @override
  String get pdfPrivateTag => 'Private';

  @override
  String get pdfResetSafeDefaults => 'Reset to safe defaults';

  @override
  String get pdfFieldNameAndCode => 'Name and code';

  @override
  String get pdfFieldLocation => 'Location';

  @override
  String get pdfFieldArea => 'Area';

  @override
  String get pdfFieldAskingPrice => 'Asking price';

  @override
  String get pdfFieldPricePerUnit => 'Price per unit';

  @override
  String get pdfFieldFacilities => 'Facilities';

  @override
  String get pdfFieldDocuments => 'Legal document status';

  @override
  String get pdfFieldDescription => 'Description';

  @override
  String get pdfFieldOwnerContact => 'Owner name and phone';

  @override
  String get pdfFieldRemarks => 'Internal remarks';

  @override
  String get pdfFieldNegotiation => 'Negotiation price';

  @override
  String get pdfFieldBrokerage => 'Brokerage details';

  @override
  String get pdfInternalConfidentialNote =>
      'This report is marked CONFIDENTIAL on every page.';

  @override
  String get pdfCustomerPrivacyNote =>
      'Owner contact, internal remarks, negotiation price and brokerage are never included in customer PDFs. Choose the Internal report type if you need them.';

  @override
  String get pdfChoosePhotos => 'Choose photos';

  @override
  String pdfPhotosLimitNote(int limit, int selected) {
    return 'Up to $limit. The first photo is the cover. $selected selected.';
  }

  @override
  String get pdfComparePhotosNote =>
      'Comparison reports use the cover photo of each property. No photo selection is needed.';

  @override
  String get pdfKeepOnePhoto =>
      'Keep at least 1 photo, or go back and choose another type';

  @override
  String pdfMaxPhotosNotice(int limit) {
    return 'You can include up to $limit photos in this report';
  }

  @override
  String pdfPageOf(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get pdfPrevPage => 'Previous page';

  @override
  String get pdfNextPage => 'Next page';

  @override
  String get pdfGenerating => 'Generating preview';

  @override
  String get pdfGenerateError =>
      'Could not generate the PDF. Check free storage and try again.';

  @override
  String pdfPagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get pdfBtnSave => 'Save';

  @override
  String get pdfBtnPrint => 'Print';

  @override
  String pdfSavedTo(String filename) {
    return 'Saved to Documents/MY HOME/$filename';
  }

  @override
  String get pdfPrintNotice =>
      'Android print dialog opened. Nothing prints until you confirm.';

  @override
  String get pdfPrintFailed => 'Could not open print dialog on this device.';

  @override
  String get pdfConfidentialBanner => 'CONFIDENTIAL · INTERNAL USE ONLY';

  @override
  String get pdfHeaderInternal => 'Internal property record';

  @override
  String get pdfHeaderSingle => 'Property report';

  @override
  String get pdfHeaderBrochure => 'Property brochure';

  @override
  String get pdfHeaderCompare => 'Property comparison';

  @override
  String pdfComparisonOfCount(int count) {
    return 'Comparison of $count properties';
  }

  @override
  String get pdfInternalBoxTitle => 'Internal. Not for customers';

  @override
  String get pdfEnquiriesTitle => 'Enquiries';

  @override
  String pdfGeneratedOn(String date) {
    return 'Generated $date';
  }

  @override
  String get pdfShareThisIncludes => 'This PDF includes';

  @override
  String get pdfShareNotIncluded => 'Not included';

  @override
  String pdfSharePrivateExcluded(String fields) {
    return '$fields. These stay private in customer PDFs.';
  }

  @override
  String get pdfShareInternalWarn =>
      'Marked CONFIDENTIAL. It includes owner contact and internal remarks.';

  @override
  String get pdfShareInternalAck =>
      'I understand this report is for internal use only';

  @override
  String get pdfShareDisclaimer =>
      'MY HOME opens the Android share sheet. It cannot send the file itself or confirm that it was sent.';

  @override
  String get pdfShareChooseApp => 'Choose app';

  @override
  String get pdfShareOpened =>
      'Android share sheet opened. MY HOME cannot confirm whether the file was sent.';

  @override
  String get pdfCompareUnavailable =>
      'Select 2 to 5 properties from Search or Properties to build a comparison PDF.';

  @override
  String get scheduleTitle => 'Schedule';

  @override
  String scheduleTodayDate(String date) {
    return 'Today, $date';
  }

  @override
  String get scheduleTabReminders => 'Reminders';

  @override
  String get scheduleTabVisits => 'Visits';

  @override
  String get scheduleTabBrokerage => 'Brokerage';

  @override
  String get scheduleAddReminder => 'Add reminder';

  @override
  String get scheduleScheduleVisit => 'Schedule visit';

  @override
  String get scheduleAddBrokerage => 'Add brokerage';

  @override
  String get scheduleAllUpcoming => 'All upcoming';

  @override
  String get scheduleFilterDay => 'Day';

  @override
  String get scheduleFilterAll => 'All';

  @override
  String get scheduleAllDay => 'All day';

  @override
  String get scheduleOverdue => 'Overdue';

  @override
  String get scheduleGroupCalls => 'Calls';

  @override
  String get scheduleGroupVisits => 'Site visits';

  @override
  String get scheduleGroupDocuments => 'Documents';

  @override
  String get scheduleGroupPayments => 'Payments';

  @override
  String get scheduleDone => 'Done';

  @override
  String get scheduleSnooze => 'Snooze';

  @override
  String get scheduleDelete => 'Delete';

  @override
  String get scheduleMarkDoneLabel => 'Mark done';

  @override
  String get scheduleMarkNotDoneLabel => 'Mark not done';

  @override
  String scheduleMarkedDoneToast(String title) {
    return 'Marked done: $title';
  }

  @override
  String get scheduleSnoozeInOneHour => 'In 1 hour';

  @override
  String get scheduleSnoozeTomorrowMorning => 'Tomorrow, 9:00 AM';

  @override
  String get scheduleSnoozeNextWeek => 'Next week';

  @override
  String scheduleSnoozedToast(String when) {
    return 'Snoozed to $when';
  }

  @override
  String scheduleDeleteReminderTitle(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get scheduleDeleteReminderBody =>
      'This reminder will be removed. This cannot be undone.';

  @override
  String get scheduleDeleteReminderConfirm => 'Delete reminder';

  @override
  String get scheduleReminderDeletedToast => 'Reminder deleted';

  @override
  String scheduleEmptyDay(String date) {
    return 'Nothing scheduled for $date. Add a reminder for this day.';
  }

  @override
  String get scheduleEmptyReminders =>
      'No reminders yet. Add a reminder to follow up on time.';

  @override
  String get scheduleEmptyVisits =>
      'No visits yet. Schedule your first site visit.';

  @override
  String get scheduleEmptyBrokerage =>
      'No brokerage records yet. Add your first deal.';

  @override
  String scheduleLoadError(String section) {
    return 'Could not load $section. Check storage access and try again.';
  }

  @override
  String scheduleUpcomingSection(int count) {
    return 'Upcoming · $count';
  }

  @override
  String schedulePastSection(int count) {
    return 'Past · $count';
  }

  @override
  String get scheduleNoUpcomingVisits => 'No upcoming visits.';

  @override
  String get scheduleVisitUpcomingChip => 'Upcoming';

  @override
  String get scheduleVisitNoFeedbackChip => 'No feedback';

  @override
  String get scheduleVisitAddFeedback => 'Add feedback';

  @override
  String get scheduleVisitMarkAndFeedback => 'Mark visited and add feedback';

  @override
  String get scheduleFeedbackSheetTitle => 'Visit feedback';

  @override
  String get scheduleFeedbackPrompt => 'How did the visit go';

  @override
  String get scheduleFeedbackRatingLabel => 'Rating from 1 to 5';

  @override
  String scheduleFeedbackStarCount(int rating) {
    return '$rating of 5';
  }

  @override
  String get scheduleFeedbackRatingError => 'Select a rating from 1 to 5';

  @override
  String get scheduleFeedbackOutcome => 'Outcome';

  @override
  String get scheduleOutcomeInterested => 'Interested';

  @override
  String get scheduleOutcomeNeedsTime => 'Needs time';

  @override
  String get scheduleOutcomeLowerPrice => 'Wants lower price';

  @override
  String get scheduleOutcomeNotInterested => 'Not interested';

  @override
  String get scheduleFeedbackComments => 'Comments';

  @override
  String get scheduleFeedbackCommentsHelp =>
      'Internal. Not included in customer PDFs.';

  @override
  String get scheduleFeedbackSave => 'Save feedback';

  @override
  String scheduleFeedbackSavedToast(String customer) {
    return 'Feedback saved for $customer';
  }

  @override
  String get brokerageStatExpected => 'Expected';

  @override
  String get brokerageStatReceived => 'Received';

  @override
  String get brokerageStatPending => 'Pending';

  @override
  String get brokerageCollectedSoFar => 'Collected so far';

  @override
  String get brokerageDealsHeading => 'Deals';

  @override
  String get brokerageAllTime => 'All months';

  @override
  String get brokerageBuyer => 'Buyer';

  @override
  String get brokerageSeller => 'Seller';

  @override
  String get brokerageStatusReceived => 'Received';

  @override
  String get brokerageStatusPartial => 'Partial';

  @override
  String get brokerageStatusPending => 'Pending';

  @override
  String brokerageSalePriceSummary(String price, String rate) {
    return 'Sale price $price · $rate';
  }

  @override
  String get brokerageRecordPayment => 'Record payment';

  @override
  String get brokerageRecordPaymentTitle => 'Record brokerage payment';

  @override
  String get brokerageAmountRupees => 'Payment amount';

  @override
  String brokeragePaymentExceedsPending(String pending) {
    return 'Amount cannot exceed pending brokerage ($pending)';
  }

  @override
  String get brokeragePaymentRecordedToast => 'Payment recorded';

  @override
  String get scheduleSectionReminder => 'Reminder';

  @override
  String get scheduleSectionVisit => 'Visit';

  @override
  String get scheduleSectionDeal => 'Deal';

  @override
  String get scheduleSectionBrokerage => 'Brokerage';

  @override
  String get scheduleSectionNotes => 'Notes';

  @override
  String get scheduleFieldTitle => 'Title';

  @override
  String get scheduleFieldType => 'Type';

  @override
  String get scheduleFieldDate => 'Date';

  @override
  String get scheduleFieldTime => 'Time';

  @override
  String get scheduleFieldRelatedProperty => 'Related property';

  @override
  String get scheduleFieldRepeat => 'Repeat';

  @override
  String get scheduleFieldProperty => 'Property';

  @override
  String get scheduleFieldCustomer => 'Customer';

  @override
  String get scheduleFieldBrokerageFrom => 'Brokerage from';

  @override
  String get scheduleFieldSalePrice => 'Sale price';

  @override
  String get scheduleFieldCalculatedAs => 'Calculated as';

  @override
  String get scheduleFieldRateOrAmount => 'Rate or amount';

  @override
  String get scheduleFieldBrokerageAmount => 'Brokerage amount';

  @override
  String get scheduleFieldReceivedSoFar => 'Received so far';

  @override
  String get scheduleTypeCall => 'Call';

  @override
  String get scheduleTypeVisit => 'Visit';

  @override
  String get scheduleTypeDocument => 'Document';

  @override
  String get scheduleTypePayment => 'Payment';

  @override
  String get scheduleRepeatNone => 'Does not repeat';

  @override
  String get scheduleRepeatDaily => 'Daily';

  @override
  String get scheduleRepeatWeekly => 'Weekly';

  @override
  String get scheduleCalcPercentage => 'Percentage';

  @override
  String get scheduleCalcFixed => 'Fixed amount';

  @override
  String get scheduleNoneOption => 'None';

  @override
  String scheduleDateHelpMin(String date) {
    return 'Not earlier than $date';
  }

  @override
  String scheduleDateBeforeTodayError(String date) {
    return 'Date cannot be before $date';
  }

  @override
  String get scheduleRateHelpPct => 'Percentage of sale price';

  @override
  String get scheduleBrokerageAutoHint => 'Enter sale price and rate';

  @override
  String get scheduleSaveReminderBtn => 'Save reminder';

  @override
  String get scheduleSaveBrokerageBtn => 'Save brokerage';

  @override
  String get scheduleReminderAddedToast => 'Reminder added';

  @override
  String get scheduleVisitScheduledToast => 'Visit scheduled';

  @override
  String get scheduleBrokerageSavedToast => 'Brokerage saved';

  @override
  String get scheduleValidationEnterTitle => 'Enter the title';

  @override
  String get scheduleValidationSelectProperty => 'Select the property';

  @override
  String get scheduleValidationSelectCustomer => 'Select the customer';

  @override
  String get scheduleValidationEnterDate => 'Enter the date';

  @override
  String get scheduleValidationEnterTime => 'Enter the time';

  @override
  String get scheduleValidationEnterAboveZero => 'Enter a number above zero';

  @override
  String get scheduleValidationReceivedExceeds =>
      'Received amount cannot be more than the brokerage';

  @override
  String scheduleDiscardBody(String item) {
    return 'Your changes to this $item will be lost.';
  }

  @override
  String get scheduleNotificationInexactNotice =>
      'Reminder saved. Exact alarms are disabled on this device, so notifications may arrive slightly later.';

  @override
  String get scheduleNotificationDeniedNotice =>
      'Reminder saved. Notification permission is off, so alerts will not ring until enabled in Settings.';

  @override
  String get scheduleEditReminder => 'Edit reminder';

  @override
  String get scheduleEditVisit => 'Edit visit';

  @override
  String get scheduleEditBrokerage => 'Edit brokerage';

  @override
  String get scheduleReminderUpdatedToast => 'Reminder updated';

  @override
  String get scheduleVisitUpdatedToast => 'Visit updated';

  @override
  String get scheduleBrokerageUpdatedToast => 'Brokerage updated';

  @override
  String scheduleDeleteVisitTitle(String name) {
    return 'Delete visit for $name?';
  }

  @override
  String get scheduleDeleteVisitBody =>
      'This visit record and feedback will be removed. This cannot be undone.';

  @override
  String get scheduleDeleteVisitConfirm => 'Delete visit';

  @override
  String get scheduleVisitDeletedToast => 'Visit deleted';

  @override
  String scheduleDeleteBrokerageTitle(String code) {
    return 'Delete brokerage for $code?';
  }

  @override
  String get scheduleDeleteBrokerageBody =>
      'This brokerage deal and its payment history will be removed. This cannot be undone.';

  @override
  String get scheduleDeleteBrokerageConfirm => 'Delete brokerage';

  @override
  String get scheduleBrokerageDeletedToast => 'Brokerage deleted';

  @override
  String get scheduleFieldDealDate => 'Deal date';

  @override
  String scheduleBrokeragePaymentsEditHint(String amount) {
    return 'Total from installments: $amount. Use Record payment to add more.';
  }

  @override
  String brokerageYearChipLabel(int year) {
    return '$year all';
  }

  @override
  String homeOverdueCountBadge(int count) {
    return '$count overdue';
  }

  @override
  String get scheduleNotificationChannelName => 'Reminders';

  @override
  String get scheduleNotificationChannelDesc =>
      'Follow-up calls, site visits, documents and brokerage reminders';

  @override
  String get moreScheduleTitle => 'Schedule';

  @override
  String get moreScheduleSubtitle =>
      'Reminders, site visits and brokerage tracking';

  @override
  String get moreSettingsPlaceholder => 'Settings & Backup';

  @override
  String get moreSettingsSubtitle =>
      'Preferences, backup and security (coming in Batch 9)';

  @override
  String get moreSectionWork => 'Work';

  @override
  String get moreSectionData => 'Data';

  @override
  String get moreSectionApp => 'App';

  @override
  String get moreAgentSubtitle =>
      'MY HOME 2.0.0 · Offline · Data stays on this phone';

  @override
  String get moreDefaultAgentName => 'MY HOME Agent';

  @override
  String get moreEditNameTitle => 'Your name';

  @override
  String get moreRemindersAndVisits => 'Reminders and visits';

  @override
  String get moreBrokerage => 'Brokerage';

  @override
  String get moreBackupAndRestore => 'Backup and restore';

  @override
  String moreLastBackupLabel(String date) {
    return 'Last $date';
  }

  @override
  String get moreBackupNever => 'Not yet';

  @override
  String get moreStorageUsage => 'Storage usage';

  @override
  String get moreSettings => 'Settings';

  @override
  String get moreAppLock => 'App lock';

  @override
  String get moreAbout => 'About';

  @override
  String get moreStatusOn => 'On';

  @override
  String get moreStatusOff => 'Off';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsSectionDefaults => 'Defaults';

  @override
  String get settingsSectionCustomise => 'Customise';

  @override
  String get settingsSectionAlertsSecurity => 'Alerts and security';

  @override
  String get settingsSectionAbout => 'About';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLangEnglish => 'English';

  @override
  String get settingsLangTamil => 'தமிழ்';

  @override
  String get settingsCurrency => 'Currency';

  @override
  String get settingsCurrencyIndian => 'Indian grouping (₹12,50,000)';

  @override
  String get settingsCurrencyIndianShort => 'Indian grouping';

  @override
  String get settingsCurrencyPlain => 'Plain digits (₹1250000)';

  @override
  String get settingsCurrencyPlainShort => 'Plain digits';

  @override
  String get settingsDefaultAreaUnit => 'Default area unit';

  @override
  String get settingsMatchingWeights => 'Matching weights';

  @override
  String get settingsCustomCategories => 'Custom categories and fields';

  @override
  String settingsCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '1 category',
    );
    return '$_temp0';
  }

  @override
  String get settingsPdfBranding => 'PDF branding';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsAboutVersion => 'Version 1.0.0';

  @override
  String get notifPermissionNote =>
      'Notification permission is allowed in Android settings.';

  @override
  String get notifSectionTitle => 'Remind me about';

  @override
  String get notifReminders => 'Reminders';

  @override
  String get notifRemindersDesc => 'At the scheduled time';

  @override
  String get notifSiteVisits => 'Site visits';

  @override
  String get notifSiteVisitsDesc => '1 hour before';

  @override
  String get notifOverdueSummary => 'Overdue summary';

  @override
  String get notifOverdueSummaryDesc => 'Every day at 9:00 AM';

  @override
  String get notifPendingBrokerage => 'Pending brokerage';

  @override
  String get notifPendingBrokerageDesc => 'Every Monday';

  @override
  String get catsIntro =>
      'Add your own property categories with the fields you need. They appear in Add property.';

  @override
  String get catsYourCategories => 'Your categories';

  @override
  String get catsEmpty => 'No custom categories yet. Add one to get started.';

  @override
  String get catsAddButton => 'Add category';

  @override
  String get catsNewTitle => 'New category';

  @override
  String get catsEditTitle => 'Edit category';

  @override
  String catsFieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fields',
      one: '1 field',
    );
    return '$_temp0';
  }

  @override
  String get catsNameLabel => 'Category name';

  @override
  String get catsNameHelp => 'For example Farm houses';

  @override
  String get catsFieldsHeading => 'Fields';

  @override
  String get catsFieldNameHint => 'Field name';

  @override
  String get catsFieldTypeLabel => 'Field type';

  @override
  String get catsFieldRequired => 'Required';

  @override
  String get catsRemoveFieldLabel => 'Remove field';

  @override
  String get catsAddField => 'Add field';

  @override
  String get catsDeleteCategory => 'Delete category';

  @override
  String get catsSaveCategory => 'Save category';

  @override
  String get catsMaxFieldsToast => 'A category can have up to 12 fields';

  @override
  String get catsMinFieldsToast => 'A category needs at least 1 field';

  @override
  String catsDeleteDialogTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get catsDeleteDialogBody =>
      'This category and its field setup will be removed. Properties already saved in it keep their data.';

  @override
  String get catsDeletedToast => 'Category deleted';

  @override
  String get catsSavedToast => 'Category saved';

  @override
  String get catsErrNameEmpty => 'Enter the category name';

  @override
  String get catsErrNameDuplicate => 'A category with this name already exists';

  @override
  String get catsErrFieldEmpty => 'Enter the field name';

  @override
  String get catsErrFieldDuplicate => 'Field names must be different';

  @override
  String get catsTypeText => 'Text';

  @override
  String get catsTypeNumber => 'Number';

  @override
  String get catsTypeDate => 'Date';

  @override
  String get catsTypeYesNo => 'Yes or no';

  @override
  String get catsTypeChoice => 'Choice';

  @override
  String get brandPreviewLabel => 'Preview';

  @override
  String get brandBusinessName => 'Business name';

  @override
  String get brandBusinessNameHelp => 'Shown at the top of every customer PDF';

  @override
  String get brandTagline => 'Tagline';

  @override
  String get brandPhone => 'Phone';

  @override
  String get brandPhoneHelp => 'Your own number, not the owner\'s';

  @override
  String get brandLogo => 'Logo';

  @override
  String get brandLogoAdded => 'Added';

  @override
  String get brandLogoNotAdded => 'Not added';

  @override
  String get brandShowMark => 'Show MY HOME mark in footer';

  @override
  String get brandSave => 'Save branding';

  @override
  String get brandSavedToast => 'PDF branding saved';

  @override
  String get brandErrName => 'Enter the business name';

  @override
  String get brandErrPhone => 'Phone number must have 10 digits';

  @override
  String get lockInfoNote =>
      'Lock MY HOME with a 4-digit PIN. Owner numbers and records stay hidden until you unlock.';

  @override
  String get lockStatusHeading => 'Status';

  @override
  String get lockWarnNote =>
      'If you forget the PIN, the data cannot be recovered without a backup. Create a backup first.';

  @override
  String get lockWarnNoteShort =>
      'If you forget the PIN, the data cannot be recovered without a backup.';

  @override
  String get lockSetupButton => 'Set up app lock';

  @override
  String get lockChangePin => 'Change PIN';

  @override
  String get lockFingerprintToggle => 'Unlock with fingerprint';

  @override
  String get lockAfterLabel => 'Lock after';

  @override
  String get lockAfterImmediately => 'Immediately';

  @override
  String get lockAfterOneMinute => '1 minute';

  @override
  String get lockAfterFiveMinutes => '5 minutes';

  @override
  String get lockTurnOffButton => 'Turn off app lock';

  @override
  String get lockTurnOffDialogTitle => 'Turn off app lock?';

  @override
  String get lockTurnOffDialogBody =>
      'Anyone who opens this phone will be able to see your records and owner numbers.';

  @override
  String get lockTurnOffKeep => 'Keep lock on';

  @override
  String get lockTurnOffConfirm => 'Turn off';

  @override
  String get lockOnToast => 'App lock is on';

  @override
  String get lockOffToast => 'App lock is off';

  @override
  String get pinCreateTitle => 'Create PIN';

  @override
  String get pinConfirmTitle => 'Confirm PIN';

  @override
  String get pinCreatePrompt => 'Choose a 4-digit PIN.';

  @override
  String get pinConfirmPrompt => 'Enter the PIN again to confirm.';

  @override
  String get pinMismatchError => 'PINs do not match. Try again.';

  @override
  String get pinBackspaceLabel => 'Delete';

  @override
  String get pinLengthFour => '4 digits';

  @override
  String get pinLengthSix => '6 digits';

  @override
  String pinCreatePromptCount(int digits) {
    return 'Choose a $digits-digit PIN.';
  }

  @override
  String get backupCancelledToast => 'Backup cancelled';

  @override
  String get restoreCancelledToast => 'Restore cancelled';

  @override
  String get restoreDeviceLabel => 'Device';

  @override
  String get restoreDatabaseCheck => 'Database integrity';

  @override
  String get restoreRollbackFailed =>
      'Restore failed safely. Your existing data is untouched.';

  @override
  String get storageUsingLabel => 'MY HOME is using';

  @override
  String get storagePhotos => 'Photos';

  @override
  String get storageVideos => 'Videos';

  @override
  String get storageDocuments => 'Documents';

  @override
  String get storageDatabase => 'Database';

  @override
  String get storageFreeOnPhone => 'Free on this phone';

  @override
  String get storageReviewLargeVideos => 'Review large videos';

  @override
  String storageLargeVideosInfo(int count) {
    return '$count large videos on this phone';
  }

  @override
  String storageClearCache(int mb) {
    return 'Clear cache ($mb MB)';
  }

  @override
  String get storageClearCacheZero => 'Clear cache';

  @override
  String get storageClearCacheTitle => 'Clear cache?';

  @override
  String storageClearCacheBody(int mb) {
    return '$mb MB of temporary files will be removed. Your records and media are not affected.';
  }

  @override
  String get storageClearCacheConfirm => 'Clear cache';

  @override
  String storageCacheClearedToast(int mb) {
    return 'Cache cleared. $mb MB freed';
  }

  @override
  String get backupReminderWarn =>
      'Back up regularly. All data lives only on this phone.';

  @override
  String get backupLastBackup => 'Last backup';

  @override
  String get backupSizeLabel => 'Size';

  @override
  String backupSizePhoneSuffix(String size) {
    return '$size · stored on this phone';
  }

  @override
  String get backupCreateSection => 'Create backup';

  @override
  String get backupIncludeMedia => 'Include photos and videos';

  @override
  String backupEstimateWithMedia(String size) {
    return 'About $size';
  }

  @override
  String backupEstimateNoMedia(String size) {
    return 'About $size, without media';
  }

  @override
  String get backupProtectPassword => 'Protect with a password';

  @override
  String get backupOptional => 'Optional';

  @override
  String get backupPasswordLabel => 'Password';

  @override
  String get backupPasswordHelp => 'At least 6 characters';

  @override
  String get backupConfirmPasswordLabel => 'Confirm password';

  @override
  String get backupPasswordWarn =>
      'If you forget this password, the backup cannot be opened. MY HOME cannot reset it.';

  @override
  String get backupRestoreFromButton => 'Restore from a backup';

  @override
  String get backupCreateButton => 'Create backup';

  @override
  String get backupCreatingLabel => 'Creating backup';

  @override
  String get backupCreatedTitle => 'Backup created';

  @override
  String get backupPasswordProtectedTag => 'Password protected';

  @override
  String get backupSavedOnPhoneNote =>
      'Saved on this phone. Copy it to another place to keep it safe.';

  @override
  String get backupShareFileButton => 'Share backup file';

  @override
  String get backupShareNotice =>
      'Android share sheet opened. MY HOME cannot confirm the file was sent.';

  @override
  String get backupErrPasswordLength =>
      'Password must have at least 6 characters';

  @override
  String get backupErrPasswordMatch => 'Passwords do not match';

  @override
  String get restoreTitle => 'Restore';

  @override
  String get restoreWarnBanner =>
      'Restoring replaces all data on this phone. Create a backup of the current data first.';

  @override
  String get restoreChooseCardPrompt =>
      'Choose a MY HOME backup file from this phone.';

  @override
  String get restoreChooseFileButton => 'Choose backup file';

  @override
  String get restorePasswordPrompt => 'This backup is password protected.';

  @override
  String get restorePasswordField => 'Backup password';

  @override
  String get restoreContinueButton => 'Continue';

  @override
  String get restoreErrPasswordEmpty => 'Enter the backup password';

  @override
  String get restoreErrPasswordWrong => 'Incorrect password. Try again.';

  @override
  String get restoreCheckFormat => 'File format';

  @override
  String get restoreCheckChecksum => 'Checksum';

  @override
  String get restoreCheckVersion => 'Data version';

  @override
  String get restoreStatusWaiting => 'Waiting';

  @override
  String get restoreStatusPassed => 'Passed';

  @override
  String get restoreStatusFailed => 'Failed';

  @override
  String get restoreDamagedTitle => 'This backup file is damaged';

  @override
  String get restoreDamagedBody =>
      'It cannot be restored. Your current data was not changed.';

  @override
  String get restoreNewerVersionBody =>
      'This backup was created by a newer version of MY HOME and cannot be restored here.';

  @override
  String get restoreChooseAnotherButton => 'Choose another file';

  @override
  String get restoreContainsHeading => 'This backup contains';

  @override
  String get restoreCreatedLabel => 'Created';

  @override
  String get restoreAppVersionLabel => 'App version';

  @override
  String get restoreReplaceWarn =>
      'Current data on this phone will be replaced. This cannot be undone.';

  @override
  String get restoreConfirmButton => 'Restore this backup';

  @override
  String restoreDialogTitle(String filename) {
    return 'Restore $filename?';
  }

  @override
  String restoreDialogBody(int properties, int customers) {
    return 'Your current $properties properties, $customers customers and all media will be replaced by this backup. This cannot be undone.';
  }

  @override
  String get restoreDialogConfirm => 'Replace data';

  @override
  String get restoreRestoringLabel => 'Restoring';

  @override
  String get restoreCompleteTitle => 'Restore complete';

  @override
  String restoreCompleteBody(int properties, int customers, int owners) {
    return '$properties properties, $customers customers and $owners owners are back on this phone.';
  }

  @override
  String get restoreDoneButton => 'Done';

  @override
  String get aboutTagline => 'Your Property. Your Records. Your Business.';

  @override
  String get aboutDetailsHeading => 'Details';

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutVersionValue => '2.0.0 (build 2)';

  @override
  String get aboutStorage => 'Data storage';

  @override
  String get aboutStorageValue => 'This phone only';

  @override
  String get aboutNetwork => 'Network access';

  @override
  String get aboutNetworkValue => 'None';

  @override
  String get aboutOfflineNote =>
      'MY HOME works fully offline. No record leaves this phone unless you share a file yourself.';

  @override
  String get formFieldPurpose => 'Purpose';

  @override
  String get purposeSale => 'Sale';

  @override
  String get purposeRent => 'Rent';

  @override
  String get purposeLease => 'Lease';

  @override
  String get formFieldDescription => 'Description';

  @override
  String get formFieldCity => 'City / town';

  @override
  String get formFieldStreet => 'Street / area';

  @override
  String get formFieldLandmark => 'Landmark';

  @override
  String get formFieldMapLink => 'Map link';

  @override
  String get formFieldRoadWidth => 'Road width';

  @override
  String get formFieldRoadAccess => 'Road access';

  @override
  String get formFieldLandShape => 'Land shape';

  @override
  String get formFieldPlotNumber => 'Plot number';

  @override
  String get formFieldLayoutName => 'Layout name';

  @override
  String get formFieldFlatNumber => 'Flat number';

  @override
  String get formFieldUds => 'UDS';

  @override
  String get formFieldBuilder => 'Builder name';

  @override
  String get formFieldRera => 'RERA number';

  @override
  String get formFieldLeaseDuration => 'Lease duration';

  @override
  String get formFieldGuidelineValue => 'Guideline value';

  @override
  String get formFieldMarketValue => 'Market value';

  @override
  String get formFieldBankLoan => 'Bank loan available';

  @override
  String get formFieldBankName => 'Bank name';

  @override
  String get formFieldLoanNotes => 'Loan notes';

  @override
  String get formCustomFieldsSection => 'Custom category fields';

  @override
  String get formErrGpsRange =>
      'Enter valid coordinates (lat -90 to 90, lng -180 to 180)';

  @override
  String formErrConstructionYear(int year) {
    return 'Year must be between 1900 and $year';
  }

  @override
  String get formYes => 'Yes';

  @override
  String get formNo => 'No';

  @override
  String get formUnknown => 'Unknown';

  @override
  String get formDraftFoundTitle => 'Saved draft found';

  @override
  String formDraftFoundBody(String time) {
    return 'Restore your unfinished changes saved at $time?';
  }

  @override
  String get formRestoreDraft => 'Restore draft';

  @override
  String get formStartFresh => 'Start fresh';

  @override
  String get formDraftRestored => 'Draft restored';

  @override
  String get formGpsUnavailable =>
      'Location unavailable on this device. Enter coordinates manually if needed.';

  @override
  String get propertiesActiveTab => 'Active';

  @override
  String get propertiesArchivedTab => 'Archived';

  @override
  String get actionUnarchive => 'Unarchive';

  @override
  String get actionShortlist => 'Shortlist';

  @override
  String get actionShortlisted => 'Shortlisted';

  @override
  String propertyUnarchived(String code) {
    return '$code moved back to active properties';
  }

  @override
  String get propertiesUnarchived => 'Properties restored';

  @override
  String get detailAddNote => 'Add note';

  @override
  String get detailNoteHint => 'Write an observation or follow-up note';

  @override
  String get detailNoteSaved => 'Note saved';

  @override
  String get detailSaveNote => 'Save note';

  @override
  String detailStatusSnapshot(String status) {
    return 'Status · $status';
  }

  @override
  String get categoryCustomSavedTitle => 'Your custom categories';

  @override
  String categoryFieldsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fields',
      one: '1 field',
    );
    return '$_temp0';
  }

  @override
  String get categoryManageCustom => 'Manage custom categories';

  @override
  String get docOther => 'Other';

  @override
  String get mediaChooseDocType => 'Document type';

  @override
  String get mediaEditCaption => 'Edit caption';

  @override
  String get mediaCaptionHint => 'Add a note or label (optional)';

  @override
  String get mediaCaptionSaved => 'Caption saved';

  @override
  String get mediaLowStorageAddWarn =>
      'Low storage on this phone (< 200 MB free). Free up space if saving fails.';

  @override
  String get customerEmail => 'Email';

  @override
  String get ownerWhatsApp => 'WhatsApp number';

  @override
  String get ownerAddress => 'Address';

  @override
  String get customerPreferredFacing => 'Facing preference';

  @override
  String get customerBankLoanRequired => 'Bank loan required';

  @override
  String get customerAdditionalRequirements => 'Additional requirements';

  @override
  String get customerRequiredMinArea => 'Min required area';

  @override
  String get customerRequiredMaxArea => 'Max required area';

  @override
  String get customerVisitHistory => 'Visit history';

  @override
  String get customerNoVisits => 'No visits recorded yet.';

  @override
  String get customerLinkedProperties => 'Linked properties';

  @override
  String get customerLinkProperty => 'Link property';

  @override
  String get customerNoLinkedProperties => 'No properties linked yet.';

  @override
  String get customerInterestStatus => 'Interest status';

  @override
  String get interestInterested => 'Interested';

  @override
  String get interestShortlisted => 'Shortlisted';

  @override
  String get interestVisited => 'Visited';

  @override
  String get interestRejected => 'Rejected';

  @override
  String get weightsLabelFacing => 'Facing';

  @override
  String get weightsLabelBankLoan => 'Bank loan';

  @override
  String get weightsLabelAdditional => 'Extra notes';

  @override
  String get weightsMandatoryTitle =>
      'Mandatory rules (must match for Full match)';

  @override
  String get weightsBudgetTolerance => 'Budget tolerance';

  @override
  String get weightsUseGlobalDefault => 'Use global default';

  @override
  String get matchHidePartial => 'Full matches only';

  @override
  String get matchReasonCategoryMismatch => 'Category differs';

  @override
  String get matchReasonBudgetMismatch => 'Above budget';

  @override
  String get matchReasonDistrictMismatch => 'District differs';

  @override
  String get matchReasonFacingMatch => 'Facing fits';

  @override
  String get matchReasonFacingMismatch => 'Facing differs';

  @override
  String get matchReasonLoanMatch => 'Loan available';

  @override
  String get matchReasonLoanMismatch => 'No bank loan';

  @override
  String get matchReasonAdditionalMatch => 'Extras match';

  @override
  String get matchReasonAdditionalMismatch => 'Extras differ';

  @override
  String get formErrEmailInvalid => 'Enter a valid email address';

  @override
  String get sortOldest => 'Oldest first';

  @override
  String get sortNameAZ => 'Name: A to Z';

  @override
  String get filterAreaRange => 'Area range';

  @override
  String get filterLocationHint => 'Village or city';

  @override
  String get filterBankLoanOnly => 'Bank loan available';

  @override
  String get filterLegalDocsOnly => 'Legal documents available';

  @override
  String get filterAddedDate => 'Added date';

  @override
  String get filterLast7Days => 'Last 7 days';

  @override
  String get filterLast30Days => 'Last 30 days';

  @override
  String get filterLast90Days => 'Last 90 days';

  @override
  String searchShowMore(int count) {
    return 'Show more ($count left)';
  }

  @override
  String get compareRowRoadWidth => 'Road width';

  @override
  String get compareRowWater => 'Water';

  @override
  String get compareRowElectricity => 'Electricity';

  @override
  String get compareRowBankLoan => 'Bank loan';

  @override
  String get compareDifferencesOnly => 'Differences only';

  @override
  String get pdfFieldGuidelineValue => 'Guideline value';

  @override
  String get pdfFieldMarketValue => 'Market value';

  @override
  String get pdfFieldBankLoan => 'Bank loan';

  @override
  String get pdfFieldVideoThumb => 'Video thumbnail';

  @override
  String get pdfFieldMapLink => 'Google Maps link';

  @override
  String get pdfShareFilesList => 'Files to share';

  @override
  String get pdfShareAttachVideos => 'Also attach property video files';

  @override
  String get pdfShareSuccess => 'Share sheet completed';

  @override
  String get pdfVideoSeparateNote =>
      'Video preview — share video file separately';
}
