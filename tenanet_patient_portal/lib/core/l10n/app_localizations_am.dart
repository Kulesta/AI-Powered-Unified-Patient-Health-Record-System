// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appTitle => 'TenaNet ታካሚ';

  @override
  String get signIn_title => 'የታካሚ መገለጫዎን ያገናኙ';

  @override
  String get signIn_subtitle =>
      'ቋሚ የQR ካርድዎን፣ ቀጠሮዎችዎን፣ የመድሃኒት ማስታወሻዎችዎን እና የተፈቀዱ የህመም ፈቃድ ሰነዶችዎን ለማግኘት ማንነትዎን ያረጋግጡ።';

  @override
  String get signIn_verifyRequiredLead => 'ማንነት ማረጋገጫ ያስፈልጋል';

  @override
  String get signIn_verifyRequiredBody =>
      'የውስጥ የታካሚ መለያዎን ብቻ ማስገባት በቂ አይደለም እና መለያ አያገናኝም።';

  @override
  String get signIn_faydaTitle => 'በፋይዳ ይመዝገቡ';

  @override
  String get signIn_faydaSubtitle => 'የኢትዮጵያ ብሔራዊ መታወቂያ ማረጋገጫ';

  @override
  String get signIn_faydaButton => 'በፋይዳ መታወቂያ ይቀጥሉ';

  @override
  String get signIn_orLink => 'ወይም በታካሚ መለያ ያገናኙ';

  @override
  String get signIn_patientId => 'የውስጥ የታካሚ መለያ *';

  @override
  String get signIn_mobile => 'የተመዘገበ ሞባይል ቁጥር *';

  @override
  String get signIn_otp => 'የተፈቀደ የማረጋገጫ ኮድ (SMS OTP) *';

  @override
  String get signIn_verifyButton => 'አረጋግጥ እና የሞባይል መለያ አገናኝ';

  @override
  String get signIn_footer =>
      'አንድ-ለአንድ የተረጋገጠ ግንኙነት · በመተግበሪያው ውስጥ የስምምነት-ምርጫ አስተዳደር የለም';

  @override
  String home_greeting(String name) {
    return 'ሰላም፣ $name';
  }

  @override
  String home_patientIdVerified(String patientId) {
    return '$patientId · ተረጋግጧል';
  }

  @override
  String get home_qrCardTitle => 'ቋሚ ዲጂታል የታካሚ ካርድ';

  @override
  String get home_qrCardSubtitle => 'ለመግቢያ ወይም ለአደጋ ጊዜ የQR ካርድ ለማሳየት ይንኩ';

  @override
  String get home_nextAppointment => 'ቀጣይ ቀጠሮ';

  @override
  String get home_scheduled => 'ተይዟል';

  @override
  String get home_appointmentTitle => 'የውስጥ ደዌ ክትትል';

  @override
  String get home_appointmentDetail =>
      'ታህሳስ 09, 2026 · 09:30 AM (EAT) · ፈለገ ሕይወት ሆስፒታል';

  @override
  String get home_todayMeds => 'የዛሬ መድሃኒቶች';

  @override
  String get home_activeCount => '2 ንቁ';

  @override
  String get home_medAmlodipine => 'Amlodipine 5mg';

  @override
  String get home_medAmlodipineDetail => '08:00 AM · 1 ኪኒን';

  @override
  String get home_medMetformin => 'Metformin 500mg';

  @override
  String get home_medMetforminDetail => '07:00 PM · ከእራት ጋር';

  @override
  String get home_taken => 'ተወስዷል';

  @override
  String get home_pending => 'በመጠባበቅ ላይ';

  @override
  String get home_sickLeaveTile => 'የህመም ፈቃድ ሰነዶች';

  @override
  String get home_sickLeaveCount => '1 ተፈቅዷል';

  @override
  String get home_mealTile => 'የምግብ አጋዥ';

  @override
  String get home_mealSubtitle => 'ከመድሃኒት ጋር የተዛመደ';

  @override
  String get home_restrictedNote =>
      'ምርመራዎች፣ የላቦራቶሪ ውጤቶች እና ክሊኒካዊ ማስታወሻዎች ለተፈቀደላቸው ሐኪሞች ብቻ የተገደቡ ናቸው።';

  @override
  String get nav_home => 'መነሻ';

  @override
  String get nav_qr => 'QR ካርድ';

  @override
  String get nav_meds => 'መድሃኒት';

  @override
  String get nav_meals => 'ምግብ';

  @override
  String get qr_title => 'ቋሚ የታካሚ ካርድ';

  @override
  String get qr_patientName => 'በረከት አለሙ';

  @override
  String get qr_patientDob => 'የትውልድ ቀን: 1974-08-19 · ወንድ';

  @override
  String get qr_tokenLabel => 'ግልጽ ያልሆነ የአገልጋይ ፍለጋ ቶከን (ክሊኒካዊ መረጃ የለም)';

  @override
  String get qr_identificationLead => 'ለመለየት ብቻ';

  @override
  String get qr_identificationBody =>
      'ይህን QR መቃኘት መገለጫዎን ለመደበኛ መግቢያ ወይም ለአደጋ ጊዜ Break-Glass ፍለጋ ይለያል። በራሱ መዳረሻ አይሰጥም።';

  @override
  String get meds_title => 'ቀጠሮዎች እና መድሃኒቶች';

  @override
  String get meds_timezone => 'EAT (UTC+3)';

  @override
  String get meds_upcoming => 'መጪ ቀጠሮዎች';

  @override
  String get meds_smsDelivered => 'SMS ተልኳል';

  @override
  String get meds_appointmentFacility => 'ፈለገ ሕይወት ሁለገብ ልዩ ሆስፒታል';

  @override
  String get meds_schedule => 'የመድሃኒት መርሃ ግብር';

  @override
  String get meds_amlodipineDetail => 'በቀን አንድ ጊዜ · 08:00 AM';

  @override
  String get meds_metforminDetail => 'በቀን ሁለት ጊዜ · ቀጣይ: 07:00 PM';

  @override
  String get meds_markTaken => 'ተወስዷል ምልክት አድርግ';

  @override
  String get meds_reminderPreview => 'የማስታወሻ መርሃ ግብር ቅድመ እይታ';

  @override
  String get meds_today => 'ዛሬ';

  @override
  String get meds_reminderAmlodipineMetformin => 'Amlodipine 5mg + Metformin';

  @override
  String get meds_sent => 'ተልኳል';

  @override
  String get meds_upcomingStatus => 'መጪ';

  @override
  String get meds_scheduledStatus => 'ተይዟል';

  @override
  String get meds_safetyLead => 'የደህንነት ማስታወሻ';

  @override
  String get meds_safetyBody =>
      'መርሃ ግብሮች ከተፈቀዱ የመድሃኒት ትዕዛዞች የተገኙ ናቸው። የተረሳ መጠንን ያለ ሐኪምዎ ምክር በእጥፍ አይውሰዱ።';

  @override
  String get sickLeave_title => 'የተፈቀዱ የህመም ፈቃድ ሰነዶች';

  @override
  String get sickLeave_certId => 'CERT-2026-0812';

  @override
  String get sickLeave_approved => 'ተፈቅዷል';

  @override
  String get sickLeave_certTitle => 'የ3 ቀን የህክምና እረፍት የምስክር ወረቀት';

  @override
  String get sickLeave_validity => 'የሚሰራበት ጊዜ: ነሐሴ 14, 2026 – ነሐሴ 16, 2026';

  @override
  String get sickLeave_issuedBy => 'የተሰጠው በ:';

  @override
  String get sickLeave_doctorName => 'ዶ/ር ዳዊት መኮንን';

  @override
  String get sickLeave_facility => 'ተቋም:';

  @override
  String get sickLeave_facilityName => 'ፈለገ ሕይወት ሁለገብ ልዩ ሆስፒታል';

  @override
  String get sickLeave_viewButton => 'የተለቀቀውን የምስክር ወረቀት ይመልከቱ';

  @override
  String get sickLeave_hiddenNote =>
      'በሐኪም የተፈቀዱ እና የተለቀቁ የምስክር ወረቀቶች ብቻ እዚህ ይታያሉ። ረቂቆች ወይም ያልተፈቀዱ ጥያቄዎች ተደብቀው ይቆያሉ።';

  @override
  String get meal_title => 'የምግብ ጥቆማ አጋዥ';

  @override
  String get meal_subtitle => 'መረጃ ሰጪ የአመጋገብ እርዳታ';

  @override
  String get meal_authorizedMeds =>
      'የተፈቀዱ መድሃኒቶች: Amlodipine 5mg, Metformin 500mg';

  @override
  String get meal_query => 'ከመድሃኒቶቼ ጋር የሚስማሙ የኢትዮጵያ እራት አማራጮች ምን ምን ናቸው?';

  @override
  String get meal_ask => 'ጠይቅ';

  @override
  String get meal_evidenceCited => 'በማስረጃ የተደገፈ ጥቆማ';

  @override
  String get meal_suggestionPart1 => 'እንደ ';

  @override
  String get meal_suggestionBold => 'ጤፍ እንጀራ ከምስር ወጥ ጋር';

  @override
  String get meal_suggestionPart2 =>
      ' እና የተጠበሰ አትክልት ያሉ ሚዛናዊ፣ ዝቅተኛ ጨው ያላቸውን ምግቦች ያስቡ፤ ከማታው የMetformin መጠንዎ ጋር በመውሰድ የሆድ ሕመምን ይቀንሳል።';

  @override
  String get meal_interactionLead => 'የሊቀ-ተግባር ማስታወሻ';

  @override
  String get meal_interactionBody =>
      'Amlodipine እየወሰዱ ከመጠን በላይ የወይን/ጶሞሎ ጭማቂ አይጠጡ፤ የደም ግፊትን መቀነስ ሊነካ ይችላል';

  @override
  String get meal_source => '[ምንጭ: የኢትዮጵያ ምግብ እና መድሃኒት የአመጋገብ መመሪያ, እትም 2025]';

  @override
  String get meal_disclaimerLead => 'የህክምና ምክር አይደለም';

  @override
  String get meal_disclaimerBody =>
      'ይህ አጋዥ አይመረምርም፣ አይጽፍም ወይም የመድሃኒት መጠንን አይቀይርም። ሐኪምዎን፣ ፋርማሲስትዎን ወይም የአመጋገብ ባለሙያዎን ያማክሩ።';

  @override
  String get profile_title => 'የታካሚ መገለጫ';

  @override
  String get profile_patientName => 'በረከት አለሙ';

  @override
  String get profile_verifiedPhone => 'የተረጋገጠ መለያ · ስልክ: +251 918 ••• 204';

  @override
  String get profile_mainHospital => 'ዋና ሆስፒታል: ፈለገ ሕይወት ሆስፒታል';

  @override
  String get profile_nextAppointment => 'ቀጣይ ቀጠሮ';

  @override
  String get profile_appointmentTitle => 'የውስጥ ደዌ ክትትል';

  @override
  String get profile_appointmentDetail => 'ታህሳስ 09, 2026 · 09:30 (EAT)';

  @override
  String get profile_medReminder => 'የመድሃኒት ማስታወሻ';

  @override
  String get profile_medAmlodipine =>
      '• Amlodipine 5mg — በቀን አንድ ጊዜ (08:00 AM)';

  @override
  String get profile_medMetformin => '• Metformin 500mg — በቀን ሁለት ጊዜ ከምግብ ጋር';

  @override
  String get profile_qrNote =>
      'ቋሚ የQR ካርድ ለመለየት ብቻ ያገለግላል፤ የህክምና ምርመራ ውጤቶች በሞባይል መተግበሪያ አይታዩም።';
}
