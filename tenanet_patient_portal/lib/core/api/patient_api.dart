import 'api_client.dart';

class PatientApi {
  const PatientApi(this.client);

  final ApiClient client;

  Future<dynamic> currentPatient() => client.get('/patient-auth/me');

  Future<dynamic> profile() => client.get('/patient-app/profile');

  Future<dynamic> appointments() => client.get('/patient-app/appointments');

  Future<dynamic> upcomingAppointments() =>
      client.get('/patient-app/appointments/upcoming');

  Future<dynamic> reminders() =>
      client.get('/patient-app/medication-reminders');

  Future<dynamic> releasedDocuments() =>
      client.get('/patient-app/released-documents');

  Future<dynamic> notifications() => client.get('/patient-app/notifications');

  Future<dynamic> patientCard() => client.get('/patient-app/patient-card');

  Future<dynamic> refreshPatientCard() => client.post('/patient-card/refresh');

  Future<Map<String, dynamic>> askMeal({
    required String question,
    required String language,
    Duration pollInterval = const Duration(seconds: 1),
    int maxPolls = 30,
  }) async {
    final submitted = asMap(await client.post(
      '/ai/meal-assistant/queries',
      body: {'question': question, 'language': language},
    ));
    final queryId = submitted['query_id']?.toString();
    if (queryId == null || queryId.isEmpty) {
      throw const ApiException(
        'The meal assistant did not return a query identifier.',
      );
    }

    var status = submitted['status']?.toString() ?? '';
    var query = submitted;
    for (var attempt = 0;
        status != 'completed' &&
            status != 'failed' &&
            status != 'cancelled' &&
            attempt < maxPolls;
        attempt++) {
      await Future<void>.delayed(pollInterval);
      query = asMap(await client.get(
        '/ai/meal-assistant/queries/${Uri.encodeComponent(queryId)}',
      ));
      status = query['status']?.toString() ?? '';
    }
    if (status != 'completed') {
      if (status == 'failed' || status == 'cancelled') {
        throw ApiException(
          query['message']?.toString() ??
              'The meal suggestion request did not complete.',
        );
      }
      throw const ApiException(
        'The meal suggestion is still processing. Please try again later.',
      );
    }

    final response = asMap(await client.get(
      '/ai/meal-assistant/queries/${Uri.encodeComponent(queryId)}/response',
    ));
    final evidence = await client.get(
      '/ai/meal-assistant/queries/${Uri.encodeComponent(queryId)}/evidence',
    );
    return {
      ...response,
      if (evidence != null) 'evidence': evidence,
      'status': 'completed',
    };
  }

  static Map<String, dynamic> asMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return value.map((key, value) => MapEntry('$key', value));
    return <String, dynamic>{};
  }

  static List<Map<String, dynamic>> asList(dynamic value) {
    if (value is List) {
      return value
          .whereType<Map>()
          .map((item) => item.map((key, value) => MapEntry('$key', value)))
          .toList();
    }
    if (value is Map) {
      final map = asMap(value);
      final nested = map['items'] ?? map['data'];
      if (nested is List) return asList(nested);
    }
    return const [];
  }

  static String field(Map<String, dynamic> value, List<String> keys,
      {String fallback = ''}) {
    for (final key in keys) {
      final item = value[key];
      if (item != null && item.toString().trim().isNotEmpty) {
        return item.toString();
      }
    }
    return fallback;
  }
}
