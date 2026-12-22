// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tigrinya (`ti`).
class AppLocalizationsTi extends AppLocalizations {
  AppLocalizationsTi([String locale = 'ti']) : super(locale);

  @override
  String get appTitle => 'TenaNet ተሓካሚ';

  @override
  String get signIn_title => 'ናይ ተሓካሚ መግለጺኻ ኣራኽብ';

  @override
  String get signIn_subtitle =>
      'ቀዋሚ ካርድ QRኻ፣ ቆጸራታትካ፣ ተዘኻኽሮ መድሃኒትካን ተፈቀዱ ሰነዳት ፈቃድ ሕማምን ንምርካብ መንነትካ ኣረጋግጽ።';

  @override
  String get signIn_verifyRequiredLead => 'ምርግጋጽ መንነት የድሊ';

  @override
  String get signIn_verifyRequiredBody =>
      'ናይ ውሽጢ ተሓካሚ መለለይካ ጥራይ ከም ዝኣተኻ ኣኽሊ ኣይኮነን፡ ኣካውንት ኣየራኽብን።';

  @override
  String get signIn_faydaTitle => 'ብፋይዳ ተመዝገብ';

  @override
  String get signIn_faydaSubtitle => 'ምርግጋጽ ሃገራዊ መንነት ኢትዮጵያ';

  @override
  String get signIn_faydaButton => 'ብፋይዳ መንነት ቀጽል';

  @override
  String get signIn_orLink => 'ወይ ብተሓካሚ መለለይ ኣራኽብ';

  @override
  String get signIn_patientId => 'ናይ ውሽጢ ተሓካሚ መለለይ *';

  @override
  String get signIn_mobile => 'ዝተመዝገበ ቁጽሪ ሞባይል *';

  @override
  String get signIn_otp => 'ተፈቀደ ኮድ ምርግጋጽ (SMS OTP) *';

  @override
  String get signIn_verifyButton => 'ኣረጋግጽ እሞ ናይ ሞባይል ኣካውንት ኣራኽብ';

  @override
  String get signIn_footer =>
      'ሓደ-ን-ሓደ ዝተረጋገጸ ምሕረት · ኣብ ኣፕ ውሽጢ ኣስተዳደር ምርጫ ስምምዕ የለን';

  @override
  String home_greeting(String name) {
    return 'ሰላም፣ $name';
  }

  @override
  String home_patientIdVerified(String patientId) {
    return '$patientId · ተረጋገጸ';
  }

  @override
  String get home_qrCardTitle => 'ቀዋሚ ዲጂታል ካርድ ተሓካሚ';

  @override
  String get home_qrCardSubtitle => 'ንመእተዊ ወይ ንኣደጋ ጊዜ ካርድ QR ንምርኣይ ጠውቕ';

  @override
  String get home_nextAppointment => 'ቀጻሊ ቆጸራ';

  @override
  String get home_scheduled => 'ተመዲቡ';

  @override
  String get home_appointmentTitle => 'ናይ ውሽጢ ሕማም ክትትል';

  @override
  String get home_appointmentDetail =>
      'ታሕሳስ 09, 2026 · 09:30 AM (EAT) · ፈለገ ሕይወት ሆስፒታል';

  @override
  String get home_todayMeds => 'ናይ ሎሚ መድሃኒታት';

  @override
  String get home_activeCount => '2 ንጡፍ';

  @override
  String get home_medAmlodipine => 'Amlodipine 5mg';

  @override
  String get home_medAmlodipineDetail => '08:00 AM · 1 ኪኒን';

  @override
  String get home_medMetformin => 'Metformin 500mg';

  @override
  String get home_medMetforminDetail => '07:00 PM · ምስ ድራር';

  @override
  String get home_taken => 'ተወሲዱ';

  @override
  String get home_pending => 'ኣብ ትጽቢት';

  @override
  String get home_sickLeaveTile => 'ሰነዳት ፈቃድ ሕማም';

  @override
  String get home_sickLeaveCount => '1 ተፈቀደ';

  @override
  String get home_mealTile => 'ሓጋዚ ምግቢ';

  @override
  String get home_mealSubtitle => 'ምስ መድሃኒት ዝተተሓሓዘ';

  @override
  String get home_restrictedNote =>
      'ምርመራታት፣ ውጽኢት ላቦራቶሪን ክሊኒካዊ መዘኻኸሪታትን ንተፈቀዱ ሓኪማት ጥራይ ዝተሓገዙ እዮም።';

  @override
  String get nav_home => 'መእተዊ';

  @override
  String get nav_qr => 'ካርድ QR';

  @override
  String get nav_meds => 'መድሃኒት';

  @override
  String get nav_meals => 'ምግቢ';

  @override
  String get qr_title => 'ቀዋሚ ካርድ ተሓካሚ';

  @override
  String get qr_patientName => 'በረከት ኣለሙ';

  @override
  String get qr_patientDob => 'ዕለት ልደት: 1974-08-19 · ተባዕታይ';

  @override
  String get qr_tokenLabel => 'ግሉጽ ዘይኮነ ቶከን ፍልጠት ኣገልጋይ (ክሊኒካዊ መረጃ የለን)';

  @override
  String get qr_identificationLead => 'ንመለለዪ ጥራይ';

  @override
  String get qr_identificationBody =>
      'እዚ QR ምልካይ መግለጺኻ ንልሙድ መእተዊ ወይ ንኣደጋ ጊዜ Break-Glass ፍልጠት ይለልየሉ። ባዕሉ መእተዊ ኣይህብን።';

  @override
  String get meds_title => 'ቆጸራታት እና መድሃኒታት';

  @override
  String get meds_timezone => 'EAT (UTC+3)';

  @override
  String get meds_upcoming => 'መጻኢ ቆጸራታት';

  @override
  String get meds_smsDelivered => 'SMS ተላእኩ';

  @override
  String get meds_appointmentFacility => 'ፈለገ ሕይወት ሁለገብ ልዩ ሆስፒታል';

  @override
  String get meds_schedule => 'መርሃ ግብሪ መድሃኒት';

  @override
  String get meds_amlodipineDetail => 'በቀን ሓደ ግዜ · 08:00 AM';

  @override
  String get meds_metforminDetail => 'በቀን ክልተ ግዜ · ቀጻሊ: 07:00 PM';

  @override
  String get meds_markTaken => 'ተወሲዱ ምልክት ግበር';

  @override
  String get meds_reminderPreview => 'ቅድመ ትርኢት መርሃ ግብሪ ተዘኻኽሮ';

  @override
  String get meds_today => 'ሎሚ';

  @override
  String get meds_reminderAmlodipineMetformin => 'Amlodipine 5mg + Metformin';

  @override
  String get meds_sent => 'ተላእኩ';

  @override
  String get meds_upcomingStatus => 'መጻኢ';

  @override
  String get meds_scheduledStatus => 'ተመዲቡ';

  @override
  String get meds_safetyLead => 'መዘኻኸሪ ድሕንነት';

  @override
  String get meds_safetyBody =>
      'መርሃ ግብሪታት ካብ ተፈቀዱ ትእዛዛት መድሃኒት ዝተረኽቡ እዮም። ዝረሳዕካዮ መጠን ብዘይ ምኽሪ ሓኪምካ ብዕጽፊ ኣይትውሰድ።';

  @override
  String get sickLeave_title => 'ተፈቀዱ ሰነዳት ፈቃድ ሕማም';

  @override
  String get sickLeave_certId => 'CERT-2026-0812';

  @override
  String get sickLeave_approved => 'ተፈቀደ';

  @override
  String get sickLeave_certTitle => 'ናይ 3 መዓልቲ ምስክር ወረቐት ዕረፍቲ ሕክምና';

  @override
  String get sickLeave_validity => 'ዝሰርሓሉ ግዜ: ነሓሰ 14, 2026 – ነሓሰ 16, 2026';

  @override
  String get sickLeave_issuedBy => 'ዝተዋህበ ብ:';

  @override
  String get sickLeave_doctorName => 'ዶ/ር ዳዊት መኮንን';

  @override
  String get sickLeave_facility => 'ተቋም:';

  @override
  String get sickLeave_facilityName => 'ፈለገ ሕይወት ሁለገብ ልዩ ሆስፒታል';

  @override
  String get sickLeave_viewButton => 'ዝተለቐቐ ምስክር ወረቐት ርአ';

  @override
  String get sickLeave_hiddenNote =>
      'ብሓኪም ዝተፈቀዱን ዝተለቐቑን ምስክር ወረቐታት ጥራይ ኣብዚ ይርአዩ። ረቂቓት ወይ ዘይተፈቀዱ ሕቶታት ተሸፊኖም ይጸንሑ።';

  @override
  String get meal_title => 'ሓጋዚ ምኽሪ ምግቢ';

  @override
  String get meal_subtitle => 'መረጃ ዝህብ ሓገዝ ኣመጋግባ';

  @override
  String get meal_authorizedMeds =>
      'ተፈቀዱ መድሃኒታት: Amlodipine 5mg, Metformin 500mg';

  @override
  String get meal_query => 'ምስ መድሃኒተይ ዝሰማማዕ ናይ ኢትዮጵያ ድራር ኣማራጺታት እንታይ እዮም?';

  @override
  String get meal_ask => 'ሕተት';

  @override
  String get meal_evidenceCited => 'ብመርትዖ ዝተደገፈ ምኽሪ';

  @override
  String get meal_suggestionPart1 => 'ከም ';

  @override
  String get meal_suggestionBold => 'ጤፍ እንጀራ ምስ ምስር ወጥ';

  @override
  String get meal_suggestionPart2 =>
      ' እና ዝተሳዕሰዐ ኣሕምልቲ ዝኣመሰሉ ሚዛናዊ፣ ትሑት ጨው ዘለዎም ምግቢታት ሕሰብ፤ ምስ ናይ ምሸት መጠን Metforminካ ብምውሳድ ሕመም ከስምዓካ ይከላኸል።';

  @override
  String get meal_interactionLead => 'መዘኻኸሪ ከቢድ ተጽዕኖ';

  @override
  String get meal_interactionBody =>
      'Amlodipine እና እና ንክትወስድ ከለኻ ካብ መጠን ንላዕሊ ጽማቂ ወይኒ/ጶሞሎ ኣይትስተ፤ ንምንካይ ጸቕጢ ደም ክጸልዎ ይኽእል';

  @override
  String get meal_source => '[ምንጪ: መምርሒ ኣመጋግባ ምግብን መድሃኒትን ኢትዮጵያ, እትም 2025]';

  @override
  String get meal_disclaimerLead => 'ናይ ሕክምና ምኽሪ ኣይኮነን';

  @override
  String get meal_disclaimerBody =>
      'እዚ ሓጋዚ ኣይመርምርን፣ ኣይጽሕፍን ወይ መጠን መድሃኒት ኣይቕይርን። ሓኪምካ፣ ፋርማሲስትካ ወይ ባለሙያ ኣመጋግባ ኣማኽር።';

  @override
  String get profile_title => 'መግለጺ ተሓካሚ';

  @override
  String get profile_patientName => 'በረከት ኣለሙ';

  @override
  String get profile_verifiedPhone => 'ዝተረጋገጸ ኣካውንት · ስልኪ: +251 918 ••• 204';

  @override
  String get profile_mainHospital => 'ቀንዲ ሆስፒታል: ፈለገ ሕይወት ሆስፒታል';

  @override
  String get profile_nextAppointment => 'ቀጻሊ ቆጸራ';

  @override
  String get profile_appointmentTitle => 'ናይ ውሽጢ ሕማም ክትትል';

  @override
  String get profile_appointmentDetail => 'ታሕሳስ 09, 2026 · 09:30 (EAT)';

  @override
  String get profile_medReminder => 'ተዘኻኽሮ መድሃኒት';

  @override
  String get profile_medAmlodipine => '• Amlodipine 5mg — በቀን ሓደ ግዜ (08:00 AM)';

  @override
  String get profile_medMetformin => '• Metformin 500mg — በቀን ክልተ ግዜ ምስ ምግቢ';

  @override
  String get profile_qrNote =>
      'ቀዋሚ ካርድ QR ንመለለዪ ጥራይ ይጠቅም፤ ክሊኒካዊ ውጽኢታት ኣብ ሞባይል ኣፕ ኣይርአዩን።';
}
