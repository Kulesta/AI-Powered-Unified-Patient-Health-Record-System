// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'TenaNet Patient';

  @override
  String get signIn_title => 'Link Your Patient Profile';

  @override
  String get signIn_subtitle =>
      'Verify your identity to access your permanent QR card, appointments, medication reminders, and approved sick-leave documents.';

  @override
  String get signIn_verifyRequiredLead => 'Identity Verification Required';

  @override
  String get signIn_verifyRequiredBody =>
      'Entering your internal Patient ID alone is insufficient and will not link an account.';

  @override
  String get signIn_faydaTitle => 'Sign Up with Fayda';

  @override
  String get signIn_faydaSubtitle => 'Ethiopian National ID verification';

  @override
  String get signIn_faydaButton => 'Continue with Fayda ID';

  @override
  String get signIn_orLink => 'OR LINK WITH PATIENT ID';

  @override
  String get signIn_patientId => 'Internal Patient ID *';

  @override
  String get signIn_mobile => 'Registered Mobile Number *';

  @override
  String get signIn_otp => 'Approved Verification Code (SMS OTP) *';

  @override
  String get signIn_verifyButton => 'Verify & Link Mobile Account';

  @override
  String get signIn_footer =>
      'One-to-one verified linkage · No consent-preference management in app';

  @override
  String home_greeting(String name) {
    return 'Selam, $name';
  }

  @override
  String home_patientIdVerified(String patientId) {
    return '$patientId · Verified';
  }

  @override
  String get home_qrCardTitle => 'Permanent Digital Patient Card';

  @override
  String get home_qrCardSubtitle => 'Tap to show opaque QR for check-in or ER';

  @override
  String get home_nextAppointment => 'NEXT APPOINTMENT';

  @override
  String get home_scheduled => 'SCHEDULED';

  @override
  String get home_appointmentTitle => 'Internal Medicine Follow-up';

  @override
  String get home_appointmentDetail =>
      'Dec 09, 2026 · 09:30 AM (EAT) · Felege Hiwot Hospital';

  @override
  String get home_todayMeds => 'Today\'s Medications';

  @override
  String get home_activeCount => '2 Active';

  @override
  String get home_medAmlodipine => 'Amlodipine 5mg';

  @override
  String get home_medAmlodipineDetail => '08:00 AM · 1 tablet';

  @override
  String get home_medMetformin => 'Metformin 500mg';

  @override
  String get home_medMetforminDetail => '07:00 PM · With dinner';

  @override
  String get home_taken => 'TAKEN';

  @override
  String get home_pending => 'PENDING';

  @override
  String get home_sickLeaveTile => 'Sick-Leave Docs';

  @override
  String get home_sickLeaveCount => '1 Approved';

  @override
  String get home_mealTile => 'Meal Assistant';

  @override
  String get home_mealSubtitle => 'Medication-aware';

  @override
  String get home_restrictedNote =>
      'Diagnoses, lab results, and clinical notes are restricted to authorized clinicians.';

  @override
  String get nav_home => 'Home';

  @override
  String get nav_qr => 'QR Card';

  @override
  String get nav_meds => 'Meds';

  @override
  String get nav_meals => 'Meals';

  @override
  String get qr_title => 'Permanent Patient Card';

  @override
  String get qr_patientName => 'Bereket Alemu';

  @override
  String get qr_patientDob => 'DOB: 1974-08-19 · Male';

  @override
  String get qr_tokenLabel => 'Opaque Server-Lookup Token (No Clinical Data)';

  @override
  String get qr_identificationLead => 'Identification Only';

  @override
  String get qr_identificationBody =>
      'Scanning this QR identifies your profile for standard check-in or emergency Break-Glass lookup. It never grants access on its own.';

  @override
  String get meds_title => 'Appointments & Medications';

  @override
  String get meds_timezone => 'EAT (UTC+3)';

  @override
  String get meds_upcoming => 'Upcoming Appointments';

  @override
  String get meds_smsDelivered => 'SMS DELIVERED';

  @override
  String get meds_appointmentFacility =>
      'Felege Hiwot Comprehensive Specialized Hospital';

  @override
  String get meds_schedule => 'Prescription Medication Schedule';

  @override
  String get meds_amlodipineDetail => 'Once daily · 08:00 AM';

  @override
  String get meds_metforminDetail => 'Twice daily · Next: 07:00 PM';

  @override
  String get meds_markTaken => 'Mark Taken';

  @override
  String get meds_reminderPreview => 'Reminder Schedule Preview';

  @override
  String get meds_today => 'Today';

  @override
  String get meds_reminderAmlodipineMetformin => 'Amlodipine 5mg + Metformin';

  @override
  String get meds_sent => 'SENT';

  @override
  String get meds_upcomingStatus => 'UPCOMING';

  @override
  String get meds_scheduledStatus => 'SCHEDULED';

  @override
  String get meds_safetyLead => 'Safety Notice';

  @override
  String get meds_safetyBody =>
      'Schedules are derived from authorized prescriptions. Never double a missed dose without consulting your doctor.';

  @override
  String get sickLeave_title => 'Approved Sick-Leave Docs';

  @override
  String get sickLeave_certId => 'CERT-2026-0812';

  @override
  String get sickLeave_approved => 'APPROVED';

  @override
  String get sickLeave_certTitle => '3 Days Medical Rest Certificate';

  @override
  String get sickLeave_validity => 'Valid: Aug 14, 2026 – Aug 16, 2026';

  @override
  String get sickLeave_issuedBy => 'Issued By:';

  @override
  String get sickLeave_doctorName => 'Dr. Dawit Mekonnen';

  @override
  String get sickLeave_facility => 'Facility:';

  @override
  String get sickLeave_facilityName =>
      'Felege Hiwot Comprehensive Specialized Hospital';

  @override
  String get sickLeave_viewButton => 'View Released Certificate';

  @override
  String get sickLeave_hiddenNote =>
      'Only clinician-approved and released certificates are visible here. Drafts or unapproved requests remain hidden.';

  @override
  String get meal_title => 'Meal Suggestion Assistant';

  @override
  String get meal_subtitle => 'Informational Dietary Aid';

  @override
  String get meal_authorizedMeds =>
      'Authorized Meds: Amlodipine 5mg, Metformin 500mg';

  @override
  String get meal_query => 'What Ethiopian dinner options fit my medications?';

  @override
  String get meal_ask => 'Ask';

  @override
  String get meal_evidenceCited => 'EVIDENCE-CITED SUGGESTION';

  @override
  String get meal_suggestionPart1 =>
      'Consider balanced, low-sodium meals such as ';

  @override
  String get meal_suggestionBold => 'Teff Injera with Misir Wot (lentils)';

  @override
  String get meal_suggestionPart2 =>
      ' and steamed greens, taken alongside your evening Metformin dose to reduce stomach upset.';

  @override
  String get meal_interactionLead => 'Potential Interaction Note';

  @override
  String get meal_interactionBody =>
      'Avoid excessive grapefruit/pomelo juice while taking Amlodipine, as it may affect blood-pressure lowering';

  @override
  String get meal_source =>
      '[Source: Ethiopian Food & Drug Dietary Guide, Rev. 2025]';

  @override
  String get meal_disclaimerLead => 'Not Medical Advice';

  @override
  String get meal_disclaimerBody =>
      'This assistant does not diagnose, prescribe, or change medication dosages. Consult your doctor, pharmacist, or dietitian.';

  @override
  String get profile_title => 'Patient Profile';

  @override
  String get profile_patientName => 'Bereket Alemu';

  @override
  String get profile_verifiedPhone =>
      'Verified account · Phone: +251 918 ••• 204';

  @override
  String get profile_mainHospital => 'Main Hospital: Felege Hiwot Hospital';

  @override
  String get profile_nextAppointment => 'NEXT APPOINTMENT';

  @override
  String get profile_appointmentTitle => 'Internal Medicine Follow-up';

  @override
  String get profile_appointmentDetail => 'Dec 09, 2026 · 09:30 (EAT)';

  @override
  String get profile_medReminder => 'Medication Reminder';

  @override
  String get profile_medAmlodipine =>
      '• Amlodipine 5mg — once daily (08:00 AM)';

  @override
  String get profile_medMetformin =>
      '• Metformin 500mg — twice daily with food';

  @override
  String get profile_qrNote =>
      'The permanent QR card is for identification only; clinical results are not shown in the mobile app.';
}
