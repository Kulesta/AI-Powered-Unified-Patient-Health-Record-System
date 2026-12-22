import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tenanet_patient_portal/core/api/api_client.dart';
import 'package:tenanet_patient_portal/core/api/patient_api.dart';

void main() {
  test('sends patient auth, request id and language without facility scope',
      () async {
    http.Request? captured;
    final client = ApiClient(
      baseUrl: 'https://example.test/api/v1',
      tokenStore: MemoryTokenStore('patient-token'),
      languageProvider: () => 'am',
      httpClient: MockClient((request) async {
        captured = request;
        return http.Response(
          jsonEncode({
            'data': {'id': 'patient-account'},
            'meta': {'request_id': 'server-id'},
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    final result = await PatientApi(client).profile();

    expect(result, {'id': 'patient-account'});
    expect(captured!.url.path, '/api/v1/patient-app/profile');
    expect(captured!.headers['authorization'], 'Bearer patient-token');
    expect(captured!.headers['accept'], 'application/json');
    expect(captured!.headers['content-type'], 'application/json');
    expect(captured!.headers['accept-language'], 'am');
    expect(
        captured!.headers['x-request-id'],
        matches(
          RegExp(
              r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$'),
        ));
    expect(captured!.headers.containsKey('x-active-facility-id'), isFalse);
  });

  test('surfaces standard API error details', () async {
    final client = ApiClient(
      tokenStore: MemoryTokenStore('token'),
      httpClient: MockClient((_) async => http.Response(
            jsonEncode({
              'error': {
                'code': 'VALIDATION_ERROR',
                'message': 'Invalid question',
                'details': {
                  'question': ['Required']
                },
              },
            }),
            422,
            headers: {'content-type': 'application/json'},
          )),
    );

    await expectLater(
      client.post('/ai/meal-assistant/queries', body: const {}),
      throwsA(
        isA<ApiException>()
            .having((error) => error.statusCode, 'status', 422)
            .having((error) => error.code, 'code', 'VALIDATION_ERROR')
            .having((error) => error.message, 'message', 'Invalid question')
            .having((error) => error.details, 'details', {
          'question': ['Required']
        }),
      ),
    );
  });

  test('does not send protected requests without a token', () async {
    var sent = false;
    final client = ApiClient(
      tokenStore: MemoryTokenStore(),
      httpClient: MockClient((_) async {
        sent = true;
        return http.Response('{}', 200);
      }),
    );

    await expectLater(
      client.get('/patient-app/profile'),
      throwsA(isA<ApiException>()),
    );
    expect(sent, isFalse);
  });

  test('loads next appointments from the dedicated upcoming endpoint',
      () async {
    http.Request? captured;
    final client = ApiClient(
      baseUrl: 'https://example.test/api/v1',
      tokenStore: MemoryTokenStore('token'),
      httpClient: MockClient((request) async {
        captured = request;
        return http.Response(
          jsonEncode({'data': []}),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    await PatientApi(client).upcomingAppointments();

    expect(captured!.url.path, '/api/v1/patient-app/appointments/upcoming');
  });

  test('submits the documented meal query and retrieves its response/evidence',
      () async {
    final requests = <http.Request>[];
    final client = ApiClient(
      baseUrl: 'https://example.test/api/v1',
      tokenStore: MemoryTokenStore('token'),
      httpClient: MockClient((request) async {
        requests.add(request);
        final payload = switch (request.url.path) {
          '/api/v1/ai/meal-assistant/queries' => {
              'query_id': 'query-1',
              'status': 'queued',
            },
          '/api/v1/ai/meal-assistant/queries/query-1' => {
              'query_id': 'query-1',
              'status': 'completed',
            },
          '/api/v1/ai/meal-assistant/queries/query-1/response' => {
              'suggestions': [
                {'title': 'Backend meal', 'explanation': 'Backend evidence.'}
              ],
              'safety_disclaimer': 'Ask a clinician.',
            },
          '/api/v1/ai/meal-assistant/queries/query-1/evidence' => [
              {'source_title': 'Approved source'}
            ],
          _ => throw StateError('Unexpected URL ${request.url}'),
        };
        return http.Response(
          jsonEncode({'data': payload}),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    final result = await PatientApi(client).askMeal(
      question: 'What meals should I consider?',
      language: 'om',
      pollInterval: Duration.zero,
    );

    expect(jsonDecode(requests.first.body), {
      'question': 'What meals should I consider?',
      'language': 'om',
    });
    expect(requests.map((request) => request.url.path), [
      '/api/v1/ai/meal-assistant/queries',
      '/api/v1/ai/meal-assistant/queries/query-1',
      '/api/v1/ai/meal-assistant/queries/query-1/response',
      '/api/v1/ai/meal-assistant/queries/query-1/evidence',
    ]);
    expect(result['suggestions'], isNotEmpty);
    expect(result['evidence'], isA<List<dynamic>>());
  });
}
