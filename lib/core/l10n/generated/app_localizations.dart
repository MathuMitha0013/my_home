import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ta.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ta'),
  ];

  /// Application display name
  ///
  /// In en, this message translates to:
  /// **'MY HOME'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Your Property. Your Records. Your Business.'**
  String get appTagline;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navProperties.
  ///
  /// In en, this message translates to:
  /// **'Properties'**
  String get navProperties;

  /// No description provided for @navCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get navCustomers;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @navAddProperty.
  ///
  /// In en, this message translates to:
  /// **'Add property'**
  String get navAddProperty;

  /// No description provided for @statusAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get statusAvailable;

  /// No description provided for @statusReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get statusReserved;

  /// No description provided for @statusSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get statusSold;

  /// No description provided for @statusRented.
  ///
  /// In en, this message translates to:
  /// **'Rented'**
  String get statusRented;

  /// No description provided for @statusOnHold.
  ///
  /// In en, this message translates to:
  /// **'On hold'**
  String get statusOnHold;

  /// No description provided for @statusWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get statusWithdrawn;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @categoryLand.
  ///
  /// In en, this message translates to:
  /// **'Land'**
  String get categoryLand;

  /// No description provided for @categoryPlots.
  ///
  /// In en, this message translates to:
  /// **'Plots'**
  String get categoryPlots;

  /// No description provided for @categoryHouses.
  ///
  /// In en, this message translates to:
  /// **'Independent houses'**
  String get categoryHouses;

  /// No description provided for @categoryApartments.
  ///
  /// In en, this message translates to:
  /// **'Apartments'**
  String get categoryApartments;

  /// No description provided for @categoryRentals.
  ///
  /// In en, this message translates to:
  /// **'Rental houses'**
  String get categoryRentals;

  /// No description provided for @categoryCommercial.
  ///
  /// In en, this message translates to:
  /// **'Commercial'**
  String get categoryCommercial;

  /// No description provided for @categoryCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom category'**
  String get categoryCustom;

  /// No description provided for @actionAddProperty.
  ///
  /// In en, this message translates to:
  /// **'Add property'**
  String get actionAddProperty;

  /// No description provided for @actionShareReport.
  ///
  /// In en, this message translates to:
  /// **'Share report'**
  String get actionShareReport;

  /// No description provided for @actionClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get actionClearFilters;

  /// No description provided for @actionDeleteProperty.
  ///
  /// In en, this message translates to:
  /// **'Delete property'**
  String get actionDeleteProperty;

  /// No description provided for @actionSaveProperty.
  ///
  /// In en, this message translates to:
  /// **'Save property'**
  String get actionSaveProperty;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get actionShow;

  /// No description provided for @actionHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get actionHide;

  /// No description provided for @actionUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get actionUndo;

  /// No description provided for @actionDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get actionDismiss;

  /// No description provided for @actionSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get actionSeeAll;

  /// No description provided for @actionUpdateStatus.
  ///
  /// In en, this message translates to:
  /// **'Update status'**
  String get actionUpdateStatus;

  /// No description provided for @actionSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get actionSelect;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// No description provided for @actionBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get actionBack;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionFavourite.
  ///
  /// In en, this message translates to:
  /// **'Favourite'**
  String get actionFavourite;

  /// No description provided for @autoSaved.
  ///
  /// In en, this message translates to:
  /// **'Auto-saved'**
  String get autoSaved;

  /// No description provided for @autoSavedAt.
  ///
  /// In en, this message translates to:
  /// **'Auto-saved {time}'**
  String autoSavedAt(String time);

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get saving;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @ownerContactHidden.
  ///
  /// In en, this message translates to:
  /// **'Owner contact hidden'**
  String get ownerContactHidden;

  /// No description provided for @privacyNoteCustomerPdf.
  ///
  /// In en, this message translates to:
  /// **'Private. Not included in customer PDFs.'**
  String get privacyNoteCustomerPdf;

  /// No description provided for @emptyPropertiesMessage.
  ///
  /// In en, this message translates to:
  /// **'No properties yet. Add your first property to get started.'**
  String get emptyPropertiesMessage;

  /// No description provided for @errorLoadPropertiesMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not load properties. Check storage access and try again.'**
  String get errorLoadPropertiesMessage;

  /// No description provided for @comingInLaterStage.
  ///
  /// In en, this message translates to:
  /// **'Coming in a later stage'**
  String get comingInLaterStage;

  /// No description provided for @stateContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get stateContent;

  /// No description provided for @stateLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get stateLoading;

  /// No description provided for @stateEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get stateEmpty;

  /// No description provided for @stateError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get stateError;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageTamil.
  ///
  /// In en, this message translates to:
  /// **'தமிழ்'**
  String get languageTamil;

  /// No description provided for @galleryTitle.
  ///
  /// In en, this message translates to:
  /// **'MY HOME design system'**
  String get galleryTitle;

  /// No description provided for @gallerySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stage 1 · Tokens, type, icons and components'**
  String get gallerySubtitle;

  /// No description provided for @galleryColorTokens.
  ///
  /// In en, this message translates to:
  /// **'Colour tokens'**
  String get galleryColorTokens;

  /// No description provided for @galleryTypeScale.
  ///
  /// In en, this message translates to:
  /// **'Type scale'**
  String get galleryTypeScale;

  /// No description provided for @galleryIcons.
  ///
  /// In en, this message translates to:
  /// **'Icons'**
  String get galleryIcons;

  /// No description provided for @galleryIconsCaption.
  ///
  /// In en, this message translates to:
  /// **'24 px grid, 1.75 px stroke, rounded caps. Outline only; the active bottom-nav tab alone gets a tinted fill.'**
  String get galleryIconsCaption;

  /// No description provided for @galleryButtons.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get galleryButtons;

  /// No description provided for @galleryButtonsVariants.
  ///
  /// In en, this message translates to:
  /// **'Primary, secondary, text, destructive'**
  String get galleryButtonsVariants;

  /// No description provided for @galleryButtonsPressed.
  ///
  /// In en, this message translates to:
  /// **'Pressed'**
  String get galleryButtonsPressed;

  /// No description provided for @galleryButtonsDisabledLoading.
  ///
  /// In en, this message translates to:
  /// **'Disabled and loading'**
  String get galleryButtonsDisabledLoading;

  /// No description provided for @galleryButtonsWrapNote.
  ///
  /// In en, this message translates to:
  /// **'Labels wrap to two lines instead of truncating, so Tamil text up to 30% longer still fits.'**
  String get galleryButtonsWrapNote;

  /// No description provided for @galleryRunLoadingDemo.
  ///
  /// In en, this message translates to:
  /// **'Run loading demo'**
  String get galleryRunLoadingDemo;

  /// No description provided for @galleryInputs.
  ///
  /// In en, this message translates to:
  /// **'Inputs'**
  String get galleryInputs;

  /// No description provided for @galleryInputsStates.
  ///
  /// In en, this message translates to:
  /// **'Focused, error, disabled'**
  String get galleryInputsStates;

  /// No description provided for @galleryInputsPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private field'**
  String get galleryInputsPrivate;

  /// No description provided for @gallerySaveBarNote.
  ///
  /// In en, this message translates to:
  /// **'Sticky save bar with auto-saved indicator.'**
  String get gallerySaveBarNote;

  /// No description provided for @galleryChips.
  ///
  /// In en, this message translates to:
  /// **'Chips'**
  String get galleryChips;

  /// No description provided for @galleryChipsStatus.
  ///
  /// In en, this message translates to:
  /// **'Status (text only)'**
  String get galleryChipsStatus;

  /// No description provided for @galleryChipsFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter chips (tap to toggle)'**
  String get galleryChipsFilter;

  /// No description provided for @gallerySegmentedControl.
  ///
  /// In en, this message translates to:
  /// **'Segmented control'**
  String get gallerySegmentedControl;

  /// No description provided for @galleryTabs.
  ///
  /// In en, this message translates to:
  /// **'Tabs'**
  String get galleryTabs;

  /// No description provided for @galleryPropertyCardAndList.
  ///
  /// In en, this message translates to:
  /// **'Property card and list item'**
  String get galleryPropertyCardAndList;

  /// No description provided for @galleryOverlays.
  ///
  /// In en, this message translates to:
  /// **'Overlays'**
  String get galleryOverlays;

  /// No description provided for @galleryOpenBottomSheet.
  ///
  /// In en, this message translates to:
  /// **'Open bottom sheet'**
  String get galleryOpenBottomSheet;

  /// No description provided for @galleryOpenDeleteDialog.
  ///
  /// In en, this message translates to:
  /// **'Open delete dialog'**
  String get galleryOpenDeleteDialog;

  /// No description provided for @galleryShowSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Show snackbar'**
  String get galleryShowSnackbar;

  /// No description provided for @galleryBottomNav.
  ///
  /// In en, this message translates to:
  /// **'Bottom navigation'**
  String get galleryBottomNav;

  /// No description provided for @galleryBottomNavNote.
  ///
  /// In en, this message translates to:
  /// **'Five tabs plus a centre Add property button.'**
  String get galleryBottomNavNote;

  /// No description provided for @galleryListStates.
  ///
  /// In en, this message translates to:
  /// **'List states'**
  String get galleryListStates;

  /// No description provided for @gallerySectionHeaderPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Section header and privacy label'**
  String get gallerySectionHeaderPrivacy;

  /// No description provided for @galleryCollapsibleSection.
  ///
  /// In en, this message translates to:
  /// **'Collapsible section'**
  String get galleryCollapsibleSection;

  /// No description provided for @galleryChangeStatus.
  ///
  /// In en, this message translates to:
  /// **'Change status'**
  String get galleryChangeStatus;

  /// No description provided for @galleryRecentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently added'**
  String get galleryRecentlyAdded;

  /// No description provided for @galleryReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get galleryReminders;

  /// No description provided for @gallerySampleTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get gallerySampleTabOverview;

  /// No description provided for @gallerySampleTabMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get gallerySampleTabMedia;

  /// No description provided for @gallerySampleTabDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get gallerySampleTabDocuments;

  /// No description provided for @gallerySampleTabVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get gallerySampleTabVisits;

  /// No description provided for @gallerySampleTabContent.
  ///
  /// In en, this message translates to:
  /// **'{tab} content appears here.'**
  String gallerySampleTabContent(String tab);

  /// No description provided for @galleryUnitCents.
  ///
  /// In en, this message translates to:
  /// **'Cents'**
  String get galleryUnitCents;

  /// No description provided for @galleryUnitAcres.
  ///
  /// In en, this message translates to:
  /// **'Acres'**
  String get galleryUnitAcres;

  /// No description provided for @galleryUnitSqft.
  ///
  /// In en, this message translates to:
  /// **'Sq.ft'**
  String get galleryUnitSqft;

  /// No description provided for @galleryUnitGrounds.
  ///
  /// In en, this message translates to:
  /// **'Grounds'**
  String get galleryUnitGrounds;

  /// No description provided for @galleryFieldVillage.
  ///
  /// In en, this message translates to:
  /// **'Village'**
  String get galleryFieldVillage;

  /// No description provided for @galleryFieldVillageHelp.
  ///
  /// In en, this message translates to:
  /// **'As written in the patta.'**
  String get galleryFieldVillageHelp;

  /// No description provided for @galleryFieldArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get galleryFieldArea;

  /// No description provided for @galleryFieldAreaHelp.
  ///
  /// In en, this message translates to:
  /// **'1 cent = 435.6 sq.ft'**
  String get galleryFieldAreaHelp;

  /// No description provided for @galleryFieldAskingPrice.
  ///
  /// In en, this message translates to:
  /// **'Asking price'**
  String get galleryFieldAskingPrice;

  /// No description provided for @galleryFieldAskingPriceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3800000'**
  String get galleryFieldAskingPriceHint;

  /// No description provided for @galleryFieldAskingPriceHelp.
  ///
  /// In en, this message translates to:
  /// **'Total price in rupees.'**
  String get galleryFieldAskingPriceHelp;

  /// No description provided for @galleryFieldAskingPriceError.
  ///
  /// In en, this message translates to:
  /// **'Enter the asking price'**
  String get galleryFieldAskingPriceError;

  /// No description provided for @galleryValidatePrice.
  ///
  /// In en, this message translates to:
  /// **'Validate price'**
  String get galleryValidatePrice;

  /// No description provided for @galleryFieldSurveyNumber.
  ///
  /// In en, this message translates to:
  /// **'Survey number'**
  String get galleryFieldSurveyNumber;

  /// No description provided for @galleryFieldPincode.
  ///
  /// In en, this message translates to:
  /// **'Pincode'**
  String get galleryFieldPincode;

  /// No description provided for @galleryFieldPincodeHelp.
  ///
  /// In en, this message translates to:
  /// **'6 digits'**
  String get galleryFieldPincodeHelp;

  /// No description provided for @galleryFieldPincodeError.
  ///
  /// In en, this message translates to:
  /// **'Pincode must have 6 digits'**
  String get galleryFieldPincodeError;

  /// No description provided for @galleryFieldPropertyCode.
  ///
  /// In en, this message translates to:
  /// **'Property code'**
  String get galleryFieldPropertyCode;

  /// No description provided for @galleryFieldPropertyCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Generated by the app.'**
  String get galleryFieldPropertyCodeHelp;

  /// No description provided for @galleryFieldOwnerPhone.
  ///
  /// In en, this message translates to:
  /// **'Owner phone'**
  String get galleryFieldOwnerPhone;

  /// No description provided for @galleryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete PL-0142?'**
  String get galleryDeleteTitle;

  /// No description provided for @galleryDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Corner plot near bypass, Sulur will be removed with its photos and documents. This cannot be undone.'**
  String get galleryDeleteBody;

  /// No description provided for @galleryPropertySaved.
  ///
  /// In en, this message translates to:
  /// **'Property saved'**
  String get galleryPropertySaved;

  /// No description provided for @galleryColorBg.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get galleryColorBg;

  /// No description provided for @galleryColorSurface.
  ///
  /// In en, this message translates to:
  /// **'Surface'**
  String get galleryColorSurface;

  /// No description provided for @galleryColorBorder.
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get galleryColorBorder;

  /// No description provided for @galleryColorPrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get galleryColorPrimary;

  /// No description provided for @galleryColorPrimaryPressed.
  ///
  /// In en, this message translates to:
  /// **'Primary pressed'**
  String get galleryColorPrimaryPressed;

  /// No description provided for @galleryColorPrimaryTint.
  ///
  /// In en, this message translates to:
  /// **'Primary tint'**
  String get galleryColorPrimaryTint;

  /// No description provided for @galleryColorText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get galleryColorText;

  /// No description provided for @galleryColorTextSecondary.
  ///
  /// In en, this message translates to:
  /// **'Secondary text'**
  String get galleryColorTextSecondary;

  /// No description provided for @galleryColorDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get galleryColorDisabled;

  /// No description provided for @galleryColorSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get galleryColorSuccess;

  /// No description provided for @galleryColorSuccessTint.
  ///
  /// In en, this message translates to:
  /// **'Success tint'**
  String get galleryColorSuccessTint;

  /// No description provided for @galleryColorWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get galleryColorWarning;

  /// No description provided for @galleryColorWarningTint.
  ///
  /// In en, this message translates to:
  /// **'Warning tint'**
  String get galleryColorWarningTint;

  /// No description provided for @galleryColorError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get galleryColorError;

  /// No description provided for @galleryColorErrorTint.
  ///
  /// In en, this message translates to:
  /// **'Error tint'**
  String get galleryColorErrorTint;

  /// No description provided for @gallerySampleTitle.
  ///
  /// In en, this message translates to:
  /// **'Title 24/32 · ₹38,00,000'**
  String get gallerySampleTitle;

  /// No description provided for @gallerySampleTitleMeta.
  ///
  /// In en, this message translates to:
  /// **'24 / 32 · weight 600'**
  String get gallerySampleTitleMeta;

  /// No description provided for @gallerySampleHeading.
  ///
  /// In en, this message translates to:
  /// **'Heading 20/28 · 4.5 cents'**
  String get gallerySampleHeading;

  /// No description provided for @gallerySampleHeadingMeta.
  ///
  /// In en, this message translates to:
  /// **'20 / 28 · weight 600'**
  String get gallerySampleHeadingMeta;

  /// No description provided for @gallerySampleBodyStrong.
  ///
  /// In en, this message translates to:
  /// **'Body strong 16/24 · Sulur, Coimbatore'**
  String get gallerySampleBodyStrong;

  /// No description provided for @gallerySampleBodyStrongMeta.
  ///
  /// In en, this message translates to:
  /// **'16 / 24 · weight 500'**
  String get gallerySampleBodyStrongMeta;

  /// No description provided for @gallerySampleBody.
  ///
  /// In en, this message translates to:
  /// **'Body 14/20 · Corner plot near bypass road'**
  String get gallerySampleBody;

  /// No description provided for @gallerySampleBodyMeta.
  ///
  /// In en, this message translates to:
  /// **'14 / 20 · weight 400'**
  String get gallerySampleBodyMeta;

  /// No description provided for @gallerySampleCaption.
  ///
  /// In en, this message translates to:
  /// **'Caption 12/16 · Updated 14 Mar 2026'**
  String get gallerySampleCaption;

  /// No description provided for @galleryTypeNote1.
  ///
  /// In en, this message translates to:
  /// **'Tabular numbers on all prices, areas and counts. Weights 400, 500, 600 only.'**
  String get galleryTypeNote1;

  /// No description provided for @galleryTypeNote2.
  ///
  /// In en, this message translates to:
  /// **'Radius: card 12, input and button 10, chip 8. Spacing: 8 grid, 16 margins, 12 card gap, 24 sections.'**
  String get galleryTypeNote2;

  /// No description provided for @gallerySampleCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Corner plot near bypass'**
  String get gallerySampleCardTitle;

  /// No description provided for @gallerySampleCardLocation.
  ///
  /// In en, this message translates to:
  /// **'Sulur, Coimbatore'**
  String get gallerySampleCardLocation;

  /// No description provided for @gallerySampleCardArea.
  ///
  /// In en, this message translates to:
  /// **'4.5 cents · 1,960 sq.ft'**
  String get gallerySampleCardArea;

  /// No description provided for @gallerySampleCardUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'₹8,44,444 per cent'**
  String get gallerySampleCardUnitPrice;

  /// No description provided for @gallerySampleBuyerMeta.
  ///
  /// In en, this message translates to:
  /// **'Buyer · Erode · Budget ₹40 L to ₹60 L'**
  String get gallerySampleBuyerMeta;

  /// No description provided for @gallerySampleAptTitle.
  ///
  /// In en, this message translates to:
  /// **'3 BHK apartment'**
  String get gallerySampleAptTitle;

  /// No description provided for @gallerySampleAptMeta.
  ///
  /// In en, this message translates to:
  /// **'Perundurai, Erode · ₹1.25 Cr'**
  String get gallerySampleAptMeta;

  /// No description provided for @gallerySampleHouseTitle.
  ///
  /// In en, this message translates to:
  /// **'2 BHK independent house'**
  String get gallerySampleHouseTitle;

  /// No description provided for @gallerySampleHouseMeta.
  ///
  /// In en, this message translates to:
  /// **'Annur, Coimbatore · ₹62,50,000'**
  String get gallerySampleHouseMeta;

  /// No description provided for @gallerySampleFarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Farm land, 1.2 acres'**
  String get gallerySampleFarmTitle;

  /// No description provided for @gallerySampleFarmMeta.
  ///
  /// In en, this message translates to:
  /// **'Perundurai, Erode · ₹1.25 Cr'**
  String get gallerySampleFarmMeta;

  /// No description provided for @galleryErrorBadge.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 error} other{{count} errors}}'**
  String galleryErrorBadge(int count);

  /// No description provided for @stage1HomeTitle.
  ///
  /// In en, this message translates to:
  /// **'MY HOME · Stage 1'**
  String get stage1HomeTitle;

  /// No description provided for @stage1HomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Design system and localization are ready. Screens arrive in Stage 2A.'**
  String get stage1HomeSubtitle;

  /// No description provided for @stage1OpenGallery.
  ///
  /// In en, this message translates to:
  /// **'Open design system gallery'**
  String get stage1OpenGallery;

  /// No description provided for @welcomeSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get welcomeSkip;

  /// No description provided for @welcomeNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get welcomeNext;

  /// No description provided for @welcomeGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcomeGetStarted;

  /// No description provided for @welcomeNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get welcomeNameLabel;

  /// No description provided for @welcomeNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name (optional)'**
  String get welcomeNameHint;

  /// No description provided for @welcomeSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Keep every property record in one place'**
  String get welcomeSlide1Title;

  /// No description provided for @welcomeSlide1Body.
  ///
  /// In en, this message translates to:
  /// **'Land, plots, houses, apartments and rentals with photos, documents and owner details.'**
  String get welcomeSlide1Body;

  /// No description provided for @welcomeSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Works offline. Data stays on this phone'**
  String get welcomeSlide2Title;

  /// No description provided for @welcomeSlide2Body.
  ///
  /// In en, this message translates to:
  /// **'No account and no internet needed. Owner phone numbers stay private.'**
  String get welcomeSlide2Body;

  /// No description provided for @welcomeSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Share clean reports with customers'**
  String get welcomeSlide3Title;

  /// No description provided for @welcomeSlide3Body.
  ///
  /// In en, this message translates to:
  /// **'Choose what to include. Owner contact and internal remarks are never sent.'**
  String get welcomeSlide3Body;

  /// No description provided for @pinTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get pinTitle;

  /// No description provided for @pinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock MY HOME to see your records.'**
  String get pinSubtitle;

  /// No description provided for @pinIncorrect.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Incorrect PIN. 1 attempt left} other{Incorrect PIN. {count} attempts left}}'**
  String pinIncorrect(int count);

  /// No description provided for @pinLockedOut.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in {seconds} seconds'**
  String pinLockedOut(int seconds);

  /// No description provided for @pinFingerprintUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint unlock is available after app lock setup'**
  String get pinFingerprintUnavailable;

  /// No description provided for @pinFingerprintTooltip.
  ///
  /// In en, this message translates to:
  /// **'Use fingerprint'**
  String get pinFingerprintTooltip;

  /// No description provided for @pinBackspaceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get pinBackspaceTooltip;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeGreetingAfternoonNamed.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String homeGreetingAfternoonNamed(String name);

  /// No description provided for @homeGreetingEveningNamed.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String homeGreetingEveningNamed(String name);

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search code, village or owner'**
  String get homeSearchHint;

  /// No description provided for @homeStatTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get homeStatTotal;

  /// No description provided for @homeStatAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get homeStatAvailable;

  /// No description provided for @homeStatSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get homeStatSold;

  /// No description provided for @homeStatShortlisted.
  ///
  /// In en, this message translates to:
  /// **'Shortlisted'**
  String get homeStatShortlisted;

  /// No description provided for @homeStatCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get homeStatCustomers;

  /// No description provided for @homeCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get homeCategories;

  /// No description provided for @homeRecentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently added'**
  String get homeRecentlyAdded;

  /// No description provided for @homeUpcomingReminders.
  ///
  /// In en, this message translates to:
  /// **'Upcoming reminders'**
  String get homeUpcomingReminders;

  /// No description provided for @homeNoReminders.
  ///
  /// In en, this message translates to:
  /// **'No reminders. Schedule a visit or add a reminder.'**
  String get homeNoReminders;

  /// No description provided for @homeAddReminder.
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get homeAddReminder;

  /// No description provided for @homeRemindersError.
  ///
  /// In en, this message translates to:
  /// **'Could not load reminders.'**
  String get homeRemindersError;

  /// No description provided for @chooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose category'**
  String get chooseCategory;

  /// No description provided for @chooseCategorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a category. The form changes to match it.'**
  String get chooseCategorySubtitle;

  /// No description provided for @propertiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Properties'**
  String get propertiesTitle;

  /// No description provided for @propertiesHeaderSummary.
  ///
  /// In en, this message translates to:
  /// **'{count} total · {date}'**
  String propertiesHeaderSummary(int count, String date);

  /// No description provided for @propertiesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 property} other{{count} properties}}'**
  String propertiesCount(int count);

  /// No description provided for @propertiesEmptyInCategory.
  ///
  /// In en, this message translates to:
  /// **'No properties in {category}. Add a property to get started.'**
  String propertiesEmptyInCategory(String category);

  /// No description provided for @switchToGrid.
  ///
  /// In en, this message translates to:
  /// **'Switch to grid view'**
  String get switchToGrid;

  /// No description provided for @switchToList.
  ///
  /// In en, this message translates to:
  /// **'Switch to list view'**
  String get switchToList;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get sortNewest;

  /// No description provided for @sortPriceLowHigh.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get sortPriceLowHigh;

  /// No description provided for @sortPriceHighLow.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get sortPriceHighLow;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCount(int count);

  /// No description provided for @selectedCompareMinHint.
  ///
  /// In en, this message translates to:
  /// **'{count} selected · Select at least 2 to compare'**
  String selectedCompareMinHint(int count);

  /// No description provided for @selectedCompareMaxHint.
  ///
  /// In en, this message translates to:
  /// **'{count} selected · Compare needs 2 to 5 properties'**
  String selectedCompareMaxHint(int count);

  /// No description provided for @actionCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get actionCompare;

  /// No description provided for @actionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get actionShare;

  /// No description provided for @actionArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get actionArchive;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @actionDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get actionDuplicate;

  /// No description provided for @actionCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get actionCall;

  /// No description provided for @actionWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get actionWhatsApp;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @archiveManyTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive {count} properties?'**
  String archiveManyTitle(int count);

  /// No description provided for @archiveManyBody.
  ///
  /// In en, this message translates to:
  /// **'{codes} will move to the archive. You can restore them later.'**
  String archiveManyBody(String codes);

  /// No description provided for @propertiesArchived.
  ///
  /// In en, this message translates to:
  /// **'Properties archived'**
  String get propertiesArchived;

  /// No description provided for @archiveOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive {code}?'**
  String archiveOneTitle(String code);

  /// No description provided for @archiveOneBody.
  ///
  /// In en, this message translates to:
  /// **'{name} will move to the archive. You can restore it later.'**
  String archiveOneBody(String name);

  /// No description provided for @propertyArchived.
  ///
  /// In en, this message translates to:
  /// **'{code} archived'**
  String propertyArchived(String code);

  /// No description provided for @deletePropertyTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {code}?'**
  String deletePropertyTitle(String code);

  /// No description provided for @deletePropertyBody.
  ///
  /// In en, this message translates to:
  /// **'{name}, {location} will be removed with its photos and documents. This cannot be undone.'**
  String deletePropertyBody(String name, String location);

  /// No description provided for @propertyDeleted.
  ///
  /// In en, this message translates to:
  /// **'{code} deleted'**
  String propertyDeleted(String code);

  /// No description provided for @propertyDuplicated.
  ///
  /// In en, this message translates to:
  /// **'Copy of {code} created as draft'**
  String propertyDuplicated(String code);

  /// No description provided for @statusChangedTo.
  ///
  /// In en, this message translates to:
  /// **'Status changed to {status}'**
  String statusChangedTo(String status);

  /// No description provided for @detailTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get detailTabOverview;

  /// No description provided for @detailTabMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get detailTabMedia;

  /// No description provided for @detailTabDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get detailTabDocuments;

  /// No description provided for @detailTabVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get detailTabVisits;

  /// No description provided for @detailTabPriceHistory.
  ///
  /// In en, this message translates to:
  /// **'Price history'**
  String get detailTabPriceHistory;

  /// No description provided for @detailTabNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get detailTabNotes;

  /// No description provided for @detailTabBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Brokerage'**
  String get detailTabBrokerage;

  /// No description provided for @detailAskingPrice.
  ///
  /// In en, this message translates to:
  /// **'Asking price'**
  String get detailAskingPrice;

  /// No description provided for @detailNegotiationPrice.
  ///
  /// In en, this message translates to:
  /// **'Negotiation price'**
  String get detailNegotiationPrice;

  /// No description provided for @detailInternalPdfNote.
  ///
  /// In en, this message translates to:
  /// **'Internal. Not shown in customer PDFs.'**
  String get detailInternalPdfNote;

  /// No description provided for @detailCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get detailCategory;

  /// No description provided for @detailArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get detailArea;

  /// No description provided for @detailSurveyNumber.
  ///
  /// In en, this message translates to:
  /// **'Survey number'**
  String get detailSurveyNumber;

  /// No description provided for @detailAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get detailAdded;

  /// No description provided for @detailOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get detailOwner;

  /// No description provided for @detailOpenGallery.
  ///
  /// In en, this message translates to:
  /// **'Open gallery'**
  String get detailOpenGallery;

  /// No description provided for @detailScheduleVisit.
  ///
  /// In en, this message translates to:
  /// **'Schedule visit'**
  String get detailScheduleVisit;

  /// No description provided for @detailCommission.
  ///
  /// In en, this message translates to:
  /// **'Commission'**
  String get detailCommission;

  /// No description provided for @detailExpectedBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Expected brokerage'**
  String get detailExpectedBrokerage;

  /// No description provided for @detailStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get detailStatus;

  /// No description provided for @detailAddBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Add brokerage'**
  String get detailAddBrokerage;

  /// No description provided for @docVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get docVerified;

  /// No description provided for @docPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get docPending;

  /// No description provided for @docMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get docMissing;

  /// No description provided for @docAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get docAvailable;

  /// No description provided for @docNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get docNotAvailable;

  /// No description provided for @brokerageNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Not received'**
  String get brokerageNotReceived;

  /// No description provided for @callingOwnerNotice.
  ///
  /// In en, this message translates to:
  /// **'Calling {name}. Owner number stays private'**
  String callingOwnerNotice(String name);

  /// No description provided for @openingWhatsAppNotice.
  ///
  /// In en, this message translates to:
  /// **'Opening WhatsApp chat with the owner'**
  String get openingWhatsAppNotice;

  /// No description provided for @categoryLandDesc.
  ///
  /// In en, this message translates to:
  /// **'Agricultural and open land'**
  String get categoryLandDesc;

  /// No description provided for @categoryPlotsDesc.
  ///
  /// In en, this message translates to:
  /// **'Layout and approved plots'**
  String get categoryPlotsDesc;

  /// No description provided for @categoryHousesDesc.
  ///
  /// In en, this message translates to:
  /// **'Houses with land'**
  String get categoryHousesDesc;

  /// No description provided for @categoryApartmentsDesc.
  ///
  /// In en, this message translates to:
  /// **'Flats in a project'**
  String get categoryApartmentsDesc;

  /// No description provided for @categoryRentalsDesc.
  ///
  /// In en, this message translates to:
  /// **'Houses and flats for rent'**
  String get categoryRentalsDesc;

  /// No description provided for @categoryCommercialDesc.
  ///
  /// In en, this message translates to:
  /// **'Shops, offices, warehouses'**
  String get categoryCommercialDesc;

  /// No description provided for @categoryCustomDesc.
  ///
  /// In en, this message translates to:
  /// **'Start with basic fields and add your own'**
  String get categoryCustomDesc;

  /// No description provided for @formAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add {category}'**
  String formAddTitle(String category);

  /// No description provided for @formEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit {category}'**
  String formEditTitle(String category);

  /// No description provided for @formNewProperty.
  ///
  /// In en, this message translates to:
  /// **'New property'**
  String get formNewProperty;

  /// No description provided for @formSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get formSaveChanges;

  /// No description provided for @formChangesSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get formChangesSaved;

  /// No description provided for @formFixFieldsToSave.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Fix 1 field to save} other{Fix {count} fields to save}}'**
  String formFixFieldsToSave(int count);

  /// No description provided for @formDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get formDiscardTitle;

  /// No description provided for @formDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes to {name} will be lost.'**
  String formDiscardBody(String name);

  /// No description provided for @formDiscardDefaultName.
  ///
  /// In en, this message translates to:
  /// **'this property'**
  String get formDiscardDefaultName;

  /// No description provided for @formKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get formKeepEditing;

  /// No description provided for @formDiscardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get formDiscardChanges;

  /// No description provided for @formSectionBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic information'**
  String get formSectionBasic;

  /// No description provided for @formSectionLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get formSectionLocation;

  /// No description provided for @formSectionMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get formSectionMeasurements;

  /// No description provided for @formSectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get formSectionDetails;

  /// No description provided for @formSectionPricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get formSectionPricing;

  /// No description provided for @formSectionFacilities.
  ///
  /// In en, this message translates to:
  /// **'Facilities'**
  String get formSectionFacilities;

  /// No description provided for @formSectionDocuments.
  ///
  /// In en, this message translates to:
  /// **'Legal documents'**
  String get formSectionDocuments;

  /// No description provided for @formSectionFinancial.
  ///
  /// In en, this message translates to:
  /// **'Financial'**
  String get formSectionFinancial;

  /// No description provided for @formSectionOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get formSectionOwner;

  /// No description provided for @formSectionRemarks.
  ///
  /// In en, this message translates to:
  /// **'Internal remarks'**
  String get formSectionRemarks;

  /// No description provided for @formSectionMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get formSectionMedia;

  /// No description provided for @formFieldPropertyName.
  ///
  /// In en, this message translates to:
  /// **'Property name'**
  String get formFieldPropertyName;

  /// No description provided for @formFieldPropertyNameHelp.
  ///
  /// In en, this message translates to:
  /// **'Shown on cards and reports'**
  String get formFieldPropertyNameHelp;

  /// No description provided for @formFieldProjectName.
  ///
  /// In en, this message translates to:
  /// **'Project name'**
  String get formFieldProjectName;

  /// No description provided for @formFieldStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get formFieldStatus;

  /// No description provided for @formFieldVillage.
  ///
  /// In en, this message translates to:
  /// **'Village or area'**
  String get formFieldVillage;

  /// No description provided for @formFieldTaluk.
  ///
  /// In en, this message translates to:
  /// **'Taluk'**
  String get formFieldTaluk;

  /// No description provided for @formFieldDistrict.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get formFieldDistrict;

  /// No description provided for @formFieldPincode.
  ///
  /// In en, this message translates to:
  /// **'Pincode'**
  String get formFieldPincode;

  /// No description provided for @formFieldPincodeHelp.
  ///
  /// In en, this message translates to:
  /// **'6 digits'**
  String get formFieldPincodeHelp;

  /// No description provided for @formFieldSurvey.
  ///
  /// In en, this message translates to:
  /// **'Survey number'**
  String get formFieldSurvey;

  /// No description provided for @formFieldGps.
  ///
  /// In en, this message translates to:
  /// **'GPS location'**
  String get formFieldGps;

  /// No description provided for @formFieldGpsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Not captured'**
  String get formFieldGpsPlaceholder;

  /// No description provided for @formUseCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Use current location'**
  String get formUseCurrentLocation;

  /// No description provided for @formLocationCaptured.
  ///
  /// In en, this message translates to:
  /// **'Location captured'**
  String get formLocationCaptured;

  /// No description provided for @formPrimaryUnit.
  ///
  /// In en, this message translates to:
  /// **'Primary unit'**
  String get formPrimaryUnit;

  /// No description provided for @formAreaHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter the area in the primary unit.'**
  String get formAreaHelp;

  /// No description provided for @formConvertedUnits.
  ///
  /// In en, this message translates to:
  /// **'Converted units'**
  String get formConvertedUnits;

  /// No description provided for @formConversionFormula.
  ///
  /// In en, this message translates to:
  /// **'1 acre = 100 cents · 1 cent = 435.6 sq.ft · 1 ground = 2,400 sq.ft'**
  String get formConversionFormula;

  /// No description provided for @formFieldFacing.
  ///
  /// In en, this message translates to:
  /// **'Facing'**
  String get formFieldFacing;

  /// No description provided for @formFieldDimensions.
  ///
  /// In en, this message translates to:
  /// **'Dimensions'**
  String get formFieldDimensions;

  /// No description provided for @formFieldDimensionsHelp.
  ///
  /// In en, this message translates to:
  /// **'For example 40 x 60 ft'**
  String get formFieldDimensionsHelp;

  /// No description provided for @formFieldBuiltUpArea.
  ///
  /// In en, this message translates to:
  /// **'Built-up area'**
  String get formFieldBuiltUpArea;

  /// No description provided for @formFieldSuperBuiltUpArea.
  ///
  /// In en, this message translates to:
  /// **'Super built-up area'**
  String get formFieldSuperBuiltUpArea;

  /// No description provided for @formFieldCarpetArea.
  ///
  /// In en, this message translates to:
  /// **'Carpet area'**
  String get formFieldCarpetArea;

  /// No description provided for @formFieldLandArea.
  ///
  /// In en, this message translates to:
  /// **'Land area'**
  String get formFieldLandArea;

  /// No description provided for @formFieldFrontage.
  ///
  /// In en, this message translates to:
  /// **'Frontage'**
  String get formFieldFrontage;

  /// No description provided for @formFieldBedrooms.
  ///
  /// In en, this message translates to:
  /// **'Bedrooms'**
  String get formFieldBedrooms;

  /// No description provided for @formFieldBathrooms.
  ///
  /// In en, this message translates to:
  /// **'Bathrooms'**
  String get formFieldBathrooms;

  /// No description provided for @formFieldFloors.
  ///
  /// In en, this message translates to:
  /// **'Floors'**
  String get formFieldFloors;

  /// No description provided for @formFieldFloor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get formFieldFloor;

  /// No description provided for @formFieldTotalFloors.
  ///
  /// In en, this message translates to:
  /// **'Total floors'**
  String get formFieldTotalFloors;

  /// No description provided for @formFieldBuildingAge.
  ///
  /// In en, this message translates to:
  /// **'Age of building'**
  String get formFieldBuildingAge;

  /// No description provided for @formFieldParking.
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get formFieldParking;

  /// No description provided for @formFieldFurnishing.
  ///
  /// In en, this message translates to:
  /// **'Furnishing'**
  String get formFieldFurnishing;

  /// No description provided for @formFieldPreferredTenant.
  ///
  /// In en, this message translates to:
  /// **'Preferred tenant'**
  String get formFieldPreferredTenant;

  /// No description provided for @formFieldCommercialType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get formFieldCommercialType;

  /// No description provided for @formFieldMonthlyRent.
  ///
  /// In en, this message translates to:
  /// **'Monthly rent'**
  String get formFieldMonthlyRent;

  /// No description provided for @formFieldSecurityDeposit.
  ///
  /// In en, this message translates to:
  /// **'Security deposit'**
  String get formFieldSecurityDeposit;

  /// No description provided for @formFieldMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get formFieldMaintenance;

  /// No description provided for @formFieldMaintenanceHelp.
  ///
  /// In en, this message translates to:
  /// **'Per month'**
  String get formFieldMaintenanceHelp;

  /// No description provided for @formFieldExpectedRent.
  ///
  /// In en, this message translates to:
  /// **'Expected rent'**
  String get formFieldExpectedRent;

  /// No description provided for @formFieldExpectedRentHelp.
  ///
  /// In en, this message translates to:
  /// **'Optional, per month'**
  String get formFieldExpectedRentHelp;

  /// No description provided for @formFieldPricePerCent.
  ///
  /// In en, this message translates to:
  /// **'Price per cent'**
  String get formFieldPricePerCent;

  /// No description provided for @formFieldPricePerSqft.
  ///
  /// In en, this message translates to:
  /// **'Price per sq.ft'**
  String get formFieldPricePerSqft;

  /// No description provided for @formEnterPriceAndArea.
  ///
  /// In en, this message translates to:
  /// **'Enter price and area'**
  String get formEnterPriceAndArea;

  /// No description provided for @formCalculatedReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Calculated. Read only.'**
  String get formCalculatedReadOnly;

  /// No description provided for @formFieldBrokeragePct.
  ///
  /// In en, this message translates to:
  /// **'Brokerage'**
  String get formFieldBrokeragePct;

  /// No description provided for @formFieldBrokeragePctHelp.
  ///
  /// In en, this message translates to:
  /// **'Percentage of sale price'**
  String get formFieldBrokeragePctHelp;

  /// No description provided for @formFieldExpectedBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Expected brokerage'**
  String get formFieldExpectedBrokerage;

  /// No description provided for @formEnterPriceAndBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Enter price and brokerage'**
  String get formEnterPriceAndBrokerage;

  /// No description provided for @formFieldAdvanceReceived.
  ///
  /// In en, this message translates to:
  /// **'Advance received'**
  String get formFieldAdvanceReceived;

  /// No description provided for @formFieldOwnerName.
  ///
  /// In en, this message translates to:
  /// **'Owner name'**
  String get formFieldOwnerName;

  /// No description provided for @formFieldOwnerPhone.
  ///
  /// In en, this message translates to:
  /// **'Owner phone'**
  String get formFieldOwnerPhone;

  /// No description provided for @formFieldAlternatePhone.
  ///
  /// In en, this message translates to:
  /// **'Alternate phone'**
  String get formFieldAlternatePhone;

  /// No description provided for @formFieldRemarks.
  ///
  /// In en, this message translates to:
  /// **'Remarks'**
  String get formFieldRemarks;

  /// No description provided for @formAddPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get formAddPhotos;

  /// No description provided for @formAddDocuments.
  ///
  /// In en, this message translates to:
  /// **'Add documents'**
  String get formAddDocuments;

  /// No description provided for @formMediaNote.
  ///
  /// In en, this message translates to:
  /// **'Photos and files are managed in the gallery.'**
  String get formMediaNote;

  /// No description provided for @formErrRequiredEnter.
  ///
  /// In en, this message translates to:
  /// **'Enter the {field}'**
  String formErrRequiredEnter(String field);

  /// No description provided for @formErrRequiredSelect.
  ///
  /// In en, this message translates to:
  /// **'Select the {field}'**
  String formErrRequiredSelect(String field);

  /// No description provided for @formErrPricePositive.
  ///
  /// In en, this message translates to:
  /// **'Price must be more than zero'**
  String get formErrPricePositive;

  /// No description provided for @formErrPincodeDigits.
  ///
  /// In en, this message translates to:
  /// **'Pincode must have 6 digits'**
  String get formErrPincodeDigits;

  /// No description provided for @formErrPhoneDigits.
  ///
  /// In en, this message translates to:
  /// **'Phone number must have 10 digits'**
  String get formErrPhoneDigits;

  /// No description provided for @formErrNegAboveAsking.
  ///
  /// In en, this message translates to:
  /// **'Negotiation price cannot exceed asking price'**
  String get formErrNegAboveAsking;

  /// No description provided for @unitSqftShort.
  ///
  /// In en, this message translates to:
  /// **'sq.ft'**
  String get unitSqftShort;

  /// No description provided for @unitCentsShort.
  ///
  /// In en, this message translates to:
  /// **'cents'**
  String get unitCentsShort;

  /// No description provided for @unitFtShort.
  ///
  /// In en, this message translates to:
  /// **'ft'**
  String get unitFtShort;

  /// No description provided for @unitYearsShort.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get unitYearsShort;

  /// No description provided for @unitPerCent.
  ///
  /// In en, this message translates to:
  /// **'{price} per cent'**
  String unitPerCent(String price);

  /// No description provided for @unitPerSqft.
  ///
  /// In en, this message translates to:
  /// **'{price} per sq.ft'**
  String unitPerSqft(String price);

  /// No description provided for @unitRentPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Rent per month'**
  String get unitRentPerMonth;

  /// No description provided for @facingEast.
  ///
  /// In en, this message translates to:
  /// **'East'**
  String get facingEast;

  /// No description provided for @facingWest.
  ///
  /// In en, this message translates to:
  /// **'West'**
  String get facingWest;

  /// No description provided for @facingNorth.
  ///
  /// In en, this message translates to:
  /// **'North'**
  String get facingNorth;

  /// No description provided for @facingSouth.
  ///
  /// In en, this message translates to:
  /// **'South'**
  String get facingSouth;

  /// No description provided for @optFiveOrMore.
  ///
  /// In en, this message translates to:
  /// **'5 or more'**
  String get optFiveOrMore;

  /// No description provided for @optParkingNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get optParkingNone;

  /// No description provided for @optParkingBike.
  ///
  /// In en, this message translates to:
  /// **'Bike'**
  String get optParkingBike;

  /// No description provided for @optParkingCar.
  ///
  /// In en, this message translates to:
  /// **'Car'**
  String get optParkingCar;

  /// No description provided for @optParkingBoth.
  ///
  /// In en, this message translates to:
  /// **'Bike and car'**
  String get optParkingBoth;

  /// No description provided for @optFurnUnfurnished.
  ///
  /// In en, this message translates to:
  /// **'Unfurnished'**
  String get optFurnUnfurnished;

  /// No description provided for @optFurnSemi.
  ///
  /// In en, this message translates to:
  /// **'Semi-furnished'**
  String get optFurnSemi;

  /// No description provided for @optFurnFull.
  ///
  /// In en, this message translates to:
  /// **'Furnished'**
  String get optFurnFull;

  /// No description provided for @optTenantFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get optTenantFamily;

  /// No description provided for @optTenantBachelors.
  ///
  /// In en, this message translates to:
  /// **'Bachelors'**
  String get optTenantBachelors;

  /// No description provided for @optTenantAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get optTenantAny;

  /// No description provided for @optCommShop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get optCommShop;

  /// No description provided for @optCommOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get optCommOffice;

  /// No description provided for @optCommWarehouse.
  ///
  /// In en, this message translates to:
  /// **'Warehouse'**
  String get optCommWarehouse;

  /// No description provided for @optCommShowroom.
  ///
  /// In en, this message translates to:
  /// **'Showroom'**
  String get optCommShowroom;

  /// No description provided for @facRoadAccess.
  ///
  /// In en, this message translates to:
  /// **'Road access'**
  String get facRoadAccess;

  /// No description provided for @facElectricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get facElectricity;

  /// No description provided for @facWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get facWater;

  /// No description provided for @facBorewell.
  ///
  /// In en, this message translates to:
  /// **'Borewell'**
  String get facBorewell;

  /// No description provided for @facDrainage.
  ///
  /// In en, this message translates to:
  /// **'Drainage'**
  String get facDrainage;

  /// No description provided for @facFencing.
  ///
  /// In en, this message translates to:
  /// **'Fencing'**
  String get facFencing;

  /// No description provided for @facCompoundWall.
  ///
  /// In en, this message translates to:
  /// **'Compound wall'**
  String get facCompoundWall;

  /// No description provided for @docPatta.
  ///
  /// In en, this message translates to:
  /// **'Patta'**
  String get docPatta;

  /// No description provided for @docChitta.
  ///
  /// In en, this message translates to:
  /// **'Chitta'**
  String get docChitta;

  /// No description provided for @docAdangal.
  ///
  /// In en, this message translates to:
  /// **'Adangal'**
  String get docAdangal;

  /// No description provided for @docEc.
  ///
  /// In en, this message translates to:
  /// **'Encumbrance certificate (EC)'**
  String get docEc;

  /// No description provided for @docFmb.
  ///
  /// In en, this message translates to:
  /// **'FMB sketch'**
  String get docFmb;

  /// No description provided for @docParent.
  ///
  /// In en, this message translates to:
  /// **'Parent document'**
  String get docParent;

  /// No description provided for @docSaleDeed.
  ///
  /// In en, this message translates to:
  /// **'Sale deed'**
  String get docSaleDeed;

  /// No description provided for @docApprovals.
  ///
  /// In en, this message translates to:
  /// **'Approvals'**
  String get docApprovals;

  /// No description provided for @placeholderScreenBody.
  ///
  /// In en, this message translates to:
  /// **'{screen} screen is coming in a later stage.'**
  String placeholderScreenBody(String screen);

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @featureComingInStage.
  ///
  /// In en, this message translates to:
  /// **'{feature} is coming in a later stage.'**
  String featureComingInStage(String feature);

  /// No description provided for @distCoimbatore.
  ///
  /// In en, this message translates to:
  /// **'Coimbatore'**
  String get distCoimbatore;

  /// No description provided for @distErode.
  ///
  /// In en, this message translates to:
  /// **'Erode'**
  String get distErode;

  /// No description provided for @distSalem.
  ///
  /// In en, this message translates to:
  /// **'Salem'**
  String get distSalem;

  /// No description provided for @distTiruppur.
  ///
  /// In en, this message translates to:
  /// **'Tiruppur'**
  String get distTiruppur;

  /// No description provided for @distMadurai.
  ///
  /// In en, this message translates to:
  /// **'Madurai'**
  String get distMadurai;

  /// No description provided for @mediaTitle.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get mediaTitle;

  /// No description provided for @mediaTabPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos {count}'**
  String mediaTabPhotos(int count);

  /// No description provided for @mediaTabVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos {count}'**
  String mediaTabVideos(int count);

  /// No description provided for @mediaTabDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents {count}'**
  String mediaTabDocuments(int count);

  /// No description provided for @mediaAdd.
  ///
  /// In en, this message translates to:
  /// **'Add media'**
  String get mediaAdd;

  /// No description provided for @mediaCoverChip.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get mediaCoverChip;

  /// No description provided for @mediaMissingBadge.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get mediaMissingBadge;

  /// No description provided for @mediaFileMissingChip.
  ///
  /// In en, this message translates to:
  /// **'File missing'**
  String get mediaFileMissingChip;

  /// No description provided for @mediaLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load media. Check storage access and try again.'**
  String get mediaLoadError;

  /// No description provided for @mediaEmpty.
  ///
  /// In en, this message translates to:
  /// **'No media yet. Add photos, videos or documents.'**
  String get mediaEmpty;

  /// No description provided for @mediaPermissionMsg.
  ///
  /// In en, this message translates to:
  /// **'Allow access to photos and files to view media for this property.'**
  String get mediaPermissionMsg;

  /// No description provided for @mediaOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get mediaOpenSettings;

  /// No description provided for @mediaLowStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Storage almost full'**
  String get mediaLowStorageTitle;

  /// No description provided for @mediaLowStorageBody.
  ///
  /// In en, this message translates to:
  /// **'{mb} MB left. Videos may fail to save.'**
  String mediaLowStorageBody(int mb);

  /// No description provided for @mediaManageStorage.
  ///
  /// In en, this message translates to:
  /// **'Manage storage'**
  String get mediaManageStorage;

  /// No description provided for @mediaMissingBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file is missing} other{{count} files are missing}}'**
  String mediaMissingBannerTitle(int count);

  /// No description provided for @mediaMissingBannerBody.
  ///
  /// In en, this message translates to:
  /// **'They were moved or deleted outside MY HOME.'**
  String get mediaMissingBannerBody;

  /// No description provided for @mediaReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get mediaReview;

  /// No description provided for @mediaUploadingTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Adding 1 item} other{Adding {count} items}}'**
  String mediaUploadingTitle(int count);

  /// No description provided for @mediaUploadingPct.
  ///
  /// In en, this message translates to:
  /// **'{pct}% complete'**
  String mediaUploadingPct(int pct);

  /// No description provided for @mediaItemsAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item added} other{{count} items added}}'**
  String mediaItemsAdded(int count);

  /// No description provided for @mediaUploadCancelled.
  ///
  /// In en, this message translates to:
  /// **'Upload cancelled'**
  String get mediaUploadCancelled;

  /// No description provided for @mediaViewerCounter.
  ///
  /// In en, this message translates to:
  /// **'{current} / {total}'**
  String mediaViewerCounter(int current, int total);

  /// No description provided for @mediaPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get mediaPrevious;

  /// No description provided for @mediaNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get mediaNext;

  /// No description provided for @mediaSetAsCover.
  ///
  /// In en, this message translates to:
  /// **'Set as cover'**
  String get mediaSetAsCover;

  /// No description provided for @mediaAlreadyCover.
  ///
  /// In en, this message translates to:
  /// **'Already the cover photo'**
  String get mediaAlreadyCover;

  /// No description provided for @mediaCoverUpdated.
  ///
  /// In en, this message translates to:
  /// **'Cover photo updated'**
  String get mediaCoverUpdated;

  /// No description provided for @mediaDeletePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String mediaDeletePhotoTitle(String name);

  /// No description provided for @mediaDeletePhotoBody.
  ///
  /// In en, this message translates to:
  /// **'This photo will be removed from {code} and from this phone. This cannot be undone.'**
  String mediaDeletePhotoBody(String code);

  /// No description provided for @mediaDeletePhotoConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete photo'**
  String get mediaDeletePhotoConfirm;

  /// No description provided for @mediaItemDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} deleted'**
  String mediaItemDeleted(String name);

  /// No description provided for @mediaDeleteVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String mediaDeleteVideoTitle(String name);

  /// No description provided for @mediaDeleteVideoBody.
  ///
  /// In en, this message translates to:
  /// **'This video will be removed from {code} and from this phone. This cannot be undone.'**
  String mediaDeleteVideoBody(String code);

  /// No description provided for @mediaDeleteVideoConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete video'**
  String get mediaDeleteVideoConfirm;

  /// No description provided for @mediaPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get mediaPlay;

  /// No description provided for @mediaPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get mediaPause;

  /// No description provided for @mediaRewind10.
  ///
  /// In en, this message translates to:
  /// **'Back 10 seconds'**
  String get mediaRewind10;

  /// No description provided for @mediaForward10.
  ///
  /// In en, this message translates to:
  /// **'Forward 10 seconds'**
  String get mediaForward10;

  /// No description provided for @mediaSeek.
  ///
  /// In en, this message translates to:
  /// **'Seek'**
  String get mediaSeek;

  /// No description provided for @mediaSrcTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get mediaSrcTakePhoto;

  /// No description provided for @mediaSrcChooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get mediaSrcChooseGallery;

  /// No description provided for @mediaSrcRecordVideo.
  ///
  /// In en, this message translates to:
  /// **'Record video'**
  String get mediaSrcRecordVideo;

  /// No description provided for @mediaSrcChooseVideo.
  ///
  /// In en, this message translates to:
  /// **'Choose video'**
  String get mediaSrcChooseVideo;

  /// No description provided for @mediaSrcAttachPdf.
  ///
  /// In en, this message translates to:
  /// **'Attach PDF'**
  String get mediaSrcAttachPdf;

  /// No description provided for @mediaPermSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera and photo access is off'**
  String get mediaPermSheetTitle;

  /// No description provided for @mediaPermSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Allow access in Android settings to {action}.'**
  String mediaPermSheetBody(String action);

  /// No description provided for @mediaNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get mediaNotNow;

  /// No description provided for @mediaLowSpaceVideoErr.
  ///
  /// In en, this message translates to:
  /// **'Not enough space to save a video. Free up space first.'**
  String get mediaLowSpaceVideoErr;

  /// No description provided for @mediaLargeVideoWarn.
  ///
  /// In en, this message translates to:
  /// **'Video is larger than 200 MB ({mb} MB) and may take extra storage.'**
  String mediaLargeVideoWarn(int mb);

  /// No description provided for @mediaFileNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'File not found'**
  String get mediaFileNotFoundTitle;

  /// No description provided for @mediaFileNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'{name} is no longer on this phone. It may have been moved or deleted.'**
  String mediaFileNotFoundBody(String name);

  /// No description provided for @mediaLocateFile.
  ///
  /// In en, this message translates to:
  /// **'Locate file'**
  String get mediaLocateFile;

  /// No description provided for @mediaRemoveFromRecord.
  ///
  /// In en, this message translates to:
  /// **'Remove from record'**
  String get mediaRemoveFromRecord;

  /// No description provided for @mediaRemovePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String mediaRemovePhotoTitle(String name);

  /// No description provided for @mediaRemovePhotoBody.
  ///
  /// In en, this message translates to:
  /// **'The record for this file will be removed from {code}. This cannot be undone.'**
  String mediaRemovePhotoBody(String code);

  /// No description provided for @mediaRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove file'**
  String get mediaRemoveConfirm;

  /// No description provided for @mediaItemRemoved.
  ///
  /// In en, this message translates to:
  /// **'{name} removed'**
  String mediaItemRemoved(String name);

  /// No description provided for @mediaFileRelinked.
  ///
  /// In en, this message translates to:
  /// **'{name} linked'**
  String mediaFileRelinked(String name);

  /// No description provided for @mediaPdfMissingNotice.
  ///
  /// In en, this message translates to:
  /// **'{name} was not found on this phone'**
  String mediaPdfMissingNotice(String name);

  /// No description provided for @mediaOpensPdfNotice.
  ///
  /// In en, this message translates to:
  /// **'Opens {name} in your PDF app'**
  String mediaOpensPdfNotice(String name);

  /// No description provided for @mediaShareNotice.
  ///
  /// In en, this message translates to:
  /// **'Share sheet shows {name} before sending'**
  String mediaShareNotice(String name);

  /// No description provided for @mediaSavePropertyFirst.
  ///
  /// In en, this message translates to:
  /// **'Save the property first to open the media gallery.'**
  String get mediaSavePropertyFirst;

  /// No description provided for @mediaPdfBadge.
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get mediaPdfBadge;

  /// No description provided for @mediaPickerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not import selected media. Please try again.'**
  String get mediaPickerFailed;

  /// No description provided for @contactsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contactsTitle;

  /// No description provided for @contactsOwnersTab.
  ///
  /// In en, this message translates to:
  /// **'Owners'**
  String get contactsOwnersTab;

  /// No description provided for @contactsAddCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add customer'**
  String get contactsAddCustomer;

  /// No description provided for @contactsAddOwner.
  ///
  /// In en, this message translates to:
  /// **'Add owner'**
  String get contactsAddOwner;

  /// No description provided for @contactsEditCustomer.
  ///
  /// In en, this message translates to:
  /// **'Edit customer'**
  String get contactsEditCustomer;

  /// No description provided for @contactsEditOwner.
  ///
  /// In en, this message translates to:
  /// **'Edit owner'**
  String get contactsEditOwner;

  /// No description provided for @contactsSaveCustomer.
  ///
  /// In en, this message translates to:
  /// **'Save customer'**
  String get contactsSaveCustomer;

  /// No description provided for @contactsSaveOwner.
  ///
  /// In en, this message translates to:
  /// **'Save owner'**
  String get contactsSaveOwner;

  /// No description provided for @contactsCustomerSingular.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get contactsCustomerSingular;

  /// No description provided for @contactsOwnerSingular.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get contactsOwnerSingular;

  /// No description provided for @contactsDefaultCustomer.
  ///
  /// In en, this message translates to:
  /// **'this customer'**
  String get contactsDefaultCustomer;

  /// No description provided for @contactsDefaultOwner.
  ///
  /// In en, this message translates to:
  /// **'this owner'**
  String get contactsDefaultOwner;

  /// No description provided for @contactsSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get contactsSaved;

  /// No description provided for @contactsLoadCustomersError.
  ///
  /// In en, this message translates to:
  /// **'Could not load customers. Check storage access and try again.'**
  String get contactsLoadCustomersError;

  /// No description provided for @contactsLoadOwnersError.
  ///
  /// In en, this message translates to:
  /// **'Could not load owners. Check storage access and try again.'**
  String get contactsLoadOwnersError;

  /// No description provided for @contactsEmptyCustomers.
  ///
  /// In en, this message translates to:
  /// **'No customers yet. Add your first customer to get started.'**
  String get contactsEmptyCustomers;

  /// No description provided for @contactsEmptyOwners.
  ///
  /// In en, this message translates to:
  /// **'No owners yet. Add your first owner to get started.'**
  String get contactsEmptyOwners;

  /// No description provided for @contactsMatchesCountChip.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 match} other{{count} matches}}'**
  String contactsMatchesCountChip(int count);

  /// No description provided for @contactsOwnerPropsChip.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 property} other{{count} properties}}'**
  String contactsOwnerPropsChip(int count);

  /// No description provided for @contactsOwnerPropertiesHeader.
  ///
  /// In en, this message translates to:
  /// **'Properties ({count})'**
  String contactsOwnerPropertiesHeader(int count);

  /// No description provided for @customerLookingTo.
  ///
  /// In en, this message translates to:
  /// **'Looking to'**
  String get customerLookingTo;

  /// No description provided for @customerBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get customerBuy;

  /// No description provided for @customerRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get customerRent;

  /// No description provided for @customerBuyLong.
  ///
  /// In en, this message translates to:
  /// **'Buy a property'**
  String get customerBuyLong;

  /// No description provided for @customerRentLong.
  ///
  /// In en, this message translates to:
  /// **'Rent a property'**
  String get customerRentLong;

  /// No description provided for @customerLastContact.
  ///
  /// In en, this message translates to:
  /// **'Last contact'**
  String get customerLastContact;

  /// No description provided for @customerPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get customerPlace;

  /// No description provided for @customerPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get customerPhone;

  /// No description provided for @customerAlternate.
  ///
  /// In en, this message translates to:
  /// **'Alternate'**
  String get customerAlternate;

  /// No description provided for @customerNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get customerNotes;

  /// No description provided for @customerTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get customerTabOverview;

  /// No description provided for @customerTabRequirements.
  ///
  /// In en, this message translates to:
  /// **'Requirements'**
  String get customerTabRequirements;

  /// No description provided for @customerTabMatches.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get customerTabMatches;

  /// No description provided for @customerBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get customerBudget;

  /// No description provided for @customerRentBudget.
  ///
  /// In en, this message translates to:
  /// **'Rent budget'**
  String get customerRentBudget;

  /// No description provided for @customerPreferredVillages.
  ///
  /// In en, this message translates to:
  /// **'Preferred villages'**
  String get customerPreferredVillages;

  /// No description provided for @customerSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get customerSize;

  /// No description provided for @customerBudgetRange.
  ///
  /// In en, this message translates to:
  /// **'{min} to {max}'**
  String customerBudgetRange(String min, String max);

  /// No description provided for @customerSizeSqftRange.
  ///
  /// In en, this message translates to:
  /// **'{min} to {max} sq.ft'**
  String customerSizeSqftRange(String min, String max);

  /// No description provided for @customerSizeAcresRange.
  ///
  /// In en, this message translates to:
  /// **'{min} to {max} acres'**
  String customerSizeAcresRange(String min, String max);

  /// No description provided for @customerMatchesBestFirst.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 match, best first} other{{count} matches, best first}}'**
  String customerMatchesBestFirst(int count);

  /// No description provided for @customerNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches yet. Add properties that fit this requirement.'**
  String get customerNoMatches;

  /// No description provided for @customerFullMatch.
  ///
  /// In en, this message translates to:
  /// **'Full match'**
  String get customerFullMatch;

  /// No description provided for @customerPartialMatch.
  ///
  /// In en, this message translates to:
  /// **'Partial match'**
  String get customerPartialMatch;

  /// No description provided for @matchReasonCategory.
  ///
  /// In en, this message translates to:
  /// **'Category match'**
  String get matchReasonCategory;

  /// No description provided for @matchReasonBudgetExact.
  ///
  /// In en, this message translates to:
  /// **'Budget fits'**
  String get matchReasonBudgetExact;

  /// No description provided for @matchReasonBudgetNear.
  ///
  /// In en, this message translates to:
  /// **'Slightly outside budget'**
  String get matchReasonBudgetNear;

  /// No description provided for @matchReasonVillage.
  ///
  /// In en, this message translates to:
  /// **'Preferred village'**
  String get matchReasonVillage;

  /// No description provided for @matchReasonDistrict.
  ///
  /// In en, this message translates to:
  /// **'Same district'**
  String get matchReasonDistrict;

  /// No description provided for @matchReasonSizeExact.
  ///
  /// In en, this message translates to:
  /// **'Size fits'**
  String get matchReasonSizeExact;

  /// No description provided for @matchReasonSizeDiff.
  ///
  /// In en, this message translates to:
  /// **'Size differs'**
  String get matchReasonSizeDiff;

  /// No description provided for @weightsButton.
  ///
  /// In en, this message translates to:
  /// **'Weights'**
  String get weightsButton;

  /// No description provided for @weightsSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Matching weights'**
  String get weightsSheetTitle;

  /// No description provided for @weightsSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Weights are normalised to 100%.'**
  String get weightsSheetSubtitle;

  /// No description provided for @weightsLabelCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get weightsLabelCategory;

  /// No description provided for @weightsLabelBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get weightsLabelBudget;

  /// No description provided for @weightsLabelLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get weightsLabelLocation;

  /// No description provided for @weightsLabelSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get weightsLabelSize;

  /// No description provided for @weightsSave.
  ///
  /// In en, this message translates to:
  /// **'Save weights'**
  String get weightsSave;

  /// No description provided for @weightsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get weightsReset;

  /// No description provided for @weightsSaved.
  ///
  /// In en, this message translates to:
  /// **'Matching weights saved'**
  String get weightsSaved;

  /// No description provided for @weightsErrorZero.
  ///
  /// In en, this message translates to:
  /// **'Set at least one weight above zero'**
  String get weightsErrorZero;

  /// No description provided for @callingCustomerNotice.
  ///
  /// In en, this message translates to:
  /// **'Calling {name}'**
  String callingCustomerNotice(String name);

  /// No description provided for @openingWhatsAppChatNotice.
  ///
  /// In en, this message translates to:
  /// **'Opening WhatsApp chat with {name}'**
  String openingWhatsAppChatNotice(String name);

  /// No description provided for @contactSecContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactSecContact;

  /// No description provided for @contactSecRequirement.
  ///
  /// In en, this message translates to:
  /// **'Requirement'**
  String get contactSecRequirement;

  /// No description provided for @contactSecAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get contactSecAddress;

  /// No description provided for @contactFieldFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get contactFieldFullName;

  /// No description provided for @contactFieldMinBudget.
  ///
  /// In en, this message translates to:
  /// **'Minimum budget'**
  String get contactFieldMinBudget;

  /// No description provided for @contactFieldMaxBudget.
  ///
  /// In en, this message translates to:
  /// **'Maximum budget'**
  String get contactFieldMaxBudget;

  /// No description provided for @contactFieldVillagesHelp.
  ///
  /// In en, this message translates to:
  /// **'Separate with commas'**
  String get contactFieldVillagesHelp;

  /// No description provided for @contactFieldPhoneHelp.
  ///
  /// In en, this message translates to:
  /// **'10 digits'**
  String get contactFieldPhoneHelp;

  /// No description provided for @contactErrMaxBudget.
  ///
  /// In en, this message translates to:
  /// **'Maximum budget must be at least the minimum'**
  String get contactErrMaxBudget;

  /// No description provided for @contactRentPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price} per month'**
  String contactRentPerMonth(String price);

  /// No description provided for @sortAreaLargeSmall.
  ///
  /// In en, this message translates to:
  /// **'Area: large to small'**
  String get sortAreaLargeSmall;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Code, village, district or category'**
  String get searchHint;

  /// No description provided for @searchSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Search properties'**
  String get searchSemanticLabel;

  /// No description provided for @searchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get searchClear;

  /// No description provided for @searchFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get searchFilters;

  /// No description provided for @searchRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get searchRecentTitle;

  /// No description provided for @searchClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get searchClearAll;

  /// No description provided for @searchNoRecent.
  ///
  /// In en, this message translates to:
  /// **'No recent searches. Search by code, village or district.'**
  String get searchNoRecent;

  /// No description provided for @searchSavedRecent.
  ///
  /// In en, this message translates to:
  /// **'Search saved to recent'**
  String get searchSavedRecent;

  /// No description provided for @searchRemoveRecent.
  ///
  /// In en, this message translates to:
  /// **'Remove {query}'**
  String searchRemoveRecent(String query);

  /// No description provided for @searchResultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result} other{{count} results}}'**
  String searchResultsCount(int count);

  /// No description provided for @searchSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get searchSearching;

  /// No description provided for @searchError.
  ///
  /// In en, this message translates to:
  /// **'Could not search properties. Check storage access and try again.'**
  String get searchError;

  /// No description provided for @searchNoMatchesQuery.
  ///
  /// In en, this message translates to:
  /// **'No properties match \"{query}\". Try fewer filters.'**
  String searchNoMatchesQuery(String query);

  /// No description provided for @searchNoMatchesFilters.
  ///
  /// In en, this message translates to:
  /// **'No properties match these filters. Try fewer filters.'**
  String get searchNoMatchesFilters;

  /// No description provided for @searchClearFiltersBtn.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get searchClearFiltersBtn;

  /// No description provided for @searchSelectCompareAria.
  ///
  /// In en, this message translates to:
  /// **'Select {code} to compare'**
  String searchSelectCompareAria(String code);

  /// No description provided for @searchCompareHintMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum of 5 reached'**
  String get searchCompareHintMax;

  /// No description provided for @searchCompareHintUpTo5.
  ///
  /// In en, this message translates to:
  /// **'Up to 5 can be compared'**
  String get searchCompareHintUpTo5;

  /// No description provided for @searchCompareLimitMsg.
  ///
  /// In en, this message translates to:
  /// **'You can compare up to 5 properties. Remove one to add another.'**
  String get searchCompareLimitMsg;

  /// No description provided for @searchCompareMinMsg.
  ///
  /// In en, this message translates to:
  /// **'At least 2 properties are needed to compare'**
  String get searchCompareMinMsg;

  /// No description provided for @filterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get filterReset;

  /// No description provided for @filterDistrict.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get filterDistrict;

  /// No description provided for @filterPriceRange.
  ///
  /// In en, this message translates to:
  /// **'Price range'**
  String get filterPriceRange;

  /// No description provided for @filterMinHint.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get filterMinHint;

  /// No description provided for @filterMaxHint.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get filterMaxHint;

  /// No description provided for @filterMinPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum price'**
  String get filterMinPriceLabel;

  /// No description provided for @filterMaxPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Maximum price'**
  String get filterMaxPriceLabel;

  /// No description provided for @filterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get filterAny;

  /// No description provided for @filterPriceHelperEmpty.
  ///
  /// In en, this message translates to:
  /// **'Leave empty for any price.'**
  String get filterPriceHelperEmpty;

  /// No description provided for @filterShowResults.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Show 1 result} other{Show {count} results}}'**
  String filterShowResults(int count);

  /// No description provided for @compareTitleCount.
  ///
  /// In en, this message translates to:
  /// **'Compare ({count})'**
  String compareTitleCount(int count);

  /// No description provided for @compareBestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Highlighted cell is the best value in that row.'**
  String get compareBestSubtitle;

  /// No description provided for @compareBestTag.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get compareBestTag;

  /// No description provided for @compareRowPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get compareRowPhoto;

  /// No description provided for @compareRowAskingPrice.
  ///
  /// In en, this message translates to:
  /// **'Asking price'**
  String get compareRowAskingPrice;

  /// No description provided for @compareRowPricePerSqft.
  ///
  /// In en, this message translates to:
  /// **'Price per sq.ft'**
  String get compareRowPricePerSqft;

  /// No description provided for @compareRowArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get compareRowArea;

  /// No description provided for @compareRowCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get compareRowCategory;

  /// No description provided for @compareRowLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get compareRowLocation;

  /// No description provided for @compareRowStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get compareRowStatus;

  /// No description provided for @compareRowVerifiedDocs.
  ///
  /// In en, this message translates to:
  /// **'Verified documents'**
  String get compareRowVerifiedDocs;

  /// No description provided for @compareDocsOfEight.
  ///
  /// In en, this message translates to:
  /// **'{count} of 8'**
  String compareDocsOfEight(int count);

  /// No description provided for @compareRowFacing.
  ///
  /// In en, this message translates to:
  /// **'Facing'**
  String get compareRowFacing;

  /// No description provided for @compareAddAnother.
  ///
  /// In en, this message translates to:
  /// **'Add another'**
  String get compareAddAnother;

  /// No description provided for @compareExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get compareExportPdf;

  /// No description provided for @comparePdfComingNotice.
  ///
  /// In en, this message translates to:
  /// **'PDF wizard opens with Comparison selected (Batch 7)'**
  String get comparePdfComingNotice;

  /// No description provided for @pdfStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of 4 · {label}'**
  String pdfStepSubtitle(int step, String label);

  /// No description provided for @pdfStepType.
  ///
  /// In en, this message translates to:
  /// **'Report type'**
  String get pdfStepType;

  /// No description provided for @pdfStepFields.
  ///
  /// In en, this message translates to:
  /// **'Fields'**
  String get pdfStepFields;

  /// No description provided for @pdfStepPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get pdfStepPhotos;

  /// No description provided for @pdfStepPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get pdfStepPreview;

  /// No description provided for @pdfFromProperty.
  ///
  /// In en, this message translates to:
  /// **'From {code} · {name}'**
  String pdfFromProperty(String code, String name);

  /// No description provided for @pdfFromCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare screen · {count} properties'**
  String pdfFromCompare(int count);

  /// No description provided for @pdfTypeSingleTitle.
  ///
  /// In en, this message translates to:
  /// **'Single property'**
  String get pdfTypeSingleTitle;

  /// No description provided for @pdfTypeSingleDesc.
  ///
  /// In en, this message translates to:
  /// **'Details and photos for one property, for a customer.'**
  String get pdfTypeSingleDesc;

  /// No description provided for @pdfTypeCompareTitle.
  ///
  /// In en, this message translates to:
  /// **'Comparison'**
  String get pdfTypeCompareTitle;

  /// No description provided for @pdfTypeCompareDesc.
  ///
  /// In en, this message translates to:
  /// **'Side-by-side table of 2 to 5 properties, for a customer.'**
  String get pdfTypeCompareDesc;

  /// No description provided for @pdfTypeBrochureTitle.
  ///
  /// In en, this message translates to:
  /// **'Brochure'**
  String get pdfTypeBrochureTitle;

  /// No description provided for @pdfTypeBrochureDesc.
  ///
  /// In en, this message translates to:
  /// **'One-page marketing sheet with a hero photo, for a customer.'**
  String get pdfTypeBrochureDesc;

  /// No description provided for @pdfTypeInternalTitle.
  ///
  /// In en, this message translates to:
  /// **'Internal'**
  String get pdfTypeInternalTitle;

  /// No description provided for @pdfTypeInternalDesc.
  ///
  /// In en, this message translates to:
  /// **'Full record with owner and remarks. Marked CONFIDENTIAL.'**
  String get pdfTypeInternalDesc;

  /// No description provided for @pdfConfidentialChip.
  ///
  /// In en, this message translates to:
  /// **'CONFIDENTIAL'**
  String get pdfConfidentialChip;

  /// No description provided for @pdfInternalTypeWarning.
  ///
  /// In en, this message translates to:
  /// **'Internal reports include owner contact and private remarks. Do not share them with customers.'**
  String get pdfInternalTypeWarning;

  /// No description provided for @pdfContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get pdfContinue;

  /// No description provided for @pdfIncludeInPdf.
  ///
  /// In en, this message translates to:
  /// **'Include in the PDF'**
  String get pdfIncludeInPdf;

  /// No description provided for @pdfRowsToShow.
  ///
  /// In en, this message translates to:
  /// **'Rows to show'**
  String get pdfRowsToShow;

  /// No description provided for @pdfPrivateFieldsHeading.
  ///
  /// In en, this message translates to:
  /// **'Private fields'**
  String get pdfPrivateFieldsHeading;

  /// No description provided for @pdfPrivateTag.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get pdfPrivateTag;

  /// No description provided for @pdfResetSafeDefaults.
  ///
  /// In en, this message translates to:
  /// **'Reset to safe defaults'**
  String get pdfResetSafeDefaults;

  /// No description provided for @pdfFieldNameAndCode.
  ///
  /// In en, this message translates to:
  /// **'Name and code'**
  String get pdfFieldNameAndCode;

  /// No description provided for @pdfFieldLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get pdfFieldLocation;

  /// No description provided for @pdfFieldArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get pdfFieldArea;

  /// No description provided for @pdfFieldAskingPrice.
  ///
  /// In en, this message translates to:
  /// **'Asking price'**
  String get pdfFieldAskingPrice;

  /// No description provided for @pdfFieldPricePerUnit.
  ///
  /// In en, this message translates to:
  /// **'Price per unit'**
  String get pdfFieldPricePerUnit;

  /// No description provided for @pdfFieldFacilities.
  ///
  /// In en, this message translates to:
  /// **'Facilities'**
  String get pdfFieldFacilities;

  /// No description provided for @pdfFieldDocuments.
  ///
  /// In en, this message translates to:
  /// **'Legal document status'**
  String get pdfFieldDocuments;

  /// No description provided for @pdfFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get pdfFieldDescription;

  /// No description provided for @pdfFieldOwnerContact.
  ///
  /// In en, this message translates to:
  /// **'Owner name and phone'**
  String get pdfFieldOwnerContact;

  /// No description provided for @pdfFieldRemarks.
  ///
  /// In en, this message translates to:
  /// **'Internal remarks'**
  String get pdfFieldRemarks;

  /// No description provided for @pdfFieldNegotiation.
  ///
  /// In en, this message translates to:
  /// **'Negotiation price'**
  String get pdfFieldNegotiation;

  /// No description provided for @pdfFieldBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Brokerage details'**
  String get pdfFieldBrokerage;

  /// No description provided for @pdfInternalConfidentialNote.
  ///
  /// In en, this message translates to:
  /// **'This report is marked CONFIDENTIAL on every page.'**
  String get pdfInternalConfidentialNote;

  /// No description provided for @pdfCustomerPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Owner contact, internal remarks, negotiation price and brokerage are never included in customer PDFs. Choose the Internal report type if you need them.'**
  String get pdfCustomerPrivacyNote;

  /// No description provided for @pdfChoosePhotos.
  ///
  /// In en, this message translates to:
  /// **'Choose photos'**
  String get pdfChoosePhotos;

  /// No description provided for @pdfPhotosLimitNote.
  ///
  /// In en, this message translates to:
  /// **'Up to {limit}. The first photo is the cover. {selected} selected.'**
  String pdfPhotosLimitNote(int limit, int selected);

  /// No description provided for @pdfComparePhotosNote.
  ///
  /// In en, this message translates to:
  /// **'Comparison reports use the cover photo of each property. No photo selection is needed.'**
  String get pdfComparePhotosNote;

  /// No description provided for @pdfKeepOnePhoto.
  ///
  /// In en, this message translates to:
  /// **'Keep at least 1 photo, or go back and choose another type'**
  String get pdfKeepOnePhoto;

  /// No description provided for @pdfMaxPhotosNotice.
  ///
  /// In en, this message translates to:
  /// **'You can include up to {limit} photos in this report'**
  String pdfMaxPhotosNotice(int limit);

  /// No description provided for @pdfPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String pdfPageOf(int page, int total);

  /// No description provided for @pdfPrevPage.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get pdfPrevPage;

  /// No description provided for @pdfNextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get pdfNextPage;

  /// No description provided for @pdfGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating preview'**
  String get pdfGenerating;

  /// No description provided for @pdfGenerateError.
  ///
  /// In en, this message translates to:
  /// **'Could not generate the PDF. Check free storage and try again.'**
  String get pdfGenerateError;

  /// No description provided for @pdfPagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 page} other{{count} pages}}'**
  String pdfPagesCount(int count);

  /// No description provided for @pdfBtnSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get pdfBtnSave;

  /// No description provided for @pdfBtnPrint.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get pdfBtnPrint;

  /// No description provided for @pdfSavedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to Documents/MY HOME/{filename}'**
  String pdfSavedTo(String filename);

  /// No description provided for @pdfPrintNotice.
  ///
  /// In en, this message translates to:
  /// **'Android print dialog opened. Nothing prints until you confirm.'**
  String get pdfPrintNotice;

  /// No description provided for @pdfPrintFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open print dialog on this device.'**
  String get pdfPrintFailed;

  /// No description provided for @pdfConfidentialBanner.
  ///
  /// In en, this message translates to:
  /// **'CONFIDENTIAL · INTERNAL USE ONLY'**
  String get pdfConfidentialBanner;

  /// No description provided for @pdfHeaderInternal.
  ///
  /// In en, this message translates to:
  /// **'Internal property record'**
  String get pdfHeaderInternal;

  /// No description provided for @pdfHeaderSingle.
  ///
  /// In en, this message translates to:
  /// **'Property report'**
  String get pdfHeaderSingle;

  /// No description provided for @pdfHeaderBrochure.
  ///
  /// In en, this message translates to:
  /// **'Property brochure'**
  String get pdfHeaderBrochure;

  /// No description provided for @pdfHeaderCompare.
  ///
  /// In en, this message translates to:
  /// **'Property comparison'**
  String get pdfHeaderCompare;

  /// No description provided for @pdfComparisonOfCount.
  ///
  /// In en, this message translates to:
  /// **'Comparison of {count} properties'**
  String pdfComparisonOfCount(int count);

  /// No description provided for @pdfInternalBoxTitle.
  ///
  /// In en, this message translates to:
  /// **'Internal. Not for customers'**
  String get pdfInternalBoxTitle;

  /// No description provided for @pdfEnquiriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Enquiries'**
  String get pdfEnquiriesTitle;

  /// No description provided for @pdfGeneratedOn.
  ///
  /// In en, this message translates to:
  /// **'Generated {date}'**
  String pdfGeneratedOn(String date);

  /// No description provided for @pdfShareThisIncludes.
  ///
  /// In en, this message translates to:
  /// **'This PDF includes'**
  String get pdfShareThisIncludes;

  /// No description provided for @pdfShareNotIncluded.
  ///
  /// In en, this message translates to:
  /// **'Not included'**
  String get pdfShareNotIncluded;

  /// No description provided for @pdfSharePrivateExcluded.
  ///
  /// In en, this message translates to:
  /// **'{fields}. These stay private in customer PDFs.'**
  String pdfSharePrivateExcluded(String fields);

  /// No description provided for @pdfShareInternalWarn.
  ///
  /// In en, this message translates to:
  /// **'Marked CONFIDENTIAL. It includes owner contact and internal remarks.'**
  String get pdfShareInternalWarn;

  /// No description provided for @pdfShareInternalAck.
  ///
  /// In en, this message translates to:
  /// **'I understand this report is for internal use only'**
  String get pdfShareInternalAck;

  /// No description provided for @pdfShareDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'MY HOME opens the Android share sheet. It cannot send the file itself or confirm that it was sent.'**
  String get pdfShareDisclaimer;

  /// No description provided for @pdfShareChooseApp.
  ///
  /// In en, this message translates to:
  /// **'Choose app'**
  String get pdfShareChooseApp;

  /// No description provided for @pdfShareOpened.
  ///
  /// In en, this message translates to:
  /// **'Android share sheet opened. MY HOME cannot confirm whether the file was sent.'**
  String get pdfShareOpened;

  /// No description provided for @pdfCompareUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Select 2 to 5 properties from Search or Properties to build a comparison PDF.'**
  String get pdfCompareUnavailable;

  /// No description provided for @scheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get scheduleTitle;

  /// No description provided for @scheduleTodayDate.
  ///
  /// In en, this message translates to:
  /// **'Today, {date}'**
  String scheduleTodayDate(String date);

  /// No description provided for @scheduleTabReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get scheduleTabReminders;

  /// No description provided for @scheduleTabVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get scheduleTabVisits;

  /// No description provided for @scheduleTabBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Brokerage'**
  String get scheduleTabBrokerage;

  /// No description provided for @scheduleAddReminder.
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get scheduleAddReminder;

  /// No description provided for @scheduleScheduleVisit.
  ///
  /// In en, this message translates to:
  /// **'Schedule visit'**
  String get scheduleScheduleVisit;

  /// No description provided for @scheduleAddBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Add brokerage'**
  String get scheduleAddBrokerage;

  /// No description provided for @scheduleAllUpcoming.
  ///
  /// In en, this message translates to:
  /// **'All upcoming'**
  String get scheduleAllUpcoming;

  /// No description provided for @scheduleFilterDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get scheduleFilterDay;

  /// No description provided for @scheduleFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get scheduleFilterAll;

  /// No description provided for @scheduleAllDay.
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get scheduleAllDay;

  /// No description provided for @scheduleOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get scheduleOverdue;

  /// No description provided for @scheduleGroupCalls.
  ///
  /// In en, this message translates to:
  /// **'Calls'**
  String get scheduleGroupCalls;

  /// No description provided for @scheduleGroupVisits.
  ///
  /// In en, this message translates to:
  /// **'Site visits'**
  String get scheduleGroupVisits;

  /// No description provided for @scheduleGroupDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get scheduleGroupDocuments;

  /// No description provided for @scheduleGroupPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get scheduleGroupPayments;

  /// No description provided for @scheduleDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get scheduleDone;

  /// No description provided for @scheduleSnooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze'**
  String get scheduleSnooze;

  /// No description provided for @scheduleDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get scheduleDelete;

  /// No description provided for @scheduleMarkDoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Mark done'**
  String get scheduleMarkDoneLabel;

  /// No description provided for @scheduleMarkNotDoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Mark not done'**
  String get scheduleMarkNotDoneLabel;

  /// No description provided for @scheduleMarkedDoneToast.
  ///
  /// In en, this message translates to:
  /// **'Marked done: {title}'**
  String scheduleMarkedDoneToast(String title);

  /// No description provided for @scheduleSnoozeInOneHour.
  ///
  /// In en, this message translates to:
  /// **'In 1 hour'**
  String get scheduleSnoozeInOneHour;

  /// No description provided for @scheduleSnoozeTomorrowMorning.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow, 9:00 AM'**
  String get scheduleSnoozeTomorrowMorning;

  /// No description provided for @scheduleSnoozeNextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get scheduleSnoozeNextWeek;

  /// No description provided for @scheduleSnoozedToast.
  ///
  /// In en, this message translates to:
  /// **'Snoozed to {when}'**
  String scheduleSnoozedToast(String when);

  /// No description provided for @scheduleDeleteReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"?'**
  String scheduleDeleteReminderTitle(String title);

  /// No description provided for @scheduleDeleteReminderBody.
  ///
  /// In en, this message translates to:
  /// **'This reminder will be removed. This cannot be undone.'**
  String get scheduleDeleteReminderBody;

  /// No description provided for @scheduleDeleteReminderConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete reminder'**
  String get scheduleDeleteReminderConfirm;

  /// No description provided for @scheduleReminderDeletedToast.
  ///
  /// In en, this message translates to:
  /// **'Reminder deleted'**
  String get scheduleReminderDeletedToast;

  /// No description provided for @scheduleEmptyDay.
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled for {date}. Add a reminder for this day.'**
  String scheduleEmptyDay(String date);

  /// No description provided for @scheduleEmptyReminders.
  ///
  /// In en, this message translates to:
  /// **'No reminders yet. Add a reminder to follow up on time.'**
  String get scheduleEmptyReminders;

  /// No description provided for @scheduleEmptyVisits.
  ///
  /// In en, this message translates to:
  /// **'No visits yet. Schedule your first site visit.'**
  String get scheduleEmptyVisits;

  /// No description provided for @scheduleEmptyBrokerage.
  ///
  /// In en, this message translates to:
  /// **'No brokerage records yet. Add your first deal.'**
  String get scheduleEmptyBrokerage;

  /// No description provided for @scheduleLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load {section}. Check storage access and try again.'**
  String scheduleLoadError(String section);

  /// No description provided for @scheduleUpcomingSection.
  ///
  /// In en, this message translates to:
  /// **'Upcoming · {count}'**
  String scheduleUpcomingSection(int count);

  /// No description provided for @schedulePastSection.
  ///
  /// In en, this message translates to:
  /// **'Past · {count}'**
  String schedulePastSection(int count);

  /// No description provided for @scheduleNoUpcomingVisits.
  ///
  /// In en, this message translates to:
  /// **'No upcoming visits.'**
  String get scheduleNoUpcomingVisits;

  /// No description provided for @scheduleVisitUpcomingChip.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get scheduleVisitUpcomingChip;

  /// No description provided for @scheduleVisitNoFeedbackChip.
  ///
  /// In en, this message translates to:
  /// **'No feedback'**
  String get scheduleVisitNoFeedbackChip;

  /// No description provided for @scheduleVisitAddFeedback.
  ///
  /// In en, this message translates to:
  /// **'Add feedback'**
  String get scheduleVisitAddFeedback;

  /// No description provided for @scheduleVisitMarkAndFeedback.
  ///
  /// In en, this message translates to:
  /// **'Mark visited and add feedback'**
  String get scheduleVisitMarkAndFeedback;

  /// No description provided for @scheduleFeedbackSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit feedback'**
  String get scheduleFeedbackSheetTitle;

  /// No description provided for @scheduleFeedbackPrompt.
  ///
  /// In en, this message translates to:
  /// **'How did the visit go'**
  String get scheduleFeedbackPrompt;

  /// No description provided for @scheduleFeedbackRatingLabel.
  ///
  /// In en, this message translates to:
  /// **'Rating from 1 to 5'**
  String get scheduleFeedbackRatingLabel;

  /// No description provided for @scheduleFeedbackStarCount.
  ///
  /// In en, this message translates to:
  /// **'{rating} of 5'**
  String scheduleFeedbackStarCount(int rating);

  /// No description provided for @scheduleFeedbackRatingError.
  ///
  /// In en, this message translates to:
  /// **'Select a rating from 1 to 5'**
  String get scheduleFeedbackRatingError;

  /// No description provided for @scheduleFeedbackOutcome.
  ///
  /// In en, this message translates to:
  /// **'Outcome'**
  String get scheduleFeedbackOutcome;

  /// No description provided for @scheduleOutcomeInterested.
  ///
  /// In en, this message translates to:
  /// **'Interested'**
  String get scheduleOutcomeInterested;

  /// No description provided for @scheduleOutcomeNeedsTime.
  ///
  /// In en, this message translates to:
  /// **'Needs time'**
  String get scheduleOutcomeNeedsTime;

  /// No description provided for @scheduleOutcomeLowerPrice.
  ///
  /// In en, this message translates to:
  /// **'Wants lower price'**
  String get scheduleOutcomeLowerPrice;

  /// No description provided for @scheduleOutcomeNotInterested.
  ///
  /// In en, this message translates to:
  /// **'Not interested'**
  String get scheduleOutcomeNotInterested;

  /// No description provided for @scheduleFeedbackComments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get scheduleFeedbackComments;

  /// No description provided for @scheduleFeedbackCommentsHelp.
  ///
  /// In en, this message translates to:
  /// **'Internal. Not included in customer PDFs.'**
  String get scheduleFeedbackCommentsHelp;

  /// No description provided for @scheduleFeedbackSave.
  ///
  /// In en, this message translates to:
  /// **'Save feedback'**
  String get scheduleFeedbackSave;

  /// No description provided for @scheduleFeedbackSavedToast.
  ///
  /// In en, this message translates to:
  /// **'Feedback saved for {customer}'**
  String scheduleFeedbackSavedToast(String customer);

  /// No description provided for @brokerageStatExpected.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get brokerageStatExpected;

  /// No description provided for @brokerageStatReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get brokerageStatReceived;

  /// No description provided for @brokerageStatPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get brokerageStatPending;

  /// No description provided for @brokerageCollectedSoFar.
  ///
  /// In en, this message translates to:
  /// **'Collected so far'**
  String get brokerageCollectedSoFar;

  /// No description provided for @brokerageDealsHeading.
  ///
  /// In en, this message translates to:
  /// **'Deals'**
  String get brokerageDealsHeading;

  /// No description provided for @brokerageAllTime.
  ///
  /// In en, this message translates to:
  /// **'All months'**
  String get brokerageAllTime;

  /// No description provided for @brokerageBuyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get brokerageBuyer;

  /// No description provided for @brokerageSeller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get brokerageSeller;

  /// No description provided for @brokerageStatusReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get brokerageStatusReceived;

  /// No description provided for @brokerageStatusPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get brokerageStatusPartial;

  /// No description provided for @brokerageStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get brokerageStatusPending;

  /// No description provided for @brokerageSalePriceSummary.
  ///
  /// In en, this message translates to:
  /// **'Sale price {price} · {rate}'**
  String brokerageSalePriceSummary(String price, String rate);

  /// No description provided for @brokerageRecordPayment.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get brokerageRecordPayment;

  /// No description provided for @brokerageRecordPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Record brokerage payment'**
  String get brokerageRecordPaymentTitle;

  /// No description provided for @brokerageAmountRupees.
  ///
  /// In en, this message translates to:
  /// **'Payment amount'**
  String get brokerageAmountRupees;

  /// No description provided for @brokeragePaymentExceedsPending.
  ///
  /// In en, this message translates to:
  /// **'Amount cannot exceed pending brokerage ({pending})'**
  String brokeragePaymentExceedsPending(String pending);

  /// No description provided for @brokeragePaymentRecordedToast.
  ///
  /// In en, this message translates to:
  /// **'Payment recorded'**
  String get brokeragePaymentRecordedToast;

  /// No description provided for @scheduleSectionReminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get scheduleSectionReminder;

  /// No description provided for @scheduleSectionVisit.
  ///
  /// In en, this message translates to:
  /// **'Visit'**
  String get scheduleSectionVisit;

  /// No description provided for @scheduleSectionDeal.
  ///
  /// In en, this message translates to:
  /// **'Deal'**
  String get scheduleSectionDeal;

  /// No description provided for @scheduleSectionBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Brokerage'**
  String get scheduleSectionBrokerage;

  /// No description provided for @scheduleSectionNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get scheduleSectionNotes;

  /// No description provided for @scheduleFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get scheduleFieldTitle;

  /// No description provided for @scheduleFieldType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get scheduleFieldType;

  /// No description provided for @scheduleFieldDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get scheduleFieldDate;

  /// No description provided for @scheduleFieldTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get scheduleFieldTime;

  /// No description provided for @scheduleFieldRelatedProperty.
  ///
  /// In en, this message translates to:
  /// **'Related property'**
  String get scheduleFieldRelatedProperty;

  /// No description provided for @scheduleFieldRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get scheduleFieldRepeat;

  /// No description provided for @scheduleFieldProperty.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get scheduleFieldProperty;

  /// No description provided for @scheduleFieldCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get scheduleFieldCustomer;

  /// No description provided for @scheduleFieldBrokerageFrom.
  ///
  /// In en, this message translates to:
  /// **'Brokerage from'**
  String get scheduleFieldBrokerageFrom;

  /// No description provided for @scheduleFieldSalePrice.
  ///
  /// In en, this message translates to:
  /// **'Sale price'**
  String get scheduleFieldSalePrice;

  /// No description provided for @scheduleFieldCalculatedAs.
  ///
  /// In en, this message translates to:
  /// **'Calculated as'**
  String get scheduleFieldCalculatedAs;

  /// No description provided for @scheduleFieldRateOrAmount.
  ///
  /// In en, this message translates to:
  /// **'Rate or amount'**
  String get scheduleFieldRateOrAmount;

  /// No description provided for @scheduleFieldBrokerageAmount.
  ///
  /// In en, this message translates to:
  /// **'Brokerage amount'**
  String get scheduleFieldBrokerageAmount;

  /// No description provided for @scheduleFieldReceivedSoFar.
  ///
  /// In en, this message translates to:
  /// **'Received so far'**
  String get scheduleFieldReceivedSoFar;

  /// No description provided for @scheduleTypeCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get scheduleTypeCall;

  /// No description provided for @scheduleTypeVisit.
  ///
  /// In en, this message translates to:
  /// **'Visit'**
  String get scheduleTypeVisit;

  /// No description provided for @scheduleTypeDocument.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get scheduleTypeDocument;

  /// No description provided for @scheduleTypePayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get scheduleTypePayment;

  /// No description provided for @scheduleRepeatNone.
  ///
  /// In en, this message translates to:
  /// **'Does not repeat'**
  String get scheduleRepeatNone;

  /// No description provided for @scheduleRepeatDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get scheduleRepeatDaily;

  /// No description provided for @scheduleRepeatWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get scheduleRepeatWeekly;

  /// No description provided for @scheduleCalcPercentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get scheduleCalcPercentage;

  /// No description provided for @scheduleCalcFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed amount'**
  String get scheduleCalcFixed;

  /// No description provided for @scheduleNoneOption.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get scheduleNoneOption;

  /// No description provided for @scheduleDateHelpMin.
  ///
  /// In en, this message translates to:
  /// **'Not earlier than {date}'**
  String scheduleDateHelpMin(String date);

  /// No description provided for @scheduleDateBeforeTodayError.
  ///
  /// In en, this message translates to:
  /// **'Date cannot be before {date}'**
  String scheduleDateBeforeTodayError(String date);

  /// No description provided for @scheduleRateHelpPct.
  ///
  /// In en, this message translates to:
  /// **'Percentage of sale price'**
  String get scheduleRateHelpPct;

  /// No description provided for @scheduleBrokerageAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Enter sale price and rate'**
  String get scheduleBrokerageAutoHint;

  /// No description provided for @scheduleSaveReminderBtn.
  ///
  /// In en, this message translates to:
  /// **'Save reminder'**
  String get scheduleSaveReminderBtn;

  /// No description provided for @scheduleSaveBrokerageBtn.
  ///
  /// In en, this message translates to:
  /// **'Save brokerage'**
  String get scheduleSaveBrokerageBtn;

  /// No description provided for @scheduleReminderAddedToast.
  ///
  /// In en, this message translates to:
  /// **'Reminder added'**
  String get scheduleReminderAddedToast;

  /// No description provided for @scheduleVisitScheduledToast.
  ///
  /// In en, this message translates to:
  /// **'Visit scheduled'**
  String get scheduleVisitScheduledToast;

  /// No description provided for @scheduleBrokerageSavedToast.
  ///
  /// In en, this message translates to:
  /// **'Brokerage saved'**
  String get scheduleBrokerageSavedToast;

  /// No description provided for @scheduleValidationEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the title'**
  String get scheduleValidationEnterTitle;

  /// No description provided for @scheduleValidationSelectProperty.
  ///
  /// In en, this message translates to:
  /// **'Select the property'**
  String get scheduleValidationSelectProperty;

  /// No description provided for @scheduleValidationSelectCustomer.
  ///
  /// In en, this message translates to:
  /// **'Select the customer'**
  String get scheduleValidationSelectCustomer;

  /// No description provided for @scheduleValidationEnterDate.
  ///
  /// In en, this message translates to:
  /// **'Enter the date'**
  String get scheduleValidationEnterDate;

  /// No description provided for @scheduleValidationEnterTime.
  ///
  /// In en, this message translates to:
  /// **'Enter the time'**
  String get scheduleValidationEnterTime;

  /// No description provided for @scheduleValidationEnterAboveZero.
  ///
  /// In en, this message translates to:
  /// **'Enter a number above zero'**
  String get scheduleValidationEnterAboveZero;

  /// No description provided for @scheduleValidationReceivedExceeds.
  ///
  /// In en, this message translates to:
  /// **'Received amount cannot be more than the brokerage'**
  String get scheduleValidationReceivedExceeds;

  /// No description provided for @scheduleDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes to this {item} will be lost.'**
  String scheduleDiscardBody(String item);

  /// No description provided for @scheduleNotificationInexactNotice.
  ///
  /// In en, this message translates to:
  /// **'Reminder saved. Exact alarms are disabled on this device, so notifications may arrive slightly later.'**
  String get scheduleNotificationInexactNotice;

  /// No description provided for @scheduleNotificationDeniedNotice.
  ///
  /// In en, this message translates to:
  /// **'Reminder saved. Notification permission is off, so alerts will not ring until enabled in Settings.'**
  String get scheduleNotificationDeniedNotice;

  /// No description provided for @scheduleEditReminder.
  ///
  /// In en, this message translates to:
  /// **'Edit reminder'**
  String get scheduleEditReminder;

  /// No description provided for @scheduleEditVisit.
  ///
  /// In en, this message translates to:
  /// **'Edit visit'**
  String get scheduleEditVisit;

  /// No description provided for @scheduleEditBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Edit brokerage'**
  String get scheduleEditBrokerage;

  /// No description provided for @scheduleReminderUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Reminder updated'**
  String get scheduleReminderUpdatedToast;

  /// No description provided for @scheduleVisitUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Visit updated'**
  String get scheduleVisitUpdatedToast;

  /// No description provided for @scheduleBrokerageUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Brokerage updated'**
  String get scheduleBrokerageUpdatedToast;

  /// No description provided for @scheduleDeleteVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete visit for {name}?'**
  String scheduleDeleteVisitTitle(String name);

  /// No description provided for @scheduleDeleteVisitBody.
  ///
  /// In en, this message translates to:
  /// **'This visit record and feedback will be removed. This cannot be undone.'**
  String get scheduleDeleteVisitBody;

  /// No description provided for @scheduleDeleteVisitConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete visit'**
  String get scheduleDeleteVisitConfirm;

  /// No description provided for @scheduleVisitDeletedToast.
  ///
  /// In en, this message translates to:
  /// **'Visit deleted'**
  String get scheduleVisitDeletedToast;

  /// No description provided for @scheduleDeleteBrokerageTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete brokerage for {code}?'**
  String scheduleDeleteBrokerageTitle(String code);

  /// No description provided for @scheduleDeleteBrokerageBody.
  ///
  /// In en, this message translates to:
  /// **'This brokerage deal and its payment history will be removed. This cannot be undone.'**
  String get scheduleDeleteBrokerageBody;

  /// No description provided for @scheduleDeleteBrokerageConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete brokerage'**
  String get scheduleDeleteBrokerageConfirm;

  /// No description provided for @scheduleBrokerageDeletedToast.
  ///
  /// In en, this message translates to:
  /// **'Brokerage deleted'**
  String get scheduleBrokerageDeletedToast;

  /// No description provided for @scheduleFieldDealDate.
  ///
  /// In en, this message translates to:
  /// **'Deal date'**
  String get scheduleFieldDealDate;

  /// No description provided for @scheduleBrokeragePaymentsEditHint.
  ///
  /// In en, this message translates to:
  /// **'Total from installments: {amount}. Use Record payment to add more.'**
  String scheduleBrokeragePaymentsEditHint(String amount);

  /// No description provided for @brokerageYearChipLabel.
  ///
  /// In en, this message translates to:
  /// **'{year} all'**
  String brokerageYearChipLabel(int year);

  /// No description provided for @homeOverdueCountBadge.
  ///
  /// In en, this message translates to:
  /// **'{count} overdue'**
  String homeOverdueCountBadge(int count);

  /// No description provided for @scheduleNotificationChannelName.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get scheduleNotificationChannelName;

  /// No description provided for @scheduleNotificationChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Follow-up calls, site visits, documents and brokerage reminders'**
  String get scheduleNotificationChannelDesc;

  /// No description provided for @moreScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get moreScheduleTitle;

  /// No description provided for @moreScheduleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders, site visits and brokerage tracking'**
  String get moreScheduleSubtitle;

  /// No description provided for @moreSettingsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Settings & Backup'**
  String get moreSettingsPlaceholder;

  /// No description provided for @moreSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Preferences, backup and security (coming in Batch 9)'**
  String get moreSettingsSubtitle;

  /// No description provided for @moreSectionWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get moreSectionWork;

  /// No description provided for @moreSectionData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get moreSectionData;

  /// No description provided for @moreSectionApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get moreSectionApp;

  /// No description provided for @moreAgentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'MY HOME 2.0.0 · Offline · Data stays on this phone'**
  String get moreAgentSubtitle;

  /// No description provided for @moreDefaultAgentName.
  ///
  /// In en, this message translates to:
  /// **'MY HOME Agent'**
  String get moreDefaultAgentName;

  /// No description provided for @moreEditNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get moreEditNameTitle;

  /// No description provided for @moreRemindersAndVisits.
  ///
  /// In en, this message translates to:
  /// **'Reminders and visits'**
  String get moreRemindersAndVisits;

  /// No description provided for @moreBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Brokerage'**
  String get moreBrokerage;

  /// No description provided for @moreBackupAndRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup and restore'**
  String get moreBackupAndRestore;

  /// No description provided for @moreLastBackupLabel.
  ///
  /// In en, this message translates to:
  /// **'Last {date}'**
  String moreLastBackupLabel(String date);

  /// No description provided for @moreBackupNever.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get moreBackupNever;

  /// No description provided for @moreStorageUsage.
  ///
  /// In en, this message translates to:
  /// **'Storage usage'**
  String get moreStorageUsage;

  /// No description provided for @moreSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get moreSettings;

  /// No description provided for @moreAppLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get moreAppLock;

  /// No description provided for @moreAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get moreAbout;

  /// No description provided for @moreStatusOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get moreStatusOn;

  /// No description provided for @moreStatusOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get moreStatusOff;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsSectionDefaults.
  ///
  /// In en, this message translates to:
  /// **'Defaults'**
  String get settingsSectionDefaults;

  /// No description provided for @settingsSectionCustomise.
  ///
  /// In en, this message translates to:
  /// **'Customise'**
  String get settingsSectionCustomise;

  /// No description provided for @settingsSectionAlertsSecurity.
  ///
  /// In en, this message translates to:
  /// **'Alerts and security'**
  String get settingsSectionAlertsSecurity;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsSectionAbout;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLangEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLangEnglish;

  /// No description provided for @settingsLangTamil.
  ///
  /// In en, this message translates to:
  /// **'தமிழ்'**
  String get settingsLangTamil;

  /// No description provided for @settingsCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get settingsCurrency;

  /// No description provided for @settingsCurrencyIndian.
  ///
  /// In en, this message translates to:
  /// **'Indian grouping (₹12,50,000)'**
  String get settingsCurrencyIndian;

  /// No description provided for @settingsCurrencyIndianShort.
  ///
  /// In en, this message translates to:
  /// **'Indian grouping'**
  String get settingsCurrencyIndianShort;

  /// No description provided for @settingsCurrencyPlain.
  ///
  /// In en, this message translates to:
  /// **'Plain digits (₹1250000)'**
  String get settingsCurrencyPlain;

  /// No description provided for @settingsCurrencyPlainShort.
  ///
  /// In en, this message translates to:
  /// **'Plain digits'**
  String get settingsCurrencyPlainShort;

  /// No description provided for @settingsDefaultAreaUnit.
  ///
  /// In en, this message translates to:
  /// **'Default area unit'**
  String get settingsDefaultAreaUnit;

  /// No description provided for @settingsMatchingWeights.
  ///
  /// In en, this message translates to:
  /// **'Matching weights'**
  String get settingsMatchingWeights;

  /// No description provided for @settingsCustomCategories.
  ///
  /// In en, this message translates to:
  /// **'Custom categories and fields'**
  String get settingsCustomCategories;

  /// No description provided for @settingsCategoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 category} other{{count} categories}}'**
  String settingsCategoriesCount(int count);

  /// No description provided for @settingsPdfBranding.
  ///
  /// In en, this message translates to:
  /// **'PDF branding'**
  String get settingsPdfBranding;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsAboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get settingsAboutVersion;

  /// No description provided for @notifPermissionNote.
  ///
  /// In en, this message translates to:
  /// **'Notification permission is allowed in Android settings.'**
  String get notifPermissionNote;

  /// No description provided for @notifSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Remind me about'**
  String get notifSectionTitle;

  /// No description provided for @notifReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get notifReminders;

  /// No description provided for @notifRemindersDesc.
  ///
  /// In en, this message translates to:
  /// **'At the scheduled time'**
  String get notifRemindersDesc;

  /// No description provided for @notifSiteVisits.
  ///
  /// In en, this message translates to:
  /// **'Site visits'**
  String get notifSiteVisits;

  /// No description provided for @notifSiteVisitsDesc.
  ///
  /// In en, this message translates to:
  /// **'1 hour before'**
  String get notifSiteVisitsDesc;

  /// No description provided for @notifOverdueSummary.
  ///
  /// In en, this message translates to:
  /// **'Overdue summary'**
  String get notifOverdueSummary;

  /// No description provided for @notifOverdueSummaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Every day at 9:00 AM'**
  String get notifOverdueSummaryDesc;

  /// No description provided for @notifPendingBrokerage.
  ///
  /// In en, this message translates to:
  /// **'Pending brokerage'**
  String get notifPendingBrokerage;

  /// No description provided for @notifPendingBrokerageDesc.
  ///
  /// In en, this message translates to:
  /// **'Every Monday'**
  String get notifPendingBrokerageDesc;

  /// No description provided for @catsIntro.
  ///
  /// In en, this message translates to:
  /// **'Add your own property categories with the fields you need. They appear in Add property.'**
  String get catsIntro;

  /// No description provided for @catsYourCategories.
  ///
  /// In en, this message translates to:
  /// **'Your categories'**
  String get catsYourCategories;

  /// No description provided for @catsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No custom categories yet. Add one to get started.'**
  String get catsEmpty;

  /// No description provided for @catsAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get catsAddButton;

  /// No description provided for @catsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get catsNewTitle;

  /// No description provided for @catsEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get catsEditTitle;

  /// No description provided for @catsFieldsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 field} other{{count} fields}}'**
  String catsFieldsCount(int count);

  /// No description provided for @catsNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get catsNameLabel;

  /// No description provided for @catsNameHelp.
  ///
  /// In en, this message translates to:
  /// **'For example Farm houses'**
  String get catsNameHelp;

  /// No description provided for @catsFieldsHeading.
  ///
  /// In en, this message translates to:
  /// **'Fields'**
  String get catsFieldsHeading;

  /// No description provided for @catsFieldNameHint.
  ///
  /// In en, this message translates to:
  /// **'Field name'**
  String get catsFieldNameHint;

  /// No description provided for @catsFieldTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Field type'**
  String get catsFieldTypeLabel;

  /// No description provided for @catsFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get catsFieldRequired;

  /// No description provided for @catsRemoveFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Remove field'**
  String get catsRemoveFieldLabel;

  /// No description provided for @catsAddField.
  ///
  /// In en, this message translates to:
  /// **'Add field'**
  String get catsAddField;

  /// No description provided for @catsDeleteCategory.
  ///
  /// In en, this message translates to:
  /// **'Delete category'**
  String get catsDeleteCategory;

  /// No description provided for @catsSaveCategory.
  ///
  /// In en, this message translates to:
  /// **'Save category'**
  String get catsSaveCategory;

  /// No description provided for @catsMaxFieldsToast.
  ///
  /// In en, this message translates to:
  /// **'A category can have up to 12 fields'**
  String get catsMaxFieldsToast;

  /// No description provided for @catsMinFieldsToast.
  ///
  /// In en, this message translates to:
  /// **'A category needs at least 1 field'**
  String get catsMinFieldsToast;

  /// No description provided for @catsDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String catsDeleteDialogTitle(String name);

  /// No description provided for @catsDeleteDialogBody.
  ///
  /// In en, this message translates to:
  /// **'This category and its field setup will be removed. Properties already saved in it keep their data.'**
  String get catsDeleteDialogBody;

  /// No description provided for @catsDeletedToast.
  ///
  /// In en, this message translates to:
  /// **'Category deleted'**
  String get catsDeletedToast;

  /// No description provided for @catsSavedToast.
  ///
  /// In en, this message translates to:
  /// **'Category saved'**
  String get catsSavedToast;

  /// No description provided for @catsErrNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter the category name'**
  String get catsErrNameEmpty;

  /// No description provided for @catsErrNameDuplicate.
  ///
  /// In en, this message translates to:
  /// **'A category with this name already exists'**
  String get catsErrNameDuplicate;

  /// No description provided for @catsErrFieldEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter the field name'**
  String get catsErrFieldEmpty;

  /// No description provided for @catsErrFieldDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Field names must be different'**
  String get catsErrFieldDuplicate;

  /// No description provided for @catsTypeText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get catsTypeText;

  /// No description provided for @catsTypeNumber.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get catsTypeNumber;

  /// No description provided for @catsTypeDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get catsTypeDate;

  /// No description provided for @catsTypeYesNo.
  ///
  /// In en, this message translates to:
  /// **'Yes or no'**
  String get catsTypeYesNo;

  /// No description provided for @catsTypeChoice.
  ///
  /// In en, this message translates to:
  /// **'Choice'**
  String get catsTypeChoice;

  /// No description provided for @brandPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get brandPreviewLabel;

  /// No description provided for @brandBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get brandBusinessName;

  /// No description provided for @brandBusinessNameHelp.
  ///
  /// In en, this message translates to:
  /// **'Shown at the top of every customer PDF'**
  String get brandBusinessNameHelp;

  /// No description provided for @brandTagline.
  ///
  /// In en, this message translates to:
  /// **'Tagline'**
  String get brandTagline;

  /// No description provided for @brandPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get brandPhone;

  /// No description provided for @brandPhoneHelp.
  ///
  /// In en, this message translates to:
  /// **'Your own number, not the owner\'s'**
  String get brandPhoneHelp;

  /// No description provided for @brandLogo.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get brandLogo;

  /// No description provided for @brandLogoAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get brandLogoAdded;

  /// No description provided for @brandLogoNotAdded.
  ///
  /// In en, this message translates to:
  /// **'Not added'**
  String get brandLogoNotAdded;

  /// No description provided for @brandShowMark.
  ///
  /// In en, this message translates to:
  /// **'Show MY HOME mark in footer'**
  String get brandShowMark;

  /// No description provided for @brandSave.
  ///
  /// In en, this message translates to:
  /// **'Save branding'**
  String get brandSave;

  /// No description provided for @brandSavedToast.
  ///
  /// In en, this message translates to:
  /// **'PDF branding saved'**
  String get brandSavedToast;

  /// No description provided for @brandErrName.
  ///
  /// In en, this message translates to:
  /// **'Enter the business name'**
  String get brandErrName;

  /// No description provided for @brandErrPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number must have 10 digits'**
  String get brandErrPhone;

  /// No description provided for @lockInfoNote.
  ///
  /// In en, this message translates to:
  /// **'Lock MY HOME with a 4-digit PIN. Owner numbers and records stay hidden until you unlock.'**
  String get lockInfoNote;

  /// No description provided for @lockStatusHeading.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get lockStatusHeading;

  /// No description provided for @lockWarnNote.
  ///
  /// In en, this message translates to:
  /// **'If you forget the PIN, the data cannot be recovered without a backup. Create a backup first.'**
  String get lockWarnNote;

  /// No description provided for @lockWarnNoteShort.
  ///
  /// In en, this message translates to:
  /// **'If you forget the PIN, the data cannot be recovered without a backup.'**
  String get lockWarnNoteShort;

  /// No description provided for @lockSetupButton.
  ///
  /// In en, this message translates to:
  /// **'Set up app lock'**
  String get lockSetupButton;

  /// No description provided for @lockChangePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get lockChangePin;

  /// No description provided for @lockFingerprintToggle.
  ///
  /// In en, this message translates to:
  /// **'Unlock with fingerprint'**
  String get lockFingerprintToggle;

  /// No description provided for @lockAfterLabel.
  ///
  /// In en, this message translates to:
  /// **'Lock after'**
  String get lockAfterLabel;

  /// No description provided for @lockAfterImmediately.
  ///
  /// In en, this message translates to:
  /// **'Immediately'**
  String get lockAfterImmediately;

  /// No description provided for @lockAfterOneMinute.
  ///
  /// In en, this message translates to:
  /// **'1 minute'**
  String get lockAfterOneMinute;

  /// No description provided for @lockAfterFiveMinutes.
  ///
  /// In en, this message translates to:
  /// **'5 minutes'**
  String get lockAfterFiveMinutes;

  /// No description provided for @lockTurnOffButton.
  ///
  /// In en, this message translates to:
  /// **'Turn off app lock'**
  String get lockTurnOffButton;

  /// No description provided for @lockTurnOffDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn off app lock?'**
  String get lockTurnOffDialogTitle;

  /// No description provided for @lockTurnOffDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Anyone who opens this phone will be able to see your records and owner numbers.'**
  String get lockTurnOffDialogBody;

  /// No description provided for @lockTurnOffKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep lock on'**
  String get lockTurnOffKeep;

  /// No description provided for @lockTurnOffConfirm.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get lockTurnOffConfirm;

  /// No description provided for @lockOnToast.
  ///
  /// In en, this message translates to:
  /// **'App lock is on'**
  String get lockOnToast;

  /// No description provided for @lockOffToast.
  ///
  /// In en, this message translates to:
  /// **'App lock is off'**
  String get lockOffToast;

  /// No description provided for @pinCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create PIN'**
  String get pinCreateTitle;

  /// No description provided for @pinConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get pinConfirmTitle;

  /// No description provided for @pinCreatePrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose a 4-digit PIN.'**
  String get pinCreatePrompt;

  /// No description provided for @pinConfirmPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter the PIN again to confirm.'**
  String get pinConfirmPrompt;

  /// No description provided for @pinMismatchError.
  ///
  /// In en, this message translates to:
  /// **'PINs do not match. Try again.'**
  String get pinMismatchError;

  /// No description provided for @pinBackspaceLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get pinBackspaceLabel;

  /// No description provided for @pinLengthFour.
  ///
  /// In en, this message translates to:
  /// **'4 digits'**
  String get pinLengthFour;

  /// No description provided for @pinLengthSix.
  ///
  /// In en, this message translates to:
  /// **'6 digits'**
  String get pinLengthSix;

  /// No description provided for @pinCreatePromptCount.
  ///
  /// In en, this message translates to:
  /// **'Choose a {digits}-digit PIN.'**
  String pinCreatePromptCount(int digits);

  /// No description provided for @backupCancelledToast.
  ///
  /// In en, this message translates to:
  /// **'Backup cancelled'**
  String get backupCancelledToast;

  /// No description provided for @restoreCancelledToast.
  ///
  /// In en, this message translates to:
  /// **'Restore cancelled'**
  String get restoreCancelledToast;

  /// No description provided for @restoreDeviceLabel.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get restoreDeviceLabel;

  /// No description provided for @restoreDatabaseCheck.
  ///
  /// In en, this message translates to:
  /// **'Database integrity'**
  String get restoreDatabaseCheck;

  /// No description provided for @restoreRollbackFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed safely. Your existing data is untouched.'**
  String get restoreRollbackFailed;

  /// No description provided for @storageUsingLabel.
  ///
  /// In en, this message translates to:
  /// **'MY HOME is using'**
  String get storageUsingLabel;

  /// No description provided for @storagePhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get storagePhotos;

  /// No description provided for @storageVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get storageVideos;

  /// No description provided for @storageDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get storageDocuments;

  /// No description provided for @storageDatabase.
  ///
  /// In en, this message translates to:
  /// **'Database'**
  String get storageDatabase;

  /// No description provided for @storageFreeOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Free on this phone'**
  String get storageFreeOnPhone;

  /// No description provided for @storageReviewLargeVideos.
  ///
  /// In en, this message translates to:
  /// **'Review large videos'**
  String get storageReviewLargeVideos;

  /// No description provided for @storageLargeVideosInfo.
  ///
  /// In en, this message translates to:
  /// **'{count} large videos on this phone'**
  String storageLargeVideosInfo(int count);

  /// No description provided for @storageClearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear cache ({mb} MB)'**
  String storageClearCache(int mb);

  /// No description provided for @storageClearCacheZero.
  ///
  /// In en, this message translates to:
  /// **'Clear cache'**
  String get storageClearCacheZero;

  /// No description provided for @storageClearCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear cache?'**
  String get storageClearCacheTitle;

  /// No description provided for @storageClearCacheBody.
  ///
  /// In en, this message translates to:
  /// **'{mb} MB of temporary files will be removed. Your records and media are not affected.'**
  String storageClearCacheBody(int mb);

  /// No description provided for @storageClearCacheConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear cache'**
  String get storageClearCacheConfirm;

  /// No description provided for @storageCacheClearedToast.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared. {mb} MB freed'**
  String storageCacheClearedToast(int mb);

  /// No description provided for @backupReminderWarn.
  ///
  /// In en, this message translates to:
  /// **'Back up regularly. All data lives only on this phone.'**
  String get backupReminderWarn;

  /// No description provided for @backupLastBackup.
  ///
  /// In en, this message translates to:
  /// **'Last backup'**
  String get backupLastBackup;

  /// No description provided for @backupSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get backupSizeLabel;

  /// No description provided for @backupSizePhoneSuffix.
  ///
  /// In en, this message translates to:
  /// **'{size} · stored on this phone'**
  String backupSizePhoneSuffix(String size);

  /// No description provided for @backupCreateSection.
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get backupCreateSection;

  /// No description provided for @backupIncludeMedia.
  ///
  /// In en, this message translates to:
  /// **'Include photos and videos'**
  String get backupIncludeMedia;

  /// No description provided for @backupEstimateWithMedia.
  ///
  /// In en, this message translates to:
  /// **'About {size}'**
  String backupEstimateWithMedia(String size);

  /// No description provided for @backupEstimateNoMedia.
  ///
  /// In en, this message translates to:
  /// **'About {size}, without media'**
  String backupEstimateNoMedia(String size);

  /// No description provided for @backupProtectPassword.
  ///
  /// In en, this message translates to:
  /// **'Protect with a password'**
  String get backupProtectPassword;

  /// No description provided for @backupOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get backupOptional;

  /// No description provided for @backupPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get backupPasswordLabel;

  /// No description provided for @backupPasswordHelp.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get backupPasswordHelp;

  /// No description provided for @backupConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get backupConfirmPasswordLabel;

  /// No description provided for @backupPasswordWarn.
  ///
  /// In en, this message translates to:
  /// **'If you forget this password, the backup cannot be opened. MY HOME cannot reset it.'**
  String get backupPasswordWarn;

  /// No description provided for @backupRestoreFromButton.
  ///
  /// In en, this message translates to:
  /// **'Restore from a backup'**
  String get backupRestoreFromButton;

  /// No description provided for @backupCreateButton.
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get backupCreateButton;

  /// No description provided for @backupCreatingLabel.
  ///
  /// In en, this message translates to:
  /// **'Creating backup'**
  String get backupCreatingLabel;

  /// No description provided for @backupCreatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup created'**
  String get backupCreatedTitle;

  /// No description provided for @backupPasswordProtectedTag.
  ///
  /// In en, this message translates to:
  /// **'Password protected'**
  String get backupPasswordProtectedTag;

  /// No description provided for @backupSavedOnPhoneNote.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone. Copy it to another place to keep it safe.'**
  String get backupSavedOnPhoneNote;

  /// No description provided for @backupShareFileButton.
  ///
  /// In en, this message translates to:
  /// **'Share backup file'**
  String get backupShareFileButton;

  /// No description provided for @backupShareNotice.
  ///
  /// In en, this message translates to:
  /// **'Android share sheet opened. MY HOME cannot confirm the file was sent.'**
  String get backupShareNotice;

  /// No description provided for @backupErrPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'Password must have at least 6 characters'**
  String get backupErrPasswordLength;

  /// No description provided for @backupErrPasswordMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get backupErrPasswordMatch;

  /// No description provided for @restoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreTitle;

  /// No description provided for @restoreWarnBanner.
  ///
  /// In en, this message translates to:
  /// **'Restoring replaces all data on this phone. Create a backup of the current data first.'**
  String get restoreWarnBanner;

  /// No description provided for @restoreChooseCardPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose a MY HOME backup file from this phone.'**
  String get restoreChooseCardPrompt;

  /// No description provided for @restoreChooseFileButton.
  ///
  /// In en, this message translates to:
  /// **'Choose backup file'**
  String get restoreChooseFileButton;

  /// No description provided for @restorePasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'This backup is password protected.'**
  String get restorePasswordPrompt;

  /// No description provided for @restorePasswordField.
  ///
  /// In en, this message translates to:
  /// **'Backup password'**
  String get restorePasswordField;

  /// No description provided for @restoreContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get restoreContinueButton;

  /// No description provided for @restoreErrPasswordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter the backup password'**
  String get restoreErrPasswordEmpty;

  /// No description provided for @restoreErrPasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Try again.'**
  String get restoreErrPasswordWrong;

  /// No description provided for @restoreCheckFormat.
  ///
  /// In en, this message translates to:
  /// **'File format'**
  String get restoreCheckFormat;

  /// No description provided for @restoreCheckChecksum.
  ///
  /// In en, this message translates to:
  /// **'Checksum'**
  String get restoreCheckChecksum;

  /// No description provided for @restoreCheckVersion.
  ///
  /// In en, this message translates to:
  /// **'Data version'**
  String get restoreCheckVersion;

  /// No description provided for @restoreStatusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get restoreStatusWaiting;

  /// No description provided for @restoreStatusPassed.
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get restoreStatusPassed;

  /// No description provided for @restoreStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get restoreStatusFailed;

  /// No description provided for @restoreDamagedTitle.
  ///
  /// In en, this message translates to:
  /// **'This backup file is damaged'**
  String get restoreDamagedTitle;

  /// No description provided for @restoreDamagedBody.
  ///
  /// In en, this message translates to:
  /// **'It cannot be restored. Your current data was not changed.'**
  String get restoreDamagedBody;

  /// No description provided for @restoreNewerVersionBody.
  ///
  /// In en, this message translates to:
  /// **'This backup was created by a newer version of MY HOME and cannot be restored here.'**
  String get restoreNewerVersionBody;

  /// No description provided for @restoreChooseAnotherButton.
  ///
  /// In en, this message translates to:
  /// **'Choose another file'**
  String get restoreChooseAnotherButton;

  /// No description provided for @restoreContainsHeading.
  ///
  /// In en, this message translates to:
  /// **'This backup contains'**
  String get restoreContainsHeading;

  /// No description provided for @restoreCreatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get restoreCreatedLabel;

  /// No description provided for @restoreAppVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get restoreAppVersionLabel;

  /// No description provided for @restoreReplaceWarn.
  ///
  /// In en, this message translates to:
  /// **'Current data on this phone will be replaced. This cannot be undone.'**
  String get restoreReplaceWarn;

  /// No description provided for @restoreConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup'**
  String get restoreConfirmButton;

  /// No description provided for @restoreDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore {filename}?'**
  String restoreDialogTitle(String filename);

  /// No description provided for @restoreDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Your current {properties} properties, {customers} customers and all media will be replaced by this backup. This cannot be undone.'**
  String restoreDialogBody(int properties, int customers);

  /// No description provided for @restoreDialogConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace data'**
  String get restoreDialogConfirm;

  /// No description provided for @restoreRestoringLabel.
  ///
  /// In en, this message translates to:
  /// **'Restoring'**
  String get restoreRestoringLabel;

  /// No description provided for @restoreCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore complete'**
  String get restoreCompleteTitle;

  /// No description provided for @restoreCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'{properties} properties, {customers} customers and {owners} owners are back on this phone.'**
  String restoreCompleteBody(int properties, int customers, int owners);

  /// No description provided for @restoreDoneButton.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get restoreDoneButton;

  /// No description provided for @aboutTagline.
  ///
  /// In en, this message translates to:
  /// **'Your Property. Your Records. Your Business.'**
  String get aboutTagline;

  /// No description provided for @aboutDetailsHeading.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get aboutDetailsHeading;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersion;

  /// No description provided for @aboutVersionValue.
  ///
  /// In en, this message translates to:
  /// **'2.0.0 (build 2)'**
  String get aboutVersionValue;

  /// No description provided for @aboutStorage.
  ///
  /// In en, this message translates to:
  /// **'Data storage'**
  String get aboutStorage;

  /// No description provided for @aboutStorageValue.
  ///
  /// In en, this message translates to:
  /// **'This phone only'**
  String get aboutStorageValue;

  /// No description provided for @aboutNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network access'**
  String get aboutNetwork;

  /// No description provided for @aboutNetworkValue.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get aboutNetworkValue;

  /// No description provided for @aboutOfflineNote.
  ///
  /// In en, this message translates to:
  /// **'MY HOME works fully offline. No record leaves this phone unless you share a file yourself.'**
  String get aboutOfflineNote;

  /// No description provided for @formFieldPurpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get formFieldPurpose;

  /// No description provided for @purposeSale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get purposeSale;

  /// No description provided for @purposeRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get purposeRent;

  /// No description provided for @purposeLease.
  ///
  /// In en, this message translates to:
  /// **'Lease'**
  String get purposeLease;

  /// No description provided for @formFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get formFieldDescription;

  /// No description provided for @formFieldCity.
  ///
  /// In en, this message translates to:
  /// **'City / town'**
  String get formFieldCity;

  /// No description provided for @formFieldStreet.
  ///
  /// In en, this message translates to:
  /// **'Street / area'**
  String get formFieldStreet;

  /// No description provided for @formFieldLandmark.
  ///
  /// In en, this message translates to:
  /// **'Landmark'**
  String get formFieldLandmark;

  /// No description provided for @formFieldMapLink.
  ///
  /// In en, this message translates to:
  /// **'Map link'**
  String get formFieldMapLink;

  /// No description provided for @formFieldRoadWidth.
  ///
  /// In en, this message translates to:
  /// **'Road width'**
  String get formFieldRoadWidth;

  /// No description provided for @formFieldRoadAccess.
  ///
  /// In en, this message translates to:
  /// **'Road access'**
  String get formFieldRoadAccess;

  /// No description provided for @formFieldLandShape.
  ///
  /// In en, this message translates to:
  /// **'Land shape'**
  String get formFieldLandShape;

  /// No description provided for @formFieldPlotNumber.
  ///
  /// In en, this message translates to:
  /// **'Plot number'**
  String get formFieldPlotNumber;

  /// No description provided for @formFieldLayoutName.
  ///
  /// In en, this message translates to:
  /// **'Layout name'**
  String get formFieldLayoutName;

  /// No description provided for @formFieldFlatNumber.
  ///
  /// In en, this message translates to:
  /// **'Flat number'**
  String get formFieldFlatNumber;

  /// No description provided for @formFieldUds.
  ///
  /// In en, this message translates to:
  /// **'UDS'**
  String get formFieldUds;

  /// No description provided for @formFieldBuilder.
  ///
  /// In en, this message translates to:
  /// **'Builder name'**
  String get formFieldBuilder;

  /// No description provided for @formFieldRera.
  ///
  /// In en, this message translates to:
  /// **'RERA number'**
  String get formFieldRera;

  /// No description provided for @formFieldLeaseDuration.
  ///
  /// In en, this message translates to:
  /// **'Lease duration'**
  String get formFieldLeaseDuration;

  /// No description provided for @formFieldGuidelineValue.
  ///
  /// In en, this message translates to:
  /// **'Guideline value'**
  String get formFieldGuidelineValue;

  /// No description provided for @formFieldMarketValue.
  ///
  /// In en, this message translates to:
  /// **'Market value'**
  String get formFieldMarketValue;

  /// No description provided for @formFieldBankLoan.
  ///
  /// In en, this message translates to:
  /// **'Bank loan available'**
  String get formFieldBankLoan;

  /// No description provided for @formFieldBankName.
  ///
  /// In en, this message translates to:
  /// **'Bank name'**
  String get formFieldBankName;

  /// No description provided for @formFieldLoanNotes.
  ///
  /// In en, this message translates to:
  /// **'Loan notes'**
  String get formFieldLoanNotes;

  /// No description provided for @formCustomFieldsSection.
  ///
  /// In en, this message translates to:
  /// **'Custom category fields'**
  String get formCustomFieldsSection;

  /// No description provided for @formErrGpsRange.
  ///
  /// In en, this message translates to:
  /// **'Enter valid coordinates (lat -90 to 90, lng -180 to 180)'**
  String get formErrGpsRange;

  /// No description provided for @formErrConstructionYear.
  ///
  /// In en, this message translates to:
  /// **'Year must be between 1900 and {year}'**
  String formErrConstructionYear(int year);

  /// No description provided for @formYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get formYes;

  /// No description provided for @formNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get formNo;

  /// No description provided for @formUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get formUnknown;

  /// No description provided for @formDraftFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved draft found'**
  String get formDraftFoundTitle;

  /// No description provided for @formDraftFoundBody.
  ///
  /// In en, this message translates to:
  /// **'Restore your unfinished changes saved at {time}?'**
  String formDraftFoundBody(String time);

  /// No description provided for @formRestoreDraft.
  ///
  /// In en, this message translates to:
  /// **'Restore draft'**
  String get formRestoreDraft;

  /// No description provided for @formStartFresh.
  ///
  /// In en, this message translates to:
  /// **'Start fresh'**
  String get formStartFresh;

  /// No description provided for @formDraftRestored.
  ///
  /// In en, this message translates to:
  /// **'Draft restored'**
  String get formDraftRestored;

  /// No description provided for @formGpsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Location unavailable on this device. Enter coordinates manually if needed.'**
  String get formGpsUnavailable;

  /// No description provided for @propertiesActiveTab.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get propertiesActiveTab;

  /// No description provided for @propertiesArchivedTab.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get propertiesArchivedTab;

  /// No description provided for @actionUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get actionUnarchive;

  /// No description provided for @actionShortlist.
  ///
  /// In en, this message translates to:
  /// **'Shortlist'**
  String get actionShortlist;

  /// No description provided for @actionShortlisted.
  ///
  /// In en, this message translates to:
  /// **'Shortlisted'**
  String get actionShortlisted;

  /// No description provided for @propertyUnarchived.
  ///
  /// In en, this message translates to:
  /// **'{code} moved back to active properties'**
  String propertyUnarchived(String code);

  /// No description provided for @propertiesUnarchived.
  ///
  /// In en, this message translates to:
  /// **'Properties restored'**
  String get propertiesUnarchived;

  /// No description provided for @detailAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get detailAddNote;

  /// No description provided for @detailNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Write an observation or follow-up note'**
  String get detailNoteHint;

  /// No description provided for @detailNoteSaved.
  ///
  /// In en, this message translates to:
  /// **'Note saved'**
  String get detailNoteSaved;

  /// No description provided for @detailSaveNote.
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get detailSaveNote;

  /// No description provided for @detailStatusSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Status · {status}'**
  String detailStatusSnapshot(String status);

  /// No description provided for @categoryCustomSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your custom categories'**
  String get categoryCustomSavedTitle;

  /// No description provided for @categoryFieldsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 field} other{{count} fields}}'**
  String categoryFieldsCountLabel(int count);

  /// No description provided for @categoryManageCustom.
  ///
  /// In en, this message translates to:
  /// **'Manage custom categories'**
  String get categoryManageCustom;

  /// No description provided for @docOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get docOther;

  /// No description provided for @mediaChooseDocType.
  ///
  /// In en, this message translates to:
  /// **'Document type'**
  String get mediaChooseDocType;

  /// No description provided for @mediaEditCaption.
  ///
  /// In en, this message translates to:
  /// **'Edit caption'**
  String get mediaEditCaption;

  /// No description provided for @mediaCaptionHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note or label (optional)'**
  String get mediaCaptionHint;

  /// No description provided for @mediaCaptionSaved.
  ///
  /// In en, this message translates to:
  /// **'Caption saved'**
  String get mediaCaptionSaved;

  /// No description provided for @mediaLowStorageAddWarn.
  ///
  /// In en, this message translates to:
  /// **'Low storage on this phone (< 200 MB free). Free up space if saving fails.'**
  String get mediaLowStorageAddWarn;

  /// No description provided for @customerEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get customerEmail;

  /// No description provided for @ownerWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp number'**
  String get ownerWhatsApp;

  /// No description provided for @ownerAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get ownerAddress;

  /// No description provided for @customerPreferredFacing.
  ///
  /// In en, this message translates to:
  /// **'Facing preference'**
  String get customerPreferredFacing;

  /// No description provided for @customerBankLoanRequired.
  ///
  /// In en, this message translates to:
  /// **'Bank loan required'**
  String get customerBankLoanRequired;

  /// No description provided for @customerAdditionalRequirements.
  ///
  /// In en, this message translates to:
  /// **'Additional requirements'**
  String get customerAdditionalRequirements;

  /// No description provided for @customerRequiredMinArea.
  ///
  /// In en, this message translates to:
  /// **'Min required area'**
  String get customerRequiredMinArea;

  /// No description provided for @customerRequiredMaxArea.
  ///
  /// In en, this message translates to:
  /// **'Max required area'**
  String get customerRequiredMaxArea;

  /// No description provided for @customerVisitHistory.
  ///
  /// In en, this message translates to:
  /// **'Visit history'**
  String get customerVisitHistory;

  /// No description provided for @customerNoVisits.
  ///
  /// In en, this message translates to:
  /// **'No visits recorded yet.'**
  String get customerNoVisits;

  /// No description provided for @customerLinkedProperties.
  ///
  /// In en, this message translates to:
  /// **'Linked properties'**
  String get customerLinkedProperties;

  /// No description provided for @customerLinkProperty.
  ///
  /// In en, this message translates to:
  /// **'Link property'**
  String get customerLinkProperty;

  /// No description provided for @customerNoLinkedProperties.
  ///
  /// In en, this message translates to:
  /// **'No properties linked yet.'**
  String get customerNoLinkedProperties;

  /// No description provided for @customerInterestStatus.
  ///
  /// In en, this message translates to:
  /// **'Interest status'**
  String get customerInterestStatus;

  /// No description provided for @interestInterested.
  ///
  /// In en, this message translates to:
  /// **'Interested'**
  String get interestInterested;

  /// No description provided for @interestShortlisted.
  ///
  /// In en, this message translates to:
  /// **'Shortlisted'**
  String get interestShortlisted;

  /// No description provided for @interestVisited.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get interestVisited;

  /// No description provided for @interestRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get interestRejected;

  /// No description provided for @weightsLabelFacing.
  ///
  /// In en, this message translates to:
  /// **'Facing'**
  String get weightsLabelFacing;

  /// No description provided for @weightsLabelBankLoan.
  ///
  /// In en, this message translates to:
  /// **'Bank loan'**
  String get weightsLabelBankLoan;

  /// No description provided for @weightsLabelAdditional.
  ///
  /// In en, this message translates to:
  /// **'Extra notes'**
  String get weightsLabelAdditional;

  /// No description provided for @weightsMandatoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Mandatory rules (must match for Full match)'**
  String get weightsMandatoryTitle;

  /// No description provided for @weightsBudgetTolerance.
  ///
  /// In en, this message translates to:
  /// **'Budget tolerance'**
  String get weightsBudgetTolerance;

  /// No description provided for @weightsUseGlobalDefault.
  ///
  /// In en, this message translates to:
  /// **'Use global default'**
  String get weightsUseGlobalDefault;

  /// No description provided for @matchHidePartial.
  ///
  /// In en, this message translates to:
  /// **'Full matches only'**
  String get matchHidePartial;

  /// No description provided for @matchReasonCategoryMismatch.
  ///
  /// In en, this message translates to:
  /// **'Category differs'**
  String get matchReasonCategoryMismatch;

  /// No description provided for @matchReasonBudgetMismatch.
  ///
  /// In en, this message translates to:
  /// **'Above budget'**
  String get matchReasonBudgetMismatch;

  /// No description provided for @matchReasonDistrictMismatch.
  ///
  /// In en, this message translates to:
  /// **'District differs'**
  String get matchReasonDistrictMismatch;

  /// No description provided for @matchReasonFacingMatch.
  ///
  /// In en, this message translates to:
  /// **'Facing fits'**
  String get matchReasonFacingMatch;

  /// No description provided for @matchReasonFacingMismatch.
  ///
  /// In en, this message translates to:
  /// **'Facing differs'**
  String get matchReasonFacingMismatch;

  /// No description provided for @matchReasonLoanMatch.
  ///
  /// In en, this message translates to:
  /// **'Loan available'**
  String get matchReasonLoanMatch;

  /// No description provided for @matchReasonLoanMismatch.
  ///
  /// In en, this message translates to:
  /// **'No bank loan'**
  String get matchReasonLoanMismatch;

  /// No description provided for @matchReasonAdditionalMatch.
  ///
  /// In en, this message translates to:
  /// **'Extras match'**
  String get matchReasonAdditionalMatch;

  /// No description provided for @matchReasonAdditionalMismatch.
  ///
  /// In en, this message translates to:
  /// **'Extras differ'**
  String get matchReasonAdditionalMismatch;

  /// No description provided for @formErrEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get formErrEmailInvalid;

  /// No description provided for @sortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get sortOldest;

  /// No description provided for @sortNameAZ.
  ///
  /// In en, this message translates to:
  /// **'Name: A to Z'**
  String get sortNameAZ;

  /// No description provided for @filterAreaRange.
  ///
  /// In en, this message translates to:
  /// **'Area range'**
  String get filterAreaRange;

  /// No description provided for @filterLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Village or city'**
  String get filterLocationHint;

  /// No description provided for @filterBankLoanOnly.
  ///
  /// In en, this message translates to:
  /// **'Bank loan available'**
  String get filterBankLoanOnly;

  /// No description provided for @filterLegalDocsOnly.
  ///
  /// In en, this message translates to:
  /// **'Legal documents available'**
  String get filterLegalDocsOnly;

  /// No description provided for @filterAddedDate.
  ///
  /// In en, this message translates to:
  /// **'Added date'**
  String get filterAddedDate;

  /// No description provided for @filterLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get filterLast7Days;

  /// No description provided for @filterLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get filterLast30Days;

  /// No description provided for @filterLast90Days.
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get filterLast90Days;

  /// No description provided for @searchShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more ({count} left)'**
  String searchShowMore(int count);

  /// No description provided for @compareRowRoadWidth.
  ///
  /// In en, this message translates to:
  /// **'Road width'**
  String get compareRowRoadWidth;

  /// No description provided for @compareRowWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get compareRowWater;

  /// No description provided for @compareRowElectricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get compareRowElectricity;

  /// No description provided for @compareRowBankLoan.
  ///
  /// In en, this message translates to:
  /// **'Bank loan'**
  String get compareRowBankLoan;

  /// No description provided for @compareDifferencesOnly.
  ///
  /// In en, this message translates to:
  /// **'Differences only'**
  String get compareDifferencesOnly;

  /// No description provided for @pdfFieldGuidelineValue.
  ///
  /// In en, this message translates to:
  /// **'Guideline value'**
  String get pdfFieldGuidelineValue;

  /// No description provided for @pdfFieldMarketValue.
  ///
  /// In en, this message translates to:
  /// **'Market value'**
  String get pdfFieldMarketValue;

  /// No description provided for @pdfFieldBankLoan.
  ///
  /// In en, this message translates to:
  /// **'Bank loan'**
  String get pdfFieldBankLoan;

  /// No description provided for @pdfFieldVideoThumb.
  ///
  /// In en, this message translates to:
  /// **'Video thumbnail'**
  String get pdfFieldVideoThumb;

  /// No description provided for @pdfFieldMapLink.
  ///
  /// In en, this message translates to:
  /// **'Google Maps link'**
  String get pdfFieldMapLink;

  /// No description provided for @pdfShareFilesList.
  ///
  /// In en, this message translates to:
  /// **'Files to share'**
  String get pdfShareFilesList;

  /// No description provided for @pdfShareAttachVideos.
  ///
  /// In en, this message translates to:
  /// **'Also attach property video files'**
  String get pdfShareAttachVideos;

  /// No description provided for @pdfShareSuccess.
  ///
  /// In en, this message translates to:
  /// **'Share sheet completed'**
  String get pdfShareSuccess;

  /// No description provided for @pdfVideoSeparateNote.
  ///
  /// In en, this message translates to:
  /// **'Video preview — share video file separately'**
  String get pdfVideoSeparateNote;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
