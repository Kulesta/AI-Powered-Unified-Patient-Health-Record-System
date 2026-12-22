import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenanet_patient_portal/core/api/api_client.dart';
import 'package:tenanet_patient_portal/core/l10n/locale_controller.dart';
import 'package:tenanet_patient_portal/main.dart';

TenaNetApp testApp() => TenaNetApp(
      apiClient: ApiClient(
        httpClient: MockClient((_) async => http.Response('{}', 500)),
        tokenStore: MemoryTokenStore(),
      ),
    );

void main() {
  testWidgets('TenaNetApp builds', (WidgetTester tester) async {
    await tester.pumpWidget(testApp());
    expect(find.byType(TenaNetApp), findsOneWidget);
  });

  testWidgets('all supported languages can be selected', (tester) async {
    SharedPreferences.setMockInitialValues({'locale': 'am'});
    await tester.pumpWidget(testApp());
    await tester.pumpAndSettle();

    expect(find.text('የታካሚ መገለጫዎን ያገናኙ'), findsOneWidget);

    final translations = <String, String>{
      'Afaan Oromoo': 'Piroofaayilii Dhukkubsataa Kee Walqabsiisi',
      'ትግርኛ': 'ናይ ተሓካሚ መግለጺኻ ኣራኽብ',
      'English': 'Link Your Patient Profile',
      'አማርኛ': 'የታካሚ መገለጫዎን ያገናኙ',
    };

    for (final entry in translations.entries) {
      await tester.tap(find.byType(PopupMenuButton<Locale>));
      await tester.pumpAndSettle();
      await tester.tap(find.text(entry.key).last);
      await tester.pumpAndSettle();
      expect(find.text(entry.value), findsOneWidget);
    }
  });

  test('a language selected while preferences load is not overwritten',
      () async {
    SharedPreferences.setMockInitialValues({'locale': 'am'});
    final controller = LocaleController();

    controller.setLocale(const Locale('om'));
    await Future<void>.delayed(Duration.zero);

    expect(controller.value, const Locale('om'));
    controller.dispose();
  });
}
