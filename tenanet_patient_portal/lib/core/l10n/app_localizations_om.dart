// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oromo (`om`).
class AppLocalizationsOm extends AppLocalizations {
  AppLocalizationsOm([String locale = 'om']) : super(locale);

  @override
  String get appTitle => 'TenaNet Dhukkubsataa';

  @override
  String get signIn_title => 'Piroofaayilii Dhukkubsataa Kee Walqabsiisi';

  @override
  String get signIn_subtitle =>
      'Kaardii QR dhaabbataa, beellamoota, yaadachiisa qoricha, fi sanadoota hayyama dhukkubsataa mirkanaa\'an argachuuf eenyummaa kee mirkaneessi.';

  @override
  String get signIn_verifyRequiredLead => 'Mirkaneessaan Eenyummaa Barbaachisa';

  @override
  String get signIn_verifyRequiredBody =>
      'Lakkoofsa Eenyummaa Dhukkubsataa keessaa qofa galchuun gahaa miti; akkaawuntii walqabsiisuu hin danda\'u.';

  @override
  String get signIn_faydaTitle => 'Fayda Waliin Galmaa\'i';

  @override
  String get signIn_faydaSubtitle =>
      'Mirkaneessa Eenyummaa Biyoolaa Itoophiyaa';

  @override
  String get signIn_faydaButton => 'Fayda ID Waliin Itti Fufi';

  @override
  String get signIn_orLink => 'Yookaan ID Dhukkubsataa Waliin Walqabsiisi';

  @override
  String get signIn_patientId => 'ID Dhukkubsataa Keessaa *';

  @override
  String get signIn_mobile => 'Lakkoofsa Bilbilaa Galmaa\'e *';

  @override
  String get signIn_otp => 'Koodii Mirkaneessaa Hayyamame (SMS OTP) *';

  @override
  String get signIn_verifyButton =>
      'Mirkaneessi & Akkaawuntii Bilbilaa Walqabsiisi';

  @override
  String get signIn_footer =>
      'Walqabsiinsa mirkanaa\'e tokko-tokkoon · App keessatti bulchiinsi filannoo waliigaltee hin jiru';

  @override
  String home_greeting(String name) {
    return 'Akkam, $name';
  }

  @override
  String home_patientIdVerified(String patientId) {
    return '$patientId · Mirkanaa\'e';
  }

  @override
  String get home_qrCardTitle => 'Kaardii Dhukkubsataa Dijitaalaa Dhaabbataa';

  @override
  String get home_qrCardSubtitle =>
      'Seensaaf yookaan yeroo hatattamaaf QR agarsiisuuf tuqi';

  @override
  String get home_nextAppointment => 'BEELAMA ITTI AANU';

  @override
  String get home_scheduled => 'KAROORAME';

  @override
  String get home_appointmentTitle => 'Hordoffii Dhukkuba Keessaa';

  @override
  String get home_appointmentDetail =>
      'Muddee 09, 2026 · 09:30 AM (EAT) · Hospitaala Felege Hiwot';

  @override
  String get home_todayMeds => 'Qorichoota Har\'aa';

  @override
  String get home_activeCount => '2 Socho\'aa';

  @override
  String get home_medAmlodipine => 'Amlodipine 5mg';

  @override
  String get home_medAmlodipineDetail => '08:00 AM · 1 kiniinii';

  @override
  String get home_medMetformin => 'Metformin 500mg';

  @override
  String get home_medMetforminDetail => '07:00 PM · Irbaata waliin';

  @override
  String get home_taken => 'FUDHATAME';

  @override
  String get home_pending => 'EEGAA JIRA';

  @override
  String get home_sickLeaveTile => 'Sanadoota Hayyama Dhukkubsataa';

  @override
  String get home_sickLeaveCount => '1 Hayyamame';

  @override
  String get home_mealTile => 'Gargaaraa Nyaataa';

  @override
  String get home_mealSubtitle => 'Qoricha beeka';

  @override
  String get home_restrictedNote =>
      'Qorannoon, bu\'aan laaboraatorii, fi yaadannoon kilinikaa ogeeyyii fayyaa hayyamaniif qofa daangeffamaniiru.';

  @override
  String get nav_home => 'Mana';

  @override
  String get nav_qr => 'Kaardii QR';

  @override
  String get nav_meds => 'Qoricha';

  @override
  String get nav_meals => 'Nyaata';

  @override
  String get qr_title => 'Kaardii Dhukkubsataa Dhaabbataa';

  @override
  String get qr_patientName => 'Bereket Alemu';

  @override
  String get qr_patientDob => 'Guyyaa Dhalootaa: 1974-08-19 · Dhiira';

  @override
  String get qr_tokenLabel =>
      'Toockinii Barbaaduu Tajaajilaa Iftoomu (Ragaa Kilinikaa Hin Qabu)';

  @override
  String get qr_identificationLead => 'Eenyummaa Qofaaf';

  @override
  String get qr_identificationBody =>
      'QR kana scan gochuun piroofaayilii kee seensa idilee yookaan barbaacha Break-Glass yeroo hatattamaaf adda baasa. Ofii isaatiin mirgi kennuu hin danda\'u.';

  @override
  String get meds_title => 'Beellamoota & Qorichoota';

  @override
  String get meds_timezone => 'EAT (UTC+3)';

  @override
  String get meds_upcoming => 'Beellamoota Dhufan';

  @override
  String get meds_smsDelivered => 'SMS ERGAME';

  @override
  String get meds_appointmentFacility =>
      'Hospitaala Guddicha Addaa Felege Hiwot';

  @override
  String get meds_schedule => 'Sagantaa Qorichaa';

  @override
  String get meds_amlodipineDetail => 'Guyyaatti al tokko · 08:00 AM';

  @override
  String get meds_metforminDetail => 'Guyyaatti al lama · Itti aanu: 07:00 PM';

  @override
  String get meds_markTaken => 'Fudhatame Mallattoo Godhi';

  @override
  String get meds_reminderPreview => 'Dursee Ilaaluu Sagantaa Yaadachiisaa';

  @override
  String get meds_today => 'Har\'a';

  @override
  String get meds_reminderAmlodipineMetformin => 'Amlodipine 5mg + Metformin';

  @override
  String get meds_sent => 'ERGAME';

  @override
  String get meds_upcomingStatus => 'DHUFA';

  @override
  String get meds_scheduledStatus => 'KAROORAME';

  @override
  String get meds_safetyLead => 'Hubachiisa Nageenyaa';

  @override
  String get meds_safetyBody =>
      'Sagantaan qoricha hayyamame irraa dhufe. Qoricha irraa hafe gorsa doktoraa malee dachaa hin fudhatin.';

  @override
  String get sickLeave_title => 'Sanadoota Hayyama Dhukkubsataa Mirkanaa\'an';

  @override
  String get sickLeave_certId => 'CERT-2026-0812';

  @override
  String get sickLeave_approved => 'HAYYAMAME';

  @override
  String get sickLeave_certTitle => 'Waraqaa Ragaa Boqonnaa Fayyaa Guyyaa 3';

  @override
  String get sickLeave_validity =>
      'Yeroo Hojjetaa: Hagayya 14, 2026 – Hagayya 16, 2026';

  @override
  String get sickLeave_issuedBy => 'Kenne:';

  @override
  String get sickLeave_doctorName => 'Dr. Dawit Mekonnen';

  @override
  String get sickLeave_facility => 'Dhaabbata:';

  @override
  String get sickLeave_facilityName => 'Hospitaala Guddicha Addaa Felege Hiwot';

  @override
  String get sickLeave_viewButton => 'Waraqaa Ragaa Gadhiifame Ilaali';

  @override
  String get sickLeave_hiddenNote =>
      'Waraqaan ragaa doktoraan hayyamamee gadhiifame qofa asitti mul\'ata. Waraqaan qophaa\'e yookaan gaaffiin hin hayyamamne dhokatee jira.';

  @override
  String get meal_title => 'Gargaaraa Gorsa Nyaataa';

  @override
  String get meal_subtitle => 'Gargaarsa Nyaataa Odeeffannoo';

  @override
  String get meal_authorizedMeds =>
      'Qoricha Hayyamame: Amlodipine 5mg, Metformin 500mg';

  @override
  String get meal_query =>
      'Filannoon irbaata Itoophiyaa qoricha kootii waliin walsimu maali?';

  @override
  String get meal_ask => 'Gaafadhu';

  @override
  String get meal_evidenceCited => 'GORSA RAGAA WALIIN';

  @override
  String get meal_suggestionPart1 =>
      'Nyaata madaalawaa, soogidda gadi aanaa kan akka ';

  @override
  String get meal_suggestionBold => 'Injera Teff Misir Wot (misira) waliin';

  @override
  String get meal_suggestionPart2 =>
      ' fi muduraa cuunfame yaadi; qoricha Metformin galgala kee waliin fudhachuun dhukkuba garaa hir\'isa.';

  @override
  String get meal_interactionLead => 'Hubachiisa Walitti Bu\'iinsaa';

  @override
  String get meal_interactionBody =>
      'Amlodipine fudhachaa jirtuu sukkuumina greepfruut/pomelo baay\'ee hin dhugin; dhiibbaa dhiibbaa dhiigaa hir\'isuu irratti qabaachuu danda\'a';

  @override
  String get meal_source =>
      '[Madda: Qajeelfama Nyaata & Qoricha Itoophiyaa, Fooyya\'iinsa 2025]';

  @override
  String get meal_disclaimerLead => 'Gorsa Fayyaa Miti';

  @override
  String get meal_disclaimerBody =>
      'Gargaaraan kun hin qoratu, hin barreessu, hanga qorichaas hin jijjiiru. Doktora, faarmaasistii, yookaan ogeessa nyaataa kee mari\'adhu.';

  @override
  String get profile_title => 'Piroofaayilii Dhukkubsataa';

  @override
  String get profile_patientName => 'Bereket Alemu';

  @override
  String get profile_verifiedPhone =>
      'Akkaawuntii Mirkanaa\'e · Bilbila: +251 918 ••• 204';

  @override
  String get profile_mainHospital =>
      'Hospitaala Guddaa: Hospitaala Felege Hiwot';

  @override
  String get profile_nextAppointment => 'BEELAMA ITTI AANU';

  @override
  String get profile_appointmentTitle => 'Hordoffii Dhukkuba Keessaa';

  @override
  String get profile_appointmentDetail => 'Muddee 09, 2026 · 09:30 (EAT)';

  @override
  String get profile_medReminder => 'Yaadachiisa Qorichaa';

  @override
  String get profile_medAmlodipine =>
      '• Amlodipine 5mg — guyyaatti al tokko (08:00 AM)';

  @override
  String get profile_medMetformin =>
      '• Metformin 500mg — guyyaatti al lama nyaata waliin';

  @override
  String get profile_qrNote =>
      'Kaardiin QR dhaabbataa eenyummaa qofaaf tajaajila; bu\'aan kilinikaa app bilbilaa irratti hin mul\'atu.';
}
