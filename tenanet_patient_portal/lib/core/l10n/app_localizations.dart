import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_en.dart';
import 'app_localizations_om.dart';
import 'app_localizations_ti.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('am'),
    Locale('en'),
    Locale('om'),
    Locale('ti')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'TenaNet Patient'**
  String get appTitle;

  /// No description provided for @signIn_title.
  ///
  /// In en, this message translates to:
  /// **'Link Your Patient Profile'**
  String get signIn_title;

  /// No description provided for @signIn_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your identity to access your permanent QR card, appointments, medication reminders, and approved sick-leave documents.'**
  String get signIn_subtitle;

  /// No description provided for @signIn_verifyRequiredLead.
  ///
  /// In en, this message translates to:
  /// **'Identity Verification Required'**
  String get signIn_verifyRequiredLead;

  /// No description provided for @signIn_verifyRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'Entering your internal Patient ID alone is insufficient and will not link an account.'**
  String get signIn_verifyRequiredBody;

  /// No description provided for @signIn_faydaTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign Up with Fayda'**
  String get signIn_faydaTitle;

  /// No description provided for @signIn_faydaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ethiopian National ID verification'**
  String get signIn_faydaSubtitle;

  /// No description provided for @signIn_faydaButton.
  ///
  /// In en, this message translates to:
  /// **'Continue with Fayda ID'**
  String get signIn_faydaButton;

  /// No description provided for @signIn_orLink.
  ///
  /// In en, this message translates to:
  /// **'OR LINK WITH PATIENT ID'**
  String get signIn_orLink;

  /// No description provided for @signIn_patientId.
  ///
  /// In en, this message translates to:
  /// **'Internal Patient ID *'**
  String get signIn_patientId;

  /// No description provided for @signIn_mobile.
  ///
  /// In en, this message translates to:
  /// **'Registered Mobile Number *'**
  String get signIn_mobile;

  /// No description provided for @signIn_otp.
  ///
  /// In en, this message translates to:
  /// **'Approved Verification Code (SMS OTP) *'**
  String get signIn_otp;

  /// No description provided for @signIn_verifyButton.
  ///
  /// In en, this message translates to:
  /// **'Verify & Link Mobile Account'**
  String get signIn_verifyButton;

  /// No description provided for @signIn_footer.
  ///
  /// In en, this message translates to:
  /// **'One-to-one verified linkage · No consent-preference management in app'**
  String get signIn_footer;

  /// No description provided for @home_greeting.
  ///
  /// In en, this message translates to:
  /// **'Selam, {name}'**
  String home_greeting(String name);

  /// No description provided for @home_patientIdVerified.
  ///
  /// In en, this message translates to:
  /// **'{patientId} · Verified'**
  String home_patientIdVerified(String patientId);

  /// No description provided for @home_qrCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanent Digital Patient Card'**
  String get home_qrCardTitle;

  /// No description provided for @home_qrCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to show opaque QR for check-in or ER'**
  String get home_qrCardSubtitle;

  /// No description provided for @home_nextAppointment.
  ///
  /// In en, this message translates to:
  /// **'NEXT APPOINTMENT'**
  String get home_nextAppointment;

  /// No description provided for @home_scheduled.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULED'**
  String get home_scheduled;

  /// No description provided for @home_appointmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Internal Medicine Follow-up'**
  String get home_appointmentTitle;

  /// No description provided for @home_appointmentDetail.
  ///
  /// In en, this message translates to:
  /// **'Dec 09, 2026 · 09:30 AM (EAT) · Felege Hiwot Hospital'**
  String get home_appointmentDetail;

  /// No description provided for @home_todayMeds.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Medications'**
  String get home_todayMeds;

  /// No description provided for @home_activeCount.
  ///
  /// In en, this message translates to:
  /// **'2 Active'**
  String get home_activeCount;

  /// No description provided for @home_medAmlodipine.
  ///
  /// In en, this message translates to:
  /// **'Amlodipine 5mg'**
  String get home_medAmlodipine;

  /// No description provided for @home_medAmlodipineDetail.
  ///
  /// In en, this message translates to:
  /// **'08:00 AM · 1 tablet'**
  String get home_medAmlodipineDetail;

  /// No description provided for @home_medMetformin.
  ///
  /// In en, this message translates to:
  /// **'Metformin 500mg'**
  String get home_medMetformin;

  /// No description provided for @home_medMetforminDetail.
  ///
  /// In en, this message translates to:
  /// **'07:00 PM · With dinner'**
  String get home_medMetforminDetail;

  /// No description provided for @home_taken.
  ///
  /// In en, this message translates to:
  /// **'TAKEN'**
  String get home_taken;

  /// No description provided for @home_pending.
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get home_pending;

  /// No description provided for @home_sickLeaveTile.
  ///
  /// In en, this message translates to:
  /// **'Sick-Leave Docs'**
  String get home_sickLeaveTile;

  /// No description provided for @home_sickLeaveCount.
  ///
  /// In en, this message translates to:
  /// **'1 Approved'**
  String get home_sickLeaveCount;

  /// No description provided for @home_mealTile.
  ///
  /// In en, this message translates to:
  /// **'Meal Assistant'**
  String get home_mealTile;

  /// No description provided for @home_mealSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Medication-aware'**
  String get home_mealSubtitle;

  /// No description provided for @home_restrictedNote.
  ///
  /// In en, this message translates to:
  /// **'Diagnoses, lab results, and clinical notes are restricted to authorized clinicians.'**
  String get home_restrictedNote;

  /// No description provided for @nav_home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get nav_home;

  /// No description provided for @nav_qr.
  ///
  /// In en, this message translates to:
  /// **'QR Card'**
  String get nav_qr;

  /// No description provided for @nav_meds.
  ///
  /// In en, this message translates to:
  /// **'Meds'**
  String get nav_meds;

  /// No description provided for @nav_meals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get nav_meals;

  /// No description provided for @qr_title.
  ///
  /// In en, this message translates to:
  /// **'Permanent Patient Card'**
  String get qr_title;

  /// No description provided for @qr_patientName.
  ///
  /// In en, this message translates to:
  /// **'Bereket Alemu'**
  String get qr_patientName;

  /// No description provided for @qr_patientDob.
  ///
  /// In en, this message translates to:
  /// **'DOB: 1974-08-19 · Male'**
  String get qr_patientDob;

  /// No description provided for @qr_tokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Opaque Server-Lookup Token (No Clinical Data)'**
  String get qr_tokenLabel;

  /// No description provided for @qr_identificationLead.
  ///
  /// In en, this message translates to:
  /// **'Identification Only'**
  String get qr_identificationLead;

  /// No description provided for @qr_identificationBody.
  ///
  /// In en, this message translates to:
  /// **'Scanning this QR identifies your profile for standard check-in or emergency Break-Glass lookup. It never grants access on its own.'**
  String get qr_identificationBody;

  /// No description provided for @meds_title.
  ///
  /// In en, this message translates to:
  /// **'Appointments & Medications'**
  String get meds_title;

  /// No description provided for @meds_timezone.
  ///
  /// In en, this message translates to:
  /// **'EAT (UTC+3)'**
  String get meds_timezone;

  /// No description provided for @meds_upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Appointments'**
  String get meds_upcoming;

  /// No description provided for @meds_smsDelivered.
  ///
  /// In en, this message translates to:
  /// **'SMS DELIVERED'**
  String get meds_smsDelivered;

  /// No description provided for @meds_appointmentFacility.
  ///
  /// In en, this message translates to:
  /// **'Felege Hiwot Comprehensive Specialized Hospital'**
  String get meds_appointmentFacility;

  /// No description provided for @meds_schedule.
  ///
  /// In en, this message translates to:
  /// **'Prescription Medication Schedule'**
  String get meds_schedule;

  /// No description provided for @meds_amlodipineDetail.
  ///
  /// In en, this message translates to:
  /// **'Once daily · 08:00 AM'**
  String get meds_amlodipineDetail;

  /// No description provided for @meds_metforminDetail.
  ///
  /// In en, this message translates to:
  /// **'Twice daily · Next: 07:00 PM'**
  String get meds_metforminDetail;

  /// No description provided for @meds_markTaken.
  ///
  /// In en, this message translates to:
  /// **'Mark Taken'**
  String get meds_markTaken;

  /// No description provided for @meds_reminderPreview.
  ///
  /// In en, this message translates to:
  /// **'Reminder Schedule Preview'**
  String get meds_reminderPreview;

  /// No description provided for @meds_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get meds_today;

  /// No description provided for @meds_reminderAmlodipineMetformin.
  ///
  /// In en, this message translates to:
  /// **'Amlodipine 5mg + Metformin'**
  String get meds_reminderAmlodipineMetformin;

  /// No description provided for @meds_sent.
  ///
  /// In en, this message translates to:
  /// **'SENT'**
  String get meds_sent;

  /// No description provided for @meds_upcomingStatus.
  ///
  /// In en, this message translates to:
  /// **'UPCOMING'**
  String get meds_upcomingStatus;

  /// No description provided for @meds_scheduledStatus.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULED'**
  String get meds_scheduledStatus;

  /// No description provided for @meds_safetyLead.
  ///
  /// In en, this message translates to:
  /// **'Safety Notice'**
  String get meds_safetyLead;

  /// No description provided for @meds_safetyBody.
  ///
  /// In en, this message translates to:
  /// **'Schedules are derived from authorized prescriptions. Never double a missed dose without consulting your doctor.'**
  String get meds_safetyBody;

  /// No description provided for @sickLeave_title.
  ///
  /// In en, this message translates to:
  /// **'Approved Sick-Leave Docs'**
  String get sickLeave_title;

  /// No description provided for @sickLeave_certId.
  ///
  /// In en, this message translates to:
  /// **'CERT-2026-0812'**
  String get sickLeave_certId;

  /// No description provided for @sickLeave_approved.
  ///
  /// In en, this message translates to:
  /// **'APPROVED'**
  String get sickLeave_approved;

  /// No description provided for @sickLeave_certTitle.
  ///
  /// In en, this message translates to:
  /// **'3 Days Medical Rest Certificate'**
  String get sickLeave_certTitle;

  /// No description provided for @sickLeave_validity.
  ///
  /// In en, this message translates to:
  /// **'Valid: Aug 14, 2026 – Aug 16, 2026'**
  String get sickLeave_validity;

  /// No description provided for @sickLeave_issuedBy.
  ///
  /// In en, this message translates to:
  /// **'Issued By:'**
  String get sickLeave_issuedBy;

  /// No description provided for @sickLeave_doctorName.
  ///
  /// In en, this message translates to:
  /// **'Dr. Dawit Mekonnen'**
  String get sickLeave_doctorName;

  /// No description provided for @sickLeave_facility.
  ///
  /// In en, this message translates to:
  /// **'Facility:'**
  String get sickLeave_facility;

  /// No description provided for @sickLeave_facilityName.
  ///
  /// In en, this message translates to:
  /// **'Felege Hiwot Comprehensive Specialized Hospital'**
  String get sickLeave_facilityName;

  /// No description provided for @sickLeave_viewButton.
  ///
  /// In en, this message translates to:
  /// **'View Released Certificate'**
  String get sickLeave_viewButton;

  /// No description provided for @sickLeave_hiddenNote.
  ///
  /// In en, this message translates to:
  /// **'Only clinician-approved and released certificates are visible here. Drafts or unapproved requests remain hidden.'**
  String get sickLeave_hiddenNote;

  /// No description provided for @meal_title.
  ///
  /// In en, this message translates to:
  /// **'Meal Suggestion Assistant'**
  String get meal_title;

  /// No description provided for @meal_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Informational Dietary Aid'**
  String get meal_subtitle;

  /// No description provided for @meal_authorizedMeds.
  ///
  /// In en, this message translates to:
  /// **'Authorized Meds: Amlodipine 5mg, Metformin 500mg'**
  String get meal_authorizedMeds;

  /// No description provided for @meal_query.
  ///
  /// In en, this message translates to:
  /// **'What Ethiopian dinner options fit my medications?'**
  String get meal_query;

  /// No description provided for @meal_ask.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get meal_ask;

  /// No description provided for @meal_evidenceCited.
  ///
  /// In en, this message translates to:
  /// **'EVIDENCE-CITED SUGGESTION'**
  String get meal_evidenceCited;

  /// No description provided for @meal_suggestionPart1.
  ///
  /// In en, this message translates to:
  /// **'Consider balanced, low-sodium meals such as '**
  String get meal_suggestionPart1;

  /// No description provided for @meal_suggestionBold.
  ///
  /// In en, this message translates to:
  /// **'Teff Injera with Misir Wot (lentils)'**
  String get meal_suggestionBold;

  /// No description provided for @meal_suggestionPart2.
  ///
  /// In en, this message translates to:
  /// **' and steamed greens, taken alongside your evening Metformin dose to reduce stomach upset.'**
  String get meal_suggestionPart2;

  /// No description provided for @meal_interactionLead.
  ///
  /// In en, this message translates to:
  /// **'Potential Interaction Note'**
  String get meal_interactionLead;

  /// No description provided for @meal_interactionBody.
  ///
  /// In en, this message translates to:
  /// **'Avoid excessive grapefruit/pomelo juice while taking Amlodipine, as it may affect blood-pressure lowering'**
  String get meal_interactionBody;

  /// No description provided for @meal_source.
  ///
  /// In en, this message translates to:
  /// **'[Source: Ethiopian Food & Drug Dietary Guide, Rev. 2025]'**
  String get meal_source;

  /// No description provided for @meal_disclaimerLead.
  ///
  /// In en, this message translates to:
  /// **'Not Medical Advice'**
  String get meal_disclaimerLead;

  /// No description provided for @meal_disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'This assistant does not diagnose, prescribe, or change medication dosages. Consult your doctor, pharmacist, or dietitian.'**
  String get meal_disclaimerBody;

  /// No description provided for @profile_title.
  ///
  /// In en, this message translates to:
  /// **'Patient Profile'**
  String get profile_title;

  /// No description provided for @profile_patientName.
  ///
  /// In en, this message translates to:
  /// **'Bereket Alemu'**
  String get profile_patientName;

  /// No description provided for @profile_verifiedPhone.
  ///
  /// In en, this message translates to:
  /// **'Verified account · Phone: +251 918 ••• 204'**
  String get profile_verifiedPhone;

  /// No description provided for @profile_mainHospital.
  ///
  /// In en, this message translates to:
  /// **'Main Hospital: Felege Hiwot Hospital'**
  String get profile_mainHospital;

  /// No description provided for @profile_nextAppointment.
  ///
  /// In en, this message translates to:
  /// **'NEXT APPOINTMENT'**
  String get profile_nextAppointment;

  /// No description provided for @profile_appointmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Internal Medicine Follow-up'**
  String get profile_appointmentTitle;

  /// No description provided for @profile_appointmentDetail.
  ///
  /// In en, this message translates to:
  /// **'Dec 09, 2026 · 09:30 (EAT)'**
  String get profile_appointmentDetail;

  /// No description provided for @profile_medReminder.
  ///
  /// In en, this message translates to:
  /// **'Medication Reminder'**
  String get profile_medReminder;

  /// No description provided for @profile_medAmlodipine.
  ///
  /// In en, this message translates to:
  /// **'• Amlodipine 5mg — once daily (08:00 AM)'**
  String get profile_medAmlodipine;

  /// No description provided for @profile_medMetformin.
  ///
  /// In en, this message translates to:
  /// **'• Metformin 500mg — twice daily with food'**
  String get profile_medMetformin;

  /// No description provided for @profile_qrNote.
  ///
  /// In en, this message translates to:
  /// **'The permanent QR card is for identification only; clinical results are not shown in the mobile app.'**
  String get profile_qrNote;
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
      <String>['am', 'en', 'om', 'ti'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return AppLocalizationsAm();
    case 'en':
      return AppLocalizationsEn();
    case 'om':
      return AppLocalizationsOm();
    case 'ti':
      return AppLocalizationsTi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
