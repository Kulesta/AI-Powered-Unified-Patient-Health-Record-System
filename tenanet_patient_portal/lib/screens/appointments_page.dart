import 'package:flutter/material.dart';

import '../core/api/patient_api.dart';
import '../core/l10n/app_localizations.dart';
import '../core/styles.dart';
import '../core/theme.dart';
import '../core/widgets/api_state.dart';
import '../core/widgets/app_shell.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key, required this.api, this.onNavigate});

  final PatientApi api;
  final ValueChanged<int>? onNavigate;

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  late Future<List<dynamic>> _data;

  @override
  void initState() {
    super.initState();
    _data = _load();
  }

  Future<List<dynamic>> _load() =>
      Future.wait([widget.api.appointments(), widget.api.reminders()]);

  Future<void> _retry() async {
    final next = _load();
    setState(() => _data = next);
    await next;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return PhoneFrame(
      child: Column(
        children: [
          AppHeader(title: t.meds_title),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: _data,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const ApiLoading();
                }
                if (snapshot.hasError) {
                  return ApiErrorView(
                    message: snapshot.error.toString(),
                    onRetry: _retry,
                  );
                }
                final appointments = PatientApi.asList(snapshot.data![0]);
                final reminders = PatientApi.asList(snapshot.data![1]);
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(t.meds_upcoming, style: AppText.sectionTitle),
                    Gap.sm,
                    if (appointments.isEmpty)
                      const AppCard(
                        child: ApiEmptyView(
                          message: 'No released appointments are available.',
                        ),
                      )
                    else
                      ...appointments.map((item) => _recordCard(
                            item,
                            icon: Icons.event_outlined,
                          )),
                    Gap.lg,
                    Text(t.meds_schedule, style: AppText.sectionTitle),
                    Gap.sm,
                    if (reminders.isEmpty)
                      const AppCard(
                        child: ApiEmptyView(
                          message: 'No medication reminders are available.',
                        ),
                      )
                    else
                      ...reminders.map((item) => _recordCard(
                            item,
                            icon: Icons.medication_outlined,
                          )),
                    Gap.md,
                    AppBanner.warning(
                      icon: Icons.warning_amber_outlined,
                      leadIn: t.meds_safetyLead,
                      message: t.meds_safetyBody,
                    ),
                  ],
                );
              },
            ),
          ),
          BottomNav(currentIndex: 2, onTap: (i) => widget.onNavigate?.call(i)),
        ],
      ),
    );
  }

  Widget _recordCard(Map<String, dynamic> item, {required IconData icon}) {
    final title = PatientApi.field(
      item,
      const [
        'title',
        'name',
        'medication_name',
        'appointment_type',
        'description',
      ],
      fallback: 'Details',
    );
    final detail = PatientApi.field(
      item,
      const [
        'scheduled_at',
        'appointment_date',
        'due_at',
        'remind_at',
        'date',
        'time',
      ],
    );
    final status = PatientApi.field(item, const ['status']);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        child: Row(
          children: [
            Icon(icon, color: AppColors.lightPrimary),
            Gap.hSm,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.label),
                  if (detail.isNotEmpty) ...[
                    Gap.xs,
                    Text(detail, style: AppText.caption),
                  ],
                ],
              ),
            ),
            if (status.isNotEmpty) StatusPill.neutral(status),
          ],
        ),
      ),
    );
  }
}
